// Niveles generales por XP acumulado (decisión 0003).
export const NIVELES = [
  { min: 0, titulo: "Ayudante" },
  { min: 50, titulo: "Ayudante fuerte" },
  { min: 150, titulo: "Súper ayudante" },
  { min: 300, titulo: "Héroe del hogar" },
  { min: 500, titulo: "Leyenda del hogar" },
] as const;

export function nivelDe(xp: number) {
  let i = 0;
  while (i < NIVELES.length - 1 && xp >= NIVELES[i + 1].min) i++;
  const siguiente = NIVELES[i + 1];
  return {
    numero: i + 1,
    titulo: NIVELES[i].titulo,
    xp,
    faltan: siguiente ? siguiente.min - xp : 0,
    progreso: siguiente
      ? Math.round(((xp - NIVELES[i].min) * 100) / (siguiente.min - NIVELES[i].min))
      : 100,
    maximo: !siguiente,
  };
}
