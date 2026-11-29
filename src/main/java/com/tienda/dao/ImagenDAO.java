package com.tienda.dao;

import com.tienda.conexion.ConexionDB;
import com.tienda.modelos.Imagen;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Types;

public class ImagenDAO {

    public Imagen guardar(String tipo, byte[] datos, Integer idUsuario) throws SQLException {
        String sql = """
                INSERT INTO imagenes (tipo, datos, tamano, id_usuario)
                VALUES (?, ?, ?, ?)
                RETURNING id_imagen
                """;
        try (Connection conn = ConexionDB.getConexion();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, tipo);
            ps.setBytes(2, datos);
            ps.setInt(3, datos.length);
            if (idUsuario == null) {
                ps.setNull(4, Types.INTEGER);
            } else {
                ps.setInt(4, idUsuario);
            }
            try (ResultSet rs = ps.executeQuery()) {
                rs.next();
                return new Imagen(rs.getInt(1), tipo, null);
            }
        }
    }

    public Imagen buscar(int idImagen) throws SQLException {
        String sql = "SELECT tipo, datos FROM imagenes WHERE id_imagen = ?";
        try (Connection conn = ConexionDB.getConexion();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, idImagen);
            try (ResultSet rs = ps.executeQuery()) {
                if (!rs.next()) {
                    return null;
                }
                return new Imagen(idImagen, rs.getString("tipo"), rs.getBytes("datos"));
            }
        }
    }
}
