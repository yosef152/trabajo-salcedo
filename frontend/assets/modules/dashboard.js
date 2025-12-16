import { API } from "./api.js";
import { UI } from "./ui.js";

console.log("📊 [DASHBOARD] Módulo cargado correctamente");

let chartReca = null;
let chartDeuda = null;
let chartEstados = null;

/* =======================================================
   Estado de filtros
======================================================= */
const state = {
  anio: null,
  topN: 10,
};

/* =======================================================
   Helpers
======================================================= */
const $ = (id) => document.getElementById(id);

function pick(obj, keys) {
  for (const k of keys) {
    if (obj && obj[k] !== undefined && obj[k] !== null && obj[k] !== "") return obj[k];
  }
  return null;
}

function toNumber(x) {
  if (x === null || x === undefined) return 0;
  if (typeof x === "number") return Number.isFinite(x) ? x : 0;
  const s = String(x).replace(/,/g, "").trim();
  const n = Number(s);
  return Number.isFinite(n) ? n : 0;
}

function money(x) {
  return `S/ ${toNumber(x).toFixed(2)}`;
}

function fullName(row) {
  const direct = pick(row, ["contribuyente", "nombre_contribuyente", "nombre", "persona", "propietario"]);
  if (direct) return String(direct);

  const apPat = pick(row, ["ap_pat", "ap_paterno", "apellido_paterno", "paterno"]);
  const apMat = pick(row, ["ap_mat", "ap_materno", "apellido_materno", "materno"]);
  const nom = pick(row, ["nombres", "nombre", "name", "nombres_contribuyente"]);

  const joined = [apPat, apMat, nom].filter(Boolean).join(" ").trim();
  return joined || "—";
}

/* =======================================================
   Colapsables
======================================================= */
function initCollapsibles() {
  document.querySelectorAll(".section[data-collapse-key]").forEach((section) => {
    const key = section.getAttribute("data-collapse-key");
    const head = section.querySelector(".section-head");
    const btn = section.querySelector(".collapse-toggle");

    const saved = localStorage.getItem(`salcedo:dash:collapse:${key}`);
    if (saved === "1") section.classList.add("collapsed");

    const toggle = () => {
      section.classList.toggle("collapsed");
      localStorage.setItem(
        `salcedo:dash:collapse:${key}`,
        section.classList.contains("collapsed") ? "1" : "0"
      );
    };

    head?.addEventListener("click", (e) => {
      if (e.target.closest(".collapse-toggle")) return;
      toggle();
    });

    btn?.addEventListener("click", (e) => {
      e.preventDefault();
      e.stopPropagation();
      toggle();
    });
  });
}

/* =======================================================
   Chart helpers
======================================================= */
function destroyChart(ch) {
  try { ch?.destroy?.(); } catch {}
}

const MONTHS_ES = ["Ene","Feb","Mar","Abr","May","Jun","Jul","Ago","Sep","Oct","Nov","Dic"];

function normalizeMonthly(rows) {
  const map = new Map();
  (Array.isArray(rows) ? rows : []).forEach(r => {
    const m = toNumber(pick(r, ["mes","month"]));
    const t = toNumber(pick(r, ["total","monto","value","recaudado"]));
    if (m >= 1 && m <= 12) map.set(m, t);
  });
  return Array.from({ length: 12 }, (_, i) => map.get(i + 1) ?? 0);
}

/* =======================================================
   DASHBOARD API helpers (anio + limit)
   Nota: usamos API.get para poder mandar querystring
======================================================= */
async function apiResumen() {
  const anio = state.anio;
  return API.get(`/dashboard${anio ? `?anio=${encodeURIComponent(anio)}` : ""}`);
}

async function apiEstados() {
  const anio = state.anio;
  return API.get(`/dashboard/estados${anio ? `?anio=${encodeURIComponent(anio)}` : ""}`);
}

function qsAnioLimit({ anio, limit }) {
  const qs = new URLSearchParams();
  if (anio) qs.set("anio", String(anio));
  if (limit) qs.set("limit", String(limit));
  const s = qs.toString();
  return s ? `?${s}` : "";
}

async function apiTopPredios() {
  return API.get(`/dashboard/top-predios${qsAnioLimit({ anio: state.anio, limit: state.topN })}`);
}

async function apiTopContribuyentes() {
  return API.get(`/dashboard/top-contribuyentes${qsAnioLimit({ anio: state.anio, limit: state.topN })}`);
}

async function apiTopMorosos() {
  return API.get(`/dashboard/top-morosos${qsAnioLimit({ anio: state.anio, limit: state.topN })}`);
}

async function apiCuotasVencidas() {
  const limit = Math.max(state.topN, 20);
  return API.get(`/dashboard/cuotas-vencidas${qsAnioLimit({ anio: state.anio, limit })}`);
}

async function apiCuotasPorVencer() {
  const limit = Math.max(state.topN, 20);
  return API.get(`/dashboard/cuotas-por-vencer${qsAnioLimit({ anio: state.anio, limit })}`);
}

/* =======================================================
   KPI + Resumen
======================================================= */
async function cargarResumen() {
  const data = await apiResumen();

  const kpis = data?.kpis ?? {};
  const totalContrib = pick(kpis, ["total_contribuyentes", "contribuyentes"]);
  const totalPredios = pick(kpis, ["total_predios", "predios"]);

  $("cardTotalContribuyentes") && ($("cardTotalContribuyentes").innerText = String(toNumber(totalContrib)));
  $("cardTotalPredios") && ($("cardTotalPredios").innerText = String(toNumber(totalPredios)));

  $("cardDeuda") && ($("cardDeuda").innerText = money(pick(data, ["deuda_total"])));
  $("cardRecaudado") && ($("cardRecaudado").innerText = money(pick(data, ["total_recaudado"])));
}

/* =======================================================
   Charts
======================================================= */
async function cargarRecaudacionMensual() {
  const anio = state.anio ?? new Date().getFullYear();

  // IMPORTANTE: nunca mandar null/undefined al endpoint param
  const data = await API.dashboardRecaudacion(anio);
  const rows = Array.isArray(data) ? data : [];

  const labels = MONTHS_ES;
  const values = normalizeMonthly(rows);

  const ctx = $("chartRecaudacion")?.getContext("2d");
  if (!ctx) return;

  destroyChart(chartReca);

  chartReca = new Chart(ctx, {
    type: "line",
    data: {
      labels,
      datasets: [{
        label: `Recaudación ${anio}`,
        data: values,
        tension: 0.35,
        fill: true,
        pointRadius: 3,
        pointHoverRadius: 5
      }]
    },
    options: {
      responsive: true,
      maintainAspectRatio: false,
      plugins: {
        legend: { display: true },
        tooltip: { callbacks: { label: (c) => ` ${money(c.parsed.y)}` } }
      },
      scales: { y: { ticks: { callback: (v) => money(v) } } }
    }
  });

  const totalYear = values.reduce((a, b) => a + b, 0);
  $("recaudacionYearTotal") && ($("recaudacionYearTotal").innerText = money(totalYear));
}

async function cargarDeudaAnual() {
  const data = await API.dashboardDeudaAnual();
  const rows = Array.isArray(data) ? data : [];

  rows.sort((a, b) => toNumber(pick(a, ["anio"])) - toNumber(pick(b, ["anio"])));

  const labels = rows.map(r => String(pick(r, ["anio"]) ?? "—"));
  const values = rows.map(r => toNumber(pick(r, ["deuda","deuda_total","total"])) );

  const ctx = $("chartDeuda")?.getContext("2d");
  if (!ctx) return;

  destroyChart(chartDeuda);

  chartDeuda = new Chart(ctx, {
    type: "bar",
    data: { labels, datasets: [{ label: "Deuda por año", data: values }] },
    options: {
      responsive: true,
      maintainAspectRatio: false,
      plugins: {
        legend: { display: true },
        tooltip: { callbacks: { label: (c) => ` ${money(c.parsed.y)}` } }
      },
      scales: { y: { ticks: { callback: (v) => money(v) } } }
    }
  });
}

/* =======================================================
   Resumen por estados
======================================================= */
async function cargarResumenEstados() {
  const canvas = $("chartEstados");
  if (!canvas) return;

  const data = await apiEstados();
  const rows = Array.isArray(data) ? data : [];

  const map = new Map();
  rows.forEach(r => {
    const e = String(pick(r, ["estado"]) ?? "").toUpperCase();
    map.set(e, toNumber(pick(r, ["total","cantidad","count"])));
  });

  const labels = ["PAGADO","PENDIENTE","MOROSO"];
  const values = labels.map(l => map.get(l) ?? 0);

  const ctx = canvas.getContext("2d");
  destroyChart(chartEstados);

  chartEstados = new Chart(ctx, {
    type: "doughnut",
    data: { labels, datasets: [{ data: values }] },
    options: {
      responsive: true,
      maintainAspectRatio: false,
      plugins: {
        legend: { position: "bottom" },
        tooltip: { callbacks: { label: (c) => ` ${c.label}: ${toNumber(c.parsed)}` } }
      }
    }
  });

  $("estadoPagado") && ($("estadoPagado").innerText = String(values[0]));
  $("estadoPendiente") && ($("estadoPendiente").innerText = String(values[1]));
  $("estadoMoroso") && ($("estadoMoroso").innerText = String(values[2]));
}

/* =======================================================
   Tablas
======================================================= */
function fillTableBody(tableId, rows, htmlRowFn) {
  const table = $(tableId);
  const tbody = table?.querySelector("tbody");
  if (!tbody) return;

  if (!rows || rows.length === 0) {
    tbody.innerHTML = `<tr><td colspan="10" style="opacity:.7;padding:12px;">Sin registros.</td></tr>`;
    return;
  }
  tbody.innerHTML = rows.map(htmlRowFn).join("");
}

async function cargarTopPredios() {
  const data = await apiTopPredios();
  const rows = Array.isArray(data) ? data : [];

  rows.sort((a,b) => toNumber(pick(b, ["deuda_total","deuda"])) - toNumber(pick(a, ["deuda_total","deuda"])));

  fillTableBody("tablaTopPredios", rows, (r) => {
    const cod = pick(r, ["cod_predio"]) ?? "—";
    const nombre = fullName(r);
    const deuda = toNumber(pick(r, ["deuda_total","deuda"]));
    return `<tr><td>${cod}</td><td>${nombre}</td><td>${money(deuda)}</td></tr>`;
  });
}

async function cargarTopContribuyentes() {
  const data = await apiTopContribuyentes();
  const rows = Array.isArray(data) ? data : [];

  rows.sort((a,b) =>
    toNumber(pick(b, ["total_pagado","total","recaudado","pagos"])) -
    toNumber(pick(a, ["total_pagado","total","recaudado","pagos"]))
  );

  fillTableBody("tablaTopContribuyentes", rows, (r) => {
    const dni = pick(r, ["dni"]) ?? "—";
    const nombre = fullName(r);
    const raw = pick(r, ["total_pagado","total","recaudado"]);
    const pagosCount = pick(r, ["pagos"]);
    const val = raw !== null ? money(raw) : (pagosCount !== null ? String(toNumber(pagosCount)) : "—");
    return `<tr><td>${dni}</td><td>${nombre}</td><td>${val}</td></tr>`;
  });
}

async function cargarTopMorosos() {
  const table = $("tablaTopMorosos");
  if (!table) return;

  const data = await apiTopMorosos();
  const rows = Array.isArray(data) ? data : [];

  rows.sort((a,b) => toNumber(pick(b, ["deuda_total","deuda"])) - toNumber(pick(a, ["deuda_total","deuda"])));

  fillTableBody("tablaTopMorosos", rows, (r) => {
    const dni = pick(r, ["dni"]) ?? "—";
    const nombre = fullName(r);
    const deuda = toNumber(pick(r, ["deuda_total","deuda"]));
    return `<tr><td>${dni}</td><td>${nombre}</td><td>${money(deuda)}</td></tr>`;
  });
}

async function cargarCuotasVencidas() {
  const data = await apiCuotasVencidas();
  const rows = Array.isArray(data) ? data : [];

  rows.sort((a,b) => toNumber(pick(b, ["monto"])) - toNumber(pick(a, ["monto"])));

  fillTableBody("tablaCuotasVencidas", rows, (r) => {
    const anio = pick(r, ["anio"]) ?? "—";
    const sem  = pick(r, ["semestre"]) ?? "—";
    const pred = pick(r, ["cod_predio"]) ?? "—";
    const monto = toNumber(pick(r, ["monto"]));
    return `<tr><td>${anio}</td><td>${sem}</td><td>${pred}</td><td>${money(monto)}</td></tr>`;
  });
}

async function cargarCuotasPorVencer() {
  const data = await apiCuotasPorVencer();
  const rows = Array.isArray(data) ? data : [];

  rows.sort((a,b) => toNumber(pick(b, ["monto"])) - toNumber(pick(a, ["monto"])));

  fillTableBody("tablaCuotasPorVencer", rows, (r) => {
    const anio = pick(r, ["anio"]) ?? "—";
    const sem  = pick(r, ["semestre"]) ?? "—";
    const pred = pick(r, ["cod_predio"]) ?? "—";
    const monto = toNumber(pick(r, ["monto"]));
    return `<tr><td>${anio}</td><td>${sem}</td><td>${pred}</td><td>${money(monto)}</td></tr>`;
  });
}

/* =======================================================
   Apply filters
======================================================= */
async function applyFilters() {
  try {
    UI.showLoader();

    await Promise.allSettled([
      cargarResumen(),
      cargarResumenEstados(),
      cargarRecaudacionMensual(),
      cargarDeudaAnual(),
      cargarTopPredios(),
      cargarTopContribuyentes(),
      cargarTopMorosos(),
      cargarCuotasVencidas(),
      cargarCuotasPorVencer()
    ]);
  } catch (err) {
    console.error("❌ [DASHBOARD] applyFilters error:", err);
    UI.toast("Error aplicando filtros del dashboard", "error");
  } finally {
    UI.hideLoader();
  }
}

/* =======================================================
   Bind UI filters
======================================================= */
function bindFilters() {
  const selYear = $("selectDashboardYear");
  const selTopN = $("selectTopN");

  const defaultYear = new Date().getFullYear();

  const syncState = () => {
    const y = selYear ? parseInt(selYear.value, 10) : defaultYear;
    state.anio = Number.isFinite(y) ? y : defaultYear;

    if (selTopN) {
      const t = parseInt(selTopN.value, 10);
      state.topN = Number.isFinite(t) ? t : 10;
    } else {
      state.topN = state.topN || 10;
    }
  };

  selYear?.addEventListener("change", async () => {
    syncState();
    await applyFilters();
  });

  selTopN?.addEventListener("change", async () => {
    syncState();
    await applyFilters();
  });

  syncState();
}

/* =======================================================
   Init
======================================================= */
export async function initDashboard() {
  console.log("⚙️ [DASHBOARD] Inicializando...");

  initCollapsibles();
  bindFilters();

  await applyFilters();

  console.log("✅ [DASHBOARD] Listo");
}

export default { initDashboard };

/* =======================================================
   ✅ Auto-init seguro (para que sea automático al entrar)
======================================================= */
window.addEventListener("DOMContentLoaded", async () => {
  const isDashboard =
    document.getElementById("dashboardRoot") ||
    document.getElementById("chartRecaudacion") ||
    document.getElementById("chartDeuda");

  if (!isDashboard) return;

  if (window.__SALCEDO_DASHBOARD_INITED__) return;
  window.__SALCEDO_DASHBOARD_INITED__ = true;

  try {
    UI.hideLoader?.();
    await initDashboard();
  } catch (e) {
    console.error("❌ [DASHBOARD] auto-init error:", e);
  }
});
