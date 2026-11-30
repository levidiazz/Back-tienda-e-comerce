-- =====================================================================
-- Tarjetas de regalo que sí funcionan
-- (el backend lo aplica solo al arrancar; este archivo es para correrlo
--  a mano en una base que ya tiene datos. No borra nada.)
-- =====================================================================

CREATE TABLE IF NOT EXISTS tarjetas_regalo (
    id_tarjeta      INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    id_detalle      INT           NOT NULL,          -- renglón del pedido con que se compró
    codigo_hash     CHAR(64)      NOT NULL UNIQUE,   -- SHA-256 del código, para buscarlo
    codigo_cifrado  VARCHAR(255)  NOT NULL,          -- el código cifrado con AES para mostrárselo al comprador
    ultimos4        CHAR(4)       NOT NULL,
    monto           NUMERIC(10,2) NOT NULL,
    saldo           NUMERIC(10,2) NOT NULL,
    activa          BOOLEAN       NOT NULL DEFAULT TRUE,
    fecha_emision   TIMESTAMP     NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_regalo_monto CHECK (monto > 0),
    CONSTRAINT chk_regalo_saldo CHECK (saldo >= 0 AND saldo <= monto),
    CONSTRAINT fk_regalo_detalle FOREIGN KEY (id_detalle)
        REFERENCES detalle_pedido(id_detalle) ON UPDATE CASCADE ON DELETE RESTRICT
);

-- Si un pedido se paga con tarjeta de regalo, aquí queda cuál se usó
ALTER TABLE pagos ADD COLUMN IF NOT EXISTS id_tarjeta_regalo INT;
DO $$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_constraint WHERE conname = 'fk_pago_tarjeta_regalo') THEN
        ALTER TABLE pagos ADD CONSTRAINT fk_pago_tarjeta_regalo FOREIGN KEY (id_tarjeta_regalo)
            REFERENCES tarjetas_regalo(id_tarjeta) ON UPDATE CASCADE ON DELETE RESTRICT;
    END IF;
END $$;

INSERT INTO metodos_pago (nombre) VALUES ('Tarjeta de regalo') ON CONFLICT (nombre) DO NOTHING;

UPDATE productos
   SET descripcion = 'Al pagar recibes el código en el detalle de tu pedido. Se usa como forma de pago en la tienda.'
 WHERE requiere_envio = FALSE AND descripcion = 'Código que se envía por correo';

-- Los códigos de los pedidos ya pagados se generan desde Java al arrancar,
-- porque el código se cifra con la clave de db.properties.

-- Un pedido que solo trae tarjetas de regalo no se envía: al pagarse queda entregado
UPDATE pedidos p SET estado = 'entregado'
 WHERE p.estado = 'pagado'
   AND EXISTS (SELECT 1 FROM detalle_pedido d WHERE d.id_pedido = p.id_pedido)
   AND NOT EXISTS (SELECT 1 FROM detalle_pedido d JOIN productos pr ON pr.sku = d.sku
                    WHERE d.id_pedido = p.id_pedido AND pr.requiere_envio);
