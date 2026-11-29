-- =====================================================================
-- Agrega la tabla imagenes a una base que ya tiene datos
-- (ejecutar una sola vez, después de 01, 02 y 03; no borra nada)
-- =====================================================================
CREATE TABLE IF NOT EXISTS imagenes (
    id_imagen       INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    tipo            VARCHAR(20) NOT NULL,
    datos           BYTEA       NOT NULL,
    tamano          INT         NOT NULL,
    id_usuario      INT,
    fecha_subida    TIMESTAMP   NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_imagen_tipo   CHECK (tipo IN ('image/jpeg','image/png','image/webp')),
    CONSTRAINT chk_imagen_tamano CHECK (tamano > 0 AND tamano <= 2097152),
    CONSTRAINT fk_imagen_usuario FOREIGN KEY (id_usuario)
        REFERENCES usuarios(id_usuario) ON UPDATE CASCADE ON DELETE SET NULL
);
