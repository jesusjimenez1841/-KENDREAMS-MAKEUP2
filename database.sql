-- ============================================================
--  KENDREAMS MAKEUP — Base de datos MySQL
--  Ejecuta este archivo en tu servidor MySQL:
--  mysql -u root -p < database.sql
-- ============================================================

CREATE DATABASE IF NOT EXISTS kendreams CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE kendreams;

-- ── USUARIOS ────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS usuarios (
    id          INT AUTO_INCREMENT PRIMARY KEY,
    nombre      VARCHAR(100) NOT NULL,
    email       VARCHAR(150) NOT NULL UNIQUE,
    password    VARCHAR(255) NOT NULL,          -- bcrypt hash
    rol         ENUM('cliente','admin') DEFAULT 'cliente',
    creado_en   DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- ── CATEGORÍAS ──────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS categorias (
    id          INT AUTO_INCREMENT PRIMARY KEY,
    nombre      VARCHAR(80)  NOT NULL UNIQUE,
    slug        VARCHAR(80)  NOT NULL UNIQUE,
    emoji       VARCHAR(10)  DEFAULT '✨'
);

-- ── PRODUCTOS ───────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS productos (
    id              INT AUTO_INCREMENT PRIMARY KEY,
    nombre          VARCHAR(150) NOT NULL,
    descripcion     TEXT,
    precio          DECIMAL(10,2) NOT NULL,
    stock           INT DEFAULT 0,
    imagen_url      VARCHAR(300),               -- URL a imagen real
    categoria_id    INT NOT NULL,
    destacado       TINYINT(1) DEFAULT 0,
    activo          TINYINT(1) DEFAULT 1,
    creado_en       DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (categoria_id) REFERENCES categorias(id)
);

-- ── PEDIDOS ─────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS pedidos (
    id              INT AUTO_INCREMENT PRIMARY KEY,
    usuario_id      INT NOT NULL,
    total           DECIMAL(10,2) NOT NULL,
    estado          ENUM('pendiente','confirmado','enviado','entregado','cancelado') DEFAULT 'pendiente',
    notas           TEXT,
    creado_en       DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id)
);

-- ── DETALLE PEDIDO ──────────────────────────────────────────
CREATE TABLE IF NOT EXISTS detalle_pedido (
    id              INT AUTO_INCREMENT PRIMARY KEY,
    pedido_id       INT NOT NULL,
    producto_id     INT NOT NULL,
    cantidad        INT NOT NULL,
    precio_unitario DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (pedido_id)   REFERENCES pedidos(id),
    FOREIGN KEY (producto_id) REFERENCES productos(id)
);

-- ── DATOS INICIALES ─────────────────────────────────────────
INSERT INTO categorias (nombre, slug, emoji) VALUES
  ('Bases',        'bases',       '🧴'),
  ('Labiales',     'labiales',    '💄'),
  ('Ojos',         'ojos',        '👁️'),
  ('Rubor',        'rubor',       '🌸'),
  ('Iluminador',   'iluminador',  '✨'),
  ('Contorno',     'contorno',    '🎨');

INSERT INTO productos (nombre, descripcion, precio, stock, imagen_url, categoria_id, destacado) VALUES
-- Bases
('Base de Maquillaje HD',
 'Cobertura total de larga duración, acabado natural. Disponible en 10 tonos.',
 45000, 30,
 'https://images.unsplash.com/photo-1631730486784-74757c0a7f08?w=400&q=80',
 1, 1),
('Corrector de Ojeras',
 'Corrector de alta cobertura con vitamina C. Aclara e ilumina.',
 30000, 25,
 'https://images.unsplash.com/photo-1586495777744-4e6232bf2165?w=400&q=80',
 1, 0),
('Primer Poros Invisibles',
 'Prepara la piel, minimiza poros y prolonga el maquillaje todo el día.',
 38000, 20,
 'https://images.unsplash.com/photo-1522335789203-aabd1fc54bc9?w=400&q=80',
 1, 0),

-- Labiales
('Labial Mate Rojo Pasión',
 'Labial de larga duración con fórmula hidratante. Color para esculpir tu rostro.',
 28000, 50,
 'https://images.unsplash.com/photo-1586495777744-4e6232bf2165?w=400&q=80',
 2, 1),
('Labial Nude Rosado',
 'Tono nude perfecto para el día a día. Fórmula cremosa y confortable.',
 26000, 45,
 'https://images.unsplash.com/photo-1631214524020-3c69f3e5d1c8?w=400&q=80',
 2, 0),
('Gloss Labial Brillo',
 'Brillo labial con efecto volumen. Acabado cristalino irresistible.',
 22000, 40,
 'https://images.unsplash.com/photo-1512496015851-a90fb38ba796?w=400&q=80',
 2, 0),
('Paleta de Labiales Nude',
 'Un práctico juego de 10 tonos de beige a marrón para cualquier look.',
 72000, 15,
 'https://images.unsplash.com/photo-1503236823255-94609f598e71?w=400&q=80',
 2, 1),

-- Ojos
('Paleta de Sombras Sunset',
 'Los 12 tonos cálidos y vibrantes perfectos para todos los momentos del día y noche.',
 65000, 20,
 'https://images.unsplash.com/photo-1512496015851-a90fb38ba796?w=400&q=80',
 3, 1),
('Máscara de Pestañas Volumen',
 'Fórmula que alarga y da volumen extremo. Resistente al agua 24h.',
 35000, 35,
 'https://images.unsplash.com/photo-1571781926291-c477ebfd024b?w=400&q=80',
 3, 0),
('Delineador Líquido Negro',
 'Punta fina de precisión. Negro intenso de larga duración.',
 24000, 40,
 'https://images.unsplash.com/photo-1596462502278-27bfdc403348?w=400&q=80',
 3, 0),

-- Rubor
('Rubor en Polvo Melocotón',
 'Color natural y duradero. Textura que se difumina fácilmente en el rostro.',
 35000, 28,
 'https://images.unsplash.com/photo-1608248543803-ba4f8c70ae0b?w=400&q=80',
 4, 1),
('Rubor Cremoso Rosa',
 'Rubor cremoso de textura suave y acabado satinado. Efecto jugoso.',
 32000, 22,
 'https://images.unsplash.com/photo-1619451683927-fa6b2e488441?w=400&q=80',
 4, 0),

-- Iluminador
('Iluminador Dorado Galaxia',
 'Polvo iluminador de partículas ultrafinas. Reflejo dorado etéreo.',
 42000, 18,
 'https://images.unsplash.com/photo-1631214500004-e4a6b9c3e2c4?w=400&q=80',
 5, 0),
('Iluminador Rosado Perla',
 'Iluminador con tono perlado rosado. Ideal para pieles medias y claras.',
 38000, 20,
 'https://images.unsplash.com/photo-1596462502278-27bfdc403348?w=400&q=80',
 5, 0),

-- Contorno
('Contorno y Destacador Kit',
 'Dúo de contorno oscuro e iluminador para esculpir tu rostro. Cobertura buildable.',
 53000, 15,
 'https://images.unsplash.com/photo-1522335789203-aabd1fc54bc9?w=400&q=80',
 6, 1),
('Bronzer Natural Sun',
 'Polvo bronceador para un look natural de verano. Fórmula sin brillos exagerados.',
 40000, 25,
 'https://images.unsplash.com/photo-1631730486784-74757c0a7f08?w=400&q=80',
 6, 0);

-- Usuario admin de prueba (password: admin123 — cambia esto en producción)
INSERT INTO usuarios (nombre, email, password, rol) VALUES
  ('Admin', 'admin@kendreams.com',
   '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMeBl9e1X5gD3Q8v5sN8FzXHKa', 'admin');
