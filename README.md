# ForexBot: sistema de análisis automatizado de pares de divisas

Proyecto final de 2º CFGS de Administración de Sistemas Informáticos en Red (ASIR) · IES Triana, Sevilla · Curso 2026/27
Autor: **Artem Butenko**

[Página web del proyecto](https://lyabutek.github.io/forexbot/) · [Tablero Kanban en Jira](https://artem156but.atlassian.net/jira/software/projects/KAN/boards/2) · [Planificación detallada](docs/planificacion.md) · [Diseño técnico](docs/diseno-tecnico.md)

## Descripción

ForexBot es un servidor de la red local que descarga cada pocos minutos las cotizaciones de varios pares de divisas desde la API de Twelve Data, las guarda en una base de datos MySQL y las analiza con un módulo en Python. El resultado, un veredicto de compra, venta o esperar con sus motivos, se consulta en una web en español desde el PC, el portátil o el móvil.

Esta es la versión 1 del proyecto. No ejecuta operaciones con dinero: solo recoge datos, los analiza y los muestra.

## Justificación

Analizar el mercado a mano exige revisar varios pares y temporalidades cada pocas horas y aplicar siempre las mismas reglas. Es repetitivo y propenso a errores. ForexBot automatiza la recogida de datos y la aplicación de las reglas de análisis del autor.

Desde el punto de vista del ciclo, el proyecto reúne las tareas de un administrador de sistemas: preparar un servidor con IP fija, instalar y asegurar un gestor de bases de datos, configurar el cortafuegos, publicar un servicio web en la LAN, gestionar credenciales y programar copias de seguridad.

## Objetivos

- Montar un servidor Windows con IP fija que ofrezca el servicio web a la red local.
- Instalar y administrar MySQL 8 con un usuario de permisos mínimos y copias de seguridad diarias.
- Descargar automáticamente velas OHLC de Twelve Data y guardarlas sin duplicados.
- Implementar la función `analyze()` que devuelve un veredicto con sus motivos.
- Ofrecer una interfaz web en español accesible desde cualquier dispositivo de la LAN.
- Documentar la instalación para que otra persona pueda reproducir el sistema.

## Tecnologías

| Ámbito | Tecnología |
|---|---|
| Sistema operativo | Windows 11 (servidor); Windows, Linux, Android e iOS (clientes) |
| Lenguaje | Python 3 con entorno virtual `.venv` |
| Base de datos | MySQL Server 8, `mysql-connector-python` |
| Web | FastAPI, Uvicorn, HTML, CSS y JavaScript |
| Datos de mercado | API REST de Twelve Data (HTTPS) |
| Red y seguridad | IP fija, cortafuegos de Windows, variables de entorno en `.env` |
| Gestión del proyecto | Git, GitHub, GitHub Pages, Jira (Kanban) |

## Funcionalidades principales

- Recogida periódica de velas de los pares configurados en 15 min, 1 h y 4 h.
- Almacenamiento en MySQL (tablas `symbols` y `candles`) sin velas duplicadas.
- Análisis técnico: tendencia por máximos y mínimos, soportes y resistencias, ATR y reglas propias.
- Veredicto explicado regla a regla.
- Web en español con gráfico de velas, selector de par y temporalidad y estado del sistema.
- Recolector en segundo plano con registro de actividad y copia diaria de la base de datos.

## Planificación

26 tareas en 6 fases, con una estimación total de **130 horas**. Cada tarea tiene descripción, fechas, estimación, dependencias y criterio de finalización en [docs/planificacion.md](docs/planificacion.md) y en el [tablero de Jira](https://artem156but.atlassian.net/jira/software/projects/KAN/boards/2).

| Fase | Periodo | Horas | Tareas principales |
|---|---|---|---|
| **F1. Planificación y diseño** | 15/12/2026 – 20/12/2026 | 24 | T01 Definir alcance y requisitos; T02 Configurar tablero Kanban en Jira; T03 Crear repositorio en GitHub; T04 Redactar el README.md; T05 Publicar la web en GitHub Pages; T06 Diagramas de arquitectura e infraestructura; T07 Prototipos de la interfaz web |
| **F2. Infraestructura y entorno** | 07/01/2027 – 22/01/2027 | 12 | T08 Preparar el entorno Python; T09 Instalar y configurar MySQL Server; T10 Crear el esquema de la base de datos; T11 Configurar la red del servidor; T12 Gestión de secretos con .env |
| **F3. Obtención y almacenamiento de datos** | 25/01/2027 – 19/02/2027 | 21 | T13 Cliente de la API Twelve Data; T14 Recolector de datos (data_collector); T15 Lector de datos (data_reader); T16 Recolección en segundo plano |
| **F4. Módulo de análisis** | 22/02/2027 – 26/03/2027 | 28 | T17 Indicadores base; T18 Función analyze() y veredicto; T19 Pruebas del módulo de análisis |
| **F5. Interfaz web** | 29/03/2027 – 30/04/2027 | 22 | T20 API REST con FastAPI; T21 Interfaz web en español; T22 Acceso desde la red local |
| **F6. Pruebas, despliegue y documentación** | 03/05/2027 – 28/05/2027 | 23 | T23 Pruebas de integración; T24 Copias de seguridad de MySQL; T25 Manual de instalación y de usuario; T26 Memoria y presentación final |

## Estado actual del proyecto

**Fase 1: planificación y diseño.** Están creados el tablero Kanban, este repositorio, la página web, los diagramas y los prototipos. La fase 2 (servidor, MySQL y red) empieza en enero de 2027.

## Diseño técnico

- [Documento de diseño técnico con la tabla de especificación](docs/diseno-tecnico.md)
- [Diagrama de infraestructura y red](docs/diagramas/infraestructura.png) ([SVG editable](docs/diagramas/infraestructura.svg))
- [Diagrama de componentes y flujo de datos](docs/diagramas/componentes.png) ([SVG editable](docs/diagramas/componentes.svg))
- [Modelo de datos](docs/diagramas/modelo-datos.png) ([SVG editable](docs/diagramas/modelo-datos.svg)) y [script SQL](db/schema.sql)
- Prototipos de la interfaz: [panel de mercado](docs/prototipos/01-panel-mercado.png), [detalle del análisis](docs/prototipos/02-detalle-analisis.png), [estado del sistema](docs/prototipos/03-estado-sistema.png) ([HTML editable](docs/prototipos/prototipo.html))

## Estructura del repositorio

```
forexbot/
├── README.md
├── requirements.txt        dependencias de Python
├── .env.example            plantilla de configuración (sin secretos)
├── db/schema.sql           creación de la base de datos y del usuario
└── docs/                   documentación y página de GitHub Pages
    ├── index.html, css/    página web del proyecto
    ├── planificacion.md    fases y tareas
    ├── diseno-tecnico.md   arquitectura, red y especificación
    ├── diagramas/          diagramas (SVG editable + PNG)
    └── prototipos/         prototipo HTML y capturas
```

## Enlaces

- Página web del proyecto: https://lyabutek.github.io/forexbot/
- Tablero Kanban en Jira: https://artem156but.atlassian.net/jira/software/projects/KAN/boards/2
- Repositorio: https://github.com/lyabutek/forexbot
