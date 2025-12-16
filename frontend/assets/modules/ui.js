/* ============================================================
   🔵 SISTEMA GLOBAL DE LOADER
============================================================ */
let loaderCount = 0;

export function startLoad(tag = "GEN") {
  loaderCount++;
  const el = document.getElementById("loader");
  if (el) el.style.display = "flex";
}

export function endLoad(tag = "GEN") {
  loaderCount = Math.max(loaderCount - 1, 0);
  if (loaderCount === 0) {
    const el = document.getElementById("loader");
    if (el) el.style.display = "none";
  }
}

/* ============================================================
   💬 TOAST
============================================================ */
function toastBase(msg, type = "info", duration = 2600) {
  const div = document.createElement("div");
  div.className = `toast toast-${type}`;
  div.textContent = msg;

  document.body.appendChild(div);
  setTimeout(() => div.classList.add("show"), 25);

  setTimeout(() => {
    div.classList.remove("show");
    setTimeout(() => div.remove(), 250);
  }, duration);
}

/* ============================================================
   ⚠️ CONFIRMACIONES CRUD (SweetAlert2 con fallback)
============================================================ */
async function confirmar(titulo, texto) {
  if (typeof Swal === "undefined") {
    return window.confirm(`${titulo}\n\n${texto}`);
  }

  const res = await Swal.fire({
    title: titulo,
    text: texto,
    icon: "warning",
    showCancelButton: true,
    confirmButtonText: "Sí, continuar",
    cancelButtonText: "Cancelar",
    confirmButtonColor: "#3085d6",
    cancelButtonColor: "#d33"
  });

  return res.isConfirmed;
}

/* ============================================================
   🧠 HELPERS ROBUSTOS (anti-reset UI)
============================================================ */
function preserveScroll(el, fn) {
  if (!el) return fn();
  const st = el.scrollTop;
  fn();
  el.scrollTop = st;
}

function safeHTML(container, html) {
  preserveScroll(container, () => {
    container.innerHTML = html;
  });
}

function pick(obj, keys = [], fallback = null) {
  if (!obj) return fallback;
  for (const k of keys) {
    if (obj[k] !== undefined && obj[k] !== null) return obj[k];
  }
  return fallback;
}

function upper(v) {
  return String(v || "").toUpperCase();
}

/* ============================================================
   🎨 ESTADOS (NORMALIZACIÓN + COLORES)
   - Evita “solo rojo y verde” por valores inconsistentes
============================================================ */
function normalizeEstado(raw) {
  const s = upper(raw).trim();

  // “familias” por si backend manda abreviados
  if (!s) return "DESCONOCIDO";

  if (["PAGADO", "PAGO", "PAID", "OK", "CANCELADO"].includes(s)) return "PAGADO";

  if (["PENDIENTE", "PEND", "PENDING", "EN PROCESO", "POR PAGAR"].includes(s))
    return "PENDIENTE";

  if (["MOROSO", "MORA", "VENCIDO", "DEUDOR", "ATRASADO", "OVERDUE"].includes(s))
    return "MOROSO";

  return s; // si mañana agregas otro estado, no lo rompemos
}

function estadoMeta(raw) {
  const st = normalizeEstado(raw);

  const map = {
    PAGADO: {
      label: "PAGADO",
      fg: "#e7eefc",
      border: "rgba(34,197,94,.55)",
      bg: "rgba(34,197,94,.14)"
    },
    PENDIENTE: {
      label: "PENDIENTE",
      fg: "#e7eefc",
      border: "rgba(245,158,11,.55)",
      bg: "rgba(245,158,11,.14)"
    },
    MOROSO: {
      label: "MOROSO",
      fg: "#e7eefc",
      border: "rgba(239,68,68,.55)",
      bg: "rgba(239,68,68,.12)"
    }
  };

  return map[st] || {
    label: st,
    fg: "#e7eefc",
    border: "rgba(231,238,252,.18)",
    bg: "rgba(255,255,255,.04)"
  };
}

function estadoChip(raw) {
  const m = estadoMeta(raw);
  return `
    <span class="chip chip-estado"
      style="
        border-color:${m.border};
        background:${m.bg};
        color:${m.fg};
      "
      title="${m.label}"
    >${m.label}</span>
  `;
}

/* ============================================================
   📝 FORM UTILITIES
============================================================ */
function getFormData(formId) {
  const form = document.getElementById(formId);
  if (!form) return {};

  const data = {};
  const inputs = form.querySelectorAll("input, textarea, select");

  inputs.forEach(el => {
    const key = el.name || el.id;
    if (!key) return;

    if (el.type === "checkbox") data[key] = el.checked;
    else data[key] = el.value === "" ? null : el.value;
  });

  return data;
}

function setFormValues(formId, data = {}) {
  const form = document.getElementById(formId);
  if (!form) return;

  const esc = (k) => (window.CSS && CSS.escape) ? CSS.escape(k) : k;

  Object.entries(data).forEach(([key, value]) => {
    const el =
      form.querySelector(`[name="${key}"]`) ||
      form.querySelector(`#${esc(key)}`);
    if (!el) return;

    if (el.type === "checkbox") el.checked = Boolean(value);
    else el.value = value ?? "";
  });
}

function clearForm(formId) {
  const form = document.getElementById(formId);
  if (!form) return;

  const inputs = form.querySelectorAll("input, textarea, select");
  inputs.forEach(el => {
    if (el.type === "checkbox") el.checked = false;
    else el.value = "";
  });
}

/* ============================================================
   🧩 MODALES
============================================================ */
function openModal(id) {
  const el = document.getElementById(id);
  if (!el) return;
  el.classList.add("open");
  el.setAttribute("aria-hidden", "false");

  // focus al primer input si existe
  const first = el.querySelector("input, textarea, select, button");
  first?.focus?.();
}

function closeModal(id) {
  const el = document.getElementById(id);
  if (!el) return;
  el.classList.remove("open");
  el.setAttribute("aria-hidden", "true");
}

function initModalUX() {
  if (window.__SALCEDO_MODAL_UX__) return;
  window.__SALCEDO_MODAL_UX__ = true;

  // cerrar por data-close
  document.addEventListener("click", (e) => {
    const btn = e.target.closest?.("[data-close]");
    if (!btn) return;
    const id = btn.getAttribute("data-close");
    if (!id) return;
    closeModal(id);
  });

  // cerrar clickeando fondo del modal
  document.querySelectorAll(".modal").forEach(m => {
    if (m.__salcedoBound) return;
    m.__salcedoBound = true;

    m.addEventListener("click", (e) => {
      if (e.target === m) {
        m.classList.remove("open");
        m.setAttribute("aria-hidden", "true");
      }
    });
  });

  // cerrar con ESC (solo el último abierto)
  document.addEventListener("keydown", (e) => {
    if (e.key !== "Escape") return;
    const abiertos = Array.from(document.querySelectorAll(".modal.open"));
    const top = abiertos[abiertos.length - 1];
    if (!top) return;
    top.classList.remove("open");
    top.setAttribute("aria-hidden", "true");
  });
}

/* ============================================================
   📌 TABLAS
============================================================ */
function fillTable(tableId, rows = [], columns = []) {
  const table = document.getElementById(tableId);
  if (!table) return;

  const tbody = table.querySelector("tbody");
  if (!tbody) return;

  const scrollContainer = table.parentElement;

  preserveScroll(scrollContainer, () => {
    tbody.innerHTML = "";

    if (!rows || rows.length === 0) {
      const tr = document.createElement("tr");
      const td = document.createElement("td");
      td.colSpan = Math.max(columns.length, 1);
      td.style.opacity = "0.7";
      td.style.padding = "12px";
      td.textContent = "Sin registros.";
      tr.appendChild(td);
      tbody.appendChild(tr);
      return;
    }

    rows.forEach(row => {
      const tr = document.createElement("tr");

      columns.forEach(col => {
        const td = document.createElement("td");

        if (typeof col === "string") td.textContent = row?.[col] ?? "";
        else if (typeof col === "function") td.innerHTML = col(row) ?? "";
        else td.textContent = "";

        tr.appendChild(td);
      });

      tbody.appendChild(tr);
    });
  });
}

/* ============================================================
   📌 RENDER LISTAS (sidebar)
============================================================ */
function renderList(containerId, list, templateFn) {
  const el = document.getElementById(containerId);
  if (!el) return;

  if (!list || list.length === 0) {
    safeHTML(el, `<p style="opacity:.6;font-size:13px">Sin registros.</p>`);
    return;
  }

  safeHTML(el, list.map(templateFn).join(""));
}

/* ============================================================
   📂 SIDEBAR + TABS
============================================================ */
function initSidebar() {
  UI.sidebar = document.getElementById("sidebar");
  UI.tabs = Array.from(document.querySelectorAll(".sidebar-tabs .tab"));
  UI.contents = Array.from(document.querySelectorAll(".tab-content"));

  document.getElementById("sb-close")?.addEventListener("click", () => {
    UI.hideSidebar();
  });

  UI.tabs.forEach(tab => {
    tab.addEventListener("click", () => {
      const target = tab.dataset.tab;
      if (target) UI.switchTab(target);
    });
  });
}

function switchTab(tabId) {
  UI.tabs.forEach(t => t.classList.remove("active"));
  UI.contents.forEach(c => c.classList.remove("active"));

  document.querySelector(`.sidebar-tabs .tab[data-tab="${tabId}"]`)
    ?.classList.add("active");

  document.getElementById(`tab-${tabId}`)
    ?.classList.add("active");
}

function showSidebar() {
  UI.sidebar?.classList.add("show");
}

function hideSidebar() {
  UI.sidebar?.classList.remove("show");
}

/* ============================================================
   🧾 CARGA DE DATOS AL SIDEBAR
============================================================ */
function loadContribuyente(data) {
  const apPat = pick(data, ["ap_pat", "AP_PAT"], "");
  const apMat = pick(data, ["ap_mat", "AP_MAT"], "");
  const nombres = pick(data, ["nombres", "NOMBRES"], "");

  const title = document.getElementById("sb-nombre");
  if (title) {
    title.innerText = `${apPat ?? ""} ${apMat ?? ""}, ${nombres ?? ""}`.trim();
    title.style.color = "white";
  }

  const setVal = (id, v) => {
    const el = document.getElementById(id);
    if (el) el.value = v ?? "";
  };

  setVal("sb-dni", pick(data, ["dni", "DNI"], ""));
  setVal("sb-ap-paterno", apPat);
  setVal("sb-ap-materno", apMat);
  setVal("sb-nombres", nombres);

  const dir = document.getElementById("sb-direccion");
  if (dir) dir.value = pick(data, ["direccion", "DIRECCION"], "") ?? "";

  setVal("sb-ubigeo", pick(data, ["ubigeo_dir", "UBIGEO_DIR"], ""));

  const lat = document.getElementById("sb-lat");
  const lon = document.getElementById("sb-lon");
  if (lat) lat.innerText = pick(data, ["lat", "LATITUD"], "—") ?? "—";
  if (lon) lon.innerText = pick(data, ["lon", "LONGITUD"], "—") ?? "—";
}

/* ============================================================
   🏠 LISTA PREDIOS (sidebar)
============================================================ */
function loadPredios(list) {
  renderList("sb-lista-predios", list, p => `
    <div class="item predio-item">
      <div class="item-head">
        <b>${p.cod_predio ?? "—"}</b>
        <span class="chip">${p.tipo ?? "—"}</span>
      </div>
      <div class="item-body">
        Uso: <b>${p.uso ?? "—"}</b><br>
        Área: <b>${p.area_m2 ?? "—"}</b> m²<br>
        Autovalúo: <b>S/ ${Number(p.autovaluo ?? 0).toFixed(2)}</b>
      </div>

      <div class="item-actions">
        <button class="btn btn-sm btn-outline sb-predio-ver" data-id="${p.id_predio}">Ver</button>
        <button class="btn btn-sm btn-primary sb-predio-editar" data-id="${p.id_predio}">Editar</button>
        <button class="btn btn-sm btn-danger sb-predio-eliminar" data-id="${p.id_predio}">Eliminar</button>
      </div>
    </div>
  `);
}

/* ============================================================
   📅 LISTA PERIODOS (sidebar)  ✅ chip coloreado
============================================================ */
function loadPeriodos(list) {
  renderList("sb-lista-periodos", list, per => `
    <div class="item periodo-item">
      <div class="item-head">
        <b>Año ${per.anio ?? "—"}</b>
        ${estadoChip(per.estado_general)}
      </div>
      <div class="item-body">
        Alicuota: <b>${per.alicuota ?? "—"}</b><br>
        Importe anual: <b>S/ ${Number(per.importe_anual ?? 0).toFixed(2)}</b>
      </div>

      <div class="item-actions">
        <button class="btn btn-sm btn-outline sb-periodo-ver" data-id="${per.id_periodo}">Ver</button>
        <button class="btn btn-sm btn-primary sb-periodo-editar" data-id="${per.id_periodo}">Editar</button>
        <button class="btn btn-sm btn-danger sb-periodo-eliminar" data-id="${per.id_periodo}">Eliminar</button>
        <button class="btn btn-sm btn-success sb-periodo-cuotas" data-id="${per.id_periodo}">Cuotas</button>
      </div>
    </div>
  `);
}

/* ============================================================
   💰 LISTA CUOTAS (sidebar) ✅ chip coloreado
============================================================ */
function loadCuotas(list) {
  renderList("sb-lista-cuotas", list, c => `
    <div class="item cuota-item">
      <div class="item-head">
        <b>Semestre ${c.semestre ?? "—"}</b>
        ${estadoChip(c.estado)}
      </div>

      <div class="item-body">
        Monto: <b>S/ ${Number(c.monto ?? 0).toFixed(2)}</b><br>
        ${c.fecha_pago ? `Pagado: <b>${String(c.fecha_pago).split("T")[0]}</b><br>` : ""}
      </div>

      <div class="item-actions">
        <button class="btn btn-sm btn-primary sb-cuota-editar" data-id="${c.id_cuota}">Editar</button>
        ${normalizeEstado(c.estado) === "MOROSO"
          ? `<button class="btn btn-sm btn-success sb-cuota-pagar" data-id="${c.id_cuota}">Pagar</button>`
          : ""}
        <button class="btn btn-sm btn-danger sb-cuota-eliminar" data-id="${c.id_cuota}">Eliminar</button>
      </div>
    </div>
  `);
}

/* ============================================================
   ⭐ UI EXPORT CENTRAL
============================================================ */
export const UI = {
  sidebar: null,
  tabs: [],
  contents: [],

  /* Loader */
  showLoader() { startLoad("UI"); },
  hideLoader() { endLoad("UI"); },

  /* UX */
  toast: toastBase,
  confirmar,

  /* Forms */
  getFormData,
  setFormValues,
  clearForm,

  /* Modals */
  openModal,
  closeModal,

  /* Tables + Lists */
  fillTable,
  renderList,

  /* Sidebar */
  initSidebar,
  switchTab,
  showSidebar,
  hideSidebar,

  /* Sidebar loaders */
  loadContribuyente,
  loadPredios,
  loadPeriodos,
  loadCuotas,

  /* Color del nombre según estado ✅ normalizado */
  loadEstado(rawEstado) {
    const elem = document.getElementById("sb-nombre");
    if (!elem) return;

    const st = normalizeEstado(rawEstado);
    const colors = {
      PAGADO: "#22c55e",
      PENDIENTE: "#f59e0b",
      MOROSO: "#ef4444"
    };

    elem.style.color = colors[st] ?? "white";
  },

  init() {
    if (window.__SALCEDO_UI_INIT__) return;
    window.__SALCEDO_UI_INIT__ = true;

    this.initSidebar();
    initModalUX();

    const loader = document.getElementById("loader");
    if (loader) loader.style.display = "none";

    console.log("✅ UI cargado correctamente.");
  }
};
