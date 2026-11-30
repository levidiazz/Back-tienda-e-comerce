package com.tienda.dao;

import com.tienda.conexion.ConexionDB;
import com.tienda.modelos.TarjetaRegalo;
import com.tienda.util.ApiExcepcion;
import com.tienda.util.Cifrado;
import java.math.BigDecimal;
import java.security.SecureRandom;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;
import java.util.regex.Pattern;

public class TarjetaRegaloDAO {

    public static final String METODO = "Tarjeta de regalo";
    private static final String ALFABETO = "ABCDEFGHJKLMNPQRSTUVWXYZ23456789";
    private static final int LARGO = 16;
    private static final Pattern FORMATO = Pattern.compile("^[" + ALFABETO + "]{" + LARGO + "}$");
    private static final SecureRandom ALEATORIO = new SecureRandom();

    private static final String CREAR_TABLA = """
            CREATE TABLE IF NOT EXISTS tarjetas_regalo (
                id_tarjeta      INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
                id_detalle      INT           NOT NULL,
                codigo_hash     CHAR(64)      NOT NULL UNIQUE,
                codigo_cifrado  VARCHAR(255)  NOT NULL,
                ultimos4        CHAR(4)       NOT NULL,
                monto           NUMERIC(10,2) NOT NULL,
                saldo           NUMERIC(10,2) NOT NULL,
                activa          BOOLEAN       NOT NULL DEFAULT TRUE,
                fecha_emision   TIMESTAMP     NOT NULL DEFAULT CURRENT_TIMESTAMP,
                CONSTRAINT chk_regalo_monto CHECK (monto > 0),
                CONSTRAINT chk_regalo_saldo CHECK (saldo >= 0 AND saldo <= monto),
                CONSTRAINT fk_regalo_detalle FOREIGN KEY (id_detalle)
                    REFERENCES detalle_pedido(id_detalle) ON UPDATE CASCADE ON DELETE RESTRICT
            )
            """;

    private static final String CREAR_LIGA_PAGO = """
            DO $$
            BEGIN
                IF NOT EXISTS (SELECT 1 FROM pg_constraint WHERE conname = 'fk_pago_tarjeta_regalo') THEN
                    ALTER TABLE pagos ADD CONSTRAINT fk_pago_tarjeta_regalo FOREIGN KEY (id_tarjeta_regalo)
                        REFERENCES tarjetas_regalo(id_tarjeta) ON UPDATE CASCADE ON DELETE RESTRICT;
                END IF;
            END $$
            """;

    private static final String SELECT_BASE = """
            SELECT t.*, d.id_pedido
              FROM tarjetas_regalo t
              JOIN detalle_pedido d ON d.id_detalle = t.id_detalle
            """;

    public int preparar() throws SQLException {
        try (Connection conn = ConexionDB.getConexion()) {
            conn.setAutoCommit(false);
            try {
                try (Statement st = conn.createStatement()) {
                    st.execute(CREAR_TABLA);
                    st.execute("ALTER TABLE pagos ADD COLUMN IF NOT EXISTS id_tarjeta_regalo INT");
                    st.execute(CREAR_LIGA_PAGO);
                    st.execute("INSERT INTO metodos_pago (nombre) VALUES ('" + METODO + "') ON CONFLICT (nombre) DO NOTHING");
                    st.execute("""
                            UPDATE productos
                               SET descripcion = 'Al pagar recibes el código en el detalle de tu pedido. Se usa como forma de pago en la tienda.'
                             WHERE requiere_envio = FALSE AND descripcion = 'Código que se envía por correo'
                            """);
                }
                int emitidas = 0;
                List<Integer> pendientes = new ArrayList<>();
                String sql = """
                        SELECT DISTINCT d.id_pedido
                          FROM detalle_pedido d
                          JOIN productos pr ON pr.sku = d.sku
                          JOIN pedidos p ON p.id_pedido = d.id_pedido
                         WHERE pr.requiere_envio = FALSE
                           AND p.estado IN ('pagado', 'enviado', 'entregado')
                           AND NOT EXISTS (SELECT 1 FROM tarjetas_regalo t WHERE t.id_detalle = d.id_detalle)
                        """;
                try (PreparedStatement ps = conn.prepareStatement(sql); ResultSet rs = ps.executeQuery()) {
                    while (rs.next()) {
                        pendientes.add(rs.getInt(1));
                    }
                }
                for (int idPedido : pendientes) {
                    emitidas += emitir(conn, idPedido);
                }
                try (Statement st = conn.createStatement()) {
                    st.execute("""
                            UPDATE pedidos p SET estado = 'entregado'
                             WHERE p.estado = 'pagado'
                               AND EXISTS (SELECT 1 FROM detalle_pedido d WHERE d.id_pedido = p.id_pedido)
                               AND NOT EXISTS (SELECT 1 FROM detalle_pedido d JOIN productos pr ON pr.sku = d.sku
                                                WHERE d.id_pedido = p.id_pedido AND pr.requiere_envio)
                            """);
                }
                conn.commit();
                return emitidas;
            } catch (SQLException | RuntimeException e) {
                conn.rollback();
                throw e;
            }
        }
    }

    public static String normalizar(String codigo) {
        if (codigo == null) {
            throw ApiExcepcion.solicitudInvalida("Escribe el código de la tarjeta de regalo");
        }
        String limpio = codigo.toUpperCase().replaceAll("[\\s-]", "");
        if (!FORMATO.matcher(limpio).matches()) {
            throw ApiExcepcion.solicitudInvalida("El código de la tarjeta de regalo tiene 16 letras y números (ej. ABCD-EFGH-JKLM-NP23)");
        }
        return limpio;
    }

    int emitir(Connection conn, int idPedido) throws SQLException {
        String sql = """
                SELECT d.id_detalle, d.cantidad, d.precio_unitario
                  FROM detalle_pedido d
                  JOIN productos pr ON pr.sku = d.sku
                 WHERE d.id_pedido = ? AND pr.requiere_envio = FALSE
                   AND NOT EXISTS (SELECT 1 FROM tarjetas_regalo t WHERE t.id_detalle = d.id_detalle)
                """;
        List<int[]> renglones = new ArrayList<>();
        List<BigDecimal> montos = new ArrayList<>();
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, idPedido);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    renglones.add(new int[] {rs.getInt("id_detalle"), rs.getInt("cantidad")});
                    montos.add(rs.getBigDecimal("precio_unitario"));
                }
            }
        }
        String insertar = """
                INSERT INTO tarjetas_regalo (id_detalle, codigo_hash, codigo_cifrado, ultimos4, monto, saldo)
                VALUES (?, ?, ?, ?, ?, ?)
                """;
        int emitidas = 0;
        try (PreparedStatement ps = conn.prepareStatement(insertar)) {
            for (int i = 0; i < renglones.size(); i++) {
                for (int n = 0; n < renglones.get(i)[1]; n++) {
                    String codigo = generarCodigo();
                    ps.setInt(1, renglones.get(i)[0]);
                    ps.setString(2, Cifrado.sha256(codigo));
                    ps.setString(3, Cifrado.cifrar(codigo));
                    ps.setString(4, codigo.substring(LARGO - 4));
                    ps.setBigDecimal(5, montos.get(i));
                    ps.setBigDecimal(6, montos.get(i));
                    ps.executeUpdate();
                    emitidas++;
                }
            }
        }
        return emitidas;
    }

    boolean soloDigital(Connection conn, int idPedido) throws SQLException {
        String sql = """
                SELECT BOOL_AND(NOT pr.requiere_envio)
                  FROM detalle_pedido d JOIN productos pr ON pr.sku = d.sku
                 WHERE d.id_pedido = ?
                """;
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, idPedido);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next() && rs.getBoolean(1);
            }
        }
    }

    boolean incluyeTarjetas(Connection conn, int idPedido) throws SQLException {
        String sql = """
                SELECT 1 FROM detalle_pedido d JOIN productos pr ON pr.sku = d.sku
                 WHERE d.id_pedido = ? AND pr.requiere_envio = FALSE LIMIT 1
                """;
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, idPedido);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next();
            }
        }
    }

    TarjetaRegalo bloquear(Connection conn, String codigo) throws SQLException {
        try (PreparedStatement ps = conn.prepareStatement(SELECT_BASE + " WHERE t.codigo_hash = ? FOR UPDATE OF t")) {
            ps.setString(1, Cifrado.sha256(codigo));
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next() ? mapear(rs, false) : null;
            }
        }
    }

    void descontar(Connection conn, int idTarjeta, BigDecimal monto) throws SQLException {
        try (PreparedStatement ps = conn.prepareStatement(
                "UPDATE tarjetas_regalo SET saldo = saldo - ? WHERE id_tarjeta = ?")) {
            ps.setBigDecimal(1, monto);
            ps.setInt(2, idTarjeta);
            ps.executeUpdate();
        }
    }

    void alCancelar(Connection conn, int idPedido) throws SQLException {
        String reembolsar = """
                UPDATE tarjetas_regalo t
                   SET saldo = LEAST(t.monto, t.saldo + pg.monto)
                  FROM pagos pg
                 WHERE pg.id_pedido = ? AND pg.id_tarjeta_regalo = t.id_tarjeta
                """;
        String desactivar = """
                UPDATE tarjetas_regalo SET activa = FALSE
                 WHERE id_detalle IN (SELECT id_detalle FROM detalle_pedido WHERE id_pedido = ?)
                """;
        for (String sql : List.of(reembolsar, desactivar)) {
            try (PreparedStatement ps = conn.prepareStatement(sql)) {
                ps.setInt(1, idPedido);
                ps.executeUpdate();
            }
        }
    }

    public TarjetaRegalo consultar(String codigo) throws SQLException {
        try (Connection conn = ConexionDB.getConexion();
             PreparedStatement ps = conn.prepareStatement(SELECT_BASE + " WHERE t.codigo_hash = ?")) {
            ps.setString(1, Cifrado.sha256(codigo));
            try (ResultSet rs = ps.executeQuery()) {
                if (!rs.next()) {
                    return null;
                }
                TarjetaRegalo tarjeta = mapear(rs, false);
                tarjeta.setIdPedido(null);
                tarjeta.setIdTarjeta(null);
                return tarjeta;
            }
        }
    }

    List<TarjetaRegalo> listarPorPedido(Connection conn, int idPedido, boolean conCodigo) throws SQLException {
        List<TarjetaRegalo> tarjetas = new ArrayList<>();
        try (PreparedStatement ps = conn.prepareStatement(SELECT_BASE + " WHERE d.id_pedido = ? ORDER BY t.id_tarjeta")) {
            ps.setInt(1, idPedido);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    tarjetas.add(mapear(rs, conCodigo));
                }
            }
        }
        return tarjetas;
    }

    public static String formatear(String codigo) {
        return codigo.replaceAll("(.{4})(?!$)", "$1-");
    }

    private String generarCodigo() {
        StringBuilder codigo = new StringBuilder(LARGO);
        for (int i = 0; i < LARGO; i++) {
            codigo.append(ALFABETO.charAt(ALEATORIO.nextInt(ALFABETO.length())));
        }
        return codigo.toString();
    }

    private TarjetaRegalo mapear(ResultSet rs, boolean conCodigo) throws SQLException {
        TarjetaRegalo tarjeta = new TarjetaRegalo();
        tarjeta.setIdTarjeta(rs.getInt("id_tarjeta"));
        tarjeta.setIdPedido(rs.getInt("id_pedido"));
        tarjeta.setUltimos4(rs.getString("ultimos4"));
        tarjeta.setMonto(rs.getBigDecimal("monto"));
        tarjeta.setSaldo(rs.getBigDecimal("saldo"));
        tarjeta.setActiva(rs.getBoolean("activa"));
        tarjeta.setFechaEmision(rs.getObject("fecha_emision", LocalDateTime.class));
        if (conCodigo) {
            tarjeta.setCodigo(formatear(Cifrado.descifrar(rs.getString("codigo_cifrado"))));
        }
        return tarjeta;
    }
}
