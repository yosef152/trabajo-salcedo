import pool from "../db/connection.js";

/* ============================================================
 -- CRUD BÁSICO
============================================================ */

export const getAllPredios = async () => {
    const result = await pool.query(`SELECT * FROM predio ORDER BY id_predio`);
    return result.rows;
};

export const getPredioById = async (id) => {
    const result = await pool.query(
        `SELECT * FROM predio WHERE id_predio=$1`,
        [id]
    );
    return result.rows[0] || null;
};

export const createPredio = async ({ id_contribuyente, cod_predio, tipo, uso, area_m2, valor_arancelario_m2 }) => {
    const autovaluo = Number(area_m2) * Number(valor_arancelario_m2);

    const result = await pool.query(
        `INSERT INTO predio
        (id_contribuyente, cod_predio, tipo, uso, area_m2, valor_arancelario_m2, autovaluo)
        VALUES ($1,$2,$3,$4,$5,$6,$7)
        RETURNING *`,
        [id_contribuyente, cod_predio, tipo, uso, area_m2, valor_arancelario_m2, autovaluo]
    );

    return result.rows[0];
};

export const updatePredio = async (id, data) => {
    const { id_contribuyente, cod_predio, tipo, uso, area_m2, valor_arancelario_m2 } = data;

    const autovaluo = Number(area_m2) * Number(valor_arancelario_m2);

    const result = await pool.query(
        `UPDATE predio SET
            id_contribuyente=$1,
            cod_predio=$2,
            tipo=$3,
            uso=$4,
            area_m2=$5,
            valor_arancelario_m2=$6,
            autovaluo=$7
         WHERE id_predio=$8
         RETURNING *`,
        [id_contribuyente, cod_predio, tipo, uso, area_m2, valor_arancelario_m2, autovaluo, id]
    );

    return result.rows[0] || null;
};

export const deletePredio = async (id) => {
    const result = await pool.query(
        `DELETE FROM predio WHERE id_predio=$1 RETURNING *`,
        [id]
    );
    return result.rows[0] || null;
};

/* ============================================================
   --OBTENER PERIODOS DEL PREDIO
============================================================ */

export const getPeriodosByPredio = async (id_predio) => {
    const result = await pool.query(
        `SELECT * FROM periodo_pago WHERE id_predio=$1 ORDER BY anio`,
        [id_predio]
    );
    return result.rows;
};

/* ============================================================
   -- CREAR PERIODOS + CUOTAS AUTOMÁTICAMENTE
============================================================ */

export const generarPeriodosAutomaticos = async (id_predio, anio) => {
    // obtener predio
    const predio = await getPredioById(id_predio);
    if (!predio) throw new Error("Predio no existe");

    const autovaluo = Number(predio.autovaluo);
    const alicuota = 0.006;         // 0.6% ejemplo municipal
    const importe_anual = autovaluo * alicuota;

    // insertar periodo
    const periodoRes = await pool.query(
        `INSERT INTO periodo_pago (id_predio, anio, alicuota, importe_anual, estado_general)
         VALUES ($1,$2,$3,$4,'Pendiente')
         RETURNING *`,
        [id_predio, anio, alicuota, importe_anual]
    );

    const periodo = periodoRes.rows[0];

    // crear dos cuotas al 50%
    const cuota = importe_anual / 2;

    await pool.query(
        `INSERT INTO cuota (id_periodo, semestre, monto, estado)
         VALUES ($1, 1, $2, 'Pendiente'),
                ($1, 2, $2, 'Pendiente')`,
        [periodo.id_periodo, cuota]
    );

    return periodo;
};

/* ============================================================
   -- RE-CALCULAR PERIODO SI CAMBIA AUTOVALÚO
============================================================ */

export const recalcularPeriodosPredio = async (id_predio) => {
    const periodos = await getPeriodosByPredio(id_predio);
    const predio = await getPredioById(id_predio);

    const autovaluo = Number(predio.autovaluo);

    for (let p of periodos) {
        const importe_anual = autovaluo * Number(p.alicuota);

        // actualizar periodo
        await pool.query(
            `UPDATE periodo_pago SET importe_anual=$1 WHERE id_periodo=$2`,
            [importe_anual, p.id_periodo]
        );

        const cuota = importe_anual / 2;

        // actualizar cuotas
        await pool.query(
            `UPDATE cuota SET monto=$1 WHERE id_periodo=$2`,
            [cuota, p.id_periodo]
        );
    }

    return true;
};

/* ============================================================
   -- OBTENER DEUDA TOTAL DEL PREDIO
============================================================ */

export const getDeudaTotalPredio = async (id_predio) => {
    const result = await pool.query(
        `SELECT SUM(monto) AS deuda
         FROM cuota
         WHERE id_periodo IN (SELECT id_periodo FROM periodo_pago WHERE id_predio=$1)
         AND estado='Pendiente'`,
        [id_predio]
    );

    return Number(result.rows[0].deuda || 0);
};

/* ============================================================
   -- OBTENER TODAS LAS CUOTAS PENDIENTES
============================================================ */

export const getCuotasPendientes = async (id_predio) => {
    const result = await pool.query(
        `SELECT c.*
         FROM cuota c
         JOIN periodo_pago pp ON c.id_periodo = pp.id_periodo
         WHERE pp.id_predio=$1 AND c.estado='Pendiente'
         ORDER BY pp.anio, c.semestre`,
        [id_predio]
    );
    return result.rows;
};

/* ============================================================
   -- HISTORIAL DE PAGOS DEL PREDIO
============================================================ */

export const getHistorialPagosPredio = async (id_predio) => {
    const result = await pool.query(
        `SELECT c.*, pp.anio, pp.alicuota
         FROM cuota c
         JOIN periodo_pago pp ON c.id_periodo = pp.id_periodo
         WHERE pp.id_predio=$1 AND c.estado='Pagado'
         ORDER BY pp.anio, c.semestre`,
        [id_predio]
    );

    return result.rows;
};



/*--------------*/
export const getPeriodosByPredioAndYear = async (id_predio, anio) => {
    const query = `
        SELECT *
        FROM periodo_pago
        WHERE id_predio = $1 AND anio = $2
        ORDER BY anio;
    `;
    const result = await pool.query(query, [id_predio, anio]);
    return result.rows;
};
export const getEstadoPredioPorAnio = async (id_predio, anio) => {
    const query = `
        SELECT 
            SUM(CASE WHEN c.estado = 'PAGADO' THEN 1 ELSE 0 END) AS pagadas,
            SUM(CASE WHEN c.estado = 'PENDIENTE' THEN 1 ELSE 0 END) AS pendientes,
            SUM(CASE WHEN c.estado = 'MOROSO' THEN 1 ELSE 0 END) AS morosas
        FROM cuota c
        JOIN periodo_pago p ON p.id_periodo = c.id_periodo
        WHERE p.id_predio = $1 AND p.anio = $2;
    `;

    const result = await pool.query(query, [id_predio, anio]);
    const r = result.rows[0];

    if (!r) return "SIN_DATOS";

    if (r.morosas > 0) return "MOROSO";
    if (r.pendientes > 0) return "PENDIENTE";
    if (r.pagadas > 0 && r.pendientes == 0) return "PAGADO";

    return "SIN_DATOS";
};
export const puedeEliminarPredio = async (id_predio) => {
    const result = await pool.query(
        `SELECT COUNT(*) AS total FROM periodo_pago WHERE id_predio = $1`,
        [id_predio]
    );
    return Number(result.rows[0].total) === 0;
};
