package com.tienda.util;

import java.nio.charset.StandardCharsets;
import java.security.GeneralSecurityException;
import java.security.KeyPair;
import java.security.KeyPairGenerator;
import java.security.MessageDigest;
import java.security.SecureRandom;
import java.security.spec.MGF1ParameterSpec;
import java.util.Base64;
import java.util.HexFormat;
import java.util.LinkedHashMap;
import java.util.Map;
import javax.crypto.Cipher;
import javax.crypto.SecretKey;
import javax.crypto.spec.GCMParameterSpec;
import javax.crypto.spec.OAEPParameterSpec;
import javax.crypto.spec.PSource;
import javax.crypto.spec.SecretKeySpec;

/**
 * Cifrado de las peticiones entre Angular y el backend.
 * El navegador genera una clave AES-256 por sesión, la cifra con la clave pública RSA del servidor
 * y la manda en el encabezado X-Cifrado. Los cuerpos JSON viajan cifrados con AES-GCM en las dos direcciones.
 */
public final class CifradoTransporte {

    public static final String ENCABEZADO = "X-Cifrado";
    private static final int BYTES_IV = 12;
    private static final int BITS_ETIQUETA = 128;
    private static final int MAXIMO_EN_MEMORIA = 2000;
    private static final SecureRandom ALEATORIO = new SecureRandom();
    private static final OAEPParameterSpec OAEP = new OAEPParameterSpec("SHA-256", "MGF1", MGF1ParameterSpec.SHA256,
            PSource.PSpecified.DEFAULT);
    private static final KeyPair PAR = generarPar();
    private static final String CLAVE_PUBLICA = Base64.getEncoder().encodeToString(PAR.getPublic().getEncoded());
    private static final String ID_CLAVE = calcularId();
    private static final Map<String, SecretKey> CLAVES_ABIERTAS = new LinkedHashMap<>(256, 0.75f, true) {
        private static final long serialVersionUID = 1L;

        @Override
        protected boolean removeEldestEntry(Map.Entry<String, SecretKey> mayor) {
            return size() > MAXIMO_EN_MEMORIA;
        }
    };

    private CifradoTransporte() {
    }

    private static KeyPair generarPar() {
        try {
            KeyPairGenerator generador = KeyPairGenerator.getInstance("RSA");
            generador.initialize(2048, ALEATORIO);
            return generador.generateKeyPair();
        } catch (GeneralSecurityException e) {
            throw new IllegalStateException("No se pudo generar la clave RSA", e);
        }
    }

    private static String calcularId() {
        try {
            byte[] hash = MessageDigest.getInstance("SHA-256").digest(PAR.getPublic().getEncoded());
            return HexFormat.of().formatHex(hash, 0, 8);
        } catch (GeneralSecurityException e) {
            throw new IllegalStateException(e);
        }
    }

    public static String clavePublica() {
        return CLAVE_PUBLICA;
    }

    public static String idClave() {
        return ID_CLAVE;
    }

    /** Devuelve la clave AES del encabezado, null si el encabezado es de una clave RSA anterior. */
    public static SecretKey abrir(String encabezado) {
        int punto = encabezado.indexOf('.');
        if (punto <= 0 || encabezado.length() > 1024) {
            throw ApiExcepcion.solicitudInvalida("El encabezado de cifrado no es válido");
        }
        if (!encabezado.substring(0, punto).equals(ID_CLAVE)) {
            return null;
        }
        synchronized (CLAVES_ABIERTAS) {
            SecretKey guardada = CLAVES_ABIERTAS.get(encabezado);
            if (guardada != null) {
                return guardada;
            }
        }
        try {
            Cipher rsa = Cipher.getInstance("RSA/ECB/OAEPPadding");
            rsa.init(Cipher.DECRYPT_MODE, PAR.getPrivate(), OAEP);
            byte[] bytes = rsa.doFinal(Base64.getDecoder().decode(encabezado.substring(punto + 1)));
            if (bytes.length != 32) {
                throw ApiExcepcion.solicitudInvalida("La clave de cifrado no es válida");
            }
            SecretKey clave = new SecretKeySpec(bytes, "AES");
            synchronized (CLAVES_ABIERTAS) {
                CLAVES_ABIERTAS.put(encabezado, clave);
            }
            return clave;
        } catch (GeneralSecurityException | IllegalArgumentException e) {
            throw ApiExcepcion.solicitudInvalida("No se pudo abrir la clave de cifrado");
        }
    }

    public static String descifrar(SecretKey clave, String iv, String datos) {
        try {
            byte[] vector = Base64.getDecoder().decode(iv);
            if (vector.length != BYTES_IV) {
                throw ApiExcepcion.solicitudInvalida("El cuerpo cifrado no es válido");
            }
            Cipher aes = Cipher.getInstance("AES/GCM/NoPadding");
            aes.init(Cipher.DECRYPT_MODE, clave, new GCMParameterSpec(BITS_ETIQUETA, vector));
            return new String(aes.doFinal(Base64.getDecoder().decode(datos)), StandardCharsets.UTF_8);
        } catch (GeneralSecurityException | IllegalArgumentException e) {
            throw ApiExcepcion.solicitudInvalida("El cuerpo cifrado no es válido o fue alterado");
        }
    }

    public static Map<String, String> cifrar(SecretKey clave, byte[] texto) {
        try {
            byte[] vector = new byte[BYTES_IV];
            ALEATORIO.nextBytes(vector);
            Cipher aes = Cipher.getInstance("AES/GCM/NoPadding");
            aes.init(Cipher.ENCRYPT_MODE, clave, new GCMParameterSpec(BITS_ETIQUETA, vector));
            byte[] cifrado = aes.doFinal(texto);
            Base64.Encoder base64 = Base64.getEncoder();
            return Map.of("iv", base64.encodeToString(vector), "datos", base64.encodeToString(cifrado));
        } catch (GeneralSecurityException e) {
            throw new IllegalStateException("No se pudo cifrar la respuesta", e);
        }
    }
}
