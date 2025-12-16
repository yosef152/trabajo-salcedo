import express from "express";
import cors from "cors";
import router from "./router.js";
import pool from "./db/connection.js";
import { inicializarGeo } from "./services/geo.service.js";

const app = express();

// ======================================================
//  CORS — PERMITIR PETICIONES DESDE EL FRONTEND (8080)
// ======================================================
app.use(cors({
    origin: "http://localhost:8080",
    methods: ["GET", "POST", "PUT", "DELETE"],
    allowedHeaders: ["Content-Type", "Authorization"],
    credentials: true
}));

// Necesario para recibir JSON
app.use(express.json());

// Rutas API
app.use("/api", router);

// ======================================================
//  FUNCIÓN PARA ESPERAR A POSTGRES
// ======================================================
async function esperarPostgres() {
    let conectado = false;

    console.log(" Esperando que PostgreSQL esté listo...");

    while (!conectado) {
        try {
            await pool.query("SELECT 1");
            conectado = true;
            console.log("✅ PostgreSQL está listo.");
        } catch (e) {
            console.log("❌ PostgreSQL aún no está listo, reintentando en 2s...");
            await new Promise(res => setTimeout(res, 2000));
        }
    }
}

// ======================================================
// INICIAR SERVIDOR
// ======================================================
app.listen(3000, async () => {
    console.log("Servidor backend en http://localhost:3000");

    // 1) Esperar DB lista
    await esperarPostgres();

    // 2) Ahora sí inicializar KD-Tree
    try {
        console.log("🌍 Inicializando sistema geoespacial…");
        await inicializarGeo();
        console.log("🌳 KD-Tree construido correctamente.");
    } catch (error) {
        console.error("❌ Error al inicializar KD-Tree:", error.message);
    }
});
