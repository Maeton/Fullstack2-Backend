-- ============================================================
-- Datos semilla — Huerto Hogar
-- Se ejecuta automáticamente al arrancar gracias a:
--   spring.sql.init.mode=always
-- Las tablas las crea Hibernate (ddl-auto=create-drop o update)
-- ANTES que este script corra.
-- ============================================================

-- ── Usuarios ────────────────────────────────────────────────
-- Contraseñas hasheadas con BCrypt (cost 10):
--   Admin123!      → ver hash abajo
--   Vendedor123!   → ver hash abajo
--   Cliente123!    → ver hash abajo

MERGE INTO usuarios (id, nombre, email, password, telefono, direccion, rol, activo, fecha_registro)
KEY (email)
VALUES
  (1, 'Administrador Huerto', 'admin@huerto.cl',
   '$2b$10$01.Bvb/f8f3ypm5FJUgWmu4ZZHGtvRa1nrqGGfUBXwCYJKIN5AZiO',
   '+56911111111', 'Av. Providencia 1234, Santiago',
   'ADMIN', TRUE, NOW()),

  (2, 'Vendedor Huerto', 'vendedor@huerto.cl',
   '$2b$10$NtJVcO6KIOk8D5kcLtP7v.ikOqS0IbnoRuYTKErw6sf037H2XQasm',
   '+56922222222', 'Av. Vicuña Mackenna 5678, Santiago',
   'VENDEDOR', TRUE, NOW()),

  (3, 'Cliente Huerto', 'cliente@huerto.cl',
   '$2b$10$wg3QyjntEKwPCoKbth2jb.q3B3377SmISESMaW8dNLRH6vup/lSQO',
   '+56933333333', 'Av. Matta 910, Santiago',
   'CLIENTE', TRUE, NOW());

-- ── Productos ───────────────────────────────────────────────
-- vendedor_id = 2 (Vendedor Huerto)

MERGE INTO productos (id, nombre, descripcion, precio, stock, categoria, imagen_url, activo, vendedor_id, creado_en, actualizado_en)
KEY (id)
VALUES
  (1, 'Manzanas Fuji',  'Manzanas Fuji crujientes y dulces.',  1200.00, 150, 'Frutas', 'manzanasfuji.jpg', TRUE, 2, NOW(), NOW()),
  (2, 'Naranjas',       'Jugosas y ricas en vitamina C.',       1000.00, 200, 'Frutas', 'naranja.jpg',      TRUE, 2, NOW(), NOW()),
  (3, 'Plátanos',       'Plátanos maduros y dulces.',            800.00, 250, 'Frutas', 'platanos.jpg',     TRUE, 2, NOW(), NOW()),
  (4, 'Pomelo',         'Pomelo fresco y jugoso.',              2150.00,  50, 'Frutas', 'pomelo.jpg',       TRUE, 2, NOW(), NOW()),
  (5, 'Palta',          'Palta fresca y cremosa.',              6290.00,  50, 'Frutas', 'aguacate.jpg',     TRUE, 2, NOW(), NOW()),
  (6, 'Mango',          'Mango fresco y jugoso.',               2990.00,  50, 'Frutas', 'mango.jpg',        TRUE, 2, NOW(), NOW());

-- Reiniciar secuencias IDENTITY para que nuevos registros no colisionen con los IDs semilla
ALTER TABLE usuarios ALTER COLUMN id RESTART WITH 4;
ALTER TABLE productos ALTER COLUMN id RESTART WITH 7;
