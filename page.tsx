"use client";

import { useState } from "react";
import { MISIONES } from "../lib/catalogo";
import { nivelDe } from "../lib/niveles";

// Versión inicial: el estado vive en la pantalla (se pierde al recargar).
// Falta conectar a Supabase: tablas de misiones y progreso, y la confirmación del adulto.
export default function Inicio() {
  const [esperando, setEsperando] = useState<string[]>([]);
  const [confirmadas, setConfirmadas] = useState<string[]>([]);

  const xp = confirmadas.reduce(
    (total, id) => total + (MISIONES.find((m) => m.id === id)?.xp ?? 0),
    0,
  );
  const monedas = confirmadas.reduce(
    (total, id) => total + (MISIONES.find((m) => m.id === id)?.monedas ?? 0),
    0,
  );
  const nivel = nivelDe(xp);

  // Misiones del día: las tres primeras de 1 paso (máximo 3 activas por día).
  const delDia = MISIONES.filter((m) => m.pasos === 1).slice(0, 3);

  return (
    <main style={{ maxWidth: 393, margin: "0 auto", padding: 16, display: "flex", flexDirection: "column", gap: 12 }}>
      <header style={{ display: "flex", justifyContent: "space-between", alignItems: "center" }}>
        <h1 style={{ margin: 0, fontSize: 24, color: "#1d3557" }}>TOMI</h1>
        <span style={{ background: "#ffb703", borderRadius: 999, padding: "8px 14px", fontWeight: 700 }}>
          {monedas} monedas
        </span>
      </header>

      <p style={{ margin: 0, fontWeight: 700 }}>
        NIVEL {nivel.numero} · {nivel.titulo.toUpperCase()}
        {nivel.maximo ? "" : ` · faltan ${nivel.faltan} XP`}
      </p>
      <div role="img" aria-label={`Progreso de nivel: ${nivel.progreso} por ciento`} style={{ height: 18, border: "3px solid #1d3557", borderRadius: 999, background: "#fff", overflow: "hidden" }}>
        <div style={{ height: "100%", width: `${nivel.progreso}%`, background: "#2a9d8f" }} />
      </div>

      {delDia.map((m) => {
        const hecha = confirmadas.includes(m.id);
        const espera = esperando.includes(m.id);
        return (
          <section key={m.id} style={{ background: "#fff", border: "3px solid #1d3557", borderRadius: 20, padding: 12, display: "flex", justifyContent: "space-between", alignItems: "center", gap: 8 }}>
            <div>
              <p style={{ margin: 0, fontSize: 20, fontWeight: 700 }}>{m.titulo}</p>
              <p style={{ margin: "4px 0 0", fontSize: 16 }}>{m.xp} XP · {m.monedas} monedas</p>
            </div>
            {hecha ? (
              <p role="status" style={{ margin: 0, fontWeight: 700, color: "#2a9d8f" }}>¡BIEN!</p>
            ) : espera ? (
              <p role="status" style={{ margin: 0, fontWeight: 700 }}>ESPERÁ</p>
            ) : (
              <button
                onClick={() => setEsperando([...esperando, m.id])}
                aria-label={`Ya lo hice: ${m.titulo}`}
                style={{ minWidth: 96, minHeight: 84, border: "none", borderRadius: 18, background: "#c1121f", color: "#fff", fontWeight: 700, fontSize: 20, cursor: "pointer" }}
              >
                HECHO
              </button>
            )}
          </section>
        );
      })}

      {/* La confirmación la hace el adulto desde su panel (todavía no construido). El chico no confirma nada. */}
    </main>
  );
}
