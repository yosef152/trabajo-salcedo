import {
  getAllContribuyentes,
  getContribuyenteById as serviceGetById,
  getContribuyenteByDNI as serviceGetByDNI,
  buscarContribuyentes as serviceBuscar,
  createContribuyente as serviceCreate,
  updateContribuyente as serviceUpdate,
  deleteContribuyente as serviceDelete,
  getPrediosByContribuyente as servicePredios,
  getDeudaTotal as serviceDeuda,
  calcularDistancia as serviceDistancia,
  getContribuyentesMapa as serviceMapa,
  getEstadoContribuyente as serviceEstado,
} from "../services/contribuyentes.service.js";

/* =======================================================
   Helpers
======================================================= */
function toIntOrNull(v) {
  if (v === undefined || v === null || v === "") return null;
  const n = Number.parseInt(String(v), 10);
  return Number.isFinite(n) ? n : null;
}

function normPoint(row) {
  // tolerante a nombres: lat/lon o latitud/longitud
  const lat =
    row?.lat ?? row?.LAT ?? row?.latitud ?? row?.LATITUD ?? row?.latitude ?? null;
  const lon =
    row?.lon ?? row?.LON ?? row?.longitud ?? row?.LONGITUD ?? row?.lng ?? null;

  return {
    ...row,
    lat: lat != null ? Number(lat) : null,
    lon: lon != null ? Number(lon) : null,
  };
}

/* =======================================================
   GET — Todos los contribuyentes
======================================================= */
export const getContribuyentes = async (req, res) => {
  try {
    const data = await getAllContribuyentes();
    res.json(data);
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
};

/* =======================================================
   GET — Contribuyente por ID
======================================================= */
export const getContribuyenteById = async (req, res) => {
  try {
    const { id } = req.params;

    const data = await serviceGetById(id);
    if (!data) return res.status(404).json({ message: "Contribuyente no encontrado" });

    res.json(data);
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
};

/* =======================================================
   GET — Contribuyente por DNI
======================================================= */
export const getContribuyenteByDNI = async (req, res) => {
  try {
    const { dni } = req.params;

    const data = await serviceGetByDNI(dni);
    if (!data) return res.status(404).json({ message: "Contribuyente no encontrado" });

    res.json(data);
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
};

/* =======================================================
   GET — Búsqueda avanzada
======================================================= */
export const buscarContribuyentes = async (req, res) => {
  try {
    const { q } = req.query;

    if (!q) return res.status(400).json({ error: "Debe enviar parámetro ?q=" });

    const results = await serviceBuscar(q);
    res.json(results);
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
};

/* =======================================================
   POST — Crear contribuyente
======================================================= */
export const createContribuyente = async (req, res) => {
  try {
    const nuevo = await serviceCreate(req.body);
    res.status(201).json(nuevo);
  } catch (err) {
    // si tu service lanza errores de validación, esto evita 500 feo
    res.status(400).json({ error: err.message });
  }
};

/* =======================================================
   PUT — Actualizar contribuyente
======================================================= */
export const updateContribuyente = async (req, res) => {
  try {
    const { id } = req.params;

    const actualizado = await serviceUpdate(id, req.body);
    if (!actualizado) return res.status(404).json({ message: "Contribuyente no encontrado" });

    res.json(actualizado);
  } catch (err) {
    res.status(400).json({ error: err.message });
  }
};

/* =======================================================
   DELETE — Eliminar contribuyente
======================================================= */
export const deleteContribuyente = async (req, res) => {
  try {
    const { id } = req.params;

    const eliminado = await serviceDelete(id);
    if (!eliminado) return res.status(404).json({ message: "Contribuyente no encontrado" });

    res.json({ message: "Contribuyente eliminado correctamente" });
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
};

/* =======================================================
   GET — Predios de un contribuyente
======================================================= */
export const getPrediosContribuyente = async (req, res) => {
  try {
    const { id } = req.params;
    const predios = await servicePredios(id);
    res.json(predios);
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
};

/* =======================================================
   GET — Deuda total del contribuyente
======================================================= */
export const getDeudaContribuyente = async (req, res) => {
  try {
    const { id } = req.params;

    const deuda = await serviceDeuda(id);

    res.json({
      id_contribuyente: id,
      deuda_total: deuda,
    });
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
};

/* =======================================================
   GET — Distancia entre dos contribuyentes por DNI
======================================================= */
export const distanciaEntreContribuyentes = async (req, res) => {
  try {
    const { dni1, dni2 } = req.params;

    const distancia = await serviceDistancia(dni1, dni2);

    res.json({
      desde: dni1,
      hasta: dni2,
      distancia_metros: distancia,
    });
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
};

/* =======================================================
   GET — Lista geográfica para el mapa
   FIX:
   - Normaliza lat/lon
   - Asegura "estado" SIEMPRE (para que salga PENDIENTE naranja)
   - Soporta ?anio= (filtro futuro)
======================================================= */
export const getContribuyentesMapa = async (req, res) => {
  try {
    const anio = toIntOrNull(req.query.anio); // null si no viene o es inválido

    // tu serviceMapa puede o no devolver estado, por eso hacemos fallback seguro
    const raw = await serviceMapa(anio);

    const list = Array.isArray(raw) ? raw.map(normPoint) : [];

    // ✅ Asegurar estado (sin esto, tu mapa puede quedar solo rojo/verde/azul)
    // Nota: si tu serviceMapa YA devuelve estado correcto, esto solo lo reafirma.
    const withEstado = await Promise.all(
      list.map(async (c) => {
        const id = c?.id ?? c?.id_contribuyente;
        if (!id) return c;

        let estado = c?.estado ?? c?.ESTADO ?? null;

        // si no vino, o vino raro, recalculamos
        if (!estado) {
          try {
            estado = await serviceEstado(id, anio);
          } catch {
            estado = null;
          }
        }

        return {
          ...c,
          id_contribuyente: c.id_contribuyente ?? id,
          id: c.id ?? id, // para tu mapa.js que usa id o id_contribuyente
          estado: estado ? String(estado).toUpperCase() : null,
        };
      })
    );

    res.json(withEstado);
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
};

/* =======================================================
   GET — Estado real del contribuyente (PAGADO/PENDIENTE/MOROSO)
======================================================= */
export const getEstadoContribuyente = async (req, res) => {
  try {
    const { id } = req.params;
    const anio = toIntOrNull(req.query.anio);

    const estado = await serviceEstado(id, anio);

    res.json({
      id_contribuyente: id,
      estado: estado ? String(estado).toUpperCase() : null,
    });
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
};
