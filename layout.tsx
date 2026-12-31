import type { Metadata } from "next";
import "./globals.css";

export const metadata: Metadata = {
  title: "Misión Hogar",
  description: "Tareas del hogar como misiones familiares.",
};

export default function RootLayout({ children }: { children: React.ReactNode }) {
  return (
    <html lang="es">
      <body>{children}</body>
    </html>
  );
}
