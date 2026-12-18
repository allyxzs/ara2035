<p align="center"><img src="assets/demo.gif" alt="ARA 2035 demo" width="720"></p>

<p align="center"><img src="assets/logo.svg" alt="ARA 2035 logo" width="140"></p>

# ARA 2035 — Planificador de Invernadero Autónomo

**Planifica clima, riego y patrulla robótica del invernadero: demanda de zonas frente a capacidad instalada de agua, luz y pasadas de inspección, con las filas prioritarias primero.**

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md)

![CI](https://github.com/allyxzs/ara2035/actions/workflows/ci.yml/badge.svg)

## Qué hace

Planifica clima, riego y patrulla robótica del invernadero: demanda de zonas frente a capacidad instalada de agua, luz y pasadas de inspección, con las filas prioritarias primero.

Cada elemento lleva `demand`, `capacity` y `urgency` (1–5). El planificador calcula utilización, margen, puntuación de prioridad (urgencia × utilización), estado OK/atención/crítico, totales y una recomendación (ampliar, reequilibrar o monitorear).

- Unique dark premium dashboard: glasshouse crop rows, accent `#34d399`
- Trilingual interface EN (default) / PT / ES with saved preference
- CLI + local JSON API, deterministic offline demo, chart SVG from the code itself

## Interfaz

![ARA 2035](assets/print.png)

## Gráfico generado por el propio código

![chart](assets/grafico.svg)

## Ejecutar localmente

Rust, standard library only.

```bash
./bin/ara2035 demo
./bin/ara2035 plan exemplo/items.json
./bin/ara2035 grafico assets/grafico.svg
./bin/ara2035 serve   # http://127.0.0.1:20350
make check
```

## Demo determinista

```text
$ ./bin/ara2035 demo
ARA 2035 — Autonomous Greenhouse Planner (demo, 2026-12-18)
... utilization, headroom, priority score and status per item (zones) ...
```

## Ejemplo de entrada

Datos ficticios y fijos en [`exemplo/items.json`](exemplo/items.json), totalmente sin conexión.

## API local

| Method | Route | Description |
|---|---|---|
| GET | `/api/health` | `{"ok":true,"agente":"ara2035","porta":20350}` |
| GET | `/api/demo` | deterministic demo summary |
| POST | `/api/plan` | plan from JSON body `{"items":[...]}` |

## Pruebas

```bash
make check
```

Cubre las matemáticas del núcleo, validación, los tres diccionarios de la UI (mismas claves), enlaces de los README y la API local.

## Privacidad

Local primero: escucha solo en `127.0.0.1`, sin red externa, sin CDN, sin telemetría, solo biblioteca estándar, cero dependencias.

## Límites honestos

Solo apoyo a la planificación, basado únicamente en los números que usted proporciona. No lee sensores, no controla equipos ni reemplaza la orientación profesional, de seguridad, ambiental u oficial. Los datos de la demo son ficticios y fijos (2026-12-18).

## Licencia

MIT © 2026 allyxzs
