// backend/utils/csv.js

/* ============================================================
   Utils
============================================================ */
const isDateLike = (v) =>
  v instanceof Date || (typeof v === "string" && /^\d{4}-\d{2}-\d{2}/.test(v));

function pad2(n) { return String(n).padStart(2, "0"); }

function toISODate(v) {
  if (v instanceof Date) {
    return `${v.getFullYear()}-${pad2(v.getMonth() + 1)}-${pad2(v.getDate())}`;
  }
  // "YYYY-MM-DD..." -> "YYYY-MM-DD"
  const s = String(v ?? "");
  return s.length >= 10 ? s.slice(0, 10) : s;
}

function toNumberSafe(v) {
  if (v === null || v === undefined || v === "") return null;
  if (typeof v === "number") return Number.isFinite(v) ? v : null;
  const s = String(v).replace(/,/g, "").trim();
  const n = Number(s);
  return Number.isFinite(n) ? n : null;
}

function normalizeNewlines(s) {
  return String(s).replace(/\r\n/g, "\n").replace(/\r/g, "\n");
}

/* ============================================================
   Escape CSV
============================================================ */

export function csvEscape(value, { delimiter = ",", quoteAll = false } = {}) {
  if (value === null || value === undefined) return "";

  let s = value;

  // Date -> YYYY-MM-DD
  if (s instanceof Date) s = toISODate(s);

  // Objetos/arrays -> JSON
  if (typeof s === "object") {
    try { s = JSON.stringify(s); }
    catch { s = String(s); }
  }

  s = normalizeNewlines(String(s));

  const mustQuote =
    quoteAll ||
    s.includes(delimiter) ||
    s.includes('"') ||
    s.includes("\n");

  if (!mustQuote) return s;

  const escaped = s.replace(/"/g, '""');
  return `"${escaped}"`;
}

/* ============================================================
   Columns
============================================================ */
/**
 * columns:
 * - ["dni","nombres"] => [{key:"dni",label:"dni"}]
 * - [{key,label,format,type}] =>
 *
 * type opcional:
 * - "money" | "number" | "date" | "text"
 */
export function normalizeColumns(columns, rows = []) {
  if (Array.isArray(columns) && columns.length) {
    return columns
      .map((c) => {
        if (typeof c === "string") return { key: c, label: c, type: "text" };
        if (c && typeof c === "object") {
          return {
            key: c.key,
            label: c.label ?? c.key,
            // format puede ser fn
            format: typeof c.format === "function" ? c.format : null,
            type: c.type ?? null,
          };
        }
        return null;
      })
      .filter(Boolean);
  }

  // Inferir desde la primera fila
  const first = rows?.[0] ?? {};
  return Object.keys(first).map((k) => ({ key: k, label: k, type: "text" }));
}

/* ============================================================
   Value formatting (Excel friendly)
============================================================ */
function formatValue(raw, col, row, { moneyDecimals = 2, numberDecimals = null } = {}) {
  // 1) Formato custom del caller
  if (col?.format) {
    try { return col.format(raw, row); } catch { /* ignore */ }
  }

  // 2) Tipos declarados
  const t = String(col?.type ?? "").toLowerCase();

  if (t === "date") return raw ? toISODate(raw) : "";
  if (t === "money") {
    const n = toNumberSafe(raw);
    if (n === null) return "";
    return n.toFixed(moneyDecimals);
  }
  if (t === "number") {
    const n = toNumberSafe(raw);
    if (n === null) return "";
    return Number.isFinite(numberDecimals) ? n.toFixed(numberDecimals) : String(n);
  }

  // 3) Inferencia suave
  if (raw === null || raw === undefined) return "";
  if (isDateLike(raw)) return toISODate(raw);

  return raw;
}

/* ============================================================
   CSV generator
============================================================ */
/**
 * @param {Array<object>} rows
 * @param {object} opts
 * @param {Array<string|{key,label,format?:fn,type?:string}>} opts.columns
 * @param {string} opts.delimiter "," default (Excel ES suele usar ";")
 * @param {string} opts.newline "\r\n" default (Excel friendly)
 * @param {boolean} opts.includeHeader true
 * @param {boolean} opts.includeBOM true
 * @param {boolean} opts.excelSepLine false -> si true agrega "sep=;"
 * @param {boolean} opts.quoteAll false
 * @param {boolean} opts.trimCells true -> recorta espacios en texto
 * @param {number} opts.moneyDecimals 2
 * @param {number|null} opts.numberDecimals null -> no fuerza decimales
 * @returns {string}
 */
export function toCSV(rows = [], opts = {}) {
  const {
    columns,
    delimiter = ",",
    newline = "\r\n",
    includeHeader = true,
    includeBOM = true,
    excelSepLine = false,
    quoteAll = false,
    trimCells = true,
    moneyDecimals = 2,
    numberDecimals = null,
  } = opts;

  const safeRows = Array.isArray(rows) ? rows : [];
  const cols = normalizeColumns(columns, safeRows);

  const lines = [];

  // Excel: fuerza separador correcto (útil si delimiter=";")
  if (excelSepLine) lines.push(`sep=${delimiter}`);

  // Header
  if (includeHeader) {
    lines.push(
      cols
        .map((c) => csvEscape(c.label ?? c.key, { delimiter, quoteAll }))
        .join(delimiter)
    );
  }

  // Body
  for (const r of safeRows) {
    const line = cols
      .map((c) => {
        let v = formatValue(r?.[c.key], c, r, { moneyDecimals, numberDecimals });

        if (v === null || v === undefined) v = "";
        if (trimCells && typeof v === "string") v = v.trim();

        return csvEscape(v, { delimiter, quoteAll });
      })
      .join(delimiter);

    lines.push(line);
  }

  const csv = lines.join(newline);

  // BOM UTF-8 => Excel respeta tildes/ñ
  return includeBOM ? `\uFEFF${csv}` : csv;
}

/**
 * Buffer listo para res.send(...)
 */
export function toCSVBuffer(rows = [], opts = {}) {
  const csv = toCSV(rows, opts);
  return Buffer.from(csv, "utf8");
}
