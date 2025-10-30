USE inventarioLimaSuble3;
GO
-- 1. Insertar unidades de medida
INSERT INTO unidades_medida (id_unidad, nombre) VALUES
('UM001', 'UNIDAD (NIU)'),
('UM002', 'LITRO'),
('UM003', 'GALÓN'),
('UM004', 'KILOGRAMO');

-- 2. Insertar categorías de productos
INSERT INTO categorias (id_categoria, nombre) VALUES
('CAT001', 'Limpieza General'),
('CAT002', 'Detergentes'),
('CAT003', 'Jabones Líquidos'),
('CAT004', 'Desengrasantes'),
('CAT005', 'Suavizantes'),
('CAT006', 'Especializados'),
('CAT007', 'Lejías'),
('CAT008', 'Limpia Vidrios');

-- 3. Insertar tipos de movimiento
INSERT INTO tipos_movimiento (id_tipo_movimiento, nombre) VALUES
('TM001', 'ENTRADA'),
('TM002', 'SALIDA'),
('TM003', 'AJUSTE'),
('TM004', 'TRASPASO'),
('TM005', 'DEVOLUCIÓN');

-- 4. Insertar estados de rotación
INSERT INTO estados_rotacion (id_estado_rotacion, nombre) VALUES
('ER001', 'ALTA'),
('ER002', 'MEDIA'),
('ER003', 'BAJA'),
('ER004', 'NULA'),
('ER005', 'CRÍTICA');

-- 5. Insertar roles
INSERT INTO roles (id_rol, nombre) VALUES
('ROL001', 'ADMINISTRADOR'),
('ROL002', 'ALMACENERO'),
('ROL003', 'SUPERVISOR'),
('ROL004', 'VENTAS'),
('ROL005', 'AUDITOR');

-- 6. Insertar usuarios
INSERT INTO usuarios (id_usuario, nombre_completo, rol_id, usuario, contrasena, activo) VALUES
('USER001', 'Juan Pérez García', 'ROL001', 'jperez', 'hashed_password_1', 1),
('USER002', 'María López Soto', 'ROL002', 'mlopez', 'hashed_password_2', 1),
('USER003', 'Carlos Rodríguez', 'ROL003', 'crodriguez', 'hashed_password_3', 1),
('USER004', 'Ana Martínez', 'ROL004', 'amartinez', 'hashed_password_4', 1),
('USER005', 'Pedro Gómez', 'ROL002', 'pgomez', 'hashed_password_5', 1),
('USER006', 'Laura Silva', 'ROL005', 'lsilva', 'hashed_password_6', 1),
('USER007', 'Roberto Castro', 'ROL004', 'rcastro', 'hashed_password_7', 1);

-- 7. Insertar almacenes
INSERT INTO almacenes (id_almacen, nombre, direccion) VALUES
('ALM001', 'Almacén Principal', 'Av. Industrial 123, Lima'),
('ALM002', 'Almacén Norte', 'Av. Los Olivos 456, Lima'),
('ALM003', 'Almacén Sur', 'Av. Villa María 789, Lima'),
('ALM004', 'Almacén Centro', 'Jr. Trujillo 321, Lima'),
('ALM005', 'Almacén Este', 'Av. Arequipa 654, Lima');

-- 8. Insertar proveedores
INSERT INTO proveedores (id_proveedor, nombre, contacto, telefono, email, direccion) VALUES
('PROV001', 'Química Industrial SAC', 'Roberto Silva', '987654321', 'ventas@quimicaindustrial.com', 'Av. Industrial 555, Lima'),
('PROV002', 'Distribuidora CleanPro', 'Laura Mendoza', '987654322', 'laura@cleanpro.com', 'Calle Los Pinos 234, Lima'),
('PROV003', 'Productos de Limpieza EIRL', 'Miguel Torres', '987654323', 'info@productoslimpieza.com', 'Av. Argentina 567, Callao'),
('PROV004', 'Importadora Química', 'Sandra Ruiz', '987654324', 'importadora@quimica.com', 'Jr. Amazonas 890, Lima'),
('PROV005', 'Insumos Industriales', 'Jorge Díaz', '987654325', 'insumos@industrial.com', 'Av. La Marina 1234, Lima'),
('PROV006', 'Limpieza Total SA', 'Carmen Vargas', '987654326', 'carmen@limpiezatotal.com', 'Av. Brasil 789, Lima');

-- 9. Insertar productos (basados en la imagen) - TODOS con UM001 (UNIDAD)
INSERT INTO productos (id_producto, nombre, descripcion, categoria_id, unidad_medida_id, precio_compra, precio_venta, stock_total) VALUES
('PROD001', 'DESENGRASANTE CON GATILLO 650 ML', 'Desengrasante con gatillo en envase PET de 650 ml', 'CAT004', 'UM001', 8.50, 12.00, 24),
('PROD002', 'DETERGENTE LÍQUIDO 1 LITRO', 'Detergente líquido en envase virgen con asa y tapa medidora de 1 litro', 'CAT002', 'UM001', 12.00, 18.50, 24),
('PROD003', 'DETERGENTE LÍQUIDO 1 GALÓN', 'Detergente líquido en envase virgen con asa y tapa medidora de 1 galón', 'CAT002', 'UM001', 40.00, 55.00, 16),
('PROD004', 'JABÓN LÍQUIDO ANTIBACTERIAL 1 LITRO', 'Jabón líquido antibacterial en envase PET de 1 litro aromas variados', 'CAT003', 'UM001', 10.50, 15.00, 24),
('PROD005', 'JABÓN LÍQUIDO ANTIBACTERIAL 400 ML', 'Jabón líquido antibacterial en envase PET con dispensador de 400 ml aromas variados', 'CAT003', 'UM001', 6.00, 9.50, 48),
('PROD006', 'LAVA VAJILLA 1 GALÓN', 'Lava vajilla en envase PET de 1 galón', 'CAT001', 'UM001', 35.00, 48.00, 8),
('PROD007', 'LAVA VAJILLA 500 ML', 'Lava vajilla en envase PET con tapa flip top de 500 ml', 'CAT001', 'UM001', 8.00, 12.50, 48),
('PROD008', 'LEJÍA CONCENTRADA 5% 1 LITRO', 'Lejía concentrada al 5% en envase PVC de 1 litro', 'CAT007', 'UM001', 5.50, 8.00, 35),
('PROD009', 'LEJÍA CONCENTRADA 5% 1 GALÓN', 'Lejía concentrada al 5% en envase PVC de 1 galón', 'CAT007', 'UM001', 18.00, 25.00, 12),
('PROD010', 'LIMPIA TODO 1 LITRO', 'Limpia todo en envase PET de 1 litro aromas variados', 'CAT001', 'UM001', 7.50, 11.00, 48),
('PROD011', 'LIMPIA VIDRIO CONCENTRADO 650 ML', 'Limpia vidrio concentrado con gatillo en envase PET de 650 ml', 'CAT008', 'UM001', 9.00, 13.50, 24),
('PROD012', 'QUITA GRASA EXTRA FUERTE 1 LITRO', 'Quita grasa extra fuerte en envase PVC de 1 litro', 'CAT004', 'UM001', 11.00, 16.00, 24);

-- 10. Insertar compras
INSERT INTO compras (id_compra, proveedor_id, fecha_compra, total, observaciones) VALUES
('COMP001', 'PROV001', '2024-01-15', 1500.00, 'Compra mensual de productos de limpieza'),
('COMP002', 'PROV002', '2024-01-20', 2300.50, 'Pedido especial para temporada alta'),
('COMP003', 'PROV001', '2024-02-01', 1800.75, 'Reposición de stock'),
('COMP004', 'PROV003', '2024-02-10', 950.00, 'Productos promocionales'),
('COMP005', 'PROV002', '2024-02-15', 1200.25, 'Compra rutinaria'),
('COMP006', 'PROV004', '2024-03-01', 850.00, 'Compra menor'),
('COMP007', 'PROV001', '2024-03-05', 2100.00, 'Stock para campaña'),
('COMP008', 'PROV005', '2024-03-10', 1750.00, 'Compra de productos especializados');

-- 11. Insertar detalle_compras
INSERT INTO detalle_compras (id_detalle_compra, compra_id, producto_id, cantidad, precio_unitario, fecha_vencimiento) VALUES
('DETCOMP001', 'COMP001', 'PROD001', 100, 8.00, '2025-12-31'),
('DETCOMP002', 'COMP001', 'PROD002', 80, 11.50, '2025-12-31'),
('DETCOMP003', 'COMP002', 'PROD001', 150, 8.20, '2025-12-31'),
('DETCOMP004', 'COMP002', 'PROD002', 120, 11.80, '2025-12-31'),
('DETCOMP005', 'COMP003', 'PROD004', 90, 10.00, '2025-12-31'),
('DETCOMP006', 'COMP004', 'PROD005', 200, 5.50, '2025-12-31'),
('DETCOMP007', 'COMP005', 'PROD003', 50, 38.00, '2025-12-31'),
('DETCOMP008', 'COMP006', 'PROD008', 100, 5.00, '2025-12-31'),
('DETCOMP009', 'COMP007', 'PROD010', 150, 7.00, '2025-12-31'),
('DETCOMP010', 'COMP008', 'PROD011', 80, 8.50, '2025-12-31'),
('DETCOMP011', 'COMP008', 'PROD012', 60, 10.50, '2025-12-31');

-- 12. Insertar stock_por_almacen
INSERT INTO stock_por_almacen (id, producto_id, almacen_id, cantidad) VALUES
('STK001', 'PROD001', 'ALM001', 15),
('STK002', 'PROD001', 'ALM002', 9),
('STK003', 'PROD002', 'ALM001', 20),
('STK004', 'PROD002', 'ALM002', 4),
('STK005', 'PROD003', 'ALM001', 10),
('STK006', 'PROD003', 'ALM003', 6),
('STK007', 'PROD004', 'ALM001', 18),
('STK008', 'PROD004', 'ALM004', 6),
('STK009', 'PROD005', 'ALM001', 30),
('STK010', 'PROD005', 'ALM002', 18),
('STK011', 'PROD006', 'ALM001', 5),
('STK012', 'PROD007', 'ALM002', 25),
('STK013', 'PROD008', 'ALM001', 20),
('STK014', 'PROD009', 'ALM003', 8),
('STK015', 'PROD010', 'ALM004', 30);

-- 13. Insertar movimientos_inventario
INSERT INTO movimientos_inventario (id_movimiento, producto_id, tipo_movimiento_id, cantidad, motivo, usuario_id, fecha_movimiento) VALUES
('MOV001', 'PROD001', 'TM001', 100, 'Compra proveedor Química Industrial', 'USER002', '20240115 10:30:00'),
('MOV002', 'PROD002', 'TM001', 80, 'Compra proveedor Química Industrial', 'USER002', '20240115 10:35:00'),
('MOV003', 'PROD001', 'TM002', 25, 'Venta a cliente corporativo', 'USER002', '20240118 14:20:00'),
('MOV004', 'PROD002', 'TM002', 15, 'Venta a cliente minorista', 'USER002', '20240118 14:25:00'),
('MOV005', 'PROD004', 'TM001', 90, 'Compra para reposición', 'USER005', '20240201 11:00:00'),
('MOV006', 'PROD003', 'TM003', 5, 'Ajuste por conteo físico', 'USER002', '20240205 09:15:00'),
('MOV007', 'PROD005', 'TM001', 200, 'Compra masiva para promoción', 'USER005', '20240210 16:45:00'),
('MOV008', 'PROD001', 'TM004', 10, 'Traspaso entre almacenes', 'USER002', '20240212 08:30:00'),
('MOV009', 'PROD006', 'TM002', 3, 'Venta a restaurante', 'USER004', '20240215 11:20:00'),
('MOV010', 'PROD008', 'TM001', 100, 'Compra de lejía concentrada', 'USER005', '20240301 14:10:00');

-- 14. Insertar reportes
INSERT INTO reportes (id_reporte, fecha_generado, observaciones) VALUES
('REP001', '2024-01-31', 'Reporte mensual de inventario - Enero 2024'),
('REP002', '2024-02-29', 'Reporte mensual de inventario - Febrero 2024'),
('REP003', '2024-03-15', 'Reporte semanal de rotación'),
('REP004', '2024-03-31', 'Reporte mensual de inventario - Marzo 2024'),
('REP005', '2024-04-15', 'Reporte de productos con baja rotación'),
('REP006', '2024-01-15', 'Reporte de compras del mes'),
('REP007', '2024-02-15', 'Reporte de ventas mensual'),
('REP008', '2024-03-15', 'Reporte de stock crítico');

-- 15. Insertar detalles_reporte
INSERT INTO detalles_reporte (id_detalle, reporte_id, producto_id, estado_rotacion_id) VALUES
('DETREP001', 'REP001', 'PROD001', 'ER001'),
('DETREP002', 'REP001', 'PROD002', 'ER002'),
('DETREP003', 'REP001', 'PROD004', 'ER001'),
('DETREP004', 'REP002', 'PROD001', 'ER001'),
('DETREP005', 'REP002', 'PROD003', 'ER003'),
('DETREP006', 'REP003', 'PROD005', 'ER001'),
('DETREP007', 'REP004', 'PROD002', 'ER002'),
('DETREP008', 'REP005', 'PROD006', 'ER004'),
('DETREP009', 'REP006', 'PROD001', 'ER001'),
('DETREP010', 'REP007', 'PROD007', 'ER002'),
('DETREP011', 'REP008', 'PROD009', 'ER005');

-- 16. Insertar bitacora_cambios
INSERT INTO bitacora_cambios (id_cambio, usuario_id, tabla_afectada, descripcion, fecha) VALUES
('BIT001', 'USER001', 'productos', 'Inserción de nuevos productos de limpieza', '20240110 08:00:00'),
('BIT002', 'USER001', 'compras', 'Registro de compra mensual a proveedor', '20240115 11:30:00'),
('BIT003', 'USER002', 'movimientos_inventario', 'Ajuste de stock por conteo físico', '20240205 09:20:00'),
('BIT004', 'USER001', 'usuarios', 'Creación de nuevo usuario almacenero', '20240108 14:15:00'),
('BIT005', 'USER002', 'stock_por_almacen', 'Actualización de existencias después de inventario', '20240206 10:45:00'),
('BIT006', 'USER003', 'reportes', 'Generación de reporte mensual', '20240131 17:00:00'),
('BIT007', 'USER001', 'proveedores', 'Actualización de datos de proveedor', '20240112 16:20:00'),
('BIT008', 'USER002', 'detalle_compras', 'Corrección en cantidad recibida', '20240202 13:10:00'),
('BIT009', 'USER004', 'productos', 'Actualización de precios de venta', '20240220 15:30:00'),
('BIT010', 'USER005', 'movimientos_inventario', 'Registro de entrada por compra', '20240301 14:15:00');