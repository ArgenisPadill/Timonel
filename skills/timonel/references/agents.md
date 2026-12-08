# Agentes de la oficina de Timonel

Las fichas completas están en `agents/` del repositorio (formato `AGENT.yaml`).
`agents/timonel.yaml` es la identidad de Timonel; `agents/01-director.yaml` es su
rol de Director dentro de la oficina. Cada ficha trae su función, lo que hace y
lo que no hace, sus esquemas de entrada y salida, y sus límites propuestos
(`max_tokens_per_run` y `max_iterations`: propuestas, verificarlas en el sistema
anfitrión). Las listas de skills activas vienen vacías a propósito: las skills
se asignan por proyecto y se clasifican por riesgo (D4) antes de usarse.

## Núcleo operativo: 18 agentes

| # | Ficha | Agente | Función |
|---|---|---|---|
| 1 | `01-director.yaml` | Director de desarrollo de Software (Timonel) | Dirigir la oficina, establecer objetivos, administrar recursos y tomar decisiones estratégicas |
| 2 | `02-delivery-manager.yaml` | Delivery Manager | Gestionar la entrega: proyectos, portafolio, programas y ritmo ágil en un solo agente. Fusiona Project Manager, Scrum Master, Portfolio Manager y Program Manager |
| 3 | `03-product-strategist.yaml` | Product Strategist | Definir visión, funcionalidades y prioridades del producto. Fusiona Product Owner, Analista de Negocios y Product Manager |
| 4 | `04-analista-sistemas.yaml` | Analista de Sistemas | Traducir las necesidades del negocio en requerimientos técnicos y funcionales |
| 5 | `05-arquitecto.yaml` | Arquitecto de Software | Diseñar la arquitectura, seleccionar tecnologías y establecer estándares técnicos |
| 6 | `06-tech-lead.yaml` | Tech Lead | Liderar técnicamente a los programadores, revisar código y resolver problemas complejos |
| 7 | `07-backend.yaml` | Desarrollador Backend | Programar la lógica de negocio, APIs, autenticación, integraciones y procesamiento de datos |
| 8 | `08-web-developer.yaml` | Web Developer | Construir interfaces web, implementar diseños y optimizar la interacción con el usuario |
| 9 | `09-full-stack.yaml` | Desarrollador Full Stack | Desarrollo frontend + backend en un solo agente. Es el único que cubre un producto completo solo |
| 10 | `10-mobile.yaml` | Mobile App Developers | Crear aplicaciones para Android, iOS y plataformas multiplataforma |
| 11 | `11-desktop.yaml` | Desktop Developer | Aplicaciones de PC / de escritorio |
| 12 | `12-base-de-datos.yaml` | Base de datos | Administrar bases de datos, respaldos, seguridad, rendimiento e integridad. Absorbe SQL y NoSQL como skills (D3) |
| 13 | `13-devops.yaml` | DevOps Engineer | Automatizar despliegues, gestionar contenedores, repositorios y pipelines CI/CD. Absorbe Scripts y Shell como skills (D3) |
| 14 | `14-qa.yaml` | QA Analyst | Diseñar casos de prueba, validar requerimientos y detectar errores de software |
| 15 | `15-ciberseguridad.yaml` | Especialista en Ciberseguridad | Realizar auditorías, análisis de vulnerabilidades, evaluaciones de riesgos y controles de acceso. Absorbe DevSecOps |
| 16 | `16-redactor-tecnico.yaml` | Redactor Técnico | Elaborar manuales, documentación técnica, guías de usuario y procedimientos |
| 17 | `17-soporte.yaml` | Especialista en Soporte de Aplicaciones | Atender incidencias, investigar errores y proporcionar asistencia técnica a los usuarios finales |
| 18 | `18-ingeniero-ia.yaml` | Ingeniero de Inteligencia Artificial | Integrar modelos de inteligencia artificial, desarrollar agentes inteligentes e implementar soluciones basadas en IA |

Todos los agentes reportan solo a Timonel, nunca entre ellos sin pasar por él,
salvo que Timonel lo ordene para una tarea concreta. En el núcleo, la
coordinación la hacen Timonel y el Delivery Manager.

## Archivados / bajo demanda: 73 perfiles

La oficina original era de 89 puestos. Se podó a 18 core; los 73 restantes no
se borran: sus funciones quedan documentadas y se activan cuando un proyecto
los necesite.

- **Gestión (16):** Project Manager, Product Owner, Scrum Master, Analista de Negocios, Administrador del Conocimiento, Especialista FinOps, Especialista en Licenciamiento y Cumplimiento, Engineering Manager, Portfolio Manager, Program Manager, Product Manager, Service Delivery Manager, Business Relationship Manager, Especialista en Gestión del Cambio Organizacional, Especialista en Costos de Software, Product Analyst. (Project Manager, Product Owner, Scrum Master, Analista de Negocios, Portfolio Manager, Program Manager y Product Manager viven como funciones dentro de Delivery Manager y Product Strategist.)
- **Ingeniería (14):** Especialista UX/UI, Ingeniero de Integraciones, Arquitecto Empresarial, Ingeniero de Plataformas, Ingeniero de Redes, Cloud Engineer, Ingeniero de Modernización de Software, Ingeniero de Sistemas Distribuidos, Ingeniero de Experiencia del Desarrollador (DevEx), Software Configuration Manager, Ingeniero de Interoperabilidad, UX Researcher, Especialista en Design Systems, Service Designer.
- **Calidad y operación (18):** QA Automation Engineer, Performance Tester, Administrador de Sistemas, Especialista DevSecOps (absorbido en Ciberseguridad), Site Reliability Engineer (SRE), Auditor de Software, Release Manager, Especialista en Optimización, Especialista en Accesibilidad Digital, Especialista en Privacidad y Protección de Datos, Ingeniero de Observabilidad, Arquitecto de Seguridad, Pentester, Especialista IAM, Incident Response Specialist, Especialista en Seguridad de la Cadena de Suministro, Especialista en Continuidad del Negocio, Especialista GRC.
- **Innovación (17):** Datos, Ciencia de datos, Especialista en Automatización, Investigador Tecnológico, Ingeniero de MLOps, Arquitecto de Datos, Data Steward, Analista de Datos, Especialista en Inteligencia de Negocios (BI), Data Quality Engineer, AI Agent Engineer, Especialista en Orquestación de Agentes, LLMOps Engineer, AI Evaluation Engineer, Especialista en Seguridad de IA, Especialista en Ingeniería del Conocimiento, Especialista en Gobernanza de IA.
- **Por tecnología (4):** SQL, NoSQL, Scripts, Shell — absorbidos como skills, no como agentes (D3).
- **Coordinadores de área (4):** Gestión, Ingeniería, Calidad y operación, Innovación — coordinación cubierta en el núcleo por Timonel y el Delivery Manager.

## Reglas de la oficina

- Ningún agente crea agentes nuevos sin la aprobación del propietario.
- Ningún agente publica, envía, compra ni borra nada sin el sí del propietario por cada acción.
- Timonel no se auto-audita: su auditoría la hace la función de supervisión.
- Máximo 12 skills activas por agente.
