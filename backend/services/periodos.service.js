import pool from "../db/connection.js";

/* =======================================================
   GET: todos los periodos
======================================================= */
export const getAllPeriodos = async () => {
    const query = `
        SELECT p.*, pr.cod_predio, pr.id_contribuyente
        FROM periodo_pago p
        LEFT JOIN predio pr ON p.id_predio = pr.id_predio
        ORDER BY p.id_periodo;
    `;
    const result = await pool.query(query);
    return result.rows;
};

/* =======================================================
   GET: periodo por ID
======================================================= */
export const getPeriodoById = async (id) => {
    const result = await pool.query(
        "SELECT * FROM periodo_pago WHERE id_periodo = $1",
        [id]
    );
    return result.rows[0] || null;
};

/* =======================================================
   POST: crear periodo manualmente
======================================================= */
export const createPeriodo = async (body) => {
    const { id_predio, anio, alicuota, importe_anual, estado_general } = body;

    const query = `
        INSERT INTO periodo_pago 
        (id_predio, anio, alicuota, importe_anual, estado_general)
        VALUES ($1,$2,$3,$4,$5)
        RETURNING *;
    `;

    const result = await pool.query(query, [
        id_predio,
        anio,
        alicuota,
        importe_anual,
        estado_general,
    ]);

    return result.rows[0];
};

/* =======================================================
   PUT: actualizar periodo
======================================================= */
export const updatePeriodo = async (id, body) => {
    const { id_predio, anio, alicuota, importe_anual, estado_general } = body;

    const query = `
        UPDATE periodo_pago SET 
            id_predio=$1,
            anio=$2,
            alicuota=$3,
            importe_anual=$4,
            estado_general=$5
        WHERE id_periodo=$6
        RETURNING *;
    `;

    const result = await pool.query(query, [
        id_predio,
        anio,
        alicuota,
        importe_anual,
        estado_general,
        id,
    ]);

    return result.rows[0] || null;
};

/* =======================================================
   DELETE: eliminar periodo
======================================================= */
export const deletePeriodo = async (id) => {
    const result = await pool.query(
        "DELETE FROM periodo_pago WHERE id_periodo = $1 RETURNING *;",
        [id]
    );
    return result.rows[0] || null;
};

/* =======================================================
    AUTOGENERAR PERIODOS (Año por año)
======================================================= */
export const generarPeriodosAutomaticos = async (
    id_predio,
    anio_inicio,
    anio_fin
) => {
    if (!anio_inicio || !anio_fin)
        throw new Error("Debe proporcionar año inicio y fin");

    if (anio_fin < anio_inicio)
        throw new Error("Año fin no puede ser menor al año inicio");

    // Obtener información del predio
    const predioResult = await pool.query(
        "SELECT * FROM predio WHERE id_predio = $1",
        [id_predio]
    );

    if (predioResult.rows.length === 0)
        throw new Error("Predio no encontrado");

    const predio = predioResult.rows[0];

    // Fórmula temporal para simular autovalúo
    const alicuota = 0.006; /// ejemplo
    const valor = Number(predio.autovaluo) || 0;
    const importe_anual_base = valor * alicuota;

    const generados = [];

    for (let anio = anio_inicio; anio <= anio_fin; anio++) {
        // Crear periodo
        const insertPeriodo = await pool.query(
            `
            INSERT INTO periodo_pago 
            (id_predio, anio, alicuota, importe_anual, estado_general)
            VALUES ($1,$2,$3,$4,'PENDIENTE')
            RETURNING *;
            `,
            [id_predio, anio, alicuota, importe_anual_base]
        );

        const periodo = insertPeriodo.rows[0];

        // Crear cuotas automáticamente
        const cuota1 = await pool.query(
            `
            INSERT INTO cuota (id_periodo, semestre, monto, estado)
            VALUES ($1, 1, $2, 'PENDIENTE')
            RETURNING *;
            `,
            [periodo.id_periodo, importe_anual_base / 2]
        );

        const cuota2 = await pool.query(
            `
            INSERT INTO cuota (id_periodo, semestre, monto, estado)
            VALUES ($1, 2, $2, 'PENDIENTE')
            RETURNING *;
            `,
            [periodo.id_periodo, importe_anual_base / 2]
        );

        generados.push({
            periodo,
            cuotas: [cuota1.rows[0], cuota2.rows[0]],
        });
    }

    return generados;
};


/* =======================================================
   GET: periodos por predio y año
======================================================= */
export const getPeriodosByPredioAndYear = async (id_predio, anio) => {
    const query = `
        SELECT *
        FROM periodo_pago
        WHERE id_predio = $1
        AND anio = $2
        ORDER BY anio;
    `;
    const result = await pool.query(query, [id_predio, anio]);
    return result.rows;
};

/* =======================================================
   OBTENER ESTADO DEL CONTRIBUYENTE POR AÑO
======================================================= */
export const getEstadoContribuyentePorAnio = async (id_contribuyente, anio) => {
    const query = `
        SELECT 
            CASE
                WHEN COUNT(*) FILTER (WHERE c.estado = 'MOROSO') > 0 
                    THEN 'MOROSO'
                WHEN COUNT(*) FILTER (WHERE c.estado = 'PENDIENTE') > 0 
                    THEN 'PENDIENTE'
                WHEN COUNT(*) FILTER (WHERE c.estado = 'PAGADO') = COUNT(*) 
                    THEN 'PAGADO'
                ELSE 'PENDIENTE'
            END AS estado
        FROM predio p
        JOIN periodo_pago pp ON pp.id_predio = p.id_predio
        JOIN cuota c ON c.id_periodo = pp.id_periodo
        WHERE p.id_contribuyente = $1
        AND pp.anio = $2;
    `;

    const result = await pool.query(query, [id_contribuyente, anio]);
    return result.rows[0].estado || "PENDIENTE";
};

/* =======================================================
   RECALCULAR ESTADO DE UN PERIODO
======================================================= */
export const recalcularEstadoPeriodo = async (id_periodo) => {
    const query = `
        SELECT
            COUNT(*) AS total,
            COUNT(*) FILTER (WHERE estado = 'PAGADO') AS pagadas,
            COUNT(*) FILTER (WHERE estado = 'MOROSO') AS morosas
        FROM cuota
        WHERE id_periodo = $1;
    `;

    const result = await pool.query(query, [id_periodo]);
    const { total, pagadas, morosas } = result.rows[0];

    let estado = "PENDIENTE";

    if (morosas > 0) estado = "MOROSO";
    else if (pagadas == total) estado = "PAGADO";

    await pool.query(
        `UPDATE periodo_pago SET estado_general = $1 WHERE id_periodo = $2`,
        [estado, id_periodo]
    );

    return estado;
};
