import pool from "../db/connection.js";
import { KDTree } from "../utils/kdtree.js";
import { haversineMeters } from "../utils/geoMath.js";

let kdTree = null;
let allPoints = [];

/* ======================================================
    CARGAR PUNTOS + CONSTRUIR KD-TREE
====================================================== */
export async function inicializarGeo() {
    const query = `
        SELECT 
            id_contribuyente,
            ST_X(geom_geom) AS lon,
            ST_Y(geom_geom) AS lat
        FROM contribuyente;
    `;

    const result = await pool.query(query);

    allPoints = result.rows.map(r => ({
        id: r.id_contribuyente,
        coords: [parseFloat(r.lon), parseFloat(r.lat)],
        lat: parseFloat(r.lat),
        lon: parseFloat(r.lon)
    }));

    kdTree = new KDTree(allPoints);

    console.log(`KD-Tree construido con ${allPoints.length} puntos`);
}

/* ======================================================
   -- ACTUALIZAR KD-TREE TRAS CREAR/EDITAR CONTRIBUYENTE
====================================================== */
export async function refrescarGeo() {
    await inicializarGeo();
    console.log(" KD-Tree actualizado.");
}

/* ======================================================
   -- OBTENER PUNTO (lat/lon) POR DNI
====================================================== */
async function getPointByDNI(dni) {
    const query = `
        SELECT 
            id_contribuyente,
            ST_X(geom_geom) AS lon,
            ST_Y(geom_geom) AS lat
        FROM contribuyente
        WHERE dni = $1
    `;

    const result = await pool.query(query, [dni]);

    if (result.rows.length === 0) return null;

    const r = result.rows[0];

    return {
        id: r.id_contribuyente,
        coords: [parseFloat(r.lon), parseFloat(r.lat)],
        lat: parseFloat(r.lat),
        lon: parseFloat(r.lon)
    };
}

/* ======================================================
    1. DISTANCIA ENTRE CONTRIBUYENTES (por ID)
====================================================== */
export async function distancia(id1, id2) {
    const p1 = allPoints.find(p => p.id == id1);
    const p2 = allPoints.find(p => p.id == id2);

    if (!p1 || !p2)
        return { error: "Uno de los IDs no existe" };

    const d = haversineMeters(p1.lat, p1.lon, p2.lat, p2.lon);

    return {
        distancia_m: d,
        p1,
        p2
    };
}

/* ======================================================
    1B. DISTANCIA ENTRE CONTRIBUYENTES (por DNI)
====================================================== */
export async function distanciaPorDni(dni1, dni2) {
    const p1 = await getPointByDNI(dni1);
    const p2 = await getPointByDNI(dni2);

    if (!p1 || !p2)
        return { error: "Uno de los DNIs no existe" };

    const d = haversineMeters(p1.lat, p1.lon, p2.lat, p2.lon);

    return {
        distancia_m: d,
        p1,
        p2
    };
}

/* ======================================================
    2. k-VECINOS MÁS PRÓXIMOS (KNN)
====================================================== */
export async function kVecinos(id, k = 10) {
    const ref = allPoints.find(p => p.id == id);
    if (!ref) return { error: "ID no encontrado" };

    const raw = kdTree.kNearest(ref, k + 1); // +1 incluye el mismo punto

    const vecinos = raw
        .filter(n => n.point.id != id)
        .slice(0, k)
        .map(n => ({
            id: n.point.id,
            lat: n.point.lat,
            lon: n.point.lon,
            dist_m: haversineMeters(
                ref.lat, ref.lon,
                n.point.lat, n.point.lon
            )
        }));

    return { referencia: ref, vecinos };
}

/* ======================================================
   3. VECINOS EN RADIO (m)
====================================================== */
export async function vecinosRadio(id, radioMetros) {
    const ref = allPoints.find(p => p.id == id);
    if (!ref) return { error: "ID no encontrado" };

    // radio para KD-Tree debe ser en "grados aprox" → usamos km
    const raw = kdTree.radiusSearch(ref, radioMetros / 1000);

    const vecinos = raw
        .map(r => {
            const d = haversineMeters(ref.lat, ref.lon, r.point.lat, r.point.lon);
            return {
                id: r.point.id,
                lat: r.point.lat,
                lon: r.point.lon,
                dist_m: d
            };
        })
        .filter(v => v.dist_m <= radioMetros)
        .sort((a, b) => a.dist_m - b.dist_m);

    return { referencia: ref, vecinos };
}
