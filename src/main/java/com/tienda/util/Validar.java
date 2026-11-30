package com.tienda.util;

import com.tienda.modelos.Usuario;
import java.math.BigDecimal;
import java.math.RoundingMode;
import java.nio.charset.StandardCharsets;
import java.time.LocalDate;
import java.time.Period;
import java.util.Collection;
import java.util.List;
import java.util.regex.Pattern;

public final class Validar {

    public static final Pattern PERSONA = Pattern.compile("^\\p{L}+( \\p{L}+)*$");
    public static final Pattern CATALOGO = Pattern.compile("^\\p{L}+( \\p{L}+)*$");
    public static final Pattern DIRECCION = Pattern.compile("^[\\p{L}0-9][\\p{L}0-9 .,#]*$");
    public static final Pattern COMERCIAL = Pattern.compile("^[\\p{L}0-9][\\p{L}0-9 .,$%&()/+-]*$");
    public static final Pattern TEXTO_LARGO = Pattern.compile("^[\\p{L}0-9 \\n.,;:¿?¡!()\"'%$&/+-]*$");
    public static final Pattern BUSQUEDA = Pattern.compile("^[\\p{L}0-9][\\p{L}0-9 .-]*$");
    public static final Pattern EMAIL = Pattern.compile("^[a-z0-9]+([._%+-][a-z0-9]+)*@[a-z0-9]+(-[a-z0-9]+)*(\\.[a-z0-9]+(-[a-z0-9]+)*)*\\.[a-z]{2,}$");
    public static final Pattern TELEFONO = Pattern.compile("^[2-9][0-9]{9}$");
    public static final Pattern CODIGO_POSTAL = Pattern.compile("^[0-9]{5}$");
    public static final Pattern SKU = Pattern.compile("^[A-Z0-9]+(-[A-Z0-9]+)*$");
    public static final Pattern RFC = Pattern.compile("^[A-ZÑ&]{3,4}[0-9]{2}(0[1-9]|1[0-2])(0[1-9]|[12][0-9]|3[01])[A-Z0-9]{3}$");
    public static final Pattern NUMERO_EXTERIOR = Pattern.compile("^(S/N|[0-9]{1,5}( ?[A-Z])?)$");
    public static final Pattern GUIA = Pattern.compile("^(?=.*[0-9])[A-Za-z0-9]+(-[A-Za-z0-9]+)*$");
    public static final Pattern TOKEN = Pattern.compile("^[0-9a-f]{64}$");
    public static final Pattern IMAGEN = Pattern.compile("^(img/[a-z0-9][a-z0-9-]*\\.(jpg|jpeg|png|webp)|api/imagenes/[1-9][0-9]{0,8}|https://[^\\s<>\"']{1,240})$");
    public static final Pattern OPCION_VARIANTE = Pattern.compile("^[\\p{L}0-9]+([ .][\\p{L}0-9]+)*$");
    private static final Pattern PUNTUACION_SEGUIDA = Pattern.compile("[.,#$%&/+;:¿?¡!\"'-]{2,}|\\(\\(|\\)\\)|\\(\\)");
    private static final Pattern MISMO_CARACTER = Pattern.compile("(.)\\1{3,}");
    private static final Pattern ALGUNA_LETRA = Pattern.compile("\\p{L}");
    private static final List<String> FILAS_TECLADO = List.of("qwertyuiop", "asdfghjklñ", "zxcvbnm", "abcdefghijklmnopqrstuvwxyz");
    private static final Pattern VOCAL = Pattern.compile("(?i)[aeiouyáéíóúü]");
    private static final Pattern REPETIDAS = Pattern.compile("(?i)(\\p{L})\\1\\1");
    private static final Pattern CONSONANTES = Pattern.compile("(?i)[b-df-hj-np-tv-xzñ]{5,}");

    public static final List<String> ESTADOS_MEXICO = List.of(
            "Aguascalientes", "Baja California", "Baja California Sur", "Campeche", "Chiapas", "Chihuahua",
            "Ciudad de México", "Coahuila", "Colima", "Durango", "Estado de México", "Guanajuato", "Guerrero",
            "Hidalgo", "Jalisco", "Michoacán", "Morelos", "Nayarit", "Nuevo León", "Oaxaca", "Puebla", "Querétaro",
            "Quintana Roo", "San Luis Potosí", "Sinaloa", "Sonora", "Tabasco", "Tamaulipas", "Tlaxcala", "Veracruz",
            "Yucatán", "Zacatecas");

    private Validar() {
    }

    public static String limpiar(String valor) {
        return valor == null ? null : valor.strip().replaceAll("[ \\t]+", " ");
    }

    private static String base(String valor, String campo, int minimo, int maximo) {
        if (valor == null || valor.isBlank()) {
            throw ApiExcepcion.solicitudInvalida("El campo " + campo + " es obligatorio");
        }
        String limpio = limpiar(valor);
        if (limpio.length() < minimo || limpio.length() > maximo) {
            throw ApiExcepcion.solicitudInvalida("El campo " + campo + " debe tener entre " + minimo + " y " + maximo + " caracteres");
        }
        return limpio;
    }

    private static String conReglas(String valor, String campo, int minimo, int maximo, Pattern permitido, String formato) {
        String limpio = base(valor, campo, minimo, maximo);
        if (!permitido.matcher(limpio).matches() || PUNTUACION_SEGUIDA.matcher(limpio).find()
                || MISMO_CARACTER.matcher(limpio).find() || !ALGUNA_LETRA.matcher(limpio).find()) {
            throw ApiExcepcion.solicitudInvalida("El campo " + campo + " no es válido: " + formato);
        }
        return limpio;
    }

    public static String texto(String valor, String campo, int minimo, int maximo) {
        return conReglas(valor, campo, minimo, maximo, COMERCIAL, "letras, números y los signos . , $ % & ( ) / + -");
    }

    public static String textoOpcional(String valor, String campo, int maximo) {
        return valor == null || valor.isBlank() ? null : texto(valor, campo, 1, maximo);
    }

    public static String direccion(String valor, String campo, int minimo, int maximo) {
        return conReglas(valor, campo, minimo, maximo, DIRECCION, "letras, números, espacios y los signos . , #");
    }

    public static String direccionOpcional(String valor, String campo, int maximo) {
        return valor == null || valor.isBlank() ? null : direccion(valor, campo, 3, maximo);
    }

    public static String catalogo(String valor, String campo, int maximo) {
        String limpio = base(valor, campo, 2, maximo);
        if (!CATALOGO.matcher(limpio).matches() || MISMO_CARACTER.matcher(limpio).find()) {
            throw ApiExcepcion.solicitudInvalida("El campo " + campo + " no es válido: solo letras y espacios");
        }
        return limpio;
    }

    public static String catalogoOpcional(String valor, String campo, int maximo) {
        return valor == null || valor.isBlank() ? null : catalogo(valor, campo, maximo);
    }

    public static String busqueda(String valor, String campo, int maximo) {
        if (valor == null || valor.isBlank()) {
            return null;
        }
        String limpio = base(valor, campo, 1, maximo);
        if (!BUSQUEDA.matcher(limpio).matches()) {
            throw ApiExcepcion.solicitudInvalida("El campo " + campo + " no es válido: solo letras, números, espacios, puntos y guiones");
        }
        return limpio;
    }

    public static String textoLargoOpcional(String valor, String campo, int maximo) {
        if (valor == null || valor.isBlank()) {
            return null;
        }
        String limpio = valor.strip().replace("\r\n", "\n").replaceAll("[ \\t]+", " ").replaceAll("\\n{3,}", "\n\n");
        if (limpio.length() > maximo) {
            throw ApiExcepcion.solicitudInvalida("El campo " + campo + " admite máximo " + maximo + " caracteres");
        }
        if (!TEXTO_LARGO.matcher(limpio).matches() || MISMO_CARACTER.matcher(limpio).find() || !ALGUNA_LETRA.matcher(limpio).find()) {
            throw ApiExcepcion.solicitudInvalida("El campo " + campo + " no es válido: letras, números y signos de puntuación comunes");
        }
        return limpio;
    }

    public static String patron(String valor, String campo, int minimo, int maximo, Pattern patron, String formato) {
        String limpio = base(valor, campo, minimo, maximo);
        if (!patron.matcher(limpio).matches()) {
            throw ApiExcepcion.solicitudInvalida("El campo " + campo + " no es válido: " + formato);
        }
        return limpio;
    }

    public static String patronOpcional(String valor, String campo, int maximo, Pattern patron, String formato) {
        return valor == null || valor.isBlank() ? null : patron(valor, campo, 1, maximo, patron, formato);
    }

    public static String nombre(String valor, String campo, int maximo) {
        String limpio = base(valor, campo, 2, maximo);
        String mensaje = nombreInvalido(limpio);
        if (mensaje != null) {
            throw ApiExcepcion.solicitudInvalida("El campo " + campo + " no es válido: " + mensaje);
        }
        return limpio;
    }

    public static String titularTarjeta(String valor, String campo) {
        String limpio = nombre(valor, campo, 80);
        if (limpio.length() < 5 || !limpio.contains(" ")) {
            throw ApiExcepcion.solicitudInvalida("El campo " + campo + " no es válido: escribe nombre y apellido como aparecen en la tarjeta");
        }
        return limpio;
    }

    public static String lugar(String valor, String campo, int maximo) {
        String limpio = base(valor, campo, 2, maximo);
        if (!PERSONA.matcher(limpio).matches() || MISMO_CARACTER.matcher(limpio).find() || REPETIDAS.matcher(limpio).find()) {
            throw ApiExcepcion.solicitudInvalida("El campo " + campo + " no es válido: solo letras y espacios");
        }
        return limpio;
    }

    private static String nombreInvalido(String nombre) {
        if (!PERSONA.matcher(nombre).matches()) {
            return "solo letras y un espacio entre palabras, sin números ni signos";
        }
        String[] palabras = nombre.split(" ");
        if (palabras.length > 6) {
            return "demasiadas palabras";
        }
        for (String palabra : palabras) {
            String minuscula = palabra.toLowerCase();
            if (palabra.length() == 1 && !minuscula.equals("y") && !minuscula.equals("e")) {
                return "escribe las palabras completas, sin letras sueltas";
            }
            if ((palabra.length() >= 3 && !VOCAL.matcher(palabra).find()) || REPETIDAS.matcher(palabra).find()
                    || CONSONANTES.matcher(palabra).find() || deTeclado(palabra)) {
                return "\"" + palabra + "\" no parece un nombre";
            }
        }
        return null;
    }

    private static boolean deTeclado(String palabra) {
        String minusculas = palabra.toLowerCase();
        for (String fila : FILAS_TECLADO) {
            for (int i = 0; i + 4 <= fila.length(); i++) {
                String tramo = fila.substring(i, i + 4);
                if (minusculas.contains(tramo) || minusculas.contains(new StringBuilder(tramo).reverse())) {
                    return true;
                }
            }
        }
        return false;
    }

    public static String nombreOpcional(String valor, String campo, int maximo) {
        return valor == null || valor.isBlank() ? null : nombre(valor, campo, maximo);
    }

    public static String email(String valor) {
        return patron(valor == null ? null : valor.strip().toLowerCase(), "email", 6, 120, EMAIL, "ejemplo: nombre@correo.com");
    }

    public static String emailOpcional(String valor) {
        return valor == null || valor.isBlank() ? null : email(valor);
    }

    public static String telefonoOpcional(String valor) {
        String telefono = patronOpcional(valor, "telefono", 10, TELEFONO, "10 dígitos sin espacios, sin empezar con 0 o 1");
        if (telefono != null && telefono.chars().distinct().count() == 1) {
            throw ApiExcepcion.solicitudInvalida("El campo telefono no es válido: no puede ser el mismo dígito repetido");
        }
        return telefono;
    }

    public static String numeroExterior(String valor) {
        return patron(valor == null ? null : valor.strip().toUpperCase(), "numero", 1, 10, NUMERO_EXTERIOR,
                "número de 1 a 5 dígitos con una letra opcional (ej. 120, 12B) o S/N");
    }

    public static String sku(String valor) {
        return patron(valor == null ? null : valor.toUpperCase(), "sku", 3, 30, SKU,
                "letras mayúsculas y números separados por guiones, ej. ROPA-002");
    }

    public static String contrasenaNueva(String valor, String campo) {
        if (valor == null || valor.isEmpty()) {
            throw ApiExcepcion.solicitudInvalida("El campo " + campo + " es obligatorio");
        }
        int bytes = valor.getBytes(StandardCharsets.UTF_8).length;
        if (valor.length() < 8 || bytes > 72) {
            throw ApiExcepcion.solicitudInvalida("El campo " + campo + " debe tener entre 8 y 72 caracteres");
        }
        if (!valor.matches(".*[A-ZÁÉÍÓÚÑ].*") || !valor.matches(".*[a-záéíóúñ].*") || !valor.matches(".*[0-9].*")) {
            throw ApiExcepcion.solicitudInvalida("El campo " + campo + " debe tener al menos una mayúscula, una minúscula y un número");
        }
        if (valor.chars().anyMatch(Character::isWhitespace)) {
            throw ApiExcepcion.solicitudInvalida("El campo " + campo + " no puede tener espacios");
        }
        return valor;
    }

    public static String contrasenaIngresada(String valor, String campo) {
        if (valor == null || valor.isEmpty()) {
            throw ApiExcepcion.solicitudInvalida("El campo " + campo + " es obligatorio");
        }
        if (valor.getBytes(StandardCharsets.UTF_8).length > 72) {
            throw ApiExcepcion.solicitudInvalida("El campo " + campo + " es demasiado largo");
        }
        return valor;
    }

    public static int id(Integer valor, String campo) {
        if (valor == null) {
            throw ApiExcepcion.solicitudInvalida("El campo " + campo + " es obligatorio");
        }
        if (valor <= 0) {
            throw ApiExcepcion.solicitudInvalida("El campo " + campo + " debe ser un número mayor a 0");
        }
        return valor;
    }

    public static Integer idOpcional(Integer valor, String campo) {
        return valor == null ? null : id(valor, campo);
    }

    public static int entero(Integer valor, String campo, int minimo, int maximo) {
        if (valor == null) {
            throw ApiExcepcion.solicitudInvalida("El campo " + campo + " es obligatorio");
        }
        if (valor < minimo || valor > maximo) {
            throw ApiExcepcion.solicitudInvalida("El campo " + campo + " debe estar entre " + minimo + " y " + maximo);
        }
        return valor;
    }

    public static int enteroOpcional(Integer valor, String campo, int minimo, int maximo, int porDefecto) {
        return valor == null ? porDefecto : entero(valor, campo, minimo, maximo);
    }

    public static BigDecimal dinero(BigDecimal valor, String campo, String minimo, String maximo) {
        if (valor == null) {
            throw ApiExcepcion.solicitudInvalida("El campo " + campo + " es obligatorio");
        }
        if (valor.scale() > 2 && valor.stripTrailingZeros().scale() > 2) {
            throw ApiExcepcion.solicitudInvalida("El campo " + campo + " admite máximo 2 decimales");
        }
        if (valor.compareTo(new BigDecimal(minimo)) < 0 || valor.compareTo(new BigDecimal(maximo)) > 0) {
            throw ApiExcepcion.solicitudInvalida("El campo " + campo + " debe estar entre " + minimo + " y " + maximo);
        }
        return valor.setScale(2, RoundingMode.UNNECESSARY);
    }

    public static BigDecimal dineroOpcional(BigDecimal valor, String campo, String minimo, String maximo) {
        return valor == null ? null : dinero(valor, campo, minimo, maximo);
    }

    public static boolean booleano(Boolean valor, boolean porDefecto) {
        return valor == null ? porDefecto : valor;
    }

    public static String opcion(String valor, String campo, Collection<String> opciones) {
        if (valor == null || !opciones.contains(valor)) {
            throw ApiExcepcion.solicitudInvalida("El campo " + campo + " debe ser uno de: " + String.join(", ", opciones));
        }
        return valor;
    }

    public static <T> List<T> lista(List<T> valor, String campo, int minimo, int maximo) {
        int tamano = valor == null ? 0 : valor.size();
        if (tamano < minimo || tamano > maximo) {
            throw ApiExcepcion.solicitudInvalida("El campo " + campo + " debe tener entre " + minimo + " y " + maximo + " elementos");
        }
        if (valor != null && valor.contains(null)) {
            throw ApiExcepcion.solicitudInvalida("El campo " + campo + " tiene elementos vacíos");
        }
        return valor == null ? List.of() : valor;
    }

    public static <T> T requerido(T valor, String campo) {
        if (valor == null) {
            throw ApiExcepcion.solicitudInvalida("El campo " + campo + " es obligatorio");
        }
        return valor;
    }

    public static LocalDate fechaNacimientoOpcional(LocalDate fecha) {
        if (fecha == null) {
            return null;
        }
        int edad = Period.between(fecha, LocalDate.now()).getYears();
        if (!fecha.isBefore(LocalDate.now()) || edad < 13 || edad > 120) {
            throw ApiExcepcion.solicitudInvalida("La fecha de nacimiento no es válida (edad entre 13 y 120 años)");
        }
        return fecha;
    }

    public static void datosUsuario(Usuario usuario) {
        usuario.setNombre(nombre(usuario.getNombre(), "nombre", 60));
        usuario.setApellidos(nombre(usuario.getApellidos(), "apellidos", 80));
        usuario.setEmail(email(usuario.getEmail()));
        usuario.setTelefono(telefonoOpcional(usuario.getTelefono()));
        usuario.setFechaNacimiento(fechaNacimientoOpcional(usuario.getFechaNacimiento()));
    }
}
