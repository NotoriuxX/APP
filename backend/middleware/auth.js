// backend/middleware/auth.js
// Único control de login para toda la API.
// Lee el token "Bearer <jwt>" y lo valida con SECRET_KEY.
const jwt = require('jsonwebtoken');

function getSecretKey() {
  const secret = process.env.SECRET_KEY;
  if (!secret) {
    // Sin clave no se puede validar nada: nunca usar una clave por defecto.
    throw new Error('SECRET_KEY no está definido en el entorno');
  }
  return secret;
}

function requireAuth(req, res, next) {
  const authHeader = req.headers.authorization || '';
  if (!authHeader.startsWith('Bearer ')) {
    return res.status(401).json({
      message: 'Token no proporcionado',
      error: 'Token requerido',
    });
  }

  const token = authHeader.substring(7);
  try {
    const decoded = jwt.verify(token, getSecretKey());
    // Algunas rutas leen req.usuario y otras req.user: se dejan ambos.
    req.usuario = decoded;
    req.user = decoded;
    return next();
  } catch (err) {
    return res.status(401).json({
      message: 'Token inválido o expirado',
      error: 'Token inválido',
    });
  }
}

module.exports = { requireAuth, getSecretKey };
