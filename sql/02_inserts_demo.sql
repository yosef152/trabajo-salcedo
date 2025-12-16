
INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    1284833, 'CANO', 'RAMIREZ', 'JULIO CESAR', '1959-05-25',
    'URB. AZIRUNI III ETAPA ZONA-B MZ.D LT.01 SALCEDO', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.98415480851962 -15.878109332169236)'),
    ST_SetSRID(ST_MakePoint(-69.98415480851962, -15.878109332169236), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AZIRUNI III-001', 'URBANO', 'VIVIENDA',
    134.62, 82.89, 11158.65
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 22.32, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 11.16, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 11.16, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 22.76, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 11.38, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 11.38, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 23.21, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 11.61, 'PAGADO', '2023-03-14'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 11.61, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 23.66, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 11.83, 'PAGADO', '2024-03-17'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 11.83, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 24.1, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 12.05, 'PAGADO', '2025-03-27'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 12.05, 'PAGADO', '2025-08-20'
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    1226978, 'MACHICAO', 'CALDERON', 'AMPARO', '1957-05-24',
    'URB. AZIRUNI A-8 SALCEDO III ETAPA', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.98092139322533 -15.87653704689223)'),
    ST_SetSRID(ST_MakePoint(-69.98092139322533, -15.87653704689223), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AZIRUNI III-002', 'URBANO', 'COMERCIO',
    237.39, 79.83, 18950.84
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 37.9, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 18.95, 'PAGADO', '2021-03-18'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 18.95, 'PAGADO', '2021-08-20'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 38.66, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 19.33, 'PAGADO', '2022-03-08'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 19.33, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 39.42, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 19.71, 'PAGADO', '2023-03-27'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 19.71, 'PAGADO', '2023-08-24'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 40.18, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 20.09, 'PAGADO', '2024-03-09'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 20.09, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 40.94, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 20.47, 'PAGADO', '2025-03-24'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 20.47, 'PENDIENTE', NULL
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    1216468, 'CRUZ', 'MAMANI', 'CONSTANTINO', '1956-08-13',
    'URB.AZIRUNI III ETAPA ZONA.A MZ-U L-08 SALCEDO', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.9811248333204 -15.873902110554676)'),
    ST_SetSRID(ST_MakePoint(-69.9811248333204, -15.873902110554676), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AZIRUNI III-004', 'URBANO', 'VIVIENDA',
    206.85, 84.31, 17439.52
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 34.88, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 17.44, 'PAGADO', '2021-03-04'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 17.44, 'PAGADO', '2021-08-05'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 35.58, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 17.79, 'PAGADO', '2022-03-14'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 17.79, 'PAGADO', '2022-08-20'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 36.27, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 18.14, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 18.14, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 36.97, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 18.48, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 18.48, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 37.67, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 18.84, 'PAGADO', '2025-03-12'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 18.84, 'PENDIENTE', NULL
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    1341829, 'CHOQUE', 'GOMEZ', 'KARINA MONICA', '1977-06-08',
    'URB. AZIRUNI III ETAPA ZONA-C MZ.C LT.14 SALCEDO', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.98087409408569 -15.877079108489772)'),
    ST_SetSRID(ST_MakePoint(-69.98087409408569, -15.877079108489772), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AZIRUNI III-006', 'URBANO', 'COMERCIO',
    194.07, 90.07, 17479.88
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 34.96, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 17.48, 'PAGADO', '2021-03-02'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 17.48, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 35.66, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 17.83, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 17.83, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 36.36, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 18.18, 'PAGADO', '2023-03-07'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 18.18, 'PAGADO', '2023-08-06'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 37.06, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 18.53, 'PAGADO', '2024-03-02'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 18.53, 'PAGADO', '2024-08-06'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 37.76, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 18.88, 'PAGADO', '2025-03-07'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 18.88, 'PENDIENTE', NULL
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    1229275, 'MAMANI', '', 'MAXIMA', '1955-02-07',
    'URB AZIRUNI III ETAPA ZONA A MZ.F L-15 SALCEDO', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.97983075004748 -15.874449530093104)'),
    ST_SetSRID(ST_MakePoint(-69.97983075004748, -15.874449530093104), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AZIRUNI III-008', 'URBANO', 'COMERCIO',
    207.22, 88.28, 18293.38
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 36.59, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 18.3, 'PAGADO', '2021-03-04'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 18.3, 'PAGADO', '2021-08-07'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 37.32, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 18.66, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 18.66, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 38.05, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 19.02, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 19.02, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 38.78, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 19.39, 'PAGADO', '2024-03-15'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 19.39, 'PAGADO', '2024-08-24'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 39.51, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 19.75, 'PAGADO', '2025-03-28'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 19.75, 'PAGADO', '2025-08-14'
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    1228537, 'CALISAYA', 'GARCIA', 'GILBERTO HERMENEGILDO', '1962-04-26',
    'URB. AZIRUNI III ETAPA ZONA.B MZ-LL L-11 SALCEDO', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.97930255030082 -15.874673980352576)'),
    ST_SetSRID(ST_MakePoint(-69.97930255030082, -15.874673980352576), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AZIRUNI III-010', 'URBANO', 'COMERCIO',
    199.67, 87.91, 17552.99
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 35.11, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 17.55, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 17.55, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 35.81, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 17.91, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 17.91, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 36.51, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 18.25, 'PAGADO', '2023-03-25'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 18.25, 'PAGADO', '2023-08-22'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 37.21, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 18.61, 'PAGADO', '2024-03-22'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 18.61, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 37.91, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 18.95, 'PAGADO', '2025-03-13'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 18.95, 'PENDIENTE', NULL
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    1286861, 'SALAS', 'ÑACA', 'ASUNTA', '1954-09-11',
    'AZIRUNI SALCEDO (A) etapa III mz. W lt. 07', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.98294687969018 -15.87566315949604)'),
    ST_SetSRID(ST_MakePoint(-69.98294687969018, -15.87566315949604), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AZIRUNI III-013', 'URBANO', 'VIVIENDA',
    143.46, 82.02, 11766.59
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 23.53, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 11.77, 'PAGADO', '2021-03-18'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 11.77, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 24.0, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 12.0, 'PAGADO', '2022-03-13'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 12.0, 'PAGADO', '2022-08-15'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 24.47, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 12.23, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 12.23, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 24.94, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 12.47, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 12.47, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 25.42, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 12.71, 'PAGADO', '2025-03-24'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 12.71, 'PAGADO', '2025-08-24'
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    1286397, 'CRUZ', 'RAMOS', 'PAULINO', '1964-12-19',
    'URB. TEPRO (A) P-6 AZIRUNI 3 ET. SALCEDO', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.9806059212857 -15.875895310790158)'),
    ST_SetSRID(ST_MakePoint(-69.9806059212857, -15.875895310790158), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AZIRUNI III-014', 'URBANO', 'COMERCIO',
    192.85, 86.22, 16627.53
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 33.26, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 16.63, 'PAGADO', '2021-03-23'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 16.63, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 33.92, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 16.96, 'PAGADO', '2022-03-12'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 16.96, 'PAGADO', '2022-08-20'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 34.59, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 17.3, 'PAGADO', '2023-03-20'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 17.3, 'PAGADO', '2023-08-02'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 35.25, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 17.62, 'PAGADO', '2024-03-12'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 17.62, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 35.92, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 17.96, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 17.96, 'MOROSO', NULL
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    1222013, 'VELASQUEZ', 'MAMANI', 'ARMANDO EDWIN', '1963-01-16',
    'URB. AZIRUNI III ETAPA ZONA B MZ.O L.15 SALCEDO', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.9824934082149 -15.878067355454425)'),
    ST_SetSRID(ST_MakePoint(-69.9824934082149, -15.878067355454425), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AZIRUNI III-015', 'URBANO', 'VIVIENDA',
    198.74, 80.17, 15932.99
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 31.87, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 15.94, 'PAGADO', '2021-03-03'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 15.94, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 32.5, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 16.25, 'PAGADO', '2022-03-07'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 16.25, 'PAGADO', '2022-08-25'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 33.14, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 16.57, 'PAGADO', '2023-03-26'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 16.57, 'PAGADO', '2023-08-06'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 33.78, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 16.89, 'PAGADO', '2024-03-20'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 16.89, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 34.41, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 17.2, 'PAGADO', '2025-03-24'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 17.2, 'PAGADO', '2025-08-24'
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    1315301, 'VILCA', 'CHOQUEGONZA', 'OSCAR RAUL', '1971-01-23',
    'AZIRUNI ZONA-A SALCEDO etapa III mz. G lt. 12', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.98052395684385 -15.873860781357722)'),
    ST_SetSRID(ST_MakePoint(-69.98052395684385, -15.873860781357722), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AZIRUNI III-016', 'URBANO', 'COMERCIO',
    124.43, 86.75, 10794.3
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 21.59, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 10.79, 'PAGADO', '2021-03-23'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 10.79, 'PAGADO', '2021-08-21'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 22.02, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 11.01, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 11.01, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 22.45, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 11.22, 'PAGADO', '2023-03-09'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 11.22, 'PAGADO', '2023-08-18'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 22.88, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 11.44, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 11.44, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 23.32, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 11.66, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 11.66, 'MOROSO', NULL
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    1323495, 'APAZA', 'LARICO', 'RUFINO', '1971-11-16',
    'URB.AZIRUNI III ETAPA ZONA B MZ.E LT.15 SALCEDO TEPRO', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.98260818766134 -15.877964073027384)'),
    ST_SetSRID(ST_MakePoint(-69.98260818766134, -15.877964073027384), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AZIRUNI III-017', 'URBANO', 'COMERCIO',
    129.34, 84.99, 10992.61
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 21.99, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 10.99, 'PAGADO', '2021-03-24'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 10.99, 'PAGADO', '2021-08-08'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 22.42, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 11.21, 'PAGADO', '2022-03-22'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 11.21, 'PAGADO', '2022-08-02'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 22.86, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 11.43, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 11.43, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 23.3, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 11.65, 'PAGADO', '2024-03-05'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 11.65, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 23.74, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 11.87, 'PAGADO', '2025-03-07'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 11.87, 'PAGADO', '2025-08-11'
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    1317481, 'CARAZAS', 'CABRERA', 'BASILIO', '1970-01-09',
    'AZIRUNI ZONA-B SALCEDO etapa III mz. Q lt. 16-C', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.9837554304081 -15.878023296304582)'),
    ST_SetSRID(ST_MakePoint(-69.9837554304081, -15.878023296304582), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AZIRUNI III-018', 'URBANO', 'COMERCIO',
    219.34, 86.25, 18918.08
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 37.84, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 18.92, 'PAGADO', '2021-03-12'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 18.92, 'PAGADO', '2021-08-16'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 38.6, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 19.3, 'PAGADO', '2022-03-05'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 19.3, 'PAGADO', '2022-08-04'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 39.35, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 19.68, 'PAGADO', '2023-03-27'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 19.68, 'PAGADO', '2023-08-25'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 40.11, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 20.05, 'PAGADO', '2024-03-14'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 20.05, 'PAGADO', '2024-08-11'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 40.86, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 20.43, 'PAGADO', '2025-03-23'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 20.43, 'PAGADO', '2025-08-21'
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    1839589, 'LOZA', 'YUPANQUI', 'SERAPIO', '1961-11-14',
    'URB.AZIRUNI III ETAPA ZONA B MZ.D LT.8 SALCEDO', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.98303498777157 -15.877375893256913)'),
    ST_SetSRID(ST_MakePoint(-69.98303498777157, -15.877375893256913), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AZIRUNI III-019', 'URBANO', 'VIVIENDA',
    216.08, 82.12, 17744.49
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 35.49, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 17.75, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 17.75, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 36.2, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 18.1, 'PAGADO', '2022-03-23'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 18.1, 'PAGADO', '2022-08-14'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 36.91, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 18.45, 'PAGADO', '2023-03-04'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 18.45, 'PAGADO', '2023-08-17'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 37.62, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 18.81, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 18.81, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 38.33, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 19.16, 'PAGADO', '2025-03-26'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 19.16, 'PAGADO', '2025-08-12'
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    1855160, 'VARGAS', 'DE QUISPE', 'LOURDES', '1971-02-11',
    'URB. AZIRUNI SALCEDO ZONA A etapa III mz. Ñ lt. 10', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.98250529529129 -15.87643083606788)'),
    ST_SetSRID(ST_MakePoint(-69.98250529529129, -15.87643083606788), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AZIRUNI III-020', 'URBANO', 'VIVIENDA',
    240.96, 87.01, 20965.93
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 41.93, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 20.96, 'PAGADO', '2021-03-23'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 20.96, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 42.77, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 21.39, 'PAGADO', '2022-03-20'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 21.39, 'PAGADO', '2022-08-27'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 43.61, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 21.8, 'PAGADO', '2023-03-20'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 21.8, 'PAGADO', '2023-08-28'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 44.45, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 22.23, 'PAGADO', '2024-03-26'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 22.23, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 45.29, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 22.64, 'PAGADO', '2025-03-12'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 22.64, 'PENDIENTE', NULL
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    2425328, 'VENEGAS', 'GARNICA', 'LUIS ALBERTO', '1969-03-29',
    'ZONA B M-L-02 III ET. AZIRUNI SALCEDO', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.98112145846422 -15.874385627403068)'),
    ST_SetSRID(ST_MakePoint(-69.98112145846422, -15.874385627403068), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AZIRUNI III-021', 'URBANO', 'COMERCIO',
    249.48, 83.31, 20784.18
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 41.57, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 20.79, 'PAGADO', '2021-03-11'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 20.79, 'PAGADO', '2021-08-19'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 42.4, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 21.2, 'PAGADO', '2022-03-18'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 21.2, 'PAGADO', '2022-08-23'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 43.23, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 21.61, 'PAGADO', '2023-03-28'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 21.61, 'PAGADO', '2023-08-21'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 44.06, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 22.03, 'PAGADO', '2024-03-16'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 22.03, 'PAGADO', '2024-08-13'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 44.89, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 22.45, 'PAGADO', '2025-03-26'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 22.45, 'PAGADO', '2025-08-13'
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    2879176, 'YAJA', 'VARGAS', 'MERCEDES', '1970-04-05',
    'AZIRUNI-SALCEDO etapa III mz. D lt. 3', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.97954221493127 -15.875445838777058)'),
    ST_SetSRID(ST_MakePoint(-69.97954221493127, -15.875445838777058), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AZIRUNI III-023', 'URBANO', 'COMERCIO',
    210.11, 87.62, 18409.84
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 36.82, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 18.41, 'PAGADO', '2021-03-10'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 18.41, 'PAGADO', '2021-08-06'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 37.56, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 18.78, 'PAGADO', '2022-03-03'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 18.78, 'PAGADO', '2022-08-04'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 38.29, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 19.14, 'PAGADO', '2023-03-21'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 19.14, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 39.03, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 19.52, 'PAGADO', '2024-03-25'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 19.52, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 39.77, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 19.89, 'PAGADO', '2025-03-22'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 19.89, 'PENDIENTE', NULL
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    22183941, 'HUAMANI', 'MORAN', 'SANTOS INOSENCIO', '1965-12-28',
    'SALCEDO ZONA - A AZIRUNI etapa III mz. G lt. 12', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.97959841785499 -15.875693049672751)'),
    ST_SetSRID(ST_MakePoint(-69.97959841785499, -15.875693049672751), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AZIRUNI III-024', 'URBANO', 'VIVIENDA',
    181.19, 85.96, 15575.09
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 31.15, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 15.57, 'PAGADO', '2021-03-20'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 15.57, 'PAGADO', '2021-08-24'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 31.77, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 15.88, 'PAGADO', '2022-03-13'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 15.88, 'PAGADO', '2022-08-05'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 32.4, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 16.2, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 16.2, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 33.02, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 16.51, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 16.51, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 33.64, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 16.82, 'PAGADO', '2025-03-27'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 16.82, 'PENDIENTE', NULL
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    40569975, 'FLORES', 'MELENDEZ', 'YANET', '1980-06-18',
    'URB. AZIRUNI III ETAPA ZONA-B MZ.L LT.09 SALCEDO', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.9822297947519 -15.876169908710647)'),
    ST_SetSRID(ST_MakePoint(-69.9822297947519, -15.876169908710647), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AZIRUNI III-027', 'URBANO', 'VIVIENDA',
    147.69, 81.84, 12086.95
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 24.17, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 12.09, 'PAGADO', '2021-03-10'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 12.09, 'PAGADO', '2021-08-05'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 24.66, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 12.33, 'PAGADO', '2022-03-17'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 12.33, 'PAGADO', '2022-08-19'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 25.14, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 12.57, 'PAGADO', '2023-03-04'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 12.57, 'PAGADO', '2023-08-06'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 25.62, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 12.81, 'PAGADO', '2024-03-04'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 12.81, 'PAGADO', '2024-08-26'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 26.11, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 13.05, 'PAGADO', '2025-03-05'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 13.05, 'PAGADO', '2025-08-05'
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    40877799, 'LIPE', 'QUISPE', 'ANGELA MONICA', '1979-10-02',
    'URB.AZIRUNI I ETAPA MZ.8 LT.3 SALCEDO', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.9806240167145 -15.876427022904336)'),
    ST_SetSRID(ST_MakePoint(-69.9806240167145, -15.876427022904336), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AZIRUNI III-029', 'URBANO', 'COMERCIO',
    217.58, 86.8, 18885.94
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 37.77, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 18.89, 'PAGADO', '2021-03-21'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 18.89, 'PAGADO', '2021-08-20'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 38.53, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 19.27, 'PAGADO', '2022-03-19'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 19.27, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 39.28, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 19.64, 'PAGADO', '2023-03-14'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 19.64, 'PAGADO', '2023-08-17'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 40.04, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 20.02, 'PAGADO', '2024-03-24'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 20.02, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 40.79, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 20.39, 'PAGADO', '2025-03-21'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 20.39, 'PENDIENTE', NULL
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    42442266, 'PACSI', 'PONCE', 'NECKER', '1984-04-21',
    'AZIRUNI SALCEDO etapa 3 mz. K lt. 03', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.98356804439835 -15.876665313720892)'),
    ST_SetSRID(ST_MakePoint(-69.98356804439835, -15.876665313720892), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AZIRUNI III-032', 'URBANO', 'COMERCIO',
    155.11, 85.38, 13243.29
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 26.49, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 13.24, 'PAGADO', '2021-03-17'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 13.24, 'PAGADO', '2021-08-24'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 27.02, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 13.51, 'PAGADO', '2022-03-12'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 13.51, 'PAGADO', '2022-08-09'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 27.55, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 13.78, 'PAGADO', '2023-03-12'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 13.78, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 28.07, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 14.04, 'PAGADO', '2024-03-07'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 14.04, 'PAGADO', '2024-08-01'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 28.61, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 14.3, 'PAGADO', '2025-03-19'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 14.3, 'PAGADO', '2025-08-01'
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    42551086, 'NUÑEZ', 'ESTRADA', 'NADIA NATALY', '1984-06-05',
    'AZIRUNI SALCEDO etapa III mz. Y lt. 24', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.97973803922493 -15.874879406867956)'),
    ST_SetSRID(ST_MakePoint(-69.97973803922493, -15.874879406867956), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AZIRUNI III-033', 'URBANO', 'COMERCIO',
    215.64, 86.77, 18711.08
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 37.42, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 18.71, 'PAGADO', '2021-03-10'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 18.71, 'PAGADO', '2021-08-14'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 38.17, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 19.09, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 19.09, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 38.92, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 19.46, 'PAGADO', '2023-03-24'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 19.46, 'PAGADO', '2023-08-05'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 39.67, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 19.84, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 19.84, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 40.42, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 20.21, 'PAGADO', '2025-03-02'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 20.21, 'PAGADO', '2025-08-11'
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    43593966, 'LOPEZ', 'CUEVA', 'MILTON ANTONIO', '1986-05-11',
    'URB.AZIRUNI III ETAPA ZONA B MZ.M LT.15 SALCEDO', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.98018921749303 -15.873085773913132)'),
    ST_SetSRID(ST_MakePoint(-69.98018921749303, -15.873085773913132), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AZIRUNI III-037', 'URBANO', 'VIVIENDA',
    229.0, 86.42, 19790.18
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 39.58, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 19.79, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 19.79, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 40.37, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 20.18, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 20.18, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 41.17, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 20.59, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 20.59, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 41.96, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 20.98, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 20.98, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 42.75, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 21.38, 'PAGADO', '2025-03-05'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 21.38, 'PENDIENTE', NULL
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    43641249, 'MAMANI', 'LUQUE', 'ESMERALDA FIORELA', '1986-06-03',
    'URB. AZIRUNI III ETAPA MZ-L LT-04 ZONA B SALCEDO', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.97956010139465 -15.874070803040093)'),
    ST_SetSRID(ST_MakePoint(-69.97956010139465, -15.874070803040093), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AZIRUNI III-038', 'URBANO', 'COMERCIO',
    207.43, 89.44, 18552.54
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 37.11, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 18.55, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 18.55, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 37.85, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 18.93, 'PAGADO', '2022-03-26'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 18.93, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 38.59, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 19.3, 'PAGADO', '2023-03-04'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 19.3, 'PAGADO', '2023-08-15'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 39.33, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 19.66, 'PAGADO', '2024-03-10'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 19.66, 'PAGADO', '2024-08-13'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 40.08, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 20.04, 'PAGADO', '2025-03-26'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 20.04, 'PENDIENTE', NULL
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    44146083, 'SALAS', 'SALAS', 'RAFAEL', '1987-03-21',
    'AZIRUNI (A) - SALCEDO etapa III mz. W lt. 07', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.98058796285613 -15.874800249864258)'),
    ST_SetSRID(ST_MakePoint(-69.98058796285613, -15.874800249864258), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AZIRUNI III-039', 'URBANO', 'VIVIENDA',
    215.75, 89.56, 19322.57
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 38.65, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 19.32, 'PAGADO', '2021-03-18'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 19.32, 'PAGADO', '2021-08-08'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 39.42, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 19.71, 'PAGADO', '2022-03-19'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 19.71, 'PAGADO', '2022-08-16'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 40.19, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 20.09, 'PAGADO', '2023-03-13'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 20.09, 'PAGADO', '2023-08-20'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 40.96, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 20.48, 'PAGADO', '2024-03-02'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 20.48, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 41.73, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 20.86, 'PAGADO', '2025-03-02'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 20.86, 'PAGADO', '2025-08-05'
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    44994217, 'COTRADO', 'ROJAS', 'WILMER', '1988-01-31',
    'AZIRUNI ZONA - A SALCEDO etapa III mz. A1 lt. 01', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.97924869950198 -15.875053894585244)'),
    ST_SetSRID(ST_MakePoint(-69.97924869950198, -15.875053894585244), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AZIRUNI III-041', 'URBANO', 'VIVIENDA',
    153.93, 80.49, 12389.83
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 24.78, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 12.39, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 12.39, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 25.28, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 12.64, 'PAGADO', '2022-03-08'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 12.64, 'PAGADO', '2022-08-13'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 25.77, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 12.88, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 12.88, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 26.27, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 13.13, 'PAGADO', '2024-03-08'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 13.13, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 26.76, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 13.38, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 13.38, 'MOROSO', NULL
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    45223313, 'GOMEZ', 'LUQUE', 'EMERITA PILAR', '1988-05-11',
    'URB.AZIRUNI III ETAPA ZONA A MZ.V LT.10 SALCEDO', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.98058846920019 -15.876724097319082)'),
    ST_SetSRID(ST_MakePoint(-69.98058846920019, -15.876724097319082), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AZIRUNI III-042', 'URBANO', 'COMERCIO',
    241.41, 79.87, 19281.42
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 38.56, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 19.28, 'PAGADO', '2021-03-21'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 19.28, 'PAGADO', '2021-08-08'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 39.34, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 19.67, 'PAGADO', '2022-03-09'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 19.67, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 40.1, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 20.05, 'PAGADO', '2023-03-23'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 20.05, 'PAGADO', '2023-08-04'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 40.88, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 20.44, 'PAGADO', '2024-03-13'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 20.44, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 41.65, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 20.82, 'PAGADO', '2025-03-02'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 20.82, 'PAGADO', '2025-08-17'
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    45525758, 'CHOQUE', 'GARCIA', 'JHON WALTER', '1989-01-09',
    'URB.AZIRUNI III ETAPA ZONA A MZ.A L-10 SALCEDO TEPRO', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.97902445290235 -15.87481871499098)'),
    ST_SetSRID(ST_MakePoint(-69.97902445290235, -15.87481871499098), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AZIRUNI III-043', 'URBANO', 'COMERCIO',
    175.86, 85.62, 15057.13
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 30.11, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 15.05, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 15.05, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 30.72, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 15.36, 'PAGADO', '2022-03-06'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 15.36, 'PAGADO', '2022-08-15'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 31.32, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 15.66, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 15.66, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 31.92, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 15.96, 'PAGADO', '2024-03-11'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 15.96, 'PAGADO', '2024-08-24'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 32.52, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 16.26, 'PAGADO', '2025-03-21'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 16.26, 'PENDIENTE', NULL
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    46178641, 'PASTOR', 'PEREZ', 'EDSON', '1989-08-15',
    'URB. AZIRUNI III ETAPA ZONA-A MZ-R L-03 SALCEDO', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.98356824812089 -15.876281298906834)'),
    ST_SetSRID(ST_MakePoint(-69.98356824812089, -15.876281298906834), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AZIRUNI III-045', 'URBANO', 'VIVIENDA',
    188.97, 87.98, 16625.58
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 33.25, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 16.62, 'PAGADO', '2021-03-08'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 16.62, 'PAGADO', '2021-08-04'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 33.92, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 16.96, 'PAGADO', '2022-03-15'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 16.96, 'PAGADO', '2022-08-24'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 34.58, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 17.29, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 17.29, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 35.25, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 17.62, 'PAGADO', '2024-03-06'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 17.62, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 35.91, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 17.95, 'PAGADO', '2025-03-04'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 17.95, 'PAGADO', '2025-08-26'
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    46163138, 'ARIAS', 'ROSSEL', 'DEYHANIRA CARMEN', '1990-02-11',
    'MZ.B LT.17 AZIRUNI TEPRO III ET.SALCEDO', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.98024287618148 -15.874847600041022)'),
    ST_SetSRID(ST_MakePoint(-69.98024287618148, -15.874847600041022), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AZIRUNI III-046', 'URBANO', 'COMERCIO',
    172.68, 86.67, 14966.18
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 29.93, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 14.96, 'PAGADO', '2021-03-25'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 14.96, 'PAGADO', '2021-08-14'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 30.53, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 15.27, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 15.27, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 31.13, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 15.56, 'PAGADO', '2023-03-12'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 15.56, 'PAGADO', '2023-08-02'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 31.73, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 15.87, 'PAGADO', '2024-03-23'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 15.87, 'PAGADO', '2024-08-13'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 32.33, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 16.16, 'PAGADO', '2025-03-17'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 16.16, 'PENDIENTE', NULL
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    46290564, 'FERNANDEZ', 'FERNANDEZ', 'FLORIANA ARACELY', '1990-04-05',
    'AZIRUNI SALCEDO etapa III mz. Z lt. 10', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.97970176300717 -15.875564763416966)'),
    ST_SetSRID(ST_MakePoint(-69.97970176300717, -15.875564763416966), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AZIRUNI III-047', 'URBANO', 'VIVIENDA',
    140.97, 82.65, 11651.17
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 23.3, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 11.65, 'PAGADO', '2021-03-04'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 11.65, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 23.77, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 11.88, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 11.88, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 24.24, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 12.12, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 12.12, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 24.7, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 12.35, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 12.35, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 25.17, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 12.59, 'PAGADO', '2025-03-13'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 12.59, 'PAGADO', '2025-08-09'
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    46768128, 'YACTAYO', 'CATACORA', 'NURIAN IRMA', '1992-01-15',
    'AZIRUNI ZONA-B SALCEDO etapa III mz. LL lt. 10', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.98297947492325 -15.876741106617516)'),
    ST_SetSRID(ST_MakePoint(-69.98297947492325, -15.876741106617516), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AZIRUNI III-048', 'URBANO', 'VIVIENDA',
    186.8, 83.69, 15633.29
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 31.27, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 15.63, 'PAGADO', '2021-03-03'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 15.63, 'PAGADO', '2021-08-07'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 31.89, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 15.95, 'PAGADO', '2022-03-20'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 15.95, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 32.52, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 16.26, 'PAGADO', '2023-03-23'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 16.26, 'PAGADO', '2023-08-17'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 33.14, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 16.57, 'PAGADO', '2024-03-08'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 16.57, 'PAGADO', '2024-08-22'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 33.77, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 16.89, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 16.89, 'MOROSO', NULL
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    70344415, 'RODRIGUEZ', 'HUANCA', 'JESSICA VIRGINIA', '1991-06-01',
    'URB. AZIRUNI III ETAPA ZONA B MZ-C LT-10 SALCEDO', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.98306075544211 -15.876560417854236)'),
    ST_SetSRID(ST_MakePoint(-69.98306075544211, -15.876560417854236), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AZIRUNI III-050', 'URBANO', 'VIVIENDA',
    155.92, 88.78, 13842.58
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 27.69, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 13.85, 'PAGADO', '2021-03-28'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 13.85, 'PAGADO', '2021-08-23'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 28.24, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 14.12, 'PAGADO', '2022-03-23'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 14.12, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 28.79, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 14.39, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 14.39, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 29.35, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 14.68, 'PAGADO', '2024-03-17'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 14.68, 'PAGADO', '2024-08-20'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 29.9, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 14.95, 'PAGADO', '2025-03-02'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 14.95, 'PAGADO', '2025-08-06'
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    70754580, 'QUISPE', 'JANCO', 'LECIDA', '1993-09-30',
    'URB. AZIRUNI III ETAPA ZONA A MZ-T L-20 SALCEDO', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.98092950288843 -15.874749043896646)'),
    ST_SetSRID(ST_MakePoint(-69.98092950288843, -15.874749043896646), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AZIRUNI III-052', 'URBANO', 'COMERCIO',
    230.43, 85.9, 19793.94
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 39.59, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 19.8, 'PAGADO', '2021-03-12'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 19.8, 'PAGADO', '2021-08-23'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 40.38, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 20.19, 'PAGADO', '2022-03-08'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 20.19, 'PAGADO', '2022-08-18'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 41.17, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 20.59, 'PAGADO', '2023-03-23'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 20.59, 'PAGADO', '2023-08-16'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 41.96, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 20.98, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 20.98, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 42.75, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 21.38, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 21.38, 'MOROSO', NULL
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    70780865, 'ALEJO', 'MERMA', 'MARYLIN', '1991-08-04',
    'AZIRUNI SALCEDO etapa III mz. M-2 lt. 12', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.98293845445477 -15.875880105220991)'),
    ST_SetSRID(ST_MakePoint(-69.98293845445477, -15.875880105220991), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AZIRUNI III-053', 'URBANO', 'VIVIENDA',
    152.61, 81.67, 12463.66
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 24.93, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 12.46, 'PAGADO', '2021-03-20'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 12.46, 'PAGADO', '2021-08-21'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 25.42, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 12.71, 'PAGADO', '2022-03-08'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 12.71, 'PAGADO', '2022-08-14'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 25.93, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 12.96, 'PAGADO', '2023-03-17'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 12.96, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 26.42, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 13.21, 'PAGADO', '2024-03-18'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 13.21, 'PAGADO', '2024-08-23'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 26.92, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 13.46, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 13.46, 'MOROSO', NULL
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    70766332, 'TITO', 'ESPILLICO', 'ROCIO LUZ', '1991-04-24',
    'URB. TEPRO (A) R-06 AZIRUNI III ETAPA SALCEDO', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.97994532147627 -15.875070534424886)'),
    ST_SetSRID(ST_MakePoint(-69.97994532147627, -15.875070534424886), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AZIRUNI III-054', 'URBANO', 'VIVIENDA',
    121.17, 87.29, 10576.93
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 21.15, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 10.57, 'PAGADO', '2021-03-21'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 10.57, 'PAGADO', '2021-08-28'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 21.58, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 10.79, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 10.79, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 22.0, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 11.0, 'PAGADO', '2023-03-06'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 11.0, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 22.42, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 11.21, 'PAGADO', '2024-03-11'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 11.21, 'PAGADO', '2024-08-20'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 22.85, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 11.43, 'PAGADO', '2025-03-10'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 11.43, 'PAGADO', '2025-08-19'
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    71395168, 'BELLO', 'ALCOCER', 'LIDSMER FAUSTO', '1996-04-30',
    'URB. AZIRUNI III ETAPA ZONA-A- MZ-M LT-14 AZIRUNI SALCEDO', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.98033765323943 -15.874347867298576)'),
    ST_SetSRID(ST_MakePoint(-69.98033765323943, -15.874347867298576), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AZIRUNI III-055', 'URBANO', 'COMERCIO',
    206.53, 87.05, 17978.44
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 35.96, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 17.98, 'PAGADO', '2021-03-07'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 17.98, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 36.68, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 18.34, 'PAGADO', '2022-03-14'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 18.34, 'PAGADO', '2022-08-26'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 37.39, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 18.7, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 18.7, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 38.11, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 19.05, 'PAGADO', '2024-03-24'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 19.05, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 38.83, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 19.41, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 19.41, 'MOROSO', NULL
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    71460772, 'APAZA', 'GONZALO', 'KEN DENNIS', '1996-12-21',
    'AZIRUNI ZONA-B SALCEDO etapa III mz. E lt. 15', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.98309909677133 -15.878895845120146)'),
    ST_SetSRID(ST_MakePoint(-69.98309909677133, -15.878895845120146), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AZIRUNI III-056', 'URBANO', 'COMERCIO',
    127.79, 88.97, 11369.48
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 22.74, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 11.37, 'PAGADO', '2021-03-06'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 11.37, 'PAGADO', '2021-08-21'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 23.19, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 11.6, 'PAGADO', '2022-03-08'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 11.6, 'PAGADO', '2022-08-13'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 23.65, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 11.82, 'PAGADO', '2023-03-07'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 11.82, 'PAGADO', '2023-08-05'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 24.1, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 12.05, 'PAGADO', '2024-03-08'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 12.05, 'PAGADO', '2024-08-04'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 24.56, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 12.28, 'PAGADO', '2025-03-06'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 12.28, 'PAGADO', '2025-08-04'
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    72963696, 'TITO', 'LEONARDO', 'KEVIN MOISES', '1997-01-11',
    'AZIRUNI SALCEDO etapa III mz. X lt. 16', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.97998566564505 -15.876016586690069)'),
    ST_SetSRID(ST_MakePoint(-69.97998566564505, -15.876016586690069), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AZIRUNI III-057', 'URBANO', 'COMERCIO',
    218.25, 90.84, 19825.83
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 39.65, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 19.82, 'PAGADO', '2021-03-27'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 19.82, 'PAGADO', '2021-08-23'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 40.45, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 20.23, 'PAGADO', '2022-03-07'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 20.23, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 41.24, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 20.62, 'PAGADO', '2023-03-07'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 20.62, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 42.03, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 21.02, 'PAGADO', '2024-03-13'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 21.02, 'PAGADO', '2024-08-25'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 42.83, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 21.41, 'PAGADO', '2025-03-23'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 21.41, 'PAGADO', '2025-08-27'
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    73176963, 'QUISPE', 'GOMEZ', 'ARNOLD BRANDOM', '1992-07-01',
    'AZIRUNI ZONA (A) SALCEDO etapa III mz. H lt. 4', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.98391693562081 -15.878184954978506)'),
    ST_SetSRID(ST_MakePoint(-69.98391693562081, -15.878184954978506), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AZIRUNI III-058', 'URBANO', 'COMERCIO',
    243.15, 80.72, 19627.07
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 39.25, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 19.62, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 19.62, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 40.04, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 20.02, 'PAGADO', '2022-03-08'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 20.02, 'PAGADO', '2022-08-13'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 40.82, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 20.41, 'PAGADO', '2023-03-22'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 20.41, 'PAGADO', '2023-08-28'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 41.61, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 20.8, 'PAGADO', '2024-03-21'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 20.8, 'PAGADO', '2024-08-25'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 42.4, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 21.2, 'PAGADO', '2025-03-12'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 21.2, 'PAGADO', '2025-08-24'
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    73956439, 'MAQUERA', 'GUTIERREZ', 'ALEXIS EDISON', '1998-03-24',
    'AZIRUNI ZONA-A SALCEDO etapa III mz. L lt. 16', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.98319474081458 -15.875942385514804)'),
    ST_SetSRID(ST_MakePoint(-69.98319474081458, -15.875942385514804), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AZIRUNI III-059', 'URBANO', 'COMERCIO',
    222.54, 88.89, 19781.58
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 39.56, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 19.78, 'PAGADO', '2021-03-22'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 19.78, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 40.36, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 20.18, 'PAGADO', '2022-03-03'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 20.18, 'PAGADO', '2022-08-24'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 41.15, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 20.57, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 20.57, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 41.94, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 20.97, 'PAGADO', '2024-03-05'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 20.97, 'PAGADO', '2024-08-23'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 42.73, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 21.36, 'PAGADO', '2025-03-17'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 21.36, 'PENDIENTE', NULL
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    1234039, 'ROMANI', 'CRUZ', 'MARTHA CLARET', '1958-10-23',
    'URB. AZIRUNI II ETAPA D-5 BARRIO SALCEDO', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.98691141655279 -15.876608783543755)'),
    ST_SetSRID(ST_MakePoint(-69.98691141655279, -15.876608783543755), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AZIRUNI II-001', 'URBANO', 'COMERCIO',
    214.94, 89.56, 19250.03
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 38.5, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 19.25, 'PAGADO', '2021-03-06'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 19.25, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 39.27, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 19.64, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 19.64, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 40.04, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 20.02, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 20.02, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 40.81, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 20.41, 'PAGADO', '2024-03-25'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 20.41, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 41.58, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 20.79, 'PAGADO', '2025-03-26'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 20.79, 'PENDIENTE', NULL
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    1318068, 'FLORES', 'COAQUIRA', 'ROSA MARY', '1970-01-11',
    'URB.AZIRUNI II ETAPA MZ.K LT.20 SALCEDO', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.98854849458048 -15.874063744359038)'),
    ST_SetSRID(ST_MakePoint(-69.98854849458048, -15.874063744359038), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AZIRUNI II-002', 'URBANO', 'COMERCIO',
    228.12, 84.33, 19237.36
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 38.47, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 19.23, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 19.23, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 39.25, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 19.62, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 19.62, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 40.01, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 20.0, 'PAGADO', '2023-03-08'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 20.0, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 40.78, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 20.39, 'PAGADO', '2024-03-21'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 20.39, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 41.55, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 20.77, 'PAGADO', '2025-03-09'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 20.77, 'PAGADO', '2025-08-20'
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    1228528, 'QUISPE', 'TICONA', 'JUAN TEOFILO', '1950-12-05',
    'URB. AZIRUNI II ETAPA MZ-F- L-33 SALCEDO', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.98397384732556 -15.87270691877512)'),
    ST_SetSRID(ST_MakePoint(-69.98397384732556, -15.87270691877512), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AZIRUNI II-004', 'URBANO', 'VIVIENDA',
    125.89, 75.74, 9534.91
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 19.07, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 9.54, 'PAGADO', '2021-03-21'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 9.54, 'PAGADO', '2021-08-01'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 19.45, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 9.72, 'PAGADO', '2022-03-19'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 9.72, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 19.83, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 9.91, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 9.91, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 20.21, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 10.11, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 10.11, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 20.6, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 10.3, 'PAGADO', '2025-03-10'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 10.3, 'PENDIENTE', NULL
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    1325059, 'ROJAS', 'MEDINA', 'KARLA JENNIFER', '1975-07-12',
    'URB. AZIRUNI A-28 II ETAPA SALCEDO', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.984007131425 -15.871404745621415)'),
    ST_SetSRID(ST_MakePoint(-69.984007131425, -15.871404745621415), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AZIRUNI II-007', 'URBANO', 'COMERCIO',
    255.99, 77.58, 19859.7
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 39.72, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 19.86, 'PAGADO', '2021-03-14'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 19.86, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 40.51, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 20.25, 'PAGADO', '2022-03-18'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 20.25, 'PAGADO', '2022-08-11'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 41.31, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 20.66, 'PAGADO', '2023-03-24'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 20.66, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 42.1, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 21.05, 'PAGADO', '2024-03-25'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 21.05, 'PAGADO', '2024-08-11'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 42.9, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 21.45, 'PAGADO', '2025-03-09'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 21.45, 'PAGADO', '2025-08-06'
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    1320528, 'ISIDRO', 'QUISPE', 'ELARD', '1973-03-20',
    'URB. AZIRUNI II ETAPA MZ. D LT. 16 SALCEDO', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.98468296942424 -15.871595735088638)'),
    ST_SetSRID(ST_MakePoint(-69.98468296942424, -15.871595735088638), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AZIRUNI II-009', 'URBANO', 'COMERCIO',
    245.05, 80.32, 19682.42
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 39.36, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 19.68, 'PAGADO', '2021-03-19'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 19.68, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 40.15, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 20.07, 'PAGADO', '2022-03-22'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 20.07, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 40.94, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 20.47, 'PAGADO', '2023-03-22'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 20.47, 'PAGADO', '2023-08-23'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 41.73, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 20.86, 'PAGADO', '2024-03-16'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 20.86, 'PAGADO', '2024-08-13'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 42.52, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 21.26, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 21.26, 'MOROSO', NULL
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    1324333, 'BURGOS', 'RAMOS', 'LUIS GONZAGA', '1973-06-21',
    'URB. AZIRUNI I-08 2 ETAPA SALCEDO', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.98219087005107 -15.873155304189384)'),
    ST_SetSRID(ST_MakePoint(-69.98219087005107, -15.873155304189384), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AZIRUNI II-010', 'URBANO', 'COMERCIO',
    210.97, 85.38, 18012.62
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 36.03, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 18.02, 'PAGADO', '2021-03-03'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 18.02, 'PAGADO', '2021-08-04'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 36.75, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 18.38, 'PAGADO', '2022-03-24'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 18.38, 'PAGADO', '2022-08-20'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 37.47, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 18.73, 'PAGADO', '2023-03-07'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 18.73, 'PAGADO', '2023-08-22'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 38.19, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 19.09, 'PAGADO', '2024-03-23'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 19.09, 'PAGADO', '2024-08-01'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 38.91, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 19.45, 'PAGADO', '2025-03-21'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 19.45, 'PENDIENTE', NULL
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    1311482, 'GUERRA', 'URVIOLA', 'MARIA CECILIA', '1970-03-17',
    'URB.AZIRUNI H-16 II ETAPA SALCEDO', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.98517445706446 -15.874656517846883)'),
    ST_SetSRID(ST_MakePoint(-69.98517445706446, -15.874656517846883), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AZIRUNI II-011', 'URBANO', 'COMERCIO',
    146.0, 78.41, 11447.86
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 22.9, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 11.45, 'PAGADO', '2021-03-25'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 11.45, 'PAGADO', '2021-08-09'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 23.35, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 11.68, 'PAGADO', '2022-03-10'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 11.68, 'PAGADO', '2022-08-07'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 23.81, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 11.9, 'PAGADO', '2023-03-04'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 11.9, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 24.27, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 12.13, 'PAGADO', '2024-03-13'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 12.13, 'PAGADO', '2024-08-16'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 24.73, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 12.37, 'PAGADO', '2025-03-28'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 12.37, 'PENDIENTE', NULL
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    1300937, 'MIRANDA', 'ORTEGA', 'ELVIS HUGO', '1968-12-16',
    'URB.AZIRUNI K-02 2 ETAPA SALCEDO', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.98258087962073 -15.8715444303465)'),
    ST_SetSRID(ST_MakePoint(-69.98258087962073, -15.8715444303465), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AZIRUNI II-012', 'URBANO', 'VIVIENDA',
    251.88, 85.71, 21588.63
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 43.18, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 21.59, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 21.59, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 44.04, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 22.02, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 22.02, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 44.91, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 22.45, 'PAGADO', '2023-03-07'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 22.45, 'PAGADO', '2023-08-27'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 45.77, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 22.89, 'PAGADO', '2024-03-25'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 22.89, 'PAGADO', '2024-08-25'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 46.63, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 23.32, 'PAGADO', '2025-03-16'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 23.32, 'PAGADO', '2025-08-06'
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    1778918, 'ACERO', 'TAPIA', 'AURORA', '1964-07-22',
    'URB.AZIRUNI II ETAPA E-5 SALCEDO', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.98307719985118 -15.87082803872376)'),
    ST_SetSRID(ST_MakePoint(-69.98307719985118, -15.87082803872376), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AZIRUNI II-014', 'URBANO', 'VIVIENDA',
    159.41, 88.92, 14174.74
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 28.35, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 14.18, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 14.18, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 28.92, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 14.46, 'PAGADO', '2022-03-26'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 14.46, 'PAGADO', '2022-08-04'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 29.48, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 14.74, 'PAGADO', '2023-03-04'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 14.74, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 30.05, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 15.03, 'PAGADO', '2024-03-22'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 15.03, 'PAGADO', '2024-08-20'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 30.62, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 15.31, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 15.31, 'MOROSO', NULL
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    1777672, 'CALLATA', 'TUYO', 'FAUSTA', '1970-11-21',
    'LOS LIRIOS 198 AZIRUNI SALCEDO etapa II mz. F lt. 17', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.98141895750376 -15.869612772148466)'),
    ST_SetSRID(ST_MakePoint(-69.98141895750376, -15.869612772148466), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AZIRUNI II-015', 'URBANO', 'VIVIENDA',
    123.05, 80.64, 9922.75
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 19.85, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 9.93, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 9.93, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 20.24, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 10.12, 'PAGADO', '2022-03-26'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 10.12, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 20.64, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 10.32, 'PAGADO', '2023-03-28'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 10.32, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 21.04, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 10.52, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 10.52, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 21.43, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 10.71, 'PAGADO', '2025-03-02'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 10.71, 'PAGADO', '2025-08-10'
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    1874258, 'PACCO', 'FLORES', 'RENAN', '1975-06-17',
    'ASOCIACION PRO VIVIENDA EL PORVENIR II ETAPA AZIRUNI SALCEDO mz. B lt. 07', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.98420645933332 -15.876028470460048)'),
    ST_SetSRID(ST_MakePoint(-69.98420645933332, -15.876028470460048), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AZIRUNI II-017', 'URBANO', 'VIVIENDA',
    182.7, 86.94, 15883.94
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 31.77, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 15.88, 'PAGADO', '2021-03-18'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 15.88, 'PAGADO', '2021-08-11'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 32.4, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 16.2, 'PAGADO', '2022-03-15'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 16.2, 'PAGADO', '2022-08-23'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 33.04, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 16.52, 'PAGADO', '2023-03-26'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 16.52, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 33.68, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 16.84, 'PAGADO', '2024-03-25'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 16.84, 'PAGADO', '2024-08-12'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 34.31, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 17.16, 'PAGADO', '2025-03-08'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 17.16, 'PENDIENTE', NULL
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    2262489, 'MERCADO', 'DE AGUILAR', 'PILAR SOFIA', '1956-05-01',
    'AZIRUNI SALCEDO etapa 2 mz. I lt. 17', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.98465243651046 -15.872686698302411)'),
    ST_SetSRID(ST_MakePoint(-69.98465243651046, -15.872686698302411), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AZIRUNI II-018', 'URBANO', 'VIVIENDA',
    204.19, 80.44, 16425.04
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 32.85, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 16.43, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 16.43, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 33.51, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 16.75, 'PAGADO', '2022-03-12'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 16.75, 'PAGADO', '2022-08-07'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 34.17, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 17.09, 'PAGADO', '2023-03-01'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 17.09, 'PAGADO', '2023-08-27'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 34.82, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 17.41, 'PAGADO', '2024-03-21'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 17.41, 'PAGADO', '2024-08-12'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 35.48, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 17.74, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 17.74, 'MOROSO', NULL
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    2387741, 'CASTRO', 'MIRANDA', 'DAVID ROLANDO', '1952-04-19',
    'URB. AZIRUNI II ETAPA MZ.F LT.20 SALCEDO', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.9849585029955 -15.872614608126506)'),
    ST_SetSRID(ST_MakePoint(-69.9849585029955, -15.872614608126506), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AZIRUNI II-019', 'URBANO', 'VIVIENDA',
    235.0, 86.14, 20242.9
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 40.49, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 20.25, 'PAGADO', '2021-03-21'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 20.25, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 41.29, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 20.64, 'PAGADO', '2022-03-24'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 20.64, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 42.11, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 21.05, 'PAGADO', '2023-03-13'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 21.05, 'PAGADO', '2023-08-04'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 42.92, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 21.46, 'PAGADO', '2024-03-21'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 21.46, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 43.72, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 21.86, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 21.86, 'MOROSO', NULL
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    29292360, 'COILA', 'AÑASCO', 'LEONARDA ELIANA', '1959-10-09',
    'AZIRUNI SALCEDO etapa II mz. I lt. 21', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.9827495905455 -15.872522792588509)'),
    ST_SetSRID(ST_MakePoint(-69.9827495905455, -15.872522792588509), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AZIRUNI II-020', 'URBANO', 'COMERCIO',
    179.26, 84.99, 15235.31
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 30.47, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 15.23, 'PAGADO', '2021-03-26'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 15.23, 'PAGADO', '2021-08-07'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 31.08, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 15.54, 'PAGADO', '2022-03-03'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 15.54, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 31.69, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 15.85, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 15.85, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 32.3, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 16.15, 'PAGADO', '2024-03-25'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 16.15, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 32.91, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 16.45, 'PAGADO', '2025-03-12'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 16.45, 'PENDIENTE', NULL
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    40344042, 'CARRIZALES', 'GARABITO', 'GLORIA FABIOLA', '1979-11-25',
    'AZIRUNI SALCEDO etapa II mz. C lt. 20', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.98307945956921 -15.872443431922337)'),
    ST_SetSRID(ST_MakePoint(-69.98307945956921, -15.872443431922337), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AZIRUNI II-021', 'URBANO', 'VIVIENDA',
    245.64, 89.06, 21876.7
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 43.75, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 21.88, 'PAGADO', '2021-03-27'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 21.88, 'PAGADO', '2021-08-12'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 44.63, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 22.32, 'PAGADO', '2022-03-18'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 22.32, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 45.5, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 22.75, 'PAGADO', '2023-03-28'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 22.75, 'PAGADO', '2023-08-06'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 46.38, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 23.19, 'PAGADO', '2024-03-07'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 23.19, 'PAGADO', '2024-08-26'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 47.25, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 23.62, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 23.62, 'MOROSO', NULL
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    42844213, 'MELO', 'ESCARCENA', 'XENNIA YORMARA', '1984-11-30',
    'URB. AZIRUNI MZ-K L-7 II (SALCEDO)', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.98868909479629 -15.873938520378886)'),
    ST_SetSRID(ST_MakePoint(-69.98868909479629, -15.873938520378886), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AZIRUNI II-027', 'URBANO', 'VIVIENDA',
    210.17, 88.24, 18545.4
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 37.09, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 18.55, 'PAGADO', '2021-03-08'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 18.55, 'PAGADO', '2021-08-27'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 37.83, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 18.91, 'PAGADO', '2022-03-18'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 18.91, 'PAGADO', '2022-08-26'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 38.57, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 19.29, 'PAGADO', '2023-03-05'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 19.29, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 39.31, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 19.66, 'PAGADO', '2024-03-23'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 19.66, 'PAGADO', '2024-08-23'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 40.06, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 20.03, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 20.03, 'MOROSO', NULL
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    43625123, 'PRADO', 'UMPIRI', 'LUIS ARMANDO', '1983-08-01',
    'URB.AZIRUNI J-32 2 E SALCEDO', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.98335795935212 -15.87317015829844)'),
    ST_SetSRID(ST_MakePoint(-69.98335795935212, -15.87317015829844), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AZIRUNI II-030', 'URBANO', 'VIVIENDA',
    263.74, 88.3, 23288.24
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 46.58, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 23.29, 'PAGADO', '2021-03-27'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 23.29, 'PAGADO', '2021-08-14'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 47.51, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 23.75, 'PAGADO', '2022-03-17'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 23.75, 'PAGADO', '2022-08-03'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 48.44, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 24.22, 'PAGADO', '2023-03-03'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 24.22, 'PAGADO', '2023-08-01'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 49.37, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 24.68, 'PAGADO', '2024-03-04'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 24.68, 'PAGADO', '2024-08-27'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 50.3, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 25.15, 'PAGADO', '2025-03-13'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 25.15, 'PAGADO', '2025-08-18'
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    44000826, 'LUQUE', 'MACHICAO', 'LIN FREINEY', '1986-10-14',
    'AZIRUNI SALCEDO etapa 2 mz. C lt. 50', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.9843001109802 -15.871449280485765)'),
    ST_SetSRID(ST_MakePoint(-69.9843001109802, -15.871449280485765), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AZIRUNI II-031', 'URBANO', 'VIVIENDA',
    169.69, 83.22, 14121.6
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 28.24, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 14.12, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 14.12, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 28.81, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 14.4, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 14.4, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 29.37, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 14.69, 'PAGADO', '2023-03-07'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 14.69, 'PAGADO', '2023-08-07'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 29.94, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 14.97, 'PAGADO', '2024-03-05'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 14.97, 'PAGADO', '2024-08-18'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 30.5, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 15.25, 'PAGADO', '2025-03-05'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 15.25, 'PENDIENTE', NULL
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    44148114, 'CHURA', 'LAURA', 'YESICA', '1987-03-01',
    'URB.AZIRUNI E-09 II ETAPA. SALCEDO', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.98401444097796 -15.874249997332086)'),
    ST_SetSRID(ST_MakePoint(-69.98401444097796, -15.874249997332086), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AZIRUNI II-032', 'URBANO', 'VIVIENDA',
    136.42, 82.32, 11230.09
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 22.46, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 11.23, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 11.23, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 22.91, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 11.46, 'PAGADO', '2022-03-04'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 11.46, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 23.36, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 11.68, 'PAGADO', '2023-03-26'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 11.68, 'PAGADO', '2023-08-10'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 23.81, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 11.9, 'PAGADO', '2024-03-07'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 11.9, 'PAGADO', '2024-08-04'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 24.26, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 12.13, 'PAGADO', '2025-03-06'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 12.13, 'PAGADO', '2025-08-18'
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    44188860, 'ASCUE', 'RAMOS', 'HELARD GEOVANNY', '1986-09-12',
    'URB.AZIRUNI A- 32 2 ETAPA SALCEDO', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.98283008065368 -15.87024348534802)'),
    ST_SetSRID(ST_MakePoint(-69.98283008065368, -15.87024348534802), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AZIRUNI II-033', 'URBANO', 'VIVIENDA',
    137.22, 76.69, 10523.4
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 21.05, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 10.53, 'PAGADO', '2021-03-08'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 10.53, 'PAGADO', '2021-08-12'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 21.47, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 10.73, 'PAGADO', '2022-03-14'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 10.73, 'PAGADO', '2022-08-27'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 21.89, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 10.95, 'PAGADO', '2023-03-25'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 10.95, 'PAGADO', '2023-08-21'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 22.31, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 11.15, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 11.15, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 22.73, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 11.37, 'PAGADO', '2025-03-24'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 11.37, 'PAGADO', '2025-08-05'
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    44994234, 'LIMACHI', 'MAMANI', 'MARINA NERY', '1987-03-03',
    'URB.AZIRUNI C-39 II ETAPA SALCEDO', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.98443990978154 -15.875063531198132)'),
    ST_SetSRID(ST_MakePoint(-69.98443990978154, -15.875063531198132), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AZIRUNI II-034', 'URBANO', 'VIVIENDA',
    166.24, 76.55, 12725.67
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 25.45, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 12.72, 'PAGADO', '2021-03-18'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 12.72, 'PAGADO', '2021-08-03'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 25.96, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 12.98, 'PAGADO', '2022-03-17'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 12.98, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 26.47, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 13.23, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 13.23, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 26.98, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 13.49, 'PAGADO', '2024-03-18'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 13.49, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 27.49, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 13.74, 'PAGADO', '2025-03-05'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 13.74, 'PENDIENTE', NULL
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    45034857, 'QUISPE', 'QUISPE', 'LEYDI ANA KARLIN', '1988-05-07',
    'URB.AZIRUNI F-26 II ETAPA SALCEDO', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.98327667726795 -15.871907044226091)'),
    ST_SetSRID(ST_MakePoint(-69.98327667726795, -15.871907044226091), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AZIRUNI II-035', 'URBANO', 'VIVIENDA',
    188.97, 80.1, 15136.5
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 30.27, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 15.13, 'PAGADO', '2021-03-28'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 15.13, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 30.88, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 15.44, 'PAGADO', '2022-03-06'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 15.44, 'PAGADO', '2022-08-18'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 31.48, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 15.74, 'PAGADO', '2023-03-18'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 15.74, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 32.09, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 16.05, 'PAGADO', '2024-03-22'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 16.05, 'PAGADO', '2024-08-19'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 32.7, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 16.35, 'PAGADO', '2025-03-19'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 16.35, 'PAGADO', '2025-08-04'
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    45033141, 'SERPA', 'YUCRA', 'REYNOLD JHONY', '1988-04-30',
    'URB. AZIRUNI I-17 2 ETAPA SALCEDO', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.98467525266945 -15.873709151486276)'),
    ST_SetSRID(ST_MakePoint(-69.98467525266945, -15.873709151486276), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AZIRUNI II-036', 'URBANO', 'VIVIENDA',
    263.16, 78.65, 20697.53
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 41.4, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 20.7, 'PAGADO', '2021-03-26'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 20.7, 'PAGADO', '2021-08-22'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 42.22, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 21.11, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 21.11, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 43.05, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 21.52, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 21.52, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 43.88, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 21.94, 'PAGADO', '2024-03-21'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 21.94, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 44.71, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 22.36, 'PAGADO', '2025-03-14'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 22.36, 'PAGADO', '2025-08-03'
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    45223316, 'COTRADO', 'LUPO', 'HUGO JHONATAN', '1988-02-02',
    'URB.AZIRUNI H-10 II ETAPA SALCEDO', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.98700917303573 -15.874708497372271)'),
    ST_SetSRID(ST_MakePoint(-69.98700917303573, -15.874708497372271), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AZIRUNI II-037', 'URBANO', 'COMERCIO',
    174.28, 79.82, 13911.03
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 27.82, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 13.91, 'PAGADO', '2021-03-04'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 13.91, 'PAGADO', '2021-08-13'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 28.38, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 14.19, 'PAGADO', '2022-03-01'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 14.19, 'PAGADO', '2022-08-28'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 28.93, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 14.46, 'PAGADO', '2023-03-26'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 14.46, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 29.49, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 14.74, 'PAGADO', '2024-03-25'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 14.74, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 30.05, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 15.03, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 15.03, 'MOROSO', NULL
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    45336299, 'JAHUIRA', 'MAMANI', 'LUZ MARINA', '1988-10-06',
    'URB. AZIRUNI II ETAPA MZ C LT 15 SALCEDO', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.9861495100033 -15.8761355124543)'),
    ST_SetSRID(ST_MakePoint(-69.9861495100033, -15.8761355124543), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AZIRUNI II-038', 'URBANO', 'COMERCIO',
    221.8, 77.45, 17178.41
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 34.36, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 17.18, 'PAGADO', '2021-03-24'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 17.18, 'PAGADO', '2021-08-08'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 35.04, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 17.52, 'PAGADO', '2022-03-13'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 17.52, 'PAGADO', '2022-08-13'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 35.73, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 17.86, 'PAGADO', '2023-03-18'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 17.86, 'PAGADO', '2023-08-12'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 36.42, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 18.21, 'PAGADO', '2024-03-23'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 18.21, 'PAGADO', '2024-08-15'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 37.11, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 18.55, 'PAGADO', '2025-03-03'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 18.55, 'PAGADO', '2025-08-12'
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    45563600, 'MELO', 'PALOMINO', 'CAROL', '1989-01-03',
    'URB. AZIRUNI B-12 2 ETAPA SALCEDO', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.98449094826057 -15.8740605677389)'),
    ST_SetSRID(ST_MakePoint(-69.98449094826057, -15.8740605677389), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AZIRUNI II-039', 'URBANO', 'COMERCIO',
    242.78, 84.34, 20476.07
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 40.95, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 20.48, 'PAGADO', '2021-03-17'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 20.48, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 41.77, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 20.89, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 20.89, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 42.59, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 21.3, 'PAGADO', '2023-03-27'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 21.3, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 43.41, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 21.7, 'PAGADO', '2024-03-16'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 21.7, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 44.23, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 22.11, 'PAGADO', '2025-03-09'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 22.11, 'PAGADO', '2025-08-23'
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    45857239, 'TINTAYA', 'CHOQUEMAMANI', 'ROLY', '1989-06-08',
    'AZIRUNI II ETAPA MZ-I LT-1 SALCEDO', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.98576794760301 -15.87546013267226)'),
    ST_SetSRID(ST_MakePoint(-69.98576794760301, -15.87546013267226), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AZIRUNI II-040', 'URBANO', 'COMERCIO',
    154.16, 89.53, 13801.94
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 27.6, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 13.8, 'PAGADO', '2021-03-28'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 13.8, 'PAGADO', '2021-08-11'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 28.16, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 14.08, 'PAGADO', '2022-03-04'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 14.08, 'PAGADO', '2022-08-22'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 28.71, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 14.36, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 14.36, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 29.26, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 14.63, 'PAGADO', '2024-03-04'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 14.63, 'PAGADO', '2024-08-21'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 29.81, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 14.9, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 14.9, 'MOROSO', NULL
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    47603487, 'QUIÑONES', 'CCAMA', 'EBERTH MAX', '1992-10-14',
    'AZIRUNI SALCEDO etapa 2 mz. B lt. 09', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.98458346120665 -15.875306145529256)'),
    ST_SetSRID(ST_MakePoint(-69.98458346120665, -15.875306145529256), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AZIRUNI II-041', 'URBANO', 'COMERCIO',
    183.28, 86.69, 15888.54
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 31.78, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 15.89, 'PAGADO', '2021-03-08'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 15.89, 'PAGADO', '2021-08-05'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 32.41, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 16.2, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 16.2, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 33.05, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 16.52, 'PAGADO', '2023-03-21'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 16.52, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 33.68, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 16.84, 'PAGADO', '2024-03-16'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 16.84, 'PAGADO', '2024-08-17'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 34.32, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 17.16, 'PAGADO', '2025-03-20'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 17.16, 'PAGADO', '2025-08-06'
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    70188567, 'MIRANDA', 'CHOQUE', 'FRANKLIN', '1997-01-01',
    'URB.AZIRUNI MZ.K LT.2 2DA ETAPA SALCEDO', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.9830640069882 -15.871422032329852)'),
    ST_SetSRID(ST_MakePoint(-69.9830640069882, -15.871422032329852), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AZIRUNI II-043', 'URBANO', 'VIVIENDA',
    123.39, 82.68, 10201.89
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 20.4, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 10.2, 'PAGADO', '2021-03-15'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 10.2, 'PAGADO', '2021-08-15'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 20.81, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 10.4, 'PAGADO', '2022-03-12'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 10.4, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 21.22, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 10.61, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 10.61, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 21.63, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 10.81, 'PAGADO', '2024-03-27'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 10.81, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 22.03, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 11.02, 'PAGADO', '2025-03-21'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 11.02, 'PAGADO', '2025-08-23'
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    70359197, 'MOLINA', 'RAMOS', 'GIANLESKA LORENA', '2000-03-23',
    'URB. AZIRUNI A-32 2 ETAPA SALCEDO', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.98292757001812 -15.87233383083966)'),
    ST_SetSRID(ST_MakePoint(-69.98292757001812, -15.87233383083966), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AZIRUNI II-045', 'URBANO', 'COMERCIO',
    163.85, 82.53, 13522.54
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 27.05, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 13.53, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 13.53, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 27.59, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 13.79, 'PAGADO', '2022-03-14'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 13.79, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 28.13, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 14.06, 'PAGADO', '2023-03-28'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 14.06, 'PAGADO', '2023-08-22'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 28.67, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 14.34, 'PAGADO', '2024-03-20'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 14.34, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 29.21, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 14.61, 'PAGADO', '2025-03-26'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 14.61, 'PAGADO', '2025-08-14'
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    70458542, 'CHATA', 'QUISPE', 'GUIDO GUSTAVO', '1991-03-12',
    'URB. AZIRUNI H-15 2 ETAPA SALCEDO', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.98170122119204 -15.871921970615672)'),
    ST_SetSRID(ST_MakePoint(-69.98170122119204, -15.871921970615672), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AZIRUNI II-046', 'URBANO', 'VIVIENDA',
    238.7, 83.56, 19945.77
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 39.89, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 19.95, 'PAGADO', '2021-03-21'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 19.95, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 40.69, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 20.34, 'PAGADO', '2022-03-14'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 20.34, 'PAGADO', '2022-08-16'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 41.49, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 20.75, 'PAGADO', '2023-03-21'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 20.75, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 42.28, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 21.14, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 21.14, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 43.08, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 21.54, 'PAGADO', '2025-03-12'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 21.54, 'PAGADO', '2025-08-11'
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    74171037, 'CHAMBILLA', 'ACERO', 'FRANZ HASMANI', '1993-11-21',
    'AZIRUNI (SALCEDO) etapa 2 mz. E lt. 05', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.98558660105492 -15.87732391285087)'),
    ST_SetSRID(ST_MakePoint(-69.98558660105492, -15.87732391285087), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AZIRUNI II-047', 'URBANO', 'COMERCIO',
    124.16, 86.17, 10698.87
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 21.4, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 10.7, 'PAGADO', '2021-03-09'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 10.7, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 21.82, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 10.91, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 10.91, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 22.25, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 11.12, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 11.12, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 22.68, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 11.34, 'PAGADO', '2024-03-02'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 11.34, 'PAGADO', '2024-08-24'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 23.11, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 11.55, 'PAGADO', '2025-03-12'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 11.55, 'PAGADO', '2025-08-25'
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    1226630, 'AGUILAR', 'VELASQUEZ', 'PAULINA ADELA', '1964-06-22',
    'AZIRUNI SALCEDO etapa I mz. 13 lt. 15', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.98297145679265 -15.868665643350912)'),
    ST_SetSRID(ST_MakePoint(-69.98297145679265, -15.868665643350912), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AZIRUNI I-001', 'URBANO', 'COMERCIO',
    123.08, 78.91, 9712.24
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 19.42, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 9.71, 'PAGADO', '2021-03-11'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 9.71, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 19.81, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 9.9, 'PAGADO', '2022-03-13'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 9.9, 'PAGADO', '2022-08-27'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 20.2, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 10.1, 'PAGADO', '2023-03-02'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 10.1, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 20.59, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 10.29, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 10.29, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 20.98, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 10.49, 'PAGADO', '2025-03-10'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 10.49, 'PAGADO', '2025-08-14'
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    1212801, 'SALAS', 'CHAMBI', 'BENJAMIN FELIX', '1961-03-31',
    'URB. AZIRUNI I ETAPA MZ-8 L-47 SALCEDO', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.98603637248709 -15.865635780735236)'),
    ST_SetSRID(ST_MakePoint(-69.98603637248709, -15.865635780735236), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AZIRUNI I-002', 'URBANO', 'COMERCIO',
    241.3, 75.82, 18295.37
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 36.59, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 18.3, 'PAGADO', '2021-03-17'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 18.3, 'PAGADO', '2021-08-13'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 37.32, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 18.66, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 18.66, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 38.05, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 19.02, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 19.02, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 38.79, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 19.39, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 19.39, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 39.52, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 19.76, 'PAGADO', '2025-03-02'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 19.76, 'PAGADO', '2025-08-15'
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    1229964, 'MONROY', 'FRANCO', 'FRANCISCA', '1959-06-05',
    'URB.AZIRUNI MZ.17 LT.11 1 ETAPA SALCEDO', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.98650401553985 -15.869671053830311)'),
    ST_SetSRID(ST_MakePoint(-69.98650401553985, -15.869671053830311), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AZIRUNI I-003', 'URBANO', 'VIVIENDA',
    135.02, 77.95, 10524.81
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 21.05, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 10.53, 'PAGADO', '2021-03-19'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 10.53, 'PAGADO', '2021-08-17'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 21.47, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 10.73, 'PAGADO', '2022-03-07'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 10.73, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 21.89, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 10.95, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 10.95, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 22.31, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 11.15, 'PAGADO', '2024-03-19'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 11.15, 'PAGADO', '2024-08-16'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 22.73, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 11.37, 'PAGADO', '2025-03-19'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 11.37, 'PENDIENTE', NULL
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    1229966, 'MERMA', 'FRANCO', 'MARIA MELANIA', '1956-12-31',
    'URB. AZIRUNI I ETAP. MZ-F LT-14 SALCEDO', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.9823931240254 -15.867746359856584)'),
    ST_SetSRID(ST_MakePoint(-69.9823931240254, -15.867746359856584), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AZIRUNI I-004', 'URBANO', 'COMERCIO',
    264.8, 73.22, 19388.66
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 38.78, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 19.39, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 19.39, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 39.55, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 19.77, 'PAGADO', '2022-03-26'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 19.77, 'PAGADO', '2022-08-14'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 40.33, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 20.16, 'PAGADO', '2023-03-15'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 20.16, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 41.1, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 20.55, 'PAGADO', '2024-03-23'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 20.55, 'PAGADO', '2024-08-12'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 41.88, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 20.94, 'PAGADO', '2025-03-25'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 20.94, 'PENDIENTE', NULL
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    1335181, 'CACERES', 'LINO', 'WALKER ALEXANDER', '1951-12-02',
    'URB.AZIRUNI I ETAPA MZ.17 LT.43 SALCEDO', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.98599060206512 -15.86902753089522)'),
    ST_SetSRID(ST_MakePoint(-69.98599060206512, -15.86902753089522), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AZIRUNI I-006', 'URBANO', 'COMERCIO',
    232.32, 74.02, 17196.33
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 34.39, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 17.2, 'PAGADO', '2021-03-23'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 17.2, 'PAGADO', '2021-08-25'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 35.08, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 17.54, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 17.54, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 35.77, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 17.89, 'PAGADO', '2023-03-16'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 17.89, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 36.46, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 18.23, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 18.23, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 37.14, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 18.57, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 18.57, 'MOROSO', NULL
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    1220881, 'NIEVES', 'SALAS', 'TULA', '1955-04-18',
    'AZIRUNI - SALCEDO etapa I mz. 19 lt. 41', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.98693545691191 -15.865558986427423)'),
    ST_SetSRID(ST_MakePoint(-69.98693545691191, -15.865558986427423), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AZIRUNI I-007', 'URBANO', 'VIVIENDA',
    143.02, 71.2, 10183.02
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 20.37, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 10.19, 'PAGADO', '2021-03-11'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 10.19, 'PAGADO', '2021-08-25'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 20.77, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 10.38, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 10.38, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 21.18, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 10.59, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 10.59, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 21.59, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 10.79, 'PAGADO', '2024-03-03'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 10.79, 'PAGADO', '2024-08-14'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 22.0, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 11.0, 'PAGADO', '2025-03-26'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 11.0, 'PENDIENTE', NULL
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    1202982, 'LLANQUE', 'CHANA', 'ROSAS ABELARDO', '1964-06-26',
    'URB.AZIRUNI 08-21 I ETAPA SALCEDO', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.98733985447652 -15.869845528050725)'),
    ST_SetSRID(ST_MakePoint(-69.98733985447652, -15.869845528050725), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AZIRUNI I-008', 'URBANO', 'COMERCIO',
    172.2, 79.63, 13712.29
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 27.42, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 13.71, 'PAGADO', '2021-03-17'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 13.71, 'PAGADO', '2021-08-28'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 27.97, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 13.98, 'PAGADO', '2022-03-16'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 13.98, 'PAGADO', '2022-08-07'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 28.52, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 14.26, 'PAGADO', '2023-03-14'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 14.26, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 29.07, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 14.54, 'PAGADO', '2024-03-10'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 14.54, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 29.62, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 14.81, 'PAGADO', '2025-03-01'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 14.81, 'PAGADO', '2025-08-18'
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    1322073, 'HUANCA', 'SERRUTO', 'MARIA DEL CARMEN', '1974-06-29',
    'URB. AZIRUNI I ETAPA MZ.18 L-23 SALCEDO', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.98576607916694 -15.866244695257166)'),
    ST_SetSRID(ST_MakePoint(-69.98576607916694, -15.866244695257166), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AZIRUNI I-009', 'URBANO', 'COMERCIO',
    185.6, 78.78, 14621.57
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 29.24, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 14.62, 'PAGADO', '2021-03-19'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 14.62, 'PAGADO', '2021-08-21'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 29.83, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 14.91, 'PAGADO', '2022-03-05'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 14.91, 'PAGADO', '2022-08-25'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 30.41, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 15.21, 'PAGADO', '2023-03-02'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 15.21, 'PAGADO', '2023-08-07'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 31.0, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 15.5, 'PAGADO', '2024-03-28'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 15.5, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 31.58, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 15.79, 'PAGADO', '2025-03-12'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 15.79, 'PAGADO', '2025-08-18'
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    1225106, 'AQUINO', 'MAMANI', 'PAZ FELICIANA', '1951-01-24',
    'URB. AZIRUNI 17-21 SALCEDO I ETAPA', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.98771805953247 -15.869700454586871)'),
    ST_SetSRID(ST_MakePoint(-69.98771805953247, -15.869700454586871), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AZIRUNI I-010', 'URBANO', 'COMERCIO',
    290.08, 72.4, 21001.79
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 42.0, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 21.0, 'PAGADO', '2021-03-28'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 21.0, 'PAGADO', '2021-08-24'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 42.84, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 21.42, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 21.42, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 43.69, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 21.84, 'PAGADO', '2023-03-21'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 21.84, 'PAGADO', '2023-08-18'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 44.52, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 22.26, 'PAGADO', '2024-03-17'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 22.26, 'PAGADO', '2024-08-14'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 45.36, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 22.68, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 22.68, 'MOROSO', NULL
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    1321198, 'MONTUFFAR', 'MALAGA', 'ACELA LIBERTAD', '1965-03-06',
    'URB.AZIRUNI 09-32 I ETAPA SALCEDO', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.98556242812009 -15.86597617771913)'),
    ST_SetSRID(ST_MakePoint(-69.98556242812009, -15.86597617771913), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AZIRUNI I-015', 'URBANO', 'COMERCIO',
    284.66, 73.95, 21050.61
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 42.1, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 21.05, 'PAGADO', '2021-03-02'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 21.05, 'PAGADO', '2021-08-21'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 42.94, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 21.47, 'PAGADO', '2022-03-12'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 21.47, 'PAGADO', '2022-08-20'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 43.79, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 21.89, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 21.89, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 44.63, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 22.32, 'PAGADO', '2024-03-10'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 22.32, 'PAGADO', '2024-08-21'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 45.47, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 22.73, 'PAGADO', '2025-03-14'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 22.73, 'PAGADO', '2025-08-08'
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    1325393, 'ZAPANA', 'ALANQUIA', 'JOSEFINA', '1965-08-24',
    'AZIRUNI MZ-7 L-19 I ETAPA SALCEDO', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.98577562147786 -15.868485180514336)'),
    ST_SetSRID(ST_MakePoint(-69.98577562147786, -15.868485180514336), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AZIRUNI I-018', 'URBANO', 'VIVIENDA',
    166.4, 77.46, 12889.34
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 25.78, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 12.89, 'PAGADO', '2021-03-15'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 12.89, 'PAGADO', '2021-08-22'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 26.29, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 13.14, 'PAGADO', '2022-03-23'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 13.14, 'PAGADO', '2022-08-17'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 26.81, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 13.4, 'PAGADO', '2023-03-18'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 13.4, 'PAGADO', '2023-08-25'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 27.33, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 13.66, 'PAGADO', '2024-03-19'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 13.66, 'PAGADO', '2024-08-20'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 27.84, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 13.92, 'PAGADO', '2025-03-19'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 13.92, 'PENDIENTE', NULL
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    1324760, 'PACHECO', 'PEÑARANDA', 'PATRICIA', '1974-05-20',
    'AZIRUNI I ETAPA MZ.18 LT.30 SALCEDO', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.98596205014277 -15.868283818700116)'),
    ST_SetSRID(ST_MakePoint(-69.98596205014277, -15.868283818700116), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AZIRUNI I-019', 'URBANO', 'VIVIENDA',
    192.33, 78.9, 15174.84
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 30.35, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 15.18, 'PAGADO', '2021-03-15'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 15.18, 'PAGADO', '2021-08-22'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 30.96, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 15.48, 'PAGADO', '2022-03-16'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 15.48, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 31.57, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 15.79, 'PAGADO', '2023-03-11'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 15.79, 'PAGADO', '2023-08-22'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 32.17, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 16.09, 'PAGADO', '2024-03-20'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 16.09, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 32.78, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 16.39, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 16.39, 'MOROSO', NULL
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    1324962, 'CATARI', 'CORI', 'VIRGINIA', '1971-09-28',
    'URB.AZIRUNI I ETAPA MZ.15 LT.01 SALCEDO', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.9865297234838 -15.870695714411177)'),
    ST_SetSRID(ST_MakePoint(-69.9865297234838, -15.870695714411177), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AZIRUNI I-020', 'URBANO', 'VIVIENDA',
    156.92, 73.84, 11586.97
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 23.17, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 11.59, 'PAGADO', '2021-03-18'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 11.59, 'PAGADO', '2021-08-20'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 23.64, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 11.82, 'PAGADO', '2022-03-05'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 11.82, 'PAGADO', '2022-08-21'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 24.1, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 12.05, 'PAGADO', '2023-03-02'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 12.05, 'PAGADO', '2023-08-23'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 24.56, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 12.28, 'PAGADO', '2024-03-08'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 12.28, 'PAGADO', '2024-08-25'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 25.03, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 12.52, 'PAGADO', '2025-03-09'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 12.52, 'PAGADO', '2025-08-24'
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    1325644, 'CUNO', 'ARPASI', 'WILLIAM MANUEL', '1975-12-24',
    'URB. AZIRUNI I ETAPA S/N SALCEDO', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.98360928532122 -15.867208603434356)'),
    ST_SetSRID(ST_MakePoint(-69.98360928532122, -15.867208603434356), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AZIRUNI I-022', 'URBANO', 'VIVIENDA',
    169.54, 77.05, 13063.06
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 26.13, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 13.06, 'PAGADO', '2021-03-04'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 13.06, 'PAGADO', '2021-08-11'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 26.65, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 13.32, 'PAGADO', '2022-03-11'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 13.32, 'PAGADO', '2022-08-12'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 27.17, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 13.59, 'PAGADO', '2023-03-24'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 13.59, 'PAGADO', '2023-08-20'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 27.69, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 13.85, 'PAGADO', '2024-03-25'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 13.85, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 28.21, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 14.11, 'PAGADO', '2025-03-11'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 14.11, 'PAGADO', '2025-08-15'
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    1311489, 'PUMAQUISPE', 'QUISPE', 'LIDIA', '1970-08-03',
    'AZIRUNI SALCEDO etapa I mz. 15 lt. 08', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.9841401420549 -15.870142878388403)'),
    ST_SetSRID(ST_MakePoint(-69.9841401420549, -15.870142878388403), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AZIRUNI I-024', 'URBANO', 'VIVIENDA',
    231.13, 78.17, 18067.43
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 36.13, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 18.07, 'PAGADO', '2021-03-03'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 18.07, 'PAGADO', '2021-08-26'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 36.86, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 18.43, 'PAGADO', '2022-03-25'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 18.43, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 37.58, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 18.79, 'PAGADO', '2023-03-02'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 18.79, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 38.3, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 19.15, 'PAGADO', '2024-03-13'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 19.15, 'PAGADO', '2024-08-16'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 39.02, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 19.51, 'PAGADO', '2025-03-11'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 19.51, 'PAGADO', '2025-08-14'
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    1300693, 'MAMANI', 'CANQUI', 'ELVIRA', '1968-10-29',
    'URB. AZIRUNI 16-06 1 E SALCEDO', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.98591897145553 -15.871693979609615)'),
    ST_SetSRID(ST_MakePoint(-69.98591897145553, -15.871693979609615), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AZIRUNI I-025', 'URBANO', 'COMERCIO',
    172.75, 77.13, 13324.21
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 26.65, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 13.32, 'PAGADO', '2021-03-10'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 13.32, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 27.18, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 13.59, 'PAGADO', '2022-03-27'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 13.59, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 27.72, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 13.86, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 13.86, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 28.25, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 14.12, 'PAGADO', '2024-03-25'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 14.12, 'PAGADO', '2024-08-14'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 28.78, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 14.39, 'PAGADO', '2025-03-08'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 14.39, 'PAGADO', '2025-08-07'
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    1285907, 'MENESES', 'VILLALTA', 'APOLINAR TEOFILO', '1958-01-08',
    'URB. AZIRUNI I ETAPA MZ-09 L-27 SALCEDO', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.98634000941728 -15.867674268373758)'),
    ST_SetSRID(ST_MakePoint(-69.98634000941728, -15.867674268373758), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AZIRUNI I-026', 'URBANO', 'COMERCIO',
    262.2, 74.56, 19549.63
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 39.1, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 19.55, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 19.55, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 39.88, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 19.94, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 19.94, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 40.66, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 20.33, 'PAGADO', '2023-03-17'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 20.33, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 41.44, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 20.72, 'PAGADO', '2024-03-07'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 20.72, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 42.22, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 21.11, 'PAGADO', '2025-03-19'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 21.11, 'PAGADO', '2025-08-04'
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    1315334, 'CUTIMBO', 'ORTEGA', 'GLADYS LOURDES', '1972-02-06',
    'URB. AZIRUNI I ETAPA MZ-14 L-19 SALCEDO', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.9840773580195 -15.866546154690337)'),
    ST_SetSRID(ST_MakePoint(-69.9840773580195, -15.866546154690337), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AZIRUNI I-028', 'URBANO', 'VIVIENDA',
    197.24, 72.37, 14274.26
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 28.55, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 14.28, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 14.28, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 29.12, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 14.56, 'PAGADO', '2022-03-20'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 14.56, 'PAGADO', '2022-08-13'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 29.69, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 14.85, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 14.85, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 30.26, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 15.13, 'PAGADO', '2024-03-14'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 15.13, 'PAGADO', '2024-08-13'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 30.83, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 15.41, 'PAGADO', '2025-03-19'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 15.41, 'PENDIENTE', NULL
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    1317827, 'CHUQUIMIA', 'CARRASCO', 'MARIA DORIS', '1972-11-02',
    'URB.AZIRUNI I ETAPA MZ-20 L- 45 SALCEDO', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.98702296815453 -15.865988113573804)'),
    ST_SetSRID(ST_MakePoint(-69.98702296815453, -15.865988113573804), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AZIRUNI I-030', 'URBANO', 'COMERCIO',
    291.64, 73.96, 21569.69
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 43.14, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 21.57, 'PAGADO', '2021-03-26'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 21.57, 'PAGADO', '2021-08-09'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 44.0, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 22.0, 'PAGADO', '2022-03-03'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 22.0, 'PAGADO', '2022-08-10'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 44.87, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 22.43, 'PAGADO', '2023-03-11'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 22.43, 'PAGADO', '2023-08-23'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 45.73, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 22.86, 'PAGADO', '2024-03-18'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 22.86, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 46.59, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 23.3, 'PAGADO', '2025-03-10'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 23.3, 'PAGADO', '2025-08-17'
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    1504871, 'GUTIERREZ', 'LARICO', 'TIMOTEO', '1962-05-20',
    'URB. AZIRUNI MZ.8 LT.54 I ETAPA SALCEDO', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.98575252202725 -15.866631625870136)'),
    ST_SetSRID(ST_MakePoint(-69.98575252202725, -15.866631625870136), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AZIRUNI I-031', 'URBANO', 'COMERCIO',
    247.1, 76.22, 18833.96
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 37.67, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 18.84, 'PAGADO', '2021-03-19'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 18.84, 'PAGADO', '2021-08-11'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 38.42, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 19.21, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 19.21, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 39.18, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 19.59, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 19.59, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 39.93, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 19.96, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 19.96, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 40.68, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 20.34, 'PAGADO', '2025-03-07'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 20.34, 'PAGADO', '2025-08-24'
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    1314771, 'GEMIO', 'QUEA', 'VECINTINA', '1963-09-27',
    'URB. AZIRUNI I ETAPA MZ-18 L-25 SALCEDO', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.9848928340443 -15.869198403793602)'),
    ST_SetSRID(ST_MakePoint(-69.9848928340443, -15.869198403793602), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AZIRUNI I-032', 'URBANO', 'VIVIENDA',
    180.56, 73.14, 13206.16
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 26.41, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 13.21, 'PAGADO', '2021-03-05'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 13.21, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 26.94, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 13.47, 'PAGADO', '2022-03-27'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 13.47, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 27.47, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 13.73, 'PAGADO', '2023-03-19'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 13.73, 'PAGADO', '2023-08-16'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 28.0, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 14.0, 'PAGADO', '2024-03-25'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 14.0, 'PAGADO', '2024-08-09'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 28.52, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 14.26, 'PAGADO', '2025-03-09'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 14.26, 'PAGADO', '2025-08-02'
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    1332054, 'CORONADO', 'ALAMO', 'WALTER GUILLERMO', '1960-10-02',
    'URB. AZIRUNI I ETAPA MZ-Z LT-11SALCEDO', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.98638620515078 -15.870349984096428)'),
    ST_SetSRID(ST_MakePoint(-69.98638620515078, -15.870349984096428), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AZIRUNI I-033', 'URBANO', 'COMERCIO',
    230.3, 79.52, 18313.46
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 36.63, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 18.32, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 18.32, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 37.36, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 18.68, 'PAGADO', '2022-03-04'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 18.68, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 38.09, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 19.05, 'PAGADO', '2023-03-02'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 19.05, 'PAGADO', '2023-08-21'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 38.82, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 19.41, 'PAGADO', '2024-03-02'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 19.41, 'PAGADO', '2024-08-14'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 39.56, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 19.78, 'PAGADO', '2025-03-03'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 19.78, 'PAGADO', '2025-08-16'
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    1768614, 'JILACOPA', 'VDA DE VELASCO', 'GENARA', '1956-03-01',
    'APV CHACAPAMPA MZ-I LT-20 AZIRUNI-SALCEDO', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.98525787547659 -15.866858608240625)'),
    ST_SetSRID(ST_MakePoint(-69.98525787547659, -15.866858608240625), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AZIRUNI I-035', 'URBANO', 'COMERCIO',
    289.99, 79.09, 22935.31
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 45.87, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 22.93, 'PAGADO', '2021-03-12'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 22.93, 'PAGADO', '2021-08-01'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 46.79, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 23.39, 'PAGADO', '2022-03-15'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 23.39, 'PAGADO', '2022-08-17'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 47.7, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 23.85, 'PAGADO', '2023-03-15'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 23.85, 'PAGADO', '2023-08-23'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 48.63, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 24.32, 'PAGADO', '2024-03-16'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 24.32, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 49.54, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 24.77, 'PAGADO', '2025-03-27'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 24.77, 'PENDIENTE', NULL
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    2370180, 'PUMA', 'MUCHICA', 'PILAR', '1961-03-25',
    'URB. AZIRUNI MZ-18 LT-46 I ETAPA SALCEDO', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.98708327851185 -15.872154793014897)'),
    ST_SetSRID(ST_MakePoint(-69.98708327851185, -15.872154793014897), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AZIRUNI I-036', 'URBANO', 'COMERCIO',
    201.71, 77.57, 15646.64
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 31.29, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 15.64, 'PAGADO', '2021-03-01'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 15.64, 'PAGADO', '2021-08-24'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 31.92, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 15.96, 'PAGADO', '2022-03-22'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 15.96, 'PAGADO', '2022-08-03'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 32.54, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 16.27, 'PAGADO', '2023-03-03'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 16.27, 'PAGADO', '2023-08-01'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 33.17, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 16.59, 'PAGADO', '2024-03-15'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 16.59, 'PAGADO', '2024-08-28'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 33.8, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 16.9, 'PAGADO', '2025-03-07'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 16.9, 'PAGADO', '2025-08-12'
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    9576153, 'TELLO', 'FARFAN', 'VICTORIA', '1969-09-14',
    'AZIRUNI SALCEDO etapa 1 mz. 19 lt. 04', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.98300461677269 -15.8681847229762)'),
    ST_SetSRID(ST_MakePoint(-69.98300461677269, -15.8681847229762), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AZIRUNI I-037', 'URBANO', 'VIVIENDA',
    141.12, 79.85, 11268.43
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 22.54, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 11.27, 'PAGADO', '2021-03-06'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 11.27, 'PAGADO', '2021-08-24'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 22.99, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 11.49, 'PAGADO', '2022-03-22'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 11.49, 'PAGADO', '2022-08-01'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 23.44, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 11.72, 'PAGADO', '2023-03-26'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 11.72, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 23.89, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 11.95, 'PAGADO', '2024-03-24'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 11.95, 'PAGADO', '2024-08-27'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 24.34, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 12.17, 'PAGADO', '2025-03-16'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 12.17, 'PENDIENTE', NULL
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    29423797, 'CUPI', 'QUISPE', 'MICHAEL AGAPITO', '1969-09-20',
    'URB. AZIRUNI 08-04 1 ETAPA SALCEDO', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.98583633691777 -15.866028944622808)'),
    ST_SetSRID(ST_MakePoint(-69.98583633691777, -15.866028944622808), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AZIRUNI I-040', 'URBANO', 'COMERCIO',
    147.13, 73.43, 10803.76
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 21.61, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 10.8, 'PAGADO', '2021-03-21'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 10.8, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 22.04, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 11.02, 'PAGADO', '2022-03-19'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 11.02, 'PAGADO', '2022-08-04'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 22.47, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 11.23, 'PAGADO', '2023-03-23'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 11.23, 'PAGADO', '2023-08-28'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 22.91, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 11.46, 'PAGADO', '2024-03-22'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 11.46, 'PAGADO', '2024-08-02'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 23.33, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 11.66, 'PAGADO', '2025-03-26'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 11.66, 'PENDIENTE', NULL
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    40584288, 'HUANCA', 'COAPAZA', 'WALTER RAMON', '1977-02-05',
    'URB. AZIRUNI I ETAPA MZ.08 LT.02 SALCEDO', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.98845631049345 -15.867506550439442)'),
    ST_SetSRID(ST_MakePoint(-69.98845631049345, -15.867506550439442), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AZIRUNI I-042', 'URBANO', 'VIVIENDA',
    270.56, 74.97, 20283.88
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 40.57, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 20.29, 'PAGADO', '2021-03-13'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 20.29, 'PAGADO', '2021-08-23'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 41.38, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 20.69, 'PAGADO', '2022-03-03'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 20.69, 'PAGADO', '2022-08-15'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 42.19, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 21.09, 'PAGADO', '2023-03-12'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 21.09, 'PAGADO', '2023-08-24'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 43.0, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 21.5, 'PAGADO', '2024-03-10'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 21.5, 'PAGADO', '2024-08-09'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 43.81, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 21.91, 'PAGADO', '2025-03-09'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 21.91, 'PAGADO', '2025-08-01'
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    40951992, 'YUNGA', 'ZAVALAGA', 'MARIA PAULA', '1981-06-18',
    'SALCEDO 3RA.ETAPA AZIRUNI MZ.1 LT.6', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.98411436453901 -15.869735941461949)'),
    ST_SetSRID(ST_MakePoint(-69.98411436453901, -15.869735941461949), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AZIRUNI I-043', 'URBANO', 'VIVIENDA',
    152.22, 73.75, 11226.23
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 22.45, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 11.22, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 11.22, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 22.9, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 11.45, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 11.45, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 23.35, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 11.68, 'PAGADO', '2023-03-15'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 11.68, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 23.8, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 11.9, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 11.9, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 24.25, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 12.12, 'PAGADO', '2025-03-01'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 12.12, 'PAGADO', '2025-08-07'
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    43379268, 'PICHA', 'VALDIVIA', 'NATANAEL ABRAN', '1971-02-10',
    'URB. AZIRUNI MZ-10 LT-14 I ETAPA SALCEDO', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.98693703566082 -15.86794082938401)'),
    ST_SetSRID(ST_MakePoint(-69.98693703566082, -15.86794082938401), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AZIRUNI I-046', 'URBANO', 'VIVIENDA',
    197.66, 75.11, 14846.24
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 29.69, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 14.85, 'PAGADO', '2021-03-09'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 14.85, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 30.29, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 15.14, 'PAGADO', '2022-03-11'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 15.14, 'PAGADO', '2022-08-16'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 30.88, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 15.44, 'PAGADO', '2023-03-05'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 15.44, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 31.48, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 15.74, 'PAGADO', '2024-03-13'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 15.74, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 32.07, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 16.04, 'PAGADO', '2025-03-18'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 16.04, 'PAGADO', '2025-08-04'
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    43596782, 'RODRIGUEZ', 'LLANOS', 'YENNY VERONICA', '1980-07-10',
    'URB. AZIRUNI MZ-19 LT-17 I ETAPA SALCEDO', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.9875749662011 -15.871425167682164)'),
    ST_SetSRID(ST_MakePoint(-69.9875749662011, -15.871425167682164), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AZIRUNI I-047', 'URBANO', 'VIVIENDA',
    208.83, 72.32, 15102.59
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 30.21, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 15.11, 'PAGADO', '2021-03-23'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 15.11, 'PAGADO', '2021-08-23'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 30.81, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 15.4, 'PAGADO', '2022-03-21'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 15.4, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 31.41, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 15.71, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 15.71, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 32.02, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 16.01, 'PAGADO', '2024-03-08'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 16.01, 'PAGADO', '2024-08-21'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 32.62, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 16.31, 'PAGADO', '2025-03-07'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 16.31, 'PENDIENTE', NULL
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    45013672, 'QUISPE', 'CONDORI', 'GROBER', '1988-04-21',
    'URB. AZIRUNI 16-16 I ETAPA SALCEDO', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.98380960403055 -15.870406349732573)'),
    ST_SetSRID(ST_MakePoint(-69.98380960403055, -15.870406349732573), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AZIRUNI I-052', 'URBANO', 'VIVIENDA',
    174.52, 74.85, 13062.82
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 26.13, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 13.06, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 13.06, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 26.65, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 13.32, 'PAGADO', '2022-03-09'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 13.32, 'PAGADO', '2022-08-14'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 27.17, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 13.59, 'PAGADO', '2023-03-26'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 13.59, 'PAGADO', '2023-08-27'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 27.69, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 13.85, 'PAGADO', '2024-03-22'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 13.85, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 28.22, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 14.11, 'PAGADO', '2025-03-06'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 14.11, 'PENDIENTE', NULL
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    45686137, 'PARI', 'ATAMARI', 'ELIANA JANETH', '1989-01-15',
    'AZIRUNI SALCEDO etapa I mz. 18 lt. 26', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.98722018588435 -15.867355223085212)'),
    ST_SetSRID(ST_MakePoint(-69.98722018588435, -15.867355223085212), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AZIRUNI I-054', 'URBANO', 'COMERCIO',
    129.08, 72.94, 9415.1
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 18.83, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 9.41, 'PAGADO', '2021-03-22'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 9.41, 'PAGADO', '2021-08-21'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 19.21, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 9.61, 'PAGADO', '2022-03-04'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 9.61, 'PAGADO', '2022-08-16'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 19.58, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 9.79, 'PAGADO', '2023-03-16'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 9.79, 'PAGADO', '2023-08-27'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 19.96, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 9.98, 'PAGADO', '2024-03-09'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 9.98, 'PAGADO', '2024-08-28'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 20.34, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 10.17, 'PAGADO', '2025-03-27'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 10.17, 'PAGADO', '2025-08-22'
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    70144089, 'COLQUE', 'YUPANQUI', 'LOURDES ROXANA', '1996-10-02',
    'URB.AZIRUNI I ETAPA MZ.17 LT.25 SALCEDO', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.98664870569121 -15.865792625733096)'),
    ST_SetSRID(ST_MakePoint(-69.98664870569121, -15.865792625733096), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AZIRUNI I-057', 'URBANO', 'VIVIENDA',
    295.68, 73.35, 21688.13
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 43.38, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 21.69, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 21.69, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 44.25, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 22.12, 'PAGADO', '2022-03-17'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 22.12, 'PAGADO', '2022-08-13'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 45.11, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 22.55, 'PAGADO', '2023-03-16'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 22.55, 'PAGADO', '2023-08-09'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 45.98, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 22.99, 'PAGADO', '2024-03-14'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 22.99, 'PAGADO', '2024-08-23'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 46.85, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 23.43, 'PAGADO', '2025-03-10'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 23.43, 'PAGADO', '2025-08-13'
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    70331399, 'SUAÑA', 'RIVERA', 'VANESSA ZARINA', '1990-02-22',
    'URB.AZIRUNI MZ.20 LT.21 I ETAPA SALCEDO', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.98763012293642 -15.867552290276112)'),
    ST_SetSRID(ST_MakePoint(-69.98763012293642, -15.867552290276112), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AZIRUNI I-058', 'URBANO', 'VIVIENDA',
    151.83, 73.12, 11101.81
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 22.2, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 11.1, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 11.1, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 22.65, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 11.32, 'PAGADO', '2022-03-16'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 11.32, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 23.09, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 11.54, 'PAGADO', '2023-03-01'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 11.54, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 23.54, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 11.77, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 11.77, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 23.98, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 11.99, 'PAGADO', '2025-03-09'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 11.99, 'PAGADO', '2025-08-23'
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    70339689, 'OCHOA', 'CHIPANA', 'KATHERYNE PAOLA', '1993-01-05',
    'AZIRUNI I ETAPA MZ.14 LT.09 SALCEDO', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.98520908846315 -15.867702780104985)'),
    ST_SetSRID(ST_MakePoint(-69.98520908846315, -15.867702780104985), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AZIRUNI I-059', 'URBANO', 'COMERCIO',
    184.99, 79.94, 14788.1
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 29.58, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 14.79, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 14.79, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 30.17, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 15.09, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 15.09, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 30.76, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 15.38, 'PAGADO', '2023-03-05'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 15.38, 'PAGADO', '2023-08-22'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 31.35, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 15.68, 'PAGADO', '2024-03-07'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 15.68, 'PAGADO', '2024-08-17'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 31.94, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 15.97, 'PAGADO', '2025-03-03'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 15.97, 'PAGADO', '2025-08-02'
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    70693763, 'HUANCA', 'JUAREZ', 'DINNA DEL ZOLAR', '1993-04-28',
    'URB.AZIRUNI I ETAPA MZ.12 L.21 AZIRUNI SALCEDO', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.98766525668405 -15.868719365092677)'),
    ST_SetSRID(ST_MakePoint(-69.98766525668405, -15.868719365092677), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AZIRUNI I-062', 'URBANO', 'VIVIENDA',
    164.99, 79.27, 13078.76
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 26.16, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 13.08, 'PAGADO', '2021-03-16'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 13.08, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 26.68, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 13.34, 'PAGADO', '2022-03-10'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 13.34, 'PAGADO', '2022-08-01'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 27.2, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 13.6, 'PAGADO', '2023-03-15'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 13.6, 'PAGADO', '2023-08-04'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 27.73, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 13.87, 'PAGADO', '2024-03-03'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 13.87, 'PAGADO', '2024-08-14'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 28.25, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 14.12, 'PAGADO', '2025-03-20'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 14.12, 'PENDIENTE', NULL
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    70753967, 'MAMANI', 'CALIZAYA', 'MERLING YONATAN', '1993-01-06',
    'URB. AZIRUNI I ETAPA MZ-17 L-27 SALCEDO', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.98275097465549 -15.86833890758384)'),
    ST_SetSRID(ST_MakePoint(-69.98275097465549, -15.86833890758384), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AZIRUNI I-063', 'URBANO', 'VIVIENDA',
    197.69, 77.85, 15390.17
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 30.78, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 15.39, 'PAGADO', '2021-03-23'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 15.39, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 31.4, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 15.7, 'PAGADO', '2022-03-10'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 15.7, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 32.01, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 16.0, 'PAGADO', '2023-03-02'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 16.0, 'PAGADO', '2023-08-16'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 32.63, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 16.32, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 16.32, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 33.24, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 16.62, 'PAGADO', '2025-03-26'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 16.62, 'PAGADO', '2025-08-07'
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    76090860, 'MAMANI', 'AGUILAR', 'ROXANA', '1995-01-21',
    'SALCEDO AZIRUNI etapa 1 mz. 20 lt. 22', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.98725697238632 -15.871313337434955)'),
    ST_SetSRID(ST_MakePoint(-69.98725697238632, -15.871313337434955), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AZIRUNI I-068', 'URBANO', 'VIVIENDA',
    218.14, 73.01, 15926.4
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 31.85, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 15.93, 'PAGADO', '2021-03-09'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 15.93, 'PAGADO', '2021-08-24'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 32.49, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 16.25, 'PAGADO', '2022-03-22'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 16.25, 'PAGADO', '2022-08-27'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 33.13, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 16.57, 'PAGADO', '2023-03-22'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 16.57, 'PAGADO', '2023-08-04'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 33.76, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 16.88, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 16.88, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 34.4, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 17.2, 'PAGADO', '2025-03-15'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 17.2, 'PENDIENTE', NULL
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    79051740, 'CASILLA', 'RODRIGUEZ', 'MARK ANTONI', '1998-07-24',
    'AZIRUNI SALCEDO etapa I mz. 19 lt. 17', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.98328637268325 -15.867558976683204)'),
    ST_SetSRID(ST_MakePoint(-69.98328637268325, -15.867558976683204), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AZIRUNI I-069', 'URBANO', 'COMERCIO',
    146.78, 77.03, 11306.46
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 22.61, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 11.3, 'PAGADO', '2021-03-28'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 11.3, 'PAGADO', '2021-08-08'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 23.07, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 11.54, 'PAGADO', '2022-03-26'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 11.54, 'PAGADO', '2022-08-12'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 23.52, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 11.76, 'PAGADO', '2023-03-14'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 11.76, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 23.97, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 11.98, 'PAGADO', '2024-03-24'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 11.98, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 24.42, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 12.21, 'PAGADO', '2025-03-24'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 12.21, 'PAGADO', '2025-08-15'
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    80094944, 'MAMANI', 'LAURA', 'JULIA', '1972-06-27',
    'URB. AZIRUNI I ETAPA MZ-07 LT-16 SALCEDO', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.98428145288678 -15.866596467399164)'),
    ST_SetSRID(ST_MakePoint(-69.98428145288678, -15.866596467399164), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AZIRUNI I-070', 'URBANO', 'COMERCIO',
    149.83, 75.12, 11255.23
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 22.51, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 11.26, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 11.26, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 22.96, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 11.48, 'PAGADO', '2022-03-14'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 11.48, 'PAGADO', '2022-08-13'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 23.41, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 11.71, 'PAGADO', '2023-03-25'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 11.71, 'PAGADO', '2023-08-10'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 23.86, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 11.93, 'PAGADO', '2024-03-11'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 11.93, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 24.31, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 12.15, 'PAGADO', '2025-03-18'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 12.15, 'PAGADO', '2025-08-03'
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    80568531, 'TICONA', 'HUANCAPAZA', 'EDGAR ANTONIO', '1977-02-13',
    'URB.AZIRUNI I ETAPA MZ.13 LT.25 SALCEDO', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.98412444952835 -15.87031152158977)'),
    ST_SetSRID(ST_MakePoint(-69.98412444952835, -15.87031152158977), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AZIRUNI I-071', 'URBANO', 'VIVIENDA',
    298.1, 79.88, 23812.23
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 47.62, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 23.81, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 23.81, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 48.58, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 24.29, 'PAGADO', '2022-03-27'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 24.29, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 49.53, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 24.77, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 24.77, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 50.48, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 25.24, 'PAGADO', '2024-03-15'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 25.24, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 51.43, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 25.71, 'PAGADO', '2025-03-25'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 25.71, 'PENDIENTE', NULL
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    1344772, 'SONCCO', 'ARRAYA', 'MARISOL', '1978-06-04',
    'URB.EL BOSQUE SALCEDO D-01', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-70.00478442390373 -15.87392358099104)'),
    ST_SetSRID(ST_MakePoint(-70.00478442390373, -15.87392358099104), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'URB BOSQUE-001', 'URBANO', 'COMERCIO',
    288.59, 121.1, 34948.25
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 69.9, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 34.95, 'PAGADO', '2021-03-09'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 34.95, 'PAGADO', '2021-08-07'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 71.29, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 35.65, 'PAGADO', '2022-03-21'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 35.65, 'PAGADO', '2022-08-05'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 72.69, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 36.34, 'PAGADO', '2023-03-13'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 36.34, 'PAGADO', '2023-08-27'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 74.09, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 37.05, 'PAGADO', '2024-03-16'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 37.05, 'PAGADO', '2024-08-09'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 75.49, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 37.74, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 37.74, 'MOROSO', NULL
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    1321924, 'CONDORI', 'CCALLOMAMANI', 'ERNESTO', '1971-08-16',
    'EL BOSQUE - SALCEDO mz. F lt. 01', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-70.00304990612112 -15.875281927820126)'),
    ST_SetSRID(ST_MakePoint(-70.00304990612112, -15.875281927820126), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'URB BOSQUE-002', 'URBANO', 'VIVIENDA',
    255.02, 85.28, 21748.11
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 43.5, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 21.75, 'PAGADO', '2021-03-16'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 21.75, 'PAGADO', '2021-08-25'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 44.37, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 22.18, 'PAGADO', '2022-03-05'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 22.18, 'PAGADO', '2022-08-20'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 45.24, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 22.62, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 22.62, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 46.11, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 23.05, 'PAGADO', '2024-03-24'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 23.05, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 46.97, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 23.48, 'PAGADO', '2025-03-21'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 23.48, 'PENDIENTE', NULL
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    1219788, 'AGUILAR', 'VEGA', 'MIGUEL ANGEL', '1957-09-29',
    'COOP. DE VIVIENDA EL BOSQUE MZ-F L-12 SALCEDO', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-70.00401428830025 -15.873898687636842)'),
    ST_SetSRID(ST_MakePoint(-70.00401428830025, -15.873898687636842), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'URB BOSQUE-003', 'URBANO', 'COMERCIO',
    222.14, 122.42, 27194.38
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 54.39, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 27.2, 'PAGADO', '2021-03-01'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 27.2, 'PAGADO', '2021-08-17'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 55.48, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 27.74, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 27.74, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 56.57, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 28.29, 'PAGADO', '2023-03-19'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 28.29, 'PAGADO', '2023-08-04'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 57.65, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 28.82, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 28.82, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 58.74, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 29.37, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 29.37, 'MOROSO', NULL
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    1485143, 'HUARSAYA', 'VILLASANTE', 'FELICIA ANASTACIA', '1964-05-02',
    'URB. EL BOSQUE 1 ETAPA MZ-P LT-02 - SALCEDO', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-70.00482058718696 -15.874892112510189)'),
    ST_SetSRID(ST_MakePoint(-70.00482058718696, -15.874892112510189), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'URB BOSQUE-004', 'URBANO', 'VIVIENDA',
    251.11, 121.21, 30437.04
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 60.87, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 30.43, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 30.43, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 62.09, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 31.05, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 31.05, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 63.31, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 31.66, 'PAGADO', '2023-03-05'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 31.66, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 64.53, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 32.27, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 32.27, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 65.75, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 32.88, 'PAGADO', '2025-03-18'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 32.88, 'PAGADO', '2025-08-15'
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    1342099, 'LIPA', 'NINA', 'ESPERANZA', '1977-10-28',
    'COOPERATIVA DE VIVIENDA EL BOSQUE I ETAPA MZ P LT 04 SALCEDO', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-70.00353961445177 -15.874925029101709)'),
    ST_SetSRID(ST_MakePoint(-70.00353961445177, -15.874925029101709), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'URB BOSQUE-005', 'URBANO', 'COMERCIO',
    136.51, 91.76, 12526.16
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 25.05, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 12.53, 'PAGADO', '2021-03-12'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 12.53, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 25.55, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 12.78, 'PAGADO', '2022-03-21'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 12.78, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 26.05, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 13.03, 'PAGADO', '2023-03-16'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 13.03, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 26.56, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 13.28, 'PAGADO', '2024-03-28'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 13.28, 'PAGADO', '2024-08-12'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 27.06, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 13.53, 'PAGADO', '2025-03-01'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 13.53, 'PENDIENTE', NULL
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    1786202, 'ROQUE', 'HUANCA', 'EDGAR OCTAVIO', '1965-06-24',
    'COOP. VIV. EL BOSQUE MZ-Y LT-06 - SALCEDO', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-70.00340320332542 -15.874223448503113)'),
    ST_SetSRID(ST_MakePoint(-70.00340320332542, -15.874223448503113), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'URB BOSQUE-006', 'URBANO', 'VIVIENDA',
    139.15, 81.17, 11294.81
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 22.59, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 11.29, 'PAGADO', '2021-03-09'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 11.29, 'PAGADO', '2021-08-16'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 23.04, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 11.52, 'PAGADO', '2022-03-23'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 11.52, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 23.49, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 11.74, 'PAGADO', '2023-03-12'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 11.74, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 23.94, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 11.97, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 11.97, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 24.4, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 12.2, 'PAGADO', '2025-03-06'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 12.2, 'PENDIENTE', NULL
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    2260141, 'LAURA', 'REYES', 'MARTIN AURELIO', '1963-11-03',
    'EL BOSQUE SALCEDO etapa II mz. G lt. 03', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-70.00298042161427 -15.87642733390209)'),
    ST_SetSRID(ST_MakePoint(-70.00298042161427, -15.87642733390209), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'URB BOSQUE-007', 'URBANO', 'COMERCIO',
    215.72, 102.76, 22167.39
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 44.33, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 22.16, 'PAGADO', '2021-03-18'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 22.16, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 45.22, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 22.61, 'PAGADO', '2022-03-02'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 22.61, 'PAGADO', '2022-08-02'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 46.11, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 23.05, 'PAGADO', '2023-03-12'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 23.05, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 47.0, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 23.5, 'PAGADO', '2024-03-20'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 23.5, 'PAGADO', '2024-08-01'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 47.88, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 23.94, 'PAGADO', '2025-03-04'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 23.94, 'PAGADO', '2025-08-24'
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    9790304, 'JIMENEZ', 'CHURA', 'JHON CARLOS', '1970-05-13',
    'EL BOSQUE MZ K LT-11 SALCEDO', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-70.0075393386466 -15.874724840826865)'),
    ST_SetSRID(ST_MakePoint(-70.0075393386466, -15.874724840826865), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'URB BOSQUE-008', 'URBANO', 'VIVIENDA',
    201.72, 106.37, 21456.96
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 42.91, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 21.45, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 21.45, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 43.77, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 21.89, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 21.89, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 44.63, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 22.32, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 22.32, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 45.49, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 22.75, 'PAGADO', '2024-03-07'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 22.75, 'PAGADO', '2024-08-08'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 46.35, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 23.18, 'PAGADO', '2025-03-05'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 23.18, 'PAGADO', '2025-08-09'
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    40158814, 'CENTENO', 'VILCA', 'ROXANA', '1979-04-01',
    'EL BOSQUE SALCEDO mz. C lt. 12', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-70.00653243937575 -15.874522103987852)'),
    ST_SetSRID(ST_MakePoint(-70.00653243937575, -15.874522103987852), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'URB BOSQUE-009', 'URBANO', 'VIVIENDA',
    199.06, 75.01, 14931.49
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 29.86, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 14.93, 'PAGADO', '2021-03-03'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 14.93, 'PAGADO', '2021-08-03'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 30.46, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 15.23, 'PAGADO', '2022-03-24'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 15.23, 'PAGADO', '2022-08-26'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 31.06, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 15.53, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 15.53, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 31.65, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 15.82, 'PAGADO', '2024-03-20'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 15.82, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 32.25, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 16.12, 'PAGADO', '2025-03-24'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 16.12, 'PENDIENTE', NULL
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    40455797, 'VILLANUEVA', 'LAZA', 'NOLBERTA', '1980-03-11',
    'EL BOSQUE SALCEDO mz. O lt. 11', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-70.00389756365203 -15.874434204350614)'),
    ST_SetSRID(ST_MakePoint(-70.00389756365203, -15.874434204350614), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'URB BOSQUE-010', 'URBANO', 'VIVIENDA',
    257.9, 89.15, 22991.78
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 45.98, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 22.99, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 22.99, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 46.9, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 23.45, 'PAGADO', '2022-03-06'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 23.45, 'PAGADO', '2022-08-24'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 47.82, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 23.91, 'PAGADO', '2023-03-01'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 23.91, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 48.74, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 24.37, 'PAGADO', '2024-03-21'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 24.37, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 49.66, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 24.83, 'PAGADO', '2025-03-01'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 24.83, 'PAGADO', '2025-08-22'
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    40980499, 'MACHACA', 'NINA', 'OLINDA', '1981-08-13',
    'URB. EL BOSQUE F-21 SALCEDO', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-70.00693080764557 -15.874226981881462)'),
    ST_SetSRID(ST_MakePoint(-70.00693080764557, -15.874226981881462), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'URB BOSQUE-011', 'URBANO', 'COMERCIO',
    280.29, 116.86, 32754.69
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 65.51, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 32.76, 'PAGADO', '2021-03-10'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 32.76, 'PAGADO', '2021-08-02'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 66.82, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 33.41, 'PAGADO', '2022-03-12'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 33.41, 'PAGADO', '2022-08-23'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 68.13, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 34.06, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 34.06, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 69.44, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 34.72, 'PAGADO', '2024-03-05'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 34.72, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 70.75, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 35.38, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 35.38, 'MOROSO', NULL
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    42016241, 'AGUILAR', 'APO', 'ERNESTO', '1980-01-28',
    'EL BOSQUE SALCEDO etapa II mz. N lt. 1', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-70.00599878931814 -15.875298700185423)'),
    ST_SetSRID(ST_MakePoint(-70.00599878931814, -15.875298700185423), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'URB BOSQUE-012', 'URBANO', 'COMERCIO',
    232.63, 89.1, 20727.33
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 41.45, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 20.73, 'PAGADO', '2021-03-12'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 20.73, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 42.28, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 21.14, 'PAGADO', '2022-03-12'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 21.14, 'PAGADO', '2022-08-27'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 43.11, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 21.55, 'PAGADO', '2023-03-12'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 21.55, 'PAGADO', '2023-08-09'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 43.94, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 21.97, 'PAGADO', '2024-03-18'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 21.97, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 44.77, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 22.39, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 22.39, 'MOROSO', NULL
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    42057116, 'JIMENEZ', 'CHURA', 'DAISY ANA', '1983-03-16',
    'EL BOSQUE - SALCEDO mz. K lt. 11', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-70.00281720026237 -15.874593788051111)'),
    ST_SetSRID(ST_MakePoint(-70.00281720026237, -15.874593788051111), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'URB BOSQUE-013', 'URBANO', 'VIVIENDA',
    216.55, 110.26, 23876.8
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 47.75, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 23.88, 'PAGADO', '2021-03-14'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 23.88, 'PAGADO', '2021-08-26'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 48.71, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 24.36, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 24.36, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 49.66, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 24.83, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 24.83, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 50.62, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 25.31, 'PAGADO', '2024-03-01'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 25.31, 'PAGADO', '2024-08-26'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 51.57, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 25.79, 'PAGADO', '2025-03-23'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 25.79, 'PENDIENTE', NULL
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    42186112, 'CENTENO', 'VILCA', 'ALEJANDRINA', '1981-01-18',
    'EL BOSQUE SALCEDO mz. C lt. 10', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-70.00369785697139 -15.876296087982931)'),
    ST_SetSRID(ST_MakePoint(-70.00369785697139, -15.876296087982931), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'URB BOSQUE-014', 'URBANO', 'VIVIENDA',
    261.59, 73.35, 19187.63
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 38.38, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 19.19, 'PAGADO', '2021-03-25'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 19.19, 'PAGADO', '2021-08-04'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 39.14, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 19.57, 'PAGADO', '2022-03-08'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 19.57, 'PAGADO', '2022-08-20'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 39.91, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 19.95, 'PAGADO', '2023-03-14'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 19.95, 'PAGADO', '2023-08-18'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 40.68, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 20.34, 'PAGADO', '2024-03-24'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 20.34, 'PAGADO', '2024-08-09'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 41.45, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 20.73, 'PAGADO', '2025-03-17'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 20.73, 'PENDIENTE', NULL
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    42266194, 'LAZARTE', 'PARRA', 'JESUS VERDY', '1984-03-12',
    'URB. EL BOSQUE O-11 SALCEDO', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-70.00545752216615 -15.87462460973203)'),
    ST_SetSRID(ST_MakePoint(-70.00545752216615, -15.87462460973203), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'URB BOSQUE-015', 'URBANO', 'VIVIENDA',
    191.04, 101.76, 19440.23
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 38.88, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 19.44, 'PAGADO', '2021-03-10'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 19.44, 'PAGADO', '2021-08-08'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 39.66, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 19.83, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 19.83, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 40.44, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 20.22, 'PAGADO', '2023-03-03'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 20.22, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 41.21, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 20.61, 'PAGADO', '2024-03-28'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 20.61, 'PAGADO', '2024-08-12'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 41.99, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 21.0, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 21.0, 'MOROSO', NULL
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    42263092, 'MAMANI', 'SONCCO', 'LUDGARDO', '1982-02-24',
    'URB. EL BOSQUE - SALCEDO D-01', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-70.00611520695999 -15.87405223874237)'),
    ST_SetSRID(ST_MakePoint(-70.00611520695999, -15.87405223874237), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'URB BOSQUE-016', 'URBANO', 'VIVIENDA',
    165.76, 96.51, 15997.5
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 32.0, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 16.0, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 16.0, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 32.63, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 16.32, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 16.32, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 33.27, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 16.64, 'PAGADO', '2023-03-27'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 16.64, 'PAGADO', '2023-08-19'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 33.91, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 16.95, 'PAGADO', '2024-03-11'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 16.95, 'PAGADO', '2024-08-17'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 34.55, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 17.27, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 17.27, 'MOROSO', NULL
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    42389295, 'CASTILLO', 'QUISPE', 'FLAVIO', '1984-05-10',
    'URB EL BOSQUE SALCEDO mz. H lt. 03', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-70.00412075770504 -15.874237202550429)'),
    ST_SetSRID(ST_MakePoint(-70.00412075770504, -15.874237202550429), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'URB BOSQUE-017', 'URBANO', 'VIVIENDA',
    286.56, 84.16, 24116.89
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 48.23, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 24.11, 'PAGADO', '2021-03-21'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 24.11, 'PAGADO', '2021-08-16'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 49.2, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 24.6, 'PAGADO', '2022-03-06'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 24.6, 'PAGADO', '2022-08-02'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 50.17, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 25.09, 'PAGADO', '2023-03-09'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 25.09, 'PAGADO', '2023-08-26'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 51.13, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 25.57, 'PAGADO', '2024-03-01'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 25.57, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 52.09, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 26.05, 'PAGADO', '2025-03-02'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 26.05, 'PENDIENTE', NULL
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    42580664, 'MAMANI', 'SONCCO', 'PAUL JAVIER', '1983-09-27',
    'SALCEDO D-01 URB. EL BOSQUE', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-70.00786398388033 -15.873897050940384)'),
    ST_SetSRID(ST_MakePoint(-70.00786398388033, -15.873897050940384), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'URB BOSQUE-018', 'URBANO', 'VIVIENDA',
    262.78, 95.34, 25053.45
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 50.11, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 25.05, 'PAGADO', '2021-03-08'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 25.05, 'PAGADO', '2021-08-10'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 51.11, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 25.55, 'PAGADO', '2022-03-21'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 25.55, 'PAGADO', '2022-08-05'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 52.11, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 26.05, 'PAGADO', '2023-03-21'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 26.05, 'PAGADO', '2023-08-23'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 53.11, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 26.55, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 26.55, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 54.12, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 27.06, 'PAGADO', '2025-03-15'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 27.06, 'PAGADO', '2025-08-05'
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    42783531, 'ADUVIRI', 'CCALLOMAMANI', 'JUANA CARMEN', '1984-10-27',
    'EL BOSQUE SALCEDO etapa I mz. E lt. 3-A', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-70.00418386424997 -15.874916930513104)'),
    ST_SetSRID(ST_MakePoint(-70.00418386424997, -15.874916930513104), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'URB BOSQUE-019', 'URBANO', 'VIVIENDA',
    278.07, 113.16, 31466.4
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 62.93, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 31.46, 'PAGADO', '2021-03-07'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 31.46, 'PAGADO', '2021-08-19'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 64.19, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 32.09, 'PAGADO', '2022-03-08'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 32.09, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 65.45, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 32.73, 'PAGADO', '2023-03-20'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 32.73, 'PAGADO', '2023-08-21'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 66.71, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 33.35, 'PAGADO', '2024-03-25'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 33.35, 'PAGADO', '2024-08-03'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 67.97, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 33.98, 'PAGADO', '2025-03-24'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 33.98, 'PENDIENTE', NULL
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    43009150, 'TORRES', 'RODRIGUEZ', 'JESUS MANUEL', '1984-12-29',
    'EL BOSQUE SALCEDO mz. K lt. 11', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-70.00683138101019 -15.87649723004446)'),
    ST_SetSRID(ST_MakePoint(-70.00683138101019, -15.87649723004446), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'URB BOSQUE-020', 'URBANO', 'VIVIENDA',
    274.33, 105.05, 28818.37
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 57.64, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 28.82, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 28.82, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 58.79, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 29.39, 'PAGADO', '2022-03-20'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 29.39, 'PAGADO', '2022-08-27'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 59.94, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 29.97, 'PAGADO', '2023-03-10'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 29.97, 'PAGADO', '2023-08-16'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 61.09, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 30.55, 'PAGADO', '2024-03-21'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 30.55, 'PAGADO', '2024-08-09'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 62.25, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 31.12, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 31.12, 'MOROSO', NULL
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    43503032, 'LIPA', 'NINA', 'MARIELA', '1986-02-26',
    'AV. INDUSTRIAL 297 URB. EL BOSQUE SALCEDO', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-70.00257200157 -15.874541799693102)'),
    ST_SetSRID(ST_MakePoint(-70.00257200157, -15.874541799693102), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'URB BOSQUE-021', 'URBANO', 'COMERCIO',
    206.27, 129.41, 26693.4
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 53.39, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 26.7, 'PAGADO', '2021-03-25'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 26.7, 'PAGADO', '2021-08-16'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 54.46, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 27.23, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 27.23, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 55.52, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 27.76, 'PAGADO', '2023-03-23'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 27.76, 'PAGADO', '2023-08-05'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 56.59, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 28.3, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 28.3, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 57.66, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 28.83, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 28.83, 'MOROSO', NULL
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    44957220, 'CLEMENTE', 'ISCARRA', 'MAGALI', '1987-04-24',
    'ASOC.PROVIVIENDA EL BOSQUE S/N SALCEDO', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-70.00685103620717 -15.874853750852507)'),
    ST_SetSRID(ST_MakePoint(-70.00685103620717, -15.874853750852507), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'URB BOSQUE-022', 'URBANO', 'COMERCIO',
    144.95, 115.16, 16692.44
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 33.38, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 16.69, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 16.69, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 34.05, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 17.02, 'PAGADO', '2022-03-16'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 17.02, 'PAGADO', '2022-08-22'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 34.72, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 17.36, 'PAGADO', '2023-03-14'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 17.36, 'PAGADO', '2023-08-04'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 35.39, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 17.7, 'PAGADO', '2024-03-07'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 17.7, 'PAGADO', '2024-08-28'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 36.05, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 18.02, 'PAGADO', '2025-03-14'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 18.02, 'PAGADO', '2025-08-19'
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    45157274, 'QUISPE', 'TINTAYA', 'YANETH', '1988-04-22',
    'AV. INDUSTRIAL MZ.C LT.07 URB. EL BOSQUE - SALCEDO', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-70.00813786289537 -15.874268289928787)'),
    ST_SetSRID(ST_MakePoint(-70.00813786289537, -15.874268289928787), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'URB BOSQUE-023', 'URBANO', 'VIVIENDA',
    262.07, 89.91, 23562.71
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 47.13, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 23.57, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 23.57, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 48.07, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 24.04, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 24.04, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 49.01, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 24.5, 'PAGADO', '2023-03-14'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 24.5, 'PAGADO', '2023-08-23'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 49.95, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 24.98, 'PAGADO', '2024-03-03'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 24.98, 'PAGADO', '2024-08-10'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 50.89, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 25.45, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 25.45, 'MOROSO', NULL
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    45486816, 'ESPINOZA', 'ANCHAPURI', 'BETTO RICHARD', '1987-03-27',
    'ASOC. EL BOSQUE MZ-L LT-12 SALCEDO', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-70.00578673282025 -15.874980813418496)'),
    ST_SetSRID(ST_MakePoint(-70.00578673282025, -15.874980813418496), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'URB BOSQUE-024', 'URBANO', 'COMERCIO',
    156.7, 104.11, 16314.04
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 32.63, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 16.32, 'PAGADO', '2021-03-13'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 16.32, 'PAGADO', '2021-08-25'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 33.28, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 16.64, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 16.64, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 33.93, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 16.96, 'PAGADO', '2023-03-05'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 16.96, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 34.59, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 17.3, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 17.3, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 35.24, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 17.62, 'PAGADO', '2025-03-14'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 17.62, 'PAGADO', '2025-08-16'
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    45451517, 'SONCCO', 'MAYTA', 'ULIANOF RUFO', '1988-11-07',
    'EL BOSQUE SALCEDO mz. D lt. 01', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-70.00261619554496 -15.875650925324418)'),
    ST_SetSRID(ST_MakePoint(-70.00261619554496, -15.875650925324418), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'URB BOSQUE-025', 'URBANO', 'COMERCIO',
    179.23, 85.66, 15352.84
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 30.71, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 15.36, 'PAGADO', '2021-03-06'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 15.36, 'PAGADO', '2021-08-28'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 31.32, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 15.66, 'PAGADO', '2022-03-10'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 15.66, 'PAGADO', '2022-08-25'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 31.94, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 15.97, 'PAGADO', '2023-03-10'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 15.97, 'PAGADO', '2023-08-02'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 32.55, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 16.27, 'PAGADO', '2024-03-14'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 16.27, 'PAGADO', '2024-08-26'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 33.16, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 16.58, 'PAGADO', '2025-03-22'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 16.58, 'PAGADO', '2025-08-24'
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    46691498, 'CLEMENTE', 'ISCARRA', 'CORINA INES', '1990-12-04',
    'EL BOSQUE-SALCEDO mz. P lt. 7', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-70.0074688911437 -15.875819645234296)'),
    ST_SetSRID(ST_MakePoint(-70.0074688911437, -15.875819645234296), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'URB BOSQUE-026', 'URBANO', 'COMERCIO',
    122.53, 107.25, 13141.34
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 26.28, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 13.14, 'PAGADO', '2021-03-15'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 13.14, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 26.81, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 13.4, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 13.4, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 27.33, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 13.66, 'PAGADO', '2023-03-20'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 13.66, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 27.86, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 13.93, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 13.93, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 28.39, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 14.2, 'PAGADO', '2025-03-13'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 14.2, 'PAGADO', '2025-08-10'
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    47171658, 'RAMOS', 'CALSIN', 'ALEX EFRAIN', '1990-09-22',
    'EL BOSQUE SALCEDO mz. PR lt. 01', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-70.00709380240768 -15.876319357359517)'),
    ST_SetSRID(ST_MakePoint(-70.00709380240768, -15.876319357359517), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'URB BOSQUE-027', 'URBANO', 'COMERCIO',
    181.9, 101.37, 18439.2
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 36.88, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 18.44, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 18.44, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 37.62, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 18.81, 'PAGADO', '2022-03-15'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 18.81, 'PAGADO', '2022-08-03'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 38.35, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 19.18, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 19.18, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 39.09, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 19.55, 'PAGADO', '2024-03-25'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 19.55, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 39.83, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 19.91, 'PAGADO', '2025-03-27'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 19.91, 'PAGADO', '2025-08-13'
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    47449843, 'LAURA', 'NINA', 'IVAN', '1992-07-12',
    'COOP.EL BOSQUE - SALCEDO etapa II mz. G lt. 03', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-70.00495675470316 -15.87569143490872)'),
    ST_SetSRID(ST_MakePoint(-70.00495675470316, -15.87569143490872), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'URB BOSQUE-028', 'URBANO', 'VIVIENDA',
    215.25, 95.36, 20526.24
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 41.05, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 20.52, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 20.52, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 41.87, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 20.93, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 20.93, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 42.69, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 21.34, 'PAGADO', '2023-03-05'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 21.34, 'PAGADO', '2023-08-19'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 43.51, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 21.75, 'PAGADO', '2024-03-06'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 21.75, 'PAGADO', '2024-08-09'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 44.34, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 22.17, 'PAGADO', '2025-03-17'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 22.17, 'PAGADO', '2025-08-08'
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    47912663, 'CORDERO', 'ROMERO', 'VIRGILIO', '1991-08-20',
    'EL BOSQUE SALCEDO mz. Ñ lt. 06', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-70.00322861442883 -15.875704297285113)'),
    ST_SetSRID(ST_MakePoint(-70.00322861442883, -15.875704297285113), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'URB BOSQUE-029', 'URBANO', 'COMERCIO',
    165.76, 107.47, 17814.23
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 35.63, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 17.82, 'PAGADO', '2021-03-18'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 17.82, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 36.34, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 18.17, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 18.17, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 37.05, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 18.52, 'PAGADO', '2023-03-22'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 18.52, 'PAGADO', '2023-08-28'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 37.77, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 18.89, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 18.89, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 38.48, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 19.24, 'PAGADO', '2025-03-09'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 19.24, 'PAGADO', '2025-08-02'
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    48213398, 'CUTIMBO', 'QUISPE', 'YAMALI ANA', '1993-12-24',
    'EL BOSQUE K-04 SALCEDO', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-70.00568230925839 -15.874828982334591)'),
    ST_SetSRID(ST_MakePoint(-70.00568230925839, -15.874828982334591), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'URB BOSQUE-030', 'URBANO', 'VIVIENDA',
    145.85, 121.52, 17723.69
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 35.45, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 17.73, 'PAGADO', '2021-03-26'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 17.73, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 36.16, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 18.08, 'PAGADO', '2022-03-10'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 18.08, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 36.87, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 18.43, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 18.43, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 37.57, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 18.79, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 18.79, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 38.28, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 19.14, 'PAGADO', '2025-03-22'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 19.14, 'PAGADO', '2025-08-27'
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    70093752, 'GUTIERREZ', 'RAMOS', 'LEONARDO AMERICO', '1997-11-06',
    'SALCEDO EL BOSQUE LOTE 2 M-K', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-70.00440874186963 -15.874690102793611)'),
    ST_SetSRID(ST_MakePoint(-70.00440874186963, -15.874690102793611), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'URB BOSQUE-031', 'URBANO', 'COMERCIO',
    185.81, 102.88, 19116.13
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 38.23, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 19.11, 'PAGADO', '2021-03-26'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 19.11, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 39.0, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 19.5, 'PAGADO', '2022-03-25'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 19.5, 'PAGADO', '2022-08-11'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 39.76, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 19.88, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 19.88, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 40.53, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 20.27, 'PAGADO', '2024-03-17'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 20.27, 'PAGADO', '2024-08-27'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 41.29, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 20.64, 'PAGADO', '2025-03-18'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 20.64, 'PENDIENTE', NULL
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    71040310, 'TORRES', 'MAMANI', 'JOEL VLADIMIR', '1991-08-25',
    'COP EL BOSQUE I ETAPA MZ-N LT-02 SALCEDO', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-70.00384813378871 -15.875825342771616)'),
    ST_SetSRID(ST_MakePoint(-70.00384813378871, -15.875825342771616), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'URB BOSQUE-032', 'URBANO', 'VIVIENDA',
    180.89, 81.43, 14729.87
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 29.46, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 14.73, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 14.73, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 30.05, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 15.03, 'PAGADO', '2022-03-19'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 15.03, 'PAGADO', '2022-08-15'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 30.64, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 15.32, 'PAGADO', '2023-03-02'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 15.32, 'PAGADO', '2023-08-25'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 31.23, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 15.62, 'PAGADO', '2024-03-13'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 15.62, 'PAGADO', '2024-08-22'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 31.81, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 15.9, 'PAGADO', '2025-03-14'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 15.9, 'PENDIENTE', NULL
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    72538920, 'QUISPE', 'TINTAYA', 'LISBETH', '1994-06-02',
    'EL BOSQUE SALCEDO mz. C lt. 07', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-70.00671666125199 -15.875817094210577)'),
    ST_SetSRID(ST_MakePoint(-70.00671666125199, -15.875817094210577), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'URB BOSQUE-033', 'URBANO', 'VIVIENDA',
    226.25, 73.63, 16658.79
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 33.32, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 16.66, 'PAGADO', '2021-03-05'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 16.66, 'PAGADO', '2021-08-22'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 33.98, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 16.99, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 16.99, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 34.65, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 17.32, 'PAGADO', '2023-03-12'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 17.32, 'PAGADO', '2023-08-01'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 35.32, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 17.66, 'PAGADO', '2024-03-04'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 17.66, 'PAGADO', '2024-08-09'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 35.98, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 17.99, 'PAGADO', '2025-03-08'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 17.99, 'PENDIENTE', NULL
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    72501425, 'QUISPE', 'TINTAYA', 'LUIS EFRAIN', '1992-02-15',
    'COP EL BOSQUE II ETAPA MZ-A LT-08 SALCEDO', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-70.00397955202507 -15.874580274705949)'),
    ST_SetSRID(ST_MakePoint(-70.00397955202507, -15.874580274705949), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'URB BOSQUE-034', 'URBANO', 'COMERCIO',
    207.79, 114.16, 23721.31
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 47.44, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 23.72, 'PAGADO', '2021-03-02'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 23.72, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 48.39, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 24.2, 'PAGADO', '2022-03-28'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 24.2, 'PAGADO', '2022-08-23'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 49.34, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 24.67, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 24.67, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 50.29, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 25.14, 'PAGADO', '2024-03-07'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 25.14, 'PAGADO', '2024-08-27'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 51.24, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 25.62, 'PAGADO', '2025-03-23'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 25.62, 'PAGADO', '2025-08-14'
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    73736524, 'ARI', 'GOYZUETA', 'ROCKY DENNIS', '1994-08-09',
    'EL BOSQUE SALCEDO mz. C lt. 6', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-70.00324550587474 -15.875003299024858)'),
    ST_SetSRID(ST_MakePoint(-70.00324550587474, -15.875003299024858), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'URB BOSQUE-035', 'URBANO', 'VIVIENDA',
    196.34, 97.19, 19082.28
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 38.16, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 19.08, 'PAGADO', '2021-03-23'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 19.08, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 38.93, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 19.46, 'PAGADO', '2022-03-28'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 19.46, 'PAGADO', '2022-08-12'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 39.69, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 19.84, 'PAGADO', '2023-03-25'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 19.84, 'PAGADO', '2023-08-03'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 40.45, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 20.23, 'PAGADO', '2024-03-08'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 20.23, 'PAGADO', '2024-08-11'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 41.22, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 20.61, 'PAGADO', '2025-03-07'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 20.61, 'PAGADO', '2025-08-26'
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    74493054, 'SARAYASI', 'SUÑA', 'PERCY ROMARIO', '1994-11-08',
    'URB.EL BOSQUE 0-11 SALCEDO', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-70.0066256622363 -15.874146937608556)'),
    ST_SetSRID(ST_MakePoint(-70.0066256622363, -15.874146937608556), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'URB BOSQUE-036', 'URBANO', 'COMERCIO',
    186.55, 108.87, 20309.7
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 40.62, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 20.31, 'PAGADO', '2021-03-26'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 20.31, 'PAGADO', '2021-08-07'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 41.43, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 20.71, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 20.71, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 42.24, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 21.12, 'PAGADO', '2023-03-02'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 21.12, 'PAGADO', '2023-08-13'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 43.06, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 21.53, 'PAGADO', '2024-03-20'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 21.53, 'PAGADO', '2024-08-14'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 43.87, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 21.93, 'PAGADO', '2025-03-27'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 21.93, 'PAGADO', '2025-08-16'
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    75735824, 'CUTIMBO', 'QUISPE', 'YHAYCY ARIANA', '2000-03-01',
    'EL BOSQUE-SALCEDO', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-70.00710221571435 -15.873876951961622)'),
    ST_SetSRID(ST_MakePoint(-70.00710221571435, -15.873876951961622), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'URB BOSQUE-037', 'URBANO', 'VIVIENDA',
    243.09, 94.52, 22976.87
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 45.95, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 22.98, 'PAGADO', '2021-03-04'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 22.98, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 46.87, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 23.43, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 23.43, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 47.79, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 23.89, 'PAGADO', '2023-03-15'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 23.89, 'PAGADO', '2023-08-27'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 48.71, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 24.36, 'PAGADO', '2024-03-09'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 24.36, 'PAGADO', '2024-08-07'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 49.63, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 24.82, 'PAGADO', '2025-03-15'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 24.82, 'PAGADO', '2025-08-16'
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    75877155, 'LAURA', 'NINA', 'ALFREDO WILLINTHON', '1996-12-03',
    'EL BOSQUE-SALCEDO etapa II mz. G lt. 03', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-70.00676052664822 -15.874034261801366)'),
    ST_SetSRID(ST_MakePoint(-70.00676052664822, -15.874034261801366), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'URB BOSQUE-038', 'URBANO', 'COMERCIO',
    197.38, 100.16, 19769.58
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 39.54, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 19.77, 'PAGADO', '2021-03-13'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 19.77, 'PAGADO', '2021-08-03'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 40.33, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 20.16, 'PAGADO', '2022-03-03'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 20.16, 'PAGADO', '2022-08-04'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 41.12, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 20.56, 'PAGADO', '2023-03-03'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 20.56, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 41.91, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 20.95, 'PAGADO', '2024-03-21'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 20.95, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 42.7, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 21.35, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 21.35, 'MOROSO', NULL
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    75953184, 'GUTIERREZ', 'RAMOS', 'JUAN CARLOS', '1995-12-12',
    'EL BOSQUE SALCEDO mz. K lt. 02', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-70.00498224055178 -15.874224708616472)'),
    ST_SetSRID(ST_MakePoint(-70.00498224055178, -15.874224708616472), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'URB BOSQUE-039', 'URBANO', 'COMERCIO',
    229.45, 98.87, 22685.72
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 45.37, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 22.68, 'PAGADO', '2021-03-08'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 22.68, 'PAGADO', '2021-08-20'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 46.28, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 23.14, 'PAGADO', '2022-03-07'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 23.14, 'PAGADO', '2022-08-23'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 47.18, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 23.59, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 23.59, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 48.09, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 24.05, 'PAGADO', '2024-03-14'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 24.05, 'PAGADO', '2024-08-18'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 49.0, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 24.5, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 24.5, 'MOROSO', NULL
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    80080574, 'WIRACOCHA', 'ESPINOZA', 'VIDAL BRUNO', '1977-10-07',
    'EL BOSQUE ZONA SALCEDO mz. A lt. P', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-70.00783453316694 -15.874925080747106)'),
    ST_SetSRID(ST_MakePoint(-70.00783453316694, -15.874925080747106), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'URB BOSQUE-040', 'URBANO', 'COMERCIO',
    230.94, 127.17, 29368.64
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 58.74, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 29.37, 'PAGADO', '2021-03-03'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 29.37, 'PAGADO', '2021-08-19'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 59.91, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 29.95, 'PAGADO', '2022-03-09'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 29.95, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 61.09, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 30.55, 'PAGADO', '2023-03-22'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 30.55, 'PAGADO', '2023-08-20'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 62.26, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 31.13, 'PAGADO', '2024-03-01'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 31.13, 'PAGADO', '2024-08-27'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 63.43, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 31.71, 'PAGADO', '2025-03-09'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 31.71, 'PAGADO', '2025-08-22'
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    80090366, 'PAREDES', 'CCAMA', 'YOBANA BETZABE', '1978-10-10',
    'EL BOSQUE-SALCEDO D-01', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-70.00716472850482 -15.874420402144594)'),
    ST_SetSRID(ST_MakePoint(-70.00716472850482, -15.874420402144594), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'URB BOSQUE-041', 'URBANO', 'COMERCIO',
    220.37, 107.57, 23705.2
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 47.41, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 23.7, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 23.7, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 48.36, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 24.18, 'PAGADO', '2022-03-19'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 24.18, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 49.31, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 24.66, 'PAGADO', '2023-03-13'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 24.66, 'PAGADO', '2023-08-01'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 50.25, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 25.12, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 25.12, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 51.21, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 25.61, 'PAGADO', '2025-03-21'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 25.61, 'PAGADO', '2025-08-22'
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    1308660, 'QUISPE', 'VARGAS', 'MARGARA', '1959-07-27',
    'EL ESTUDIANTE SALCEDO mz. B lt. 10', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.99901512693019 -15.87285729510023)'),
    ST_SetSRID(ST_MakePoint(-69.99901512693019, -15.87285729510023), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AV ESTUDIANTE-001', 'URBANO', 'COMERCIO',
    256.41, 223.56, 57323.02
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 114.65, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 57.33, 'PAGADO', '2021-03-09'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 57.33, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 116.94, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 58.47, 'PAGADO', '2022-03-10'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 58.47, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 119.23, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 59.62, 'PAGADO', '2023-03-02'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 59.62, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 121.52, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 60.76, 'PAGADO', '2024-03-07'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 60.76, 'PAGADO', '2024-08-04'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 123.82, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 61.91, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 61.91, 'MOROSO', NULL
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    1264872, 'NINA', 'NINA', 'MAGDALENA', '1976-09-28',
    'ESTUDIANTES SALCEDO mz. B lt. 11', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.99851468818903 -15.872373166186213)'),
    ST_SetSRID(ST_MakePoint(-69.99851468818903, -15.872373166186213), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AV ESTUDIANTE-002', 'URBANO', 'COMERCIO',
    224.87, 195.44, 43948.59
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 87.9, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 43.95, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 43.95, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 89.66, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 44.83, 'PAGADO', '2022-03-26'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 44.83, 'PAGADO', '2022-08-20'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 91.41, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 45.7, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 45.7, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 93.17, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 46.59, 'PAGADO', '2024-03-23'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 46.59, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 94.93, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 47.47, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 47.47, 'MOROSO', NULL
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    1306085, 'QUILCA', 'NINA', 'PATRICIA', '1968-08-28',
    'ESTUDIANTE SALCEDO lt. 04', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.99854392838684 -15.872128725620792)'),
    ST_SetSRID(ST_MakePoint(-69.99854392838684, -15.872128725620792), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AV ESTUDIANTE-003', 'URBANO', 'COMERCIO',
    234.41, 232.4, 54476.88
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 108.95, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 54.48, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 54.48, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 111.13, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 55.56, 'PAGADO', '2022-03-07'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 55.56, 'PAGADO', '2022-08-08'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 113.31, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 56.66, 'PAGADO', '2023-03-16'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 56.66, 'PAGADO', '2023-08-15'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 115.49, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 57.74, 'PAGADO', '2024-03-19'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 57.74, 'PAGADO', '2024-08-23'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 117.67, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 58.84, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 58.84, 'MOROSO', NULL
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    1285330, 'MAMANI', 'PANCCA', 'MOISES HONORATO', '1964-08-27',
    'EL ESTUDIANTE 111 SALCEDO', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.9980436615686 -15.872279785825876)'),
    ST_SetSRID(ST_MakePoint(-69.9980436615686, -15.872279785825876), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AV ESTUDIANTE-004', 'URBANO', 'COMERCIO',
    190.1, 235.97, 44857.9
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 89.72, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 44.86, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 44.86, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 91.51, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 45.76, 'PAGADO', '2022-03-21'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 45.76, 'PAGADO', '2022-08-03'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 93.3, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 46.65, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 46.65, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 95.1, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 47.55, 'PAGADO', '2024-03-23'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 47.55, 'PAGADO', '2024-08-19'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 96.89, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 48.45, 'PAGADO', '2025-03-23'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 48.45, 'PAGADO', '2025-08-25'
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    1332188, 'HUACANI', 'MAMANI', 'HUGO WALDIMIRO', '1976-08-29',
    'EL ESTUDIANTE SALCEDO mz. A lt. 06', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.9976499911634 -15.866413400249264)'),
    ST_SetSRID(ST_MakePoint(-69.9976499911634, -15.866413400249264), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AV ESTUDIANTE-005', 'URBANO', 'COMERCIO',
    176.21, 198.68, 35009.4
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 70.02, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 35.01, 'PAGADO', '2021-03-07'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 35.01, 'PAGADO', '2021-08-15'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 71.42, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 35.71, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 35.71, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 72.82, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 36.41, 'PAGADO', '2023-03-25'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 36.41, 'PAGADO', '2023-08-25'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 74.22, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 37.11, 'PAGADO', '2024-03-09'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 37.11, 'PAGADO', '2024-08-19'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 75.62, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 37.81, 'PAGADO', '2025-03-01'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 37.81, 'PAGADO', '2025-08-21'
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    2038059, 'MAMANI', 'PAMPA', 'NATY SILVIA', '1969-07-20',
    'EL ESTUDIANTE SALCEDO mz. C lt. 08', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.99825467764077 -15.873343824329314)'),
    ST_SetSRID(ST_MakePoint(-69.99825467764077, -15.873343824329314), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AV ESTUDIANTE-006', 'URBANO', 'VIVIENDA',
    274.36, 181.06, 49675.62
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 99.35, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 49.67, 'PAGADO', '2021-03-01'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 49.67, 'PAGADO', '2021-08-27'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 101.34, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 50.67, 'PAGADO', '2022-03-25'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 50.67, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 103.32, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 51.66, 'PAGADO', '2023-03-09'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 51.66, 'PAGADO', '2023-08-17'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 105.31, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 52.66, 'PAGADO', '2024-03-13'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 52.66, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 107.3, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 53.65, 'PAGADO', '2025-03-13'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 53.65, 'PENDIENTE', NULL
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    41342085, 'ROQUE', 'SUCARI', 'EDGAR EMILIO', '1979-08-17',
    'EL ESTUDIANTE 579 SALCEDO', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.99900223892642 -15.87382935329141)'),
    ST_SetSRID(ST_MakePoint(-69.99900223892642, -15.87382935329141), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AV ESTUDIANTE-007', 'URBANO', 'COMERCIO',
    276.92, 217.03, 60099.95
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 120.2, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 60.1, 'PAGADO', '2021-03-24'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 60.1, 'PAGADO', '2021-08-25'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 122.6, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 61.3, 'PAGADO', '2022-03-04'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 61.3, 'PAGADO', '2022-08-18'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 125.01, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 62.51, 'PAGADO', '2023-03-11'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 62.51, 'PAGADO', '2023-08-24'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 127.41, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 63.7, 'PAGADO', '2024-03-27'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 63.7, 'PAGADO', '2024-08-23'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 129.81, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 64.91, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 64.91, 'MOROSO', NULL
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    42151955, 'ESCARCENA', 'YUJRA', 'JULIO CESAR', '1983-07-19',
    'EL ESTUDIANTE 131 MZ-B LT-05 SALCEDO', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.99903356854067 -15.873056035865709)'),
    ST_SetSRID(ST_MakePoint(-69.99903356854067, -15.873056035865709), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AV ESTUDIANTE-008', 'URBANO', 'COMERCIO',
    259.51, 220.37, 57188.22
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 114.38, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 57.19, 'PAGADO', '2021-03-06'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 57.19, 'PAGADO', '2021-08-09'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 116.67, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 58.34, 'PAGADO', '2022-03-10'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 58.34, 'PAGADO', '2022-08-19'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 118.95, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 59.48, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 59.48, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 121.24, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 60.62, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 60.62, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 123.53, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 61.77, 'PAGADO', '2025-03-19'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 61.77, 'PENDIENTE', NULL
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    71023655, 'SOSA', 'MAMANI', 'WENDY KAROL', '1996-03-17',
    'AV. ESTUDIANTE M-B LT. 05 SALCEDO', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.99797982457942 -15.86751764285248)'),
    ST_SetSRID(ST_MakePoint(-69.99797982457942, -15.86751764285248), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AV ESTUDIANTE-009', 'URBANO', 'COMERCIO',
    233.85, 192.03, 44906.22
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 89.81, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 44.91, 'PAGADO', '2021-03-15'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 44.91, 'PAGADO', '2021-08-25'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 91.61, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 45.8, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 45.8, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 93.4, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 46.7, 'PAGADO', '2023-03-26'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 46.7, 'PAGADO', '2023-08-14'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 95.2, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 47.6, 'PAGADO', '2024-03-23'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 47.6, 'PAGADO', '2024-08-17'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 97.0, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 48.5, 'PAGADO', '2025-03-26'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 48.5, 'PAGADO', '2025-08-25'
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    71023656, 'TAPIA', 'HUANCO', 'ROSA MARITZA', '2001-07-10',
    'AV. ESTUDIANTE M-B LT. 01 - SALCEDO', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.99930725774409 -15.872114552484277)'),
    ST_SetSRID(ST_MakePoint(-69.99930725774409, -15.872114552484277), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AV ESTUDIANTE-010', 'URBANO', 'VIVIENDA',
    281.7, 166.76, 46976.29
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 93.95, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 46.98, 'PAGADO', '2021-03-02'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 46.98, 'PAGADO', '2021-08-27'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 95.83, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 47.91, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 47.91, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 97.71, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 48.85, 'PAGADO', '2023-03-07'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 48.85, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 99.59, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 49.8, 'PAGADO', '2024-03-06'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 49.8, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 101.47, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 50.73, 'PAGADO', '2025-03-26'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 50.73, 'PENDIENTE', NULL
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    71044807, 'QUISPE', 'ILAQUITA', 'MARILUZ MILAGROS', '1998-09-14',
    'AV.ESTUDIANTE J-09 10 SALCEDO', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.99723257207513 -15.866253790270685)'),
    ST_SetSRID(ST_MakePoint(-69.99723257207513, -15.866253790270685), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AV ESTUDIANTE-011', 'URBANO', 'VIVIENDA',
    255.73, 243.98, 62393.01
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 124.79, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 62.4, 'PAGADO', '2021-03-05'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 62.4, 'PAGADO', '2021-08-07'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 127.28, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 63.64, 'PAGADO', '2022-03-15'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 63.64, 'PAGADO', '2022-08-19'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 129.78, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 64.89, 'PAGADO', '2023-03-25'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 64.89, 'PAGADO', '2023-08-23'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 132.27, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 66.14, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 66.14, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 134.77, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 67.39, 'PAGADO', '2025-03-02'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 67.39, 'PAGADO', '2025-08-02'
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    1211202, 'FLORES', 'CRUZ', 'JUANA PILAR', '1952-08-27',
    'AZIRUNI I ETAPA MZ-19 LT-11 AV. GARDENIAS SALCEDO', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.99689577618669 -15.87115687818946)'),
    ST_SetSRID(ST_MakePoint(-69.99689577618669, -15.87115687818946), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AV GARDEN-001', 'URBANO', 'VIVIENDA',
    251.0, 161.86, 40626.86
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 81.25, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 40.62, 'PAGADO', '2021-03-25'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 40.62, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 82.88, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 41.44, 'PAGADO', '2022-03-26'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 41.44, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 84.5, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 42.25, 'PAGADO', '2023-03-10'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 42.25, 'PAGADO', '2023-08-12'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 86.13, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 43.06, 'PAGADO', '2024-03-26'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 43.06, 'PAGADO', '2024-08-26'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 87.75, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 43.88, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 43.88, 'MOROSO', NULL
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    1285516, 'CONDORI', 'HUARAYA', 'CONSTANTINO HUGO', '1962-10-31',
    'LAS GARDENIAS AZIRUNI SALCEDO mz. 18 lt. 36', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.99589653187778 -15.871281531680768)'),
    ST_SetSRID(ST_MakePoint(-69.99589653187778, -15.871281531680768), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'AV GARDEN-002', 'URBANO', 'VIVIENDA',
    233.86, 161.9, 37861.93
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 75.72, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 37.86, 'PAGADO', '2021-03-04'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 37.86, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 77.24, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 38.62, 'PAGADO', '2022-03-19'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 38.62, 'PAGADO', '2022-08-08'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 78.75, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 39.38, 'PAGADO', '2023-03-17'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 39.38, 'PAGADO', '2023-08-25'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 80.27, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 40.13, 'PAGADO', '2024-03-04'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 40.13, 'PAGADO', '2024-08-25'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 81.78, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 40.89, 'PAGADO', '2025-03-02'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 40.89, 'PENDIENTE', NULL
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    2431202, 'RAMOS', 'CHALLCO', 'DOROTEA', '1972-03-28',
    'VILLA LOS PINOS SALCEDO mz. C lt. 10', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.99760736738182 -15.869702602948156)'),
    ST_SetSRID(ST_MakePoint(-69.99760736738182, -15.869702602948156), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'PINOS -001', 'URBANO', 'COMERCIO',
    295.51, 171.22, 50597.22
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 101.19, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 50.59, 'PAGADO', '2021-03-05'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 50.59, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 103.22, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 51.61, 'PAGADO', '2022-03-03'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 51.61, 'PAGADO', '2022-08-13'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 105.24, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 52.62, 'PAGADO', '2023-03-03'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 52.62, 'PAGADO', '2023-08-10'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 107.26, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 53.63, 'PAGADO', '2024-03-01'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 53.63, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 109.29, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 54.65, 'PAGADO', '2025-03-06'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 54.65, 'PAGADO', '2025-08-09'
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    9535384, 'MAMANI', 'CHACAPACHA DE CAHUANA', 'HILDA', '1969-12-18',
    'URB.VILLA LOS PINOS-AZIRUNI-SALCEDO mz. C lt. 06', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.9969503516735 -15.86971040894237)'),
    ST_SetSRID(ST_MakePoint(-69.9969503516735, -15.86971040894237), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'PINOS -002', 'URBANO', 'VIVIENDA',
    298.29, 193.91, 57841.41
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 115.68, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 57.84, 'PAGADO', '2021-03-03'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 57.84, 'PAGADO', '2021-08-09'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 118.0, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 59.0, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 59.0, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 120.31, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 60.16, 'PAGADO', '2023-03-20'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 60.16, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 122.62, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 61.31, 'PAGADO', '2024-03-12'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 61.31, 'PAGADO', '2024-08-08'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 124.94, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 62.47, 'PAGADO', '2025-03-25'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 62.47, 'PENDIENTE', NULL
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    42840474, 'OCHOA', 'CHIPANA', 'LUISA NATHALY', '1985-01-09',
    'LOS PINOS SALCEDO mz. 14 lt. 09', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.99536864799494 -15.869913265686572)'),
    ST_SetSRID(ST_MakePoint(-69.99536864799494, -15.869913265686572), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'PINOS -003', 'URBANO', 'VIVIENDA',
    150.32, 163.56, 24586.34
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 49.17, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 24.59, 'PAGADO', '2021-03-10'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 24.59, 'PAGADO', '2021-08-20'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 50.16, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 25.08, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 25.08, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 51.14, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 25.57, 'PAGADO', '2023-03-24'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 25.57, 'PAGADO', '2023-08-18'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 52.12, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 26.06, 'PAGADO', '2024-03-27'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 26.06, 'PAGADO', '2024-08-18'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 53.11, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 26.55, 'PAGADO', '2025-03-21'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 26.55, 'PAGADO', '2025-08-12'
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    71025486, 'CONDORI', 'RAMIREZ', 'JUDITH GLADYS', '1998-08-03',
    'URB.VILLA LOS PINOS SALCEDO MZ.A LT.10', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.99597699580163 -15.86992106856672)'),
    ST_SetSRID(ST_MakePoint(-69.99597699580163, -15.86992106856672), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'PINOS -004', 'URBANO', 'VIVIENDA',
    193.59, 169.28, 32770.92
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 65.54, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 32.77, 'PAGADO', '2021-03-27'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 32.77, 'PAGADO', '2021-08-03'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 66.85, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 33.42, 'PAGADO', '2022-03-18'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 33.42, 'PAGADO', '2022-08-28'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 68.16, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 34.08, 'PAGADO', '2023-03-19'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 34.08, 'PAGADO', '2023-08-01'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 69.48, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 34.74, 'PAGADO', '2024-03-20'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 34.74, 'PAGADO', '2024-08-17'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 70.78, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 35.39, 'PAGADO', '2025-03-06'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 35.39, 'PENDIENTE', NULL
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    76535411, 'LLANOS', 'ROJAS', 'MARY LUZ', '1996-06-17',
    'VILLA LOS PINOS SALCEDO mz. 9 lt. 9', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-69.99625278002597 -15.869850849045251)'),
    ST_SetSRID(ST_MakePoint(-69.99625278002597, -15.869850849045251), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'PINOS -005', 'URBANO', 'VIVIENDA',
    238.39, 194.8, 46438.37
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 92.88, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 46.44, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 46.44, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 94.74, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 47.37, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 47.37, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 96.59, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 48.3, 'PAGADO', '2023-03-17'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 48.3, 'PAGADO', '2023-08-03'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 98.45, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 49.23, 'PAGADO', '2024-03-23'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 49.23, 'PAGADO', '2024-08-11'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 100.3, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 50.15, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 50.15, 'MOROSO', NULL
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    42144558, 'CHURATA', 'GONZALES', 'CARMEN SONIA', '1983-11-27',
    'APV PRIMERO DE MAYO SALCEDO mz. W lt. 03', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-70.00265642826854 -15.873380911954804)'),
    ST_SetSRID(ST_MakePoint(-70.00265642826854, -15.873380911954804), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'URB 1RO MAYO-001', 'URBANO', 'VIVIENDA',
    220.84, 90.32, 19946.27
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 39.89, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 19.95, 'PAGADO', '2021-03-16'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 19.95, 'PAGADO', '2021-08-19'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 40.69, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 20.34, 'PAGADO', '2022-03-18'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 20.34, 'PAGADO', '2022-08-18'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 41.49, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 20.75, 'PAGADO', '2023-03-22'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 20.75, 'PAGADO', '2023-08-17'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 42.29, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 21.14, 'PAGADO', '2024-03-28'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 21.14, 'PAGADO', '2024-08-03'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 43.09, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 21.55, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 21.55, 'MOROSO', NULL
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    44534067, 'MEZA', 'HUAMAN', 'NORMA', '1987-10-09',
    'APV PRIMERO DE MAYO SALCEDO mz. Q lt. 01', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-70.00493868701986 -15.87275032545428)'),
    ST_SetSRID(ST_MakePoint(-70.00493868701986, -15.87275032545428), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'URB 1RO MAYO-002', 'URBANO', 'COMERCIO',
    253.11, 74.97, 18975.66
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 37.95, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 18.98, 'PAGADO', '2021-03-28'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 18.98, 'PAGADO', '2021-08-09'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 38.71, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 19.36, 'PAGADO', '2022-03-07'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 19.36, 'PAGADO', '2022-08-21'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 39.47, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 19.73, 'PAGADO', '2023-03-11'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 19.73, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 40.23, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 20.11, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 20.11, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 40.99, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 20.5, 'PAGADO', '2025-03-23'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 20.5, 'PAGADO', '2025-08-02'
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    45220447, 'SALAZAR', 'VILCA', 'JULIO CESAR', '1985-11-23',
    'PRIMERO DE MAYO SALCEDO mz. S lt. 5', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-70.00212688491553 -15.87164428337738)'),
    ST_SetSRID(ST_MakePoint(-70.00212688491553, -15.87164428337738), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'URB 1RO MAYO-003', 'URBANO', 'VIVIENDA',
    252.08, 75.05, 18918.6
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 37.84, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 18.92, 'PAGADO', '2021-03-03'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 18.92, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 38.59, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 19.3, 'PAGADO', '2022-03-15'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 19.3, 'PAGADO', '2022-08-17'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 39.35, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 19.68, 'PAGADO', '2023-03-23'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 19.68, 'PAGADO', '2023-08-26'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 40.11, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 20.05, 'PAGADO', '2024-03-15'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 20.05, 'PAGADO', '2024-08-08'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 40.86, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 20.43, 'PAGADO', '2025-03-15'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 20.43, 'PENDIENTE', NULL
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    46604027, 'FERNANDEZ', 'GUTIERREZ', 'YUSTI PATRICIA', '1990-11-04',
    'APV PRIMERO DE MAYO MZ-F L-11 SALCEDO', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-70.00376829405924 -15.87245739069698)'),
    ST_SetSRID(ST_MakePoint(-70.00376829405924, -15.87245739069698), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'URB 1RO MAYO-004', 'URBANO', 'VIVIENDA',
    279.16, 75.43, 21057.04
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 42.11, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 21.05, 'PAGADO', '2021-03-02'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 21.05, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 42.96, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 21.48, 'PAGADO', '2022-03-17'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 21.48, 'PAGADO', '2022-08-04'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 43.8, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 21.9, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 21.9, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 44.64, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 22.32, 'PAGADO', '2024-03-19'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 22.32, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 45.48, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 22.74, 'PAGADO', '2025-03-15'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 22.74, 'PAGADO', '2025-08-12'
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    47389677, 'PACCO', 'RIVAS', 'FRANKLIN LUIS', '1992-09-15',
    'PRIMERO DE MAYO SALCEDO mz. G lt. 2', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-70.00466279593081 -15.8726317305084)'),
    ST_SetSRID(ST_MakePoint(-70.00466279593081, -15.8726317305084), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'URB 1RO MAYO-005', 'URBANO', 'COMERCIO',
    245.19, 90.08, 22086.72
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 44.17, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 22.09, 'PAGADO', '2021-03-18'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 22.09, 'PAGADO', '2021-08-27'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 45.06, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 22.53, 'PAGADO', '2022-03-12'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 22.53, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 45.94, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 22.97, 'PAGADO', '2023-03-14'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 22.97, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 46.82, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 23.41, 'PAGADO', '2024-03-20'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 23.41, 'PAGADO', '2024-08-13'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 47.71, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 23.86, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 23.86, 'MOROSO', NULL
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    70286627, 'CUENTAS', 'MAMANI', 'SYNTHIA NELIDA', '2001-08-04',
    'URB.PRIMERO DE MAYO MZ. Z LT.9 SALCEDO', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-70.00380180751608 -15.87338111366509)'),
    ST_SetSRID(ST_MakePoint(-70.00380180751608, -15.87338111366509), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'URB 1RO MAYO-006', 'URBANO', 'COMERCIO',
    254.82, 88.67, 22594.89
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 45.19, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 22.59, 'PAGADO', '2021-03-09'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 22.59, 'PAGADO', '2021-08-18'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 46.09, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 23.05, 'PAGADO', '2022-03-25'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 23.05, 'PAGADO', '2022-08-03'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 47.0, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 23.5, 'PAGADO', '2023-03-15'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 23.5, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 47.9, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 23.95, 'PAGADO', '2024-03-06'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 23.95, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 48.8, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 24.4, 'PAGADO', '2025-03-05'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 24.4, 'PAGADO', '2025-08-05'
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    71378859, 'QUISPE', 'CALSIN', 'FRANKIE RUIZ', '1997-02-07',
    'BARRIO PRIMERO DE MAYO SALCEDO LT T 5', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-70.00363828354412 -15.872762833772734)'),
    ST_SetSRID(ST_MakePoint(-70.00363828354412, -15.872762833772734), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'URB 1RO MAYO-007', 'URBANO', 'COMERCIO',
    256.22, 91.62, 23474.88
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 46.95, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 23.48, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 23.48, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 47.89, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 23.95, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 23.95, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 48.83, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 24.41, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 24.41, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 49.77, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 24.89, 'PAGADO', '2024-03-17'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 24.89, 'PAGADO', '2024-08-11'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 50.71, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 25.36, 'PAGADO', '2025-03-03'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 25.36, 'PAGADO', '2025-08-27'
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    76685083, 'BALCONA', 'CUNO', 'KEVIN ECKER', '1996-02-29',
    'PRO VIVIENDA PRIMERO DE MAYO SALCEDO', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-70.00392718627502 -15.871590599142516)'),
    ST_SetSRID(ST_MakePoint(-70.00392718627502, -15.871590599142516), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'URB 1RO MAYO-008', 'URBANO', 'VIVIENDA',
    129.82, 86.04, 11169.71
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 22.34, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 11.17, 'PAGADO', '2021-03-16'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 11.17, 'PAGADO', '2021-08-06'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 22.79, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 11.39, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 11.39, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 23.23, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 11.62, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 11.62, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 23.68, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 11.84, 'PAGADO', '2024-03-25'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 11.84, 'PAGADO', '2024-08-15'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 24.13, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 12.06, 'PAGADO', '2025-03-05'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 12.06, 'PAGADO', '2025-08-06'
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    1230203, 'PARRA', 'QUISPE', 'CARMEN', '1959-07-20',
    'URB.RINCONADA SALCEDO MZ.A LT.16', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-70.00477378020983 -15.883171576500995)'),
    ST_SetSRID(ST_MakePoint(-70.00477378020983, -15.883171576500995), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'RINCONADA-SALCEDO-001', 'URBANO', 'VIVIENDA',
    177.26, 91.97, 16302.6
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 32.61, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 16.3, 'PAGADO', '2021-03-05'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 16.3, 'PAGADO', '2021-08-10'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 33.26, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 16.63, 'PAGADO', '2022-03-06'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 16.63, 'PAGADO', '2022-08-12'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 33.91, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 16.95, 'PAGADO', '2023-03-01'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 16.95, 'PAGADO', '2023-08-01'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 34.56, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 17.28, 'PAGADO', '2024-03-15'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 17.28, 'PAGADO', '2024-08-26'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 35.21, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 17.61, 'PAGADO', '2025-03-03'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 17.61, 'PENDIENTE', NULL
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    1220963, 'CUTIPA', 'QUISPE', 'MARIO', '1960-08-07',
    'URB.RINCONADA SALCEDO MZ.A LT.23', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-70.00518090488977 -15.883195468576522)'),
    ST_SetSRID(ST_MakePoint(-70.00518090488977, -15.883195468576522), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'RINCONADA-SALCEDO-002', 'URBANO', 'VIVIENDA',
    282.32, 81.4, 22980.85
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 45.96, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 22.98, 'PAGADO', '2021-03-09'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 22.98, 'PAGADO', '2021-08-08'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 46.88, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 23.44, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 23.44, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 47.8, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 23.9, 'PAGADO', '2023-03-23'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 23.9, 'PAGADO', '2023-08-10'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 48.72, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 24.36, 'PAGADO', '2024-03-12'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 24.36, 'PAGADO', '2024-08-16'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 49.64, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 24.82, 'PAGADO', '2025-03-27'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 24.82, 'PAGADO', '2025-08-16'
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    1322078, 'HERRERA', 'QUIÑONEZ', 'SOFIO FRANCISCO', '1972-09-30',
    'URB. RINCONADA SALCEDO MZ-D LT-10 RINCONADA SALCEDO', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-70.00478384013697 -15.882139627239413)'),
    ST_SetSRID(ST_MakePoint(-70.00478384013697, -15.882139627239413), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'RINCONADA-SALCEDO-003', 'URBANO', 'VIVIENDA',
    234.96, 119.66, 28115.31
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 56.23, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 28.11, 'PAGADO', '2021-03-10'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 28.11, 'PAGADO', '2021-08-04'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 57.35, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 28.68, 'PAGADO', '2022-03-09'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 28.68, 'PAGADO', '2022-08-01'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 58.48, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 29.24, 'PAGADO', '2023-03-21'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 29.24, 'PAGADO', '2023-08-03'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 59.6, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 29.8, 'PAGADO', '2024-03-25'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 29.8, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 60.73, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 30.36, 'PAGADO', '2025-03-23'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 30.36, 'PAGADO', '2025-08-12'
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    1219617, 'LAUREANO', 'ZIRENA', 'BONIFACIA', '1954-06-05',
    'URB.RINCONADA SALCEDO MZ.R LT.2', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-70.00395704721953 -15.882954199522905)'),
    ST_SetSRID(ST_MakePoint(-70.00395704721953, -15.882954199522905), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'RINCONADA-SALCEDO-004', 'URBANO', 'VIVIENDA',
    241.74, 88.25, 21333.56
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 42.67, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 21.34, 'PAGADO', '2021-03-12'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 21.34, 'PAGADO', '2021-08-15'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 43.52, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 21.76, 'PAGADO', '2022-03-02'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 21.76, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 44.37, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 22.18, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 22.18, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 45.23, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 22.61, 'PAGADO', '2024-03-15'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 22.61, 'PAGADO', '2024-08-03'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 46.08, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 23.04, 'PAGADO', '2025-03-26'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 23.04, 'PENDIENTE', NULL
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    1223760, 'APUCUSI', 'CARREON', 'LIDIA', '1953-08-03',
    'URB. RINCONADA SALCEDO MZ-Ñ LT-02 SAN JUAN', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-70.00434663720026 -15.883515036369374)'),
    ST_SetSRID(ST_MakePoint(-70.00434663720026, -15.883515036369374), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'RINCONADA-SALCEDO-005', 'URBANO', 'COMERCIO',
    247.04, 79.55, 19652.03
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 39.3, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 19.65, 'PAGADO', '2021-03-05'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 19.65, 'PAGADO', '2021-08-06'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 40.09, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 20.05, 'PAGADO', '2022-03-28'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 20.05, 'PAGADO', '2022-08-02'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 40.88, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 20.44, 'PAGADO', '2023-03-28'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 20.44, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 41.66, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 20.83, 'PAGADO', '2024-03-04'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 20.83, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 42.45, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 21.23, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 21.23, 'MOROSO', NULL
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    1286855, 'MAMANI', 'MAMANI', 'HILARIO JUAN', '1962-06-15',
    'URB. RINCONADA SALCEDO A-30', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-70.00401349275828 -15.883284173014983)'),
    ST_SetSRID(ST_MakePoint(-70.00401349275828, -15.883284173014983), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'RINCONADA-SALCEDO-007', 'URBANO', 'COMERCIO',
    131.28, 96.37, 12651.45
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 25.3, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 12.65, 'PAGADO', '2021-03-04'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 12.65, 'PAGADO', '2021-08-12'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 25.81, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 12.9, 'PAGADO', '2022-03-04'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 12.9, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 26.31, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 13.15, 'PAGADO', '2023-03-07'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 13.15, 'PAGADO', '2023-08-01'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 26.82, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 13.41, 'PAGADO', '2024-03-24'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 13.41, 'PAGADO', '2024-08-05'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 27.33, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 13.66, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 13.66, 'MOROSO', NULL
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    1328006, 'CHAIÑA', 'PERCCA', 'RENE AUGUSTO', '1972-05-05',
    'URB. RINCONADA SALCEDO MZ-O LT-09 SAN JUAN', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-70.00526581368656 -15.88387552196362)'),
    ST_SetSRID(ST_MakePoint(-70.00526581368656, -15.88387552196362), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'RINCONADA-SALCEDO-008', 'URBANO', 'COMERCIO',
    227.15, 104.66, 23773.52
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 47.55, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 23.77, 'PAGADO', '2021-03-06'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 23.77, 'PAGADO', '2021-08-14'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 48.5, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 24.25, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 24.25, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 49.45, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 24.73, 'PAGADO', '2023-03-17'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 24.73, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 50.4, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 25.2, 'PAGADO', '2024-03-01'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 25.2, 'PAGADO', '2024-08-24'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 51.35, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 25.68, 'PAGADO', '2025-03-14'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 25.68, 'PAGADO', '2025-08-13'
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    1705618, 'CONDORI', 'AQUINO', 'JUAN', '1975-11-20',
    'URB. RINCONADA SALCEDO I ETAPA MZ-A LT-15 RINCONADA SALCEDO', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-70.00511127318514 -15.884308943698262)'),
    ST_SetSRID(ST_MakePoint(-70.00511127318514, -15.884308943698262), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'RINCONADA-SALCEDO-011', 'URBANO', 'VIVIENDA',
    250.82, 113.4, 28442.99
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 56.89, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 28.45, 'PAGADO', '2021-03-22'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 28.45, 'PAGADO', '2021-08-11'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 58.02, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 29.01, 'PAGADO', '2022-03-27'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 29.01, 'PAGADO', '2022-08-13'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 59.16, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 29.58, 'PAGADO', '2023-03-02'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 29.58, 'PAGADO', '2023-08-02'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 60.3, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 30.15, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 30.15, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 61.44, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 30.72, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 30.72, 'MOROSO', NULL
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    1843718, 'MAMANI', 'WIRACOCHA', 'ROSA LUZ', '1969-07-02',
    'URB. RINCONADA SALCEDO - I ETAPA MZ-D LT-04 SALCEDO', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-70.00350574178829 -15.883706350998542)'),
    ST_SetSRID(ST_MakePoint(-70.00350574178829, -15.883706350998542), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'RINCONADA-SALCEDO-013', 'URBANO', 'COMERCIO',
    294.42, 114.41, 33684.59
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 67.37, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 33.69, 'PAGADO', '2021-03-17'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 33.69, 'PAGADO', '2021-08-08'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 68.72, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 34.36, 'PAGADO', '2022-03-04'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 34.36, 'PAGADO', '2022-08-22'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 70.07, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 35.03, 'PAGADO', '2023-03-14'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 35.03, 'PAGADO', '2023-08-28'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 71.41, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 35.7, 'PAGADO', '2024-03-20'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 35.7, 'PAGADO', '2024-08-20'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 72.76, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 36.38, 'PAGADO', '2025-03-14'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 36.38, 'PENDIENTE', NULL
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    1867798, 'QUISPE', 'VASQUEZ', 'MARIA', '1969-01-29',
    'URB. RINCONADA SALCEDO A-07', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-70.00533680821657 -15.88496511658118)'),
    ST_SetSRID(ST_MakePoint(-70.00533680821657, -15.88496511658118), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'RINCONADA-SALCEDO-014', 'URBANO', 'VIVIENDA',
    272.1, 93.82, 25528.42
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 51.06, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 25.53, 'PAGADO', '2021-03-12'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 25.53, 'PAGADO', '2021-08-21'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 52.08, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 26.04, 'PAGADO', '2022-03-16'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 26.04, 'PAGADO', '2022-08-17'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 53.1, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 26.55, 'PAGADO', '2023-03-14'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 26.55, 'PAGADO', '2023-08-14'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 54.12, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 27.06, 'PAGADO', '2024-03-24'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 27.06, 'PAGADO', '2024-08-01'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 55.14, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 27.57, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 27.57, 'MOROSO', NULL
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    4816763, 'MACHACA', 'PAPA', 'JENNY OFELIA', '1975-07-29',
    'URB RINCONADA SALCEDO MZ-D LT-01', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-70.00496685678289 -15.883604421148128)'),
    ST_SetSRID(ST_MakePoint(-70.00496685678289, -15.883604421148128), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'RINCONADA-SALCEDO-015', 'URBANO', 'VIVIENDA',
    292.31, 104.17, 30449.93
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 60.9, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 30.45, 'PAGADO', '2021-03-14'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 30.45, 'PAGADO', '2021-08-12'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 62.12, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 31.06, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 31.06, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 63.34, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 31.67, 'PAGADO', '2023-03-03'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 31.67, 'PAGADO', '2023-08-22'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 64.55, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 32.27, 'PAGADO', '2024-03-24'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 32.27, 'PAGADO', '2024-08-25'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 65.77, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 32.88, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 32.88, 'MOROSO', NULL
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    24668746, 'FLOREZ', 'ZEGARRA', 'JORGE EDISON', '1952-10-26',
    'URB. RINCONADA SALCEDO MZ.A LTE.08', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-70.00483945129706 -15.88339109023524)'),
    ST_SetSRID(ST_MakePoint(-70.00483945129706, -15.88339109023524), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'RINCONADA-SALCEDO-016', 'URBANO', 'COMERCIO',
    185.87, 112.98, 20999.59
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 42.0, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 21.0, 'PAGADO', '2021-03-20'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 21.0, 'PAGADO', '2021-08-25'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 42.84, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 21.42, 'PAGADO', '2022-03-04'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 21.42, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 43.68, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 21.84, 'PAGADO', '2023-03-20'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 21.84, 'PAGADO', '2023-08-23'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 44.52, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 22.26, 'PAGADO', '2024-03-11'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 22.26, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 45.36, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 22.68, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 22.68, 'MOROSO', NULL
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    41401957, 'GALINDO', 'QUILCA', 'MARIA YSABEL', '1982-05-30',
    'URB. RINCONADA SALCEDO-I ETAPA MZ-R LT-15', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-70.00381967413117 -15.884027608219345)'),
    ST_SetSRID(ST_MakePoint(-70.00381967413117, -15.884027608219345), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'RINCONADA-SALCEDO-018', 'URBANO', 'VIVIENDA',
    136.55, 80.09, 10936.29
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 21.87, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 10.94, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 10.94, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 22.31, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 11.15, 'PAGADO', '2022-03-06'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 11.15, 'PAGADO', '2022-08-15'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 22.75, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 11.38, 'PAGADO', '2023-03-11'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 11.38, 'PAGADO', '2023-08-15'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 23.19, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 11.6, 'PAGADO', '2024-03-08'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 11.6, 'PAGADO', '2024-08-08'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 23.62, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 11.81, 'PAGADO', '2025-03-11'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 11.81, 'PAGADO', '2025-08-17'
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    41575919, 'ALAVE', 'CHATA', 'DANY EVANGELINA', '1982-10-18',
    'URB. RINCONADA SALCEDO LUIS DUEÑAS PERALTA etapa I mz. S lt. 06', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-70.00397440026441 -15.883467378831098)'),
    ST_SetSRID(ST_MakePoint(-70.00397440026441, -15.883467378831098), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'RINCONADA-SALCEDO-019', 'URBANO', 'VIVIENDA',
    285.82, 90.3, 25809.55
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 51.62, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 25.81, 'PAGADO', '2021-03-17'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 25.81, 'PAGADO', '2021-08-17'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 52.65, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 26.32, 'PAGADO', '2022-03-08'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 26.32, 'PAGADO', '2022-08-28'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 53.68, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 26.84, 'PAGADO', '2023-03-07'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 26.84, 'PAGADO', '2023-08-06'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 54.72, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 27.36, 'PAGADO', '2024-03-24'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 27.36, 'PAGADO', '2024-08-22'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 55.75, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 27.88, 'PAGADO', '2025-03-12'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 27.88, 'PAGADO', '2025-08-01'
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    42145173, 'MUSAJA', 'PARRA', 'JUANA JANET', '1982-08-09',
    'URB.RINCONADA SALCEDO MZ.A L-16', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-70.00404684768043 -15.882659778440717)'),
    ST_SetSRID(ST_MakePoint(-70.00404684768043, -15.882659778440717), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'RINCONADA-SALCEDO-020', 'URBANO', 'COMERCIO',
    185.28, 82.33, 15254.1
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 30.51, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 15.26, 'PAGADO', '2021-03-12'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 15.26, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 31.12, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 15.56, 'PAGADO', '2022-03-12'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 15.56, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 31.73, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 15.87, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 15.87, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 32.34, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 16.17, 'PAGADO', '2024-03-02'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 16.17, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 32.95, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 16.48, 'PAGADO', '2025-03-24'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 16.48, 'PENDIENTE', NULL
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    42954895, 'QUISPE', 'OTAZU', 'MARIBEL ASUNTA', '1985-04-30',
    'URB. RINCONADA SALCEDO U-11', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-70.00407757107992 -15.88237548101776)'),
    ST_SetSRID(ST_MakePoint(-70.00407757107992, -15.88237548101776), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'RINCONADA-SALCEDO-022', 'URBANO', 'COMERCIO',
    167.09, 86.0, 14369.74
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 28.74, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 14.37, 'PAGADO', '2021-03-02'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 14.37, 'PAGADO', '2021-08-17'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 29.31, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 14.65, 'PAGADO', '2022-03-10'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 14.65, 'PAGADO', '2022-08-13'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 29.89, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 14.95, 'PAGADO', '2023-03-14'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 14.95, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 30.46, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 15.23, 'PAGADO', '2024-03-06'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 15.23, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 31.04, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 15.52, 'PAGADO', '2025-03-05'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 15.52, 'PAGADO', '2025-08-28'
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    43636690, 'MUSAJA', 'PARRA', 'CARLOS RONALD', '1984-09-24',
    'URB.RINCONADA SALCEDO A-16', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-70.00471469114193 -15.88295682881261)'),
    ST_SetSRID(ST_MakePoint(-70.00471469114193, -15.88295682881261), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'RINCONADA-SALCEDO-023', 'URBANO', 'COMERCIO',
    136.38, 85.15, 11612.76
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 23.23, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 11.62, 'PAGADO', '2021-03-18'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 11.62, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 23.69, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 11.85, 'PAGADO', '2022-03-18'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 11.85, 'PAGADO', '2022-08-19'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 24.16, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 12.08, 'PAGADO', '2023-03-18'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 12.08, 'PAGADO', '2023-08-22'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 24.62, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 12.31, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 12.31, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 25.08, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 12.54, 'PAGADO', '2025-03-16'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 12.54, 'PAGADO', '2025-08-20'
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    44146126, 'LLANOS', 'SILVA', 'WALTER HUGO', '1985-10-18',
    'URB. RINCONADA SALCEDO II ETAPA MZ-G LT-19', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-70.00527015099117 -15.884137459302574)'),
    ST_SetSRID(ST_MakePoint(-70.00527015099117, -15.884137459302574), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'RINCONADA-SALCEDO-025', 'URBANO', 'VIVIENDA',
    165.39, 79.85, 13206.39
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 26.41, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 13.21, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 13.21, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 26.94, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 13.47, 'PAGADO', '2022-03-10'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 13.47, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 27.47, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 13.73, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 13.73, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 28.0, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 14.0, 'PAGADO', '2024-03-08'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 14.0, 'PAGADO', '2024-08-03'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 28.53, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 14.27, 'PAGADO', '2025-03-16'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 14.27, 'PAGADO', '2025-08-27'
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    44372376, 'GUTIERREZ', 'QUENTA', 'HECTOR', '1980-05-24',
    'URB.RINCONADA SALCEDO A-10', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-70.00362641427576 -15.883824566107368)'),
    ST_SetSRID(ST_MakePoint(-70.00362641427576, -15.883824566107368), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'RINCONADA-SALCEDO-027', 'URBANO', 'COMERCIO',
    191.48, 108.07, 20693.24
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 41.39, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 20.7, 'PAGADO', '2021-03-06'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 20.7, 'PAGADO', '2021-08-25'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 42.21, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 21.11, 'PAGADO', '2022-03-21'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 21.11, 'PAGADO', '2022-08-01'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 43.04, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 21.52, 'PAGADO', '2023-03-09'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 21.52, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 43.87, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 21.93, 'PAGADO', '2024-03-15'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 21.93, 'PAGADO', '2024-08-07'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 44.7, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 22.35, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 22.35, 'MOROSO', NULL
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    45217275, 'MOSCOSO', 'LIMA', 'AIVEN YHOSSHIRO', '1988-04-14',
    'URB. RINCONADA SALCEDO SAN JUAN DE DIOS mz. Ñ lt. 09', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-70.00384818569165 -15.882684498477756)'),
    ST_SetSRID(ST_MakePoint(-70.00384818569165, -15.882684498477756), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'RINCONADA-SALCEDO-030', 'URBANO', 'VIVIENDA',
    221.87, 100.71, 22344.53
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 44.69, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 22.34, 'PAGADO', '2021-03-05'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 22.34, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 45.58, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 22.79, 'PAGADO', '2022-03-06'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 22.79, 'PAGADO', '2022-08-04'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 46.48, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 23.24, 'PAGADO', '2023-03-05'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 23.24, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 47.37, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 23.68, 'PAGADO', '2024-03-05'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 23.68, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 48.27, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 24.14, 'PAGADO', '2025-03-24'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 24.14, 'PAGADO', '2025-08-08'
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    45592809, 'HANCO', 'MONTESINOS', 'VICTOR ELISEO', '1989-03-05',
    'URB. RINCONADA SALCEDO A-31', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-70.00489490818609 -15.884081574968205)'),
    ST_SetSRID(ST_MakePoint(-70.00489490818609, -15.884081574968205), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'RINCONADA-SALCEDO-031', 'URBANO', 'VIVIENDA',
    232.9, 92.18, 21468.72
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 42.94, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 21.47, 'PAGADO', '2021-03-07'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 21.47, 'PAGADO', '2021-08-26'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 43.79, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 21.89, 'PAGADO', '2022-03-26'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 21.89, 'PAGADO', '2022-08-24'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 44.66, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 22.33, 'PAGADO', '2023-03-17'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 22.33, 'PAGADO', '2023-08-19'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 45.51, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 22.75, 'PAGADO', '2024-03-01'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 22.75, 'PAGADO', '2024-08-26'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 46.37, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 23.18, 'PAGADO', '2025-03-04'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 23.18, 'PAGADO', '2025-08-25'
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    45870089, 'NINA', 'QUISPE', 'ADDERLY EUSEBIO', '1989-08-21',
    'URB. RINCONADA SALCEDO MZ. A LT. 6', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-70.0043634279936 -15.882567474319629)'),
    ST_SetSRID(ST_MakePoint(-70.0043634279936, -15.882567474319629), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'RINCONADA-SALCEDO-032', 'URBANO', 'VIVIENDA',
    121.89, 92.56, 11282.14
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 22.56, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 11.28, 'PAGADO', '2021-03-21'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 11.28, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 23.02, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 11.51, 'PAGADO', '2022-03-25'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 11.51, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 23.47, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 11.73, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 11.73, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 23.92, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 11.96, 'PAGADO', '2024-03-13'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 11.96, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 24.37, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 12.19, 'PAGADO', '2025-03-04'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 12.19, 'PAGADO', '2025-08-05'
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    46385028, 'MOSCOSO', 'LIMA', 'FREDDY EDHER', '1990-03-14',
    'URB RINCONADA SALCEDO - I ETAPA MZ-Ñ LT-09 SAN JUAN DE DIOS', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-70.00539345961575 -15.883347471916878)'),
    ST_SetSRID(ST_MakePoint(-70.00539345961575, -15.883347471916878), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'RINCONADA-SALCEDO-033', 'URBANO', 'COMERCIO',
    149.3, 90.2, 13466.86
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 26.93, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 13.46, 'PAGADO', '2021-03-15'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 13.46, 'PAGADO', '2021-08-28'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 27.47, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 13.73, 'PAGADO', '2022-03-12'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 13.73, 'PAGADO', '2022-08-14'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 28.01, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 14.01, 'PAGADO', '2023-03-09'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 14.01, 'PAGADO', '2023-08-16'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 28.55, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 14.28, 'PAGADO', '2024-03-23'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 14.28, 'PAGADO', '2024-08-27'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 29.09, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 14.54, 'PAGADO', '2025-03-08'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 14.54, 'PAGADO', '2025-08-15'
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    46877765, 'PALOMINO', 'SAIRITUPA', 'MARY', '1992-03-08',
    'URB RINCONADA SALCEDO - II ETAPA MZ-J LT-07', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-70.00552020604346 -15.884382587223929)'),
    ST_SetSRID(ST_MakePoint(-70.00552020604346, -15.884382587223929), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'RINCONADA-SALCEDO-034', 'URBANO', 'COMERCIO',
    269.12, 92.98, 25022.78
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 50.05, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 25.02, 'PAGADO', '2021-03-03'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 25.02, 'PAGADO', '2021-08-20'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 51.05, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 25.52, 'PAGADO', '2022-03-09'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 25.52, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 52.05, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 26.02, 'PAGADO', '2023-03-17'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 26.02, 'PAGADO', '2023-08-11'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 53.05, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 26.52, 'PAGADO', '2024-03-18'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 26.52, 'PAGADO', '2024-08-02'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 54.05, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 27.02, 'PAGADO', '2025-03-27'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 27.02, 'PAGADO', '2025-08-27'
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    47456404, 'QUISPE', 'HUISA', 'JESUS MANUEL', '1991-12-25',
    'URB RINCONADA SALCEDO - I ETAPA MZ-U LT-05 CHIMU', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-70.00425735877916 -15.882907156312625)'),
    ST_SetSRID(ST_MakePoint(-70.00425735877916, -15.882907156312625), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'RINCONADA-SALCEDO-035', 'URBANO', 'COMERCIO',
    174.91, 72.5, 12680.98
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 25.36, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 12.68, 'PAGADO', '2021-03-28'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 12.68, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 25.87, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 12.94, 'PAGADO', '2022-03-26'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 12.94, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 26.38, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 13.19, 'PAGADO', '2023-03-22'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 13.19, 'PAGADO', '2023-08-10'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 26.88, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 13.44, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 13.44, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 27.39, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 13.7, 'PAGADO', '2025-03-15'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 13.7, 'PAGADO', '2025-08-17'
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    70420965, 'LAURA', 'GONZALES', 'ERIKA LOURDES', '1989-12-16',
    'URB. RINCONADA SALCEDO MZ-A LT-19 CHIMU', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-70.0035822961973 -15.884162773210578)'),
    ST_SetSRID(ST_MakePoint(-70.0035822961973, -15.884162773210578), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'RINCONADA-SALCEDO-036', 'URBANO', 'COMERCIO',
    296.45, 101.12, 29977.02
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 59.95, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 29.98, 'PAGADO', '2021-03-07'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 29.98, 'PAGADO', '2021-08-20'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 61.15, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 30.57, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 30.57, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 62.35, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 31.18, 'PAGADO', '2023-03-07'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 31.18, 'PAGADO', '2023-08-25'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 63.55, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 31.77, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 31.77, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 64.75, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 32.38, 'PAGADO', '2025-03-20'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 32.38, 'PENDIENTE', NULL
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    71346755, 'CACSI', 'QUISPE', 'BLANCA MERCEDES', '1994-11-05',
    'URB. RINCONADA SALCEDO MZ A LT 7', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-70.00387560058351 -15.883605411383536)'),
    ST_SetSRID(ST_MakePoint(-70.00387560058351, -15.883605411383536), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'RINCONADA-SALCEDO-037', 'URBANO', 'COMERCIO',
    153.58, 101.11, 15528.47
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 31.06, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 15.53, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 15.53, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 31.68, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 15.84, 'PAGADO', '2022-03-28'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 15.84, 'PAGADO', '2022-08-05'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 32.3, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 16.15, 'PAGADO', '2023-03-06'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 16.15, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 32.92, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 16.46, 'PAGADO', '2024-03-26'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 16.46, 'PAGADO', '2024-08-23'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 33.54, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 16.77, 'PAGADO', '2025-03-26'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 16.77, 'PAGADO', '2025-08-19'
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    71388754, 'MACHACA', 'PANDIA', 'RUIZ', '2000-03-22',
    'URB. RINCONADA SALCEDO MZ L LT 9', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-70.00320780882491 -15.88249626193459)'),
    ST_SetSRID(ST_MakePoint(-70.00320780882491, -15.88249626193459), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'RINCONADA-SALCEDO-038', 'URBANO', 'VIVIENDA',
    252.26, 78.47, 19794.84
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 39.59, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 19.8, 'PAGADO', '2021-03-11'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 19.8, 'PAGADO', '2021-08-25'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 40.38, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 20.19, 'PAGADO', '2022-03-12'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 20.19, 'PAGADO', '2022-08-25'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 41.17, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 20.59, 'PAGADO', '2023-03-01'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 20.59, 'PAGADO', '2023-08-05'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 41.97, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 20.98, 'PAGADO', '2024-03-02'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 20.98, 'PAGADO', '2024-08-07'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 42.76, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 21.38, 'PAGADO', '2025-03-10'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 21.38, 'PAGADO', '2025-08-23'
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    71348858, 'NINA', 'QUISPE', 'DANTE DANIEL', '1994-06-10',
    'URB RINCONADA SALCEDO MZ A LT 6', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-70.00322319409145 -15.882773579130133)'),
    ST_SetSRID(ST_MakePoint(-70.00322319409145, -15.882773579130133), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'RINCONADA-SALCEDO-039', 'URBANO', 'VIVIENDA',
    224.72, 99.54, 22368.63
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 44.74, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 22.37, 'PAGADO', '2021-03-01'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 22.37, 'PAGADO', '2021-08-19'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 45.63, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 22.82, 'PAGADO', '2022-03-20'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 22.82, 'PAGADO', '2022-08-26'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 46.53, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 23.27, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 23.27, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 47.42, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 23.71, 'PAGADO', '2024-03-10'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 23.71, 'PAGADO', '2024-08-04'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 48.31, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 24.16, 'PAGADO', '2025-03-28'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 24.16, 'PAGADO', '2025-08-03'
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    76654719, 'LLANO', 'PEÑALOZA', 'YENNIFER EMILI', '2000-06-29',
    'URB RINCONADA SALCEDO - I ETAPA MZ-V LT-20 27 DE JULIO', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-70.00526838290878 -15.884430437719324)'),
    ST_SetSRID(ST_MakePoint(-70.00526838290878, -15.884430437719324), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'RINCONADA-SALCEDO-040', 'URBANO', 'COMERCIO',
    276.59, 118.85, 32872.72
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 65.75, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 32.88, 'PAGADO', '2021-03-11'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 32.88, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 67.06, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 33.53, 'PAGADO', '2022-03-28'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 33.53, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 68.37, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 34.19, 'PAGADO', '2023-03-09'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 34.19, 'PAGADO', '2023-08-09'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 69.69, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 34.84, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 34.84, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 71.01, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 35.51, 'PAGADO', '2025-03-25'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 35.51, 'PENDIENTE', NULL
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    77507930, 'MIRAVAL', 'ATAHUACHI', 'NORA', '1999-10-24',
    'URB. RINCONADA SALCEDO - I ETAPA MZ-T LT-01 27 DE JULIO', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-70.0035204067419 -15.88321328003724)'),
    ST_SetSRID(ST_MakePoint(-70.0035204067419, -15.88321328003724), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'RINCONADA-SALCEDO-041', 'URBANO', 'COMERCIO',
    254.01, 119.76, 30420.24
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 60.84, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 30.42, 'PAGADO', '2021-03-20'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 30.42, 'PAGADO', '2021-08-07'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 62.06, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 31.03, 'PAGADO', '2022-03-06'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 31.03, 'PAGADO', '2022-08-08'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 63.27, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 31.64, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 31.64, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 64.49, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 32.24, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 32.24, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 65.71, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 32.85, 'PAGADO', '2025-03-06'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 32.85, 'PAGADO', '2025-08-17'
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    77913554, 'MENDOZA', 'FLORES', 'VELISE', '1996-01-03',
    'URB.RINCONADA SALCEDO MZ-S LT-10', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-70.00327941958568 -15.883038217014866)'),
    ST_SetSRID(ST_MakePoint(-70.00327941958568, -15.883038217014866), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'RINCONADA-SALCEDO-042', 'URBANO', 'COMERCIO',
    184.2, 107.44, 19790.45
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 39.58, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 19.79, 'PAGADO', '2021-03-13'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 19.79, 'PAGADO', '2021-08-09'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 40.37, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 20.18, 'PAGADO', '2022-03-16'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 20.18, 'PAGADO', '2022-08-24'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 41.17, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 20.59, 'PAGADO', '2023-03-16'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 20.59, 'PAGADO', '2023-08-14'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 41.96, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 20.98, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 20.98, 'MOROSO', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 42.75, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 21.38, 'PAGADO', '2025-03-25'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 21.38, 'PAGADO', '2025-08-22'
);

INSERT INTO contribuyente (
    dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
    geom_geog, geom_geom
)
VALUES (
    80062630, 'CABALLERO', 'QUISPE', 'ROSA MARIA', '1966-10-14',
    'URB.RINCONADA SALCEDO', 'PUNO-PUNO-PUNO',
    ST_GeogFromText('SRID=4326;POINT(-70.00503947894951 -15.883800275387472)'),
    ST_SetSRID(ST_MakePoint(-70.00503947894951, -15.883800275387472), 4326)
);

SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'));

INSERT INTO predio (
    id_contribuyente, cod_predio, tipo, uso, area_m2,
    valor_arancelario_m2, autovaluo
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('contribuyente','id_contribuyente'))),
    'RINCONADA-SALCEDO-043', 'URBANO', 'VIVIENDA',
    208.67, 110.75, 23110.2
);

SELECT currval(pg_get_serial_sequence('predio','id_predio'));

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2021, 0.002, 46.22, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 23.11, 'PAGADO', '2021-03-18'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 23.11, 'PAGADO', '2021-08-02'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2022, 0.002, 47.15, 'PENDIENTE'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 23.57, 'PAGADO', '2022-03-12'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 23.57, 'PENDIENTE', NULL
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2023, 0.002, 48.07, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 24.04, 'PAGADO', '2023-03-05'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 24.04, 'PAGADO', '2023-08-01'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2024, 0.002, 49.0, 'PAGADO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 24.5, 'PAGADO', '2024-03-27'
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 24.5, 'PAGADO', '2024-08-04'
);

INSERT INTO periodo_pago (
    id_predio, anio, alicuota, importe_anual, estado_general
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('predio','id_predio'))),
    2025, 0.002, 49.92, 'MOROSO'
);

SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'));

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    1, 24.96, 'MOROSO', NULL
);

INSERT INTO cuota (
    id_periodo, semestre, monto, estado, fecha_pago
)
VALUES (
    (SELECT currval(pg_get_serial_sequence('periodo_pago','id_periodo'))),
    2, 24.96, 'MOROSO', NULL
);
