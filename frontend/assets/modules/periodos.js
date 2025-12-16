import { API } from "./api.js";
import { UI } from "./ui.js";

console.log("🟪 [PERIODOS] Módulo cargado correctamente");

let periodosCache = [];
let periodoSeleccionado = null;

// Mantener contexto de UI para evitar "resets"
let lastPeriodoCuotasId = null;   // periodo que está mostrando cuotas
let lastPredioId = null;          // predio actual asociado al periodo (si se conoce)

/* =======================================================
   ✅ EVENTOS GLOBALES (para refrescar sin setTimeout)
======================================================= */
function emitPeriodosChanged(detail = {}) {
  document.dispatchEvent(new CustomEvent("salcedo:periodos:changed", { detail }));
}
function emitCuotasChanged(detail = {}) {
  document.dispatchEvent(new CustomEvent("salcedo:cuotas:changed", { detail }));
}
// Para que otras vistas (predios/sidebar) puedan recargar cuando cambian periodos
function emitPrediosChanged(detail = {}) {
  document.dispatchEvent(new CustomEvent("salcedo:predios:changed", { detail }));
}

/* =======================================================
   📌 UTIL: asegurar array
======================================================= */
function asArray(x) {
  return Array.isArray(x) ? x : [];
}

/* =======================================================
   📌 Detectar si un modal está abierto (tolerante)
======================================================= */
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
   ✅ Refresco seguro post-cambio (evita que se vacíen áreas)
   - Refresca tabla general si existe
   - Si el modal de cuotas del periodo está abierto, lo recarga
   - Emite eventos para que predios/sidebar se enteren (sin forzar reload aquí)
======================================================= */
async function refreshAfterPeriodoChange({ action, id_periodo = null, id_predio = null }) {
  // 1) Refrescar tabla general (si existe en esta página)
  const hasTablaPeriodos = !!document.querySelector("#tablaPeriodos tbody");
  if (hasTablaPeriodos) {
    await cargarPeriodos();
  }

  // 2) Si el modal de cuotas está abierto y corresponde, recargarlo
  if (isModalOpen("modalCuotasPeriodo")) {
    const targetPeriodo = id_periodo || lastPeriodoCuotasId;
    if (targetPeriodo) {
      await mostrarCuotasPeriodo(targetPeriodo);
    }
  }

  // 3) Emitir eventos para que otras vistas refresquen su info (predios/sidebar)
  //    (predios.js puede escuchar "salcedo:periodos:changed" o "salcedo:predios:changed")
  emitPeriodosChanged({ action, id_periodo, id_predio: id_predio ?? lastPredioId ?? null });

  if (id_predio || lastPredioId) {
    emitPrediosChanged({ action: "update", predioId: id_predio ?? lastPredioId });
  }
}

/* =======================================================
   📌 CARGAR LISTA GENERAL DE PERIODOS
======================================================= */
export async function cargarPeriodos() {
  UI.showLoader();
  console.log("🔵 [PERIODOS] Cargando lista…");

  try {
    const data = await API.getPeriodos();
    periodosCache = asArray(data);

    UI.fillTable("tablaPeriodos", periodosCache, [
      "anio",
      "alicuota",
      p => `S/ ${Number(p.importe_anual ?? 0).toFixed(2)}`,
      "estado_general",
      p => `<button class="btn-ver-periodo" data-id="${p.id_periodo}">Ver</button>`
    ]);

    console.log(`🟢 [PERIODOS] ${periodosCache.length} periodos cargados`);
  } catch (err) {
    console.error("❌ Error cargando periodos:", err);
    UI.toast("Error cargando periodos", "error");
  } finally {
    UI.hideLoader();
  }
}

/* =======================================================
   📌 CARGAR UN PERIODO EN FORMULARIO
======================================================= */
export async function cargarPeriodo(id) {
  UI.showLoader();
  console.log("🔵 [PERIODOS] Cargando periodo", id);

  try {
    const p = await API.getPeriodo(id);
    periodoSeleccionado = p;

    // guardar contexto para evitar resets
    lastPredioId = p?.id_predio ?? lastPredioId ?? null;

    UI.setFormValues("formPeriodo", {
      id_periodo: p.id_periodo,
      id_predio: p.id_predio,
      anio: p.anio,
      alicuota: p.alicuota,
      importe_anual: p.importe_anual,
      estado_general: p.estado_general
    });

    const modal = document.getElementById("modalPeriodo");
    if (modal) modal.setAttribute("aria-hidden", "false");
    UI.openModal("modalPeriodo");

    console.log("🟢 [PERIODOS] Periodo cargado");
  } catch (err) {
    console.error("❌ Error cargando periodo:", err);
    UI.toast("No se pudo cargar el periodo", "error");
  } finally {
    UI.hideLoader();
  }
}

/* =======================================================
   📌 GUARDAR PERIODO (CREAR / ACTUALIZAR)
   FIX:
   - Re-fetch del periodo para no perder consistencia
   - Refresh seguro (tabla + modales)
======================================================= */
export async function guardarPeriodo() {
  const data = UI.getFormData("formPeriodo");
  console.log("🟡 [PERIODOS] Guardando periodo:", data);

  const ok = await UI.confirmar(
    data.id_periodo ? "¿Actualizar periodo?" : "¿Crear periodo?",
    "Se guardarán los cambios."
  );
  if (!ok) return;

  UI.showLoader();

  try {
    let id_periodo = data?.id_periodo ?? null;
    const id_predio = data?.id_predio ?? null;
    if (id_predio) lastPredioId = id_predio;

    if (id_periodo) {
      await API.updatePeriodo(id_periodo, data);

      // 🔒 Re-fetch para mantener estado consistente
      try {
        periodoSeleccionado = await API.getPeriodo(id_periodo);
      } catch {
        // no revienta si falla el re-fetch
      }

      UI.toast("Periodo actualizado correctamente", "success");

      UI.closeModal("modalPeriodo");
      const modal = document.getElementById("modalPeriodo");
      if (modal) modal.setAttribute("aria-hidden", "true");

      await refreshAfterPeriodoChange({ action: "update", id_periodo, id_predio });

    } else {
      const creado = await API.createPeriodo(data);
      id_periodo = creado?.id_periodo ?? creado?.id ?? null;

      // Re-fetch si hay id
      if (id_periodo) {
        try {
          periodoSeleccionado = await API.getPeriodo(id_periodo);
        } catch {
          periodoSeleccionado = { id_periodo, id_predio };
        }
      }

      UI.toast("Periodo creado correctamente", "success");

      UI.closeModal("modalPeriodo");
      const modal = document.getElementById("modalPeriodo");
      if (modal) modal.setAttribute("aria-hidden", "true");

      await refreshAfterPeriodoChange({ action: "create", id_periodo, id_predio });
    }
  } catch (err) {
    console.error("❌ Error guardando periodo:", err);
    UI.toast("No se pudo guardar el periodo", "error");
  } finally {
    UI.hideLoader();
  }
}

/* =======================================================
   📌 ELIMINAR PERIODO
   FIX:
   - Si borras el periodo que estaba en modal cuotas, cierra o limpia
   - Refresh seguro
======================================================= */
export async function eliminarPeriodo(id) {
  const ok = await UI.confirmar("¿Eliminar periodo?", "Esta acción es irreversible.");
  if (!ok) return;

  UI.showLoader();

  try {
    // capturar predio para refrescar
    let id_predio = periodoSeleccionado?.id_predio ?? lastPredioId ?? null;

    // si tienes el periodo cargado en cache, úsalo
    const cached = periodosCache.find(p => String(p.id_periodo) === String(id));
    if (cached?.id_predio) id_predio = cached.id_predio;

    await API.deletePeriodo(id);
    UI.toast("Periodo eliminado", "success");

    // si el modal cuotas estaba mostrando este periodo, limpiar
    if (String(lastPeriodoCuotasId) === String(id)) {
      lastPeriodoCuotasId = null;
      periodoSeleccionado = null;
      if (isModalOpen("modalCuotasPeriodo")) {
        UI.closeModal("modalCuotasPeriodo");
        const m = document.getElementById("modalCuotasPeriodo");
        if (m) m.setAttribute("aria-hidden", "true");
      }
    }

    await refreshAfterPeriodoChange({ action: "delete", id_periodo: id, id_predio });
  } catch (err) {
    console.error("❌ Error eliminando periodo:", err);
    UI.toast("No se pudo eliminar el periodo", "error");
  } finally {
    UI.hideLoader();
  }
}

/* =======================================================
   📌 VER CUOTAS ASOCIADAS A UN PERIODO
   (por ahora: no hay endpoint /periodos/:id/cuotas -> filtramos)
   FIX:
   - Guardar lastPeriodoCuotasId para recargas
   - No perder contexto del periodo
======================================================= */
export async function mostrarCuotasPeriodo(id_periodo) {
  UI.showLoader();
  console.log("🔵 [PERIODOS] Cargando cuotas…", id_periodo);

  try {
    const todas = await API.getCuotas();
    const cuotas = asArray(todas).filter(c => String(c.id_periodo) === String(id_periodo));

    UI.fillTable("tablaCuotasPeriodo", cuotas, [
      "semestre",
      c => `S/ ${Number(c.monto ?? 0).toFixed(2)}`,
      "estado",
      c => c.fecha_pago ? new Date(c.fecha_pago).toLocaleDateString() : "-",
      c => String(c.estado || "").toUpperCase() === "MOROSO"
        ? `<button class="btn-pagar" data-id="${c.id_cuota}">Pagar</button>`
        : ""
    ]);

    lastPeriodoCuotasId = id_periodo;
    periodoSeleccionado = { ...(periodoSeleccionado || {}), id_periodo };

    const modal = document.getElementById("modalCuotasPeriodo");
    if (modal) modal.setAttribute("aria-hidden", "false");
    UI.openModal("modalCuotasPeriodo");
  } catch (err) {
    console.error("❌ Error cargando cuotas:", err);
    UI.toast("No se pudieron cargar las cuotas del periodo", "error");
  } finally {
    UI.hideLoader();
  }
}

/* =======================================================
   📌 PAGAR UNA CUOTA (desde modal de periodo)
   FIX:
   - Recalcular estado del periodo (si API existe)
   - Recargar cuotas sin reset
   - Emitir eventos correctos
======================================================= */
export async function pagarCuotaPeriodo(id_cuota) {
  const ok = await UI.confirmar("¿Pagar cuota?", "Esta acción registrará el pago.");
  if (!ok) return;

  UI.showLoader();

  try {
    await API.pagarCuota(id_cuota);
    UI.toast("Cuota pagada correctamente", "success");

    const id_periodo = periodoSeleccionado?.id_periodo ?? lastPeriodoCuotasId ?? null;

    // ✅ Si existe endpoint de recalcular, úsalo (tu router lo tiene)
    // (no revienta si tu API.js no implementó esa función)
    if (id_periodo && typeof API.recalcularEstadoPeriodo === "function") {
      try {
        await API.recalcularEstadoPeriodo(id_periodo);
      } catch {
        // si falla, no bloquea el flujo
      }
    }

    // ✅ Notificar cambios (cuotas y periodos pueden cambiar su estado)
    emitCuotasChanged({ action: "pagar", id_cuota, id_periodo });
    emitPeriodosChanged({ action: "update", id_periodo, id_predio: lastPredioId ?? null });

    // Recargar cuotas del modal sin perder contexto
    if (id_periodo) {
      await mostrarCuotasPeriodo(id_periodo);
    }

    // Refrescar tabla periodos (si existe) para que se vea el nuevo estado_general
    const hasTablaPeriodos = !!document.querySelector("#tablaPeriodos tbody");
    if (hasTablaPeriodos) await cargarPeriodos();

    // Avisar al módulo predios/sidebar que algo cambió en el predio (periodos/cuotas)
    if (lastPredioId) emitPrediosChanged({ action: "update", predioId: lastPredioId });
  } catch (err) {
    console.error("❌ Error pagando cuota:", err);
    UI.toast("No se pudo pagar la cuota", "error");
  } finally {
    UI.hideLoader();
  }
}

/* =======================================================
   📌 INICIALIZAR EVENTOS
======================================================= */
export function initPeriodos() {
  console.log("🟪 [PERIODOS] Inicializando eventos…");

  document.getElementById("btnNuevoPeriodo")
    ?.addEventListener("click", () => {
      periodoSeleccionado = null;
      UI.clearForm("formPeriodo");
      const modal = document.getElementById("modalPeriodo");
      if (modal) modal.setAttribute("aria-hidden", "false");
      UI.openModal("modalPeriodo");
    });

  document.getElementById("btnGuardarPeriodo")
    ?.addEventListener("click", guardarPeriodo);

  document.querySelector("#tablaPeriodos tbody")
    ?.addEventListener("click", (e) => {
      const btn = e.target.closest("button");
      const id = btn?.dataset?.id;
      if (!id) return;

      if (btn.classList.contains("btn-ver-periodo")) {
        cargarPeriodo(id);
      }
    });

  document.querySelector("#tablaCuotasPeriodo tbody")
    ?.addEventListener("click", (e) => {
      const btn = e.target.closest("button");
      const id = btn?.dataset?.id;
      if (!id) return;

      if (btn.classList.contains("btn-pagar")) {
        pagarCuotaPeriodo(id);
      }
    });
}

export default {
  cargarPeriodos,
  cargarPeriodo,
  guardarPeriodo,
  eliminarPeriodo,
  mostrarCuotasPeriodo,
  pagarCuotaPeriodo,
  initPeriodos
};
