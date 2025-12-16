import {
    getAllPredios,
    getPredioById as serviceGetPredioById,
    createPredio as serviceCreatePredio,
    updatePredio as serviceUpdatePredio,
    deletePredio as serviceDeletePredio,
    getPeriodosByPredio,
    generarPeriodosAutomaticos,
    recalcularPeriodosPredio,
    getDeudaTotalPredio,
    getCuotasPendientes,
    getHistorialPagosPredio,
    getPeriodosByPredioAndYear,
    getEstadoPredioPorAnio,
    puedeEliminarPredio
} from "../services/predios.service.js";

/* ============================================================
   GET: todos los predios
============================================================ */
export const getPredios = async (req, res) => {
    try {
        const predios = await getAllPredios();
        res.json(predios);
    } catch (err) {
        res.status(500).json({ error: err.message });
    }
};

/* ============================================================
   GET: predio por ID
============================================================ */
export const getPredioById = async (req, res) => {
    try {
        const predio = await serviceGetPredioById(req.params.id);

        if (!predio) {
            return res.status(404).json({ message: "Predio no encontrado" });
        }

        res.json(predio);
    } catch (err) {
        res.status(500).json({ error: err.message });
    }
};

/* ============================================================
   POST: crear predio + periodos opcionales
============================================================ */
export const createPredio = async (req, res) => {
    try {
        const predio = await serviceCreatePredio(req.body);

        if (req.body.generar_periodos === true || req.body.anio) {
            const anio = req.body.anio || new Date().getFullYear();
            await generarPeriodosAutomaticos(predio.id_predio, anio);
        }

        res.json(predio);
    } catch (err) {
        res.status(500).json({ error: err.message });
    }
};

/* ============================================================
   PUT: actualizar predio
============================================================ */
export const updatePredio = async (req, res) => {
    try {
        const predio = await serviceUpdatePredio(req.params.id, req.body);

        if (!predio) {
            return res.status(404).json({ message: "Predio no encontrado" });
        }

        if (req.body.recalcular === true) {
            await recalcularPeriodosPredio(predio.id_predio);
        }

        res.json(predio);
    } catch (err) {
        res.status(500).json({ error: err.message });
    }
};

/* ============================================================
   DELETE: eliminar predio (con validación)
============================================================ */
export const deletePredio = async (req, res) => {
    try {
        const permitido = await puedeEliminarPredio(req.params.id);

        if (!permitido) {
            return res.status(400).json({
                message: "No se puede eliminar el predio porque tiene periodos asociados"
            });
        }

        const eliminado = await serviceDeletePredio(req.params.id);

        if (!eliminado) {
            return res.status(404).json({ message: "Predio no encontrado" });
        }

        res.json({ message: "Predio eliminado correctamente" });
    } catch (err) {
        res.status(500).json({ error: err.message });
    }
};

/* ============================================================
   GET: periodos del predio
============================================================ */
export const getPeriodosPredio = async (req, res) => {
    try {
        const periodos = await getPeriodosByPredio(req.params.id);
        res.json(periodos);
    } catch (err) {
        res.status(500).json({ error: err.message });
    }
};

/* ============================================================
   POST: generar periodos automáticos
============================================================ */
export const createPeriodoAutomatico = async (req, res) => {
    try {
        const { id } = req.params;
        const { anio } = req.body;

        const periodo = await generarPeriodosAutomaticos(id, anio);

        res.json(periodo);
    } catch (err) {
        res.status(500).json({ error: err.message });
    }
};

/* ============================================================
   GET: deuda total del predio
============================================================ */
export const getDeudaPredio = async (req, res) => {
    try {
        const deuda = await getDeudaTotalPredio(req.params.id);
        res.json({ id_predio: req.params.id, deuda });
    } catch (err) {
        res.status(500).json({ error: err.message });
    }
};

/* ============================================================
   GET: cuotas pendientes
============================================================ */
export const getCuotasPendientesPredio = async (req, res) => {
    try {
        const cuotas = await getCuotasPendientes(req.params.id);
        res.json(cuotas);
    } catch (err) {
        res.status(500).json({ error: err.message });
    }
};

/* ============================================================
   GET: historial pagos
============================================================ */
export const getHistorialPredio = async (req, res) => {
    try {
        const historial = await getHistorialPagosPredio(req.params.id);
        res.json(historial);
    } catch (err) {
        res.status(500).json({ error: err.message });
    }
};

/* ============================================================
   GET: periodos por año
============================================================ */
export const getPeriodosPredioPorAnio = async (req, res) => {
    try {
        const { id_predio, anio } = req.params;
        const data = await getPeriodosByPredioAndYear(id_predio, anio);
        res.json(data);
    } catch (err) {
        res.status(500).json({ error: err.message });
    }
};

/* ============================================================
   GET: estado del predio por año
============================================================ */
export const getEstadoPredioAnio = async (req, res) => {
    try {
        const { id_predio, anio } = req.params;
        const estado = await getEstadoPredioPorAnio(id_predio, anio);
        res.json({ id_predio, anio, estado });
    } catch (err) {
        res.status(500).json({ error: err.message });
    }
};
