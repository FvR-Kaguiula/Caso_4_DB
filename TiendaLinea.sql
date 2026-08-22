-- ==========================================
-- Crear Base de Datos
-- ==========================================
CREATE DATABASE IF NOT EXISTS TiendaLineaDB;
USE TiendaLineaDB;

-- ==========================================
-- Bloque 1: Clientes y Direcciones
-- ==========================================

CREATE TABLE Usuarios (
    UsuarioID INT AUTO_INCREMENT PRIMARY KEY,
    Email VARCHAR(100),
    Contrasena VARCHAR(100),
    FechaRegistro DATE
);

CREATE TABLE Clientes (
    ClienteID INT AUTO_INCREMENT PRIMARY KEY,
    UsuarioID INT,
    Nombre VARCHAR(30),
    Apellido VARCHAR(30),
    Telefono VARCHAR(9),
    FOREIGN KEY (UsuarioID) REFERENCES Usuarios(UsuarioID)
);

CREATE TABLE Direcciones (
    DireccionID INT AUTO_INCREMENT PRIMARY KEY,
    ClienteID INT,
    Direccion VARCHAR(100),
    Ciudad VARCHAR(30),
    Provincia VARCHAR(30),
    Pais VARCHAR(30),
    FOREIGN KEY (ClienteID) REFERENCES Clientes(ClienteID)
);

-- ==========================================
-- Bloque 2: Catalogo de Productos
-- ==========================================

CREATE TABLE Categorias (
    CategoriaID INT AUTO_INCREMENT PRIMARY KEY,
    Nombre VARCHAR(50)
);

CREATE TABLE Subcategorias (
    SubcategoriaID INT AUTO_INCREMENT PRIMARY KEY,
    CategoriaID INT,
    Nombre VARCHAR(50),
    FOREIGN KEY (CategoriaID) REFERENCES Categorias(CategoriaID)
);

CREATE TABLE Marcas (
    MarcaID INT AUTO_INCREMENT PRIMARY KEY,
    Nombre VARCHAR(30)
);

CREATE TABLE Proveedores (
    ProveedorID INT AUTO_INCREMENT PRIMARY KEY,
    Nombre VARCHAR(50),
    Pais VARCHAR(30)
);

CREATE TABLE Productos (
    ProductoID INT AUTO_INCREMENT PRIMARY KEY,
    SubcategoriaID INT,
    MarcaID INT,
    ProveedorID INT,
    Nombre VARCHAR(50),
    Descripcion VARCHAR(250),
    Precio DECIMAL(10,2),
    Estado VARCHAR(30),
    FOREIGN KEY (SubcategoriaID) REFERENCES Subcategorias(SubcategoriaID),
    FOREIGN KEY (MarcaID) REFERENCES Marcas(MarcaID),
    FOREIGN KEY (ProveedorID) REFERENCES Proveedores(ProveedorID)
);

CREATE TABLE Variante_Productos (
    VarianteID INT AUTO_INCREMENT PRIMARY KEY,
    ProductoID INT,
    Tipo VARCHAR(50),
    Valor VARCHAR(50),
    FOREIGN KEY (ProductoID) REFERENCES Productos(ProductoID)
);

CREATE TABLE Imagen_Productos (
    ImagenID INT AUTO_INCREMENT PRIMARY KEY,
    ProductoID INT,
    RutaImagen VARCHAR(250),
    FOREIGN KEY (ProductoID) REFERENCES Productos(ProductoID)
);

-- ==========================================
-- Bloque 3: Inventario
-- ==========================================

CREATE TABLE Inventario (
    InventarioID INT AUTO_INCREMENT PRIMARY KEY,
    ProductoID INT,
    Cantidad INT,
    FOREIGN KEY (ProductoID) REFERENCES Productos(ProductoID)
);

CREATE TABLE Movimiento_Inventario (
    MovimientoID INT AUTO_INCREMENT PRIMARY KEY,
    ProductoID INT,
    TipoMovimiento VARCHAR(30),
    Cantidad INT,
    FechaMovimiento DATE,
    FOREIGN KEY (ProductoID) REFERENCES Productos(ProductoID)
);

-- ==========================================
-- Bloque 4: Carrito de Compras
-- ==========================================

CREATE TABLE Carritos (
    CarritoID INT AUTO_INCREMENT PRIMARY KEY,
    ClienteID INT,
    FechaCreacion DATE,
    FOREIGN KEY (ClienteID) REFERENCES Clientes(ClienteID)
);

CREATE TABLE Detalle_Carritos (
    DetalleCarritoID INT AUTO_INCREMENT PRIMARY KEY,
    CarritoID INT,
    ProductoID INT,
    Cantidad INT,
    FOREIGN KEY (CarritoID) REFERENCES Carritos(CarritoID),
    FOREIGN KEY (ProductoID) REFERENCES Productos(ProductoID)
);

-- ==========================================
-- Bloque 5: Pedidos, Pagos y Envios
-- ==========================================

CREATE TABLE Transportistas (
    TransportistaID INT AUTO_INCREMENT PRIMARY KEY,
    Nombre VARCHAR(30),
    Telefono VARCHAR(9)
);

CREATE TABLE Pedidos (
    PedidoID INT AUTO_INCREMENT PRIMARY KEY,
    ClienteID INT,
    DireccionID INT,
    FechaPedido DATE,
    Estado VARCHAR(30),
    FOREIGN KEY (ClienteID) REFERENCES Clientes(ClienteID),
    FOREIGN KEY (DireccionID) REFERENCES Direcciones(DireccionID)
);

CREATE TABLE Detalle_Pedidos (
    DetalleID INT AUTO_INCREMENT PRIMARY KEY,
    PedidoID INT,
    ProductoID INT,
    Cantidad INT,
    PrecioUnitario DECIMAL(10,2),
    FOREIGN KEY (PedidoID) REFERENCES Pedidos(PedidoID),
    FOREIGN KEY (ProductoID) REFERENCES Productos(ProductoID)
);

CREATE TABLE Metodos_Pago (
    MetodoPagoID INT AUTO_INCREMENT PRIMARY KEY,
    Nombre VARCHAR(50)
);

CREATE TABLE Pagos (
    PagoID INT AUTO_INCREMENT PRIMARY KEY,
    PedidoID INT,
    MetodoPagoID INT,
    Monto DECIMAL(10,2),
    FechaPago DATE,
    Estado VARCHAR(30),
    Referencia VARCHAR(100),
    FOREIGN KEY (PedidoID) REFERENCES Pedidos(PedidoID),
    FOREIGN KEY (MetodoPagoID) REFERENCES Metodos_Pago(MetodoPagoID)
);

CREATE TABLE Envios (
    EnvioID INT AUTO_INCREMENT PRIMARY KEY,
    PedidoID INT,
    TransportistaID INT,
    NumeroGuia VARCHAR(100),
    FechaEstimada DATE,
    Estado VARCHAR(30),
    FOREIGN KEY (PedidoID) REFERENCES Pedidos(PedidoID),
    FOREIGN KEY (TransportistaID) REFERENCES Transportistas(TransportistaID)
);

-- ==========================================
-- Bloque 6: Postventa
-- ==========================================

CREATE TABLE Reclamos (
    ReclamoID INT AUTO_INCREMENT PRIMARY KEY,
    PedidoID INT,
    Descripcion VARCHAR(250),
    FechaReclamo DATE,
    Estado VARCHAR(30),
    FOREIGN KEY (PedidoID) REFERENCES Pedidos(PedidoID)
);

CREATE TABLE Devoluciones (
    DevolucionID INT AUTO_INCREMENT PRIMARY KEY,
    PedidoID INT,
    ProductoID INT,
    Motivo VARCHAR(250),
    Cantidad INT,
    FechaDevolucion DATE,
    FOREIGN KEY (PedidoID) REFERENCES Pedidos(PedidoID),
    FOREIGN KEY (ProductoID) REFERENCES Productos(ProductoID)
);

-- ==========================================
-- Bloque 7: Abastecimiento
-- ==========================================

CREATE TABLE Ordenes_Compra (
    OrdenCompraID INT AUTO_INCREMENT PRIMARY KEY,
    ProveedorID INT,
    FechaOrden DATE,
    Estado VARCHAR(30),
    FOREIGN KEY (ProveedorID) REFERENCES Proveedores(ProveedorID)
);

CREATE TABLE Detalle_Ordenes_Compra (
    DetalleOrdenID INT AUTO_INCREMENT PRIMARY KEY,
    OrdenCompraID INT,
    ProductoID INT,
    Cantidad INT,
    PrecioCosto DECIMAL(10,2),
    FOREIGN KEY (OrdenCompraID) REFERENCES Ordenes_Compra(OrdenCompraID),
    FOREIGN KEY (ProductoID) REFERENCES Productos(ProductoID)
);

-- ==========================================
-- DATOS TABLA USUARIOS (50)
-- ==========================================
INSERT INTO Usuarios (UsuarioID, Email, Contrasena, FechaRegistro) VALUES
(1,'usuario1@gmail.com','pass123','2025-01-01'),
(2,'usuario2@gmail.com','pass123','2025-01-02'),
(3,'usuario3@gmail.com','pass123','2025-01-03'),
(4,'usuario4@gmail.com','pass123','2025-01-04'),
(5,'usuario5@gmail.com','pass123','2025-01-05'),
(6,'usuario6@gmail.com','pass123','2025-01-06'),
(7,'usuario7@gmail.com','pass123','2025-01-07'),
(8,'usuario8@gmail.com','pass123','2025-01-08'),
(9,'usuario9@gmail.com','pass123','2025-01-09'),
(10,'usuario10@gmail.com','pass123','2025-01-10'),
(11,'usuario11@gmail.com','pass123','2025-01-11'),
(12,'usuario12@gmail.com','pass123','2025-01-12'),
(13,'usuario13@gmail.com','pass123','2025-01-13'),
(14,'usuario14@gmail.com','pass123','2025-01-14'),
(15,'usuario15@gmail.com','pass123','2025-01-15'),
(16,'usuario16@gmail.com','pass123','2025-01-16'),
(17,'usuario17@gmail.com','pass123','2025-01-17'),
(18,'usuario18@gmail.com','pass123','2025-01-18'),
(19,'usuario19@gmail.com','pass123','2025-01-19'),
(20,'usuario20@gmail.com','pass123','2025-01-20'),
(21,'usuario21@gmail.com','pass123','2025-01-21'),
(22,'usuario22@gmail.com','pass123','2025-01-22'),
(23,'usuario23@gmail.com','pass123','2025-01-23'),
(24,'usuario24@gmail.com','pass123','2025-01-24'),
(25,'usuario25@gmail.com','pass123','2025-01-25'),
(26,'usuario26@gmail.com','pass123','2025-01-26'),
(27,'usuario27@gmail.com','pass123','2025-01-27'),
(28,'usuario28@gmail.com','pass123','2025-01-28'),
(29,'usuario29@gmail.com','pass123','2025-01-29'),
(30,'usuario30@gmail.com','pass123','2025-01-30'),
(31,'usuario31@gmail.com','pass123','2025-01-31'),
(32,'usuario32@gmail.com','pass123','2025-02-01'),
(33,'usuario33@gmail.com','pass123','2025-02-02'),
(34,'usuario34@gmail.com','pass123','2025-02-03'),
(35,'usuario35@gmail.com','pass123','2025-02-04'),
(36,'usuario36@gmail.com','pass123','2025-02-05'),
(37,'usuario37@gmail.com','pass123','2025-02-06'),
(38,'usuario38@gmail.com','pass123','2025-02-07'),
(39,'usuario39@gmail.com','pass123','2025-02-08'),
(40,'usuario40@gmail.com','pass123','2025-02-09'),
(41,'usuario41@gmail.com','pass123','2025-02-10'),
(42,'usuario42@gmail.com','pass123','2025-02-11'),
(43,'usuario43@gmail.com','pass123','2025-02-12'),
(44,'usuario44@gmail.com','pass123','2025-02-13'),
(45,'usuario45@gmail.com','pass123','2025-02-14'),
(46,'usuario46@gmail.com','pass123','2025-02-15'),
(47,'usuario47@gmail.com','pass123','2025-02-16'),
(48,'usuario48@gmail.com','pass123','2025-02-17'),
(49,'usuario49@gmail.com','pass123','2025-02-18'),
(50,'usuario50@gmail.com','pass123','2025-02-19');

-- ==========================================
-- DATOS TABLA CLIENTES (50)
-- ==========================================
INSERT INTO Clientes (ClienteID, UsuarioID, Nombre, Apellido, Telefono) VALUES
(1,1,'Juan','Perez','900000001'),
(2,2,'Maria','Gomez','900000002'),
(3,3,'Carlos','Torres','900000003'),
(4,4,'Ana','Lopez','900000004'),
(5,5,'Luis','Flores','900000005'),
(6,6,'Sofia','Diaz','900000006'),
(7,7,'Jorge','Rojas','900000007'),
(8,8,'Lucia','Castro','900000008'),
(9,9,'Miguel','Vargas','900000009'),
(10,10,'Rosa','Silva','900000010'),
(11,11,'Pedro','Ruiz','900000011'),
(12,12,'Elena','Paredes','900000012'),
(13,13,'Jose','Mendoza','900000013'),
(14,14,'Andrea','Salas','900000014'),
(15,15,'Diego','Navarro','900000015'),
(16,16,'Valeria','Campos','900000016'),
(17,17,'Ricardo','Reyes','900000017'),
(18,18,'Paola','Vega','900000018'),
(19,19,'Martin','Aguilar','900000019'),
(20,20,'Diana','Morales','900000020'),
(21,21,'Fernando','Quispe','900000021'),
(22,22,'Patricia','Leiva','900000022'),
(23,23,'Kevin','Acosta','900000023'),
(24,24,'Claudia','Valdez','900000024'),
(25,25,'Bruno','Ramos','900000025'),
(26,26,'Karen','Benites','900000026'),
(27,27,'Eduardo','Alva','900000027'),
(28,28,'Silvia','Yupanqui','900000028'),
(29,29,'Cesar','Espinoza','900000029'),
(30,30,'Natalia','Rivera','900000030'),
(31,31,'Hugo','Arias','900000031'),
(32,32,'Monica','Chavez','900000032'),
(33,33,'Victor','Fuentes','900000033'),
(34,34,'Carla','Cordova','900000034'),
(35,35,'Alex','Soto','900000035'),
(36,36,'Daniela','Leon','900000036'),
(37,37,'Marco','Guerrero','900000037'),
(38,38,'Angela','Rios','900000038'),
(39,39,'Javier','Mora','900000039'),
(40,40,'Cynthia','Luna','900000040'),
(41,41,'Raul','Delgado','900000041'),
(42,42,'Pamela','Carrillo','900000042'),
(43,43,'Oscar','Tapia','900000043'),
(44,44,'Fiorella','Palacios','900000044'),
(45,45,'Alberto','Sanchez','900000045'),
(46,46,'Melissa','Cruz','900000046'),
(47,47,'Ivan','Bravo','900000047'),
(48,48,'Tatiana','Nunez','900000048'),
(49,49,'Renzo','Pinto','900000049'),
(50,50,'Camila','Suarez','900000050');

-- ==========================================
-- DATOS TABLA DIRECCIONES (50)
-- ==========================================
INSERT INTO Direcciones (DireccionID, ClienteID, Direccion, Ciudad, Provincia, Pais) VALUES
(1,1,'Av. Los Olivos 101','Lima','Lima','Peru'),
(2,2,'Av. Los Olivos 102','Arequipa','Arequipa','Peru'),
(3,3,'Av. Los Olivos 103','Trujillo','La Libertad','Peru'),
(4,4,'Av. Los Olivos 104','Piura','Piura','Peru'),
(5,5,'Av. Los Olivos 105','Cusco','Cusco','Peru'),
(6,6,'Av. Los Olivos 106','Tacna','Tacna','Peru'),
(7,7,'Av. Los Olivos 107','Chiclayo','Lambayeque','Peru'),
(8,8,'Av. Los Olivos 108','Ica','Ica','Peru'),
(9,9,'Av. Los Olivos 109','Puno','Puno','Peru'),
(10,10,'Av. Los Olivos 110','Huancayo','Junin','Peru'),
(11,11,'Av. Los Olivos 111','Lima','Lima','Peru'),
(12,12,'Av. Los Olivos 112','Arequipa','Arequipa','Peru'),
(13,13,'Av. Los Olivos 113','Trujillo','La Libertad','Peru'),
(14,14,'Av. Los Olivos 114','Piura','Piura','Peru'),
(15,15,'Av. Los Olivos 115','Cusco','Cusco','Peru'),
(16,16,'Av. Los Olivos 116','Tacna','Tacna','Peru'),
(17,17,'Av. Los Olivos 117','Chiclayo','Lambayeque','Peru'),
(18,18,'Av. Los Olivos 118','Ica','Ica','Peru'),
(19,19,'Av. Los Olivos 119','Puno','Puno','Peru'),
(20,20,'Av. Los Olivos 120','Huancayo','Junin','Peru'),
(21,21,'Av. Los Olivos 121','Lima','Lima','Peru'),
(22,22,'Av. Los Olivos 122','Arequipa','Arequipa','Peru'),
(23,23,'Av. Los Olivos 123','Trujillo','La Libertad','Peru'),
(24,24,'Av. Los Olivos 124','Piura','Piura','Peru'),
(25,25,'Av. Los Olivos 125','Cusco','Cusco','Peru'),
(26,26,'Av. Los Olivos 126','Tacna','Tacna','Peru'),
(27,27,'Av. Los Olivos 127','Chiclayo','Lambayeque','Peru'),
(28,28,'Av. Los Olivos 128','Ica','Ica','Peru'),
(29,29,'Av. Los Olivos 129','Puno','Puno','Peru'),
(30,30,'Av. Los Olivos 130','Huancayo','Junin','Peru'),
(31,31,'Av. Los Olivos 131','Lima','Lima','Peru'),
(32,32,'Av. Los Olivos 132','Arequipa','Arequipa','Peru'),
(33,33,'Av. Los Olivos 133','Trujillo','La Libertad','Peru'),
(34,34,'Av. Los Olivos 134','Piura','Piura','Peru'),
(35,35,'Av. Los Olivos 135','Cusco','Cusco','Peru'),
(36,36,'Av. Los Olivos 136','Tacna','Tacna','Peru'),
(37,37,'Av. Los Olivos 137','Chiclayo','Lambayeque','Peru'),
(38,38,'Av. Los Olivos 138','Ica','Ica','Peru'),
(39,39,'Av. Los Olivos 139','Puno','Puno','Peru'),
(40,40,'Av. Los Olivos 140','Huancayo','Junin','Peru'),
(41,41,'Av. Los Olivos 141','Lima','Lima','Peru'),
(42,42,'Av. Los Olivos 142','Arequipa','Arequipa','Peru'),
(43,43,'Av. Los Olivos 143','Trujillo','La Libertad','Peru'),
(44,44,'Av. Los Olivos 144','Piura','Piura','Peru'),
(45,45,'Av. Los Olivos 145','Cusco','Cusco','Peru'),
(46,46,'Av. Los Olivos 146','Tacna','Tacna','Peru'),
(47,47,'Av. Los Olivos 147','Chiclayo','Lambayeque','Peru'),
(48,48,'Av. Los Olivos 148','Ica','Ica','Peru'),
(49,49,'Av. Los Olivos 149','Puno','Puno','Peru'),
(50,50,'Av. Los Olivos 150','Huancayo','Junin','Peru');

-- ==========================================
-- DATOS TABLA CATEGORIAS (50)
-- ==========================================
INSERT INTO Categorias (CategoriaID, Nombre) VALUES
(1,'Tecnologia'),
(2,'Computacion'),
(3,'Celulares'),
(4,'Gaming'),
(5,'Audio'),
(6,'Video'),
(7,'Hogar'),
(8,'Oficina'),
(9,'Moda'),
(10,'Deportes'),
(11,'Libros'),
(12,'Salud'),
(13,'Belleza'),
(14,'Juguetes'),
(15,'Automotriz'),
(16,'Mascotas'),
(17,'Herramientas'),
(18,'Electrodomesticos'),
(19,'Accesorios'),
(20,'Smart Home'),
(21,'Tablets'),
(22,'Monitores'),
(23,'Teclados'),
(24,'Smartphones'),
(25,'Fundas'),
(26,'Consolas'),
(27,'Videojuegos'),
(28,'Audifonos'),
(29,'Parlantes'),
(30,'Televisores'),
(31,'Cocina'),
(32,'Impresoras'),
(33,'RopaHombre'),
(34,'RopaMujer'),
(35,'Fitness'),
(36,'Refrigeradoras'),
(37,'Lavadoras'),
(38,'Camaras'),
(39,'Asistentes'),
(40,'Relojes'),
(41,'Joyeria'),
(42,'Muebles'),
(43,'Decoracion'),
(44,'Bebidas'),
(45,'Musica'),
(46,'Fotografia'),
(47,'Jardineria'),
(48,'Bicicletas'),
(49,'Pesca'),
(50,'Camping');

-- ==========================================
-- DATOS TABLA SUBCATEGORIAS (50)
-- ==========================================
INSERT INTO Subcategorias (SubcategoriaID, CategoriaID, Nombre) VALUES
(1,1,'Laptops'),
(2,1,'Tablets'),
(3,2,'Monitores'),
(4,2,'Teclados'),
(5,3,'Smartphones'),
(6,3,'Fundas'),
(7,4,'Consolas'),
(8,4,'Videojuegos'),
(9,5,'Audifonos'),
(10,5,'Parlantes'),
(11,6,'Televisores'),
(12,7,'Cocina'),
(13,8,'Impresoras'),
(14,9,'Ropa Hombre'),
(15,9,'Ropa Mujer'),
(16,10,'Fitness'),
(17,18,'Refrigeradoras'),
(18,18,'Lavadoras'),
(19,20,'Camaras Inteligentes'),
(20,20,'Asistentes Virtuales'),
(21,21,'Tablets Profesionales'),
(22,21,'Tablets Educativas'),
(23,22,'Monitores Curvos'),
(24,22,'Monitores Gamer'),
(25,23,'Teclados Mecanicos'),
(26,23,'Teclados Membrana'),
(27,24,'Smartphones Basicos'),
(28,24,'Smartphones Premium'),
(29,25,'Fundas Silicona'),
(30,25,'Fundas Cuero'),
(31,26,'Consolas Portatiles'),
(32,26,'Consolas Sobremesa'),
(33,27,'Videojuegos Aventura'),
(34,27,'Videojuegos Deportes'),
(35,28,'Audifonos Cable'),
(36,28,'Audifonos Inalambricos'),
(37,29,'Parlantes Portatiles'),
(38,29,'Parlantes Estacionarios'),
(39,30,'Televisores HD'),
(40,30,'Televisores 4K'),
(41,31,'Utensilios Cocina'),
(42,31,'Electrodomesticos Menores'),
(43,32,'Impresoras Laser'),
(44,32,'Impresoras Tinta'),
(45,33,'Camisas'),
(46,33,'Pantalones'),
(47,34,'Vestidos'),
(48,34,'Blusas'),
(49,35,'Equipo Gimnasio'),
(50,35,'Ropa Deportiva');

-- ==========================================
-- DATOS TABLA MARCAS (50)
-- ==========================================
INSERT INTO Marcas (MarcaID, Nombre) VALUES
(1,'Samsung'),
(2,'Apple'),
(3,'Xiaomi'),
(4,'Lenovo'),
(5,'HP'),
(6,'Dell'),
(7,'Asus'),
(8,'Acer'),
(9,'Logitech'),
(10,'Sony'),
(11,'LG'),
(12,'Huawei'),
(13,'Kingston'),
(14,'HyperX'),
(15,'MSI'),
(16,'Toshiba'),
(17,'Canon'),
(18,'Epson'),
(19,'Philips'),
(20,'JBL'),
(21,'Nintendo'),
(22,'Panasonic'),
(23,'Bose'),
(24,'Xerox'),
(25,'Brother'),
(26,'Olympus'),
(27,'Nikon'),
(28,'Razer'),
(29,'Corsair'),
(30,'AMD'),
(31,'Intel'),
(32,'Nvidia'),
(33,'Seagate'),
(34,'Western Digital'),
(35,'Sandisk'),
(36,'Adidas'),
(37,'Nike'),
(38,'Reebok'),
(39,'Puma'),
(40,'Under Armour'),
(41,'Colgate'),
(42,'Dove'),
(43,'Nivea'),
(44,'Pantene'),
(45,'Head and Shoulders'),
(46,'Loreal'),
(47,'Maybelline'),
(48,'Revlon'),
(49,'CoverGirl'),
(50,'Neutrogena');

-- ==========================================
-- DATOS TABLA PROVEEDORES (50)
-- ==========================================
INSERT INTO Proveedores (ProveedorID, Nombre, Pais) VALUES
(1,'Tech Import SAC','Peru'),
(2,'Global Electronics','China'),
(3,'Digital World','Estados Unidos'),
(4,'Innovatech','Corea del Sur'),
(5,'CompuMarket','Peru'),
(6,'Smart Devices Ltd','China'),
(7,'Andes Technology','Peru'),
(8,'Future Electronics','Japon'),
(9,'Mega Supply','Mexico'),
(10,'Tech Solutions','Brasil'),
(11,'Electro Distribuciones','Peru'),
(12,'Asia Components','China'),
(13,'Pacific Imports','Chile'),
(14,'Vision Tech','Estados Unidos'),
(15,'Smart Commerce','Colombia'),
(16,'Digital Express','Peru'),
(17,'NextGen Suppliers','Alemania'),
(18,'Electronic Hub','China'),
(19,'Peru Tech Supply','Peru'),
(20,'Global Devices','Corea del Sur'),
(21,'Universal Components','Estados Unidos'),
(22,'Electro World','Mexico'),
(23,'Data Systems','Peru'),
(24,'Techno Import','China'),
(25,'Premium Electronics','Japon'),
(26,'Innovation Store','Brasil'),
(27,'Advanced Hardware','Alemania'),
(28,'Andina Comercial','Peru'),
(29,'Digital Trading','Chile'),
(30,'Future Market','Estados Unidos'),
(31,'Electronic Center','China'),
(32,'Modern Supply','Peru'),
(33,'Tech Partners','Corea del Sur'),
(34,'Integrated Systems','Canada'),
(35,'Hardware Plus','Peru'),
(36,'Mega Imports','China'),
(37,'Smart Logistics','Mexico'),
(38,'Electro Peru','Peru'),
(39,'Device Solutions','Estados Unidos'),
(40,'Technology Group','Japon'),
(41,'Digital Partners','Colombia'),
(42,'Innovation Hub','Alemania'),
(43,'Global Tech SAC','Peru'),
(44,'Advanced Imports','China'),
(45,'Electronics Direct','Brasil'),
(46,'Modern Devices','Corea del Sur'),
(47,'Andean Suppliers','Peru'),
(48,'Universal Trade','Estados Unidos'),
(49,'Premium Components','Japon'),
(50,'Smart Electronics','China');

-- ==========================================
-- DATOS TABLA PRODUCTOS (50)
-- ==========================================
INSERT INTO Productos (ProductoID, SubcategoriaID, MarcaID, ProveedorID, Nombre, Descripcion, Precio, Estado) VALUES
(1,1,4,1,'Laptop Lenovo IdeaPad 15','Laptop para estudio y trabajo',2499.90,'Activo'),
(2,1,5,2,'Laptop HP 14','Laptop HP de uso general',2299.90,'Activo'),
(3,1,6,3,'Laptop Dell Inspiron','Laptop Dell para oficina',2899.90,'Activo'),
(4,1,7,4,'Laptop ASUS VivoBook','Laptop ASUS ligera',2699.90,'Activo'),
(5,1,8,5,'Laptop Acer Aspire','Laptop Acer rendimiento medio',2399.90,'Activo'),
(6,5,1,6,'Samsung Galaxy A55','Smartphone Samsung 128GB',1499.90,'Activo'),
(7,5,2,7,'iPhone 15','Smartphone Apple 128GB',4299.90,'Activo'),
(8,5,3,8,'Xiaomi Redmi Note 13','Smartphone Xiaomi 256GB',1299.90,'Activo'),
(9,5,12,9,'Huawei Nova 13','Smartphone Huawei',1699.90,'Activo'),
(10,5,1,10,'Samsung Galaxy S25','Smartphone Samsung Premium',3899.90,'Activo'),
(11,3,11,11,'Monitor LG 24','Monitor Full HD 24 pulgadas',699.90,'Activo'),
(12,3,5,12,'Monitor HP 27','Monitor IPS 27 pulgadas',899.90,'Activo'),
(13,3,6,13,'Monitor Dell 24','Monitor Dell profesional',799.90,'Activo'),
(14,3,7,14,'Monitor ASUS Gaming','Monitor Gamer 165Hz',1199.90,'Activo'),
(15,3,15,15,'Monitor MSI Curvo','Monitor Curvo Gaming',1399.90,'Activo'),
(16,4,9,16,'Teclado Logitech K120','Teclado USB',59.90,'Activo'),
(17,4,14,17,'Teclado HyperX Alloy','Teclado mecanico gamer',349.90,'Activo'),
(18,4,15,18,'Teclado MSI GK30','Teclado RGB',279.90,'Activo'),
(19,4,9,19,'Teclado Logitech MX','Teclado inalambrico',429.90,'Activo'),
(20,4,7,20,'Teclado ASUS TUF','Teclado gamer resistente',299.90,'Activo'),
(21,9,10,21,'Sony WH-CH520','Audifonos Bluetooth',199.90,'Activo'),
(22,9,20,22,'JBL Tune 720BT','Audifonos inalambricos',299.90,'Activo'),
(23,9,11,23,'LG Tone Free','Audifonos TWS',349.90,'Activo'),
(24,9,1,24,'Samsung Buds FE','Audifonos Samsung',259.90,'Activo'),
(25,9,2,25,'AirPods 4','Audifonos Apple',799.90,'Activo'),
(26,10,20,26,'JBL Flip 6','Parlante portatil Bluetooth',499.90,'Activo'),
(27,10,10,27,'Sony SRS-XB100','Parlante portatil Sony',259.90,'Activo'),
(28,10,19,28,'Philips TAS2505','Parlante compacto',149.90,'Activo'),
(29,10,11,29,'LG XBoom Go','Parlante LG',399.90,'Activo'),
(30,10,1,30,'Samsung Sound Tower','Parlante potente',999.90,'Activo'),
(31,11,11,31,'Smart TV LG 55','Televisor 4K UHD',2399.90,'Activo'),
(32,11,10,32,'Smart TV Sony 50','Televisor Android TV',2699.90,'Activo'),
(33,11,1,33,'Smart TV Samsung 55','Televisor Crystal UHD',2599.90,'Activo'),
(34,11,19,34,'Smart TV Philips 50','Televisor Ambilight',2499.90,'Activo'),
(35,11,12,35,'Smart TV Huawei Vision','Televisor inteligente',2299.90,'Activo'),
(36,13,18,36,'Impresora Epson L3250','Impresora multifuncional',899.90,'Activo'),
(37,13,17,37,'Impresora Canon G3170','Impresora sistema continuo',999.90,'Activo'),
(38,13,5,38,'Impresora HP Smart Tank','Impresora inalambrica',1099.90,'Activo'),
(39,13,18,39,'Epson EcoTank L4260','Impresora empresarial',1299.90,'Activo'),
(40,13,17,40,'Canon PIXMA G2170','Impresora domestica',799.90,'Activo'),
(41,19,1,41,'Camara Samsung SmartCam','Camara WiFi Inteligente',349.90,'Activo'),
(42,19,19,42,'Camara Philips Home','Camara de vigilancia',299.90,'Activo'),
(43,20,2,43,'Apple HomePod Mini','Asistente inteligente',599.90,'Activo'),
(44,20,1,44,'Samsung SmartThings Hub','Control hogar inteligente',449.90,'Activo'),
(45,20,11,45,'LG ThinQ Hub','Centro domotico',499.90,'Activo'),
(46,7,10,46,'PlayStation 5 Slim','Consola Sony PS5',2499.90,'Activo'),
(47,7,12,47,'Nintendo Switch OLED','Consola Nintendo',1599.90,'Activo'),
(48,7,15,48,'MSI Claw','Consola portatil gaming',2999.90,'Activo'),
(49,8,2,49,'EA Sports FC 26','Videojuego de futbol',299.90,'Activo'),
(50,8,10,50,'Gran Turismo 8','Videojuego de carreras',279.90,'Activo');

-- ==========================================
-- DATOS TABLA VARIANTE_PRODUCTOS (50)
-- ==========================================
INSERT INTO Variante_Productos (VarianteID, ProductoID, Tipo, Valor) VALUES
(1,1,'RAM','8GB'),
(2,1,'RAM','16GB'),
(3,2,'Almacenamiento','256GB SSD'),
(4,3,'Almacenamiento','512GB SSD'),
(5,4,'Color','Negro'),
(6,6,'Color','Azul'),
(7,7,'Color','Negro'),
(8,8,'Color','Verde'),
(9,9,'Color','Blanco'),
(10,10,'Color','Gris'),
(11,11,'Tamano','24 Pulgadas'),
(12,12,'Tamano','27 Pulgadas'),
(13,14,'Frecuencia','165Hz'),
(14,15,'Frecuencia','144Hz'),
(15,21,'Color','Negro'),
(16,22,'Color','Azul'),
(17,31,'Tamano','55 Pulgadas'),
(18,32,'Tamano','50 Pulgadas'),
(19,46,'Edicion','Slim'),
(20,47,'Pantalla','OLED'),
(21,1,'RAM','32GB'),
(22,2,'Color','Gris'),
(23,3,'Color','Plata'),
(24,4,'Color','Blanco'),
(25,5,'Color','Negro'),
(26,6,'Color','Negro'),
(27,7,'Almacenamiento','256GB'),
(28,8,'Color','Negro'),
(29,9,'Color','Azul'),
(30,10,'Color','Blanco'),
(31,11,'Color','Negro'),
(32,12,'Color','Blanco'),
(33,13,'Color','Negro'),
(34,14,'Color','Negro'),
(35,15,'Color','Negro'),
(36,16,'Color','Negro'),
(37,17,'Switch','Red'),
(38,18,'Color','Negro'),
(39,19,'Color','Negro'),
(40,20,'Color','Negro'),
(41,21,'Color','Blanco'),
(42,22,'Color','Negro'),
(43,23,'Color','Negro'),
(44,24,'Color','Blanco'),
(45,25,'Color','Blanco'),
(46,26,'Color','Negro'),
(47,27,'Color','Azul'),
(48,28,'Color','Negro'),
(49,29,'Color','Negro'),
(50,30,'Color','Negro');

-- ==========================================
-- DATOS TABLA IMAGEN_PRODUCTOS (50)
-- ==========================================
INSERT INTO Imagen_Productos (ImagenID, ProductoID, RutaImagen) VALUES
(1,1,'img/productos/laptop_lenovo_ideapad15.jpg'),
(2,2,'img/productos/laptop_hp14.jpg'),
(3,3,'img/productos/laptop_dell_inspiron.jpg'),
(4,4,'img/productos/laptop_asus_vivobook.jpg'),
(5,5,'img/productos/laptop_acer_aspire.jpg'),
(6,6,'img/productos/samsung_galaxy_a55.jpg'),
(7,7,'img/productos/iphone15.jpg'),
(8,8,'img/productos/xiaomi_redmi_note13.jpg'),
(9,9,'img/productos/huawei_nova13.jpg'),
(10,10,'img/productos/samsung_galaxy_s25.jpg'),
(11,11,'img/productos/monitor_lg24.jpg'),
(12,14,'img/productos/monitor_asus_gaming.jpg'),
(13,21,'img/productos/sony_whch520.jpg'),
(14,22,'img/productos/jbl_tune720bt.jpg'),
(15,26,'img/productos/jbl_flip6.jpg'),
(16,27,'img/productos/sony_srs_xb100.jpg'),
(17,31,'img/productos/smarttv_lg55.jpg'),
(18,33,'img/productos/smarttv_samsung55.jpg'),
(19,46,'img/productos/playstation5_slim.jpg'),
(20,47,'img/productos/nintendo_switch_oled.jpg'),
(21,2,'img/productos/laptop_hp14_v2.jpg'),
(22,3,'img/productos/laptop_dell_v2.jpg'),
(23,4,'img/productos/laptop_asus_v2.jpg'),
(24,5,'img/productos/laptop_acer_v2.jpg'),
(25,6,'img/productos/samsung_a55_v2.jpg'),
(26,7,'img/productos/iphone15_v2.jpg'),
(27,8,'img/productos/xiaomi_v2.jpg'),
(28,9,'img/productos/huawei_v2.jpg'),
(29,10,'img/productos/galaxy_s25_v2.jpg'),
(30,12,'img/productos/monitor_hp27.jpg'),
(31,13,'img/productos/monitor_dell24.jpg'),
(32,15,'img/productos/monitor_msi_curvo.jpg'),
(33,16,'img/productos/teclado_logitech_k120.jpg'),
(34,17,'img/productos/teclado_hyperx.jpg'),
(35,18,'img/productos/teclado_msi_gk30.jpg'),
(36,19,'img/productos/teclado_logitech_mx.jpg'),
(37,20,'img/productos/teclado_asus_tuf.jpg'),
(38,23,'img/productos/lg_tone_free.jpg'),
(39,24,'img/productos/samsung_buds_fe.jpg'),
(40,25,'img/productos/airpods4.jpg'),
(41,28,'img/productos/philips_tas2505.jpg'),
(42,29,'img/productos/lg_xboom.jpg'),
(43,30,'img/productos/samsung_tower.jpg'),
(44,32,'img/productos/smarttv_sony50.jpg'),
(45,34,'img/productos/smarttv_philips50.jpg'),
(46,35,'img/productos/huawei_vision.jpg'),
(47,36,'img/productos/epson_l3250.jpg'),
(48,37,'img/productos/canon_g3170.jpg'),
(49,38,'img/productos/hp_smart_tank.jpg'),
(50,39,'img/productos/epson_ecotank.jpg');

-- ==========================================
-- DATOS TABLA INVENTARIO (50)
-- ==========================================
INSERT INTO Inventario (InventarioID, ProductoID, Cantidad) VALUES
(1,1,25),(2,2,18),(3,3,20),(4,4,15),(5,5,22),
(6,6,50),(7,7,30),(8,8,45),(9,9,28),(10,10,25),
(11,11,35),(12,12,30),(13,13,26),(14,14,18),(15,15,15),
(16,16,80),(17,17,40),(18,18,38),(19,19,25),(20,20,32),
(21,21,60),(22,22,55),(23,23,40),(24,24,45),(25,25,35),
(26,26,25),(27,27,30),(28,28,50),(29,29,28),(30,30,15),
(31,31,12),(32,32,10),(33,33,14),(34,34,11),(35,35,9),
(36,36,20),(37,37,18),(38,38,15),(39,39,12),(40,40,22),
(41,41,35),(42,42,40),(43,43,18),(44,44,20),(45,45,17),
(46,46,8),(47,47,10),(48,48,6),(49,49,70),(50,50,65);

-- ==========================================
-- DATOS TABLA MOVIMIENTO_INVENTARIO (50)
-- ==========================================
INSERT INTO Movimiento_Inventario (MovimientoID, ProductoID, TipoMovimiento, Cantidad, FechaMovimiento) VALUES
(1,1,'Entrada',10,'2025-01-05'),
(2,2,'Entrada',15,'2025-01-06'),
(3,3,'Salida',2,'2025-01-07'),
(4,4,'Entrada',8,'2025-01-08'),
(5,5,'Salida',1,'2025-01-09'),
(6,6,'Entrada',20,'2025-01-10'),
(7,7,'Salida',3,'2025-01-11'),
(8,8,'Entrada',25,'2025-01-12'),
(9,9,'Salida',2,'2025-01-13'),
(10,10,'Entrada',12,'2025-01-14'),
(11,11,'Entrada',10,'2025-01-15'),
(12,12,'Salida',2,'2025-01-16'),
(13,13,'Entrada',8,'2025-01-17'),
(14,14,'Salida',1,'2025-01-18'),
(15,15,'Entrada',6,'2025-01-19'),
(16,16,'Entrada',30,'2025-01-20'),
(17,17,'Salida',5,'2025-01-21'),
(18,18,'Entrada',15,'2025-01-22'),
(19,19,'Salida',3,'2025-01-23'),
(20,20,'Entrada',12,'2025-01-24'),
(21,21,'Entrada',20,'2025-01-25'),
(22,22,'Salida',4,'2025-01-26'),
(23,23,'Entrada',10,'2025-01-27'),
(24,24,'Salida',3,'2025-01-28'),
(25,25,'Entrada',8,'2025-01-29'),
(26,26,'Entrada',10,'2025-01-30'),
(27,27,'Salida',2,'2025-01-31'),
(28,28,'Entrada',15,'2025-02-01'),
(29,29,'Salida',1,'2025-02-02'),
(30,30,'Entrada',5,'2025-02-03'),
(31,31,'Entrada',4,'2025-02-04'),
(32,32,'Salida',1,'2025-02-05'),
(33,33,'Entrada',5,'2025-02-06'),
(34,34,'Salida',1,'2025-02-07'),
(35,35,'Entrada',3,'2025-02-08'),
(36,36,'Entrada',8,'2025-02-09'),
(37,37,'Salida',2,'2025-02-10'),
(38,38,'Entrada',6,'2025-02-11'),
(39,39,'Salida',1,'2025-02-12'),
(40,40,'Entrada',7,'2025-02-13'),
(41,41,'Entrada',12,'2025-02-14'),
(42,42,'Salida',3,'2025-02-15'),
(43,43,'Entrada',5,'2025-02-16'),
(44,44,'Salida',1,'2025-02-17'),
(45,45,'Entrada',4,'2025-02-18'),
(46,46,'Entrada',3,'2025-02-19'),
(47,47,'Salida',1,'2025-02-20'),
(48,48,'Entrada',2,'2025-02-21'),
(49,49,'Salida',6,'2025-02-22'),
(50,50,'Salida',4,'2025-02-23');

-- ==========================================
-- DATOS TABLA CARRITOS (50)
-- ==========================================
INSERT INTO Carritos (CarritoID, ClienteID, FechaCreacion) VALUES
(1,1,'2025-03-01'),(2,2,'2025-03-02'),(3,3,'2025-03-03'),(4,4,'2025-03-04'),(5,5,'2025-03-05'),
(6,6,'2025-03-06'),(7,7,'2025-03-07'),(8,8,'2025-03-08'),(9,9,'2025-03-09'),(10,10,'2025-03-10'),
(11,11,'2025-03-11'),(12,12,'2025-03-12'),(13,13,'2025-03-13'),(14,14,'2025-03-14'),(15,15,'2025-03-15'),
(16,16,'2025-03-16'),(17,17,'2025-03-17'),(18,18,'2025-03-18'),(19,19,'2025-03-19'),(20,20,'2025-03-20'),
(21,21,'2025-03-21'),(22,22,'2025-03-22'),(23,23,'2025-03-23'),(24,24,'2025-03-24'),(25,25,'2025-03-25'),
(26,26,'2025-03-26'),(27,27,'2025-03-27'),(28,28,'2025-03-28'),(29,29,'2025-03-29'),(30,30,'2025-03-30'),
(31,31,'2025-03-31'),(32,32,'2025-04-01'),(33,33,'2025-04-02'),(34,34,'2025-04-03'),(35,35,'2025-04-04'),
(36,36,'2025-04-05'),(37,37,'2025-04-06'),(38,38,'2025-04-07'),(39,39,'2025-04-08'),(40,40,'2025-04-09'),
(41,41,'2025-04-10'),(42,42,'2025-04-11'),(43,43,'2025-04-12'),(44,44,'2025-04-13'),(45,45,'2025-04-14'),
(46,46,'2025-04-15'),(47,47,'2025-04-16'),(48,48,'2025-04-17'),(49,49,'2025-04-18'),(50,50,'2025-04-19');

-- ==========================================
-- DATOS TABLA DETALLE_CARRITOS (50)
-- ==========================================
INSERT INTO Detalle_Carritos (DetalleCarritoID, CarritoID, ProductoID, Cantidad) VALUES
(1,1,1,1),(2,2,2,2),(3,3,3,1),(4,4,4,1),(5,5,5,2),
(6,6,6,1),(7,7,7,1),(8,8,8,2),(9,9,9,1),(10,10,10,1),
(11,11,11,2),(12,12,12,1),(13,13,13,1),(14,14,14,1),(15,15,15,2),
(16,16,16,3),(17,17,17,1),(18,18,18,2),(19,19,19,1),(20,20,20,1),
(21,21,21,2),(22,22,22,1),(23,23,23,1),(24,24,24,2),(25,25,25,1),
(26,26,26,1),(27,27,27,2),(28,28,28,3),(29,29,29,1),(30,30,30,1),
(31,31,31,1),(32,32,32,1),(33,33,33,2),(34,34,34,1),(35,35,35,1),
(36,36,36,2),(37,37,37,1),(38,38,38,1),(39,39,39,2),(40,40,40,1),
(41,41,41,1),(42,42,42,2),(43,43,43,1),(44,44,44,1),(45,45,45,2),
(46,46,46,1),(47,47,47,1),(48,48,48,1),(49,49,49,3),(50,50,50,2);

-- ==========================================
-- DATOS TABLA TRANSPORTISTAS (50)
-- ==========================================
INSERT INTO Transportistas (TransportistaID, Nombre, Telefono) VALUES
(1,'Olva Courier','980000001'),
(2,'Shalom Express','980000002'),
(3,'Marvisur','980000003'),
(4,'Flores Cargo','980000004'),
(5,'Cruz del Sur Cargo','980000005'),
(6,'DHL Peru','980000006'),
(7,'FedEx Peru','980000007'),
(8,'UPS Peru','980000008'),
(9,'Servientrega','980000009'),
(10,'Scharff','980000010'),
(11,'Ransa Distribucion','980000011'),
(12,'Logistica Andina','980000012'),
(13,'Express Cargo SAC','980000013'),
(14,'Transporte Nacional','980000014'),
(15,'Peru Delivery','980000015'),
(16,'Fast Courier','980000016'),
(17,'Envios Seguros','980000017'),
(18,'Andes Express','980000018'),
(19,'Cargo Plus','980000019'),
(20,'Logistica Integral','980000020'),
(21,'Delivery Peru SAC','980000021'),
(22,'Transportes Unidos','980000022'),
(23,'Rapid Express','980000023'),
(24,'Express Logistics','980000024'),
(25,'Envios Nacionales','980000025'),
(26,'Courier Premium','980000026'),
(27,'Cargo Internacional','980000027'),
(28,'Distribuciones Lima','980000028'),
(29,'Logistica Moderna','980000029'),
(30,'Andina Cargo','980000030'),
(31,'Peru Cargo Express','980000031'),
(32,'Logistica Total','980000032'),
(33,'Delivery Solutions','980000033'),
(34,'Express Andino','980000034'),
(35,'Envio Seguro SAC','980000035'),
(36,'Transportes del Peru','980000036'),
(37,'Cargo Logistics','980000037'),
(38,'Fast Delivery Peru','980000038'),
(39,'Red Courier','980000039'),
(40,'Transporte Express','980000040'),
(41,'Cargo Master','980000041'),
(42,'Logistica Empresarial','980000042'),
(43,'Delivery Group','980000043'),
(44,'Courier Nacional','980000044'),
(45,'Express Peru','980000045'),
(46,'Distribucion Inteligente','980000046'),
(47,'Logistica Global','980000047'),
(48,'Cargo Expert','980000048'),
(49,'Transporte Eficiente','980000049'),
(50,'Envios Premium','980000050');

-- ==========================================
-- DATOS TABLA METODOS_PAGO (50)
-- ==========================================
INSERT INTO Metodos_Pago (MetodoPagoID, Nombre) VALUES
(1,'Tarjeta de Credito'),
(2,'Tarjeta de Debito'),
(3,'Yape'),
(4,'Plin'),
(5,'Transferencia Bancaria'),
(6,'Pago Efectivo'),
(7,'PayPal'),
(8,'Google Pay'),
(9,'Apple Pay'),
(10,'Pago Contra Entrega'),
(11,'Bitcoin'),
(12,'Ethereum'),
(13,'USDT'),
(14,'Western Union'),
(15,'MoneyGram'),
(16,'Cheque'),
(17,'Deposito Bancario'),
(18,'Billetera Movil'),
(19,'Criptomonedas'),
(20,'Pago en Tienda'),
(21,'Visa'),
(22,'Mastercard'),
(23,'American Express'),
(24,'Diners Club'),
(25,'Discover'),
(26,'Nequi'),
(27,'Mercado Pago'),
(28,'Pix'),
(29,'Alipay'),
(30,'WeChat Pay'),
(31,'BBVA'),
(32,'BCP'),
(33,'Interbank'),
(34,'Scotiabank'),
(35,'Banco de la Nacion'),
(36,'Caja Piura'),
(37,'Caja Arequipa'),
(38,'Caja Trujillo'),
(39,'Financiera Oh'),
(40,'Crediscotia'),
(41,'Tarjeta Cencosud'),
(42,'Tarjeta Ripley'),
(43,'Tarjeta Saga'),
(44,'Tarjeta Falabella'),
(45,'Efectivo USD'),
(46,'Efectivo EUR'),
(47,'Transferencia Swift'),
(48,'Transferencia ACH'),
(49,'Cheque Certificado'),
(50,'Giro Postal');

-- ==========================================
-- DATOS TABLA PEDIDOS (50)
-- ==========================================
INSERT INTO Pedidos (PedidoID, ClienteID, DireccionID, FechaPedido, Estado) VALUES
(1,1,1,'2025-04-01','Entregado'),
(2,2,2,'2025-04-02','Entregado'),
(3,3,3,'2025-04-03','Enviado'),
(4,4,4,'2025-04-04','Entregado'),
(5,5,5,'2025-04-05','Procesando'),
(6,6,6,'2025-04-06','Entregado'),
(7,7,7,'2025-04-07','Enviado'),
(8,8,8,'2025-04-08','Entregado'),
(9,9,9,'2025-04-09','Procesando'),
(10,10,10,'2025-04-10','Entregado'),
(11,11,11,'2025-04-11','Entregado'),
(12,12,12,'2025-04-12','Enviado'),
(13,13,13,'2025-04-13','Entregado'),
(14,14,14,'2025-04-14','Procesando'),
(15,15,15,'2025-04-15','Entregado'),
(16,16,16,'2025-04-16','Enviado'),
(17,17,17,'2025-04-17','Entregado'),
(18,18,18,'2025-04-18','Procesando'),
(19,19,19,'2025-04-19','Entregado'),
(20,20,20,'2025-04-20','Enviado'),
(21,21,21,'2025-04-21','Entregado'),
(22,22,22,'2025-04-22','Procesando'),
(23,23,23,'2025-04-23','Entregado'),
(24,24,24,'2025-04-24','Enviado'),
(25,25,25,'2025-04-25','Entregado'),
(26,26,26,'2025-04-26','Procesando'),
(27,27,27,'2025-04-27','Entregado'),
(28,28,28,'2025-04-28','Enviado'),
(29,29,29,'2025-04-29','Entregado'),
(30,30,30,'2025-04-30','Procesando'),
(31,31,31,'2025-05-01','Entregado'),
(32,32,32,'2025-05-02','Enviado'),
(33,33,33,'2025-05-03','Entregado'),
(34,34,34,'2025-05-04','Procesando'),
(35,35,35,'2025-05-05','Entregado'),
(36,36,36,'2025-05-06','Enviado'),
(37,37,37,'2025-05-07','Entregado'),
(38,38,38,'2025-05-08','Procesando'),
(39,39,39,'2025-05-09','Entregado'),
(40,40,40,'2025-05-10','Enviado'),
(41,41,41,'2025-05-11','Entregado'),
(42,42,42,'2025-05-12','Procesando'),
(43,43,43,'2025-05-13','Entregado'),
(44,44,44,'2025-05-14','Enviado'),
(45,45,45,'2025-05-15','Entregado'),
(46,46,46,'2025-05-16','Procesando'),
(47,47,47,'2025-05-17','Entregado'),
(48,48,48,'2025-05-18','Enviado'),
(49,49,49,'2025-05-19','Entregado'),
(50,50,50,'2025-05-20','Procesando');

-- ==========================================
-- DATOS TABLA DETALLE_PEDIDOS (50)
-- ==========================================
INSERT INTO Detalle_Pedidos (DetalleID, PedidoID, ProductoID, Cantidad, PrecioUnitario) VALUES
(1,1,1,1,2499.90),(2,2,2,1,2299.90),(3,3,3,1,2899.90),(4,4,4,1,2699.90),(5,5,5,2,2399.90),
(6,6,6,1,1499.90),(7,7,7,1,4299.90),(8,8,8,2,1299.90),(9,9,9,1,1699.90),(10,10,10,1,3899.90),
(11,11,11,1,699.90),(12,12,12,1,899.90),(13,13,13,2,799.90),(14,14,14,1,1199.90),(15,15,15,1,1399.90),
(16,16,16,3,59.90),(17,17,17,1,349.90),(18,18,18,2,279.90),(19,19,19,1,429.90),(20,20,20,1,299.90),
(21,21,21,2,199.90),(22,22,22,1,299.90),(23,23,23,1,349.90),(24,24,24,2,259.90),(25,25,25,1,799.90),
(26,26,26,1,499.90),(27,27,27,2,259.90),(28,28,28,3,149.90),(29,29,29,1,399.90),(30,30,30,1,999.90),
(31,31,31,1,2399.90),(32,32,32,1,2699.90),(33,33,33,1,2599.90),(34,34,34,1,2499.90),(35,35,35,1,2299.90),
(36,36,36,2,899.90),(37,37,37,1,999.90),(38,38,38,1,1099.90),(39,39,39,1,1299.90),(40,40,40,2,799.90),
(41,41,41,1,349.90),(42,42,42,2,299.90),(43,43,43,1,599.90),(44,44,44,1,449.90),(45,45,45,1,499.90),
(46,46,46,1,2499.90),(47,47,47,1,1599.90),(48,48,48,1,2999.90),(49,49,49,3,299.90),(50,50,50,2,279.90);

-- ==========================================
-- DATOS TABLA PAGOS (50)
-- ==========================================
INSERT INTO Pagos (PagoID, PedidoID, MetodoPagoID, Monto, FechaPago, Estado, Referencia) VALUES
(1,1,1,2499.90,'2025-04-02','Pagado','REF00001'),
(2,2,2,2299.90,'2025-04-03','Pagado','REF00002'),
(3,3,3,2899.90,'2025-04-04','Pagado','REF00003'),
(4,4,4,2699.90,'2025-04-05','Pagado','REF00004'),
(5,5,5,4799.80,'2025-04-06','Pendiente','REF00005'),
(6,6,6,1499.90,'2025-04-07','Pagado','REF00006'),
(7,7,7,4299.90,'2025-04-08','Pagado','REF00007'),
(8,8,8,2599.80,'2025-04-09','Pagado','REF00008'),
(9,9,9,1699.90,'2025-04-10','Pendiente','REF00009'),
(10,10,10,3899.90,'2025-04-11','Pagado','REF00010'),
(11,11,1,699.90,'2025-04-12','Pagado','REF00011'),
(12,12,2,899.90,'2025-04-13','Pagado','REF00012'),
(13,13,3,1599.80,'2025-04-14','Pagado','REF00013'),
(14,14,4,1199.90,'2025-04-15','Pendiente','REF00014'),
(15,15,5,1399.90,'2025-04-16','Pagado','REF00015'),
(16,16,6,179.70,'2025-04-17','Pagado','REF00016'),
(17,17,7,349.90,'2025-04-18','Pagado','REF00017'),
(18,18,8,559.80,'2025-04-19','Pendiente','REF00018'),
(19,19,9,429.90,'2025-04-20','Pagado','REF00019'),
(20,20,10,299.90,'2025-04-21','Pagado','REF00020'),
(21,21,1,399.80,'2025-04-22','Pagado','REF00021'),
(22,22,2,299.90,'2025-04-23','Pagado','REF00022'),
(23,23,3,349.90,'2025-04-24','Pagado','REF00023'),
(24,24,4,519.80,'2025-04-25','Pendiente','REF00024'),
(25,25,5,799.90,'2025-04-26','Pagado','REF00025'),
(26,26,6,499.90,'2025-04-27','Pagado','REF00026'),
(27,27,7,519.80,'2025-04-28','Pagado','REF00027'),
(28,28,8,449.70,'2025-04-29','Pagado','REF00028'),
(29,29,9,399.90,'2025-04-30','Pagado','REF00029'),
(30,30,10,999.90,'2025-05-01','Pendiente','REF00030'),
(31,31,1,2399.90,'2025-05-02','Pagado','REF00031'),
(32,32,2,2699.90,'2025-05-03','Pagado','REF00032'),
(33,33,3,2599.90,'2025-05-04','Pagado','REF00033'),
(34,34,4,2499.90,'2025-05-05','Pendiente','REF00034'),
(35,35,5,2299.90,'2025-05-06','Pagado','REF00035'),
(36,36,6,1799.80,'2025-05-07','Pagado','REF00036'),
(37,37,7,999.90,'2025-05-08','Pagado','REF00037'),
(38,38,8,1099.90,'2025-05-09','Pendiente','REF00038'),
(39,39,9,1299.90,'2025-05-10','Pagado','REF00039'),
(40,40,10,1599.80,'2025-05-11','Pagado','REF00040'),
(41,41,1,349.90,'2025-05-12','Pagado','REF00041'),
(42,42,2,599.80,'2025-05-13','Pendiente','REF00042'),
(43,43,3,599.90,'2025-05-14','Pagado','REF00043'),
(44,44,4,449.90,'2025-05-15','Pagado','REF00044'),
(45,45,5,499.90,'2025-05-16','Pagado','REF00045'),
(46,46,6,2499.90,'2025-05-17','Pendiente','REF00046'),
(47,47,7,1599.90,'2025-05-18','Pagado','REF00047'),
(48,48,8,2999.90,'2025-05-19','Pagado','REF00048'),
(49,49,9,899.70,'2025-05-20','Pagado','REF00049'),
(50,50,10,559.80,'2025-05-21','Pendiente','REF00050');

-- ==========================================
-- DATOS TABLA ENVIOS (50)
-- ==========================================
INSERT INTO Envios (EnvioID, PedidoID, TransportistaID, NumeroGuia, FechaEstimada, Estado) VALUES
(1,1,1,'GUIA00001','2025-04-05','Entregado'),
(2,2,2,'GUIA00002','2025-04-06','Entregado'),
(3,3,3,'GUIA00003','2025-04-07','En Camino'),
(4,4,4,'GUIA00004','2025-04-08','Entregado'),
(5,5,5,'GUIA00005','2025-04-09','Preparando'),
(6,6,6,'GUIA00006','2025-04-10','Entregado'),
(7,7,7,'GUIA00007','2025-04-11','En Camino'),
(8,8,8,'GUIA00008','2025-04-12','Entregado'),
(9,9,9,'GUIA00009','2025-04-13','Preparando'),
(10,10,10,'GUIA00010','2025-04-14','Entregado'),
(11,11,11,'GUIA00011','2025-04-15','Entregado'),
(12,12,12,'GUIA00012','2025-04-16','En Camino'),
(13,13,13,'GUIA00013','2025-04-17','Entregado'),
(14,14,14,'GUIA00014','2025-04-18','Preparando'),
(15,15,15,'GUIA00015','2025-04-19','Entregado'),
(16,16,16,'GUIA00016','2025-04-20','En Camino'),
(17,17,17,'GUIA00017','2025-04-21','Entregado'),
(18,18,18,'GUIA00018','2025-04-22','Preparando'),
(19,19,19,'GUIA00019','2025-04-23','Entregado'),
(20,20,20,'GUIA00020','2025-04-24','En Camino'),
(21,21,21,'GUIA00021','2025-04-25','Entregado'),
(22,22,22,'GUIA00022','2025-04-26','Preparando'),
(23,23,23,'GUIA00023','2025-04-27','Entregado'),
(24,24,24,'GUIA00024','2025-04-28','En Camino'),
(25,25,25,'GUIA00025','2025-04-29','Entregado'),
(26,26,26,'GUIA00026','2025-04-30','Preparando'),
(27,27,27,'GUIA00027','2025-05-01','Entregado'),
(28,28,28,'GUIA00028','2025-05-02','En Camino'),
(29,29,29,'GUIA00029','2025-05-03','Entregado'),
(30,30,30,'GUIA00030','2025-05-04','Preparando'),
(31,31,31,'GUIA00031','2025-05-05','Entregado'),
(32,32,32,'GUIA00032','2025-05-06','En Camino'),
(33,33,33,'GUIA00033','2025-05-07','Entregado'),
(34,34,34,'GUIA00034','2025-05-08','Preparando'),
(35,35,35,'GUIA00035','2025-05-09','Entregado'),
(36,36,36,'GUIA00036','2025-05-10','En Camino'),
(37,37,37,'GUIA00037','2025-05-11','Entregado'),
(38,38,38,'GUIA00038','2025-05-12','Preparando'),
(39,39,39,'GUIA00039','2025-05-13','Entregado'),
(40,40,40,'GUIA00040','2025-05-14','En Camino'),
(41,41,41,'GUIA00041','2025-05-15','Entregado'),
(42,42,42,'GUIA00042','2025-05-16','Preparando'),
(43,43,43,'GUIA00043','2025-05-17','Entregado'),
(44,44,44,'GUIA00044','2025-05-18','En Camino'),
(45,45,45,'GUIA00045','2025-05-19','Entregado'),
(46,46,46,'GUIA00046','2025-05-20','Preparando'),
(47,47,47,'GUIA00047','2025-05-21','Entregado'),
(48,48,48,'GUIA00048','2025-05-22','En Camino'),
(49,49,49,'GUIA00049','2025-05-23','Entregado'),
(50,50,50,'GUIA00050','2025-05-24','Preparando');

-- ==========================================
-- DATOS TABLA RECLAMOS (50)
-- ==========================================
INSERT INTO Reclamos (ReclamoID, PedidoID, Descripcion, FechaReclamo, Estado) VALUES
(1,3,'Demora en la entrega del pedido.','2025-04-10','Resuelto'),
(2,5,'Producto recibido con empaque danado.','2025-04-12','En Proceso'),
(3,7,'No se actualiza el estado del envio.','2025-04-14','Resuelto'),
(4,9,'Producto diferente al solicitado.','2025-04-16','Pendiente'),
(5,12,'Faltan accesorios incluidos en la compra.','2025-04-18','Resuelto'),
(6,14,'Equipo presenta fallas al encender.','2025-04-20','En Proceso'),
(7,18,'Pedido llego incompleto.','2025-04-22','Pendiente'),
(8,20,'Retraso excesivo en la entrega.','2025-04-24','Resuelto'),
(9,22,'Cobro duplicado registrado.','2025-04-26','Resuelto'),
(10,24,'Producto con defectos esteticos.','2025-04-28','En Proceso'),
(11,26,'Problemas con la garantia del producto.','2025-05-01','Pendiente'),
(12,28,'Articulo recibido en color incorrecto.','2025-05-03','Resuelto'),
(13,30,'Error en los datos de envio.','2025-05-05','Resuelto'),
(14,33,'Producto no coincide con la descripcion.','2025-05-07','En Proceso'),
(15,36,'Demora en la confirmacion del pago.','2025-05-09','Resuelto'),
(16,38,'Falta una unidad del pedido.','2025-05-11','Pendiente'),
(17,42,'Producto llego con danos visibles.','2025-05-13','En Proceso'),
(18,44,'No se recibio comprobante de pago.','2025-05-15','Resuelto'),
(19,46,'Problema con el funcionamiento del equipo.','2025-05-17','Pendiente'),
(20,49,'Entrega realizada en fecha distinta a la programada.','2025-05-19','Resuelto'),
(21,1,'Producto llego despues de la fecha limite.','2025-04-08','Resuelto'),
(22,4,'Cargo adicional no autorizado.','2025-04-11','En Proceso'),
(23,6,'Embalaje insuficiente.','2025-04-13','Pendiente'),
(24,8,'Producto no encendio al recibirlo.','2025-04-15','Resuelto'),
(25,10,'La descripcion del producto es incorrecta.','2025-04-17','En Proceso'),
(26,11,'Talla enviada no corresponde.','2025-04-19','Resuelto'),
(27,13,'Color del producto no coincide.','2025-04-21','Pendiente'),
(28,15,'Piezas faltantes en el empaque.','2025-04-23','Resuelto'),
(29,17,'Mal funcionamiento del software.','2025-04-25','En Proceso'),
(30,19,'No se puede instalar correctamente.','2025-04-27','Pendiente'),
(31,21,'Garantia no esta registrada.','2025-04-29','Resuelto'),
(32,23,'Politica de devolucion confusa.','2025-05-01','En Proceso'),
(33,25,'El repartidor no llamo antes de entregar.','2025-05-03','Resuelto'),
(34,27,'El producto huele a humedad.','2025-05-05','Pendiente'),
(35,29,'La bateria se descarga rapidamente.','2025-05-07','En Proceso'),
(36,31,'El producto emite un ruido extrano.','2025-05-09','Resuelto'),
(37,32,'La pantalla tiene una raya vertical.','2025-05-11','En Proceso'),
(38,34,'El producto no es original.','2025-05-13','Pendiente'),
(39,35,'El cargador no funciona.','2025-05-15','Resuelto'),
(40,37,'El software tiene errores de fabrica.','2025-05-17','En Proceso'),
(41,39,'La impresora mancha el papel.','2025-05-19','Resuelto'),
(42,40,'No reconoce papel de 60 gramos.','2025-05-21','Pendiente'),
(43,41,'El microfono no capta bien el audio.','2025-05-23','Resuelto'),
(44,43,'No se puede configurar con Alexa.','2025-05-25','En Proceso'),
(45,45,'El Hub no se sincroniza.','2025-05-27','Pendiente'),
(46,47,'La base de carga esta danada.','2025-05-29','Resuelto'),
(47,48,'El ventilador hace demasiado ruido.','2025-05-31','En Proceso'),
(48,2,'El teclado tiene letras borradas.','2025-04-07','Resuelto'),
(49,16,'El monitor tiene luz de fuga.','2025-04-22','Pendiente'),
(50,26,'El parlante se apaga solo.','2025-05-03','En Proceso');

-- ==========================================
-- DATOS TABLA DEVOLUCIONES (50)
-- ==========================================
INSERT INTO Devoluciones (DevolucionID, PedidoID, ProductoID, Motivo, Cantidad, FechaDevolucion) VALUES
(1,3,3,'Producto con falla de fabrica',1,'2025-04-12'),
(2,5,5,'Empaque danado durante el transporte',1,'2025-04-14'),
(3,7,7,'Producto no cumple expectativas',1,'2025-04-16'),
(4,9,9,'Articulo incorrecto enviado',1,'2025-04-18'),
(5,12,12,'Accesorios incompletos',1,'2025-04-20'),
(6,14,14,'Monitor con pixeles defectuosos',1,'2025-04-22'),
(7,18,18,'Teclado con fallas en teclas',1,'2025-04-24'),
(8,20,20,'Producto recibido danado',1,'2025-04-26'),
(9,22,22,'No era el modelo solicitado',1,'2025-04-28'),
(10,24,24,'Defectos esteticos visibles',1,'2025-04-30'),
(11,26,26,'Parlante con problemas de bateria',1,'2025-05-02'),
(12,28,28,'Producto diferente al publicado',2,'2025-05-04'),
(13,30,30,'Falla de funcionamiento',1,'2025-05-06'),
(14,33,33,'Televisor con problemas de imagen',1,'2025-05-08'),
(15,36,36,'Impresora defectuosa',1,'2025-05-10'),
(16,38,38,'Error en especificaciones tecnicas',1,'2025-05-12'),
(17,42,42,'Camara inteligente danada',1,'2025-05-14'),
(18,44,44,'Producto incompatible con sistema',1,'2025-05-16'),
(19,46,46,'Consola con problemas de encendido',1,'2025-05-18'),
(20,49,49,'Videojuego recibido en mal estado',2,'2025-05-20'),
(21,1,2,'Producto llego con rayones',1,'2025-04-08'),
(22,4,6,'Funda incorrecta',1,'2025-04-10'),
(23,6,8,'Bateria no dura lo esperado',1,'2025-04-12'),
(24,8,10,'Fallo en el cargador incluido',1,'2025-04-14'),
(25,10,1,'Pantalla tiene una linea',1,'2025-04-16'),
(26,11,13,'Puerto USB no funciona',1,'2025-04-18'),
(27,13,16,'Tecla espacio atascada',1,'2025-04-20'),
(28,15,19,'Conexion Bluetooth inestable',1,'2025-04-22'),
(29,17,21,'Sonido distorsionado',1,'2025-04-24'),
(30,19,25,'Estuche de carga no funciona',1,'2025-04-26'),
(31,21,27,'No sincroniza con el celular',1,'2025-04-28'),
(32,23,29,'Volumen muy bajo',1,'2025-04-30'),
(33,25,31,'Control remoto no funciona',1,'2025-05-02'),
(34,27,23,'Audifono izquierdo no suena',1,'2025-05-04'),
(35,29,32,'Pixeles muertos en pantalla',1,'2025-05-06'),
(36,31,34,'Sonido entrecortado',1,'2025-05-08'),
(37,32,35,'No conecta a WiFi',1,'2025-05-10'),
(38,34,37,'Atasco de papel constante',1,'2025-05-12'),
(39,35,39,'Cabezal de impresion danado',1,'2025-05-14'),
(40,37,40,'No reconoce el cartucho',1,'2025-05-16'),
(41,39,41,'Vision nocturna deficiente',1,'2025-05-18'),
(42,40,43,'No responde a comandos de voz',1,'2025-05-19'),
(43,41,44,'No se conecta con otros dispositivos',1,'2025-05-20'),
(44,43,45,'Aplicacion movil no funciona',1,'2025-05-21'),
(45,45,47,'Joycon presenta drift',1,'2025-05-22'),
(46,47,48,'Sobrecalentamiento al jugar',1,'2025-05-23'),
(47,48,30,'Parlante no enciende',1,'2025-05-24'),
(48,50,11,'Monitor parpadea constantemente',1,'2025-05-25'),
(49,2,46,'Lector de discos no funciona',1,'2025-05-26'),
(50,4,50,'Disco rayado de fabrica',1,'2025-05-27');

-- ==========================================
-- DATOS TABLA ORDENES_COMPRA (50)
-- ==========================================
INSERT INTO Ordenes_Compra (OrdenCompraID, ProveedorID, FechaOrden, Estado) VALUES
(1,1,'2025-01-03','Recibida'),
(2,2,'2025-01-04','Recibida'),
(3,3,'2025-01-05','Recibida'),
(4,4,'2025-01-06','Recibida'),
(5,5,'2025-01-07','Pendiente'),
(6,6,'2025-01-08','Recibida'),
(7,7,'2025-01-09','Recibida'),
(8,8,'2025-01-10','Recibida'),
(9,9,'2025-01-11','Pendiente'),
(10,10,'2025-01-12','Recibida'),
(11,11,'2025-01-13','Recibida'),
(12,12,'2025-01-14','Recibida'),
(13,13,'2025-01-15','Recibida'),
(14,14,'2025-01-16','Pendiente'),
(15,15,'2025-01-17','Recibida'),
(16,16,'2025-01-18','Recibida'),
(17,17,'2025-01-19','Recibida'),
(18,18,'2025-01-20','Pendiente'),
(19,19,'2025-01-21','Recibida'),
(20,20,'2025-01-22','Recibida'),
(21,21,'2025-01-23','Recibida'),
(22,22,'2025-01-24','Pendiente'),
(23,23,'2025-01-25','Recibida'),
(24,24,'2025-01-26','Recibida'),
(25,25,'2025-01-27','Recibida'),
(26,26,'2025-01-28','Pendiente'),
(27,27,'2025-01-29','Recibida'),
(28,28,'2025-01-30','Recibida'),
(29,29,'2025-01-31','Recibida'),
(30,30,'2025-02-01','Pendiente'),
(31,31,'2025-02-02','Recibida'),
(32,32,'2025-02-03','Recibida'),
(33,33,'2025-02-04','Recibida'),
(34,34,'2025-02-05','Pendiente'),
(35,35,'2025-02-06','Recibida'),
(36,36,'2025-02-07','Recibida'),
(37,37,'2025-02-08','Recibida'),
(38,38,'2025-02-09','Pendiente'),
(39,39,'2025-02-10','Recibida'),
(40,40,'2025-02-11','Recibida'),
(41,41,'2025-02-12','Recibida'),
(42,42,'2025-02-13','Pendiente'),
(43,43,'2025-02-14','Recibida'),
(44,44,'2025-02-15','Recibida'),
(45,45,'2025-02-16','Recibida'),
(46,46,'2025-02-17','Pendiente'),
(47,47,'2025-02-18','Recibida'),
(48,48,'2025-02-19','Recibida'),
(49,49,'2025-02-20','Recibida'),
(50,50,'2025-02-21','Pendiente');

-- ==========================================
-- DATOS TABLA DETALLE_ORDENES_COMPRA (50)
-- ==========================================
INSERT INTO Detalle_Ordenes_Compra (DetalleOrdenID, OrdenCompraID, ProductoID, Cantidad, PrecioCosto) VALUES
(1,1,1,20,1800.00),
(2,2,2,15,1700.00),
(3,3,3,18,2200.00),
(4,4,4,20,2000.00),
(5,5,5,25,1750.00),
(6,6,6,40,1100.00),
(7,7,7,15,3500.00),
(8,8,8,50,950.00),
(9,9,9,20,1300.00),
(10,10,10,18,3000.00),
(11,11,11,25,500.00),
(12,12,12,20,650.00),
(13,13,13,22,580.00),
(14,14,14,15,900.00),
(15,15,15,12,1050.00),
(16,16,16,60,35.00),
(17,17,17,25,220.00),
(18,18,18,30,180.00),
(19,19,19,20,280.00),
(20,20,20,25,200.00),
(21,21,21,40,120.00),
(22,22,22,35,180.00),
(23,23,23,25,210.00),
(24,24,24,30,160.00),
(25,25,25,20,550.00),
(26,26,26,18,320.00),
(27,27,27,20,170.00),
(28,28,28,35,90.00),
(29,29,29,18,260.00),
(30,30,30,10,700.00),
(31,31,31,10,1700.00),
(32,32,32,8,1900.00),
(33,33,33,10,1800.00),
(34,34,34,8,1750.00),
(35,35,35,8,1600.00),
(36,36,36,15,650.00),
(37,37,37,12,720.00),
(38,38,38,12,800.00),
(39,39,39,10,950.00),
(40,40,40,15,550.00),
(41,41,41,20,220.00),
(42,42,42,20,180.00),
(43,43,43,12,400.00),
(44,44,44,15,300.00),
(45,45,45,12,340.00),
(46,46,46,8,1800.00),
(47,47,47,10,1100.00),
(48,48,48,6,2200.00),
(49,49,49,50,180.00),
(50,50,50,45,170.00);

-- ==========================================
-- CONSULTAS
-- ==========================================

-- ================================
-- 1. Consultas basicas (SELECT / WHERE)
-- ================================

-- ¿Qué clientes tienen cuenta activa?
SELECT c.* FROM Clientes c INNER JOIN Usuarios u ON c.UsuarioID = u.UsuarioID;

-- ¿Qué productos están disponibles para la venta?
SELECT * FROM Productos WHERE Estado = 'Activo';

-- ¿Qué productos se encuentran sin stock?
SELECT p.Nombre FROM Productos p
LEFT JOIN Inventario i ON p.ProductoID = i.ProductoID
WHERE i.Cantidad IS NULL OR i.Cantidad = 0;

-- ¿Qué pedidos están pendientes?
SELECT * FROM Pedidos WHERE Estado = 'Pendiente';

-- ¿Qué pagos fueron rechazados?
SELECT * FROM Pagos WHERE Estado = 'Rechazado';

-- ¿Qué proveedores están activos?
SELECT * FROM Proveedores;

-- ¿Qué productos tienen variantes registradas?
SELECT DISTINCT p.* FROM Productos p
INNER JOIN Variante_Productos v ON p.ProductoID = v.ProductoID;

-- ¿Qué clientes tienen más de una dirección registrada?
SELECT c.Nombre, c.Apellido, COUNT(d.DireccionID) AS TotalDirecciones
FROM Clientes c INNER JOIN Direcciones d ON c.ClienteID = d.ClienteID
GROUP BY c.ClienteID HAVING COUNT(d.DireccionID) > 1;

-- ¿Qué pedidos fueron cancelados?
SELECT * FROM Pedidos WHERE Estado = 'Cancelado';

-- ¿Qué productos no tienen imagen registrada?
SELECT p.* FROM Productos p
LEFT JOIN Imagen_Productos i ON p.ProductoID = i.ProductoID
WHERE i.ImagenID IS NULL;

-- ================================
-- 2. Funciones de fecha
-- ================================

-- ¿Qué pedidos fueron realizados entre dos fechas específicas?
SELECT * FROM Pedidos WHERE FechaPedido BETWEEN '2025-04-01' AND '2025-04-15';

-- ¿Qué productos tienen precio entre S/ 50 y S/ 300?
SELECT * FROM Productos WHERE Precio BETWEEN 50 AND 300;

-- ¿Qué clientes se registraron entre dos fechas?
SELECT c.* FROM Clientes c
INNER JOIN Usuarios u ON c.UsuarioID = u.UsuarioID
WHERE u.FechaRegistro BETWEEN '2025-01-01' AND '2025-01-15';

-- ¿Qué pagos tienen monto entre S/ 100 y S/ 1000?
SELECT * FROM Pagos WHERE Monto BETWEEN 100 AND 1000;

-- ¿Qué productos tienen stock entre 10 y 50 unidades?
SELECT p.* FROM Productos p
INNER JOIN Inventario i ON p.ProductoID = i.ProductoID
WHERE i.Cantidad BETWEEN 10 AND 50;

-- ¿Qué envíos tienen fecha estimada entre dos fechas?
SELECT * FROM Envios WHERE FechaEstimada BETWEEN '2025-04-01' AND '2025-04-30';

-- ¿Qué productos pertenecen a una lista de categorías usando IN?
SELECT p.* FROM Productos p
INNER JOIN Subcategorias s ON p.SubcategoriaID = s.SubcategoriaID
WHERE s.CategoriaID IN (1, 2, 3);

-- ¿Qué pedidos tienen estado "pagado", "preparado" o "enviado" usando IN?
SELECT * FROM Pedidos WHERE Estado IN ('Pagado', 'Preparado', 'Enviado');

-- ¿Qué clientes pertenecen a una lista de ciudades usando IN?
SELECT c.*, d.Ciudad FROM Clientes c
INNER JOIN Direcciones d ON c.ClienteID = d.ClienteID
WHERE d.Ciudad IN ('Lima', 'Arequipa', 'Trujillo');

-- ¿Qué métodos de pago están dentro de una lista seleccionada usando IN?
SELECT * FROM Metodos_Pago WHERE MetodoPagoID IN (1, 3, 5);

-- ¿Qué pedidos fueron realizados en el año actual?
SELECT * FROM Pedidos WHERE YEAR(FechaPedido) = 2026;

-- ¿Qué clientes se registraron durante el mes actual?
SELECT c.* FROM Clientes c
INNER JOIN Usuarios u ON c.UsuarioID = u.UsuarioID
WHERE MONTH(u.FechaRegistro) = MONTH(CURDATE());

-- ¿Qué envíos deben entregarse hoy?
SELECT * FROM Envios WHERE FechaEstimada = CURDATE();

-- ¿Cuántos días han pasado desde que se realizó cada pedido?
SELECT PedidoID, FechaPedido, DATEDIFF(CURDATE(), FechaPedido) AS DiasTranscurridos FROM Pedidos;

-- ¿Qué pagos se realizaron durante la última semana?
SELECT * FROM Pagos WHERE FechaPago >= DATE_SUB(CURDATE(), INTERVAL 7 DAY);

-- ¿Qué productos fueron actualizados durante el último mes?
SELECT DISTINCT p.* FROM Productos p
INNER JOIN Movimiento_Inventario m ON p.ProductoID = m.ProductoID
WHERE m.FechaMovimiento >= DATE_SUB(CURDATE(), INTERVAL 1 MONTH);

-- ¿Qué reclamos fueron generados después de la entrega del pedido?
SELECT r.* FROM Reclamos r
INNER JOIN Pedidos p ON r.PedidoID = p.PedidoID
INNER JOIN Envios e ON p.PedidoID = e.PedidoID
WHERE r.FechaReclamo > e.FechaEstimada AND e.Estado = 'Entregado';

-- ¿Qué devoluciones se registraron durante el trimestre actual?
SELECT * FROM Devoluciones
WHERE QUARTER(FechaDevolucion) = QUARTER(CURDATE())
AND YEAR(FechaDevolucion) = YEAR(CURDATE());

-- ¿Qué órdenes de compra fueron emitidas en el año 2026?
SELECT * FROM Ordenes_Compra WHERE YEAR(FechaOrden) = 2026;

-- ¿Qué pedidos llevan más de 7 días sin ser entregados?
SELECT * FROM Pedidos
WHERE Estado != 'Entregado' AND DATEDIFF(CURDATE(), FechaPedido) > 7;

-- ================================
-- 3. Funciones de cadena
-- ================================

-- ¿Qué clientes tienen nombres que comienzan con "C"?
SELECT * FROM Clientes WHERE Nombre LIKE 'C%';

-- ¿Qué productos contienen la palabra "laptop" en su descripción?
SELECT * FROM Productos WHERE Descripcion LIKE '%laptop%';

-- ¿Qué marcas se muestran en mayúsculas?
SELECT UPPER(Nombre) AS NombreMayuscula FROM Marcas;

-- ¿Qué clientes muestran nombre completo concatenado?
SELECT CONCAT(Nombre, ' ', Apellido) AS NombreCompleto FROM Clientes;

-- ¿Qué categorías tienen nombres con más de 12 caracteres?
SELECT * FROM Categorias WHERE LENGTH(Nombre) > 12;

-- ¿Qué proveedores tienen razón social que contiene "S.A."?
SELECT * FROM Proveedores WHERE Nombre LIKE '%S.A.%';

-- ¿Qué productos tienen nombres convertidos a minúsculas?
SELECT LOWER(Nombre) AS NombreMinuscula FROM Productos;

-- ¿Qué clientes tienen correos electrónicos con dominio Gmail?
SELECT c.* FROM Clientes c
INNER JOIN Usuarios u ON c.UsuarioID = u.UsuarioID
WHERE u.Email LIKE '%@gmail.com';

-- ¿Qué variantes contienen el color "negro"?
SELECT * FROM Variante_Productos WHERE Valor LIKE '%Negro%';

-- ¿Qué códigos de producto se pueden generar usando las primeras letras de la categoría y marca?
SELECT p.Nombre, CONCAT(LEFT(c.Nombre, 3), LEFT(m.Nombre, 3), p.ProductoID) AS CodigoProducto
FROM Productos p
INNER JOIN Subcategorias s ON p.SubcategoriaID = s.SubcategoriaID
INNER JOIN Categorias c ON s.CategoriaID = c.CategoriaID
INNER JOIN Marcas m ON p.MarcaID = m.MarcaID;

-- ================================
-- 4. INNER JOIN 2 tablas
-- ================================

-- ¿Qué pedidos corresponden a cada cliente usando INNER JOIN?
SELECT c.Nombre, c.Apellido, p.PedidoID, p.FechaPedido
FROM Clientes c INNER JOIN Pedidos p ON c.ClienteID = p.ClienteID;

-- ¿Qué productos pertenecen a cada categoría?
SELECT p.Nombre AS Producto, c.Nombre AS Categoria
FROM Productos p
INNER JOIN Subcategorias s ON p.SubcategoriaID = s.SubcategoriaID
INNER JOIN Categorias c ON s.CategoriaID = c.CategoriaID;

-- ¿Qué productos pertenecen a cada marca?
SELECT p.Nombre AS Producto, m.Nombre AS Marca
FROM Productos p INNER JOIN Marcas m ON p.MarcaID = m.MarcaID;

-- ¿Qué productos son suministrados por cada proveedor?
SELECT p.Nombre AS Producto, pr.Nombre AS Proveedor
FROM Productos p INNER JOIN Proveedores pr ON p.ProveedorID = pr.ProveedorID;

-- ¿Qué detalles pertenecen a cada pedido?
SELECT dp.DetalleID, p.PedidoID, pr.Nombre AS Producto
FROM Detalle_Pedidos dp
INNER JOIN Pedidos p ON dp.PedidoID = p.PedidoID
INNER JOIN Productos pr ON dp.ProductoID = pr.ProductoID;

-- ¿Qué pagos corresponden a cada pedido?
SELECT pg.PagoID, p.PedidoID, pg.Monto
FROM Pagos pg INNER JOIN Pedidos p ON pg.PedidoID = p.PedidoID;

-- ¿Qué envíos corresponden a cada pedido?
SELECT e.EnvioID, p.PedidoID, e.NumeroGuia
FROM Envios e INNER JOIN Pedidos p ON e.PedidoID = p.PedidoID;

-- ¿Qué direcciones pertenecen a cada cliente?
SELECT d.DireccionID, c.Nombre, c.Apellido, d.Direccion
FROM Direcciones d INNER JOIN Clientes c ON d.ClienteID = c.ClienteID;

-- ¿Qué movimientos de inventario corresponden a cada producto?
SELECT m.MovimientoID, p.Nombre AS Producto, m.TipoMovimiento
FROM Movimiento_Inventario m INNER JOIN Productos p ON m.ProductoID = p.ProductoID;

-- ¿Qué reclamos corresponden a cada pedido?
SELECT r.ReclamoID, p.PedidoID, r.Descripcion
FROM Reclamos r INNER JOIN Pedidos p ON r.PedidoID = p.PedidoID;

-- ================================
-- 5. INNER JOIN 3 tablas
-- ================================

-- ¿Qué pedidos muestran cliente, pago y método de pago usando 3 tablas?
SELECT p.PedidoID, c.Nombre AS Cliente, pg.Monto, mp.Nombre AS Metodo
FROM Pedidos p
INNER JOIN Clientes c ON p.ClienteID = c.ClienteID
INNER JOIN Pagos pg ON p.PedidoID = pg.PedidoID
INNER JOIN Metodos_Pago mp ON pg.MetodoPagoID = mp.MetodoPagoID;

-- ¿Qué productos muestran categoría, marca y proveedor usando 3 tablas?
SELECT p.Nombre AS Producto, c.Nombre AS Categoria, m.Nombre AS Marca, pr.Nombre AS Proveedor
FROM Productos p
INNER JOIN Subcategorias s ON p.SubcategoriaID = s.SubcategoriaID
INNER JOIN Categorias c ON s.CategoriaID = c.CategoriaID
INNER JOIN Marcas m ON p.MarcaID = m.MarcaID
INNER JOIN Proveedores pr ON p.ProveedorID = pr.ProveedorID;

-- ¿Qué pedidos muestran cliente, dirección y envío usando 3 tablas?
SELECT p.PedidoID, c.Nombre AS Cliente, d.Direccion, e.NumeroGuia
FROM Pedidos p
INNER JOIN Clientes c ON p.ClienteID = c.ClienteID
INNER JOIN Direcciones d ON p.DireccionID = d.DireccionID
INNER JOIN Envios e ON p.PedidoID = e.PedidoID;

-- ¿Qué detalles de pedido muestran pedido, producto y cliente usando 3 tablas?
SELECT dp.DetalleID, p.PedidoID, pr.Nombre AS Producto, c.Nombre AS Cliente
FROM Detalle_Pedidos dp
INNER JOIN Pedidos p ON dp.PedidoID = p.PedidoID
INNER JOIN Productos pr ON dp.ProductoID = pr.ProductoID
INNER JOIN Clientes c ON p.ClienteID = c.ClienteID;

-- ¿Qué devoluciones muestran pedido, producto y cliente usando 3 tablas?
SELECT d.DevolucionID, p.PedidoID, pr.Nombre AS Producto, c.Nombre AS Cliente
FROM Devoluciones d
INNER JOIN Pedidos p ON d.PedidoID = p.PedidoID
INNER JOIN Productos pr ON d.ProductoID = pr.ProductoID
INNER JOIN Clientes c ON p.ClienteID = c.ClienteID;

-- ¿Qué órdenes de compra muestran proveedor, producto y detalle de orden usando 3 tablas?
SELECT oc.OrdenCompraID, pr.Nombre AS Proveedor, p.Nombre AS Producto, doc.Cantidad
FROM Ordenes_Compra oc
INNER JOIN Proveedores pr ON oc.ProveedorID = pr.ProveedorID
INNER JOIN Detalle_Ordenes_Compra doc ON oc.OrdenCompraID = doc.OrdenCompraID
INNER JOIN Productos p ON doc.ProductoID = p.ProductoID;

-- ¿Qué productos muestran categoría, subcategoría y marca usando 3 tablas?
SELECT p.Nombre AS Producto, c.Nombre AS Categoria, s.Nombre AS Subcategoria, m.Nombre AS Marca
FROM Productos p
INNER JOIN Subcategorias s ON p.SubcategoriaID = s.SubcategoriaID
INNER JOIN Categorias c ON s.CategoriaID = c.CategoriaID
INNER JOIN Marcas m ON p.MarcaID = m.MarcaID;

-- ¿Qué movimientos de inventario muestran producto, proveedor y orden de compra usando 3 tablas?
SELECT m.MovimientoID, p.Nombre AS Producto, pr.Nombre AS Proveedor
FROM Movimiento_Inventario m
INNER JOIN Productos p ON m.ProductoID = p.ProductoID
INNER JOIN Proveedores pr ON p.ProveedorID = pr.ProveedorID;

-- ¿Qué reclamos muestran cliente, pedido y producto usando 3 tablas?
SELECT r.ReclamoID, c.Nombre AS Cliente, p.PedidoID, pr.Nombre AS Producto
FROM Reclamos r
INNER JOIN Pedidos p ON r.PedidoID = p.PedidoID
INNER JOIN Clientes c ON p.ClienteID = c.ClienteID
INNER JOIN Detalle_Pedidos dp ON p.PedidoID = dp.PedidoID
INNER JOIN Productos pr ON dp.ProductoID = pr.ProductoID;

-- ¿Qué carritos muestran cliente, producto y detalle de carrito usando 3 tablas?
SELECT car.CarritoID, c.Nombre AS Cliente, p.Nombre AS Producto, dc.Cantidad
FROM Carritos car
INNER JOIN Clientes c ON car.ClienteID = c.ClienteID
INNER JOIN Detalle_Carritos dc ON car.CarritoID = dc.CarritoID
INNER JOIN Productos p ON dc.ProductoID = p.ProductoID;

-- ================================
-- 6. GROUP BY / Agregaciones
-- ================================

-- ¿Cuántos pedidos realizó cada cliente?
SELECT c.Nombre, c.Apellido, COUNT(p.PedidoID) AS TotalPedidos
FROM Clientes c LEFT JOIN Pedidos p ON c.ClienteID = p.ClienteID
GROUP BY c.ClienteID;

-- ¿Cuántos productos hay por categoría?
SELECT c.Nombre, COUNT(p.ProductoID) AS TotalProductos
FROM Categorias c
LEFT JOIN Subcategorias s ON c.CategoriaID = s.CategoriaID
LEFT JOIN Productos p ON s.SubcategoriaID = p.SubcategoriaID
GROUP BY c.CategoriaID;

-- ¿Cuántos productos hay por marca?
SELECT m.Nombre, COUNT(p.ProductoID) AS TotalProductos
FROM Marcas m LEFT JOIN Productos p ON m.MarcaID = p.MarcaID
GROUP BY m.MarcaID;

-- ¿Cuál es el stock total por categoría?
SELECT c.Nombre, SUM(i.Cantidad) AS StockTotal
FROM Categorias c
INNER JOIN Subcategorias s ON c.CategoriaID = s.CategoriaID
INNER JOIN Productos p ON s.SubcategoriaID = p.SubcategoriaID
INNER JOIN Inventario i ON p.ProductoID = i.ProductoID
GROUP BY c.CategoriaID;

-- ¿Cuál es el monto total vendido por cliente?
SELECT c.Nombre, SUM(pg.Monto) AS TotalGastado
FROM Clientes c
INNER JOIN Pedidos p ON c.ClienteID = p.ClienteID
INNER JOIN Pagos pg ON p.PedidoID = pg.PedidoID
WHERE pg.Estado = 'Pagado'
GROUP BY c.ClienteID;

-- ¿Cuántos pedidos hay por estado?
SELECT Estado, COUNT(PedidoID) AS TotalPedidos FROM Pedidos GROUP BY Estado;

-- ¿Cuántos pagos se realizaron por método de pago?
SELECT mp.Nombre, COUNT(p.PagoID) AS TotalPagos
FROM Metodos_Pago mp LEFT JOIN Pagos p ON mp.MetodoPagoID = p.MetodoPagoID
GROUP BY mp.MetodoPagoID;

-- ¿Cuántos envíos realizó cada transportista?
SELECT t.Nombre, COUNT(e.EnvioID) AS TotalEnvios
FROM Transportistas t LEFT JOIN Envios e ON t.TransportistaID = e.TransportistaID
GROUP BY t.TransportistaID;

-- ¿Cuántas devoluciones hubo por producto?
SELECT p.Nombre, COUNT(d.DevolucionID) AS TotalDevoluciones
FROM Productos p LEFT JOIN Devoluciones d ON p.ProductoID = d.ProductoID
GROUP BY p.ProductoID;

-- ¿Cuántos reclamos se registraron por motivo?
SELECT Estado, COUNT(ReclamoID) AS TotalReclamos FROM Reclamos GROUP BY Estado;

-- ¿Qué productos fueron vendidos más de 20 veces?
SELECT p.Nombre, SUM(dp.Cantidad) AS TotalVendidos
FROM Productos p
INNER JOIN Detalle_Pedidos dp ON p.ProductoID = dp.ProductoID
GROUP BY p.ProductoID HAVING SUM(dp.Cantidad) > 20;

-- ¿Qué categorías generaron mayor ingreso total?
SELECT c.Nombre, SUM(dp.PrecioUnitario * dp.Cantidad) AS IngresoTotal
FROM Categorias c
INNER JOIN Subcategorias s ON c.CategoriaID = s.CategoriaID
INNER JOIN Productos p ON s.SubcategoriaID = p.SubcategoriaID
INNER JOIN Detalle_Pedidos dp ON p.ProductoID = dp.ProductoID
GROUP BY c.CategoriaID ORDER BY IngresoTotal DESC;

-- ¿Qué clientes gastaron más de S/ 1000?
SELECT c.Nombre, c.Apellido, SUM(pg.Monto) AS TotalGastado
FROM Clientes c
INNER JOIN Pedidos p ON c.ClienteID = p.ClienteID
INNER JOIN Pagos pg ON p.PedidoID = pg.PedidoID
WHERE pg.Estado = 'Pagado'
GROUP BY c.ClienteID HAVING SUM(pg.Monto) > 1000;

-- ¿Qué proveedores suministran más de 10 productos?
SELECT pr.Nombre, COUNT(p.ProductoID) AS TotalProductos
FROM Proveedores pr INNER JOIN Productos p ON pr.ProveedorID = p.ProveedorID
GROUP BY pr.ProveedorID HAVING COUNT(p.ProductoID) > 10;

-- ¿Qué transportistas realizaron más entregas exitosas?
SELECT t.Nombre, COUNT(e.EnvioID) AS EntregasExitosas
FROM Transportistas t
INNER JOIN Envios e ON t.TransportistaID = e.TransportistaID
WHERE e.Estado = 'Entregado'
GROUP BY t.TransportistaID ORDER BY EntregasExitosas DESC;

-- ¿Cuál es el promedio de monto pagado por método de pago?
SELECT mp.Nombre, AVG(p.Monto) AS PromedioMonto
FROM Metodos_Pago mp INNER JOIN Pagos p ON mp.MetodoPagoID = p.MetodoPagoID
GROUP BY mp.MetodoPagoID;

-- ¿Qué productos tienen mayor cantidad de devoluciones?
SELECT p.Nombre, COUNT(d.DevolucionID) AS TotalDevoluciones
FROM Productos p INNER JOIN Devoluciones d ON p.ProductoID = d.ProductoID
GROUP BY p.ProductoID ORDER BY TotalDevoluciones DESC;

-- ¿Qué marcas tienen mayor volumen de ventas?
SELECT m.Nombre, SUM(dp.Cantidad) AS TotalVendido
FROM Marcas m
INNER JOIN Productos p ON m.MarcaID = p.MarcaID
INNER JOIN Detalle_Pedidos dp ON p.ProductoID = dp.ProductoID
GROUP BY m.MarcaID ORDER BY TotalVendido DESC;

-- ¿Cuántos pedidos se registraron por mes?
SELECT MONTH(FechaPedido) AS Mes, COUNT(PedidoID) AS TotalPedidos
FROM Pedidos GROUP BY MONTH(FechaPedido);

-- ¿Qué ciudades tienen mayor cantidad de clientes registrados?
SELECT Ciudad, COUNT(DISTINCT ClienteID) AS TotalClientes
FROM Direcciones GROUP BY Ciudad ORDER BY TotalClientes DESC;
