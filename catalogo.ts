// Catálogo de misiones 3 a 6 años (docs/catalogo-misiones-3-6.md y decisión 0003).
export type Area = "orden" | "limpieza" | "hogar";

export type Mision = {
  id: string;
  titulo: string;
  area: Area;
  pasos: 1 | 2;
  xp: number;
  monedas: number;
};

export const MISIONES: Mision[] = [
  // 3 a 4 años (1 paso): 5 XP y 3 monedas
  { id: "juguetes", titulo: "GUARDÁ LOS JUGUETES", area: "orden", pasos: 1, xp: 5, monedas: 3 },
  { id: "ropa", titulo: "ROPA AL CANASTO", area: "orden", pasos: 1, xp: 5, monedas: 3 },
  { id: "libros", titulo: "ORDENÁ LOS LIBROS", area: "orden", pasos: 1, xp: 5, monedas: 3 },
  { id: "papel", titulo: "PAPEL AL TACHO", area: "limpieza", pasos: 1, xp: 5, monedas: 3 },
  { id: "plato", titulo: "PLATO A LA MESADA", area: "hogar", pasos: 1, xp: 5, monedas: 3 },
  { id: "remera", titulo: "PONERSE LA REMERA SOLO", area: "orden", pasos: 1, xp: 5, monedas: 3 },
  // 4 a 6 años (2 pasos)
  { id: "cama", titulo: "TENDER LA CAMA", area: "orden", pasos: 2, xp: 10, monedas: 5 },
  { id: "mesa", titulo: "PONER LA MESA", area: "hogar", pasos: 2, xp: 10, monedas: 5 },
  { id: "cubiertos", titulo: "GUARDAR CUBIERTOS", area: "hogar", pasos: 2, xp: 5, monedas: 3 },
  { id: "derrame", titulo: "LIMPIAR UN DERRAME", area: "limpieza", pasos: 2, xp: 5, monedas: 3 },
  { id: "plantas", titulo: "REGAR LAS PLANTAS", area: "hogar", pasos: 2, xp: 5, monedas: 3 },
  { id: "mascota", titulo: "DAR DE COMER A LA MASCOTA", area: "hogar", pasos: 2, xp: 10, monedas: 5 },
  { id: "toallas", titulo: "DOBLAR TOALLAS", area: "orden", pasos: 2, xp: 5, monedas: 3 },
  { id: "cesto", titulo: "VACIAR EL CESTO", area: "limpieza", pasos: 2, xp: 5, monedas: 3 },
  { id: "compras", titulo: "AYUDAR CON LAS COMPRAS", area: "hogar", pasos: 2, xp: 5, monedas: 3 },
];
