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
- PostgreSQL con 16 tablas, vistas y triggers (descuento de stock y validación de mayoría de edad)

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
