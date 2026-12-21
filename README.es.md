# Cultivo en macetas · Guía de cuidados · ARA 3479

![demo](assets/demo.gif)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md)

<img src="assets/logo.svg" width="84" align="right" alt="logo">

**Planifica una rutina leve de cuidados de macetas y recipientes: sesiones, minutos por planta y repaso.** Crystal, local-first, trilingual (EN/PT/ES).

## Qué hace

Planifica una rutina leve de cuidados de macetas y recipientes: sesiones, minutos por planta y repaso. La demo es offline y determinista: misma entrada, misma salida, siempre.

- El cuidado corto y frecuente vence a la misión de rescate mensual.
- Los minutos por planta muestran adónde va tu tiempo de verdad.
- Las notas son parte del cuidado: qué floreció, qué se marchitó, qué cambiaste.
- Termina cada sesión eligiendo la próxima tarea pequeña.

![Captura de la interfaz](assets/print.png)

## Cómo ejecutarlo

Necesitas [Crystal](https://crystal-lang.org/install/) 1.10+ (sin shards, solo stdlib).

```sh
make demo     # deterministic demo
make serve    # web UI + API
make check    # format, specs, demo, chart diff, build
```

Luego abre <http://127.0.0.1:34790> — EN by default, PT/ES in the selector (preference saved).

## Ejemplo real (demo determinista)

Entradas (see `exemplo/entrada.json`):

- **Sesiones de cuidado por semana** = `3.0`
- **Minutos por sesión** = `15.0`
- **Plantas para cuidar** = `16.0`
- **Parte de repaso/notas (%)** = `20.0`

Salidas:

- **Horas de cuidado por semana**: `0.75`
- **Minutos por planta por semana**: `2.81`
- **Minutos de repaso por semana**: `9.0`
- **Meta de sesiones en 4 semanas**: `12.0`

```console
$ ./bin/ara3479 demo
Container Gardening Care Coach
{"agent": "ara3479", "name": "Container Gardening Care Coach", "inputs": [3.0, 15.0, 16.0, 20.0], "result": [0.75, 2.81, 9.0, 12.0]}
$ ./bin/ara3479 calculate 3.0 15.0 16.0 20.0 3
```

![Cifra principal por variante](assets/grafico.svg)

## API

| Route | Description |
|---|---|
| `GET /` | Trilingual web UI |
| `GET /api/health` | `{"ok":true,"agent":"ara3479","port":34790}` |
| `GET /api/demo` | Deterministic demo as JSON |
| `POST /api/calculate` | `{"a":..,"b":..,"c":..,"d":..,"variant":1}` → result JSON |

## Arquitectura

Programa Crystal único: núcleo de cálculo puro, CLI y `HTTP::Server` de la stdlib solo en `127.0.0.1`. La página trilingüe (EN por defecto, PT, ES, preferencia guardada en `localStorage`) va incrustada en el binario; la misma fórmula corre en el navegador, la CLI y `POST /api/calculate`, y las specs fijan los tres a los mismos números.

## Privacidad

Local y privado: sin cuenta, sin nube, sin telemetría, sin peticiones externas. Tus números nunca salen de esta máquina.

## Límites honestos

Ayuda de planificación, no recomendación agronómica profesional: espaciado, agua y fechas son estimaciones iniciales para un jardín casero. Suelo, clima, cultivar y plagas lo cambian todo: observa tus plantas, sigue el sobre de semillas y la guía local, y ajusta. Nada aquí sustituye a un agrónomo para cultivo comercial.

## Pruebas

`make check` corre `crystal tool format --check`, `crystal spec` (matemática del núcleo, variante, validación, página trilingüe, READMEs enlazados, gráfico determinista), la demo, diff del gráfico y build limpio.

## Licencia

MIT © 2026 allyxzs. Part of the ARA family (34xx · Garden, Plants & Cultivation).
