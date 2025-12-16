import {
  getAllCuotas,
  getCuotaById as serviceGetCuotaById,
  createCuota as serviceCreateCuota,
  updateCuota as serviceUpdateCuota,
  deleteCuota as serviceDeleteCuota,
  pagarCuota as servicePagarCuota,
  obtenerDeudaTotalContribuyente as serviceDeudaContribuyente,
  historialPagosContribuyente as serviceHistorialContribuyente,
  getCuotasByContribuyente as serviceCuotasContribuyente,
  getEstadoContribuyente as serviceEstadoContribuyente,
  resumenAnualContribuyente as serviceResumenAnual,
  getCuotasVencidasContribuyente as serviceCuotasVencidasContribuyente,
  historialPagos as serviceHistorialPagos,
} from "../services/cuotas.service.js";

/* =======================================================
   Helpers
======================================================= */
function toIntOrNull(v) {
  if (v === undefined || v === null || v === "") return null;
  const n = Number.parseInt(String(v), 10);
  return Number.isFinite(n) ? n : null;
}

/* ============================================================
   GET: Todas las cuotas
============================================================ */
export const getCuotas = async (req, res) => {
  try {
    const cuotas = await getAllCuotas();
    res.json(cuotas);
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
};

/* ============================================================
   GET: cuota por ID
============================================================ */
export const getCuotaById = async (req, res) => {
  try {
    const cuota = await serviceGetCuotaById(req.params.id);
    if (!cuota) return res.status(404).json({ message: "Cuota no encontrada" });
    res.json(cuota);
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
};

/* ============================================================
   POST: crear cuota
============================================================ */
export const createCuota = async (req, res) => {
  try {
    const cuota = await serviceCreateCuota(req.body);
    res.status(201).json(cuota);
  } catch (err) {
    res.status(400).json({ error: err.message });
  }
};

/* ============================================================
   PUT: actualizar cuota
============================================================ */
export const updateCuota = async (req, res) => {
  try {
    const updated = await serviceUpdateCuota(req.params.id, req.body);
    if (!updated) return res.status(404).json({ message: "Cuota no encontrada" });

    // ✅ devolver cuota actualizada real (para que frontend refresque bien)
    let cuota_actualizada = null;
    try {
      cuota_actualizada = await serviceGetCuotaById(req.params.id);
    } catch {}

    res.json({
      ok: true,
      cuota: updated,
      cuota_actualizada,
    });
  } catch (err) {
    res.status(400).json({ error: err.message });
  }
};

/* ============================================================
   DELETE: eliminar cuota
============================================================ */
export const deleteCuota = async (req, res) => {
  try {
    // capturar contexto antes de borrar (si necesitas refrescar frontend)
    let before = null;
    try { before = await serviceGetCuotaById(req.params.id); } catch {}

    const deleted = await serviceDeleteCuota(req.params.id);
    if (!deleted) return res.status(404).json({ message: "Cuota no encontrada" });

    res.json({
      ok: true,
      message: "Cuota eliminada correctamente",
      deleted_id: req.params.id,
      cuota_antes: before,
    });
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
};

/* ============================================================
   Pagar cuota
   FIX:
   - devuelve también cuota_actualizada para refrescos sin adivinar
============================================================ */
export const pagarCuota = async (req, res) => {
  try {
    const pago = await servicePagarCuota(req.params.id);

    let cuota_actualizada = null;
    try {
      cuota_actualizada = await serviceGetCuotaById(req.params.id);
    } catch {}

    // (best-effort) si tu cuota tiene id_contribuyente, devolvemos estado recalculado
    let estado_contribuyente = null;
    try {
      const idc =
        cuota_actualizada?.id_contribuyente ??
        cuota_actualizada?.contribuyente_id ??
        null;

      if (idc != null) {
        // si quieres filtrar por año en el futuro: ?anio=
        const anio = toIntOrNull(req.query.anio);
        estado_contribuyente = await serviceEstadoContribuyente(idc, anio || null);
      }
    } catch {}

    res.json({
      ok: true,
      pago,
      cuota_actualizada,
      estado_contribuyente: estado_contribuyente ? String(estado_contribuyente).toUpperCase() : null,
    });
  } catch (err) {
    res.status(400).json({ error: err.message });
  }
};

/* ============================================================
   Deuda total de un contribuyente
============================================================ */
export const obtenerDeudaTotalContribuyente = async (req, res) => {
  try {
    const deuda = await serviceDeudaContribuyente(req.params.id);
    res.json({
      id_contribuyente: req.params.id,
      deuda_total: deuda,
    });
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
};

/* ============================================================
   Historial completo de pagos por contribuyente
============================================================ */
export const historialPagosContribuyente = async (req, res) => {
  try {
    const historial = await serviceHistorialContribuyente(req.params.id);
    res.json(historial);
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
};

/* ============================================================
   Historial por predio
============================================================ */
export const historialCuotas = async (req, res) => {
  try {
    const historial = await serviceHistorialPagos(req.params.id_predio);
    res.json(historial);
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
};

/* ============================================================
   Cuotas de contribuyente (opcional por año)
============================================================ */
export const getCuotasContribuyente = async (req, res) => {
  try {
    const { id } = req.params;
    const anio = toIntOrNull(req.query.anio);

    const cuotas = await serviceCuotasContribuyente(id, anio || null);
    res.json(cuotas);
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
};

/* ============================================================
   Estado REAL del contribuyente
============================================================ */
export const getEstadoContribuyente = async (req, res) => {
  try {
    const { id } = req.params;
    const anio = toIntOrNull(req.query.anio);

    const estado = await serviceEstadoContribuyente(id, anio || null);
    res.json({
      id_contribuyente: id,
      estado: estado ? String(estado).toUpperCase() : null,
    });
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
};

/* ============================================================
   Resumen anual del contribuyente
============================================================ */
export const resumenAnual = async (req, res) => {
  try {
    const { id } = req.params;
    const anio = toIntOrNull(req.query.anio);

    if (!anio) return res.status(400).json({ error: "Debe enviar ?anio=" });

    const resumen = await serviceResumenAnual(id, anio);
    res.json(resumen);
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
};

/* ============================================================
   Cuotas vencidas (FIX BUG: nombre del service)
============================================================ */
export const getCuotasVencidas = async (req, res) => {
  try {
    const vencidas = await serviceCuotasVencidasContribuyente(req.params.id);
    res.json(vencidas);
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
};
