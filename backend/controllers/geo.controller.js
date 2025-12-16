import {
    distancia,
    distanciaPorDni,
    kVecinos,
    vecinosRadio
} from "../services/geo.service.js";

/* ============================================================
    DISTANCIA ENTRE DOS CONTRIBUYENTES (por ID real)
============================================================ */
export const getDistancia = async (req, res) => {
    try {
        const { id1, id2 } = req.params;

        const data = await distancia(id1, id2);

        if (data.error) {
            return res.status(404).json({ error: data.error });
        }

        res.json(data);

    } catch (err) {
        res.status(500).json({ error: err.message });
    }
};

/* ============================================================
    DISTANCIA ENTRE DOS CONTRIBUYENTES (por DNI)
============================================================ */
export const getDistanciaPorDNI = async (req, res) => {
    try {
        const { dni1, dni2 } = req.params;

        const data = await distanciaPorDni(dni1, dni2);

        if (data.error) {
            return res.status(404).json({ error: data.error });
        }

        res.json(data);

    } catch (err) {
        res.status(500).json({ error: err.message });
    }
};

/* ============================================================
    K-VECINOS MÁS CERCANOS (KNN)
============================================================ */
export const getKVecinos = async (req, res) => {
    try {
        const { id, k } = req.params;

        const data = await kVecinos(id, parseInt(k));

        if (data.error) {
            return res.status(404).json({ error: data.error });
        }

        res.json(data);

    } catch (err) {
        res.status(500).json({ error: err.message });
    }
};

/* ============================================================
    VECINOS POR RADIO (metros)
============================================================ */
export const getVecinosRadio = async (req, res) => {
    try {
        const { id, r } = req.params;

        const data = await vecinosRadio(id, parseFloat(r));

        if (data.error) {
            return res.status(404).json({ error: data.error });
        }

        res.json(data);

    } catch (err) {
        res.status(500).json({ error: err.message });
    }
};
