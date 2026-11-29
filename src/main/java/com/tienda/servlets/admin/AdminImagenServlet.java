package com.tienda.servlets.admin;

import com.tienda.dao.ImagenDAO;
import com.tienda.modelos.Usuario;
import com.tienda.servlets.ApiServlet;
import com.tienda.util.ApiExcepcion;
import com.tienda.util.Sesion;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;
import java.io.InputStream;

@WebServlet("/api/admin/imagenes/*")
@MultipartConfig(maxFileSize = 2 * 1024 * 1024, maxRequestSize = 3 * 1024 * 1024)
public class AdminImagenServlet extends ApiServlet {

    private static final long serialVersionUID = 1L;
    private static final int TAMANO_MAXIMO = 2 * 1024 * 1024;

    private final transient ImagenDAO imagenDAO = new ImagenDAO();

    @Override
    protected void post(HttpServletRequest request, HttpServletResponse response) throws Exception {
        if (!segmentos(request).isEmpty()) {
            throw noEncontrada();
        }
        String contentType = request.getContentType();
        if (contentType == null || !contentType.toLowerCase().startsWith("multipart/form-data")) {
            throw new ApiExcepcion(415, "La imagen debe enviarse como multipart/form-data");
        }
        if (request.getContentLengthLong() > 3L * 1024 * 1024) {
            throw new ApiExcepcion(413, "La imagen pesa más de 2 MB");
        }
        byte[] datos = leerArchivo(request);
        String tipo = tipoReal(datos);
        if (tipo == null) {
            throw ApiExcepcion.solicitudInvalida("Solo se aceptan imágenes JPG, PNG o WEBP");
        }
        Usuario usuario = Sesion.usuarioActual(request);
        creado(response, imagenDAO.guardar(tipo, datos, usuario == null ? null : usuario.getIdUsuario()));
    }

    private byte[] leerArchivo(HttpServletRequest request) throws Exception {
        Part parte;
        try {
            parte = request.getPart("imagen");
        } catch (IllegalStateException e) {
            throw new ApiExcepcion(413, "La imagen pesa más de 2 MB");
        } catch (ServletException e) {
            throw ApiExcepcion.solicitudInvalida("No se pudo leer el archivo enviado");
        }
        if (parte == null || parte.getSize() == 0) {
            throw ApiExcepcion.solicitudInvalida("Elige una imagen");
        }
        if (parte.getSize() > TAMANO_MAXIMO) {
            throw new ApiExcepcion(413, "La imagen pesa más de 2 MB");
        }
        try (InputStream entrada = parte.getInputStream()) {
            byte[] datos = entrada.readNBytes(TAMANO_MAXIMO + 1);
            if (datos.length > TAMANO_MAXIMO) {
                throw new ApiExcepcion(413, "La imagen pesa más de 2 MB");
            }
            return datos;
        } finally {
            parte.delete();
        }
    }

    private String tipoReal(byte[] d) {
        if (d.length >= 3 && (d[0] & 0xFF) == 0xFF && (d[1] & 0xFF) == 0xD8 && (d[2] & 0xFF) == 0xFF) {
            return "image/jpeg";
        }
        if (d.length >= 8 && (d[0] & 0xFF) == 0x89 && d[1] == 'P' && d[2] == 'N' && d[3] == 'G'
                && d[4] == 0x0D && d[5] == 0x0A && d[6] == 0x1A && d[7] == 0x0A) {
            return "image/png";
        }
        if (d.length >= 12 && d[0] == 'R' && d[1] == 'I' && d[2] == 'F' && d[3] == 'F'
                && d[8] == 'W' && d[9] == 'E' && d[10] == 'B' && d[11] == 'P') {
            return "image/webp";
        }
        return null;
    }
}
