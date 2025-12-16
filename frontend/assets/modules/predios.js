import { API } from "./api.js";
import { UI } from "./ui.js";
import { MAPA } from "./mapa.js";

console.log("🟩 [PREDIOS] Módulo cargado correctamente");

let prediosCache = [];
let predioSeleccionado = null;

// Para accesibilidad/focus al abrir/cerrar modal
let lastFocusEl = null;

// Mantener contexto: último predio usado en modal periodos (para refrescar sin “vaciar”)
let lastPredioPeriodosId = null;

/* =======================================================
   ✅ EVENTOS GLOBALES (para refrescar otras vistas sin timeouts)
======================================================= */
function emitPrediosChanged(action, predioId = null) {
  document.dispatchEvent(new CustomEvent("salcedo:predios:changed", {
    detail: {
      action,                 // "create" | "update" | "delete"
      predioId: predioId,
      contribuyenteId: MAPA?.ultimoContribuyenteID ?? null
    }
  }));
}

/* =======================================================
   ✅ EVENTO: refrescar contribuyente actual (sidebar + vistas dependientes)
======================================================= */
function emitContribuyenteRefresh(contribuyenteId) {
  document.dispatchEvent(new CustomEvent("salcedo:contribuyente:refresh", {
    detail: { contribuyenteId }
  }));
}

/* =======================================================
   📌 UTIL: asegurar array
======================================================= */
function asArray(x) {
  return Array.isArray(x) ? x : [];
}

/* =======================================================
   📌 MODAL helpers (aria-hidden + focus)
======================================================= */
function openPredioModal() {
  lastFocusEl = document.activeElement;

  const modal = document.getElementById("modalPredio");
  if (modal) modal.setAttribute("aria-hidden", "false");

  UI.openModal("modalPredio");

  // enfoque: primer input
  setTimeout(() => {
    document.querySelector("#modalPredio input, #modalPredio select, #modalPredio textarea")
      ?.focus?.();
  }, 0);
}

function closePredioModal() {
  UI.closeModal("modalPredio");

  const modal = document.getElementById("modalPredio");
  if (modal) modal.setAttribute("aria-hidden", "true");

  // devolver focus al elemento anterior
  setTimeout(() => {
    if (lastFocusEl && typeof lastFocusEl.focus === "function") lastFocusEl.focus();
  }, 0);
}


function isModalOpen(modalId) {
  const el = document.getElementById(modalId);
  if (!el) return false;

  const aria = el.getAttribute("aria-hidden");
  if (aria === "false") return true;

  const style = window.getComputedStyle(el);
  if (style.display !== "none" && style.visibility !== "hidden" && style.opacity !== "0") return true;

  if (el.classList.contains("open") || el.classList.contains("show")) return true;

  return false;
}

/* =======================================================
   ✅ Helpers de ID contribuyente 
======================================================= */
function getCurrentContribuyenteId() {
  const idc = MAPA?.ultimoContribuyenteID ?? null;
  return (idc === "" || idc === undefined) ? null : idc;
}

function ensureContribuyenteInForm() {
  const idc = getCurrentContribuyenteId();
  const field = document.querySelector(`#formPredio [name="id_contribuyente"]`);
  if (field && idc != null && (field.value === "" || field.value == null)) {
    field.value = String(idc);
  }
}


async function refreshAfterChange({ action, predioId }) {
  const contribuyenteId = getCurrentContribuyenteId();

  // 1) refrescar tabla general si existe
  const tablaPrediosBody = document.querySelector("#tablaPredios tbody");
  if (tablaPrediosBody) {
    await cargarPredios();
  }

  // 2) refrescar mapa SOLO si hay mapa en el DOM
  const hasMapDom = !!document.getElementById("map") || !!document.querySelector(".leaflet-container");
  if (hasMapDom && typeof MAPA?.loadContribuyentes === "function") {
    await MAPA.loadContribuyentes();
    if (contribuyenteId) emitContribuyenteRefresh(contribuyenteId);
  } else {
    if (contribuyenteId) emitContribuyenteRefresh(contribuyenteId);
  }

  // 3) si el modal de periodos estaba abierto, re-cargarlo
  if (isModalOpen("modalPeriodosPredio") && (lastPredioPeriodosId || predioId)) {
    await mostrarPeriodosPredio(lastPredioPeriodosId || predioId);
  }

  // 4) evento global de predios
  emitPrediosChanged(action, predioId);
}

/* =======================================================
   📌 CARGAR LISTA COMPLETA DE PREDIOS (tabla general)
======================================================= */
export async function cargarPredios() {
  UI.showLoader();
  console.log("🔵 [PREDIOS] Cargando lista…");

  try {
    const data = await API.getPredios();
    prediosCache = asArray(data);

    UI.fillTable("tablaPredios", prediosCache, [
      "cod_predio",
      "tipo",
      "uso",
      "area_m2",
      p => `S/ ${Number(p.autovaluo ?? 0).toFixed(2)}`,
      p => `<button class="btn-ver" data-id="${p.id_predio}">Ver</button>`
    ]);

    console.log(`🟢 [PREDIOS] ${prediosCache.length} predios cargados`);
  } catch (err) {
    console.error("❌ Error cargando predios:", err);
    UI.toast("No se pudieron cargar los predios", "error");
  } finally {
    UI.hideLoader();
  }
}

/* =======================================================
   📌 PARSEAR geometry/geography (WKT tolerante)
======================================================= */
function parsePoint(wkt) {
  if (!wkt || typeof wkt !== "string") return null;

  try {
    let s = wkt.trim();
    if (s.toUpperCase().startsWith("SRID=")) {
      const parts = s.split(";");
      s = parts.slice(1).join(";").trim();
    }

    const m = s.match(/POINT\s*\(\s*([-0-9.]+)\s+([-0-9.]+)\s*\)/i);
    if (!m) return null;

    const lon = Number(m[1]);
    const lat = Number(m[2]);

    if (Number.isNaN(lat) || Number.isNaN(lon)) return null;
    return { lat, lon };
  } catch {
    return null;
  }
}

/* =======================================================
   📌 CARGAR UN PREDIO (para editar/ver)
======================================================= */
export async function cargarPredio(id) {
  UI.showLoader();
  console.log("🔵 [PREDIOS] Cargando predio", id);

  try {
    const p = await API.getPredio(id);
    predioSeleccionado = p;

    UI.setFormValues("formPredio", {
      id_predio: p.id_predio,
      id_contribuyente: p.id_contribuyente ?? getCurrentContribuyenteId() ?? "",
      cod_predio: p.cod_predio,
      tipo: p.tipo,
      uso: p.uso,
      area_m2: p.area_m2,
      autovaluo: p.autovaluo
    });

    ensureContribuyenteInForm();

    const point = parsePoint(p.geom_geog || p.geom || p.geog);
    if (point && MAPA?.map) MAPA.map.setView([point.lat, point.lon], 18);

    openPredioModal();
    console.log("🟢 Predio cargado correctamente");
  } catch (err) {
    console.error("❌ Error cargando predio:", err);
    UI.toast("No se pudo cargar el predio", "error");
  } finally {
    UI.hideLoader();
  }
}

/* =======================================================
   📌 GUARDAR PREDIO (crear/actualizar)
======================================================= */
export async function guardarPredio() {
  const data = UI.getFormData("formPredio");
  const id = data?.id_predio;

  // ✅ asegurar vínculo con contribuyente SIEMPRE
  if (!data.id_contribuyente) {
    const idc = getCurrentContribuyenteId();
    if (idc != null) data.id_contribuyente = String(idc);
  }

  console.log("🟡 [PREDIOS] Guardando predio:", data);

  const ok = await UI.confirmar(
    id ? "¿Actualizar predio?" : "¿Crear nuevo predio?",
    "Los cambios serán guardados."
  );
  if (!ok) return;

  try {
    UI.showLoader();

    if (id) {
      await API.updatePredio(id, data);

      try { predioSeleccionado = await API.getPredio(id); } catch {}

      UI.toast("Predio actualizado correctamente", "success");
      closePredioModal();

      await refreshAfterChange({ action: "update", predioId: id });

    } else {
      const created = await API.createPredio(data);
      const newId = created?.id_predio ?? created?.id ?? null;

      if (newId) {
        try { predioSeleccionado = await API.getPredio(newId); } catch { predioSeleccionado = null; }
      } else {
        predioSeleccionado = null;
      }

      UI.toast("Predio creado correctamente", "success");
      closePredioModal();

      await refreshAfterChange({ action: "create", predioId: newId });
    }

  } catch (err) {
    console.error("❌ Error guardando predio:", err);
    UI.toast("Error al guardar el predio", "error");
  } finally {
    UI.hideLoader();
  }
}

/* =======================================================
   📌 ELIMINAR PREDIO
======================================================= */
export async function eliminarPredio(id) {
  const ok = await UI.confirmar("¿Eliminar predio?", "Esta acción es irreversible.");
  if (!ok) return;

  try {
    UI.showLoader();

    await API.deletePredio(id);

    if (predioSeleccionado && String(predioSeleccionado.id_predio) === String(id)) {
      predioSeleccionado = null;
    }

    UI.toast("Predio eliminado", "success");
    await refreshAfterChange({ action: "delete", predioId: id });

  } catch (err) {
    console.error("❌ Error eliminando predio:", err);
    UI.toast("No se pudo eliminar el predio", "error");
  } finally {
    UI.hideLoader();
  }
}

/* =======================================================
   📌 MOSTRAR PERIODOS DE UN PREDIO
======================================================= */
export async function mostrarPeriodosPredio(id) {
  UI.showLoader();
  console.log("🔵 Cargando periodos del predio…");

  try {
    lastPredioPeriodosId = id;

    const data = await API.getPeriodosPredio(id);

    UI.fillTable("tablaPeriodosPredio", asArray(data), [
      "anio",
      "alicuota",
      p => `S/ ${Number(p.importe_anual ?? 0).toFixed(2)}`,
      "estado_general",
      p => `<button class="btn-periodo" data-id="${p.id_periodo}">Detalle</button>`
    ]);

    const modal = document.getElementById("modalPeriodosPredio");
    if (modal) modal.setAttribute("aria-hidden", "false");
    UI.openModal("modalPeriodosPredio");
  } catch (err) {
    console.error(err);
    UI.toast("Error cargando periodos", "error");
  } finally {
    UI.hideLoader();
  }
}

/* =======================================================
   📌 CREAR PERIODO AUTOMÁTICO
======================================================= */
export async function crearPeriodoAutomatico(id) {
  const ok = await UI.confirmar(
    "¿Generar periodo + cuotas?",
    "El sistema calculará automáticamente los valores."
  );
  if (!ok) return;

  try {
    UI.showLoader();

    await API.createPeriodoAutomatico(id);
    UI.toast("Periodo generado correctamente", "success");

    await mostrarPeriodosPredio(id);
    await refreshAfterChange({ action: "update", predioId: id });

  } catch (err) {
    console.error(err);
    UI.toast("No se pudo generar el periodo", "error");
  } finally {
    UI.hideLoader();
  }
}

/* =======================================================
   📌 MOSTRAR DEUDA TOTAL DEL PREDIO
======================================================= */
export async function mostrarDeudaPredio(id) {
  UI.showLoader();

  try {
    const deuda = await API.getDeudaPredio(id);
    const el = document.getElementById("deudaPredio");
    if (el) el.innerText = `S/ ${Number(deuda?.total ?? 0).toFixed(2)}`;

    const modal = document.getElementById("modalDeudaPredio");
    if (modal) modal.setAttribute("aria-hidden", "false");
    UI.openModal("modalDeudaPredio");
  } catch (err) {
    console.error(err);
    UI.toast("No se pudo obtener la deuda", "error");
  } finally {
    UI.hideLoader();
  }
}

/* =======================================================
   📌 HISTORIAL DE PAGOS DEL PREDIO
======================================================= */
export async function mostrarHistorial(id) {
  UI.showLoader();

  try {
    const data = await API.getHistorialPredio(id);

    UI.fillTable("tablaHistorialPredio", asArray(data), [
      "anio",
      "semestre",
      "monto",
      "estado",
      c => c.fecha_pago ? new Date(c.fecha_pago).toLocaleDateString() : "-"
    ]);

    const modal = document.getElementById("modalHistorialPredio");
    if (modal) modal.setAttribute("aria-hidden", "false");
    UI.openModal("modalHistorialPredio");
  } catch (err) {
    console.error(err);
    UI.toast("No se pudo cargar historial", "error");
  } finally {
    UI.hideLoader();
  }
}

/* =======================================================
   📌 INICIALIZAR EVENTOS
   ✅ FIX: al abrir “nuevo predio” setear id_contribuyente
======================================================= */
export function initPredios() {
  console.log("🟩 [PREDIOS] Inicializando eventos…");

  document.getElementById("btnNuevoPredio")
    ?.addEventListener("click", () => {
      predioSeleccionado = null;
      UI.clearForm("formPredio");

      // ✅ CRÍTICO: setear contribuyente actual para NO crear huérfanos
      const idc = getCurrentContribuyenteId();
      const field = document.querySelector(`#formPredio [name="id_contribuyente"]`);
      if (field && idc != null) field.value = String(idc);

      openPredioModal();
    });

  document.getElementById("btnGuardarPredio")
    ?.addEventListener("click", guardarPredio);

  // Tabla general
  document.querySelector("#tablaPredios tbody")
    ?.addEventListener("click", (e) => {
      const btn = e.target.closest("button");
      if (!btn) return;

      const id = btn.dataset.id;
      if (!id) return;

      if (btn.classList.contains("btn-ver")) {
        cargarPredio(id);
      }
    });

  // Acciones extra si existen
  document.querySelector("#tablaPredios tbody")
    ?.addEventListener("click", (e) => {
      const btn = e.target.closest("button");
      if (!btn) return;
      const id = btn.dataset.id;
      if (!id) return;

      if (btn.classList.contains("btn-periodos")) mostrarPeriodosPredio(id);
      if (btn.classList.contains("btn-deuda")) mostrarDeudaPredio(id);
      if (btn.classList.contains("btn-historial")) mostrarHistorial(id);
    });
}

export default {
  cargarPredios,
  cargarPredio,
  guardarPredio,
  eliminarPredio,
  mostrarPeriodosPredio,
  crearPeriodoAutomatico,
  mostrarDeudaPredio,
  mostrarHistorial,
  initPredios
};
