import {
  getKPIs,
  getDeudaTotal,
  getRecaudadoTotal,
  getRecaudacionMensual,
  getDeudaPorAnio,
  getResumenEstados,
  getTopPrediosDeuda,
  getTopContribuyentesPuntuales,
  getTopContribuyentesMorosos,
  getCuotasVencidas,
  getCuotasPorVencer
} from "../services/dashboard.service.js";

const toInt = (v) => {
  const n = parseInt(String(v ?? ""), 10);
  return Number.isFinite(n) ? n : null;
};

/* RESUMEN */
export const dashboardResumen = async (req, res) => {
  try {
    const anio = toInt(req.query.anio);

    const [kpis, deuda, recaudado] = await Promise.all([
      getKPIs(),
      getDeudaTotal(anio),
      getRecaudadoTotal(anio)
    ]);

    return res.json({
      kpis,
      deuda_total: Number(deuda.deuda_total ?? 0),
      total_recaudado: Number(recaudado.total_recaudado ?? 0)
    });
  } catch (err) {
    return res.status(500).json({ error: err.message });
  }
};

/* RECAUDACIÓN MENSUAL */
export const dashboardRecaudacionMensual = async (req, res) => {
  try {
    let { anio } = req.params;
    anio = parseInt(anio, 10);
    if (!Number.isFinite(anio)) return res.status(400).json({ error: "El año debe ser numérico" });

    const data = await getRecaudacionMensual(anio);
    return res.json(data);
  } catch (err) {
    return res.status(500).json({ error: err.message });
  }
};

/* DEUDA POR AÑO */
export const dashboardDeudaPorAnio = async (req, res) => {
  try {
    const data = await getDeudaPorAnio();
    return res.json(data);
  } catch (err) {
    return res.status(500).json({ error: err.message });
  }
};

/* ✅ NUEVO (muy importante): resumen por estado */
export const dashboardResumenEstados = async (req, res) => {
  try {
    const anio = toInt(req.query.anio);
    const data = await getResumenEstados(anio);
    return res.json(data);
  } catch (err) {
    return res.status(500).json({ error: err.message });
  }
};

/* TOP PREDIOS */
export const dashboardTopPredios = async (req, res) => {
  try {
    const anio = toInt(req.query.anio);
    const limit = toInt(req.query.limit) ?? 10;
    const data = await getTopPrediosDeuda(anio, limit);
    return res.json(data);
  } catch (err) {
    return res.status(500).json({ error: err.message });
  }
};

/* TOP CONTRIBUYENTES (más pagan) */
export const dashboardTopContribuyentes = async (req, res) => {
  try {
    const anio = toInt(req.query.anio);
    const limit = toInt(req.query.limit) ?? 10;
    const data = await getTopContribuyentesPuntuales(anio, limit);
    return res.json(data);
  } catch (err) {
    return res.status(500).json({ error: err.message });
  }
};

/* TOP MOROSOS */
export const dashboardTopMorosos = async (req, res) => {
  try {
    const anio = toInt(req.query.anio);
    const limit = toInt(req.query.limit) ?? 10;
    const data = await getTopContribuyentesMorosos(anio, limit);
    return res.json(data);
  } catch (err) {
    return res.status(500).json({ error: err.message });
  }
};

/* CUOTAS VENCIDAS */
export const dashboardCuotasVencidas = async (req, res) => {
  try {
    const anio = toInt(req.query.anio);
    const limit = toInt(req.query.limit) ?? 50;
    const data = await getCuotasVencidas(anio, limit);
    return res.json(data);
  } catch (err) {
    return res.status(500).json({ error: err.message });
  }
};

/* CUOTAS POR VENCER */
export const dashboardCuotasPorVencer = async (req, res) => {
  try {
    const anio = toInt(req.query.anio);
    const limit = toInt(req.query.limit) ?? 20;
    const data = await getCuotasPorVencer(anio, limit);
    return res.json(data);
  } catch (err) {
    return res.status(500).json({ error: err.message });
  }
};
