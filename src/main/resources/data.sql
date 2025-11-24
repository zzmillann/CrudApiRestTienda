INSERT INTO productos (nombre, precio, categoria) VALUES ('Laptop', 1200.00, 'Electronica');
INSERT INTO productos (nombre, precio, categoria) VALUES ('Smartphone', 800.00, 'Electronica');
INSERT INTO productos (nombre, precio, categoria) VALUES ('Teclado Mecánico', 150.00, 'Accesorios');
INSERT INTO productos (nombre, precio, categoria) VALUES ('Monitor 24"', 220.00, 'Perifericos');
INSERT INTO productos (nombre, precio, categoria) VALUES ('Auriculares Inalámbricos', 95.00, 'Audio');
INSERT INTO productos (nombre, precio, categoria) VALUES ( 'Auriculares pololo', 15.00, 'Audio');

INSERT INTO compras(cliente, fecha, total) VALUES ('Carlos Perez', '2024-02-10 14:30:00', 1350.00);
INSERT INTO compras(cliente, fecha, total) VALUES ('Ana Gomez', '2024-02-01 14:40:00', 1020.00);
INSERT INTO compras(cliente, fecha, total) VALUES ('Luis Ramirez', '2024-02-10 14:50:00', 890.00);
INSERT INTO compras(cliente, fecha, total) VALUES ('Alejandro Ramirez', '2024-02-10 14:50:00', 1890.00);

-- Inserciones en la tabla compra_producto usando SELECT
-- Insertar manualmente las relaciones
INSERT INTO compra_producto (compra_id, producto_id) VALUES (1, 1);  -- Compra 1 -> Laptop
INSERT INTO compra_producto (compra_id, producto_id) VALUES (1, 3);  -- Compra 1 -> Teclado Mecánico
INSERT INTO compra_producto (compra_id, producto_id) VALUES (2, 2);  -- Compra 2 -> Smartphone
INSERT INTO compra_producto (compra_id, producto_id) VALUES (2, 4);  -- Compra 2 -> Monitor 24"
INSERT INTO compra_producto (compra_id, producto_id) VALUES (3, 5);  -- Compra 3 -> Auriculares Inalámbricos
INSERT INTO compra_producto (compra_id, producto_id) VALUES (3, 1);  -- Compra 3 -> Laptop




-- ==========================================
-- INITIAL DATA FOR USERS, ROLES AND RELATIONS
-- ==========================================

-- ---- ROLES ----
INSERT INTO roles (name, description) VALUES
                                          ('ROLE_ADMIN', 'System administrator with full access'),
                                          ('ROLE_USER', 'Registered customer with standard permissions'),
                                          ('ROLE_DELIVERY', 'Delivery personnel with limited access');

-- ---- USERS ----
-- Password = "1234" (BCrypt-hashed)
-- You can generate new hashes with new BCryptPasswordEncoder().encode("1234")

INSERT INTO users (username, password, full_name, email) VALUES
                                                             ('admin', '$2a$10$sE.gGqPd76mGsgz9VUH1.OzX2k8cAGtQtUGvmUNw7dTXHDnI5rA2K', 'System Administrator', 'admin@foodexpress.com'),
                                                             ('john',  '$2a$10$sE.gGqPd76mGsgz9VUH1.OzX2k8cAGtQtUGvmUNw7dTXHDnI5rA2K', 'John Doe', 'john@foodexpress.com'),
                                                             ('emma',  '$2a$10$sE.gGqPd76mGsgz9VUH1.OzX2k8cAGtQtUGvmUNw7dTXHDnI5rA2K', 'Emma Stone', 'emma@foodexpress.com');

-- ---- USERS_ROLES ----
-- Because IDs are auto-generated, we must reference them dynamically.
-- H2 supports subqueries in INSERT for this purpose.

INSERT INTO users_roles (user_id, role_id)
SELECT u.id, r.id FROM users u, roles r
WHERE u.username = 'admin' AND r.name = 'ROLE_ADMIN';

INSERT INTO users_roles (user_id, role_id)
SELECT u.id, r.id FROM users u, roles r
WHERE u.username = 'admin' AND r.name = 'ROLE_USER';

INSERT INTO users_roles (user_id, role_id)
SELECT u.id, r.id FROM users u, roles r
WHERE u.username = 'john' AND r.name = 'ROLE_USER';

INSERT INTO users_roles (user_id, role_id)
SELECT u.id, r.id FROM users u, roles r
WHERE u.username = 'emma' AND r.name = 'ROLE_DELIVERY';