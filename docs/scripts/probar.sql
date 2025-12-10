-- Insertar funciones (permisos)
INSERT INTO funciones (fncod, fndsc, fnest, fntyp) VALUES
('PRODUCTOS_ADMIN', 'Acceso total a productos', 'ACT', 'FNC'),
('PRODUCTOS_INSERTAR', 'Insertar productos', 'ACT', 'FNC'),
('PRODUCTOS_MODIFICAR', 'Modificar productos', 'ACT', 'FNC'),
('PRODUCTOS_ELIMINAR', 'Eliminar productos', 'ACT', 'FNC');

-- Insertar roles
INSERT INTO roles (rolescod, rolesdsc, rolesest) VALUES
('ADMIN', 'Administrador', 'ACT'),
('USER', 'Usuario Normal', 'ACT');

-- Asignar funciones al rol ADMIN
INSERT INTO funciones_roles (rolescod, fncod, fnrolest, fnexp) VALUES
('ADMIN', 'PRODUCTOS_ADMIN', 'ACT', NULL),
('ADMIN', 'PRODUCTOS_INSERTAR', 'ACT', NULL),
('ADMIN', 'PRODUCTOS_MODIFICAR', 'ACT', NULL),
('ADMIN', 'PRODUCTOS_ELIMINAR', 'ACT', NULL);

-- Asignar rol ADMIN a usuario con usercod = 1 (ajusta según corresponda)
INSERT INTO roles_usuarios (usercod, rolescod, roleuserest, roleuserfch, roleuserexp) VALUES
(1, 'ADMIN', 'ACT', NOW(), NULL);
