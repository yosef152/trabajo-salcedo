// backend/controllers/reportes.controller.js
import {
  listReportes,
  getAniosDisponibles,
  getReporteData,
  exportReporteCSV,
  exportReportePDF
} from "../services/reportes.service.js";

/* ============================================================
   Helpers
============================================================ */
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

function isBadRequestError(err) {
  const msg = String(err?.message || "").toLowerCase();
  return (
    msg.includes("reporte inválido") ||
    msg.includes("reporte invalido") ||
    msg.includes("bad request")
  );
}

function sendError(res, err) {
  const msg = err?.message || "Error";
  return res.status(isBadRequestError(err) ? 400 : 500).json({ error: msg });
}

/**
 * parseFields:
 * acepta:
 *  - ?fields=a,b,c
 *  - ?fields[]=a&fields[]=b
 *  - ?fields=a&fields=b
 *  - ?columns=a,b,c   (compat frontend)
 */
function parseFields(req) {
  const raw =
    req.query.fields ??
    req.query["fields[]"] ??
    req.query.columns ??
    req.query["columns[]"];

  if (!raw) return [];

  if (Array.isArray(raw)) {
    return raw
      .flatMap((x) => String(x).split(","))
      .map((s) => s.trim())
      .filter(Boolean);
  }

  return String(raw)
    .split(",")
    .map((s) => s.trim())
    .filter(Boolean);
}

/**
 * parseFilters:
 * - Solo mete filtros si tienen valor real
 * - q: "" -> null (no se incluye)
 */
function parseFilters(req) {
  const anio = toInt(req.query.anio);

  const qRaw = toStr(req.query.q).trim();
  const q = qRaw.length ? qRaw : null;

  const limit = toInt(req.query.limit);
  const offset = toInt(req.query.offset);

  const from = toDateISO(req.query.from);
  const to = toDateISO(req.query.to);

  const filters = {};

  if (anio !== null) filters.anio = anio;
  if (q) filters.q = q;

  if (limit !== null) filters.limit = limit;
  if (offset !== null) filters.offset = offset;

  if (from) filters.from = from;
  if (to) filters.to = to;

  return filters;
}

function setDownloadHeaders(res, { filename, mime }) {
  res.setHeader("Content-Type", mime);
  res.setHeader("Content-Disposition", `attachment; filename="${filename}"`);
  res.setHeader("X-Content-Type-Options", "nosniff");
  res.setHeader("Cache-Control", "no-store");
}

/* ============================================================
   Controllers
============================================================ */

/** GET /reportes */
export const reportesList = async (req, res) => {
  try {
    const reportes = listReportes();
    return res.json({ reportes });
  } catch (err) {
    return sendError(res, err);
  }
};

/** GET /reportes/anios */
export const reportesAnios = async (req, res) => {
  try {
    const anios = await getAniosDisponibles();
    return res.json({ anios });
  } catch (err) {
    return sendError(res, err);
  }
};

/** GET /reportes/:key/data */
export const reportesData = async (req, res) => {
  try {
    const key = req.params.key;
    const filters = parseFilters(req);
    const fields = parseFields(req);

    const data = await getReporteData(key, { filters, fields });
    return res.json(data);
  } catch (err) {
    return sendError(res, err);
  }
};

/** GET /reportes/:key/csv */
export const reportesCSV = async (req, res) => {
  try {
    const key = req.params.key;
    const filters = parseFilters(req);
    const fields = parseFields(req);

    const out = await exportReporteCSV(key, { filters, fields });

    setDownloadHeaders(res, { filename: out.filename, mime: out.mime });
    return res.status(200).send(out.buffer);
  } catch (err) {
    return sendError(res, err);
  }
};

/** GET /reportes/:key/pdf */
export const reportesPDF = async (req, res) => {
  try {
    const key = req.params.key;
    const filters = parseFilters(req);
    const fields = parseFields(req);

    const out = await exportReportePDF(key, { filters, fields });

    setDownloadHeaders(res, { filename: out.filename, mime: out.mime });
    return res.status(200).send(out.buffer);
  } catch (err) {
    return sendError(res, err);
  }
};
