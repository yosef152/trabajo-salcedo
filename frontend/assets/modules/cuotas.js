import { API } from "./api.js";
import { UI } from "./ui.js";

console.log("🟩 [CUOTAS] Módulo cargado correctamente");

/* =======================================================
   📌 ESTADO INTERNO
======================================================= */
let cuotasCache = [];
let cuotaSeleccionada = null;

let initReady = false;

/* =======================================================
   ✅ EVENTO GLOBAL (para refrescar sidebar/mapa sin timeouts)
======================================================= */
function emitCuotasChanged(detail = {}) {
  document.dispatchEvent(new CustomEvent("salcedo:cuotas:changed", { detail }));
}

/* =======================================================
   📌 UTILIDADES
======================================================= */
function asArray(x) {
  return Array.isArray(x) ? x : [];
}

function toNum(v) {
  const n = Number(v);
  return Number.isFinite(n) ? n : null;
}

function tableExists() {
  return !!document.getElementById("tablaCuotas");
}

function isModalOpen(modalId) {
  const el = document.getElementById(modalId);
  if (!el) return false;
  if (el.classList.contains("open") || el.classList.contains("show")) return true;

  const aria = el.getAttribute("aria-hidden");
  if (aria === "false") return true;

  const style = window.getComputedStyle(el);
  return style.display !== "none" && style.visibility !== "hidden" && style.opacity !== "0";
}

/* =======================================================
   ✅ NORMALIZACIÓN ESTADO (arregla PEND/PENDING -> PENDIENTE)
======================================================= */
function normalizeEstado(raw) {
  const s = String(raw ?? "").trim().toUpperCase();
  if (!s) return null;

  if (s === "PEND" || s === "PENDING") return "PENDIENTE";
  if (s === "PENDIENTE") return "PENDIENTE";

  if (s === "MOROSO" || s === "MORA") return "MOROSO";
  if (s === "PAGADO" || s === "PAGO") return "PAGADO";

  return s;
}

function normalizeCuotas(list = []) {
  return asArray(list).map(c => ({
    ...c,
    estado: normalizeEstado(c?.estado) ?? c?.estado
  }));
}

/* =======================================================
   ✅ FILTROS (Estado / Año / Semestre)
   - No rompe si no existen selects
======================================================= */
function getFiltroEstado() {
  const sel = document.getElementById("selectFiltroCuotas");
  return sel ? (sel.value || "TODAS") : "TODAS";
}

function setFiltroEstado(val) {
  const sel = document.getElementById("selectFiltroCuotas");
  if (sel) sel.value = val;
}

function getFiltroAnio() {
  const el =
    document.getElementById("filtroAnio") ||
    document.getElementById("selectAnio") ||
    document.getElementById("anioFiltro");

  const raw = el?.value ?? window.__SALCEDO_ANIO__ ?? null;
  const n = toNum(raw);
  return n && n > 1900 && n < 2200 ? n : null;
}

function getFiltroSemestre() {
  const el =
    document.getElementById("filtroSemestre") ||
    document.getElementById("selectSemestre") ||
    document.getElementById("semestreFiltro");

  const raw = el?.value ?? window.__SALCEDO_SEMESTRE__ ?? null;
  const n = toNum(raw);
  return n === 1 || n === 2 ? n : null;
}

/* =======================================================
   📌 RENDER TABLA (con botones estilo global)
   - Pagar para PENDIENTE y MOROSO
======================================================= */
function renderTablaCuotas(list) {
  UI.fillTable("tablaCuotas", list, [
    "anio",
    "semestre",
    c => `S/ ${Number(c.monto ?? 0).toFixed(2)}`,
    c => {
      const st = normalizeEstado(c.estado) ?? "-";
      // chip simple (ya existe .chip en tu CSS)
      return `<span class="chip">${st}</span>`;
    },
    c => c.fecha_pago ? String(c.fecha_pago).split("T")[0] : "-",
    "cod_predio",
    c => {
      const st = normalizeEstado(c.estado);
      const canPay = st !== "PAGADO"; // ✅ PENDIENTE o MOROSO -> se puede pagar
      return `
        <div style="display:flex;gap:8px;flex-wrap:wrap">
          <button class="btn btn-sm btn-primary btn-editar" data-id="${c.id_cuota}">Editar</button>
          ${canPay ? `<button class="btn btn-sm btn-success btn-pagar" data-id="${c.id_cuota}">Pagar</button>` : ""}
        </div>
      `;
    }
  ]);
}

/* =======================================================
   ✅ APLICAR FILTROS (estado + año + semestre)
======================================================= */
function aplicarFiltrosYRender() {
  if (!tableExists()) return; // si estás en sidebar, no renderizamos tabla

  const estado = String(getFiltroEstado() || "TODAS").toUpperCase();
  const anio = getFiltroAnio();
  const semestre = getFiltroSemestre();

  let list = cuotasCache;

  if (anio) list = list.filter(c => Number(c?.anio) === Number(anio));
  if (semestre) list = list.filter(c => Number(c?.semestre) === Number(semestre));

  if (estado !== "TODAS") {
    list = list.filter(c => String(normalizeEstado(c?.estado) || "").toUpperCase() === estado);
  }

  renderTablaCuotas(list);
}

/* =======================================================
   ✅ REFRESH SEGURO (mantiene filtro + scroll)
   - IMPORTANTE: si NO estás en la tabla de cuotas, NO hace fetch
======================================================= */
async function refreshCuotasUI({ keepFilter = true } = {}) {
  if (!tableExists()) return;

  const filtroAntes = keepFilter ? getFiltroEstado() : "TODAS";

  const tbody = document.querySelector("#tablaCuotas tbody");
  const scrollParent = tbody?.parentElement;
  const scrollTopBefore = scrollParent ? scrollParent.scrollTop : 0;

  await cargarCuotas({ silent: true });

  if (keepFilter) {
    setFiltroEstado(filtroAntes);
    aplicarFiltrosYRender();
  }

  if (scrollParent) scrollParent.scrollTop = scrollTopBefore;
}

/* =======================================================
   📌 CARGAR TODAS LAS CUOTAS
======================================================= */
export async function cargarCuotas({ silent = false } = {}) {
  if (!silent) {
    UI.showLoader();
    console.log("🔵 [CUOTAS] Cargando listado…");
  }

  try {
    const data = await API.getCuotas();
    cuotasCache = normalizeCuotas(asArray(data));

    // render solo si existe tabla
    aplicarFiltrosYRender();

    console.log(`🟢 [CUOTAS] ${cuotasCache.length} cuotas cargadas`);
  } catch (err) {
    console.error("❌ Error cargando cuotas:", err);
    UI.toast("Error al cargar cuotas", "error");
  } finally {
    if (!silent) UI.hideLoader();
  }
}

/* =======================================================
   📌 CARGAR UNA CUOTA (EDITAR)
======================================================= */
export async function cargarCuota(id) {
  UI.showLoader();
  console.log("🔵 [CUOTAS] Cargando cuota", id);

  try {
    const c = await API.getCuota(id);
    cuotaSeleccionada = c;

    UI.setFormValues("formCuota", {
      id_cuota: c.id_cuota,
      id_periodo: c.id_periodo,
      semestre: c.semestre,
      monto: c.monto,
      estado: normalizeEstado(c.estado) ?? c.estado,
      fecha_pago: c.fecha_pago ? String(c.fecha_pago).split("T")[0] : ""
    });

    UI.openModal("modalCuota");
    console.log("🟢 [CUOTAS] Cuota lista para edición");
  } catch (err) {
    console.error("❌ Error cargando cuota:", err);
    UI.toast("Error al cargar la cuota", "error");
  } finally {
    UI.hideLoader();
  }
}

/* =======================================================
   📌 GUARDAR CAMBIOS EN CUOTA
   - Emite evento
   - Refresca tabla solo si existe
======================================================= */
export async function guardarCuota() {
  const data = UI.getFormData("formCuota");
  console.log("🟡 [CUOTAS] Guardando cuota:", data);

  const ok = await UI.confirmar("¿Guardar cambios de la cuota?", "Se actualizarán los datos.");
  if (!ok) return;

  UI.showLoader();

  try {
    await API.updateCuota(data.id_cuota, data);

    // re-fetch (opcional) para estado real
    try {
      cuotaSeleccionada = await API.getCuota(data.id_cuota);
    } catch {}

    UI.toast("Cuota actualizada correctamente", "success");
    UI.closeModal("modalCuota");

    // ✅ Notificar cambios (deuda/estado/sidebar/mapa)
    emitCuotasChanged({
      action: "update",
      id_cuota: data.id_cuota,
      id_periodo: data.id_periodo
    });

    // ✅ tabla (si aplica)
    await refreshCuotasUI({ keepFilter: true });
  } catch (err) {
    console.error("❌ Error en guardarCuota:", err);
    UI.toast("No se pudo actualizar la cuota", "error");
  } finally {
    UI.hideLoader();
  }
}

/* =======================================================
   📌 PAGAR CUOTA (DIRECTO)
   - Emite evento
   - Refresca tabla solo si existe
======================================================= */
export async function pagarCuotaGeneral(id) {
  const ok = await UI.confirmar("¿Pagar cuota?", "Se registrará el pago.");
  if (!ok) return;

  console.log("🟡 [CUOTAS] Pagando cuota", id);
  UI.showLoader();

  try {
    await API.pagarCuota(id);

    UI.toast("Cuota pagada correctamente", "success");

    emitCuotasChanged({ action: "pagar", id_cuota: id });

    await refreshCuotasUI({ keepFilter: true });
  } catch (err) {
    console.error("❌ Error pagando cuota:", err);
    UI.toast("No se pudo pagar la cuota", "error");
  } finally {
    UI.hideLoader();
  }
}

/* =======================================================
   📌 FILTRAR POR ESTADO (solo cache)
======================================================= */
export function filtrarCuotas(estado) {
  setFiltroEstado(estado);
  aplicarFiltrosYRender();
}

/* =======================================================
   📌 INICIALIZAR EVENTOS
   - Escucha filtro estado
   - Escucha clicks tabla
   - Escucha eventos globales (sin reset)
======================================================= */
export function initCuotas() {
  if (initReady) return;
  initReady = true;

  console.log("🟩 [CUOTAS] Inicializando eventos…");

  document.getElementById("selectFiltroCuotas")
    ?.addEventListener("change", (e) => filtrarCuotas(e.target.value));

  document.getElementById("btnGuardarCuota")
    ?.addEventListener("click", guardarCuota);

  document.querySelector("#tablaCuotas tbody")
    ?.addEventListener("click", (e) => {
      const btn = e.target.closest("button");
      const id = btn?.dataset?.id;
      if (!id) return;

      if (btn.classList.contains("btn-pagar")) pagarCuotaGeneral(id);
      if (btn.classList.contains("btn-editar")) cargarCuota(id);
    });

  document.addEventListener("salcedo:filtros:changed", () => {
    aplicarFiltrosYRender();
  });

  document.addEventListener("salcedo:cuotas:changed", async () => {
    if (!tableExists()) return;
    if (isModalOpen("modalCuota")) return;
    await refreshCuotasUI({ keepFilter: true });
  });
}

/* =======================================================
   EXPORT DEFAULT
======================================================= */
export default {
  cargarCuotas,
  cargarCuota,
  guardarCuota,
  pagarCuotaGeneral,
  filtrarCuotas,
  initCuotas
};
