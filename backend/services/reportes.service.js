// backend/services/reportes.service.js
import pool from "../db/connection.js";

// IMPORTA EXPORTS REALES (los que SÍ existen en utils/pdf.js)
import {
  buildPDFBuffer,
  addHeader,
  addMeta,
  addTable,
  addPageNumbers,
  PDFFormats
} from "../utils/pdf.js";

//  helper CSV moderno
import { toCSVBuffer } from "../utils/csv.js";


/* -----------------------------
   Helpers: parse / sanitize
------------------------------ */
const toInt = (v) => {
  const n = parseInt(String(v ?? ""), 10);
  return Number.isFinite(n) ? n : null;
};

const toStr = (v) => (v === null || v === undefined ? "" : String(v));

const toDateISO = (v) => {
  const s = toStr(v).trim();
  if (!s) return null;
  return /^\d{4}-\d{2}-\d{2}$/.test(s) ? s : null;
};

const clamp = (n, min, max) => Math.max(min, Math.min(max, n));

/* ============================================================
   Normalización de KEYS (alias)
   - Permite que el frontend viejo (con guiones) funcione igual
============================================================ */
const KEY_ALIASES = {
  // frontend 
  "contribuyentes-deuda": "contribuyentes_resumen",
  "cuotas-vencidas": "cuotas_vencidas",
  "predios-deuda": "padron_predios",

 
  "padron-predios": "padron_predios",
  "contribuyentes-resumen": "contribuyentes_resumen",
};

function normalizeReportKey(key) {
  const k = String(key || "").trim();
  return KEY_ALIASES[k] || k;
}

/* ============================================================
   Report definitions (whitelist)
============================================================ */
function buildSelect(fieldsMap, fieldsRequested, defaultFields) {
  const picked = Array.isArray(fieldsRequested) && fieldsRequested.length
    ? fieldsRequested
    : defaultFields;

  const columns = [];
  const selectExprs = [];

  for (const key of picked) {
    const def = fieldsMap[key];
    if (!def) continue;
    columns.push({ key, label: def.label ?? key });
    selectExprs.push(`${def.expr} AS "${key}"`);
  }

  // fallback si pidieron todo mal
  if (columns.length === 0) {
    for (const key of defaultFields) {
      const def = fieldsMap[key];
      if (!def) continue;
      columns.push({ key, label: def.label ?? key });
      selectExprs.push(`${def.expr} AS "${key}"`);
    }
  }

  return { columns, selectExprs };
}

/* ============================================================
   REPORT 1: contribuyentes_resumen (deuda / recaudado)
============================================================ */
const R_CONTRIB_FIELDS = {
  id_contribuyente: { label: "ID", expr: "ct.id_contribuyente" },
  dni: { label: "DNI", expr: "ct.dni" },
  nombres: { label: "Nombres", expr: "ct.nombres" },
  ap_pat: { label: "Ap. Paterno", expr: "ct.ap_pat" },
  ap_mat: { label: "Ap. Materno", expr: "ct.ap_mat" },
  nombre_completo: {
    label: "Contribuyente",
    expr: "TRIM(CONCAT_WS(' ', ct.ap_pat, ct.ap_mat, ct.nombres))"
  },
  direccion: { label: "Dirección", expr: "ct.direccion" },
  ubigeo_dir: { label: "Ubigeo", expr: "ct.ubigeo_dir" },
  total_predios: { label: "Predios", expr: "COUNT(DISTINCT pr.id_predio)" },

  deuda_total: {
    label: "Deuda (S/)",
    expr: `
      COALESCE(SUM(
        CASE
          WHEN ({{ANIO_COND}}) AND c.estado <> 'PAGADO' THEN c.monto
          ELSE 0
        END
      ),0)
    `
  },
  recaudado_total: {
    label: "Recaudado (S/)",
    expr: `
      COALESCE(SUM(
        CASE
          WHEN ({{ANIO_COND}}) AND c.estado = 'PAGADO' THEN c.monto
          ELSE 0
        END
      ),0)
    `
  },
  cuotas_pendientes: {
    label: "Cuotas Pend.",
    expr: `
      COALESCE(SUM(
        CASE
          WHEN ({{ANIO_COND}}) AND c.estado <> 'PAGADO' THEN 1
          ELSE 0
        END
      ),0)
    `
  },
  cuotas_pagadas: {
    label: "Cuotas Pag.",
    expr: `
      COALESCE(SUM(
        CASE
          WHEN ({{ANIO_COND}}) AND c.estado = 'PAGADO' THEN 1
          ELSE 0
        END
      ),0)
    `
  },
  estado_general: {
    label: "Estado",
    expr: `
      CASE
        WHEN COALESCE(SUM(CASE WHEN ({{ANIO_COND}}) AND c.estado = 'MOROSO' THEN 1 ELSE 0 END),0) > 0 THEN 'MOROSO'
        WHEN COALESCE(SUM(CASE WHEN ({{ANIO_COND}}) AND c.estado <> 'PAGADO' THEN 1 ELSE 0 END),0) > 0 THEN 'PENDIENTE'
        ELSE 'PAGADO'
      END
    `
  },
};

function buildContribuyentesResumen({ filters, fieldsRequested }) {
  const values = [];
  const addParam = (v) => (values.push(v), `$${values.length}`);

  const anio = toInt(filters?.anio);
  const q = (toStr(filters?.q).trim() || null); // ✅ ya no ""
  const limit = clamp(toInt(filters?.limit) ?? 200, 1, 5000);
  const offset = clamp(toInt(filters?.offset) ?? 0, 0, 200000);

  const anioCond = anio ? `p.anio = ${addParam(anio)}` : "TRUE";

  const fieldsMap = Object.fromEntries(
    Object.entries(R_CONTRIB_FIELDS).map(([k, v]) => [
      k,
      { ...v, expr: String(v.expr).replace(/\{\{ANIO_COND\}\}/g, anioCond) }
    ])
  );

  const { columns, selectExprs } = buildSelect(
    fieldsMap,
    fieldsRequested,
    ["dni", "nombre_completo", "direccion", "total_predios", "deuda_total", "recaudado_total", "estado_general"]
  );

  const where = [];
  if (q) {
    const p = addParam(`%${q}%`);
    where.push(`(
      ct.dni ILIKE ${p} OR
      ct.nombres ILIKE ${p} OR
      ct.ap_pat ILIKE ${p} OR
      ct.ap_mat ILIKE ${p} OR
      CONCAT_WS(' ', ct.ap_pat, ct.ap_mat, ct.nombres) ILIKE ${p}
    )`);
  }
  const whereSQL = where.length ? `WHERE ${where.join(" AND ")}` : "";

  const orderSQL = `
    ORDER BY
      COALESCE(SUM(CASE WHEN (${anioCond}) AND c.estado <> 'PAGADO' THEN c.monto ELSE 0 END),0) DESC,
      TRIM(CONCAT_WS(' ', ct.ap_pat, ct.ap_mat, ct.nombres)) ASC
  `;

  const sql = `
    SELECT
      ${selectExprs.join(",\n")}
    FROM contribuyente ct
    LEFT JOIN predio pr ON pr.id_contribuyente = ct.id_contribuyente
    LEFT JOIN periodo_pago p ON p.id_predio = pr.id_predio
    LEFT JOIN cuota c ON c.id_periodo = p.id_periodo
    ${whereSQL}
    GROUP BY ct.id_contribuyente
    ${orderSQL}
    LIMIT ${addParam(limit)} OFFSET ${addParam(offset)};
  `;

  return { sql, values, columns, meta: { anio: anio ?? null, q, limit, offset } };
}

/* ============================================================
   REPORT 2: cuotas_vencidas
============================================================ */
const R_VENCIDAS_FIELDS = {
  anio: { label: "Año", expr: "p.anio" },
  semestre: { label: "Semestre", expr: "c.semestre" },
  cod_predio: { label: "Predio", expr: "pr.cod_predio" },
  dni: { label: "DNI", expr: "ct.dni" },
  contribuyente: {
    label: "Contribuyente",
    expr: "TRIM(CONCAT_WS(' ', ct.ap_pat, ct.ap_mat, ct.nombres))"
  },
  direccion: { label: "Dirección", expr: "ct.direccion" },
  monto: { label: "Monto (S/)", expr: "c.monto" },
  estado: { label: "Estado", expr: "c.estado" },
};

function buildCuotasVencidas({ filters, fieldsRequested }) {
  const values = [];
  const addParam = (v) => (values.push(v), `$${values.length}`);

  const anio = toInt(filters?.anio);
  const q = (toStr(filters?.q).trim() || null); // ✅ ya no ""
  const limit = clamp(toInt(filters?.limit) ?? 200, 1, 10000);
  const offset = clamp(toInt(filters?.offset) ?? 0, 0, 200000);

  const { columns, selectExprs } = buildSelect(
    R_VENCIDAS_FIELDS,
    fieldsRequested,
    ["anio", "semestre", "cod_predio", "dni", "contribuyente", "monto", "estado"]
  );

  const where = [
    `c.estado <> 'PAGADO'`,
    `c.fecha_pago IS NULL`,
  ];

  if (anio) where.push(`p.anio = ${addParam(anio)}`);

  if (q) {
    const p = addParam(`%${q}%`);
    where.push(`(
      pr.cod_predio ILIKE ${p} OR
      ct.dni ILIKE ${p} OR
      CONCAT_WS(' ', ct.ap_pat, ct.ap_mat, ct.nombres) ILIKE ${p}
    )`);
  }

  const sql = `
    SELECT
      ${selectExprs.join(",\n")}
    FROM cuota c
    JOIN periodo_pago p ON p.id_periodo = c.id_periodo
    JOIN predio pr ON pr.id_predio = p.id_predio
    JOIN contribuyente ct ON ct.id_contribuyente = pr.id_contribuyente
    WHERE ${where.join(" AND ")}
    ORDER BY c.monto DESC, p.anio DESC, c.semestre ASC
    LIMIT ${addParam(limit)} OFFSET ${addParam(offset)};
  `;

  return { sql, values, columns, meta: { anio: anio ?? null, q, limit, offset } };
}

/* ============================================================
   REPORT 3: pagos (auditoría)
============================================================ */
const R_PAGOS_FIELDS = {
  fecha_pago: { label: "Fecha pago", expr: "c.fecha_pago::date" },
  anio: { label: "Año", expr: "p.anio" },
  semestre: { label: "Semestre", expr: "c.semestre" },
  monto: { label: "Monto (S/)", expr: "c.monto" },
  cod_predio: { label: "Predio", expr: "pr.cod_predio" },
  dni: { label: "DNI", expr: "ct.dni" },
  contribuyente: { label: "Contribuyente", expr: "TRIM(CONCAT_WS(' ', ct.ap_pat, ct.ap_mat, ct.nombres))" },
};

function buildPagos({ filters, fieldsRequested }) {
  const values = [];
  const addParam = (v) => (values.push(v), `$${values.length}`);

  const anio = toInt(filters?.anio);
  const q = (toStr(filters?.q).trim() || null); 
  const from = toDateISO(filters?.from);
  const to = toDateISO(filters?.to);
  const limit = clamp(toInt(filters?.limit) ?? 300, 1, 20000);
  const offset = clamp(toInt(filters?.offset) ?? 0, 0, 200000);

  const { columns, selectExprs } = buildSelect(
    R_PAGOS_FIELDS,
    fieldsRequested,
    ["fecha_pago", "anio", "semestre", "monto", "cod_predio", "dni", "contribuyente"]
  );

  const where = [
    `c.estado = 'PAGADO'`,
    `c.fecha_pago IS NOT NULL`,
  ];

  if (anio) where.push(`p.anio = ${addParam(anio)}`);
  if (from) where.push(`c.fecha_pago::date >= ${addParam(from)}`);
  if (to) where.push(`c.fecha_pago::date <= ${addParam(to)}`);

  if (q) {
    const p = addParam(`%${q}%`);
    where.push(`(
      pr.cod_predio ILIKE ${p} OR
      ct.dni ILIKE ${p} OR
      CONCAT_WS(' ', ct.ap_pat, ct.ap_mat, ct.nombres) ILIKE ${p}
    )`);
  }

  const sql = `
    SELECT
      ${selectExprs.join(",\n")}
    FROM cuota c
    JOIN periodo_pago p ON p.id_periodo = c.id_periodo
    JOIN predio pr ON pr.id_predio = p.id_predio
    JOIN contribuyente ct ON ct.id_contribuyente = pr.id_contribuyente
    WHERE ${where.join(" AND ")}
    ORDER BY c.monto DESC, c.fecha_pago DESC
    LIMIT ${addParam(limit)} OFFSET ${addParam(offset)};
  `;

  return { sql, values, columns, meta: { anio: anio ?? null, q, from, to, limit, offset } };
}

/* ============================================================
   REPORT 4: padron_predios
============================================================ */
const R_PREDIOS_FIELDS = {
  cod_predio: { label: "Código", expr: "pr.cod_predio" },
  tipo: { label: "Tipo", expr: "pr.tipo" },
  uso: { label: "Uso", expr: "pr.uso" },
  area_m2: { label: "Área m²", expr: "pr.area_m2" },
  autovaluo: { label: "Autovalúo (S/)", expr: "pr.autovaluo" },
  dni: { label: "DNI", expr: "ct.dni" },
  contribuyente: { label: "Contribuyente", expr: "TRIM(CONCAT_WS(' ', ct.ap_pat, ct.ap_mat, ct.nombres))" },
  direccion: { label: "Dirección", expr: "ct.direccion" },
};

function buildPadronPredios({ filters, fieldsRequested }) {
  const values = [];
  const addParam = (v) => (values.push(v), `$${values.length}`);

  const q = (toStr(filters?.q).trim() || null); 
  const limit = clamp(toInt(filters?.limit) ?? 500, 1, 20000);
  const offset = clamp(toInt(filters?.offset) ?? 0, 0, 200000);

  const { columns, selectExprs } = buildSelect(
    R_PREDIOS_FIELDS,
    fieldsRequested,
    ["cod_predio", "tipo", "uso", "area_m2", "autovaluo", "dni", "contribuyente", "direccion"]
  );

  const where = [];
  if (q) {
    const p = addParam(`%${q}%`);
    where.push(`(
      pr.cod_predio ILIKE ${p} OR
      ct.dni ILIKE ${p} OR
      CONCAT_WS(' ', ct.ap_pat, ct.ap_mat, ct.nombres) ILIKE ${p}
    )`);
  }

  const whereSQL = where.length ? `WHERE ${where.join(" AND ")}` : "";

  const sql = `
    SELECT
      ${selectExprs.join(",\n")}
    FROM predio pr
    JOIN contribuyente ct ON ct.id_contribuyente = pr.id_contribuyente
    ${whereSQL}
    ORDER BY pr.autovaluo DESC NULLS LAST, pr.cod_predio ASC
    LIMIT ${addParam(limit)} OFFSET ${addParam(offset)};
  `;

  return { sql, values, columns, meta: { q, limit, offset } };
}

/* ============================================================
   Registro de reportes disponibles
============================================================ */
const REPORTS = {
  contribuyentes_resumen: {
    title: "Contribuyentes — Resumen (Deuda/Recaudación)",
    builder: buildContribuyentesResumen,
  },
  cuotas_vencidas: {
    title: "Cuotas vencidas (pendientes sin fecha de pago)",
    builder: buildCuotasVencidas,
  },
  pagos: {
    title: "Pagos (auditoría / recaudación por fechas)",
    builder: buildPagos,
  },
  padron_predios: {
    title: "Padrón de predios (catastro)",
    builder: buildPadronPredios,
  },
};

/* ============================================================
   API del Service
============================================================ */
export const listReportes = () => {
  return Object.entries(REPORTS).map(([key, r]) => ({
    key,
    title: r.title,
  }));
};

export const getAniosDisponibles = async () => {
  const q = `
    SELECT DISTINCT anio
    FROM periodo_pago
    ORDER BY anio DESC;
  `;
  const r = await pool.query(q);
  return r.rows.map((x) => Number(x.anio)).filter((n) => Number.isFinite(n));
};

export const getReporteData = async (reporteKey, { filters = {}, fields = [] } = {}) => {
  const key = normalizeReportKey(reporteKey);
  const rep = REPORTS[key];
  if (!rep) throw new Error(`Reporte inválido: ${reporteKey}`);

  const { sql, values, columns, meta } = rep.builder({ filters, fieldsRequested: fields });

  const r = await pool.query(sql, values);
  return {
    key,
    title: rep.title,
    meta,
    columns,
    rows: Array.isArray(r.rows) ? r.rows : [],
  };
};

export const exportReporteCSV = async (reporteKey, { filters = {}, fields = [] } = {}) => {
  const data = await getReporteData(reporteKey, { filters, fields });

  // ✅ usa el csv.js (BOM/Excel friendly)
  const buffer = toCSVBuffer(data.rows, {
    columns: data.columns,
    delimiter: ",",
    includeHeader: true,
    includeBOM: true,
    newline: "\r\n",
  });

  const stamp = new Date().toISOString().slice(0, 10);
  return {
    filename: `salcedo_${data.key}_${stamp}.csv`,
    mime: "text/csv; charset=utf-8",
    buffer,
  };
};

export const exportReportePDF = async (reporteKey, { filters = {}, fields = [] } = {}) => {
  const f = { ...(filters || {}) };
  if (!f.limit) f.limit = 200; // safety

  const data = await getReporteData(reporteKey, { filters: f, fields });

  const buffer = await buildPDFBuffer((doc) => {
    // ✅ usa addHeader REAL
    addHeader(doc, {
      title: data.title,
      subtitle: "Municipalidad Distrital de Salcedo — Puno",
      rightText: "Sistema SALCEDO",
    });

    // ✅usa addMeta REAL (formato {label,value})
    const metaPairs = Object.entries(data.meta || {}).map(([k, v]) => ({ label: k, value: v ?? "" }));
    addMeta(doc, metaPairs);

    // ✅ auto-format para dinero
    const cols = (data.columns || []).map(c => {
  const k = String(c.key || "").toLowerCase();

  const isCount = /\b(predio|predios|cuota|cuotas|cantidad|count)\b/.test(k);
  const isMoney = /\b(monto|deuda|recaudado|recaudacion|recaud|autovaluo|importe)\b/.test(k);

  if (isMoney && !isCount) {
    return { ...c, align: "right", wrap: false, format: PDFFormats.money };
  }

  if (isCount) {
    return { ...c, align: "center", wrap: false };
  }

  return c;
});


    addTable(doc, {
      title: "",
      columns: cols,
      rows: data.rows || [],
      zebra: true,
    });

    addPageNumbers(doc, { footerLeft: "Municipalidad Distrital de Salcedo", footerRight: "" });
  }, {
    layout: "landscape",
    info: { Title: data.title, Author: "SALCEDO" },
  });

  const stamp = new Date().toISOString().slice(0, 10);
  return {
    filename: `salcedo_${data.key}_${stamp}.pdf`,
    mime: "application/pdf",
    buffer,
  };
};
