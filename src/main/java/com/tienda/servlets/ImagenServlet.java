package com.tienda.servlets;

import com.tienda.dao.ImagenDAO;
import com.tienda.modelos.Imagen;
import com.tienda.util.ApiExcepcion;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.util.List;

@WebServlet("/api/imagenes/*")
public class ImagenServlet extends ApiServlet {

    private static final long serialVersionUID = 1L;

    private final transient ImagenDAO imagenDAO = new ImagenDAO();

    @Override
    protected void get(HttpServletRequest request, HttpServletResponse response) throws Exception {
        List<String> ruta = segmentos(request);
        if (ruta.size() != 1) {
            throw noEncontrada();
        }
        Imagen imagen = imagenDAO.buscar(id(ruta.get(0)));
        if (imagen == null) {
            throw ApiExcepcion.noEncontrado("La imagen no existe");
        }
        response.setStatus(200);
        response.setContentType(imagen.getTipo());
        response.setContentLength(imagen.getDatos().length);
        response.setHeader("Cache-Control", "public, max-age=31536000, immutable");
        response.getOutputStream().write(imagen.getDatos());
    }
}
