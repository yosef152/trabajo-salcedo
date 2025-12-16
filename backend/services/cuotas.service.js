import pool from "../db/connection.js";

/* =======================================================
   GET: todas las cuotas
======================================================= */
export const getAllCuotas = async () => {
    const query = `
        SELECT c.*, p.anio, pr.cod_predio
        FROM cuota c
        LEFT JOIN periodo_pago p ON c.id_periodo = p.id_periodo
        LEFT JOIN predio pr ON p.id_predio = pr.id_predio
        ORDER BY c.id_cuota;
    `;
    const res = await pool.query(query);
    return res.rows;
};

/* =======================================================
   GET: cuota por ID
======================================================= */
export const getCuotaById = async (id_cuota) => {
    const res = await pool.query(
        `SELECT * FROM cuota WHERE id_cuota = $1`,
        [id_cuota]
    );
    return res.rows[0] || null;
};

/* =======================================================
   POST: crear cuota manual
======================================================= */
export const createCuota = async (body) => {
    const { id_periodo, semestre, monto, estado } = body;

    const res = await pool.query(
        `
        INSERT INTO cuota (id_periodo, semestre, monto, estado)
        VALUES ($1,$2,$3,$4)
        RETURNING *;
        `,
        [id_periodo, semestre, monto, estado || "PENDIENTE"]
    );

    return res.rows[0];
};

/* =======================================================
   PUT: actualizar cuota
======================================================= */
export const updateCuota = async (id_cuota, body) => {
    const { semestre, monto, estado, fecha_pago } = body;

    const res = await pool.query(
        `
        UPDATE cuota SET
            semestre = $1,
            monto = $2,
            estado = $3,
            fecha_pago = $4
        WHERE id_cuota = $5
        RETURNING *;
        `,
        [semestre, monto, estado, fecha_pago, id_cuota]
    );

    return res.rows[0] || null;
};

/* =======================================================
   DELETE: eliminar cuota
======================================================= */
export const deleteCuota = async (id_cuota) => {
    const res = await pool.query(
        `DELETE FROM cuota WHERE id_cuota = $1 RETURNING *`,
        [id_cuota]
    );
    return res.rows[0] || null;
};

/* =======================================================
   --Pagar una cuota
======================================================= */
export const pagarCuota = async (id_cuota) => {
    // 1) Validar existencia
    const cuotaRes = await pool.query(
        `SELECT * FROM cuota WHERE id_cuota = $1`,
        [id_cuota]
    );

    if (cuotaRes.rows.length === 0) {
        throw new Error("La cuota no existe");
    }

    const cuota = cuotaRes.rows[0];

    if (cuota.estado === "PAGADO") {
        throw new Error("Esta cuota ya fue pagada");
    }

    // 2) Actualizar estado
    const update = await pool.query(
        `
        UPDATE cuota
        SET estado = 'PAGADO', fecha_pago = NOW()
        WHERE id_cuota = $1
        RETURNING *;
        `,
        [id_cuota]
    );

    // 3) Actualizar estado del periodo
    await actualizarEstadoPeriodo(cuota.id_periodo);

    return update.rows[0];
};

/* =======================================================
   --Actualizar estado del periodo
======================================================= */
export const actualizarEstadoPeriodo = async (id_periodo) => {
    const cuotas = await pool.query(
        `SELECT estado FROM cuota WHERE id_periodo = $1`,
        [id_periodo]
    );

    const todasPagadas = cuotas.rows.every((c) => c.estado === "PAGADO");

    const nuevoEstado = todasPagadas ? "PAGADO" : "PENDIENTE";

    await pool.query(
        `
        UPDATE periodo_pago
        SET estado_general = $1
        WHERE id_periodo = $2;
        `,
        [nuevoEstado, id_periodo]
    );

    return nuevoEstado;
};

/* =======================================================
   -- Deuda total del contribuyente
======================================================= */
export const obtenerDeudaTotal = async (id_contribuyente) => {
    const query = `
        SELECT COALESCE(SUM(c.monto), 0) AS deuda_total
        FROM cuota c
        INNER JOIN periodo_pago p ON c.id_periodo = p.id_periodo
        INNER JOIN predio pr ON p.id_predio = pr.id_predio
        WHERE pr.id_contribuyente = $1
        AND c.estado = 'PENDIENTE';
    `;

    const res = await pool.query(query, [id_contribuyente]);
    return Number(res.rows[0].deuda_total) || 0;
};

/* =======================================================
   --Historial de pagos del predio
======================================================= */
export const historialPagos = async (id_predio) => {
    const query = `
        SELECT 
            c.id_cuota,
            c.semestre,
            c.monto,
            c.estado,
            c.fecha_pago,
            p.anio
        FROM cuota c
        INNER JOIN periodo_pago p ON c.id_periodo = p.id_periodo
        WHERE p.id_predio = $1
        ORDER BY p.anio, c.semestre;
    `;

    const res = await pool.query(query, [id_predio]);
    return res.rows;
};

/* =======================================================
   -- Deuda total (versión completa)
======================================================= */
export async function obtenerDeudaTotalContribuyente(id_contribuyente) {
    const query = `
        SELECT COALESCE(SUM(c.monto), 0) AS deuda_total
        FROM cuota c
        INNER JOIN periodo_pago p ON c.id_periodo = p.id_periodo
        INNER JOIN predio pr ON p.id_predio = pr.id_predio
        WHERE pr.id_contribuyente = $1
        AND c.estado = 'PENDIENTE';
    `;

    const result = await pool.query(query, [id_contribuyente]);
    return Number(result.rows[0].deuda_total) || 0;
}

/* =======================================================
   -- Historial de pagos del contribuyente
======================================================= */
export async function historialPagosContribuyente(id_contribuyente) {
    const query = `
        SELECT 
            c.id_cuota,
            c.semestre,
            c.monto,
            c.fecha_pago,
            c.estado,
            p.anio,
            pr.cod_predio
        FROM cuota c
        INNER JOIN periodo_pago p ON c.id_periodo = p.id_periodo
        INNER JOIN predio pr ON p.id_predio = pr.id_predio
        WHERE pr.id_contribuyente = $1
        ORDER BY p.anio DESC, c.semestre DESC;
    `;

    const result = await pool.query(query, [id_contribuyente]);
    return result.rows;
};

/* =======================================================
   Cuotas del contribuyente (opcional: por año)
======================================================= */
export const getCuotasByContribuyente = async (id_contribuyente, anio = null) => {
    const params = [id_contribuyente];
    let filter = "";

    if (anio) {
        params.push(anio);
        filter = "AND p.anio = $2";
    }

    const query = `
        SELECT 
            c.id_cuota,
            c.semestre,
            c.monto,
            c.estado,
            c.fecha_pago,
            p.anio,
            pr.cod_predio
        FROM cuota c
        JOIN periodo_pago p ON c.id_periodo = p.id_periodo
        JOIN predio pr ON p.id_predio = pr.id_predio
        WHERE pr.id_contribuyente = $1
        ${filter}
        ORDER BY p.anio, c.semestre;
    `;

    const res = await pool.query(query, params);
    return res.rows;
};

/* =======================================================
   Estado del contribuyente
======================================================= */
export const getEstadoContribuyente = async (id_contribuyente, anio = null) => {
    const params = [id_contribuyente];
    let filter = "";

    if (anio) {
        params.push(anio);
        filter = "AND p.anio = $2";
    }

    const query = `
        SELECT
            SUM(CASE WHEN c.estado = 'MOROSO' THEN 1 ELSE 0 END) AS morosos,
            SUM(CASE WHEN c.estado = 'PENDIENTE' THEN 1 ELSE 0 END) AS pendientes,
            SUM(CASE WHEN c.estado = 'PAGADO' THEN 1 ELSE 0 END) AS pagados
        FROM cuota c
        JOIN periodo_pago p ON c.id_periodo = p.id_periodo
        JOIN predio pr ON pr.id_predio = p.id_predio
        WHERE pr.id_contribuyente = $1
        ${filter};
    `;

    const result = await pool.query(query, params);
    const row = result.rows[0];

    if (row.morosos > 0) return "MOROSO";
    if (row.pendientes > 0) return "PENDIENTE";
    if (row.pagados > 0) return "PAGADO";
    return "SIN DATOS";
};

/* =======================================================
   Resumen anual
======================================================= */
export const resumenAnualContribuyente = async (id_contribuyente, anio) => {
    const query = `
        SELECT 
            p.anio,
            COUNT(*) AS total_cuotas,
            SUM(CASE WHEN c.estado = 'PAGADO' THEN 1 ELSE 0 END) AS pagadas,
            SUM(CASE WHEN c.estado = 'PENDIENTE' THEN 1 ELSE 0 END) AS pendientes,
            SUM(CASE WHEN c.estado = 'MOROSO' THEN 1 ELSE 0 END) AS morosas,
            SUM(c.monto) AS monto_total
        FROM cuota c
        JOIN periodo_pago p ON c.id_periodo = p.id_periodo
        JOIN predio pr ON pr.id_predio = p.id_predio
        WHERE pr.id_contribuyente = $1
        AND p.anio = $2
        GROUP BY p.anio;
    `;

    const result = await pool.query(query, [id_contribuyente, anio]);
    return result.rows[0] || null;
};

/* =======================================================
   Cuotas vencidas
======================================================= */
export const getCuotasVencidasContribuyente = async (id_contribuyente) => {
    const query = `
        SELECT 
            c.*, p.anio, pr.cod_predio
        FROM cuota c
        JOIN periodo_pago p ON c.id_periodo = p.id_periodo
        JOIN predio pr ON p.id_predio = pr.id_predio
        WHERE pr.id_contribuyente = $1
        AND c.estado != 'PAGADO'
        AND c.fecha_pago IS NULL;
    `;
    const result = await pool.query(query, [id_contribuyente]);
    return result.rows;
};
