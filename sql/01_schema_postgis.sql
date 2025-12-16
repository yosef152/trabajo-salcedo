CREATE EXTENSION IF NOT EXISTS postgis;

---------------------------------------------------------
-- CONTRIBUYENTE
---------------------------------------------------------
CREATE TABLE contribuyente (
    id_contribuyente SERIAL PRIMARY KEY,
    dni BIGINT UNIQUE NOT NULL,
    ap_pat VARCHAR(50),
    ap_mat VARCHAR(50),
    nombres VARCHAR(100),
    fecha_nac DATE,
    direccion TEXT,
    ubigeo_dir VARCHAR(100),
    geom_geog GEOGRAPHY(POINT,4326) NOT NULL,
    geom_geom GEOMETRY(POINT,4326) NOT NULL
);

CREATE INDEX idx_contribuyente_geog ON contribuyente USING GIST (geom_geog);
CREATE INDEX idx_contribuyente_geom ON contribuyente USING GIST (geom_geom);

---------------------------------------------------------
-- PREDIO (sin geometría)
---------------------------------------------------------
CREATE TABLE predio (
    id_predio SERIAL PRIMARY KEY,
    id_contribuyente INT REFERENCES contribuyente(id_contribuyente) ON DELETE CASCADE,
    cod_predio VARCHAR(50),
    tipo VARCHAR(50),
    uso VARCHAR(50),
    area_m2 DECIMAL(10,2),
    valor_arancelario_m2 DECIMAL(10,2),
    autovaluo DECIMAL(10,2)
);

---------------------------------------------------------
-- PERIODO PAGO
---------------------------------------------------------
CREATE TABLE periodo_pago (
    id_periodo SERIAL PRIMARY KEY,
    id_predio INT REFERENCES predio(id_predio) ON DELETE CASCADE,
    anio INT,
    alicuota DECIMAL(6,4),
    importe_anual DECIMAL(10,2),
    estado_general VARCHAR(50)
);

---------------------------------------------------------
-- CUOTA
---------------------------------------------------------
CREATE TABLE cuota (
    id_cuota SERIAL PRIMARY KEY,
    id_periodo INT REFERENCES periodo_pago(id_periodo) ON DELETE CASCADE,
    semestre INT CHECK (semestre IN (1,2)),
    monto DECIMAL(10,2),
    estado VARCHAR(50),
    fecha_pago DATE
);
