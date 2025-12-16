/* =======================================================
   🌐 SALCEDO FRONTEND — MAIN.JS (Smart Init por página)
   - Evita errores en dashboard/reportes (sin Leaflet)
   - Inicializa solo lo necesario según el DOM
======================================================= */

import { UI } from "./modules/ui.js";
import { API } from "./modules/api.js"; // ✅ para poblar años (si existe endpoint)

console.log("🚀 SALCEDO Frontend iniciado.");

/* =======================================================
   🧠 Guard global
======================================================= */
if (!window.__SALCEDO_MAIN_INIT__) {
  window.__SALCEDO_MAIN_INIT__ = true;

  document.addEventListener("DOMContentLoaded", async () => {
    console.log("🟦 DOM listo → inicializando…");

    /* =========================
       1) UI base
    ========================== */
    try {
      UI.init?.();
      console.log("✅ UI inicializada.");
    } catch (err) {
      console.error("❌ UI.init()", err);
    }

    /* =========================
       Detectar vistas / DOM
    ========================== */
    const hasSidebar = !!document.getElementById("sidebar");
    const hasTabs = !!document.querySelector(".sidebar-tabs .tab");

    const hasMapDom =
      !!document.getElementById("map") ||
      !!document.querySelector(".leaflet-container");

    const hasTopbar = !!document.getElementById("topbar");

    const isDashboard =
      !!document.getElementById("dashboardRoot") ||
      !!document.getElementById("chartRecaudacion") ||
      !!document.getElementById("cardTotalContribuyentes");

    const isReportes =
      !!document.getElementById("reportesRoot") ||
      !!document.getElementById("selectReporte") ||
      !!document.getElementById("btnGenerarReporte");

    /* =========================
       2) Mapa (solo si existe)
    ========================== */
    let MAPA = null;

    if (hasMapDom || hasTopbar) {
      try {
        const modMapa = await import("./modules/mapa.js");
        MAPA = modMapa.MAPA;

        // ✅ Topbar con controles reales
        await initTopbar(MAPA);

        console.log("✅ MAPA + Topbar OK");
      } catch (err) {
        console.error("❌ Import/init MAPA", err);
      }
    }

    /* =========================
       3) Sidebar contribuyentes
    ========================== */
    if (hasSidebar) {
      try {
        const mod = await import("./modules/contribuyentes.js");
        mod.initContribuyentesSidebar?.();
        console.log("✅ Sidebar Contribuyentes listo.");
      } catch (err) {
        console.error("❌ initContribuyentesSidebar()", err);
      }
    }

    /* =========================
       4) Tabs sidebar (fallback)
    ========================== */
    if (hasTabs) {
      try {
        initTabs();
      } catch (err) {
        console.error("❌ initTabs()", err);
      }
    }

    /* =========================
       5) CRUD módulos (solo si hay elementos)
    ========================== */

    // Predios
    try {
      const hasPredios =
        document.getElementById("btnNuevoPredio") ||
        document.getElementById("tablaPredios") ||
        document.getElementById("modalPredio");

      if (hasPredios) {
        const mod = await import("./modules/predios.js");
        mod.initPredios?.();
        console.log("✅ initPredios OK");
      }
    } catch (err) {
      console.error("❌ initPredios()", err);
    }

    // Periodos
    try {
      const hasPeriodos =
        document.getElementById("btnNuevoPeriodo") ||
        document.getElementById("tablaPeriodos") ||
        document.getElementById("modalPeriodo") ||
        document.getElementById("modalCuotasPeriodo");

      if (hasPeriodos) {
        const mod = await import("./modules/periodos.js");
        mod.initPeriodos?.();
        console.log("✅ initPeriodos OK");
      }
    } catch (err) {
      console.error("❌ initPeriodos()", err);
    }

    // Cuotas
    try {
      const hasCuotas =
        document.getElementById("tablaCuotas") ||
        document.getElementById("modalCuota") ||
        document.getElementById("btnGuardarCuota") ||
        document.getElementById("selectFiltroCuotas");

      if (hasCuotas) {
        const mod = await import("./modules/cuotas.js");
        mod.initCuotas?.();
        console.log("✅ initCuotas OK");
      }
    } catch (err) {
      console.error("❌ initCuotas()", err);
    }

    /* =========================
       6) GEO (solo si hay mapa o botones GEO)
    ========================== */
    try {
      const hasGeoButtons =
        document.getElementById("sb-distancia") ||
        document.getElementById("sb-kvecinos") ||
        document.getElementById("sb-radio") ||
        document.getElementById("sb-heatmap");

      if ((hasMapDom && MAPA) || hasGeoButtons) {
        const mod = await import("./modules/geo.js");
        mod.initGeoSidebar?.();
        console.log("✅ initGeoSidebar OK");
      }
    } catch (err) {
      console.error("❌ initGeoSidebar()", err);
    }

    /* =========================
       7) Dashboard
    ========================== */
    if (isDashboard && !window.__SALCEDO_DASH_INIT__) {
      window.__SALCEDO_DASH_INIT__ = true;
      try {
        const mod = await import("./modules/dashboard.js");
        await mod.initDashboard?.();
        console.log("✅ Dashboard inicializado.");
      } catch (err) {
        console.error("❌ initDashboard()", err);
      }
    }

    /* =========================
       8) Reportes
    ========================== */
    if (isReportes && !window.__SALCEDO_REPORTES_INIT__) {
      window.__SALCEDO_REPORTES_INIT__ = true;
      try {
        const mod = await import("./modules/reportes.js");
        await mod.initReportes?.();
        console.log("✅ Reportes inicializado.");
      } catch (err) {
        console.error("❌ initReportes()", err);
      }
    }

    console.log("🟢 SALCEDO listo.");
  });
}

/* =======================================================
   📌 TABS SIDEBAR (fallback)
======================================================= */
function initTabs() {
  if (window.__SALCEDO_TABS_INIT__) return;
  window.__SALCEDO_TABS_INIT__ = true;

  const tabs = document.querySelectorAll(".sidebar-tabs .tab");
  if (!tabs.length) return;

  tabs.forEach((tab) => {
    tab.addEventListener("click", () => {
      const destino = tab.dataset.tab;
      if (destino) UI.switchTab(destino);
    });
  });

  console.log("📑 Tabs conectados (fallback).");
}

/* =======================================================
   🧭 TOPBAR (map controls reales)
   REQUIERE (recomendado en index.html):
   - <select id="selectBaseLayer"></select>
   - <select id="selectAnio"></select>  (solo 2021..2025)
   - Botones: btnToggleCluster, btnToggleHeatmap (o checkboxes)
======================================================= */
async function initTopbar(MAPA) {
  if (window.__SALCEDO_TOPBAR_INIT__) return;
  window.__SALCEDO_TOPBAR_INIT__ = true;

  const btnSearch = document.getElementById("btnSearch");
  const inputSearch = document.getElementById("searchInput");

  btnSearch?.addEventListener("click", () => {
    const q = inputSearch?.value?.trim();
    if (!q) return UI.toast("Ingrese DNI o nombre", "warning");
    MAPA?.buscar?.(q);
  });

  inputSearch?.addEventListener("keyup", (e) => {
    if (e.key === "Enter") btnSearch?.click();
  });

  // =========================
  // ✅ Base layers: SELECT real
  // =========================
  const selectBase = document.getElementById("selectBaseLayer");
  if (selectBase && MAPA?.baseLayers) {
    // llenar si está vacío
    if (!selectBase.options.length) {
      Object.keys(MAPA.baseLayers).forEach((k) => {
        const opt = document.createElement("option");
        opt.value = k;
        opt.textContent = k;
        selectBase.appendChild(opt);
      });
    }
    // set actual
    selectBase.value = MAPA.currentBase || selectBase.value;

    selectBase.addEventListener("change", () => {
      const key = selectBase.value;
      MAPA?.setBaseLayer?.(key);
      // sin toast spam
    });
  } else {
    // fallback: botón cicla (si no implementas select)
    document.getElementById("btnMapaBase")?.addEventListener("click", () => {
      MAPA?.toggleBaseLayer?.();
    });
  }

  // =========================
  // ✅ Año: SOLO 2021..2025
  // =========================
  const selectAnio =
    document.getElementById("selectAnio") ||
    document.getElementById("filtroAnio") ||
    document.getElementById("anioFiltro");

  if (selectAnio) {
    // Llenar opciones (preferencia: backend, fallback: 2021..2025)
    let years = [2021, 2022, 2023, 2024, 2025];

    try {
      // si tu backend ya tiene /reportes/anios, úsalo (si falla, no rompe)
      const fromApi = await API.reportesAnios?.();
      const parsed = Array.isArray(fromApi) ? fromApi.map(Number).filter(Boolean) : [];
      if (parsed.length) years = parsed;
    } catch {
      // ignore
    }

    // ✅ HARD RULE: limitar a 2021..2025 (como pediste)
    years = years.filter((y) => y >= 2021 && y <= 2025);

    // render solo si está vacío o tiene basura
    selectAnio.innerHTML = "";
    years.forEach((y) => {
      const opt = document.createElement("option");
      opt.value = String(y);
      opt.textContent = String(y);
      selectAnio.appendChild(opt);
    });

    // default: 2025 (o el primero)
    selectAnio.value = selectAnio.value || "2025";

    const emitFiltros = () => {
      const anio = Number(selectAnio.value) || null;
      document.dispatchEvent(new CustomEvent("salcedo:filtros:changed", { detail: { anio } }));
    };

    selectAnio.addEventListener("change", emitFiltros);

    // aplicar al inicio (para pintar estados por año desde arranque)
    emitFiltros();
  }

  // =========================
  // ✅ Clustering (estado visible)
  // =========================
  const btnCluster = document.getElementById("btnToggleCluster");
  if (btnCluster) {
    const paint = () => {
      const on = !!MAPA?.clusteringActivo;
      btnCluster.setAttribute("aria-pressed", on ? "true" : "false");
      btnCluster.textContent = on ? "Clustering: ON" : "Clustering: OFF";
    };

    btnCluster.addEventListener("click", () => {
      MAPA?.toggleCluster?.();
      paint();
    });

    paint();
  }

  // =========================
  // ✅ Heatmap (estado visible)
  // =========================
  const btnHeat = document.getElementById("btnToggleHeatmap");
  if (btnHeat) {
    const paint = () => {
      const on = !!MAPA?.heatLayer;
      btnHeat.setAttribute("aria-pressed", on ? "true" : "false");
      btnHeat.textContent = on ? "Heatmap: ON" : "Heatmap: OFF";
    };

    btnHeat.addEventListener("click", async () => {
      await MAPA?.toggleHeatmap?.();
      paint();
    });

    paint();
  }

  // =========================
  // ✅ Centrar
  // =========================
  document.getElementById("btnZoomSalcedo")?.addEventListener("click", () => {
    MAPA?.centrarEnSalcedo?.();
  });

  console.log("🧭 Topbar conectada (mejorada).");
}
