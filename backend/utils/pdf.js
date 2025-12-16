// backend/utils/pdf.js
// ============================================================
// PDF Helper (ESM) — SALCEDO (Municipalidad Distrital de Salcedo - Puno)
// Requiere: npm i pdfkit
// Exporta:
// - buildPDFBuffer
// - addMunicipalHeader
// - addMetaBlock
// - addTable
// - addPageNumbers
// - normalizeColumns
// - PDFFormats
// + compat: addHeader, addMeta, addKpis
// ============================================================

import PDFDocument from "pdfkit";
import fs from "fs";
import path from "path";
import { fileURLToPath } from "url";

/* ============================================================
   Paths / Utils base
============================================================ */
const __filename = fileURLToPath(import.meta.url);
const __dirname = path.dirname(__filename);

function asArray(x) { return Array.isArray(x) ? x : []; }

function safeText(x) {
  if (x === null || x === undefined) return "";
  if (x instanceof Date) return x.toISOString().slice(0, 10);
  if (typeof x === "object") {
    try { return JSON.stringify(x); } catch { return String(x); }
  }
  return String(x);
}

function toNumber(x) {
  if (x === null || x === undefined) return 0;
  if (typeof x === "number") return Number.isFinite(x) ? x : 0;
  const n = Number(String(x).replace(/,/g, "").trim());
  return Number.isFinite(n) ? n : 0;
}

function money(x) { return `S/ ${toNumber(x).toFixed(2)}`; }
function clamp(n, min, max) { return Math.max(min, Math.min(max, n)); }

function exists(p) {
  try { return fs.existsSync(p); } catch { return false; }
}

function resolveLogoPath(logoPath) {
  if (logoPath && exists(logoPath)) return logoPath;

  const cwd = process.cwd();
  const candidates = [
    path.resolve(cwd, "backend/assets/logo.png"),
    path.resolve(cwd, "assets/logo.png"),
    path.resolve(__dirname, "../assets/logo.png"),
    path.resolve(__dirname, "../../backend/assets/logo.png"),
    "/app/backend/assets/logo.png",
  ];

  for (const c of candidates) if (exists(c)) return c;
  return null;
}

function formatDateTime(dt = new Date(), {
  locale = "es-PE",
  timeZone = "America/Lima",
} = {}) {
  try {
    const fmt = new Intl.DateTimeFormat(locale, {
      timeZone,
      year: "numeric",
      month: "2-digit",
      day: "2-digit",
      hour: "2-digit",
      minute: "2-digit",
      second: "2-digit",
      hour12: false,
    });
    return fmt.format(dt);
  } catch {
    return dt.toISOString().replace("T", " ").slice(0, 19);
  }
}

/* ============================================================
   Styles (institucional / compacto)
============================================================ */
const COLORS = {
  navy: "#0B1B3A",
  text: "#0F172A",
  muted: "#475569",
  line: "#E2E8F0",
  zebra: "#F8FAFC",
  white: "#FFFFFF",
  soft: "#EEF2F7",
};

const DEFAULTS = {
  headerBandH: 52,
  logoSize: 36,
  titleSize: 16,
  subtitleSize: 10,
  rightSize: 9,
  metaFont: 9,
  tableFont: 8.6,
  headerHeight: 18,
  padding: 2,
  minRowHeight: 12,
  maxRowHeight: 34,
};

// ✅ reserva real para el footer (evita que la tabla “choque” y evita paginación rara)
const FOOTER_RESERVE = 16;

/* ============================================================
   Column normalizer
============================================================ */
function isTextKey(key = "") {
  const k = String(key).toLowerCase();
  return /(direccion|contribuyente|nombre|nombres|ap_|descripcion|detalle|observ|ubigeo)/.test(k);
}

function isMoneyKey(key = "") {
  const k = String(key).toLowerCase();
  return /(monto|deuda|recaud|autovaluo|importe|total)/.test(k);
}

export function normalizeColumns(columns, rows = []) {
  if (Array.isArray(columns) && columns.length) {
    return columns
      .map((c) => {
        if (typeof c === "string") {
          return {
            key: c,
            label: c,
            align: isMoneyKey(c) ? "right" : "left",
            width: null,
            wrap: isTextKey(c),
            maxLines: isTextKey(c) ? 2 : 1,
            format: null,
          };
        }
        if (c && typeof c === "object") {
          const key = c.key;
          const wrap = (c.wrap === undefined) ? isTextKey(key) : !!c.wrap;
          const maxLines = (c.maxLines === undefined) ? (wrap ? 2 : 1) : c.maxLines;

          return {
            key,
            label: c.label ?? key,
            align: c.align ?? (isMoneyKey(key) ? "right" : "left"),
            width: c.width ?? null,
            wrap,
            maxLines,
            format: typeof c.format === "function" ? c.format : null,
          };
        }
        return null;
      })
      .filter(Boolean);
  }

  const first = rows?.[0] ?? {};
  return Object.keys(first).map((k) => ({
    key: k,
    label: k,
    align: isMoneyKey(k) ? "right" : "left",
    width: null,
    wrap: isTextKey(k),
    maxLines: isTextKey(k) ? 2 : 1,
    format: null,
  }));
}

/* ============================================================
   Buffer builder
============================================================ */
export async function buildPDFBuffer(buildFn, docOptions = {}) {
  return new Promise((resolve, reject) => {
    const doc = new PDFDocument({
      size: "A4",
      layout: "landscape",
      margin: 28,
      bufferPages: true,
      ...docOptions,
    });

    const chunks = [];
    doc.on("data", (d) => chunks.push(d));
    doc.on("end", () => resolve(Buffer.concat(chunks)));
    doc.on("error", reject);

    try {
      buildFn(doc);
      doc.end();
    } catch (e) {
      reject(e);
    }
  });
}

/* ============================================================
   Helpers layout seguros (evita paginado fantasma)
============================================================ */
function contentBottom(doc) {
  // ✅ deja espacio para footer SIEMPRE
  return doc.page.height - doc.page.margins.bottom - FOOTER_RESERVE;
}

function ensureSpace(doc, neededH) {
  const bottom = contentBottom(doc);
  if (doc.y + neededH > bottom) {
    doc.addPage();
    return true;
  }
  return false;
}

// ✅ recorta texto para que NO cause page-break interno en PDFKit
function fitTextToHeight(doc, text, width, maxH) {
  const s = safeText(text);
  if (!s) return "";
  if (doc.heightOfString(s, { width }) <= maxH) return s;

  const ell = "…";
  let lo = 0, hi = s.length;

  while (lo < hi) {
    const mid = Math.floor((lo + hi) / 2);
    const t = s.slice(0, mid) + ell;
    if (doc.heightOfString(t, { width }) <= maxH) lo = mid + 1;
    else hi = mid;
  }

  const cut = Math.max(0, lo - 1);
  return s.slice(0, cut) + ell;
}

/* ============================================================
   Header municipal (compacto)
============================================================ */
export function addMunicipalHeader(doc, {
  title = "Reporte",
  subtitle = "Municipalidad Distrital de Salcedo — Puno",
  rightText = "Sistema SALCEDO",
  logoPath = null,
  generatedAt = new Date(),
  timeZone = "America/Lima",
} = {}) {
  const { left, top } = doc.page.margins;
  const marginRight = doc.page.margins.right;
  const width = doc.page.width - left - marginRight;

  const bandH = DEFAULTS.headerBandH;
  const pad = 10;

  doc.save();
  doc.rect(left, top, width, bandH).fill(COLORS.navy);
  doc.restore();

  const resolvedLogo = resolveLogoPath(logoPath);
  let xText = left + pad;
  if (resolvedLogo) {
    try {
      doc.image(resolvedLogo, left + pad, top + (bandH - DEFAULTS.logoSize) / 2, {
        width: DEFAULTS.logoSize,
        height: DEFAULTS.logoSize,
      });
      xText = left + pad + DEFAULTS.logoSize + 10;
    } catch {
      xText = left + pad;
    }
  }

  const rightW = 200;

  doc.fillColor(COLORS.white);

  doc
    .font("Helvetica-Bold")
    .fontSize(DEFAULTS.subtitleSize)
    .text(subtitle, xText, top + 9, { width: width - (xText - left) - rightW, ellipsis: true });

  doc
    .font("Helvetica-Bold")
    .fontSize(DEFAULTS.titleSize)
    .text(title, xText, top + 24, { width: width - (xText - left) - rightW, ellipsis: true });

  const stamp = formatDateTime(generatedAt, { timeZone });

  doc
    .font("Helvetica")
    .fontSize(DEFAULTS.rightSize)
    .text(rightText, left, top + 12, { width, align: "right" });

  doc
    .font("Helvetica")
    .fontSize(DEFAULTS.rightSize)
    .text(`Generado: ${stamp}`, left, top + 28, { width, align: "right" });

  const lineY = top + bandH + 8;
  doc
    .moveTo(left, lineY)
    .lineTo(left + width, lineY)
    .lineWidth(1)
    .strokeColor(COLORS.line)
    .stroke();

  doc.fillColor(COLORS.text);
  doc.y = lineY + 6;
}

/* ============================================================
   Meta / filtros (sin “anio: | q:”)
============================================================ */
export function addMetaBlock(doc, meta, { rowsCount = null } = {}) {
  const { left } = doc.page.margins;
  const width = doc.page.width - doc.page.margins.left - doc.page.margins.right;

  let metaObj = null;

  if (Array.isArray(meta)) {
    const m = {};
    for (const it of meta) {
      const k = String(it?.label ?? "").trim();
      const v = it?.value;
      const vs = String(v ?? "").trim();
      if (!k) continue;
      if (!vs) continue;
      m[k] = v;
    }
    metaObj = m;
  } else if (meta && typeof meta === "object") {
    metaObj = meta;
  }

  let text = "";
  if (metaObj) {
    const parts = [];
    parts.push(`Año: ${metaObj.anio ? metaObj.anio : "Todos"}`);
    if (metaObj.q && String(metaObj.q).trim()) parts.push(`Búsqueda: ${String(metaObj.q).trim()}`);
    if (metaObj.from) parts.push(`Desde: ${metaObj.from}`);
    if (metaObj.to) parts.push(`Hasta: ${metaObj.to}`);
    if (metaObj.limit !== null && metaObj.limit !== undefined && String(metaObj.limit).trim() !== "")
      parts.push(`Límite: ${metaObj.limit}`);
    if (metaObj.offset && Number(metaObj.offset) > 0) parts.push(`Offset: ${metaObj.offset}`);
    text = parts.join("  |  ");
  } else {
    text = String(meta ?? "").trim();
  }

  if (rowsCount !== null && rowsCount !== undefined) {
    const rc = Number(rowsCount);
    if (Number.isFinite(rc)) text += (text ? "  |  " : "") + `Registros: ${rc}`;
  }

  text = String(text || "").trim();
  if (!text) return;

  const padX = 8, padY = 4;

  doc.font("Helvetica").fontSize(DEFAULTS.metaFont).fillColor(COLORS.muted);
  const h = doc.heightOfString(text, { width: width - padX * 2 });
  const boxH = h + padY * 2;

  // ✅ si no entra, saltar página ANTES (evita auto break invisible)
  ensureSpace(doc, boxH + 6);

  const y0 = doc.y;

  doc.save();
  doc.roundedRect(left, y0, width, boxH, 8).fill(COLORS.zebra);
  doc.restore();

  doc.text(text, left + padX, y0 + padY, { width: width - padX * 2 });

  doc.fillColor(COLORS.text);
  doc.y = y0 + boxH + 6;
}

/* ============================================================
   Tabla compacta
============================================================ */
function guessWidthByKey(key = "") {
  const k = String(key).toLowerCase();
  if (k === "dni") return 80;
  if (k === "anio") return 55;
  if (k === "semestre") return 65;
  if (k.includes("fecha")) return 95;
  if (k.includes("cod_predio")) return 95;
  if (k.includes("predios")) return 70;
  if (k.includes("estado")) return 80;
  if (isMoneyKey(k)) return 90;
  if (k.includes("contrib")) return 190;
  if (k.includes("direccion")) return null;
  return 110;
}

function computeWidths(cols, pageW) {
  const widths = new Array(cols.length).fill(null);

  let used = 0;
  let flexCount = 0;

  for (let i = 0; i < cols.length; i++) {
    const c = cols[i];
    const w = Number.isFinite(c.width) ? c.width : guessWidthByKey(c.key);
    if (Number.isFinite(w)) {
      widths[i] = w;
      used += w;
    } else {
      flexCount++;
    }
  }

  const remaining = Math.max(120, pageW - used);
  const flexW = remaining / Math.max(1, flexCount);

  for (let i = 0; i < cols.length; i++) {
    if (!Number.isFinite(widths[i])) widths[i] = flexW;
  }

  return widths;
}

function drawTableHeader(doc, { cols, widths, x0, y0, pageW, headerH, fontSize, padding }) {
  doc.save();
  doc.rect(x0, y0, pageW, headerH).fill(COLORS.navy);
  doc.restore();

  doc.font("Helvetica-Bold").fontSize(fontSize).fillColor(COLORS.white);

  let x = x0;
  for (let i = 0; i < cols.length; i++) {
    doc.text(
      safeText(cols[i].label ?? cols[i].key),
      x + padding,
      y0 + 4,
      { width: widths[i] - padding * 2, align: cols[i].align ?? "left", ellipsis: true }
    );
    x += widths[i];
  }

  doc
    .moveTo(x0, y0 + headerH)
    .lineTo(x0 + pageW, y0 + headerH)
    .lineWidth(1)
    .strokeColor(COLORS.line)
    .stroke();

  doc.fillColor(COLORS.text);
  doc.y = y0 + headerH;
}

export function addTable(doc, {
  title = "",
  columns = [],
  rows = [],
  fontSize = DEFAULTS.tableFont,
  headerHeight = DEFAULTS.headerHeight,
  minRowHeight = DEFAULTS.minRowHeight,
  maxRowHeight = DEFAULTS.maxRowHeight,
  padding = DEFAULTS.padding,
  zebra = true,
} = {}) {
  const data = asArray(rows);
  const cols = normalizeColumns(columns, data);

  const { left } = doc.page.margins;
  const marginRight = doc.page.margins.right;
  const pageW = doc.page.width - left - marginRight;

  if (title) {
    ensureSpace(doc, 16);
    doc.font("Helvetica-Bold").fontSize(11).fillColor(COLORS.text).text(title);
    doc.y += 3;
  }

  const widths = computeWidths(cols, pageW);

  ensureSpace(doc, headerHeight + 6);
  const x0 = left;

  drawTableHeader(doc, {
    cols, widths, x0, y0: doc.y, pageW, headerH: headerHeight, fontSize, padding: 6
  });

  doc.font("Helvetica").fontSize(fontSize).fillColor(COLORS.text);
  const lineH = doc.currentLineHeight(true);

  for (let r = 0; r < data.length; r++) {
    const row = data[r];

    // --- alto de fila coherente con el texto capado ---
    let rowH = minRowHeight;

    for (let i = 0; i < cols.length; i++) {
      const c = cols[i];
      let val = row?.[c.key];
      if (c.format) { try { val = c.format(val, row); } catch {} }

      const cellW = Math.max(20, widths[i] - padding * 2);
      const wrap = c.wrap !== false;

      if (!wrap) continue;

      const maxLines = clamp(Number(c.maxLines ?? 2), 1, 4);
      const maxTextH = maxLines * lineH;

      const txt = safeText(val);
      const h = doc.heightOfString(txt, { width: cellW });

      rowH = Math.max(rowH, Math.min(h, maxTextH) + padding * 2);
    }

    rowH = clamp(rowH, minRowHeight, maxRowHeight);

    const newPage = ensureSpace(doc, rowH + 4);
    if (newPage) {
      drawTableHeader(doc, {
        cols, widths, x0, y0: doc.y, pageW, headerH: headerHeight, fontSize, padding: 6
      });
      doc.font("Helvetica").fontSize(fontSize).fillColor(COLORS.text);
    }

    const rowTop = doc.y;
    const cellTop = rowTop + padding;

    if (zebra && r % 2 === 0) {
      doc.save();
      doc.rect(x0, rowTop, pageW, rowH).fill(COLORS.zebra);
      doc.restore();
    }

    let x = x0;

    for (let i = 0; i < cols.length; i++) {
      const c = cols[i];
      let val = row?.[c.key];
      if (c.format) { try { val = c.format(val, row); } catch {} }

      const cellW = Math.max(20, widths[i] - padding * 2);
      const wrap = c.wrap !== false;

      if (!wrap) {
        // 1 línea, ellipsis
        doc.text(
          safeText(val),
          x + padding,
          cellTop,
          { width: cellW, align: c.align ?? "left", ellipsis: true, lineBreak: false }
        );
      } else {
        // ✅ capar por altura REAL (máx líneas) ANTES de pintar
        const maxLines = clamp(Number(c.maxLines ?? 2), 1, 4);
        const maxTextH = maxLines * lineH;

        const fitted = fitTextToHeight(doc, val, cellW, maxTextH);

        doc.text(
          fitted,
          x + padding,
          cellTop,
          { width: cellW, align: c.align ?? "left", lineBreak: true }
        );
      }

      // congelar cursor para que no genere “escalera”
      doc.y = rowTop;
      x += widths[i];
    }

    doc
      .moveTo(x0, rowTop + rowH)
      .lineTo(x0 + pageW, rowTop + rowH)
      .lineWidth(1)
      .strokeColor(COLORS.soft)
      .stroke();

    doc.y = rowTop + rowH;
  }

  doc.y += 6;
}

/* ============================================================
   Footer paginado (SIN crear páginas nuevas)
============================================================ */
export function addPageNumbers(doc, {
  footerLeft = "Municipalidad Distrital de Salcedo — Puno",
  footerRight = "",
} = {}) {
  const range = doc.bufferedPageRange(); // { start, count }

  for (let i = range.start; i < range.start + range.count; i++) {
    doc.switchToPage(i);

    const savedX = doc.x;
    const savedY = doc.y;

    const { left } = doc.page.margins;
    const marginRight = doc.page.margins.right;
    const bottom = doc.page.margins.bottom;
    const width = doc.page.width - left - marginRight;

    // ✅ dibujar dentro del área segura (NO debajo del límite de margen)
    const y = doc.page.height - bottom - 10;

    doc
      .font("Helvetica")
      .fontSize(8)
      .fillColor(COLORS.muted)
      .text(footerLeft, left, y, { width, align: "left", lineBreak: false })
      .text(
        footerRight ? footerRight : `Página ${i + 1} de ${range.count}`,
        left,
        y,
        { width, align: "right", lineBreak: false }
      )
      .fillColor(COLORS.text);

    doc.x = savedX;
    doc.y = savedY;
  }
}

/* ============================================================
   Compat
============================================================ */
export function addHeader(doc, opts = {}) {
  return addMunicipalHeader(doc, {
    title: opts.title ?? "Reporte SALCEDO",
    subtitle: opts.subtitle ?? "Municipalidad Distrital de Salcedo — Puno",
    rightText: opts.rightText ?? "Sistema SALCEDO",
    logoPath: opts.logoPath ?? null,
    generatedAt: opts.generatedAt ?? new Date(),
    timeZone: opts.timeZone ?? "America/Lima",
  });
}

export function addMeta(doc, meta = []) {
  return addMetaBlock(doc, meta, {});
}

export function addKpis() { return; }

export const PDFFormats = { money };
