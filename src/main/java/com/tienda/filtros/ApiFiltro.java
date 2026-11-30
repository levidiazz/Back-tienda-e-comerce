package com.tienda.filtros;

import com.fasterxml.jackson.databind.JsonNode;
import com.tienda.conexion.Configuracion;
import com.tienda.modelos.Usuario;
import com.tienda.util.ApiExcepcion;
import com.tienda.util.CifradoTransporte;
import com.tienda.util.Json;
import com.tienda.util.Sesion;
import jakarta.servlet.FilterChain;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.InputStream;
import java.util.Map;
import javax.crypto.SecretKey;

@WebFilter("/api/*")
public class ApiFiltro extends HttpFilter {

    private static final long serialVersionUID = 1L;
    private static final int MAXIMO_CIFRADO = 256 * 1024;

    @Override
    protected void doFilter(HttpServletRequest request, HttpServletResponse response, FilterChain chain)
            throws IOException, ServletException {
        response.setHeader("X-Content-Type-Options", "nosniff");
        response.setHeader("X-Frame-Options", "DENY");
        response.setHeader("Cache-Control", "no-store");
        String origen = request.getHeader("Origin");
        String permitido = Configuracion.obtener("cors.origen", "http://localhost:4200");
        if (origen != null && origen.equals(permitido)) {
            response.setHeader("Access-Control-Allow-Origin", origen);
            response.setHeader("Access-Control-Allow-Credentials", "true");
            response.setHeader("Access-Control-Allow-Methods", "GET, POST, PUT, PATCH, DELETE, OPTIONS");
            response.setHeader("Access-Control-Allow-Headers", "Content-Type, " + CifradoTransporte.ENCABEZADO);
            response.setHeader("Access-Control-Expose-Headers", CifradoTransporte.ENCABEZADO);
            response.setHeader("Access-Control-Max-Age", "3600");
            response.setHeader("Vary", "Origin");
        }
        if ("OPTIONS".equals(request.getMethod())) {
            response.setStatus(204);
            return;
        }
        String ruta = request.getRequestURI().substring(request.getContextPath().length());
        String encabezado = request.getHeader(CifradoTransporte.ENCABEZADO);
        if (encabezado == null) {
            boolean obligatorio = Boolean.parseBoolean(Configuracion.obtener("cifrado.obligatorio", "false"));
            if (obligatorio && !ruta.equals("/api/seguridad/clave") && !ruta.startsWith("/api/imagenes/")) {
                rechazar(response, 400, "Las peticiones deben ir cifradas");
                return;
            }
            if (autorizado(request, response, ruta)) {
                chain.doFilter(request, response);
            }
            return;
        }

        SecretKey clave;
        HttpServletRequest peticion = request;
        try {
            clave = CifradoTransporte.abrir(encabezado);
            if (clave == null) {
                rechazar(response, 412, "La clave de cifrado cambió; vuelve a intentarlo");
                return;
            }
            String tipo = request.getContentType();
            if (tipo != null && tipo.toLowerCase().startsWith("application/json")) {
                peticion = new PeticionDescifrada(request, descifrarCuerpo(request, clave));
            }
        } catch (ApiExcepcion e) {
            rechazar(response, e.getEstado(), e.getMessage());
            return;
        }

        RespuestaCifrable respuesta = new RespuestaCifrable(response);
        if (autorizado(peticion, respuesta, ruta)) {
            chain.doFilter(peticion, respuesta);
        }
        byte[] contenido = respuesta.contenido();
        String tipo = respuesta.getContentType();
        if (contenido.length > 0 && tipo != null && tipo.toLowerCase().startsWith("application/json")) {
            byte[] cifrado = Json.MAPPER.writeValueAsBytes(CifradoTransporte.cifrar(clave, contenido));
            response.setHeader(CifradoTransporte.ENCABEZADO, "1");
            response.setContentLength(cifrado.length);
            response.getOutputStream().write(cifrado);
        } else if (contenido.length > 0) {
            response.setContentLength(contenido.length);
            response.getOutputStream().write(contenido);
        }
    }

    private String descifrarCuerpo(HttpServletRequest request, SecretKey clave) throws IOException {
        if (request.getContentLengthLong() > MAXIMO_CIFRADO) {
            throw new ApiExcepcion(413, "El cuerpo de la petición es demasiado grande");
        }
        byte[] bytes;
        try (InputStream entrada = request.getInputStream()) {
            bytes = entrada.readNBytes(MAXIMO_CIFRADO + 1);
        }
        if (bytes.length > MAXIMO_CIFRADO) {
            throw new ApiExcepcion(413, "El cuerpo de la petición es demasiado grande");
        }
        if (bytes.length == 0) {
            return "";
        }
        JsonNode sobre;
        try {
            sobre = Json.MAPPER.readTree(bytes);
        } catch (IOException e) {
            throw ApiExcepcion.solicitudInvalida("El cuerpo cifrado no es válido");
        }
        if (sobre == null || !sobre.path("iv").isTextual() || !sobre.path("datos").isTextual() || sobre.size() != 2) {
            throw ApiExcepcion.solicitudInvalida("El cuerpo debe ir cifrado");
        }
        return CifradoTransporte.descifrar(clave, sobre.get("iv").asText(), sobre.get("datos").asText());
    }

    private boolean autorizado(HttpServletRequest request, HttpServletResponse response, String ruta) throws IOException {
        if (ruta.startsWith("/api/admin")) {
            Usuario usuario = Sesion.usuarioActual(request);
            if (usuario == null) {
                rechazar(response, 401, "Debes iniciar sesión");
                return false;
            }
            if (!Sesion.esPersonal(usuario)) {
                rechazar(response, 403, "No tienes permiso para entrar al panel");
                return false;
            }
        }
        return true;
    }

    private void rechazar(HttpServletResponse response, int estado, String mensaje) throws IOException {
        response.setStatus(estado);
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        response.getWriter().write(Json.MAPPER.writeValueAsString(Map.of("error", mensaje)));
    }
}
