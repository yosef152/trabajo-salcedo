import express from "express";
const router = express.Router();

/* ============================================================
   IMPORTAR CONTROLADORES
============================================================ */

/* ---------- CONTRIBUYENTES ---------- */
import {
    getContribuyentes,
    getContribuyenteById,
    getContribuyenteByDNI,
    buscarContribuyentes,
    createContribuyente,
    updateContribuyente,
    deleteContribuyente,
    getPrediosContribuyente,
    getDeudaContribuyente,
    getContribuyentesMapa
} from "./controllers/contribuyentes.js";

/* ---------- PREDIOS ---------- */
import {
    getPredios,
    getPredioById,
    createPredio,
    updatePredio,
    deletePredio,
    getPeriodosPredio,
    createPeriodoAutomatico,
    getDeudaPredio,
    getCuotasPendientesPredio,
    getHistorialPredio,
    getPeriodosPredioPorAnio,
    getEstadoPredioAnio
} from "./controllers/predios.js";

/* ---------- PERIODOS ---------- */
import {
    getPeriodos,
    getPeriodoById,
    createPeriodo,
    updatePeriodo,
    deletePeriodo,
    recalcularEstadoPeriodo
} from "./controllers/periodoPago.js";

/* ---------- CUOTAS ---------- */
import {
    getCuotas,
    getCuotaById,
    createCuota,
    updateCuota,
    deleteCuota,
    pagarCuota,
    historialPagosContribuyente,
    getCuotasContribuyente,
    getEstadoContribuyente,
    getCuotasVencidas,
    resumenAnual
} from "./controllers/cuotas.js";

/* ---------- DASHBOARD ---------- */
import {
    dashboardResumen,
    dashboardRecaudacionMensual,
    dashboardDeudaPorAnio,
    dashboardTopPredios,
    dashboardTopContribuyentes,
    dashboardTopMorosos,
    dashboardCuotasVencidas,
    dashboardCuotasPorVencer,
    dashboardResumenEstados
} from "./controllers/dashboard.js";

/* ---------- GEO ---------- */
import {
    getDistancia,
    getDistanciaPorDNI,
    getKVecinos,
    getVecinosRadio
} from "./controllers/geo.controller.js";


/* ============================================================
   DASHBOARD
============================================================ */
router.get("/dashboard", dashboardResumen);
router.get("/dashboard/recaudacion/:anio", dashboardRecaudacionMensual);
router.get("/dashboard/deuda-anual", dashboardDeudaPorAnio);
router.get("/dashboard/top-predios", dashboardTopPredios);
router.get("/dashboard/top-contribuyentes", dashboardTopContribuyentes);
router.get("/dashboard/top-morosos", dashboardTopMorosos);
router.get("/dashboard/cuotas-vencidas", dashboardCuotasVencidas);
router.get("/dashboard/cuotas-por-vencer", dashboardCuotasPorVencer);

router.get("/dashboard/estados", dashboardResumenEstados);
/* ============================================================
   GEO
============================================================ */
router.get("/geo/distancia/:id1/:id2", getDistancia);
router.get("/geo/distancia-dni/:dni1/:dni2", getDistanciaPorDNI);
router.get("/geo/kvecinos/:id/:k", getKVecinos);
router.get("/geo/radio/:id/:r", getVecinosRadio);


/* ============================================================
   MAPA
============================================================ */
router.get("/contribuyentes/map", getContribuyentesMapa);


/* ============================================================
   CONTRIBUYENTES
============================================================ */
router.get("/contribuyentes", getContribuyentes);
router.get("/contribuyentes/buscar", buscarContribuyentes);
router.get("/contribuyentes/dni/:dni", getContribuyenteByDNI);
router.get("/contribuyentes/:id", getContribuyenteById);

router.post("/contribuyentes", createContribuyente);
router.put("/contribuyentes/:id", updateContribuyente);
router.delete("/contribuyentes/:id", deleteContribuyente);

router.get("/contribuyentes/:id/predios", getPrediosContribuyente);
router.get("/contribuyentes/:id/deuda", getDeudaContribuyente);
router.get("/contribuyentes/:id/historial", historialPagosContribuyente);

// Estado real con año opcional
router.get("/contribuyentes/:id/estado", getEstadoContribuyente);


/* ============================================================
   PREDIOS
============================================================ */
router.get("/predios", getPredios);
router.get("/predios/:id", getPredioById);

router.post("/predios", createPredio);
router.put("/predios/:id", updatePredio);
router.delete("/predios/:id", deletePredio);

router.get("/predios/:id/periodos", getPeriodosPredio);
router.post("/predios/:id/periodos-auto", createPeriodoAutomatico);
router.get("/predios/:id/deuda", getDeudaPredio);
router.get("/predios/:id/cuotas-pendientes", getCuotasPendientesPredio);
router.get("/predios/:id/historial", getHistorialPredio);

router.get("/predios/:id/periodos/anio/:anio", getPeriodosPredioPorAnio);
router.get("/predios/:id/estado/:anio", getEstadoPredioAnio);


/* ============================================================
   PERIODOS
============================================================ */
router.get("/periodos", getPeriodos);
router.get("/periodos/:id", getPeriodoById);
router.post("/periodos", createPeriodo);
router.put("/periodos/:id", updatePeriodo);
router.delete("/periodos/:id", deletePeriodo);

// Recalcular estado del periodo
router.put("/periodos/:id/recalcular", recalcularEstadoPeriodo);


/* ============================================================
   CUOTAS
============================================================ */
router.get("/cuotas", getCuotas);
router.get("/cuotas/:id", getCuotaById);
router.post("/cuotas", createCuota);
router.put("/cuotas/:id", updateCuota);
router.delete("/cuotas/:id", deleteCuota);

router.post("/cuotas/:id/pagar", pagarCuota);

// Nuevos endpoints correctos:
router.get("/cuotas/contribuyente/:id", getCuotasContribuyente);
router.get("/cuotas/contribuyente/:id/estado", getEstadoContribuyente);
router.get("/cuotas/contribuyente/:id/resumen", resumenAnual);
router.get("/cuotas/contribuyente/:id/vencidas", getCuotasVencidas);




import {
  reportesList,
  reportesAnios,
  reportesData,
  reportesCSV,
  reportesPDF
} from "./controllers/reportes.controller.js";

router.get("/reportes", reportesList);
router.get("/reportes/anios", reportesAnios);
router.get("/reportes/:key/data", reportesData);
router.get("/reportes/:key/csv", reportesCSV);
router.get("/reportes/:key/pdf", reportesPDF);





export default router;
