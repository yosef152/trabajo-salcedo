import { API } from "./api.js";
import { UI, startLoad, endLoad } from "./ui.js";
import { cargarContribuyenteSidebar } from "./contribuyentes.js";

/* =======================================================
   🧠 NORMALIZACIÓN DE ESTADOS (colores correctos siempre)
======================================================= */
function normalizeEstado(raw) {
  const s = String(raw ?? "").toUpperCase().trim();
  if (!s) return "DESCONOCIDO";

  if (["PAGADO", "PAGO", "PAID", "OK", "CANCELADO"].includes(s)) return "PAGADO";
  if (["PENDIENTE", "PEND", "PENDING", "EN PROCESO", "POR PAGAR"].includes(s)) return "PENDIENTE";
  if (["MOROSO", "MORA", "VENCIDO", "DEUDOR", "ATRASADO", "OVERDUE"].includes(s)) return "MOROSO";

  return s;
}

/* =======================================================
   🔥 Heatmap Layer usando heatmap.js (h337) SIN plugins extra
   - No usa HeatmapOverlay (evita tu error)
   - Crea pane propio (bajo markers si quieres)
======================================================= */
class H337HeatLayer extends L.Layer {
  constructor(options = {}) {
    super();
    this.options = {
      pane: "heatmapPane",
      radius: 35,
      maxOpacity: 0.75,
      minOpacity: 0.05,
      blur: 0.85,
      ...options
    };

    this._map = null;
    this._el = null;
    this._heat = null;
    this._disabled = false;

    this._data = [];
    this._max = 1;

    this._onMove = () => this._draw();
    this._onResize = () => this._reset();
  }

  onAdd(map) {
    this._map = map;

    // ✅ heatmap.js debe existir como window.h337
    const h337 = window.h337;
    if (!h337) {
      this._disabled = true;
      console.warn("⚠️ heatmap.js (h337) no está cargado. Heatmap deshabilitado.");
      return;
    }

    // contenedor
    this._el = L.DomUtil.create("div", "salcedo-heatmap-layer");
    this._el.style.position = "absolute";
    this._el.style.top = "0";
    this._el.style.left = "0";
    this._el.style.width = "100%";
    this._el.style.height = "100%";
    this._el.style.pointerEvents = "none";

    // pane
    const pane = map.getPane(this.options.pane) || map.getPanes().overlayPane;
    pane.appendChild(this._el);

    this._heat = h337.create({
      container: this._el,
      radius: this.options.radius,
      maxOpacity: this.options.maxOpacity,
      minOpacity: this.options.minOpacity,
      blur: this.options.blur
    });

    map.on("move zoom moveend zoomend", this._onMove);
    map.on("resize", this._onResize);

    this._reset();
  }

  onRemove(map) {
    map.off("move zoom moveend zoomend", this._onMove);
    map.off("resize", this._onResize);

    if (this._el && this._el.parentNode) this._el.parentNode.removeChild(this._el);

    this._map = null;
    this._el = null;
    this._heat = null;
    this._disabled = false;
  }

  setData(points = [], max = null) {
    this._data = Array.isArray(points) ? points : [];
    this._max = max != null ? Number(max) : (this._data.length ? 5 : 1);
    this._draw();
  }

  _reset() {
    if (!this._map || !this._el) return;
    const size = this._map.getSize();
    this._el.style.width = `${size.x}px`;
    this._el.style.height = `${size.y}px`;
    this._draw();
  }

  _draw() {
    if (this._disabled) return;
    if (!this._map || !this._heat) return;

    const pts = [];
    for (const p of this._data) {
      const lat = Number(p.lat);
      const lon = Number(p.lon);
      if (Number.isNaN(lat) || Number.isNaN(lon)) continue;

      const cp = this._map.latLngToContainerPoint([lat, lon]);
      pts.push({
        x: Math.round(cp.x),
        y: Math.round(cp.y),
        value: Number(p.value ?? 1)
      });
    }

    this._heat.setData({ max: this._max, data: pts });
  }
}

/* =======================================================
   🗺️ MAPA MANAGER
======================================================= */
class MapaManager {
  constructor() {
    this.map = null;

    this.cacheContribuyentes = [];
    this.markerIndex = new Map(); // id -> marker

    // estado interno
    this._loading = false;
    this._loadedOnce = false;
    this._pending = false;
    this._pendingForce = false;

    this._lastFocusedId = null;
    this._lastHighlight = null; // {lat, lon}

    // filtros
    this.filtroAnio = null;      // usado en /contribuyentes/map?anio=
    this.filtroSemestre = null;  // (no afecta mapa hoy, pero lo guardamos)

    // capas
    this.clusterGroup = null;
    this.layerSimple = L.layerGroup();
    this.clusteringActivo = true;

    this.heatLayer = null;
    this.highlightLayer = L.layerGroup();
    this.drawLayer = L.layerGroup();

    // base layers
    this.baseLayers = {
      "OSM": L.tileLayer("https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png", {
        updateWhenIdle: true,
        keepBuffer: 2
      }),
      "Satélite": L.tileLayer("https://{s}.google.com/vt/lyrs=s&x={x}&y={y}&z={z}", {
        subdomains: ["mt0", "mt1", "mt2", "mt3"],
        updateWhenIdle: true,
        keepBuffer: 2
      }),
      "Topográfico": L.tileLayer("https://{s}.tile.opentopomap.org/{z}/{x}/{y}.png", {
        updateWhenIdle: true,
        keepBuffer: 2
      })
    };
    this.currentBase = "OSM";
    this.layerControl = null;

    // contribuyente seleccionado
    this.ultimoContribuyenteID = null;

    this.init();
    this.initGlobalEvents();
  }

  /* =======================================================
     🎨 Color por estado (normalizado)
  ======================================================== */
  colorPorEstado(estado) {
    const st = normalizeEstado(estado);
    const map = {
      PAGADO: "#22c55e",
      PENDIENTE: "#f59e0b",
      MOROSO: "#ef4444"
    };
    return map[st] || "#3b82f6";
  }

  /* =======================================================
     🔔 Emitir evento GEO
  ======================================================== */
  emitGeoClick(payload) {
    document.dispatchEvent(new CustomEvent("salcedo:geo:click", { detail: payload }));
  }

  /* =======================================================
     🗺️ Init mapa
  ======================================================== */
  init() {
    const mapEl = document.getElementById("map");
    if (!mapEl) {
      console.warn("⚠️ [MAPA] No existe #map en el DOM.");
      return;
    }

    this.map = L.map("map", {
      center: [-15.872524, -69.998822],
      zoom: 14,
      zoomControl: true,
      preferCanvas: true
    });

    // ✅ Pane para heatmap (debajo de markers)
    const p = this.map.createPane("heatmapPane");
    p.style.zIndex = "350"; // tilePane ~200, overlayPane ~400, markerPane ~600

    // base layer inicial
    this.baseLayers[this.currentBase].addTo(this.map);

    // ✅ clustering (mejor config)
    if (typeof L.markerClusterGroup === "function") {
      this.clusterGroup = L.markerClusterGroup({
        chunkedLoading: true,
        maxClusterRadius: 60,
        spiderfyOnMaxZoom: true,
        showCoverageOnHover: false,
        zoomToBoundsOnClick: true,
        removeOutsideVisibleBounds: true
      });
      this.clusterGroup.addTo(this.map);
    } else {
      console.warn("⚠️ [MAPA] MarkerCluster no está cargado. Usando layerSimple.");
      this.clusteringActivo = false;
      this.layerSimple.addTo(this.map);
    }

    this.highlightLayer.addTo(this.map);
    this.drawLayer.addTo(this.map);

    // ✅ Control SOLO para capas base (no mezclamos clustering/simple)
    this.layerControl = L.control.layers(this.baseLayers, {}, { position: "topleft" }).addTo(this.map);

    // primera carga
    this.loadContribuyentes({ force: true });
  }

  /* =======================================================
     ✅ Eventos globales
  ======================================================== */
  initGlobalEvents() {
    // preservar id actual
    document.addEventListener("salcedo:contribuyente:refresh", (e) => {
      const id = e?.detail?.contribuyenteId ?? this.ultimoContribuyenteID;
      if (id) this.ultimoContribuyenteID = id;
    });

    // cambios que afectan estado -> recargar mapa (force)
    const forceReload = () => this.loadContribuyentes({ force: true });
    document.addEventListener("salcedo:cuotas:changed", forceReload);
    document.addEventListener("salcedo:periodos:changed", forceReload);
    document.addEventListener("salcedo:predios:changed", forceReload);

    // ✅ filtros globales (año/semestre)
    document.addEventListener("salcedo:filtros:changed", async (e) => {
      const anio = e?.detail?.anio ?? null;
      const semestre = e?.detail?.semestre ?? null;

      this.filtroSemestre = semestre ?? null; // (no pinta mapa hoy)
      await this.setAnio(anio);
    });
  }

  /* =======================================================
     🔨 Crear marker
  ======================================================== */
  crearMarker(c) {
    const id = c.id ?? c.id_contribuyente;
    const lat = Number(c.lat);
    const lon = Number(c.lon);
    if (!id || Number.isNaN(lat) || Number.isNaN(lon)) return null;

    const st = normalizeEstado(c.estado);

    const marker = L.circleMarker([lat, lon], {
      radius: 8,
      color: this.colorPorEstado(st),
      fillColor: this.colorPorEstado(st),
      fillOpacity: 0.9,
      weight: 1
    });

    marker.on("click", () => {
      this._lastFocusedId = String(id);
      this._lastHighlight = { lat, lon };
      this.ultimoContribuyenteID = id;

      this.emitGeoClick({
        id,
        lat,
        lon,
        dni: c.dni ?? null,
        ap_pat: c.ap_pat ?? null,
        ap_mat: c.ap_mat ?? null,
        nombres: c.nombres ?? null,
        estado: st
      });

      cargarContribuyenteSidebar(id);
    });

    marker.bindPopup(`
      <b>${c.ap_pat ?? ""} ${c.ap_mat ?? ""}, ${c.nombres ?? ""}</b><br>
      DNI: ${c.dni ?? "—"}<br>
      Estado: <b style="color:${this.colorPorEstado(st)}">${st}</b>
    `);

    return marker;
  }

  /* =======================================================
     🧱 Render (sin fetch)
  ======================================================== */
  renderContribuyentes(list) {
    const data = Array.isArray(list) ? list : [];

    const preserveHighlight = this._lastHighlight;

    // limpiar
    if (this.clusterGroup) this.clusterGroup.clearLayers();
    this.layerSimple.clearLayers();
    this.markerIndex.clear();

    // poblar
    for (const c of data) {
      if (!c?.lat || !c?.lon) continue;
      const marker = this.crearMarker(c);
      if (!marker) continue;

      const id = c.id ?? c.id_contribuyente;
      this.markerIndex.set(String(id), marker);

      if (this.clusteringActivo && this.clusterGroup) this.clusterGroup.addLayer(marker);
      else this.layerSimple.addLayer(marker);
    }

    // asegurar que la capa activa esté en el mapa
    this._syncClusterLayers();

    // restaurar highlight
    if (preserveHighlight?.lat && preserveHighlight?.lon) {
      this.highlightLayer.clearLayers();
      this.highlightLayer.addLayer(
        L.circle([preserveHighlight.lat, preserveHighlight.lon], {
          radius: 25,
          color: "#00c8ff",
          weight: 3,
          fillOpacity: 0.1
        })
      );
    }

    // restaurar popup/foco
    const fid =
      this._lastFocusedId ||
      (this.ultimoContribuyenteID != null ? String(this.ultimoContribuyenteID) : null);

    if (fid) {
      const mk = this.markerIndex.get(String(fid));
      if (mk) {
        if (this.clusteringActivo && this.clusterGroup) {
          this.clusterGroup.zoomToShowLayer(mk, () => mk.openPopup());
        } else {
          mk.openPopup();
        }
      }
    }
  }

  _syncClusterLayers() {
    if (!this.map) return;

    // cluster
    if (this.clusterGroup) {
      try { this.map.removeLayer(this.clusterGroup); } catch {}
    }
    try { this.map.removeLayer(this.layerSimple); } catch {}

    if (this.clusteringActivo && this.clusterGroup) this.clusterGroup.addTo(this.map);
    else this.layerSimple.addTo(this.map);
  }

  /* =======================================================
     📌 Fetch contribuyentes (con filtro año)
  ======================================================== */
  async fetchContribuyentes() {
    const data = await API.getContribuyentesMapa(this.filtroAnio ?? null);
    this.cacheContribuyentes = Array.isArray(data) ? data : [];
    this._loadedOnce = true;
    return this.cacheContribuyentes;
  }

  /* =======================================================
     📌 Load contribuyentes (con cola anti-race)
  ======================================================== */
  async loadContribuyentes({ force = false } = {}) {
    if (!this.map) return;

    if (this._loading) {
      this._pending = true;
      this._pendingForce = this._pendingForce || force;
      return;
    }

    this._loading = true;
    startLoad("MAPA");

    const preserveFocused =
      this.ultimoContribuyenteID != null ? String(this.ultimoContribuyenteID) : this._lastFocusedId;
    if (preserveFocused) this._lastFocusedId = preserveFocused;

    try {
      let data = this.cacheContribuyentes;

      if (!this._loadedOnce || force) {
        data = await this.fetchContribuyentes();
      }

      this.renderContribuyentes(data);

      // ✅ si heatmap está activo, refrescarlo SIEMPRE
      if (this.heatLayer) this._refreshHeatmapFromCache();

    } catch (err) {
      console.error("❌ [MAPA] loadContribuyentes:", err);
      UI.toast("No se pudieron cargar los puntos", "error");
    } finally {
      endLoad("MAPA");
      this._loading = false;

      if (this._pending) {
        const f = this._pendingForce;
        this._pending = false;
        this._pendingForce = false;
        await this.loadContribuyentes({ force: f });
      }
    }
  }

  /* =======================================================
     🌀 Clustering ON/OFF (estable)
  ======================================================== */
  setClusteringEnabled(enabled) {
    const want = !!enabled;
    if (!this.clusterGroup) {
      // si no existe plugin, no se puede
      this.clusteringActivo = false;
      this._syncClusterLayers();
      return;
    }

    if (this.clusteringActivo === want) return;
    this.clusteringActivo = want;
    this.renderContribuyentes(this.cacheContribuyentes);
  }

  toggleCluster() {
    this.setClusteringEnabled(!this.clusteringActivo);
  }

  /* =======================================================
     🔥 Heatmap (h337)
  ======================================================== */
  _refreshHeatmapFromCache() {
    if (!this.heatLayer) return;

    const points = (this.cacheContribuyentes || [])
      .filter(c => c?.lat && c?.lon)
      .map(c => ({ lat: Number(c.lat), lon: Number(c.lon), value: 1 }));

    // H337HeatLayer: setData(points, max)
    if (typeof this.heatLayer.setData === "function") {
      // nuestro H337HeatLayer
      if (this.heatLayer instanceof H337HeatLayer) {
        this.heatLayer.setData(points, 5);
        return;
      }
      // por si en el futuro usas otro formato:
      try { this.heatLayer.setData(points, 5); } catch {}
    }
  }

  async setHeatmapEnabled(enabled) {
    const want = !!enabled;
    if (!this.map) return;

    // apagar
    if (!want && this.heatLayer) {
      try { this.map.removeLayer(this.heatLayer); } catch {}
      this.heatLayer = null;
      return;
    }

    // encender
    if (want && !this.heatLayer) {
      // asegurar data
      if (!this.cacheContribuyentes.length) {
        await this.fetchContribuyentes();
      }

      // si heatmap.js no está cargado, avisar
      if (!window.h337) {
        UI.toast("Heatmap no disponible: falta heatmap.js", "error");
        return;
      }

      this.heatLayer = new H337HeatLayer({
        pane: "heatmapPane",
        radius: 35,
        maxOpacity: 0.75,
        minOpacity: 0.05,
        blur: 0.85
      });

      this.heatLayer.addTo(this.map);
      this._refreshHeatmapFromCache();
    }
  }

  async toggleHeatmap() {
    await this.setHeatmapEnabled(!this.heatLayer);
  }

  /* =======================================================
     🗺️ Base layers elegibles (NO “switch feo”)
  ======================================================== */
  setBaseLayer(key) {
    if (!this.map) return;
    if (!this.baseLayers?.[key]) return;

    try { this.map.removeLayer(this.baseLayers[this.currentBase]); } catch {}
    this.currentBase = key;
    this.baseLayers[this.currentBase].addTo(this.map);

    console.log("🗺️ Nueva capa base:", this.currentBase);
  }

  // compat (si tu main.js aún llama toggleBaseLayer)
  toggleBaseLayer() {
    const keys = Object.keys(this.baseLayers);
    let idx = keys.indexOf(this.currentBase);
    idx = (idx + 1) % keys.length;
    this.setBaseLayer(keys[idx]);
  }

  /* =======================================================
     🎯 Centrar
  ======================================================== */
  centrarEnSalcedo() {
    if (!this.map) return;
    this.map.setView([-15.843, -70.027], 15);
  }

  /* =======================================================
     🔍 Buscar + focus + sidebar
  ======================================================== */
  buscar(q) {
    if (!this.map) return;

    const term = String(q || "").trim().toLowerCase();
    if (!term) return UI.toast("Ingrese un término de búsqueda", "warning");

    const match = this.cacheContribuyentes.find(c =>
      String(c.dni ?? "").toLowerCase() === term ||
      String(c.id ?? c.id_contribuyente ?? "").toLowerCase() === term ||
      `${c.ap_pat ?? ""} ${c.ap_mat ?? ""} ${c.nombres ?? ""}`.toLowerCase().includes(term)
    );

    if (!match) return UI.toast("No se encontró ningún contribuyente", "warning");

    const id = String(match.id ?? match.id_contribuyente);
    const marker = this.markerIndex.get(id);

    this._lastFocusedId = id;
    this._lastHighlight = { lat: match.lat, lon: match.lon };
    this.ultimoContribuyenteID = id;

    const lat = Number(match.lat);
    const lon = Number(match.lon);

    if (Number.isFinite(lat) && Number.isFinite(lon)) {
      this.map.setView([lat, lon], 18);

      this.highlightLayer.clearLayers();
      this.highlightLayer.addLayer(
        L.circle([lat, lon], {
          radius: 25,
          color: "#00c8ff",
          weight: 3,
          fillOpacity: 0.1
        })
      );

      if (marker) {
        if (this.clusteringActivo && this.clusterGroup) {
          this.clusterGroup.zoomToShowLayer(marker, () => marker.openPopup());
        } else {
          marker.openPopup();
        }
      }
    }

    this.emitGeoClick({
      id: match.id ?? match.id_contribuyente,
      lat: match.lat,
      lon: match.lon,
      dni: match.dni ?? null,
      ap_pat: match.ap_pat ?? null,
      ap_mat: match.ap_mat ?? null,
      nombres: match.nombres ?? null,
      estado: normalizeEstado(match.estado)
    });

    cargarContribuyenteSidebar(Number(id) || id);
  }

  /* =======================================================
     🎛️ Filtro Año (para /map?anio=)
  ======================================================== */
  async setAnio(anio) {
    const n = (anio === "" || anio == null) ? null : Number(anio);
    this.filtroAnio = Number.isFinite(n) ? n : null;
    await this.loadContribuyentes({ force: true });
  }
}

export const MAPA = new MapaManager();
