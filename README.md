# Multi-Floor Parking Lot Manager (C)

Modular parking lot management system written in **C** for **Algorithms & Programming (*Algoritmia e Programação*)** at **ESTGV — Polytechnic University of Viseu (UPV)**.

**Authors:** Luca Ferreira Raucci (`32269`), Bruno, Afonso, and Samuel *(archived from the original team repository)*

## Core Features

- **Configurable Multi-Floor Layout:** Dynamically configures up to 5 floors, 26 rows (`A–Z`), and 50 spots per row (`X × Y × Z`), plus toggling unavailable/blocked parking spots.
- **Tiered Tariff Calculation (`T1–T4`):** Rounds entries/exits into 15-minute billing intervals (`T1` daytime, `T2` overnight), daily full-day cap (`T3`), and multi-day stays (`T4`).
- **Dual Persistence (Text & Binary):** Imports initial rates and vehicle logs from `tarifas.txt` / `estacionamentos.txt` on first launch and saves/restores runtime state in binary format across executions.
- **Interactive Menu & Ticketing:** Vehicle entry/exit tracking, ticket search (`consultarEstacionamento`), parking record updates, and per-floor spot availability map.

## Project Files

- `main.c` — Application entry point and startup/persistence flow
- `menu.c` / `menu.h` — Interactive console menu and floor status summary
- `func.c` / `funcoes.h` — Core parking allocation, billing, binary I/O, and search logic
- `estruturas.h` — Core data structures (`SISTEMA`, `PARQUE`, etc.)
- `tarifas.txt`, `estacionamentos.txt` — Tariff rules and initial parking records
- `sei la2.cbp` — Code::Blocks project file

## Build

Compile via **Code::Blocks** (`sei la2.cbp`) or **GCC** (`gcc *.c -o parking_manager`).
