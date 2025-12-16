import { API } from "./api.js";
import { UI } from "./ui.js";

/* 🔗 Acciones CRUD para usar sus modales */
import { cargarPredio, eliminarPredio } from "./predios.js";
import { cargarPeriodo, eliminarPeriodo, mostrarCuotasPeriodo } from "./periodos.js";
import { cargarCuota, pagarCuotaGeneral } from "./cuotas.js";

console.log("🟦 [CONTRIBUYENTES] Módulo cargado correctamente.");

let contribuyenteActual = null;

/* Cache local sidebar */
let cachePredios = [];
let cachePeriodos = [];
let cacheCuotas = [];

/* Evitar duplicar listeners */
let delegatesReady = false;
let eventsReady = false;
let filtersReady = false;

/* Para evitar spam de toasts */
let lastToastDeudaFor = null;

/* Anti “reset” por carreras */
let refreshInFlight = null;
let refreshPending = false;

/* =======================================================
   🗺️ MAPA SAFE (NO romper si no hay Leaflet)
======================================================= */
let _MAPA = null;
async function ensureMAPA() {
  if (_MAPA) return _MAPA;

  const hasMapDom =
    !!document.getElementById("map") ||
    !!document.querySelector(".leaflet-container");

  if (!hasMapDom) return null;

  try {
    const mod = await import("./mapa.js");
    _MAPA = mod?.MAPA ?? null;
    return _MAPA;
  } catch (err) {
    console.warn("⚠️ No se pudo cargar mapa.js (Leaflet no está disponible).", err);
    return null;
  }
}

/* =======================================================
   Helpers base
======================================================= */
function getContribuyenteIdActual() {
  return contribuyenteActual?.id_contribuyente ?? null;
}
function safeArray(x) {
  return Array.isArray(x) ? x : [];
}
function pickOrKeep(newVal, oldVal) {
  const v = (newVal ?? "").toString().trim();
  if (v.length === 0) return oldVal ?? null;
  return v;
}
function toNum(v) {
  const n = Number(v);
  return Number.isFinite(n) ? n : null;
}

/* =======================================================
   ✅ FILTROS GLOBALES (AÑO / SEMESTRE)
   - No rompe si no existen selects en HTML
======================================================= */
function getAnioFiltro() {
  const el =
    document.getElementById("filtroAnio") ||
    document.getElementById("selectAnio") ||
    document.getElementById("anioFiltro");

  const raw = el?.value ?? window.__SALCEDO_ANIO__ ?? null;
  const n = toNum(raw);
  return n && n > 1900 && n < 2200 ? n : null;
}

function normalizeSemestreValue(v) {
  if (v == null) return null;
  const s = String(v).trim().toUpperCase();
  if (!s) return null;

  if (s === "1" || s === "I" || s.includes("1")) return 1;
  if (s === "2" || s === "II" || s.includes("2")) return 2;

  const n = toNum(s);
  return (n === 1 || n === 2) ? n : null;
}

function getSemestreFiltro() {
  const el =
    document.getElementById("filtroSemestre") ||
    document.getElementById("selectSemestre") ||
    document.getElementById("semestreFiltro");

  const raw = el?.value ?? window.__SALCEDO_SEMESTRE__ ?? null;
  return normalizeSemestreValue(raw);
}

function setFiltrosGlobales({ anio = undefined, semestre = undefined } = {}) {
  if (anio !== undefined) window.__SALCEDO_ANIO__ = anio;
  if (semestre !== undefined) window.__SALCEDO_SEMESTRE__ = semestre;
}

function emitFiltrosChanged(detail = {}) {
  document.dispatchEvent(new CustomEvent("salcedo:filtros:changed", { detail }));
}

/* =======================================================
   ✅ NORMALIZACIÓN DE ESTADOS (arregla “no sale naranja”)
======================================================= */
function normalizeEstado(raw) {
  const s = String(raw ?? "").trim().toUpperCase();
  if (!s) return null;

  if (["PEND", "PENDING", "PENDIENTE", "POR PAGAR", "EN PROCESO"].includes(s)) return "PENDIENTE";
  if (["MOROSO", "MORA", "VENCIDO", "ATRASADO", "OVERDUE"].includes(s)) return "MOROSO";
  if (["PAGADO", "PAGO", "CANCELADO", "OK", "PAID"].includes(s)) return "PAGADO";

  return s;
}

/* Fallback de estado basado en cuotas (si el backend no devuelve PENDIENTE) */
function estadoDesdeCuotas(cuotas = []) {
  const estados = safeArray(cuotas).map(c => normalizeEstado(c?.estado)).filter(Boolean);
  if (estados.some(e => e === "MOROSO")) return "MOROSO";
  if (estados.some(e => e === "PENDIENTE")) return "PENDIENTE";
  if (estados.length > 0) return "PAGADO";
  return null;
}

function normalizeCuotas(list = []) {
  return safeArray(list).map(c => ({
    ...c,
    estado: normalizeEstado(c?.estado) ?? c?.estado
  }));
}
function normalizePeriodos(list = []) {
  return safeArray(list).map(p => ({
    ...p,
    estado_general: normalizeEstado(p?.estado_general) ?? p?.estado_general
  }));
}

/* =======================================================
   🔄 REFRESCAR LISTAS DEL SIDEBAR (ROBUSTO + FILTROS)
======================================================= */
async function refrescarSeccionesSidebar(id_contribuyente, opts = {}) {
  if (!id_contribuyente) return;

  const { silentDeudaToast = true } = opts;
  const token = String(id_contribuyente);

  const anio = getAnioFiltro();
  const semestre = getSemestreFiltro();

  const settled = await Promise.allSettled([
    API.getPrediosContribuyente(id_contribuyente),
    API.getDeudaContribuyente(id_contribuyente),
    API.getEstadoContribuyente(id_contribuyente, anio),
    API.getCuotasContribuyente(id_contribuyente, anio)
  ]);

  if (String(getContribuyenteIdActual()) !== token) return;

  const predios   = settled[0].status === "fulfilled" ? settled[0].value : cachePredios;
  const deuda     = settled[1].status === "fulfilled" ? settled[1].value : null;
  const estadoRes = settled[2].status === "fulfilled" ? settled[2].value : null;
  const cuotasRes = settled[3].status === "fulfilled" ? settled[3].value : cacheCuotas;

  cachePredios = safeArray(predios);
  cacheCuotas  = normalizeCuotas(safeArray(cuotasRes));

  // filtro semestre en FRONT
  const cuotasFiltradas = semestre
    ? cacheCuotas.filter(c => normalizeSemestreValue(c?.semestre) === semestre)
    : cacheCuotas;

  UI.loadPredios(cachePredios);
  UI.loadCuotas(cuotasFiltradas);

  // ✅ Estado: backend primero; si no viene, fallback por cuotas
  let estado = normalizeEstado(estadoRes?.estado);
  if (!estado) estado = estadoDesdeCuotas(cuotasFiltradas);
  if (estado) UI.loadEstado(estado);

  if (!silentDeudaToast && deuda?.deuda_total !== undefined && deuda?.deuda_total !== null) {
    if (lastToastDeudaFor !== token) {
      lastToastDeudaFor = token;
      UI.toast(`Deuda total: S/. ${Number(deuda.deuda_total).toFixed(2)}`, "info");
    }
  }

  // Periodos por predio
  if (cachePredios.length === 0) {
    cachePeriodos = [];
    UI.loadPeriodos(cachePeriodos);
    return;
  }

  const perSettled = await Promise.allSettled(
    cachePredios.map(async (p) => {
      const per = await API.getPeriodosPredio(p.id_predio);
      const norm = normalizePeriodos(safeArray(per));
      return norm.map(x => ({ ...x, _cod_predio: p.cod_predio }));
    })
  );

  if (String(getContribuyenteIdActual()) !== token) return;

  const fulfilled = perSettled.filter(r => r.status === "fulfilled");
  const periodos = fulfilled.flatMap(r => r.value);

  if (fulfilled.length > 0) cachePeriodos = periodos; // puede ser []
  // si todo falló -> no tocamos cachePeriodos (anti reset)

  const periodosFiltrados = anio
    ? cachePeriodos.filter(p => Number(p?.anio) === Number(anio))
    : cachePeriodos;

  UI.loadPeriodos(periodosFiltrados);
}

/* =======================================================
   ✅ Cola de refresh (anti-carreras / anti-resets)
======================================================= */
async function requestRefresh(reason = "unknown", detail = {}) {
  const idc = getContribuyenteIdActual();
  if (!idc) return;

  if (detail?.contribuyenteId && String(detail.contribuyenteId) !== String(idc)) return;

  if (refreshInFlight) {
    refreshPending = true;
    return;
  }

  refreshInFlight = (async () => {
    await refrescarSeccionesSidebar(idc, { silentDeudaToast: true });
  })()
    .catch((err) => {
      console.error("❌ [CONTRIB] refresh error:", err);
      UI.toast("No se pudo refrescar el sidebar (intenta nuevamente)", "error");
    })
    .finally(async () => {
      refreshInFlight = null;
      if (refreshPending) {
        refreshPending = false;
        await requestRefresh("pending", {});
      }
    });
}

/* =======================================================
   📌 CARGAR SIDEBAR DEL CONTRIBUYENTE
======================================================= */
export async function cargarContribuyenteSidebar(id) {
  UI.showLoader();
  console.log("🔵 [CONTRIB] Cargando contribuyente", id);

  try {
    const datos = await API.getContribuyente(id);
    contribuyenteActual = datos;

    lastToastDeudaFor = null;

    const MAPA = await ensureMAPA();
    if (MAPA) MAPA.ultimoContribuyenteID = datos?.id_contribuyente ?? id;

    UI.loadContribuyente(datos);

    const lat = toNum(datos?.lat ?? datos?.LATITUD);
    const lon = toNum(datos?.lon ?? datos?.LONGITUD);
    if (lat !== null && lon !== null && MAPA?.map) {
      MAPA.map.setView([lat, lon], 18);
    }

    await refrescarSeccionesSidebar(datos.id_contribuyente, { silentDeudaToast: false });

    UI.switchTab("datos");
    UI.showSidebar();
  } catch (err) {
    console.error("❌ Error al cargar sidebar:", err);
    UI.toast("No se pudo cargar el contribuyente", "error");
  } finally {
    UI.hideLoader();
  }
}

/* =======================================================
   💾 GUARDAR CAMBIOS DEL CONTRIBUYENTE
======================================================= */
export async function guardarContribuyenteSidebar() {
  if (!contribuyenteActual) return UI.toast("No hay contribuyente cargado.", "error");

  const id = contribuyenteActual.id_contribuyente;

  const body = {
    dni:        pickOrKeep(document.getElementById("sb-dni")?.value, contribuyenteActual.dni ?? contribuyenteActual.DNI),
    ap_pat:     pickOrKeep(document.getElementById("sb-ap-paterno")?.value, contribuyenteActual.ap_pat ?? contribuyenteActual.AP_PAT),
    ap_mat:     pickOrKeep(document.getElementById("sb-ap-materno")?.value, contribuyenteActual.ap_mat ?? contribuyenteActual.AP_MAT),
    nombres:    pickOrKeep(document.getElementById("sb-nombres")?.value, contribuyenteActual.nombres ?? contribuyenteActual.NOMBRES),
    direccion:  pickOrKeep(document.getElementById("sb-direccion")?.value, contribuyenteActual.direccion ?? contribuyenteActual.DIRECCION),
    ubigeo_dir: pickOrKeep(document.getElementById("sb-ubigeo")?.value, contribuyenteActual.ubigeo_dir ?? contribuyenteActual.UBIGEO_DIR),

    fecha_nac: contribuyenteActual.fecha_nac ?? null,
    lat: contribuyenteActual.lat ?? null,
    lon: contribuyenteActual.lon ?? null
  };

  const ok = await UI.confirmar("¿Guardar cambios?", "Se actualizarán los datos del contribuyente.");
  if (!ok) return;

  try {
    UI.showLoader();
    await API.updateContribuyente(id, body);
    UI.toast("Datos actualizados correctamente", "success");

    const MAPA = await ensureMAPA();
    if (typeof MAPA?.loadContribuyentes === "function") {
      await MAPA.loadContribuyentes({ force: true });
    }

    await cargarContribuyenteSidebar(id);
  } catch (err) {
    console.error("❌ Error al guardar contribuyente:", err);
    UI.toast("No se pudo guardar los cambios", "error");
  } finally {
    UI.hideLoader();
  }
}

/* =======================================================
   ➕ CREAR CONTRIBUYENTE (SweetAlert2)
======================================================= */
async function crearContribuyenteDesdeUI() {
  if (typeof Swal === "undefined") {
    UI.toast("SweetAlert2 no está cargado", "error");
    return;
  }

  const { value, isConfirmed } = await Swal.fire({
    title: "Nuevo contribuyente",
    html: `
      <input id="sw-dni" class="swal2-input" placeholder="DNI (8 dígitos)">
      <input id="sw-ap" class="swal2-input" placeholder="Apellido paterno">
      <input id="sw-am" class="swal2-input" placeholder="Apellido materno">
      <input id="sw-nom" class="swal2-input" placeholder="Nombres">
      <input id="sw-ubi" class="swal2-input" placeholder="Ubigeo">
      <input id="sw-dir" class="swal2-input" placeholder="Dirección">
      <input id="sw-lat" class="swal2-input" placeholder="Latitud (opcional)">
      <input id="sw-lon" class="swal2-input" placeholder="Longitud (opcional)">
    `,
    focusConfirm: false,
    showCancelButton: true,
    confirmButtonText: "Crear",
    cancelButtonText: "Cancelar",
    preConfirm: () => {
      const dni = document.getElementById("sw-dni")?.value?.trim() || "";
      if (!/^\d{8}$/.test(dni)) {
        Swal.showValidationMessage("DNI inválido (debe tener 8 dígitos)");
        return null;
      }

      const lat = toNum(document.getElementById("sw-lat")?.value);
      const lon = toNum(document.getElementById("sw-lon")?.value);

      return {
        dni,
        ap_pat: document.getElementById("sw-ap")?.value?.trim() || null,
        ap_mat: document.getElementById("sw-am")?.value?.trim() || null,
        nombres: document.getElementById("sw-nom")?.value?.trim() || null,
        ubigeo_dir: document.getElementById("sw-ubi")?.value?.trim() || null,
        direccion: document.getElementById("sw-dir")?.value?.trim() || null,
        fecha_nac: null,
        lat,
        lon
      };
    }
  });

  if (!isConfirmed || !value) return;

  try {
    UI.showLoader();
    const nuevo = await API.createContribuyente(value);
    UI.toast("Contribuyente creado", "success");

    const MAPA = await ensureMAPA();
    if (typeof MAPA?.loadContribuyentes === "function") {
      await MAPA.loadContribuyentes({ force: true });
    }

    const newId = nuevo?.id_contribuyente ?? nuevo?.id ?? null;
    if (newId) await cargarContribuyenteSidebar(newId);
  } catch (err) {
    console.error(err);
    UI.toast("No se pudo crear el contribuyente", "error");
  } finally {
    UI.hideLoader();
  }
}

/* =======================================================
   🗑️ ELIMINAR CONTRIBUYENTE ACTUAL
======================================================= */
async function eliminarContribuyenteActual() {
  const id = getContribuyenteIdActual();
  if (!id) return UI.toast("No hay contribuyente cargado", "warning");

  const ok = await UI.confirmar(
    "¿Eliminar contribuyente?",
    "Se eliminará junto con su información relacionada."
  );
  if (!ok) return;

  try {
    UI.showLoader();
    await API.deleteContribuyente(id);
    UI.toast("Contribuyente eliminado", "success");

    UI.hideSidebar();
    contribuyenteActual = null;

    const MAPA = await ensureMAPA();
    if (typeof MAPA?.loadContribuyentes === "function") {
      await MAPA.loadContribuyentes({ force: true });
    }
  } catch (err) {
    console.error(err);
    UI.toast("No se pudo eliminar el contribuyente", "error");
  } finally {
    UI.hideLoader();
  }
}

/* =======================================================
   📍 EDITAR UBICACIÓN (1 click en el mapa)
======================================================= */
async function editarUbicacionConClickMapa() {
  const id = getContribuyenteIdActual();
  if (!id) return UI.toast("No hay contribuyente cargado", "warning");

  const MAPA = await ensureMAPA();
  if (!MAPA?.map) return UI.toast("Mapa no disponible", "error");

  UI.toast("Haz click en el mapa para establecer la ubicación", "info");

  const onClick = async (e) => {
    try {
      MAPA.map.off("click", onClick);

      const lat = toNum(e?.latlng?.lat);
      const lon = toNum(e?.latlng?.lng);
      if (lat === null || lon === null) return UI.toast("Coordenadas inválidas", "error");

      UI.showLoader();

      // update seguro: manda todo (para no null-ear campos)
      const body = {
        dni: contribuyenteActual?.dni ?? contribuyenteActual?.DNI ?? null,
        ap_pat: contribuyenteActual?.ap_pat ?? contribuyenteActual?.AP_PAT ?? null,
        ap_mat: contribuyenteActual?.ap_mat ?? contribuyenteActual?.AP_MAT ?? null,
        nombres: contribuyenteActual?.nombres ?? contribuyenteActual?.NOMBRES ?? null,
        direccion: contribuyenteActual?.direccion ?? contribuyenteActual?.DIRECCION ?? null,
        ubigeo_dir: contribuyenteActual?.ubigeo_dir ?? contribuyenteActual?.UBIGEO_DIR ?? null,
        fecha_nac: contribuyenteActual?.fecha_nac ?? null,
        lat,
        lon
      };

      await API.updateContribuyente(id, body);

      UI.toast("Ubicación actualizada", "success");

      if (typeof MAPA?.loadContribuyentes === "function") {
        await MAPA.loadContribuyentes({ force: true });
      }

      await cargarContribuyenteSidebar(id);
      UI.switchTab("ubicacion");
    } catch (err) {
      console.error(err);
      UI.toast("No se pudo actualizar ubicación", "error");
    } finally {
      UI.hideLoader();
    }
  };

  MAPA.map.on("click", onClick);
}

/* =======================================================
   🧠 DELEGACIÓN DE EVENTOS (BOTONES DINÁMICOS)
======================================================= */
function initSidebarDelegates() {
  if (delegatesReady) return;
  delegatesReady = true;

  document.getElementById("sb-guardar-datos")
    ?.addEventListener("click", guardarContribuyenteSidebar);

  // Editar ubicación (si existe el botón)
  document.getElementById("sb-editar-ubicacion")
    ?.addEventListener("click", editarUbicacionConClickMapa);

  // Crear / Eliminar (si existen botones)
  document.getElementById("btnNuevoContribuyente")
    ?.addEventListener("click", crearContribuyenteDesdeUI);

  document.getElementById("btnEliminarContribuyente")
    ?.addEventListener("click", eliminarContribuyenteActual);

  document.getElementById("sb-eliminar-contribuyente")
    ?.addEventListener("click", eliminarContribuyenteActual);

  // Agregar predio
  document.getElementById("sb-add-predio")
    ?.addEventListener("click", () => {
      UI.clearForm("formPredio");

      const idc = getContribuyenteIdActual();
      const field = document.querySelector(`#formPredio [name="id_contribuyente"]`);
      if (field && idc) field.value = idc;

      UI.openModal("modalPredio");
    });

  // PREDIOS
  document.getElementById("sb-lista-predios")
    ?.addEventListener("click", async (e) => {
      const btn = e.target.closest("button");
      if (!btn) return;

      const id = btn.dataset.id;
      if (!id) return;

      if (btn.classList.contains("sb-predio-ver") || btn.classList.contains("sb-predio-editar")) {
        return cargarPredio(id);
      }

      if (btn.classList.contains("sb-predio-eliminar")) {
        await eliminarPredio(id);
        await requestRefresh("predios", { action: "delete" });
      }
    });

  // PERIODOS
  document.getElementById("sb-lista-periodos")
    ?.addEventListener("click", async (e) => {
      const btn = e.target.closest("button");
      if (!btn) return;

      const id = btn.dataset.id;
      if (!id) return;

      if (btn.classList.contains("sb-periodo-ver") || btn.classList.contains("sb-periodo-editar")) {
        return cargarPeriodo(id);
      }

      if (btn.classList.contains("sb-periodo-eliminar")) {
        await eliminarPeriodo(id);
        await requestRefresh("periodos", { action: "delete" });
        return;
      }

      if (btn.classList.contains("sb-periodo-cuotas")) {
        return mostrarCuotasPeriodo(id);
      }
    });

  // CUOTAS
  document.getElementById("sb-lista-cuotas")
    ?.addEventListener("click", async (e) => {
      const btn = e.target.closest("button");
      if (!btn) return;

      const id = btn.dataset.id;
      if (!id) return;

      if (btn.classList.contains("sb-cuota-editar")) {
        return cargarCuota(id);
      }

      if (btn.classList.contains("sb-cuota-pagar")) {
        await pagarCuotaGeneral(id);
        await requestRefresh("cuotas", { action: "pagar" }); // ✅ actualiza color/estado
        return;
      }

      if (btn.classList.contains("sb-cuota-eliminar")) {
        const ok = await UI.confirmar("¿Eliminar cuota?", "Esta acción es irreversible.");
        if (!ok) return;

        try {
          UI.showLoader();
          await API.deleteCuota(id);
          UI.toast("Cuota eliminada", "success");
          await requestRefresh("cuotas", { action: "delete" });
        } catch (err) {
          console.error(err);
          UI.toast("No se pudo eliminar la cuota", "error");
        } finally {
          UI.hideLoader();
        }
      }
    });
}

/* =======================================================
   ✅ EVENTOS GLOBALES (sin setTimeout)
======================================================= */
function initGlobalRefreshEvents() {
  if (eventsReady) return;
  eventsReady = true;

  document.addEventListener("salcedo:predios:changed", async (e) => {
    await requestRefresh("predios", e?.detail ?? {});
  });

  document.addEventListener("salcedo:periodos:changed", async (e) => {
    await requestRefresh("periodos", e?.detail ?? {});
  });

  document.addEventListener("salcedo:cuotas:changed", async (e) => {
    await requestRefresh("cuotas", e?.detail ?? {});
  });

  document.addEventListener("salcedo:contribuyente:refresh", async (e) => {
    await requestRefresh("contribuyente", e?.detail ?? {});
  });

  // ✅ Filtros -> refrescar sidebar + aplicar año al mapa (si existe)
  document.addEventListener("salcedo:filtros:changed", async (e) => {
    const anio = toNum(e?.detail?.anio);
    const semestre = normalizeSemestreValue(e?.detail?.semestre);

    setFiltrosGlobales({ anio: anio ?? null, semestre: semestre ?? null });

    await requestRefresh("filtros", {});

    const MAPA = await ensureMAPA();
    if (MAPA?.setAnio) {
      await MAPA.setAnio(anio ?? null);
    } else if (typeof MAPA?.loadContribuyentes === "function") {
      // fallback: si tu mapa aún no tiene setAnio
      MAPA.filtroAnio = anio ?? null;
      await MAPA.loadContribuyentes({ force: true });
    }
  });
}

/* =======================================================
   ✅ LISTENERS PARA SELECTS (si existen)
======================================================= */
function initFiltroListeners() {
  if (filtersReady) return;
  filtersReady = true;

  const elAnio =
    document.getElementById("filtroAnio") ||
    document.getElementById("selectAnio") ||
    document.getElementById("anioFiltro");

  const elSem =
    document.getElementById("filtroSemestre") ||
    document.getElementById("selectSemestre") ||
    document.getElementById("semestreFiltro");

  elAnio?.addEventListener("change", () => {
    const anio = getAnioFiltro();
    emitFiltrosChanged({ anio });
  });

  elSem?.addEventListener("change", () => {
    const semestre = getSemestreFiltro();
    emitFiltrosChanged({ semestre });
  });

  // aplicar valores actuales al iniciar (si ya están seleccionados)
  const initAnio = getAnioFiltro();
  const initSem = getSemestreFiltro();
  if (initAnio != null || initSem != null) {
    emitFiltrosChanged({ anio: initAnio, semestre: initSem });
  }
}

/* =======================================================
   🚀 INIT
======================================================= */
export function initContribuyentesSidebar() {
  console.log("🟦 [CONTRIB] Inicializando sidebar…");
  initSidebarDelegates();
  initGlobalRefreshEvents();
  initFiltroListeners();
}

export default {
  cargarContribuyenteSidebar,
  guardarContribuyenteSidebar,
  initContribuyentesSidebar
};
