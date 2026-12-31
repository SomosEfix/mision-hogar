// Medallas por XP acumulado en cada área (propuesta aprobada en la decisión 0004).
import type { Area } from "./catalogo";

export const MEDALLAS: Record<Area, { min: number; titulo: string }[]> = {
  orden: [
    { min: 50, titulo: "Asistente de orden" },
    { min: 150, titulo: "Experto en orden" },
    { min: 300, titulo: "Súper ordenador" },
  ],
  limpieza: [
    { min: 50, titulo: "Asistente de limpieza" },
    { min: 150, titulo: "Asistente de barrido" },
    { min: 300, titulo: "Súper barredor" },
  ],
  hogar: [
    { min: 50, titulo: "Asistente del hogar" },
    { min: 150, titulo: "Experto del hogar" },
    { min: 300, titulo: "Súper asistente del hogar" },
  ],
};

// Devuelve el título más alto alcanzado en cada área (o null si todavía no tiene).
export function medallasDe(xpPorArea: Record<Area, number>) {
  return (Object.keys(MEDALLAS) as Area[]).map((area) => {
    const alcanzadas = MEDALLAS[area].filter((m) => xpPorArea[area] >= m.min);
    const ultima = alcanzadas[alcanzadas.length - 1];
    return { area, titulo: ultima ? ultima.titulo : null };
  });
}
