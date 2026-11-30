package com.tienda.servlets;

import com.tienda.dao.TokenDAO;
import com.tienda.dao.UsuarioDAO;
import com.tienda.modelos.Credenciales;
import com.tienda.modelos.Restablecimiento;
import com.tienda.modelos.Usuario;
import com.tienda.util.ApiExcepcion;
import com.tienda.util.Contrasenas;
import com.tienda.util.Correo;
import com.tienda.util.IntentosLogin;
import com.tienda.util.Sesion;
import com.tienda.util.Validar;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.util.List;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;

@WebServlet("/api/auth/*")
public class AuthServlet extends ApiServlet {

    private static final long serialVersionUID = 1L;
    private static final long ESPERA_ENTRE_CORREOS_MS = 60_000L;
    private static final Map<String, Long> ULTIMO_ENVIO = new ConcurrentHashMap<>();

    private final transient UsuarioDAO usuarioDAO = new UsuarioDAO();
    private final transient TokenDAO tokenDAO = new TokenDAO();

    @Override
    protected void get(HttpServletRequest request, HttpServletResponse response) throws Exception {
        if (!segmentos(request).equals(List.of("sesion"))) {
            throw noEncontrada();
        }
        ok(response, Sesion.usuarioActual(request));
    }

    @Override
    protected void post(HttpServletRequest request, HttpServletResponse response) throws Exception {
        List<String> ruta = segmentos(request);
        if (ruta.size() != 1) {
            throw noEncontrada();
        }
        switch (ruta.get(0)) {
            case "registro" -> registrar(request, response);
            case "login" -> iniciarSesion(request, response);
            case "logout" -> {
                Sesion.cerrar(request);
                sinContenido(response);
            }
            case "recuperar" -> recuperar(request, response);
            case "restablecer" -> restablecer(request, response);
            default -> throw noEncontrada();
        }
    }

    private void registrar(HttpServletRequest request, HttpServletResponse response) throws Exception {
        Usuario nuevo = leer(request, Usuario.class);
        Validar.requerido(nuevo.getFechaNacimiento(), "fechaNacimiento");
        Validar.datosUsuario(nuevo);
        Validar.contrasenaNueva(nuevo.getContrasena(), "contrasena");
        if (usuarioDAO.buscarPorEmail(nuevo.getEmail()) != null) {
            throw ApiExcepcion.conflicto("Ya existe una cuenta con ese correo");
        }
        int id = usuarioDAO.registrar(nuevo, Contrasenas.cifrar(nuevo.getContrasena()));
        Usuario usuario = usuarioDAO.buscarPorId(id);
        Sesion.iniciar(request, usuario);
        creado(response, usuario);
    }

    private void iniciarSesion(HttpServletRequest request, HttpServletResponse response) throws Exception {
        Credenciales credenciales = leer(request, Credenciales.class);
        String email = Validar.email(credenciales.getEmail());
        String contrasena = Validar.contrasenaIngresada(credenciales.getContrasena(), "contrasena");
        IntentosLogin.verificar(email);
        Usuario usuario = usuarioDAO.buscarPorEmail(email);
        if (usuario == null || !Contrasenas.coincide(contrasena, usuarioDAO.obtenerHash(usuario.getIdUsuario()))) {
            IntentosLogin.registrarFallo(email);
            throw new ApiExcepcion(401, "Correo o contraseña incorrectos");
        }
        if (!usuario.getActivo()) {
            throw ApiExcepcion.prohibido("Tu cuenta está desactivada");
        }
        IntentosLogin.limpiar(email);
        Sesion.iniciar(request, usuario);
        ok(response, usuario);
    }

    private void recuperar(HttpServletRequest request, HttpServletResponse response) throws Exception {
        Credenciales datos = leer(request, Credenciales.class);
        Usuario usuario = usuarioDAO.buscarPorEmail(Validar.email(datos.getEmail()));
        if (usuario != null && usuario.getActivo() && puedeEnviar(usuario.getEmail())) {
            String token = tokenDAO.crear(usuario.getIdUsuario());
            String enlace = Correo.urlApp() + "/#/cuenta/restablecer?token=" + token;
            if (Correo.configurado()) {
                Correo.enviarEnSegundoPlano(usuario.getEmail(), usuario.getNombre() + " " + usuario.getApellidos(),
                        "Crea una nueva contraseña", correoRecuperacion(usuario.getNombre(), enlace));
            } else {
                log("Correo no configurado. Enlace de recuperación para " + usuario.getEmail() + ": " + enlace);
            }
        }
        ok(response, mensaje("Si el correo está registrado, recibirás un enlace para crear una nueva contraseña"));
    }

    private void restablecer(HttpServletRequest request, HttpServletResponse response) throws Exception {
        Restablecimiento datos = leer(request, Restablecimiento.class);
        String token = Validar.patron(datos.getToken(), "token", 64, 64, Validar.TOKEN, "enlace incompleto");
        String contrasena = Validar.contrasenaNueva(datos.getContrasena(), "contrasena");
        Integer idUsuario = tokenDAO.consumir(token);
        if (idUsuario == null) {
            throw ApiExcepcion.solicitudInvalida("El enlace no es válido o ya venció");
        }
        usuarioDAO.actualizarHash(idUsuario, Contrasenas.cifrar(contrasena));
        ok(response, mensaje("Tu contraseña se actualizó"));
    }

    private static boolean puedeEnviar(String email) {
        long ahora = System.currentTimeMillis();
        ULTIMO_ENVIO.values().removeIf(momento -> ahora - momento > ESPERA_ENTRE_CORREOS_MS);
        return ULTIMO_ENVIO.putIfAbsent(email, ahora) == null;
    }

    private static String correoRecuperacion(String nombre, String enlace) {
        String liga = Correo.escapar(enlace);
        return """
                <div style="font-family:Arial,Helvetica,sans-serif;max-width:520px;margin:0 auto;color:#222">
                  <h1 style="font-size:20px;letter-spacing:.2em;margin:0 0 24px">TIANGUIS</h1>
                  <p>Hola %s:</p>
                  <p>Recibimos una solicitud para cambiar la contraseña de tu cuenta. Da clic en el botón para crear una nueva:</p>
                  <p style="margin:28px 0">
                    <a href="%s" style="background:#222;color:#fff;padding:14px 24px;text-decoration:none;font-weight:bold;letter-spacing:.1em">CREAR NUEVA CONTRASEÑA</a>
                  </p>
                  <p style="font-size:13px;color:#666">El enlace sirve una sola vez y vence en 30 minutos. Si no fuiste tú, ignora este correo: tu contraseña no cambia.</p>
                  <p style="font-size:12px;color:#999;word-break:break-all">Si el botón no funciona, copia esta dirección en tu navegador:<br>%s</p>
                </div>
                """.formatted(Correo.escapar(nombre), liga, liga);
    }
}
