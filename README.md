# Inventario Black

App de inventario con frontend en React (`frontend/`), API en Express (`backend/`) y MySQL.

## Cómo levantarla

1. Copia `.env.example` como `.env` y `backend/.env.example` como `backend/.env`, y completa tus claves.
   Los `.env` nunca se suben al repo.
2. Con Docker: `docker compose up`. La API queda en `http://localhost:3300` y la app en `http://localhost:3000`.
3. Sin Docker: `npm install` y `npm start` dentro de `backend/` y luego dentro de `frontend/`.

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
