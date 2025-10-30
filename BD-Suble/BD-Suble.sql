USE master;
GO

IF EXISTS (SELECT name FROM sys.databases WHERE name = 'inventarioLimaSuble3')
BEGIN
    DROP DATABASE inventarioLimaSuble3;
END
GO

CREATE DATABASE inventarioLimaSuble3;
GO

USE inventarioLimaSuble3;
GO

-- Tabla de unidades de medida
CREATE TABLE unidades_medida (
    id_unidad VARCHAR(36) PRIMARY KEY,
    nombre VARCHAR(50) UNIQUE NOT NULL
);

-- Tabla de categorías de productos
CREATE TABLE categorias (
    id_categoria VARCHAR(36) PRIMARY KEY,
    nombre VARCHAR(100) UNIQUE NOT NULL
);

-- Tabla de productos
CREATE TABLE productos (
    id_producto VARCHAR(36) PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    descripcion VARCHAR(MAX),
    categoria_id VARCHAR(36),
    unidad_medida_id VARCHAR(36),
    precio_compra DECIMAL(10,2),
    precio_venta DECIMAL(10,2),
    stock_total INT DEFAULT 0,
    fecha_registro DATE DEFAULT GETDATE(),
    activo BIT DEFAULT 1,
    FOREIGN KEY (categoria_id) REFERENCES categorias(id_categoria),
    FOREIGN KEY (unidad_medida_id) REFERENCES unidades_medida(id_unidad)
);

-- Tabla de proveedores
CREATE TABLE proveedores (
    id_proveedor VARCHAR(36) PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    contacto VARCHAR(100),
    telefono VARCHAR(20),
    email VARCHAR(100),
    direccion VARCHAR(MAX)
);

-- Tabla de compras
CREATE TABLE compras (
    id_compra VARCHAR(36) PRIMARY KEY,
    proveedor_id VARCHAR(36),
    fecha_compra DATE NOT NULL,
    total DECIMAL(10,2),
    observaciones VARCHAR(MAX),
    FOREIGN KEY (proveedor_id) REFERENCES proveedores(id_proveedor)
);

-- Detalle de compras
CREATE TABLE detalle_compras (
    id_detalle_compra VARCHAR(36) PRIMARY KEY,
    compra_id VARCHAR(36),
    producto_id VARCHAR(36),
    cantidad INT,
    precio_unitario DECIMAL(10,2),
    fecha_vencimiento DATE,
    FOREIGN KEY (compra_id) REFERENCES compras(id_compra),
    FOREIGN KEY (producto_id) REFERENCES productos(id_producto)
);

-- Tabla de almacenes
CREATE TABLE almacenes (
    id_almacen VARCHAR(36) PRIMARY KEY,
    nombre VARCHAR(100),
    direccion VARCHAR(MAX)
);

-- Stock por almacén
CREATE TABLE stock_por_almacen (
    id VARCHAR(36) PRIMARY KEY,
    producto_id VARCHAR(36),
    almacen_id VARCHAR(36),
    cantidad INT,
    FOREIGN KEY (producto_id) REFERENCES productos(id_producto),
    FOREIGN KEY (almacen_id) REFERENCES almacenes(id_almacen)
);

-- Tabla de roles
CREATE TABLE roles (
    id_rol VARCHAR(36) PRIMARY KEY,
    nombre VARCHAR(20) UNIQUE NOT NULL
);

-- Tabla de usuarios
CREATE TABLE usuarios (
    id_usuario VARCHAR(36) PRIMARY KEY,
    nombre_completo VARCHAR(100),
    rol_id VARCHAR(36),
    usuario VARCHAR(50) UNIQUE NOT NULL,
    contrasena VARCHAR(255) NOT NULL,
    activo BIT DEFAULT 1,
    FOREIGN KEY (rol_id) REFERENCES roles(id_rol)
);

-- Tabla de tipos de movimiento
CREATE TABLE tipos_movimiento (
    id_tipo_movimiento VARCHAR(36) PRIMARY KEY,
    nombre VARCHAR(20) UNIQUE NOT NULL
);

-- Movimientos de inventario
CREATE TABLE movimientos_inventario (
    id_movimiento VARCHAR(36) PRIMARY KEY,
    producto_id VARCHAR(36),
    tipo_movimiento_id VARCHAR(36),
    cantidad INT NOT NULL,
    motivo VARCHAR(MAX),
    usuario_id VARCHAR(36),
    fecha_movimiento DATETIME DEFAULT GETDATE(),
    FOREIGN KEY (producto_id) REFERENCES productos(id_producto),
    FOREIGN KEY (tipo_movimiento_id) REFERENCES tipos_movimiento(id_tipo_movimiento),
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id_usuario)
);

-- Tabla de reportes
CREATE TABLE reportes (
    id_reporte VARCHAR(36) PRIMARY KEY,
    fecha_generado DATE DEFAULT GETDATE(),
    observaciones VARCHAR(MAX)
);

-- Tabla de estados de rotación
CREATE TABLE estados_rotacion (
    id_estado_rotacion VARCHAR(36) PRIMARY KEY,
    nombre VARCHAR(20) UNIQUE NOT NULL
);

-- Detalles del reporte
CREATE TABLE detalles_reporte (
    id_detalle VARCHAR(36) PRIMARY KEY,
    reporte_id VARCHAR(36),
    producto_id VARCHAR(36),
    estado_rotacion_id VARCHAR(36),
    FOREIGN KEY (reporte_id) REFERENCES reportes(id_reporte),
    FOREIGN KEY (producto_id) REFERENCES productos(id_producto),
    FOREIGN KEY (estado_rotacion_id) REFERENCES estados_rotacion(id_estado_rotacion)
);

-- Bitácora de cambios
CREATE TABLE bitacora_cambios (
    id_cambio VARCHAR(36) PRIMARY KEY,
    usuario_id VARCHAR(36),
    tabla_afectada VARCHAR(50),
    descripcion VARCHAR(MAX),
    fecha DATETIME DEFAULT GETDATE(),
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id_usuario)
);
