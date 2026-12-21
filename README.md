# Container Gardening Care Coach · ARA 3479

![demo](assets/demo.gif)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md)

<img src="assets/logo.svg" width="84" align="right" alt="logo">

**Plans a gentle care routine for containers: sessions, minutes per plant and review time.** Crystal, local-first, trilingual (EN/PT/ES).

## What it does

Plans a gentle care routine for containers: sessions, minutes per plant and review time. The demo is offline and deterministic: same input, same output, every time.

- Short, frequent care beats a monthly rescue mission.
- Minutes per plant shows where your time really goes.
- Notes are part of care: what bloomed, what wilted, what you changed.
- End each session choosing the next small job.

![Screenshot](assets/print.png)

## Run it

You need [Crystal](https://crystal-lang.org/install/) 1.10+ (no shards, stdlib only).

```sh
make demo     # deterministic demo
make serve    # web UI + API
make check    # format, specs, demo, chart diff, build
```

Then open <http://127.0.0.1:34790> — EN by default, PT/ES in the selector (preference saved).

## Real example (deterministic demo)

Inputs (see `exemplo/entrada.json`):

- **Care sessions per week** = `3.0`
- **Minutes per session** = `15.0`
- **Plants to care for** = `16.0`
- **Review / notes share (%)** = `20.0`

Outputs:

- **Care hours per week**: `0.75`
- **Minutes per plant per week**: `2.81`
- **Review minutes per week**: `9.0`
- **4-week sessions goal**: `12.0`

```console
$ ./bin/ara3479 demo
Container Gardening Care Coach
{"agent": "ara3479", "name": "Container Gardening Care Coach", "inputs": [3.0, 15.0, 16.0, 20.0], "result": [0.75, 2.81, 9.0, 12.0]}
$ ./bin/ara3479 calculate 3.0 15.0 16.0 20.0 3
```

![Headline figure by variant](assets/grafico.svg)

## API

| Route | Description |
|---|---|
| `GET /` | Trilingual web UI |
| `GET /api/health` | `{"ok":true,"agent":"ara3479","port":34790}` |
| `GET /api/demo` | Deterministic demo as JSON |
| `POST /api/calculate` | `{"a":..,"b":..,"c":..,"d":..,"variant":1}` → result JSON |

## Architecture

Single Crystal program: pure calculation core, CLI, and a stdlib `HTTP::Server` bound to `127.0.0.1` only. The trilingual page (EN default, PT, ES, preference saved in `localStorage`) is embedded in the binary; the same formula runs in the browser, the CLI and `POST /api/calculate`, and specs pin all three to the same numbers.

## Privacy

Local-first and private: no account, no cloud, no telemetry, no external requests. Your numbers never leave this machine.

## Honest limits

Planning aid, not professional agronomy: spacing, water and dates are starting estimates for a home garden. Soil, climate, cultivar and pests change everything - observe your plants, follow the seed packet and local guidance, and adjust. Nothing here replaces an agronomist for commercial growing.

## Tests

`make check` runs `crystal tool format --check`, `crystal spec` (core math, variant factor, validation, trilingual page, linked READMEs, deterministic chart), the demo, a chart diff and a clean build.

## License

MIT © 2026 allyxzs. Part of the ARA family (34xx · Garden, Plants & Cultivation).
