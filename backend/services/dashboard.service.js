import pool from "../db/connection.js";

/* ====================================================================
    DASHBOARD SERVICE — actualizado (filtros por año + datos completos)
==================================================================== */

export const getKPIs = async () => {
  const q1 = `SELECT COUNT(*) AS total_contribuyentes FROM contribuyente`;
  const q2 = `SELECT COUNT(*) AS total_predios FROM predio`;
  const q3 = `SELECT COUNT(*) AS total_periodos FROM periodo_pago`;
  const q4 = `SELECT COUNT(*) AS total_cuotas FROM cuota`;

  const [a, b, c, d] = await Promise.all([
    pool.query(q1),
    pool.query(q2),
    pool.query(q3),
    pool.query(q4)
  ]);

  return {
    contribuyentes: Number(a.rows[0].total_contribuyentes),
    predios: Number(b.rows[0].total_predios),
    periodos: Number(c.rows[0].total_periodos),
    cuotas: Number(d.rows[0].total_cuotas)
  };
};

export const getDeudaTotal = async (anio = null) => {
  const params = [];
  let where = `c.estado != 'PAGADO'`;

  if (anio) {
    params.push(anio);
    where += ` AND p.anio = $${params.length}`;
  }

  const q = `
    SELECT COALESCE(SUM(c.monto), 0) AS deuda_total
    FROM cuota c
    JOIN periodo_pago p ON c.id_periodo = p.id_periodo
    WHERE ${where};
  `;
  const r = await pool.query(q, params);
  return r.rows[0];
};

export const getRecaudadoTotal = async (anio = null) => {
  const params = [];
  let where = `c.estado = 'PAGADO'`;

  if (anio) {
    params.push(anio);
    where += ` AND EXTRACT(YEAR FROM c.fecha_pago) = $${params.length}`;
  }

  const q = `
    SELECT COALESCE(SUM(c.monto), 0) AS total_recaudado
    FROM cuota c
    WHERE ${where};
  `;
  const r = await pool.query(q, params);
  return r.rows[0];
};

export const getRecaudacionMensual = async (anio) => {
  const q = `
    SELECT 
      EXTRACT(MONTH FROM fecha_pago) AS mes,
      COALESCE(SUM(monto), 0) AS total
    FROM cuota
    WHERE estado = 'PAGADO'
      AND EXTRACT(YEAR FROM fecha_pago) = $1
    GROUP BY mes
    ORDER BY mes;
  `;
  const r = await pool.query(q, [anio]);
  return r.rows;
};

export const getDeudaPorAnio = async () => {
  const q = `
    SELECT 
      p.anio,
      COALESCE(SUM(c.monto), 0) AS deuda
    FROM cuota c
    JOIN periodo_pago p ON c.id_periodo = p.id_periodo
    WHERE c.estado != 'PAGADO'
    GROUP BY p.anio
    ORDER BY p.anio;
  `;
  const r = await pool.query(q);
  return r.rows;
};

/* ✅ NUEVO (muy importante para usuarios): distribución por estado */
export const getResumenEstados = async (anio = null) => {
  const params = [];
  let where = `1=1`;

  if (anio) {
    params.push(anio);
    // estados anuales: lo más consistente es por periodo_pago.anio
    where += ` AND p.anio = $${params.length}`;
  }

  const q = `
    SELECT 
      UPPER(c.estado) AS estado,
      COUNT(*)::int AS cantidad,
      COALESCE(SUM(c.monto), 0) AS monto
    FROM cuota c
    JOIN periodo_pago p ON c.id_periodo = p.id_periodo
    WHERE ${where}
    GROUP BY UPPER(c.estado)
    ORDER BY monto DESC;
  `;
  const r = await pool.query(q, params);
  return r.rows;
};

export const getTopPrediosDeuda = async (anio = null, limit = 10) => {
  const params = [];
  let where = `c.estado != 'PAGADO'`;

  if (anio) {
    params.push(anio);
    where += ` AND p.anio = $${params.length}`;
  }

  params.push(limit);

  const q = `
    SELECT 
      pr.id_predio,
      pr.cod_predio,

      ct.id_contribuyente,
      ct.dni,
      ct.ap_pat,
      ct.ap_mat,
      ct.nombres,

      COALESCE(SUM(c.monto), 0) AS deuda
    FROM cuota c
    JOIN periodo_pago p ON c.id_periodo = p.id_periodo
    JOIN predio pr ON pr.id_predio = p.id_predio
    JOIN contribuyente ct ON ct.id_contribuyente = pr.id_contribuyente
    WHERE ${where}
    GROUP BY 
      pr.id_predio, pr.cod_predio,
      ct.id_contribuyente, ct.dni, ct.ap_pat, ct.ap_mat, ct.nombres
    ORDER BY deuda DESC
    LIMIT $${params.length};
  `;
  const r = await pool.query(q, params);
  return r.rows;
};

export const getTopContribuyentesPuntuales = async (anio = null, limit = 10) => {
  const params = [];
  let where = `c.estado = 'PAGADO'`;

  if (anio) {
    params.push(anio);
    // pagos por año: por fecha_pago (más real)
    where += ` AND EXTRACT(YEAR FROM c.fecha_pago) = $${params.length}`;
  }

  params.push(limit);

  const q = `
    SELECT 
      ct.id_contribuyente,
      ct.dni,
      ct.ap_pat,
      ct.ap_mat,
      ct.nombres,

      COUNT(*)::int AS pagos,
      COALESCE(SUM(c.monto), 0) AS total_pagado
    FROM cuota c
    JOIN periodo_pago p ON c.id_periodo = p.id_periodo
    JOIN predio pr ON pr.id_predio = p.id_predio
    JOIN contribuyente ct ON ct.id_contribuyente = pr.id_contribuyente
    WHERE ${where}
    GROUP BY ct.id_contribuyente, ct.dni, ct.ap_pat, ct.ap_mat, ct.nombres
    ORDER BY total_pagado DESC
    LIMIT $${params.length};
  `;
  const r = await pool.query(q, params);
  return r.rows;
};

export const getTopContribuyentesMorosos = async (anio = null, limit = 10) => {
  const params = [];
  let where = `c.estado != 'PAGADO'`;

  if (anio) {
    params.push(anio);
    where += ` AND p.anio = $${params.length}`;
  }

  params.push(limit);

  const q = `
    SELECT 
      ct.id_contribuyente,
      ct.dni,
      ct.ap_pat,
      ct.ap_mat,
      ct.nombres,

      COALESCE(SUM(c.monto), 0) AS deuda_total
    FROM cuota c
    JOIN periodo_pago p ON c.id_periodo = p.id_periodo
    JOIN predio pr ON pr.id_predio = p.id_predio
    JOIN contribuyente ct ON ct.id_contribuyente = pr.id_contribuyente
    WHERE ${where}
    GROUP BY ct.id_contribuyente, ct.dni, ct.ap_pat, ct.ap_mat, ct.nombres
    ORDER BY deuda_total DESC
    LIMIT $${params.length};
  `;
  const r = await pool.query(q, params);
  return r.rows;
};

export const getCuotasVencidas = async (anio = null, limit = 50) => {
  const params = [];
  let where = `c.estado != 'PAGADO' AND c.fecha_pago IS NULL`;

  if (anio) {
    params.push(anio);
    where += ` AND p.anio = $${params.length}`;
  }

  params.push(limit);

  const q = `
    SELECT 
      p.anio,
      c.semestre,
      pr.cod_predio,
      c.monto,
      c.estado,
      c.fecha_pago
    FROM cuota c
    JOIN periodo_pago p ON c.id_periodo = p.id_periodo
    JOIN predio pr ON pr.id_predio = p.id_predio
    WHERE ${where}
    ORDER BY c.monto DESC
    LIMIT $${params.length};
  `;
  const r = await pool.query(q, params);
  return r.rows;
};

export const getCuotasPorVencer = async (anio = null, limit = 20) => {
  const params = [];
  let where = `c.estado != 'PAGADO' AND c.fecha_pago IS NULL`;

  if (anio) {
    params.push(anio);
    where += ` AND p.anio = $${params.length}`;
  }

  params.push(limit);

  const q = `
    SELECT 
      p.anio,
      c.semestre,
      pr.cod_predio,
      c.monto,
      c.estado,
      c.fecha_pago
    FROM cuota c
    JOIN periodo_pago p ON c.id_periodo = p.id_periodo
    JOIN predio pr ON pr.id_predio = p.id_predio
    WHERE ${where}
    ORDER BY c.monto DESC
    LIMIT $${params.length};
  `;
  const r = await pool.query(q, params);
  return r.rows;
};
