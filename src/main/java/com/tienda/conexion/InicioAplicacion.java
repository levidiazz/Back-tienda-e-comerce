package com.tienda.conexion;

import com.tienda.dao.MigracionCifradoDAO;
import com.tienda.dao.TarjetaRegaloDAO;
import jakarta.servlet.ServletContextEvent;
import jakarta.servlet.ServletContextListener;
import jakarta.servlet.annotation.WebListener;

@WebListener
public class InicioAplicacion implements ServletContextListener {

    @Override
    public void contextInitialized(ServletContextEvent evento) {
        try {
            int cifrados = new MigracionCifradoDAO().cifrarPendientes();
            if (cifrados > 0) {
                evento.getServletContext().log("Datos personales cifrados al iniciar: " + cifrados);
            }
        } catch (Exception e) {
            evento.getServletContext().log("No se pudieron cifrar los datos pendientes", e);
        }
        try {
            int emitidas = new TarjetaRegaloDAO().preparar();
            if (emitidas > 0) {
                evento.getServletContext().log("Tarjetas de regalo emitidas al iniciar: " + emitidas);
            }
        } catch (Exception e) {
            evento.getServletContext().log("No se pudieron preparar las tarjetas de regalo", e);
        }
    }

    @Override
    public void contextDestroyed(ServletContextEvent evento) {
        ConexionDB.cerrar();
    }
}
