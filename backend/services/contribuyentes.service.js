import pool from "../db/connection.js";

/* =======================================================
   OBTENER TODOS LOS CONTRIBUYENTES
======================================================= */
export const getAllContribuyentes = async () => {
    const query = `
        SELECT 
            id_contribuyente,
            dni,
            ap_pat,
            ap_mat,
            nombres,
            fecha_nac,
            direccion,
            ubigeo_dir,
            ST_Y(geom_geom) AS lat,
            ST_X(geom_geom) AS lon
        FROM contribuyente
        ORDER BY id_contribuyente;
    `;
    const result = await pool.query(query);
    return result.rows;
};

/* =======================================================
   OBTENER CONTRIBUYENTE POR ID  (CORREGIDO)
======================================================= */
export const getContribuyenteById = async (id) => {
    const query = `
        SELECT 
            id_contribuyente,
            dni,
            ap_pat,
            ap_mat,
            nombres,
            fecha_nac,
            direccion,
            ubigeo_dir,
            ST_Y(geom_geom) AS lat,
            ST_X(geom_geom) AS lon
        FROM contribuyente
        WHERE id_contribuyente = $1;
    `;
    const result = await pool.query(query, [id]);
    return result.rows[0] || null;
};

/* =======================================================
   OBTENER CONTRIBUYENTE POR DNI  (CORREGIDO)
======================================================= */
export const getContribuyenteByDNI = async (dni) => {
    const query = `
        SELECT 
            id_contribuyente,
            dni,
            ap_pat,
            ap_mat,
            nombres,
            fecha_nac,
            direccion,
            ubigeo_dir,
            ST_Y(geom_geom) AS lat,
            ST_X(geom_geom) AS lon
        FROM contribuyente
        WHERE dni = $1;
    `;
    const result = await pool.query(query, [dni]);
    return result.rows[0] || null;
};

/* =======================================================
   BÚSQUEDA AVANZADA
======================================================= */
export const buscarContribuyentes = async (texto) => {
    const query = `
        SELECT 
            id_contribuyente,
            dni,
            ap_pat,
            ap_mat,
            nombres,
            direccion,
            ubigeo_dir,
            ST_Y(geom_geom) AS lat,
            ST_X(geom_geom) AS lon
        FROM contribuyente
        WHERE 
            dni::text ILIKE $1 OR
            ap_pat ILIKE $1 OR
            ap_mat ILIKE $1 OR
            nombres ILIKE $1
        ORDER BY ap_pat, ap_mat, nombres;
    `;

    const result = await pool.query(query, [`%${texto}%`]);
    return result.rows;
};

/* =======================================================
   CREAR CONTRIBUYENTE
======================================================= */
export const createContribuyente = async (data) => {
    const {
        dni,
        ap_pat,
        ap_mat,
        nombres,
        fecha_nac,
        direccion,
        ubigeo_dir,
        lat,
        lon
    } = data;

    const query = `
        INSERT INTO contribuyente
        (dni, ap_pat, ap_mat, nombres, fecha_nac, direccion, ubigeo_dir,
         geom_geog, geom_geom)
        VALUES
        ($1,$2,$3,$4,$5,$6,$7,
         ST_SetSRID(ST_MakePoint($8,$9),4326)::geography,
         ST_SetSRID(ST_MakePoint($8,$9),4326))
        RETURNING 
            id_contribuyente,
            dni,
            ap_pat,
            ap_mat,
            nombres,
            fecha_nac,
            direccion,
            ubigeo_dir,
            ST_Y(geom_geom) AS lat,
            ST_X(geom_geom) AS lon;
    `;

    const result = await pool.query(query, [
        dni, ap_pat, ap_mat, nombres,
        fecha_nac, direccion, ubigeo_dir,
        lon, lat
    ]);

    return result.rows[0];
};

/* =======================================================
   ACTUALIZAR CONTRIBUYENTE
======================================================= */
export const updateContribuyente = async (id, data) => {
    const {
        dni,
        ap_pat,
        ap_mat,
        nombres,
        fecha_nac,
        direccion,
        ubigeo_dir,
        lat,
        lon
    } = data;

    const query = `
        UPDATE contribuyente SET
            dni = $1,
            ap_pat = $2,
            ap_mat = $3,
            nombres = $4,
            fecha_nac = $5,
            direccion = $6,
            ubigeo_dir = $7,
            geom_geog = ST_SetSRID(ST_MakePoint($8,$9),4326)::geography,
            geom_geom = ST_SetSRID(ST_MakePoint($8,$9),4326)
        WHERE id_contribuyente = $10
        RETURNING 
            id_contribuyente,
            dni,
            ap_pat,
            ap_mat,
            nombres,
            fecha_nac,
            direccion,
            ubigeo_dir,
            ST_Y(geom_geom) AS lat,
            ST_X(geom_geom) AS lon;
    `;

    const result = await pool.query(query, [
        dni, ap_pat, ap_mat, nombres,
        fecha_nac, direccion, ubigeo_dir,
        lon, lat,
        id
    ]);

    return result.rows[0] || null;
};

/* =======================================================
   ELIMINAR CONTRIBUYENTE
======================================================= */
export const deleteContribuyente = async (id) => {
    const result = await pool.query(
        `DELETE FROM contribuyente WHERE id_contribuyente = $1 RETURNING *`,
        [id]
    );

    return result.rows[0] || null;
};

/* =======================================================
   PREDIOS DEL CONTRIBUYENTE
======================================================= */
export const getPrediosByContribuyente = async (id_contribuyente) => {
    const query = `
        SELECT *
        FROM predio
        WHERE id_contribuyente = $1
        ORDER BY id_predio;
    `;
    const result = await pool.query(query, [id_contribuyente]);
    return result.rows;
};

/* =======================================================
   DEUDA TOTAL DEL CONTRIBUYENTE
======================================================= */
export const getDeudaTotal = async (id_contribuyente) => {
    const query = `
        SELECT SUM(c.monto) AS deuda_total
        FROM cuota c
        INNER JOIN periodo_pago p ON c.id_periodo = p.id_periodo
        INNER JOIN predio pr ON pr.id_predio = p.id_predio
        WHERE pr.id_contribuyente = $1
          AND c.estado != 'PAGADO';
    `;
    const result = await pool.query(query, [id_contribuyente]);
    return result.rows[0].deuda_total || 0;
};

/* =======================================================
   DISTANCIA ENTRE DOS CONTRIBUYENTES (geography)
======================================================= */
export const calcularDistancia = async (dni1, dni2) => {
    const query = `
        SELECT 
            ST_Distance(
                c1.geom_geog,
                c2.geom_geog
            ) AS distancia_metros
        FROM contribuyente c1, contribuyente c2
        WHERE c1.dni = $1 AND c2.dni = $2;
    `;

    const result = await pool.query(query, [dni1, dni2]);
    return result.rows[0].distancia_metros;
};


/* =======================================================
   Obtener lista para el mapa (con estado real)
======================================================= */
export const getContribuyentesMapa = async (anio = null) => {

    const q = `
        SELECT 
            id_contribuyente AS id,
            dni,
            ap_pat,
            ap_mat,
            nombres,
            ST_Y(geom_geom) AS lat,
            ST_X(geom_geom) AS lon
        FROM contribuyente
        ORDER BY id_contribuyente;
    `;
    
    const result = await pool.query(q);
    const lista = result.rows;

    // Agregar estado dinámico
    for (const c of lista) {
        c.estado = await getEstadoContribuyente(c.id, anio);
    }

    return lista;
};


export const getEstadoContribuyente = async (id_contribuyente, anio = null) => {

    // 1) MOROSO → deuda en años pasados
    const qMoroso = `
        SELECT COUNT(*) AS pendientes_antiguas
        FROM cuota c
        JOIN periodo_pago p ON c.id_periodo = p.id_periodo
        JOIN predio pr ON pr.id_predio = p.id_predio
        WHERE pr.id_contribuyente = $1
        AND c.estado = 'PENDIENTE'
        AND ($2::INT IS NULL OR p.anio < $2::INT);
    `;
    const r1 = await pool.query(qMoroso, [id_contribuyente, anio]);

    if (Number(r1.rows[0].pendientes_antiguas) > 0)
        return "MOROSO";

    // 2) PENDIENTE → deuda del año filtrado
    const qPend = `
        SELECT COUNT(*) AS pendientes_actual
        FROM cuota c
        JOIN periodo_pago p ON c.id_periodo = p.id_periodo
        JOIN predio pr ON pr.id_predio = p.id_predio
        WHERE pr.id_contribuyente = $1
        AND c.estado = 'PENDIENTE'
        AND ($2::INT IS NULL OR p.anio = $2::INT);
    `;
    const r2 = await pool.query(qPend, [id_contribuyente, anio]);

    if (Number(r2.rows[0].pendientes_actual) > 0)
        return "PENDIENTE";

    return "PAGADO";
};
