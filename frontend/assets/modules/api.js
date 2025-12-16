import { UI } from "./ui.js";

class APIManager {
  constructor() {
    // ✅ Override opcional desde HTML:
    // <script>window.__SALCEDO_API_BASE__="http://IP:3000/api"</script>
    const forced = window.__SALCEDO_API_BASE__;
    if (forced) {
      this.base = String(forced).replace(/\/+$/, "");
      console.log(`🌐 [API] Base URL (forced): ${this.base}`);
      return;
    }

    const hostname = window.location.hostname;

    // ✅ Dev local
    if (hostname === "localhost" || hostname === "127.0.0.1") {
      this.base = "http://localhost:3000/api";
    } else {
      // ✅ Producción / Docker reverse proxy
      this.base = "/api";
    }

    console.log(`🌐 [API] Base URL: ${this.base}`);
  }

  /* =======================================================
     Querystring helper (robusto)
  ======================================================== */
  _buildQS(params = {}) {
    const qs = new URLSearchParams();
    Object.entries(params).forEach(([k, v]) => {
      if (v === null || v === undefined || v === "") return;
      qs.set(k, String(v));
    });
    const s = qs.toString();
    return s ? `?${s}` : "";
  }

  /* =======================================================
     REQUEST 
     - JSON tolerant
     - blob downloads
     - abort opcional: extra.timeoutMs
     - silent opcional: extra.silent (no toast)
  ======================================================== */
  async request(path, method = "GET", data = null, extra = {}) {
    const url = `${this.base}${path}`;

    const headers = extra.headers ? { ...extra.headers } : {};

    const isFormData =
      typeof FormData !== "undefined" && data instanceof FormData;

    // ✅ Solo setear Content-Type si NO es FormData
    if (!headers["Content-Type"] && data !== null && data !== undefined && !isFormData) {
      headers["Content-Type"] = "application/json";
    }

    // ✅ AbortController opcional
    const controller = new AbortController();
    const timeoutMs = Number(extra.timeoutMs || 0);
    let t = null;
    if (timeoutMs > 0) {
      t = setTimeout(() => controller.abort(), timeoutMs);
    }

    //  No pasar keys custom a fetch (timeoutMs/silent/responseType)
    const {
      timeoutMs: _tm,
      silent: _silent,
      responseType: _rt,
      ...fetchExtra
    } = extra || {};

    const options = {
      method,
      headers,
      ...fetchExtra,
      signal: controller.signal
    };

    if (data !== null && data !== undefined) {
      if (isFormData) {
        options.body = data;
      } else if (headers["Content-Type"]?.includes("application/json")) {
        options.body = JSON.stringify(data);
      } else {
        options.body = data;
      }
    }

    try {
      const res = await fetch(url, options);

      // ✅ Descargas
      if (extra.responseType === "blob") {
        if (!res.ok) {
          const raw = await res.text().catch(() => "");
          throw new Error(raw || `Error ${res.status}`);
        }
        return await res.blob();
      }

      const contentType = res.headers.get("content-type") || "";
      const rawText = await res.text();

      let parsed = null;
      if (rawText) {
        try { parsed = JSON.parse(rawText); } catch { /* ignore */ }
      }

      if (!res.ok) {
        let msg = `Error ${res.status}`;
        if (parsed && typeof parsed === "object") {
          msg = parsed?.error || parsed?.message || msg;
        } else if (rawText && rawText.trim().length > 0) {
          // ✅ si backend mandó texto plano
          msg = rawText.trim();
        }
        console.warn(`❌ [API ERROR] ${method} ${url} → ${msg}`);
        throw new Error(msg);
      }

      // ✅ OK
      if (contentType.includes("application/json")) return parsed ?? {};
      if (parsed && typeof parsed === "object") return parsed;
      return rawText;

    } catch (err) {
      const silent = !!extra.silent;
      const msg =
        err?.name === "AbortError"
          ? "Tiempo de espera agotado"
          : (err.message || "Error de red");

      console.error(`❌ [API] Error en ${method} ${url}`, err);

      if (!silent) {
        try { UI.toast(msg, "error"); } catch {}
      }

      throw err;
    } finally {
      if (t) clearTimeout(t);
    }
  }

  get(path, extra) { return this.request(path, "GET", null, extra); }
  post(path, data, extra) { return this.request(path, "POST", data, extra); }
  put(path, data, extra) { return this.request(path, "PUT", data, extra); }
  delete(path, extra) { return this.request(path, "DELETE", null, extra); }

  /* =======================================================
     Descargas (CSV / PDF)
  ======================================================== */
  async download(path, filename = "archivo") {
    const blob = await this.get(path, { responseType: "blob" });
    const url = window.URL.createObjectURL(blob);

    const a = document.createElement("a");
    a.href = url;
    a.download = filename;
    document.body.appendChild(a);
    a.click();
    a.remove();

    window.URL.revokeObjectURL(url);
  }

  /* =======================================================
     CONTRIBUYENTES
  ======================================================== */
  getContribuyentes() { return this.get("/contribuyentes"); }
  getContribuyente(id) { return this.get(`/contribuyentes/${id}`); }
  getContribuyenteByDNI(dni) { return this.get(`/contribuyentes/dni/${encodeURIComponent(dni)}`); }

  buscarContribuyentes(q) {
    return this.get(`/contribuyentes/buscar${this._buildQS({ q })}`);
  }

  createContribuyente(data) { return this.post("/contribuyentes", data); }
  updateContribuyente(id, data) { return this.put(`/contribuyentes/${id}`, data); }
  deleteContribuyente(id) { return this.delete(`/contribuyentes/${id}`); }

  // ✅ filtro por año
  getContribuyentesMapa(anio = null) {
    return this.get(`/contribuyentes/map${this._buildQS({ anio })}`);
  }

  getDeudaContribuyente(id) { return this.get(`/contribuyentes/${id}/deuda`); }
  getPrediosContribuyente(id) { return this.get(`/contribuyentes/${id}/predios`); }
  getHistorialContribuyente(id) { return this.get(`/contribuyentes/${id}/historial`); }

  // ✅ estado por año
  getEstadoContribuyente(id, anio = null) {
    return this.get(`/contribuyentes/${id}/estado${this._buildQS({ anio })}`);
  }

  /* =======================================================
     PREDIOS
  ======================================================== */
  getPredios() { return this.get("/predios"); }
  getPredio(id) { return this.get(`/predios/${id}`); }

  createPredio(data) { return this.post("/predios", data); }
  updatePredio(id, data) { return this.put(`/predios/${id}`, data); }
  deletePredio(id) { return this.delete(`/predios/${id}`); }

  getPeriodosPredio(id) { return this.get(`/predios/${id}/periodos`); }
  getDeudaPredio(id) { return this.get(`/predios/${id}/deuda`); }
  getCuotasPendientesPredio(id) { return this.get(`/predios/${id}/cuotas-pendientes`); }
  getHistorialPredio(id) { return this.get(`/predios/${id}/historial`); }

  createPeriodoAutomatico(id) { return this.post(`/predios/${id}/periodos-auto`, {}); }

  /* =======================================================
     PERIODOS
  ======================================================== */
  getPeriodos() { return this.get("/periodos"); }
  getPeriodo(id) { return this.get(`/periodos/${id}`); }

  createPeriodo(data) { return this.post("/periodos", data); }
  updatePeriodo(id, data) { return this.put(`/periodos/${id}`, data); }
  deletePeriodo(id) { return this.delete(`/periodos/${id}`); }

  recalcularPeriodo(id) { return this.put(`/periodos/${id}/recalcular`, {}); }
  recalcularEstadoPeriodo(id) { return this.recalcularPeriodo(id); }

  /* =======================================================
     CUOTAS
  ======================================================== */
  getCuotas() { return this.get("/cuotas"); }
  getCuota(id) { return this.get(`/cuotas/${id}`); }

  createCuota(data) { return this.post("/cuotas", data); }
  updateCuota(id, data) { return this.put(`/cuotas/${id}`, data); }
  deleteCuota(id) { return this.delete(`/cuotas/${id}`); }

  pagarCuota(id) { return this.post(`/cuotas/${id}/pagar`, {}); }

  getCuotasContribuyente(id, anio = null) {
    return this.get(`/cuotas/contribuyente/${id}${this._buildQS({ anio })}`);
  }

  getEstadoContribuyenteCuotas(id, anio = null) {
    return this.get(`/cuotas/contribuyente/${id}/estado${this._buildQS({ anio })}`);
  }

  getResumenAnualContribuyente(id, anio) {
    if (!anio) throw new Error("Falta parámetro anio para resumen anual");
    return this.get(`/cuotas/contribuyente/${id}/resumen${this._buildQS({ anio })}`);
  }

  getCuotasVencidasContribuyente(id, anio = null) {
    return this.get(`/cuotas/contribuyente/${id}/vencidas${this._buildQS({ anio })}`);
  }

  /* =======================================================
     DASHBOARD
  ======================================================== */
  dashboardResumen(anio = null) {
    return this.get(`/dashboard${this._buildQS({ anio })}`);
  }

  dashboardRecaudacion(anio) {
    return this.get(`/dashboard/recaudacion/${encodeURIComponent(anio)}`);
  }

  dashboardDeudaAnual() {
    return this.get("/dashboard/deuda-anual");
  }

  dashboardEstados(anio = null) {
    return this.get(`/dashboard/estados${this._buildQS({ anio })}`);
  }

  dashboardTopPredios(anio = null, limit = 10) {
    return this.get(`/dashboard/top-predios${this._buildQS({ anio, limit })}`);
  }

  dashboardTopContribuyentes(anio = null, limit = 10) {
    return this.get(`/dashboard/top-contribuyentes${this._buildQS({ anio, limit })}`);
  }

  dashboardTopMorosos(anio = null, limit = 10) {
    return this.get(`/dashboard/top-morosos${this._buildQS({ anio, limit })}`);
  }

  dashboardCuotasVencidas(anio = null, limit = 50) {
    return this.get(`/dashboard/cuotas-vencidas${this._buildQS({ anio, limit })}`);
  }

  dashboardCuotasPorVencer(anio = null, limit = 20) {
    return this.get(`/dashboard/cuotas-por-vencer${this._buildQS({ anio, limit })}`);
  }

  /* =======================================================
     REPORTES
  ======================================================== */
  reportesList() { return this.get("/reportes"); }
  reportesAnios() { return this.get("/reportes/anios"); }

  reportesData(key, params = {}) {
    return this.get(`/reportes/${encodeURIComponent(key)}/data${this._buildQS(params)}`);
  }

  reportesCSV(key, params = {}) {
    return this.download(
      `/reportes/${encodeURIComponent(key)}/csv${this._buildQS(params)}`,
      `${key}.csv`
    );
  }

  reportesPDF(key, params = {}) {
    return this.download(
      `/reportes/${encodeURIComponent(key)}/pdf${this._buildQS(params)}`,
      `${key}.pdf`
    );
  }

  /* =======================================================
     GEO
  ======================================================== */
  distancia(d1, d2) {
    return this.get(`/geo/distancia-dni/${encodeURIComponent(d1)}/${encodeURIComponent(d2)}`);
  }
  kVecinos(id, k) { return this.get(`/geo/kvecinos/${id}/${k}`); }
  vecinosPorRadio(id, r) { return this.get(`/geo/radio/${id}/${r}`); }
}

export const API = new APIManager();
