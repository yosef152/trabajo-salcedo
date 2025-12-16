// frontend/assets/modules/reportes.js
import { API } from "./api.js";
import { UI } from "./ui.js";

console.log("📄 [REPORTES] Módulo cargado");

/* =======================================================
   Helpers DOM
======================================================= */
const $ = (id) => document.getElementById(id);

function toInt(v, fallback = null) {
  const n = parseInt(String(v ?? ""), 10);
  return Number.isFinite(n) ? n : fallback;
}

function uniq(arr) {
  return Array.from(new Set(arr));
}

function safe(v) {
  return v === null || v === undefined ? "" : String(v);
}

/* =======================================================
   ✅ KEYS REALES DEL BACKEND (NO cambiar backend)
======================================================= */
const FALLBACK_REPORTS = [
  { key: "contribuyentes_resumen", title: "Contribuyentes — Resumen", hint: "DNI, nombres, dirección, deuda, recaudado, estado" },
  { key: "padron_predios",         title: "Padrón de predios",        hint: "Catastro: predios + contribuyente" },
  { key: "cuotas_vencidas",        title: "Cuotas vencidas",          hint: "Lista operativa de cobro (pendientes/morosas)" },
  { key: "pagos",                  title: "Pagos",                   hint: "Auditoría de recaudación por fechas" },
];

/* =======================================================
   ✅ Campos reales (según tu reportes.service.js)
   (esto alimenta el columnsBox)
======================================================= */
const REPORT_COLUMNS = {
  contribuyentes_resumen: [
    { key: "dni", label: "DNI", checked: true },
    { key: "nombre_completo", label: "Contribuyente", checked: true },
    { key: "direccion", label: "Dirección", checked: true },
    { key: "total_predios", label: "Total predios", checked: true },
    { key: "deuda_total", label: "Deuda total (S/)", checked: true },
    { key: "recaudado_total", label: "Recaudado total (S/)", checked: true },
    { key: "estado_general", label: "Estado general", checked: true },

    // extras opcionales
    { key: "id_contribuyente", label: "ID", checked: false },
    { key: "nombres", label: "Nombres", checked: false },
    { key: "ap_pat", label: "Apellido paterno", checked: false },
    { key: "ap_mat", label: "Apellido materno", checked: false },
    { key: "ubigeo_dir", label: "Ubigeo", checked: false },
    { key: "cuotas_pendientes", label: "Cuotas pendientes", checked: false },
    { key: "cuotas_pagadas", label: "Cuotas pagadas", checked: false },
  ],

  cuotas_vencidas: [
    { key: "anio", label: "Año", checked: true },
    { key: "semestre", label: "Semestre", checked: true },
    { key: "cod_predio", label: "Predio", checked: true },
    { key: "dni", label: "DNI", checked: true },
    { key: "contribuyente", label: "Contribuyente", checked: true },
    { key: "monto", label: "Monto (S/)", checked: true },
    { key: "estado", label: "Estado", checked: true },
    { key: "direccion", label: "Dirección", checked: false },
  ],

  pagos: [
    { key: "fecha_pago", label: "Fecha pago", checked: true },
    { key: "anio", label: "Año", checked: true },
    { key: "semestre", label: "Semestre", checked: true },
    { key: "monto", label: "Monto (S/)", checked: true },
    { key: "cod_predio", label: "Predio", checked: true },
    { key: "dni", label: "DNI", checked: true },
    { key: "contribuyente", label: "Contribuyente", checked: true },
  ],

  padron_predios: [
    { key: "cod_predio", label: "Código", checked: true },
    { key: "tipo", label: "Tipo", checked: true },
    { key: "uso", label: "Uso", checked: true },
    { key: "area_m2", label: "Área (m²)", checked: true },
    { key: "autovaluo", label: "Autovalúo (S/)", checked: true },
    { key: "dni", label: "DNI", checked: true },
    { key: "contribuyente", label: "Contribuyente", checked: true },
    { key: "direccion", label: "Dirección", checked: false },
  ],
};

/* =======================================================
   Descarga (blob) directo con API.base
======================================================= */
async function fetchBlob(path, params = {}) {
  const qs = new URLSearchParams();
  for (const [k, v] of Object.entries(params)) {
    if (v === null || v === undefined || v === "") continue;
    qs.set(k, String(v));
  }

  const url = `${API.base}${path}${qs.toString() ? `?${qs.toString()}` : ""}`;
  const res = await fetch(url, { method: "GET" });

  if (!res.ok) {
    const raw = await res.text();
    let msg = `Error ${res.status}`;
    try {
      const j = JSON.parse(raw);
      msg = j?.error || j?.message || msg;
    } catch {
      if (raw) msg = raw;
    }
    throw new Error(msg);
  }

  const blob = await res.blob();

  const dispo = res.headers.get("content-disposition") || "";
  let filename = "";
  const m = dispo.match(/filename\*?=(?:UTF-8'')?["']?([^"';\n]+)["']?/i);
  if (m && m[1]) filename = decodeURIComponent(m[1]);

  return { blob, filename };
}

function downloadBlob(blob, filename) {
  const url = URL.createObjectURL(blob);
  const a = document.createElement("a");
  a.href = url;
  a.download = filename || "reporte";
  document.body.appendChild(a);
  a.click();
  a.remove();
  setTimeout(() => URL.revokeObjectURL(url), 1000);
}

/* =======================================================
   UI: columnas
======================================================= */
function renderColumnsFor(key) {
  const box = $("columnsBox");
  if (!box) return;

  const cols = REPORT_COLUMNS[key] || [];
  if (!cols.length) {
    box.innerHTML = `<div style="opacity:.7">No hay columnas configuradas para este reporte.</div>`;
    return;
  }

  box.innerHTML = cols.map((c) => `
    <label class="col-item">
      <input type="checkbox" value="${c.key}" ${c.checked ? "checked" : ""}>
      <span>${c.label}</span>
    </label>
  `).join("");
}

function getSelectedColumns() {
  const box = $("columnsBox");
  if (!box) return [];
  return uniq(
    Array.from(box.querySelectorAll('input[type="checkbox"]:checked'))
      .map((i) => i.value)
      .filter(Boolean)
  );
}

/* =======================================================
   Params desde UI
======================================================= */
function buildParams() {
  const key = $("selectReporte")?.value || "";
  const format = ($("selectFormato")?.value || "pdf").toLowerCase(); // csv|pdf
  const anio = toInt($("selectAnio")?.value, null);
  const limit = toInt($("selectLimit")?.value, null);

  const columns = getSelectedColumns();

  return {
    key,
    format,
    anio,
    limit,
    columns: columns.length ? columns.join(",") : "",
  };
}

function buildFilename({ key, format, anio }) {
  const d = new Date();
  const stamp =
    `${d.getFullYear()}${String(d.getMonth() + 1).padStart(2, "0")}${String(d.getDate()).padStart(2, "0")}_` +
    `${String(d.getHours()).padStart(2, "0")}${String(d.getMinutes()).padStart(2, "0")}`;

  const y = anio ? `_${anio}` : "";
  return `salcedo_${key}${y}_${stamp}.${format}`;
}

/* =======================================================
   Cargar reportes/años desde backend
======================================================= */
async function tryLoadReportList() {
  try {
    const data = await API.get("/reportes");
    const list = Array.isArray(data) ? data : (Array.isArray(data?.items) ? data.items : null);
    if (!list || !list.length) return FALLBACK_REPORTS;

    return list.map((r) => ({
      key: safe(r.key || r.id || r.slug),
      title: safe(r.title || r.nombre || r.label || r.key),
      hint: safe(r.hint || r.descripcion || ""),
    })).filter(r => r.key);
  } catch {
    return FALLBACK_REPORTS;
  }
}

async function tryLoadYears() {
  try {
    const data = await API.get("/reportes/anios");
    const years = Array.isArray(data) ? data : (Array.isArray(data?.anios) ? data.anios : []);
    return years.map((y) => String(y)).filter(Boolean);
  } catch {
    return [];
  }
}

/* =======================================================
   UI helpers
======================================================= */
function setSelectOptions(select, options, { keepValue = true } = {}) {
  if (!select) return;
  const current = select.value;
  select.innerHTML = options.map(o => `<option value="${o.value}">${o.label}</option>`).join("");
  if (keepValue && current && select.querySelector(`option[value="${CSS.escape(current)}"]`)) {
    select.value = current;
  }
}

function renderHint(reports, key) {
  const hint = $("reportHint");
  if (!hint) return;
  const r = reports.find(x => x.key === key);
  hint.textContent = r?.hint || "";
}

/* =======================================================
   Acción principal: descargar CSV/PDF
======================================================= */
async function generarReporte() {
  const p = buildParams();

  if (!p.key) return UI.toast("Seleccione un reporte", "warning");
  if (!["csv", "pdf"].includes(p.format)) return UI.toast("Formato inválido", "warning");

  // si no hay columnsBox (o no quieren elegir columnas), ponemos defaults del reporte
  let cols = p.columns;
  if (!cols) {
    const defaults = (REPORT_COLUMNS[p.key] || []).filter(c => c.checked).map(c => c.key);
    cols = defaults.join(",");
  }
  if (!cols) return UI.toast("Seleccione al menos 1 campo", "warning");

  try {
    UI.showLoader();

    const path = `/reportes/${encodeURIComponent(p.key)}/${p.format}`;

    const { blob, filename } = await fetchBlob(path, {
      anio: p.anio ?? "",
      limit: p.limit ?? "",
      columns: cols, // ✅ el backend lo parsea como fields/columns según tu controller
    });

    downloadBlob(blob, filename || buildFilename(p));
    UI.toast("Reporte generado ✅", "success");
  } catch (e) {
    console.error("❌ [REPORTES] generarReporte", e);
    UI.toast(e.message || "No se pudo generar el reporte", "error");
  } finally {
    UI.hideLoader();
  }
}

/* =======================================================
   Init
======================================================= */
export async function initReportes() {
  const selReporte = $("selectReporte");
  const btnGen = $("btnGenerarReporte");

  if (!selReporte || !btnGen) {
    console.warn("🟨 [REPORTES] UI no detectada (#selectReporte / #btnGenerarReporte).");
    return;
  }

  // Formato
  const selFormato = $("selectFormato");
  if (selFormato) {
    setSelectOptions(selFormato, [
      { value: "pdf", label: "PDF" },
      { value: "csv", label: "CSV" },
    ]);
  }

  // Reportes
  const reports = await tryLoadReportList();
  setSelectOptions(selReporte, reports.map(r => ({ value: r.key, label: r.title })), { keepValue: false });

  // hint + columnas inicial
  renderHint(reports, selReporte.value);
  renderColumnsFor(selReporte.value);

  // Años
  const selAnio = $("selectAnio");
  const years = await tryLoadYears();
  if (selAnio && years.length) {
    const opts = [{ value: "", label: "Todos" }, ...years.map(y => ({ value: y, label: y }))];
    setSelectOptions(selAnio, opts, { keepValue: true });
  }

  // listeners
  selReporte.addEventListener("change", () => {
    renderHint(reports, selReporte.value);
    renderColumnsFor(selReporte.value);
  });

  btnGen.addEventListener("click", (e) => {
    e.preventDefault();
    generarReporte();
  });

  console.log("✅ [REPORTES] Listo");
}

window.addEventListener("DOMContentLoaded", () => {
  try { initReportes(); } catch (e) { console.error("❌ [REPORTES] auto-init", e); }
});

export default { initReportes };
