-- 30-dic-2026: todos los largos de vigueta (pedido de Manuel). Con precio: Metro Obra oct-2026. Sin precio: "— a definir".
-- 1,00 a 7,20 m cada 0,20 (Tensolite) y 7,40 / 7,80 / 8,00 m (Pretensados Córdoba).
insert into materiales (cod, nombre, unidad, cat, precio, prov, fecha, mes_base)
select v.cod, v.nombre, 'u', 'Estructural', v.precio, v.prov, '30/12/2026', v.mes_base
from (values
('MAT-179','Vigueta hormigón Aster 1.00m',4686,'Metro Obra','2026-10'),
('MAT-180','Vigueta hormigón Aster 1.20m',5601,'Metro Obra','2026-10'),
('MAT-181','Vigueta hormigón Aster 1.40m',6515,'Metro Obra','2026-10'),
('MAT-182','Vigueta hormigón Aster 1.60m',7430,'Metro Obra','2026-10'),
('MAT-183','Vigueta hormigón Aster 1.80m',8344,'Metro Obra','2026-10'),
('MAT-184','Vigueta hormigón Aster 2.00m',9373,'Metro Obra','2026-10'),
('MAT-185','Vigueta hormigón 2.20m — a definir',0,null,null),
('MAT-186','Vigueta hormigón 2.40m — a definir',0,null,null),
('MAT-187','Vigueta hormigón 2.60m — a definir',0,null,null),
('MAT-188','Vigueta hormigón Aster 2.80m',13145,'Metro Obra','2026-10'),
('MAT-189','Vigueta hormigón 3.00m — a definir',0,null,null),
('MAT-190','Vigueta hormigón 3.40m — a definir',0,null,null),
('MAT-191','Vigueta hormigón Aster 3.60m',17146,'Metro Obra','2026-10'),
('MAT-192','Vigueta hormigón 3.80m — a definir',0,null,null),
('MAT-193','Vigueta hormigón 4.00m — a definir',0,null,null),
('MAT-194','Vigueta hormigón 4.40m — a definir',0,null,null),
('MAT-195','Vigueta hormigón 4.60m — a definir',0,null,null),
('MAT-196','Vigueta hormigón 5.20m — a definir',0,null,null),
('MAT-197','Vigueta hormigón 5.40m — a definir',0,null,null),
('MAT-198','Vigueta hormigón 5.60m — a definir',0,null,null),
('MAT-199','Vigueta hormigón 5.80m — a definir',0,null,null),
('MAT-200','Vigueta hormigón 6.00m — a definir',0,null,null),
('MAT-201','Vigueta hormigón 6.20m — a definir',0,null,null),
('MAT-202','Vigueta hormigón 6.40m — a definir',0,null,null),
('MAT-203','Vigueta hormigón 6.60m — a definir',0,null,null),
('MAT-204','Vigueta hormigón 6.80m — a definir',0,null,null),
('MAT-205','Vigueta hormigón 7.00m — a definir',0,null,null),
('MAT-206','Vigueta hormigón 7.20m — a definir',0,null,null),
('MAT-207','Vigueta hormigón 7.40m — a definir',0,null,null),
('MAT-208','Vigueta hormigón 7.80m — a definir',0,null,null),
('MAT-209','Vigueta hormigón 8.00m — a definir',0,null,null)
) v(cod, nombre, precio, prov, mes_base)
where not exists (select 1 from materiales m where m.cod = v.cod or m.nombre = v.nombre)
returning cod, nombre, precio;
