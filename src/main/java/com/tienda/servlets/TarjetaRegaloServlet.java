package com.tienda.servlets;

import com.tienda.dao.TarjetaRegaloDAO;
import com.tienda.modelos.SolicitudPago;
import com.tienda.modelos.TarjetaRegalo;
import com.tienda.modelos.Usuario;
import com.tienda.util.ApiExcepcion;
import com.tienda.util.IntentosLogin;
import com.tienda.util.Sesion;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.util.List;

@WebServlet("/api/tarjetas-regalo/*")
public class TarjetaRegaloServlet extends ApiServlet {

    private static final long serialVersionUID = 1L;

    private final transient TarjetaRegaloDAO tarjetaRegaloDAO = new TarjetaRegaloDAO();

    @Override
    protected void post(HttpServletRequest request, HttpServletResponse response) throws Exception {
        Usuario usuario = Sesion.requerirUsuario(request);
        List<String> ruta = segmentos(request);
        if (ruta.size() != 1 || !ruta.get(0).equals("consulta")) {
            throw noEncontrada();
        }
        String clave = "regalo:" + usuario.getIdUsuario();
        IntentosLogin.verificar(clave);
        String codigo = TarjetaRegaloDAO.normalizar(leer(request, SolicitudPago.class).getCodigoRegalo());
        TarjetaRegalo tarjeta = tarjetaRegaloDAO.consultar(codigo);
        if (tarjeta == null) {
            IntentosLogin.registrarFallo(clave);
            throw ApiExcepcion.noEncontrado("El código de la tarjeta de regalo no existe");
        }
        IntentosLogin.limpiar(clave);
        ok(response, tarjeta);
    }
}
