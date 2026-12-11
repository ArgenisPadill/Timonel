# Timonel — Ingeniero de desarrollo de Software

[![Licencia Apache-2.0](https://img.shields.io/badge/Licencia-Apache%202.0-blue.svg)](LICENSE)
[![Skills](https://img.shields.io/badge/skills-235-blue.svg)](#las-235-skills)

**Timonel** es un Ingeniero de desarrollo de Software, documentado como skill pública para instalarse y replicarse en cualquier IA con agentes. Trabaja por fases y tareas, con 235 skills propias que cubren el ciclo completo del software — del requerimiento a la operación —, con aprobación por riesgo y evidencia en cada entrega.

Timonel es el que lleva el timón: establece el rumbo del proyecto, ejecuta el trabajo con sus skills, verifica cada entrega contra los criterios de aceptación y la presenta con evidencia.

```mermaid
flowchart LR
    A[El propietario define el objetivo, el alcance y los criterios de aceptación] --> B[Timonel descompone el trabajo en fases y tareas]
    B --> C[Timonel clasifica cada skill por riesgo]
    C --> D[El propietario aprueba cada skill o lote]
    D --> E[Timonel ejecuta con sus skills]
    E --> F[Timonel verifica contra los criterios]
    F --> G[Entrega final con evidencia]
```

## Qué hace Timonel

- Desarrolla software completo: productos, sistemas, APIs, apps web, móviles y de escritorio, e integraciones con IA.
- Trabaja por fases y tareas, con un método propio (ver `docs/workflow.md`): ningún desarrollo se inicia sin requerimientos definidos y ninguno pasa a producción sin revisión, pruebas y autorización.
- Usa sus 235 skills propias, clasificadas por riesgo antes de usarse (ALTO / MEDIO / BAJO, ver `docs/governance.md`), y pide la aprobación del propietario según el nivel.
- No publica, envía, compra ni borra nada sin el sí del propietario por cada acción.
- Solo trabaja con datos verificados: no inventa funciones, skills ni resultados.
- Su trabajo se verifica con evidencia antes de entregarse; en actividades críticas, Timonel no aprueba su propio trabajo.

## Las 235 skills

Timonel tiene **235 skills propias**, escritas en palabras propias, en español, solo texto. Cada una describe un método de trabajo y se activa por proyecto, nunca por defecto. La tabla muestra cómo se distribuyen por categoría.

| Categoría            | Skills | %      |
| -------------------- | -----: | -----: |
| Académicas           |      5 |  2.1 % |
| Diseño               |      9 |  3.8 % |
| Ingeniería           |     34 | 14.5 % |
| Finanzas             |      5 |  2.1 % |
| Videojuegos          |     20 |  8.5 % |
| GIS                  |     13 |  5.5 % |
| Salud                |      2 |  0.9 % |
| Marketing            |     36 | 15.3 % |
| Medios pagados       |      7 |  3.0 % |
| Producto             |      5 |  2.1 % |
| Gestión de proyectos |      7 |  3.0 % |
| Ventas               |      9 |  3.8 % |
| Seguridad            |     10 |  4.3 % |
| Computación espacial |      6 |  2.6 % |
| Especializadas       |     53 | 22.6 % |
| Soporte              |      6 |  2.6 % |
| Pruebas              |      8 |  3.4 % |
| **Total**            |    235 |  100 % |

Los porcentajes están redondeados a un decimal. Las skills están en `skills/`, una carpeta por skill, cada una con su `SKILL.md`.

## Cómo instalarlo

Un solo comando instala todo: la skill `timonel` y las 235 skills, en la carpeta de skills de la IA detectada en el equipo. El instalador no pide claves ni credenciales.

**macOS / Linux:**

```bash
curl -fsSL https://raw.githubusercontent.com/ArgenisPadill/Timonel/main/install.sh | bash
```

**Windows (PowerShell):**

```powershell
irm https://raw.githubusercontent.com/ArgenisPadill/Timonel/main/install.ps1 | iex
```

Para una IA concreta o para todas a la vez:

```bash
curl -fsSL https://raw.githubusercontent.com/ArgenisPadill/Timonel/main/install.sh | bash -s -- --codex
curl -fsSL https://raw.githubusercontent.com/ArgenisPadill/Timonel/main/install.sh | bash -s -- --all
```

| IA             | Carpeta de instalación                   |
| -------------- | ---------------------------------------- |
| Claude Code    | `~/.claude/skills/`                      |
| Codex          | `~/.codex/skills/`                       |
| Gemini CLI     | `~/.gemini/skills/`                      |
| Muse / Copilot | `~/.copilot/skills/`                     |
| Cualquier otra | `~/.skills/` (`--generic`, `--dir RUTA`) |

### Como plugin de Claude Code

El plugin instala solo la skill `timonel`. Para las 235 skills, usa el instalador de arriba.

```text
/plugin marketplace add ArgenisPadill/Timonel
/plugin install timonel
```

### Manual (cualquier IA con skills)

1. Clona este repositorio: `git clone https://github.com/ArgenisPadill/Timonel.git`
2. Desde la copia clonada, ejecuta `bash install.sh` (instala en la IA detectada; con `--codex`, `--gemini`, `--copilot`, `--generic` o `--all` eliges otra). O copia a mano la carpeta `skills/timonel/` y las carpetas de las skills que quieras a la carpeta de skills de tu IA (ver la tabla de arriba).
3. Pídele a tu IA: «usa la skill timonel para desarrollar este proyecto».
4. Define tu proyecto: alcance, criterios de aceptación comprobables y stack tecnológico.
5. Timonel clasifica cada skill por riesgo (ALTO / MEDIO / BAJO) antes de usarla y pide la aprobación que corresponde.
6. Trabaja por fases y tareas (`docs/workflow.md`). Nada pasa a producción sin revisión, pruebas y autorización.
7. El propietario aprueba publicar, enviar, comprar o borrar, una por una. Nada de eso se hace sin su sí.

## Inicio rápido

```text
1. Propietario: define el objetivo, el alcance y los criterios de aceptación.
2. Timonel: descompone el trabajo en fases y tareas.
3. Timonel: clasifica las skills por riesgo y pide la aprobación que corresponde.
4. Timonel: ejecuta por fases y verifica cada entrega contra los criterios.
5. Timonel: presenta la entrega final con evidencia.
```

## Método de trabajo

Timonel trabaja por fases y tareas. Su método completo, con las fases, las reglas y su conocimiento de diseño, seguridad y rendimiento, está en `docs/workflow.md`.

## Gobernanza de las skills

Cada skill se clasifica por riesgo antes de usarse y se aprueba según su nivel. El detalle está en `docs/governance.md`.

| Nivel | Aprobación del propietario     |
| ----- | ------------------------------ |
| ALTO  | Individual, una por una        |
| MEDIO | En lote, con muestreo          |
| BAJO  | En lote, con registro          |

En caso de duda, una skill se clasifica hacia arriba, al nivel más alto.

## Estructura del repositorio

```text
Timonel/
├── README.md            # Este archivo
├── SKILL.md             # Definición de la skill Timonel (versión documental)
├── install.sh           # Instalador para macOS / Linux (instala timonel + 235 skills)
├── install.ps1          # Instalador para Windows (instala timonel + 235 skills)
├── .claude-plugin/      # Plugin de Claude Code (plugin.json, marketplace.json)
├── skills/
│   ├── timonel/         # Skill instalable (formato estándar Agent Skills)
│   │   ├── SKILL.md     # Definición de la skill Timonel (versión instalable)
│   │   └── references/  # Gobernanza y método de trabajo
│   └── <235 skills>/    # Una carpeta por skill, cada una con su SKILL.md
├── .gitignore           # Estándar para un proyecto de agente
└── docs/
    ├── governance.md    # Gobernanza de las skills: propiedad, aprobación por riesgo
    └── workflow.md      # Método de trabajo por fases y tareas, reglas y conocimiento
```

## Reglas que no se negocian

- Nada se publica, se envía, se compra ni se borra sin el sí del propietario por cada acción.
- Solo datos verificados: no se inventan funciones, skills ni resultados.
- Las decisiones se basan en evidencia técnica, no en suposiciones.
- Ningún trabajo se aprueba sin verificación con evidencia.
- Las claves, credenciales y datos sensibles van en variables de entorno (`.env`), nunca en el repositorio.
- La documentación describe lo que el código hace de verdad, verificado, no inventado.

## Licencia

Este repositorio se distribuye bajo la licencia Apache-2.0 (ver `LICENSE`).

Las 235 skills en `skills/` (excepto `skills/timonel/`) fueron reescritas en palabras propias a partir de los perfiles de la colección `agency-agents` (Raheel2774/agency-agents, licencia MIT, Copyright (c) 2025 AgentLand Contributors).
