import * as PeriodoService from "../services/periodos.service.js";

/* =======================================================
   GET: todos los periodos
======================================================= */
export const getPeriodos = async (req, res) => {
    try {
        const data = await PeriodoService.getAllPeriodos();
        res.json(data);
    } catch (err) {
        res.status(500).json({ error: err.message });
    }
};

/* =======================================================
   GET: periodo por ID
======================================================= */
export const getPeriodoById = async (req, res) => {
    try {
        const { id } = req.params;
        const data = await PeriodoService.getPeriodoById(id);

        if (!data) return res.status(404).json({ message: "Periodo no encontrado" });

        res.json(data);
    } catch (err) {
        res.status(500).json({ error: err.message });
    }
};

/* =======================================================
   POST: crear periodo manualmente
======================================================= */
export const createPeriodo = async (req, res) => {
    try {
        const nuevoPeriodo = await PeriodoService.createPeriodo(req.body);
        res.json(nuevoPeriodo);
    } catch (err) {
        res.status(500).json({ error: err.message });
    }
};

/* =======================================================
   PUT: actualizar periodo
======================================================= */
export const updatePeriodo = async (req, res) => {
    try {
        const { id } = req.params;
        const actualizado = await PeriodoService.updatePeriodo(id, req.body);

        if (!actualizado)
            return res.status(404).json({ message: "Periodo no encontrado" });

        res.json(actualizado);
    } catch (err) {
        res.status(500).json({ error: err.message });
    }
};

/* =======================================================
   DELETE: eliminar periodo
======================================================= */
export const deletePeriodo = async (req, res) => {
    try {
        const { id } = req.params;
        const eliminado = await PeriodoService.deletePeriodo(id);

        if (!eliminado)
            return res.status(404).json({ message: "Periodo no encontrado" });

        res.json({ message: "Periodo eliminado correctamente" });
    } catch (err) {
        res.status(500).json({ error: err.message });
    }
};

/* =======================================================
    POST ESPECIAL:
   Crear periodos + cuotas AUTOMÁTICAMENTE para 1 predio
======================================================= */
export const generarPeriodosAutomaticos = async (req, res) => {
    try {
        const { id_predio } = req.params;
        const { anio_inicio, anio_fin } = req.body;

        const resultado = await PeriodoService.generarPeriodosAutomaticos(
            id_predio,
            anio_inicio,
            anio_fin
        );

        res.json({
            message: "Periodos y cuotas generados correctamente",
            detalle: resultado,
        });
    } catch (err) {
        res.status(500).json({ error: err.message });
    }
};




/* =======================================================
   PUT — Recalcular estado de un periodo
======================================================= */
export const recalcularEstadoPeriodo = async (req, res) => {
    try {
        const { id_periodo } = req.params;

        const estado = await PeriodoService.recalcularEstadoPeriodo(id_periodo);

        res.json({
            id_periodo,
            nuevo_estado: estado
        });

    } catch (err) {
        res.status(500).json({ error: err.message });
    }
};
/* =======================================================
   GET — Estado del contribuyente por año
======================================================= */
export const getEstadoContribuyentePorAnio = async (req, res) => {
    try {
        const { id_contribuyente, anio } = req.params;

        const estado = await PeriodoService.getEstadoContribuyentePorAnio(
            id_contribuyente,
            anio
        );

        res.json({ id_contribuyente, anio, estado });

    } catch (err) {
        res.status(500).json({ error: err.message });
    }
};
/* =======================================================
   GET — Periodos de un predio filtrados por año
======================================================= */
export const getPeriodosPorAnio = async (req, res) => {
    try {
        const { id_predio, anio } = req.params;
        const data = await PeriodoService.getPeriodosByPredioAndYear(id_predio, anio);

        res.json(data);
    } catch (err) {
        res.status(500).json({ error: err.message });
    }
};
