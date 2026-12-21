# Cultivo em vasos · Guia de cuidados · ARA 3479

![demo](assets/demo.gif)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md)

<img src="assets/logo.svg" width="84" align="right" alt="logo">

**Planeja uma rotina leve de cuidados com vasos e recipientes: sessões, minutos por planta e revisão.** Crystal, local-first, trilingual (EN/PT/ES).

## O que faz

Planeja uma rotina leve de cuidados com vasos e recipientes: sessões, minutos por planta e revisão. A demo é offline e determinística: mesma entrada, mesma saída, sempre.

- Cuidado curto e frequente vence a missão de resgate mensal.
- Minutos por planta mostram para onde seu tempo vai de verdade.
- Notas são parte do cuidado: o que floriu, murchou e você mudou.
- Termine cada sessão escolhendo a próxima tarefa pequena.

![Print da interface](assets/print.png)

## Como rodar

Você precisa do [Crystal](https://crystal-lang.org/install/) 1.10+ (sem shards, só stdlib).

```sh
make demo     # deterministic demo
make serve    # web UI + API
make check    # format, specs, demo, chart diff, build
```

Depois abra <http://127.0.0.1:34790> — EN by default, PT/ES in the selector (preference saved).

## Exemplo real (demo determinística)

Entradas (see `exemplo/entrada.json`):

- **Sessões de cuidado por semana** = `3.0`
- **Minutos por sessão** = `15.0`
- **Plantas para cuidar** = `16.0`
- **Parcela de revisão/notas (%)** = `20.0`

Saídas:

- **Horas de cuidado por semana**: `0.75`
- **Minutos por planta por semana**: `2.81`
- **Minutos de revisão por semana**: `9.0`
- **Meta de sessões em 4 semanas**: `12.0`

```console
$ ./bin/ara3479 demo
Container Gardening Care Coach
{"agent": "ara3479", "name": "Container Gardening Care Coach", "inputs": [3.0, 15.0, 16.0, 20.0], "result": [0.75, 2.81, 9.0, 12.0]}
$ ./bin/ara3479 calculate 3.0 15.0 16.0 20.0 3
```

![Figura principal por variante](assets/grafico.svg)

## API

| Route | Description |
|---|---|
| `GET /` | Trilingual web UI |
| `GET /api/health` | `{"ok":true,"agent":"ara3479","port":34790}` |
| `GET /api/demo` | Deterministic demo as JSON |
| `POST /api/calculate` | `{"a":..,"b":..,"c":..,"d":..,"variant":1}` → result JSON |

## Arquitetura

Programa Crystal único: núcleo de cálculo puro, CLI e `HTTP::Server` da stdlib só em `127.0.0.1`. A página trilíngue (EN padrão, PT, ES, preferência salva em `localStorage`) vai embutida no binário; a mesma fórmula roda no navegador, na CLI e no `POST /api/calculate`, e os specs prendem os três aos mesmos números.

## Privacidade

Local e privado: sem conta, sem nuvem, sem telemetria, sem requisições externas. Seus números nunca saem desta máquina.

## Limites honestos

Auxílio de planejamento, não recomendação agronômica profissional: espaçamento, água e datas são estimativas iniciais para jardim caseiro. Solo, clima, cultivar e pragas mudam tudo - observe suas plantas, siga o envelope de sementes e a orientação local, e ajuste. Nada aqui substitui um agrônomo para cultivo comercial.

## Testes

`make check` roda `crystal tool format --check`, `crystal spec` (matemática do núcleo, variante, validação, página trilíngue, READMEs linkados, gráfico determinístico), a demo, diff do gráfico e build limpo.

## Licença

MIT © 2026 allyxzs. Part of the ARA family (34xx · Garden, Plants & Cultivation).
