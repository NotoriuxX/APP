-- Datos de prueba INVENTADOS para levantar la app en local.
-- Ninguna persona ni RUT es real. Usuario demo: demo@ejemplo.cl / demo1234
USE inventario;
SET NAMES utf8mb4;

INSERT INTO usuarios (id, nombre, apellido, email, rut, password, rol_global, tiene_acceso, estado_acceso) VALUES
  (1, 'Ana', 'Demo', 'demo@ejemplo.cl', '11.111.111-1', '$2b$10$LnwL2dnMhIcQtf3VHlhty.jJYRD3hnQFVB1aWaH5u4lQ3/ABp1phW', 'propietario', TRUE, 'activo');
INSERT INTO grupos (id, nombre, descripcion, propietario_id) VALUES (1, 'Empresa Demo', 'Grupo de prueba', 1);
INSERT INTO usuarios_grupos (usuario_id, grupo_id, rol_id, estado) VALUES (1, 1, (SELECT id FROM roles WHERE nombre='propietario'), 'activo');
INSERT INTO departamentos (id, nombre, grupo_id, descripcion) VALUES
  (1, 'Administración', 1, 'Departamento de prueba'),
  (2, 'Bodega', 1, 'Departamento de prueba'),
  (3, 'Ventas', 1, 'Departamento de prueba'),
  (4, 'Soporte TI', 1, 'Departamento de prueba');
INSERT INTO usuarios (id, nombre, apellido, email, rut, rol_global, tiene_acceso, estado_acceso) VALUES
  (2, 'Bruno', 'Prueba', 'bruno.prueba@ejemplo.cl', '20.100.200-0', 'trabajador', FALSE, 'nunca_tuvo'),
  (3, 'Carla', 'Ejemplo', 'carla.ejemplo@ejemplo.cl', '21.111.207-1', 'trabajador', FALSE, 'nunca_tuvo'),
  (4, 'Diego', 'Ficticio', 'diego.ficticio@ejemplo.cl', '22.122.214-2', 'trabajador', FALSE, 'nunca_tuvo'),
  (5, 'Elena', 'Muestra', 'elena.muestra@ejemplo.cl', '23.133.221-3', 'trabajador', FALSE, 'nunca_tuvo'),
  (6, 'Felipe', 'Demo', 'felipe.demo@ejemplo.cl', '24.144.228-4', 'trabajador', FALSE, 'nunca_tuvo'),
  (7, 'Gabriela', 'Test', 'gabriela.test@ejemplo.cl', '25.155.235-5', 'trabajador', FALSE, 'nunca_tuvo'),
  (8, 'Hugo', 'Simulado', 'hugo.simulado@ejemplo.cl', '26.166.242-6', 'trabajador', FALSE, 'nunca_tuvo'),
  (9, 'Irene', 'Inventado', 'irene.inventado@ejemplo.cl', '27.177.249-7', 'trabajador', FALSE, 'nunca_tuvo');
INSERT INTO trabajadores (usuario_id, grupo_id, cargo, departamento, departamento_id, activo, es_propietario) VALUES
  (1, 1, 'Dueña', 'Administración', 1, TRUE, TRUE),
  (2, 1, 'Bodeguero', 'Administración', 1, TRUE, FALSE),
  (3, 1, 'Vendedor', 'Bodega', 2, TRUE, FALSE),
  (4, 1, 'Asistente administrativo', 'Ventas', 3, TRUE, FALSE),
  (5, 1, 'Técnico de soporte', 'Soporte TI', 4, TRUE, FALSE),
  (6, 1, 'Jefe de ventas', 'Administración', 1, TRUE, FALSE),
  (7, 1, 'Contador', 'Bodega', 2, TRUE, FALSE),
  (8, 1, 'Recepcionista', 'Ventas', 3, TRUE, FALSE),
  (9, 1, 'Analista', 'Soporte TI', 4, FALSE, FALSE);
UPDATE usuarios u JOIN trabajadores t ON t.usuario_id = u.id SET u.trabajador_id = t.id;

-- Registros de fotocopias de los últimos 60 días
INSERT INTO fotocopias (cantidad, multiplicador, tipo, tipo_hoja_id, doble_hoja, comentario, total_hojas, usuario_id, grupo_id, registrado_en) VALUES
  (20, 1, 'color', (SELECT id FROM tipos_hoja ORDER BY id LIMIT 2,1), TRUE, 'Contratos', 10, 1, 1, '2026-10-20 02:00:00'),
  (20, 3, 'bn', (SELECT id FROM tipos_hoja ORDER BY id LIMIT 3,1), TRUE, 'Listas de precios', 30, 1, 1, '2026-12-06 04:00:00'),
  (5, 1, 'bn', (SELECT id FROM tipos_hoja ORDER BY id LIMIT 3,1), FALSE, 'Facturas', 5, 1, 1, '2026-10-20 09:00:00'),
  (50, 3, 'bn', (SELECT id FROM tipos_hoja ORDER BY id LIMIT 3,1), FALSE, 'Guías de despacho', 150, 1, 1, '2026-12-08 07:00:00'),
  (40, 1, 'bn', (SELECT id FROM tipos_hoja ORDER BY id LIMIT 1,1), TRUE, 'Material de capacitación', 20, 1, 1, '2026-12-04 06:00:00'),
  (5, 3, 'bn', (SELECT id FROM tipos_hoja ORDER BY id LIMIT 0,1), TRUE, 'Guías de despacho', 9, 1, 1, '2026-10-27 09:00:00'),
  (40, 1, 'color', (SELECT id FROM tipos_hoja ORDER BY id LIMIT 2,1), FALSE, '', 40, 1, 1, '2026-10-23 05:00:00'),
  (40, 2, 'bn', (SELECT id FROM tipos_hoja ORDER BY id LIMIT 0,1), TRUE, 'Contratos', 40, 1, 1, '2026-11-30 07:00:00'),
  (40, 1, 'color', (SELECT id FROM tipos_hoja ORDER BY id LIMIT 0,1), FALSE, 'Contratos', 40, 1, 1, '2026-11-23 09:00:00'),
  (40, 2, 'bn', (SELECT id FROM tipos_hoja ORDER BY id LIMIT 0,1), TRUE, 'Guías de despacho', 40, 1, 1, '2026-11-10 04:00:00'),
  (50, 1, 'bn', (SELECT id FROM tipos_hoja ORDER BY id LIMIT 0,1), FALSE, '', 50, 1, 1, '2026-11-03 03:00:00'),
  (5, 1, 'bn', (SELECT id FROM tipos_hoja ORDER BY id LIMIT 1,1), FALSE, 'Afiches', 5, 1, 1, '2026-12-07 10:00:00'),
  (50, 3, 'color', (SELECT id FROM tipos_hoja ORDER BY id LIMIT 0,1), FALSE, 'Guías de despacho', 150, 1, 1, '2026-10-16 05:00:00'),
  (25, 1, 'bn', (SELECT id FROM tipos_hoja ORDER BY id LIMIT 3,1), TRUE, 'Afiches', 13, 1, 1, '2026-12-08 07:00:00'),
  (10, 1, 'color', (SELECT id FROM tipos_hoja ORDER BY id LIMIT 1,1), FALSE, 'Material de capacitación', 10, 1, 1, '2026-11-10 09:00:00'),
  (25, 2, 'bn', (SELECT id FROM tipos_hoja ORDER BY id LIMIT 0,1), FALSE, 'Afiches', 50, 1, 1, '2026-10-17 02:00:00'),
  (50, 2, 'bn', (SELECT id FROM tipos_hoja ORDER BY id LIMIT 2,1), FALSE, 'Contratos', 100, 1, 1, '2026-11-27 08:00:00'),
  (10, 1, 'bn', (SELECT id FROM tipos_hoja ORDER BY id LIMIT 2,1), TRUE, 'Afiches', 5, 1, 1, '2026-11-10 08:00:00'),
  (20, 1, 'bn', (SELECT id FROM tipos_hoja ORDER BY id LIMIT 1,1), FALSE, 'Material de capacitación', 20, 1, 1, '2026-11-02 05:00:00'),
  (50, 3, 'bn', (SELECT id FROM tipos_hoja ORDER BY id LIMIT 1,1), FALSE, 'Listas de precios', 150, 1, 1, '2026-10-23 02:00:00'),
  (25, 2, 'color', (SELECT id FROM tipos_hoja ORDER BY id LIMIT 0,1), FALSE, 'Facturas', 50, 1, 1, '2026-11-16 10:00:00'),
  (5, 1, 'color', (SELECT id FROM tipos_hoja ORDER BY id LIMIT 0,1), TRUE, 'Contratos', 3, 1, 1, '2026-11-03 10:00:00'),
  (5, 3, 'bn', (SELECT id FROM tipos_hoja ORDER BY id LIMIT 3,1), TRUE, 'Contratos', 9, 1, 1, '2026-11-18 10:00:00'),
  (100, 1, 'color', (SELECT id FROM tipos_hoja ORDER BY id LIMIT 0,1), FALSE, '', 100, 1, 1, '2026-11-19 05:00:00'),
  (5, 1, 'color', (SELECT id FROM tipos_hoja ORDER BY id LIMIT 1,1), FALSE, 'Material de capacitación', 5, 1, 1, '2026-11-22 09:00:00'),
  (5, 1, 'bn', (SELECT id FROM tipos_hoja ORDER BY id LIMIT 1,1), FALSE, 'Guías de despacho', 5, 1, 1, '2026-12-01 02:00:00'),
  (10, 3, 'bn', (SELECT id FROM tipos_hoja ORDER BY id LIMIT 0,1), FALSE, 'Afiches', 30, 1, 1, '2026-10-14 10:00:00'),
  (50, 1, 'bn', (SELECT id FROM tipos_hoja ORDER BY id LIMIT 3,1), FALSE, 'Facturas', 50, 1, 1, '2026-12-01 05:00:00'),
  (40, 3, 'bn', (SELECT id FROM tipos_hoja ORDER BY id LIMIT 2,1), TRUE, 'Facturas', 60, 1, 1, '2026-10-21 07:00:00'),
  (100, 2, 'bn', (SELECT id FROM tipos_hoja ORDER BY id LIMIT 0,1), FALSE, 'Guías de despacho', 200, 1, 1, '2026-11-19 10:00:00'),
  (100, 1, 'color', (SELECT id FROM tipos_hoja ORDER BY id LIMIT 0,1), TRUE, '', 50, 1, 1, '2026-11-03 05:00:00'),
  (100, 1, 'bn', (SELECT id FROM tipos_hoja ORDER BY id LIMIT 0,1), TRUE, 'Facturas', 50, 1, 1, '2026-11-27 03:00:00'),
  (20, 1, 'color', (SELECT id FROM tipos_hoja ORDER BY id LIMIT 3,1), FALSE, '', 20, 1, 1, '2026-11-02 10:00:00'),
  (50, 1, 'bn', (SELECT id FROM tipos_hoja ORDER BY id LIMIT 2,1), TRUE, '', 25, 1, 1, '2026-11-17 07:00:00'),
  (10, 2, 'bn', (SELECT id FROM tipos_hoja ORDER BY id LIMIT 0,1), FALSE, '', 20, 1, 1, '2026-10-26 04:00:00'),
  (25, 1, 'bn', (SELECT id FROM tipos_hoja ORDER BY id LIMIT 0,1), FALSE, '', 25, 1, 1, '2026-12-10 08:00:00'),
  (100, 1, 'color', (SELECT id FROM tipos_hoja ORDER BY id LIMIT 2,1), FALSE, 'Material de capacitación', 100, 1, 1, '2026-12-02 02:00:00'),
  (5, 1, 'bn', (SELECT id FROM tipos_hoja ORDER BY id LIMIT 3,1), FALSE, 'Facturas', 5, 1, 1, '2026-12-03 04:00:00'),
  (100, 1, 'bn', (SELECT id FROM tipos_hoja ORDER BY id LIMIT 0,1), TRUE, 'Informe mensual', 50, 1, 1, '2026-11-09 07:00:00'),
  (20, 3, 'color', (SELECT id FROM tipos_hoja ORDER BY id LIMIT 0,1), TRUE, '', 30, 1, 1, '2026-10-25 05:00:00'),
  (50, 3, 'color', (SELECT id FROM tipos_hoja ORDER BY id LIMIT 3,1), TRUE, 'Guías de despacho', 75, 1, 1, '2026-12-02 02:00:00'),
  (100, 2, 'bn', (SELECT id FROM tipos_hoja ORDER BY id LIMIT 3,1), TRUE, 'Material de capacitación', 100, 1, 1, '2026-10-21 08:00:00'),
  (10, 2, 'bn', (SELECT id FROM tipos_hoja ORDER BY id LIMIT 3,1), TRUE, '', 10, 1, 1, '2026-10-29 02:00:00'),
  (100, 1, 'bn', (SELECT id FROM tipos_hoja ORDER BY id LIMIT 0,1), TRUE, '', 50, 1, 1, '2026-12-09 09:00:00'),
  (40, 1, 'bn', (SELECT id FROM tipos_hoja ORDER BY id LIMIT 1,1), FALSE, 'Facturas', 40, 1, 1, '2026-11-09 02:00:00');
