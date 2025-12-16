import { API } from "./api.js";
import { MAPA } from "./mapa.js";
import { UI } from "./ui.js";

/* =======================================================
   ✅ ESTADO INTERACTIVO GEO
======================================================= */
const GEO = {
  mode: null,                 // null | "distance" | "radius" | "kvecinos"
  selected: [],               // ids seleccionados (click en mapa)
  lastRadius: 150,            // m
  lastK: 5,
  lastResults: null,
  _raf: null,                 // debounce de slider
};

/* =======================================================
   🧹 LIMPIAR RESULTADOS GIS
======================================================= */
export function limpiarResultadosGeo({ keepHighlight = false } = {}) {
  MAPA.drawLayer?.clearLayers();
  if (!keepHighlight) MAPA.highlightLayer?.clearLayers();
}

/* =======================================================
   🎯 DIBUJAR PUNTOS CON ESTILO
======================================================= */
function dibujarPuntos(puntos, color = "#ff3333", zoomFit = true) {
  const list = Array.isArray(puntos) ? puntos : [];
  if (!MAPA?.drawLayer) return;

  list.forEach(p => {
    if (!p?.lat || !p?.lon) return;

    const marker = L.circleMarker([p.lat, p.lon], {
      radius: 7,
      color,
      fillColor: color,
      fillOpacity: 0.85,
      weight: 2
    }).addTo(MAPA.drawLayer);

    marker.bindPopup(`
      <b>${p.ap_pat ?? ""} ${p.ap_mat ?? ""}, ${p.nombres ?? ""}</b><br>
      DNI: ${p.dni ?? "—"}<br>
      ${p.dist != null ? `Distancia: <b>${Number(p.dist).toFixed(2)} m</b>` : ""}
    `);
  });

  if (zoomFit && list.length > 0 && MAPA?.map) {
    const bounds = L.latLngBounds(list.map(p => [p.lat, p.lon]));
    MAPA.map.fitBounds(bounds.pad(0.2));
  }
}

/* =======================================================
   🎯 RESALTAR SELECCIÓN (círculo pequeño)
======================================================= */
function highlightPoint(lat, lon, color = "#00c8ff") {
  if (!MAPA?.highlightLayer) return;
  MAPA.highlightLayer.addLayer(
    L.circle([lat, lon], {
      radius: 18,
      color,
      weight: 3,
      fillOpacity: 0.08
    })
  );
}

/* =======================================================
   📏 DISTANCIA ENTRE DOS CONTRIBUYENTES (por DNI)
   (se usa en modo manual; en modo click usamos por IDs + coords)
======================================================= */
export async function geoDistancia(dni1, dni2) {
  UI.showLoader();
  try {
    const data = await API.distancia(dni1, dni2);
    const metros = Number(data.distancia_metros).toFixed(2);

    UI.toast(`Distancia: ${metros} metros`, "info");

    const p1 = await API.getContribuyenteByDNI(dni1);
    const p2 = await API.getContribuyenteByDNI(dni2);

    limpiarResultadosGeo();

    dibujarPuntos([p1, p2], "#00aaff", false);

    L.polyline([[p1.lat, p1.lon], [p2.lat, p2.lon]], {
      color: "#00aaff",
      weight: 3
    }).addTo(MAPA.drawLayer);

    MAPA.map.fitBounds([[p1.lat, p1.lon], [p2.lat, p2.lon]]);
    return { p1, p2, metros };
  } catch (err) {
    console.error(err);
    UI.toast("No se pudo calcular la distancia", "error");
  } finally {
    UI.hideLoader();
  }
}

/* =======================================================
   🟢 K VECINOS (backend)
======================================================= */
export async function geoKVecinos(id, k) {
  UI.showLoader();
  try {
    const data = await API.kVecinos(id, k);

    if (!data?.vecinos?.length) {
      UI.toast("No se encontraron vecinos", "warning");
      limpiarResultadosGeo();
      return [];
    }

    limpiarResultadosGeo({ keepHighlight: true });
    dibujarPuntos(data.vecinos, "#22cc66");
    UI.toast(`${data.vecinos.length} vecinos encontrados`, "success");
    return data.vecinos;
  } catch (err) {
    console.error(err);
    UI.toast("Error obteniendo K vecinos", "error");
  } finally {
    UI.hideLoader();
  }
}

/* =======================================================
   🟠 RADIO (backend)
======================================================= */
export async function geoRadio(id, radio) {
  UI.showLoader();
  try {
    const data = await API.vecinosPorRadio(id, radio);

    const base = await API.getContribuyente(id);
    if (!base?.lat || !base?.lon) {
      UI.toast("El contribuyente base no tiene coordenadas", "warning");
      limpiarResultadosGeo();
      return [];
    }

    limpiarResultadosGeo({ keepHighlight: true });

    // círculo del radio
    L.circle([base.lat, base.lon], {
      radius: radio,
      color: "#ffaa00",
      weight: 2,
      fillOpacity: 0.05
    }).addTo(MAPA.drawLayer);

    // base
    dibujarPuntos([base], "#ffaa00", false);
    highlightPoint(base.lat, base.lon, "#ffaa00");

    const vecinos = Array.isArray(data?.vecinos) ? data.vecinos : [];
    if (!vecinos.length) {
      UI.toast("No hay vecinos dentro del radio", "warning");
      return [];
    }

    dibujarPuntos(vecinos, "#ffaa00", false);

    UI.toast(`${vecinos.length} vecinos dentro de ${radio} m`, "success");

    const bounds = L.latLngBounds([
      [base.lat, base.lon],
      ...vecinos.map(v => [v.lat, v.lon])
    ]);
    MAPA.map.fitBounds(bounds.pad(0.3));

    return vecinos;
  } catch (err) {
    console.error(err);
    UI.toast("Error en búsqueda por radio", "error");
  } finally {
    UI.hideLoader();
  }
}

/* =======================================================
   🧠 UI MINI: crea panel si no existe (slider tipo volumen)
   Requiere un contenedor con id="geo-panel" (si no existe lo crea)
======================================================= */
function ensureGeoPanel() {
  let panel = document.getElementById("geo-panel");
  if (panel) return panel;

  panel = document.createElement("div");
  panel.id = "geo-panel";
  panel.style.cssText = `
    position: absolute;
    right: 16px;
    bottom: 16px;
    z-index: 999;
    background: rgba(10,10,10,.78);
    color: #fff;
    padding: 12px 12px;
    border-radius: 12px;
    width: 280px;
    font-family: system-ui, Arial;
    box-shadow: 0 8px 22px rgba(0,0,0,.35);
  `;

  panel.innerHTML = `
    <div style="display:flex;align-items:center;justify-content:space-between;gap:8px;margin-bottom:10px">
      <b>GIS</b>
      <button id="geo-cancel" class="btn btn-sm btn-outline" style="padding:4px 8px">Cancelar</button>
    </div>

    <div id="geo-status" style="font-size:13px;opacity:.9;margin-bottom:10px">
      Selecciona una herramienta GIS.
    </div>

    <div id="geo-controls" style="display:none">
      <div style="margin:10px 0 6px 0;font-size:12px;opacity:.9">
        Radio: <b><span id="geo-radius-label">150</span> m</b>
      </div>
      <input id="geo-radius" type="range" min="20" max="2000" step="10" value="150" style="width:100%">

      <div style="margin:10px 0 6px 0;font-size:12px;opacity:.9">
        K vecinos: <b><span id="geo-k-label">5</span></b>
      </div>
      <input id="geo-k" type="range" min="1" max="30" step="1" value="5" style="width:100%">
    </div>

    <div style="display:flex;gap:8px;margin-top:12px">
      <button id="geo-mode-distance" class="btn btn-sm btn-primary" style="flex:1">Distancia (2 clicks)</button>
      <button id="geo-mode-radius" class="btn btn-sm btn-success" style="flex:1">Radio (1 click)</button>
    </div>

    <div style="display:flex;gap:8px;margin-top:8px">
      <button id="geo-mode-k" class="btn btn-sm btn-outline" style="flex:1">K vecinos (1 click)</button>
      <button id="geo-clear" class="btn btn-sm btn-danger" style="flex:1">Limpiar</button>
    </div>
  `;

  // lo pegamos al contenedor del mapa si existe; sino al body
  const mapWrap = document.getElementById("map")?.parentElement;
  (mapWrap || document.body).appendChild(panel);

  return panel;
}

/* =======================================================
   🔁 Actualizar status del panel
======================================================= */
function setGeoStatus(msg) {
  const el = document.getElementById("geo-status");
  if (el) el.textContent = msg;
}
function setControlsVisible(visible) {
  const el = document.getElementById("geo-controls");
  if (el) el.style.display = visible ? "block" : "none";
}

/* =======================================================
   🎛️ Cambiar modo
======================================================= */
function setMode(mode) {
  GEO.mode = mode;
  GEO.selected = [];
  limpiarResultadosGeo({ keepHighlight: false });

  if (mode === "distance") {
    setControlsVisible(false);
    setGeoStatus("Modo distancia: haz click en 2 contribuyentes del mapa.");
    UI.toast("Modo distancia activado (2 clicks)", "info");
  } else if (mode === "radius") {
    setControlsVisible(true);
    setGeoStatus("Modo radio: haz click en 1 contribuyente. Ajusta el radio con el slider.");
    UI.toast("Modo radio activado (1 click + slider)", "info");
  } else if (mode === "kvecinos") {
    setControlsVisible(true);
    setGeoStatus("Modo K vecinos: haz click en 1 contribuyente. Ajusta K con el slider.");
    UI.toast("Modo K vecinos activado (1 click + slider)", "info");
  } else {
    setControlsVisible(false);
    setGeoStatus("Selecciona una herramienta GIS.");
  }
}

function cancelMode() {
  GEO.mode = null;
  GEO.selected = [];
  setControlsVisible(false);
  setGeoStatus("Herramienta GIS cancelada.");
  limpiarResultadosGeo({ keepHighlight: false });
}

/* =======================================================
   🖱️ Handler de click en contribuyente (viene desde mapa.js)
   Espera recibir: { id, lat, lon, dni }
======================================================= */
async function onMapContribuyenteClick(payload) {
  if (!payload?.id) return;

  const id = payload.id;
  const lat = payload.lat;
  const lon = payload.lon;

  // Si no hay modo, comportamiento normal (solo sidebar)
  if (!GEO.mode) return;

  if (GEO.mode === "distance") {
    GEO.selected.push(payload);

    // pintar selección
    MAPA.highlightLayer?.clearLayers();
    highlightPoint(lat, lon, "#00aaff");

    if (GEO.selected.length === 1) {
      setGeoStatus("Seleccionado 1/2. Haz click en el segundo punto.");
      return;
    }

    if (GEO.selected.length >= 2) {
      const a = GEO.selected[0];
      const b = GEO.selected[1];

      // calcular distancia con backend por DNI si hay, sino por IDs con endpoint distancia/:id1/:id2 (router existe)
      try {
        UI.showLoader();

        let resp = null;
        if (a.dni && b.dni && typeof API.distancia === "function") {
          resp = await API.distancia(a.dni, b.dni);
        } else if (typeof API.get === "function") {
          // fallback directo al endpoint por id
          resp = await API.get(`/geo/distancia/${a.id}/${b.id}`);
        }

        const metros = Number(resp?.distancia_metros ?? resp?.distancia ?? resp?.metros ?? 0).toFixed(2);

        limpiarResultadosGeo({ keepHighlight: true });
        dibujarPuntos([a, b], "#00aaff", false);

        L.polyline([[a.lat, a.lon], [b.lat, b.lon]], { color: "#00aaff", weight: 3 })
          .addTo(MAPA.drawLayer);

        UI.toast(`Distancia: ${metros} m`, "info");

        MAPA.map?.fitBounds([[a.lat, a.lon], [b.lat, b.lon]]);

        setGeoStatus(`Distancia calculada: ${metros} m. (Haz click para medir otra vez)`);
      } catch (e) {
        console.error(e);
        UI.toast("No se pudo calcular distancia", "error");
      } finally {
        UI.hideLoader();
        // reiniciar selección para medir otra
        GEO.selected = [];
      }
    }

    return;
  }

  if (GEO.mode === "radius") {
    GEO.selected = [payload];
    MAPA.highlightLayer?.clearLayers();
    highlightPoint(lat, lon, "#ffaa00");
    setGeoStatus(`Base seleccionada. Radio: ${GEO.lastRadius} m (ajusta el slider).`);
    await geoRadio(id, GEO.lastRadius);
    return;
  }

  if (GEO.mode === "kvecinos") {
    GEO.selected = [payload];
    MAPA.highlightLayer?.clearLayers();
    highlightPoint(lat, lon, "#22cc66");
    setGeoStatus(`Base seleccionada. K: ${GEO.lastK} (ajusta el slider).`);
    await geoKVecinos(id, GEO.lastK);
    return;
  }
}

/* =======================================================
   🧭 INICIALIZACIÓN DEL SIDEBAR GIS
   - Mantiene tus botones actuales
   - Agrega panel intuitivo
======================================================= */
export function initGeoSidebar() {
  // Panel flotante
  ensureGeoPanel();

  // Botones panel
  document.getElementById("geo-mode-distance")?.addEventListener("click", () => setMode("distance"));
  document.getElementById("geo-mode-radius")?.addEventListener("click", () => setMode("radius"));
  document.getElementById("geo-mode-k")?.addEventListener("click", () => setMode("kvecinos"));
  document.getElementById("geo-clear")?.addEventListener("click", () => limpiarResultadosGeo({ keepHighlight: false }));
  document.getElementById("geo-cancel")?.addEventListener("click", cancelMode);

  // Slider radio
  const r = document.getElementById("geo-radius");
  const rLabel = document.getElementById("geo-radius-label");
  if (r && rLabel) {
    r.value = String(GEO.lastRadius);
    rLabel.textContent = String(GEO.lastRadius);

    r.addEventListener("input", () => {
      GEO.lastRadius = Number(r.value);
      rLabel.textContent = String(GEO.lastRadius);

      // solo recalcular si estamos en modo radio y hay base
      if (GEO.mode !== "radius" || !GEO.selected?.[0]?.id) return;

      // debounce suave (tipo volumen)
      if (GEO._raf) cancelAnimationFrame(GEO._raf);
      GEO._raf = requestAnimationFrame(() => {
        geoRadio(GEO.selected[0].id, GEO.lastRadius);
      });
    });
  }

  // Slider K
  const k = document.getElementById("geo-k");
  const kLabel = document.getElementById("geo-k-label");
  if (k && kLabel) {
    k.value = String(GEO.lastK);
    kLabel.textContent = String(GEO.lastK);

    k.addEventListener("input", () => {
      GEO.lastK = Number(k.value);
      kLabel.textContent = String(GEO.lastK);

      if (GEO.mode !== "kvecinos" || !GEO.selected?.[0]?.id) return;
      if (GEO._raf) cancelAnimationFrame(GEO._raf);
      GEO._raf = requestAnimationFrame(() => {
        geoKVecinos(GEO.selected[0].id, GEO.lastK);
      });
    });
  }

  // ✅ Escuchar clicks del mapa (emitidos desde mapa.js)
  document.addEventListener("salcedo:geo:click", async (e) => {
    await onMapContribuyenteClick(e?.detail);
  });

  /* ===========================
     Mantener tus botones actuales
     (por si quieres usar prompt aún)
  ============================ */

  // DISTANCIA (manual DNI)
  document.getElementById("sb-distancia")
    ?.addEventListener("click", async () => {
      const dni1 = prompt("DNI 1:");
      const dni2 = prompt("DNI 2:");
      if (dni1 && dni2) geoDistancia(dni1, dni2);
    });

  // K VECINOS (manual)
  document.getElementById("sb-kvecinos")
    ?.addEventListener("click", async () => {
      const id = MAPA.ultimoContribuyenteID;
      const kv = prompt("K vecinos:");
      if (!id) return UI.toast("Seleccione un contribuyente del mapa", "warning");
      if (kv) geoKVecinos(id, Number(kv));
    });

  // RADIO (manual)
  document.getElementById("sb-radio")
    ?.addEventListener("click", async () => {
      const id = MAPA.ultimoContribuyenteID || prompt("ID contribuyente:");
      const rv = prompt("Radio en metros:");
      if (id && rv) geoRadio(Number(id), Number(rv));
    });

  // HEATMAP
  document.getElementById("sb-heatmap")
    ?.addEventListener("click", () => {
      MAPA.toggleHeatmap();
      UI.toast("Heatmap alternado", "info");
    });
}
