CREATE DATABASE IF NOT EXISTS ms_productos CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE ms_productos;

CREATE TABLE IF NOT EXISTS categorias (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL UNIQUE,
    descripcion TEXT NULL,
    created_at TIMESTAMP NULL DEFAULT NULL,
    updated_at TIMESTAMP NULL DEFAULT NULL
);

CREATE TABLE IF NOT EXISTS productos (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(150) NOT NULL,
    descripcion TEXT NULL,
    precio DECIMAL(10,2) NOT NULL,
    disponible BOOLEAN DEFAULT TRUE,
    categoria_id BIGINT UNSIGNED NOT NULL,
    created_at TIMESTAMP NULL DEFAULT NULL,
    updated_at TIMESTAMP NULL DEFAULT NULL,
    CONSTRAINT fk_productos_categorias
        FOREIGN KEY (categoria_id)
        REFERENCES categorias(id)
);

INSERT INTO categorias (nombre, descripcion, created_at, updated_at) VALUES
('Rolls Especiales', 'Makimonos y rolls de la casa Salmón', NOW(), NOW()),
('Nigiri & Sashimi', 'Cortes frescos de salmón y atún del día', NOW(), NOW()),
('Entradas Japonesas', 'Gyozas, edamames y tempuras', NOW(), NOW()),
('Bebidas Orientales', 'Té matcha, ramune y bebidas de la casa', NOW(), NOW());

INSERT INTO productos (nombre, descripcion, precio, disponible, categoria_id, created_at, updated_at) VALUES
('Salmón Acevichado Roll', 'Relleno de langostino tempura, aguacate y topping de salmón en salsa acevichada', 34000, TRUE, 1, NOW(), NOW()),
('Spicy Tuna Roll', 'Atún fresco con mayonesa picante, cebollín y ajonjolí tostado', 31000, TRUE, 1, NOW(), NOW()),
('Dragon Roll', 'Anguila glaseada, pepino y aguacate con salsa teriyaki', 36000, TRUE, 1, NOW(), NOW()),
('Sashimi de Salmón (6 cortes)', 'Láminas frescas de salmón premium del Atlántico', 28000, TRUE, 2, NOW(), NOW()),
('Gyozas de Cerdo (5 uds)', 'Empanadillas japonesas selladas al vapor y plancha', 18000, TRUE, 3, NOW(), NOW()),
('Té Matcha Frío', 'Té verde japonés ceremonial con un toque de miel', 11000, TRUE, 4, NOW(), NOW());