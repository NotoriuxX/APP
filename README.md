# Inventario Black

App de inventario con frontend en React (`frontend/`), API en Express (`backend/`) y MySQL.

## Cómo levantarla

1. Copia `.env.example` como `.env` y `backend/.env.example` como `backend/.env`, y completa tus claves.
   Los `.env` nunca se suben al repo.
2. Con Docker: `docker compose up`. La base se crea con `db/init/schema.sql` y se llena con
   datos inventados de `db/init/z_datos_demo.sql`. La API queda en `http://localhost:3300`
   y la app en `http://localhost:3000`.
3. Sin Docker, con MySQL o MariaDB instalado:
   ```
   mysql -u root -p --default-character-set=utf8mb4 < db/init/schema.sql
   mysql -u root -p --default-character-set=utf8mb4 < db/init/z_datos_demo.sql
   cd backend && npm install && npm start
   cd frontend && npm install && npm start
   ```

## Usuario de prueba

`demo@ejemplo.cl` con clave `demo1234`. Es dueña del grupo "Empresa Demo", con 9 trabajadores
y 45 registros de fotocopias. Todos los nombres y RUT son inventados.
Para usar la app con datos reales, no cargues `z_datos_demo.sql`.

## Login

Toda la API bajo `/api` exige un token, salvo login, registro y los datos del propio usuario.
El control está en un solo lugar: `backend/middleware/auth.js`.
Si falta `SECRET_KEY`, el servidor no arranca.

## Plan por módulos

1. Limpieza y seguridad (este cambio).
2. Acceso: usuarios, roles y permisos en un esquema simple.
3. Inventario: ítems, categorías, ubicaciones y estados, con sus tablas en `db/init/schema.sql`.
4. Trabajadores: una sola ruta y la pantalla dividida en partes.
5. Fotocopias e impresiones: una sola versión.
6. Dashboard: al final, leyendo de los demás módulos.
