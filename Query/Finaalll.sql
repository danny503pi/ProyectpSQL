-- ============================================================
-- 1. Crear la base de datos
-- ============================================================
CREATE DATABASE RestauranteDB;
GO

USE RestauranteDB;
GO

-- ============================================================
-- 2. Crear tablas (con IDENTITY donde corresponde)
-- ============================================================

-- Categorías (IDs manuales)
CREATE TABLE tb_categoria (
    id_categoria INT NOT NULL PRIMARY KEY,
    nombre_categoria NVARCHAR(100) NOT NULL
);

-- Clientes: id_cliente autoincremental
CREATE TABLE tb_clientes (
    id_cliente INT NOT NULL IDENTITY(1,1) PRIMARY KEY,
    nombre NVARCHAR(150) NOT NULL,
    correo NVARCHAR(150) NOT NULL
);

-- Platillos
CREATE TABLE tb_plattillo (
    id_plattillo INT NOT NULL PRIMARY KEY,
    nombre_plattillo NVARCHAR(100) NOT NULL,
    descripcion NVARCHAR(255) NULL,
    precio_base DECIMAL(10,2) NOT NULL,
    id_categoria INT NOT NULL,
    CONSTRAINT FK_plattillo_categoria FOREIGN KEY (id_categoria) REFERENCES tb_categoria(id_categoria)
);

-- Bebidas
CREATE TABLE Bebidas (
    id_bebida INT NOT NULL PRIMARY KEY,
    nombre_bebida NVARCHAR(100) NOT NULL,
    descripcion NVARCHAR(255) NULL,
    precio_base DECIMAL(10,2) NOT NULL,
    id_categoria INT NOT NULL,
    CONSTRAINT FK_bebidas_categoria FOREIGN KEY (id_categoria) REFERENCES tb_categoria(id_categoria)
);

-- Entradas
CREATE TABLE Entradas (
    id_entrada INT NOT NULL PRIMARY KEY,
    nombre_entrada NVARCHAR(100) NOT NULL,
    descripcion NVARCHAR(255) NULL,
    precio_base DECIMAL(10,2) NOT NULL,
    id_categoria INT NOT NULL,
    CONSTRAINT FK_entradas_categoria FOREIGN KEY (id_categoria) REFERENCES tb_categoria(id_categoria)
);

-- Postres
CREATE TABLE Postres (
    id_postre INT NOT NULL PRIMARY KEY,
    nombre_postre NVARCHAR(100) NOT NULL,
    cantidad_postre INT NOT NULL,
    total_postre DECIMAL(10,2) NOT NULL,
    id_agregado INT NULL,
    Nombre_agregado NVARCHAR(100) NULL,
    cantidad_agregado INT NULL,
    total_agregado DECIMAL(10,2) NULL,
    subtotal_base DECIMAL(10,2) NOT NULL
);

-- Agregados (aderezos)
CREATE TABLE tb_agregado (
    id_agregado INT NOT NULL PRIMARY KEY,
    nombre_agregado NVARCHAR(100) NOT NULL,
    precio_adicional DECIMAL(10,2) NOT NULL,
    cantidad INT NOT NULL
);

-- Pedidos: id_pedido autoincremental
CREATE TABLE tb_pedido (
    id_pedido INT NOT NULL IDENTITY(1,1) PRIMARY KEY,
    fecha_hora DATETIME NOT NULL,
    id_cliente INT NOT NULL,
    nombre_cliente NVARCHAR(150) NOT NULL,
    total DECIMAL(10,2) NOT NULL,
    CONSTRAINT FK_pedido_cliente FOREIGN KEY (id_cliente) REFERENCES tb_clientes(id_cliente)
);

-- Detalle de pedidos: id_detalle autoincremental
CREATE TABLE tb_detalle (
    id_detalle INT NOT NULL IDENTITY(1,1) PRIMARY KEY,
    id_pedido INT NOT NULL,
    id_plattillo INT NULL,
    nombre_cliente NVARCHAR(150) NOT NULL,
    nombre_plattillo NVARCHAR(100) NULL,
    cantidad_plattillo INT NOT NULL,
    total_plattillo DECIMAL(10,2) NOT NULL,
    id_bebida INT NULL,
    nombre_bebida NVARCHAR(100) NULL,
    cantidad_bebida INT NOT NULL,
    total_bebida DECIMAL(10,2) NOT NULL,
    descripcion NVARCHAR(255) NULL,
    precio_base DECIMAL(10,2) NOT NULL,
    id_categoria INT NOT NULL,
    CONSTRAINT FK_detalle_pedido FOREIGN KEY (id_pedido) REFERENCES tb_pedido(id_pedido),
    CONSTRAINT FK_detalle_plattillo FOREIGN KEY (id_plattillo) REFERENCES tb_plattillo(id_plattillo),
    CONSTRAINT FK_detalle_bebida FOREIGN KEY (id_bebida) REFERENCES Bebidas(id_bebida),
    CONSTRAINT FK_detalle_categoria FOREIGN KEY (id_categoria) REFERENCES tb_categoria(id_categoria)
);

-- Detalle de agregados: id_detalle_agregado autoincremental
CREATE TABLE tb_detalle_agregado (
    id_detalle_agregado INT NOT NULL IDENTITY(1,1) PRIMARY KEY,
    id_cliente INT NOT NULL,
    id_detalle INT NOT NULL,
    id_agregado INT NULL,
    nombre_agregado NVARCHAR(100) NOT NULL,
    precio_cobrado DECIMAL(10,2) NOT NULL,
    CONSTRAINT FK_detalleagregado_cliente FOREIGN KEY (id_cliente) REFERENCES tb_clientes(id_cliente),
    CONSTRAINT FK_detalleagregado_detalle FOREIGN KEY (id_detalle) REFERENCES tb_detalle(id_detalle),
    CONSTRAINT FK_detalleagregado_agregado FOREIGN KEY (id_agregado) REFERENCES tb_agregado(id_agregado)
);
GO

-- ============================================================
-- 3. Insertar datos de ejemplo
-- ============================================================

-- Categorías
INSERT INTO tb_categoria (id_categoria, nombre_categoria) VALUES
(1, 'Entradas'),
(2, 'Platillos'),
(3, 'Bebidas'),
(4, 'Postres');
GO

-- Clientes (usamos IDENTITY_INSERT para respetar IDs de las imágenes)
SET IDENTITY_INSERT tb_clientes ON;
INSERT INTO tb_clientes (id_cliente, nombre, correo) VALUES
(1, 'Manuel Ernesto Castillo Guerra', 'ernesto.ccastilloguerra2@gmail.com'),
(2, 'René Antonio Orellana García', 'rene.antonio@gmail.com'),
(3, 'Daniel Ernesto Claros Orellana', 'Daniel.Ore@gmail.com'),
(4, 'Mayeli Abigail Villalobos Guarda', 'MayeA@gmail.com'),
(5, 'Daniela Barraza', 'Danielita11@gmail.com'),
(6, 'Juan Elias El Mencho', 'Menchoforever@gmail.com'),
(7, 'manu', '2@gmail.com'),
(9, 'user1', 'user1@hotmail.com');
SET IDENTITY_INSERT tb_clientes OFF;
GO

-- Platillos
INSERT INTO tb_plattillo (id_plattillo, nombre_plattillo, descripcion, precio_base, id_categoria) VALUES
(1, 'Pupusas', 'Frijol con queso', 1.00, 2),
(2, 'Panes con pollo', 'Con escabeche', 1.50, 2),
(3, 'Cena', 'tradicional', 3.50, 2),
(4, 'Torta', 'de carne', 2.00, 2),
(5, 'Carne', 'asada', 1.50, 2),
(6, 'Lasaña', 'mediana', 1.50, 2);
GO

-- Bebidas
INSERT INTO Bebidas (id_bebida, nombre_bebida, descripcion, precio_base, id_categoria) VALUES
(1, 'Soda', '', 1.00, 3),
(2, 'Café', '', 1.00, 3),
(3, 'Chocolate', '', 1.00, 3),
(4, 'Atol', '', 1.00, 3),
(5, 'Licuado', '', 1.00, 3),
(6, 'Té', '', 1.00, 3);
GO

-- Entradas
INSERT INTO Entradas (id_entrada, nombre_entrada, descripcion, precio_base, id_categoria) VALUES
(1, 'Papas', '', 1.00, 1),
(2, 'Sopa', '', 1.50, 1),
(3, 'Tamales', '', 1.00, 1),
(4, 'Torrejas', '', 2.00, 1),
(5, 'Ensalada', '', 1.50, 1),
(6, 'Sandwich', '', 1.50, 1);
GO

-- Postres
INSERT INTO Postres (id_postre, nombre_postre, cantidad_postre, total_postre, id_agregado, Nombre_agregado, cantidad_agregado, total_agregado, subtotal_base) VALUES
(1, 'Tres leches', 0, 0, NULL, NULL, NULL, NULL, 3.00),
(2, 'Flan', 0, 0, NULL, NULL, NULL, NULL, 1.50),
(3, 'Quesadillas', 0, 0, NULL, NULL, NULL, NULL, 2.00),
(4, 'Pastel de chocolate', 0, 0, NULL, NULL, NULL, NULL, 3.50),
(5, 'Tartaleta', 0, 0, NULL, NULL, NULL, NULL, 1.50),
(6, 'Pastel de limón', 0, 0, NULL, NULL, NULL, NULL, 3.50);
GO

-- Agregados
INSERT INTO tb_agregado (id_agregado, nombre_agregado, precio_adicional, cantidad) VALUES
(1, 'Ketchup', 1.50, 1),
(2, 'Salsa de tomate', 1.50, 1),
(3, 'Pepinesa', 1.50, 1),
(4, 'Mayonesa', 1.50, 1),
(5, 'Salsa de aguacate', 1.50, 1),
(6, 'Salsa blanca', 1.50, 1);
GO



-- Detalle de agregados (ahora IDENTITY, no insertamos id_detalle_agregado manualmente)
INSERT INTO tb_detalle_agregado (id_cliente, id_detalle, id_agregado, nombre_agregado, precio_cobrado) VALUES
(1, 1, 2, 'Salsa de tomate', 1.00),
(2, 3, 2, 'Salsa de tomate', 1.00);
GO

-- Actualizar totales de pedidos
UPDATE tb_pedido
SET total = (
    SELECT ISNULL(SUM(total_plattillo + total_bebida), 0)
    FROM tb_detalle
    WHERE tb_detalle.id_pedido = tb_pedido.id_pedido
);
GO

-- ============================================================
-- 4. Verificación
-- ============================================================
SELECT 'tb_categoria' AS Tabla, * FROM tb_categoria;
SELECT 'tb_clientes' AS Tabla, * FROM tb_clientes;
SELECT 'tb_plattillo' AS Tabla, * FROM tb_plattillo;
SELECT 'Bebidas' AS Tabla, * FROM Bebidas;
SELECT 'Entradas' AS Tabla, * FROM Entradas;
SELECT 'Postres' AS Tabla, * FROM Postres;
SELECT 'tb_agregado' AS Tabla, * FROM tb_agregado;
SELECT 'tb_pedido' AS Tabla, * FROM tb_pedido;
SELECT 'tb_detalle' AS Tabla, * FROM tb_detalle;
SELECT 'tb_detalle_agregado' AS Tabla, * FROM tb_detalle_agregado;
GO