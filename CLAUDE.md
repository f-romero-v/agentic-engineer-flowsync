# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Estructura del repo

Monorepo sin workspaces ni scripts raíz: `backend/` (AdonisJS 7 + Lucid + SQLite) y `frontend/` (React 19 + Vite 8). Cada uno tiene su propio `package.json`, `node_modules` y `package-lock.json`; hay que ejecutar los comandos desde dentro de cada carpeta. El `package-lock.json` de la raíz está vacío y no se usa.

## Comandos

### Backend (desde `backend/`)

- `npm run dev` — servidor con HMR (`node ace serve --hmr`). Puerto y host en `.env` (`PORT=3333`, `HOST=localhost`).
- `npm run build` — compila a `build/` (`node ace build`). `npm start` ejecuta `node bin/server.js` según `package.json`; ese fichero solo existe como `bin/server.ts` en el fuente, así que no es el artefacto compilado.
- `npm test` — ejecuta Japa (`node ace test`).
- Un solo test o fichero: `node ace test --files=<patrón>`, `--tests=<título>`, `--groups=<grupo>`, `--tags=<tag>`. Añade `--watch` para re-ejecutar al guardar.
- `npm run lint` (ESLint con `@adonisjs/eslint-config`), `npm run typecheck` (`tsc --noEmit`), `npm run format` (Prettier).
- Migraciones: `node ace migration:run` (también regenera `database/schema.ts`; no editar ese fichero a mano).

### Frontend (desde `frontend/`)

- `npm run dev` — Vite en local.
- `npm run build` — `tsc -b && vite build`. El typecheck va incluido aquí; no hay script aparte.
- `npm run lint` — oxlint (config en `frontend/.oxlintrc.json`, reglas de hooks y export de componentes).
- `npm run preview` — sirve el `dist/` generado.

Estado actual: no hay ficheros de test en el backend más allá de `tests/bootstrap.ts` (la configuración de Japa), así que `npm test` no tiene casos todavía. El frontend sigue siendo la plantilla de Vite y no llama al backend.

## Convenciones
### Formularios que llaman a la API
- Antes de diseñar un formulario que envía datos al backend, lee el validador del endpoint en `backend/app/validators/` y aplica en la pantalla todas sus reglas: campos obligatorios, confirmaciones y longitudes.
### Al terminar una tarea
- Cierra la respuesta con una tabla de tres columnas: archivo, qué cambia y cómo lo has comprobado.
### Convenciones de imports
Los alias `#controllers/*`, `#models/*`, `#validators/*`, `#transformers/*`, `#start/*`, `#config/*`, etc. están definidos en `backend/package.json` (`imports`). Usarlos en vez de rutas relativas en el código nuevo (`bin/test.ts` y `tests/bootstrap.ts` todavía tienen algún import relativo). Los imports con alias van sin extensión (`#models/user`), porque el mapa `imports` ya añade el `.js`; el import relativo de `bin/test.ts` lleva `.js` aunque el fuente sea `.ts`.

## Notas

- Los comentarios del código y los mensajes de commit están en español o inglés según el fichero; mantener el estilo del fichero que se toca.
- Con `hotHook` configurado, los cambios en controladores y middleware se recargan en caliente sin reiniciar `dev`.
