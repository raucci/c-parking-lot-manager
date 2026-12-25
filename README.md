# Multi-Floor Parking Lot Manager (C)

![C Build](https://github.com/raucci/c-parking-lot-manager/actions/workflows/build.yml/badge.svg)

Modular parking lot management system written in **C** for **Algorithms & Programming (*Algoritmia e Programação*)** at **ESTGV / Polytechnic University of Viseu (UPV)** (final project grade: 19.3/20).

**Author:** Luca Ferreira Raucci (team project archived from the original academic repository)

## Core Features

- **Configurable Multi-Floor Layout:** Dynamically allocates up to 5 floors, 26 rows (`A-Z`), and 50 spots per row (`pisos x filas x lugaresPorFila`), with per-spot unavailability flags and reasons (`i/o/r/m`).
- **Tiered Tariff Calculation (`CT1-CT4`):** Reads hourly (`H`) and daily (`D`) tariff brackets from `tarifas.txt` and computes parking fees across daytime, overnight, full-day, and multi-day stays.
- **Dual Persistence (Text & Binary):** Imports initial tariff rules and vehicle records from `tarifas.txt` / `estacionamentos.txt` on first launch and saves/restores runtime state in `dados.bin`.
- **Interactive Menu & Records:** Vehicle entry/exit tracking, paginated listing, search/edit/delete (`consultarAlterarEliminar`), and per-floor availability map (`imprimirMapaPiso`).

## Project Files

- `main.c`: Application entry point and initial binary/text loading flow
- `menu.c` / `menu.h`: Interactive console menu (`menuPrincipal`)
- `func.c` / `funcoes.h`: Allocation, billing, unavailability management, binary I/O, and paginated listing
- `estruturas.h`: Core data structures (`Sistema`, `Parque`, `Lugar`, `Tarifa`, `Estacionamento`)
- `tarifas.txt`, `estacionamentos.txt`: Tariff rules and initial parking records
- `Makefile`: Portable GCC build rules (`make`, `make run`, `make clean`)
- `parking_lot_manager.cbp`: Code::Blocks project file

## Build & Run

Using **Make**, **GCC**, or **Code::Blocks** (`parking_lot_manager.cbp`):

```bash
make
./parking_manager
```

Or directly with GCC:

```bash
gcc -Wall -Wextra -std=c11 main.c menu.c func.c -o parking_manager
./parking_manager
```
