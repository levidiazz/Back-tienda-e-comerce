# Tienda en línea · Backend

Proyecto de Programación Web · Instituto Tecnológico de Oaxaca · Grupo 7SA · Equipo 3

Docente: Anaya Bautista Guadalupe Berenice

## Integrantes

| Integrante | GitHub |
|---|---|
| Pérez Díaz Levi Raúl | [levidiazz](https://github.com/levidiazz) |
| López Trujillo Josué Saúl | [Saul-LT](https://github.com/Saul-LT) |
| Pablo Zenón Ángel Raymundo | [Angel-Zenon](https://github.com/Angel-Zenon) |
| Díaz Reyes Jonathan Eleazar | [Jonathan-EDR](https://github.com/Jonathan-EDR) |

## Tecnologías

**Backend**
- Java 17
- Jakarta Servlets 6.0 sobre Apache Tomcat 10.1
- JDBC con pool de conexiones HikariCP 6.2
- PostgreSQL (driver 42.7)
- Jackson 2.18 para JSON
- BCrypt para las contraseñas y AES para cifrar datos personales
- Maven y NetBeans

**Base de datos**
- PostgreSQL con 17 tablas, vistas y triggers (descuento de stock y validación de mayoría de edad)

**Frontend**
- Angular 19 ([levidiazz/tienda-ecommerce](https://github.com/levidiazz/tienda-ecommerce))

**Despliegue y pruebas**
- Backend y base de datos en Render (Docker): https://back-tienda-e-comerce-2lec.onrender.com
- Frontend en Cloudflare Pages: https://tienda-ecommerce.pages.dev
- Postman para probar la API

## Cuentas de prueba

Contraseña de todas las cuentas: **Tienda2026**

| Correo | Rol | Para qué sirve |
|---|---|---|
| admin@tienda.com | Administrador | Panel completo, puede cambiar usuarios |
| laura@tienda.com | Empleado | Panel sin permiso para cambiar usuarios |
| carlos@correo.com | Cliente | Pedidos, direcciones y reseñas |
| fernanda@correo.com | Cliente | Pedidos entregados y uno pagado |
| sofia@correo.com | Cliente | Tiene un pedido pendiente (probar eliminar cuenta) |
| diego@correo.com | Cliente | Menor de edad (no puede comprar mezcal) |
| roberto@correo.com | Cliente | Cuenta bloqueada |
| maria@correo.com, jose@correo.com, ana@correo.com | Cliente | Clientes con datos de prueba |

**Datos de pago de prueba**
- Tarjeta: 4242 4242 4242 4242, cualquier fecha futura, CVV 123
- PayPal: folio PAYID-9KQ21XYZ
- Tarjeta de regalo: compra una (DIG-200, DIG-500 o DIG-1000) y usa el código que aparece en el detalle del pedido

## Tarjetas de regalo

- Al pagar un pedido que trae tarjetas de regalo se genera un código de 16 caracteres por cada tarjeta (ej. `ABCD-EFGH-JKLM-NP23`). Se guarda cifrado con AES y se busca por su hash SHA-256.
- Si el pedido solo trae tarjetas de regalo, pasa directo a **entregado** (no se envía nada).
- El código se usa como método de pago "Tarjeta de regalo". El saldo debe cubrir el total; lo que sobra queda en la tarjeta.
- No se pueden comprar tarjetas de regalo con otra tarjeta de regalo.
- Si se cancela un pedido pagado con tarjeta de regalo, el saldo regresa. Si se cancela el pedido con el que se compró la tarjeta, la tarjeta se desactiva.
- Tras 5 códigos equivocados seguidos se bloquea el intento por 15 minutos.
- `POST /api/tarjetas-regalo/consulta` con `{"codigoRegalo": "..."}` (con sesión) consulta el saldo.
- La tabla `tarjetas_regalo` se crea sola al arrancar el backend; también está en `sql/05_tarjetas_regalo.sql`.

## Correo para recuperar la contraseña

Render (plan gratis) bloquea los puertos SMTP, así que el correo se manda por la API HTTP de Brevo (300 correos gratis al día).

Variables de entorno en Render:

| Variable | Valor |
|---|---|
| `CORREO_CLAVE` | La API key de Brevo (empieza con `xkeysib-`) |
| `CORREO_REMITENTE` | El correo verificado como remitente en Brevo |
| `APP_URL` | `https://tienda-ecommerce.pages.dev` (es el valor por defecto) |

El enlace vence en 30 minutos y sirve una sola vez. Se manda como máximo un correo por minuto a la misma dirección. Si `CORREO_CLAVE` no está configurada, el enlace se escribe en la consola de Tomcat.

## Cifrado de las peticiones

Además de HTTPS, los datos viajan cifrados dentro de cada petición, así que en las herramientas de desarrollador del navegador (pestaña Network) no se ven en texto plano:

1. Angular pide la clave pública RSA del servidor: `GET /api/seguridad/clave`.
2. Genera una clave AES-256 para la pestaña, la cifra con RSA-OAEP (SHA-256) y la manda en el encabezado `X-Cifrado`.
3. Los cuerpos JSON van como `{"iv": "...", "datos": "..."}` cifrados con AES-GCM, de ida y de regreso. Si alguien altera el cuerpo, el servidor lo rechaza.
4. Si el servidor se reinicia y cambia su clave, responde 412 y Angular repite la petición con la clave nueva.

Lo hacen `core/cifrado.ts` en el front y `ApiFiltro` + `CifradoTransporte` en el back. Las peticiones sin el encabezado `X-Cifrado` (por ejemplo, desde Postman) siguen funcionando en texto plano; para exigir cifrado en todas, pon la variable `CIFRADO_OBLIGATORIO=true`.
