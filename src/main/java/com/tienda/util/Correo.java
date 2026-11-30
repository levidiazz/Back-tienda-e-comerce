package com.tienda.util;

import com.tienda.conexion.Configuracion;
import java.net.URI;
import java.net.http.HttpClient;
import java.net.http.HttpRequest;
import java.net.http.HttpResponse;
import java.time.Duration;
import java.util.List;
import java.util.Map;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.logging.Level;
import java.util.logging.Logger;

public final class Correo {

    private static final Logger LOG = Logger.getLogger(Correo.class.getName());
    private static final String URL_BREVO = "https://api.brevo.com/v3/smtp/email";
    private static final HttpClient CLIENTE = HttpClient.newBuilder().connectTimeout(Duration.ofSeconds(10)).build();
    private static final ExecutorService ENVIOS = Executors.newSingleThreadExecutor(hilo -> {
        Thread t = new Thread(hilo, "envio-correos");
        t.setDaemon(true);
        return t;
    });

    private Correo() {
    }

    public static boolean configurado() {
        return !Configuracion.obtener("correo.clave", "").isBlank() && !Configuracion.obtener("correo.remitente", "").isBlank();
    }

    public static String urlApp() {
        String url = Configuracion.obtener("app.url", "https://tienda-ecommerce.pages.dev");
        return url.endsWith("/") ? url.substring(0, url.length() - 1) : url;
    }

    public static void enviarEnSegundoPlano(String para, String nombre, String asunto, String html) {
        ENVIOS.submit(() -> {
            try {
                enviar(para, nombre, asunto, html);
            } catch (Exception e) {
                LOG.log(Level.WARNING, "No se pudo enviar el correo a " + para, e);
            }
        });
    }

    public static void enviar(String para, String nombre, String asunto, String html) throws Exception {
        Map<String, Object> cuerpo = Map.of(
                "sender", Map.of("name", Configuracion.obtener("correo.nombre", "Tianguis"),
                        "email", Configuracion.obtener("correo.remitente")),
                "to", List.of(Map.of("email", para, "name", nombre)),
                "subject", asunto,
                "htmlContent", html);
        HttpRequest peticion = HttpRequest.newBuilder(URI.create(Configuracion.obtener("correo.url", URL_BREVO)))
                .timeout(Duration.ofSeconds(15))
                .header("api-key", Configuracion.obtener("correo.clave"))
                .header("accept", "application/json")
                .header("content-type", "application/json")
                .POST(HttpRequest.BodyPublishers.ofString(Json.MAPPER.writeValueAsString(cuerpo)))
                .build();
        HttpResponse<String> respuesta = CLIENTE.send(peticion, HttpResponse.BodyHandlers.ofString());
        if (respuesta.statusCode() / 100 != 2) {
            throw new IllegalStateException("Brevo respondió " + respuesta.statusCode() + ": " + respuesta.body());
        }
    }

    public static String escapar(String texto) {
        return texto == null ? "" : texto.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;");
    }
}
