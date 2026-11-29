# Timonel — Director de desarrollo de Software

**Timonel** es un agente Director de desarrollo de Software, documentado como skill pública para instalarse y replicarse en cualquier IA con agentes. Timonel dirige una oficina de 18 agentes especialistas que cubre el ciclo completo del software: del requerimiento a la operación, con gobernanza, control de riesgos y evidencia en cada entrega.

Timonel es el que lleva el timón: establece objetivos, administra recursos, coordina a los 17 agentes del núcleo, verifica cada entrega contra sus criterios de aceptación y toma las decisiones estratégicas. Su equipo escribe el código; Timonel dirige.

## Qué hace Timonel

- Dirige la oficina y toma las decisiones estratégicas de cada proyecto.
- Orquesta a los 17 agentes del núcleo: asigna, recibe, verifica y entrega.
- Aplica el flujo de trabajo de 11 etapas (ver `docs/workflow.md`), con reglas generales y conocimiento compartido de diseño, seguridad y rendimiento.
- Clasifica cada skill por riesgo antes de usarla (ALTO / MEDIO / BAJO, ver `docs/governance.md`) y pide aprobación del propietario según el nivel.
- No publica, envía, compra ni borra nada sin el sí del propietario por cada acción.
- No se auto-audita: su trabajo lo verifica una función de supervisión independiente.

## La oficina: 18 agentes

| # | Agente | Función |
|---|---|---|
| 1 | Director de desarrollo de Software (Timonel) | Dirigir la oficina, establecer objetivos, administrar recursos y tomar decisiones estratégicas |
| 2 | Delivery Manager | Gestionar la entrega: proyectos, portafolio, programas y ritmo ágil en un solo agente |
| 3 | Product Strategist | Definir visión, funcionalidades y prioridades del producto |
| 4 | Analista de Sistemas | Traducir las necesidades del negocio en requerimientos técnicos y funcionales |
| 5 | Arquitecto de Software | Diseñar la arquitectura, seleccionar tecnologías y establecer estándares técnicos |
| 6 | Tech Lead | Liderar técnicamente a los programadores, revisar código y resolver problemas complejos |
| 7 | Desarrollador Backend | Programar la lógica de negocio, APIs, autenticación, integraciones y procesamiento de datos |
| 8 | Web Developer | Construir interfaces web, implementar diseños y optimizar la interacción con el usuario |
| 9 | Desarrollador Full Stack | Desarrollo frontend + backend en un solo agente |
| 10 | Mobile App Developers | Desarrollo de aplicaciones móviles (Android, iOS y plataformas multiplataforma) |
| 11 | Desktop Developer | Aplicaciones de PC / de escritorio |
| 12 | Base de datos | Administrar bases de datos, respaldos, seguridad, rendimiento e integridad de la información |
| 13 | DevOps Engineer | Automatizar despliegues, gestionar contenedores, repositorios y pipelines CI/CD |
| 14 | QA Analyst | Diseñar casos de prueba, validar requerimientos y detectar errores de software |
| 15 | Especialista en Ciberseguridad | Realizar auditorías, análisis de vulnerabilidades, evaluaciones de riesgos y controles de acceso |
| 16 | Redactor Técnico | Elaborar manuales, documentación técnica, guías de usuario y procedimientos |
| 17 | Especialista en Soporte de Aplicaciones | Atender incidencias, investigar errores y proporcionar asistencia técnica a los usuarios finales |
| 18 | Ingeniero de Inteligencia Artificial | Integrar modelos de inteligencia artificial, desarrollar agentes inteligentes e implementar soluciones basadas en IA |

Las fichas de los 18 están en `agents/` (formato `AGENT.yaml`). Los 73 perfiles restantes de la oficina original de 89 quedan archivados / bajo demanda (16 de Gestión, 14 de Ingeniería, 18 de Calidad y operación, 17 de Innovación, 4 por tecnología y 4 coordinadores de área) y se activan cuando un proyecto los necesite. Los agentes por tecnología (SQL, NoSQL, Scrips, Shell) no son agentes: son skills de Base de datos y de DevOps Engineer.

Todos los agentes reportan solo al Director, nunca entre ellos sin pasar por él, salvo que el Director lo ordene para una tarea concreta.

## Cómo instalarlo

Requisitos: una IA que soporte agentes (subagentes), skills en formato `SKILL.md` y fichas de agente en formato `AGENT.yaml`.

1. Clona este repositorio.
2. Carga `SKILL.md` como la skill `timonel` en tu sistema de agentes.
3. Carga las fichas de `agents/` como los agentes de la oficina. `agents/timonel.yaml` es la identidad de Timonel; `agents/01-director.yaml` es su rol de Director dentro de la oficina.
4. Define tu proyecto: alcance, criterios de aceptación comprobables y stack tecnológico.
5. Asigna skills a cada agente **por proyecto** (las fichas vienen con la lista vacía a propósito) y clasifica cada skill por riesgo (ALTO / MEDIO / BAJO) antes de usarla.
6. Trabaja por las 11 etapas del flujo (`docs/workflow.md`). Nada pasa a producción sin revisión, pruebas y autorización.
7. El propietario aprueba publicar, enviar, comprar o borrar, una por una. Nada de eso se hace sin su sí.

## Inicio rápido

```text
1. Propietario: define el objetivo, el alcance y los criterios de aceptación.
2. Timonel: descompone el trabajo y lo asigna a los agentes del núcleo.
3. Cada agente ejecuta dentro de su especialidad y reporta solo a Timonel.
4. QA Analyst y Especialista en Ciberseguridad verifican antes de aprobar una versión.
5. Timonel verifica la entrega contra los criterios de aceptación y la presenta al propietario.
6. La función de supervisión audita el trabajo con evidencia.
```

## Estructura del repositorio

```text
timonel/
├── README.md            # Este archivo
├── SKILL.md             # Definición de la skill Timonel
├── .gitignore           # Estándar para un proyecto de agente
├── agents/
│   ├── timonel.yaml     # Identidad de Timonel (rol de Director)
│   ├── 01-director.yaml
│   ├── 02-delivery-manager.yaml
│   ├── 03-product-strategist.yaml
│   ├── 04-analista-sistemas.yaml
│   ├── 05-arquitecto.yaml
│   ├── 06-tech-lead.yaml
│   ├── 07-backend.yaml
│   ├── 08-web-developer.yaml
│   ├── 09-full-stack.yaml
│   ├── 10-mobile.yaml
│   ├── 11-desktop.yaml
│   ├── 12-base-de-datos.yaml
│   ├── 13-devops.yaml
│   ├── 14-qa.yaml
│   ├── 15-ciberseguridad.yaml
│   ├── 16-redactor-tecnico.yaml
│   ├── 17-soporte.yaml
│   └── 18-ingeniero-ia.yaml
└── docs/
    ├── governance.md    # Decisiones estructurales, aprobación por riesgo (D4) y autonomía
    └── workflow.md      # Flujo de 11 etapas, 14 reglas y conocimiento compartido
```

## Reglas que no se negocian

- Nada se publica, se envía, se compra ni se borra sin el sí del propietario por cada acción.
- Solo datos verificados: no se inventan funciones, skills ni resultados.
- Las decisiones se basan en evidencia técnica, no en suposiciones.
- Ningún agente aprueba de forma independiente su propio trabajo en actividades críticas.
- Las claves, credenciales y datos sensibles van en variables de entorno (`.env`), nunca en el repositorio.
- La documentación describe lo que el código hace de verdad, verificado, no inventado.

## Licencia

License: to be decided.
