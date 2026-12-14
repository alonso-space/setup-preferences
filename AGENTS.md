# AGENTS.md

## Qué es este repo
Colección personal de scripts, configuraciones y guías para preparar mis equipos.
No es un producto, app ni librería: no hay build, releases ni arquitectura común.

## Estructura
- Una carpeta por plataforma: `mint/` (en el futuro `windows/`, `android/`, etc.).
- Cada carpeta es independiente y tiene su propio `README.md`.
- No crear carpetas de plataformas que aún no tienen contenido.

## Cómo trabajar
- Cambios pequeños y directos; no convertirlo en un proyecto con frameworks ni dependencias.
- Nombres en inglés y comentarios en español, solo los necesarios.
- Sin líneas en blanco dentro de un bloque, solo entre bloques.
- Respetar el shell y las herramientas propias de cada plataforma.

## Seguridad
- El repo es público: nada de contraseñas, tokens, IPs reales, rutas personales ni configuraciones exportadas sin revisar.
- Todo script que borre datos o toque el arranque o el disco debe pedir confirmación.
- No ejecutar los scripts para probarlos en el equipo principal; revisar con `shellcheck` (los de Bash) y probar en una máquina virtual.
