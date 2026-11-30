package com.tienda.servlets;

import com.tienda.util.CifradoTransporte;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.util.Map;

@WebServlet("/api/seguridad/clave")
public class SeguridadServlet extends ApiServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void get(HttpServletRequest request, HttpServletResponse response) throws Exception {
        ok(response, Map.of("id", CifradoTransporte.idClave(), "clave", CifradoTransporte.clavePublica(), "algoritmo", "RSA-OAEP-256 + AES-256-GCM"));
    }
}
