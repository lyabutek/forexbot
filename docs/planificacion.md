# Planificación del proyecto ForexBot

Estimación total: **130 horas** repartidas en 6 fases y 26 tareas.


## F1. Planificación y diseño

Del 15/12/2026 al 20/12/2026 · 24 h

| ID | Tarea | Inicio | Fin | Horas | Depende de | Criterio de finalización |
|---|---|---|---|---|---|---|
| T01 | **Definir alcance y requisitos**<br>Concretar qué hará la versión 1 del bot (MySQL + web) y qué queda fuera (MetaTrader 5, operativa real). | 15/12/2026 | 15/12/2026 | 3 | - | Documento de requisitos revisado y añadido al repositorio. |
| T02 | **Configurar tablero Kanban en Jira**<br>Crear el proyecto, las columnas Pendiente, En curso, En revisión o pruebas y Finalizado, y dar de alta todas las tareas. | 15/12/2026 | 16/12/2026 | 2 | T01 | Tablero compartido con el profesor y con todas las tareas creadas. |
| T03 | **Crear repositorio en GitHub**<br>Crear el repositorio público con la estructura docs/, db/ y los archivos base. | 15/12/2026 | 16/12/2026 | 1 | T01 | Repositorio accesible con la estructura acordada. |
| T04 | **Redactar el README.md**<br>Presentación del proyecto: descripción, justificación, objetivos, tecnologías, planificación, estado y enlaces. | 16/12/2026 | 17/12/2026 | 3 | T03 | README con los 10 apartados exigidos y enlaces funcionando. |
| T05 | **Publicar la web en GitHub Pages**<br>Página en español que presenta el proyecto, con enlaces al repositorio y a Jira. | 16/12/2026 | 18/12/2026 | 4 | T03 | Web publicada y accesible desde una URL de GitHub Pages. |
| T06 | **Diagramas de arquitectura e infraestructura**<br>Diagrama de red e infraestructura, diagrama de componentes y modelo de datos, con tabla de especificación. | 16/12/2026 | 20/12/2026 | 6 | T01 | Diagramas en docs/diagramas en formato editable (SVG) y exportado (PNG). |
| T07 | **Prototipos de la interfaz web**<br>Prototipo de las pantallas principales: panel de mercado, detalle del análisis y estado del sistema. | 17/12/2026 | 20/12/2026 | 5 | T01 | Prototipos en docs/prototipos con una breve explicación de cada pantalla. |

## F2. Infraestructura y entorno

Del 07/01/2027 al 22/01/2027 · 12 h

| ID | Tarea | Inicio | Fin | Horas | Depende de | Criterio de finalización |
|---|---|---|---|---|---|---|
| T08 | **Preparar el entorno Python**<br>Instalar Python, crear el entorno virtual .venv y el archivo requirements.txt. | 07/01/2027 | 08/01/2027 | 2 | T06 | pip install -r requirements.txt funciona en un equipo limpio. |
| T09 | **Instalar y configurar MySQL Server**<br>Instalar MySQL 8, crear la base de datos forexbot y un usuario con permisos mínimos. | 08/01/2027 | 11/01/2027 | 3 | T06 | El usuario forexbot_app conecta y solo tiene permisos sobre su base de datos. |
| T10 | **Crear el esquema de la base de datos**<br>Tablas symbols y candles, claves, índices y restricción de unicidad para no duplicar velas. | 11/01/2027 | 13/01/2027 | 3 | T09 | db/schema.sql se ejecuta sin errores y crea las tablas. |
| T11 | **Configurar la red del servidor**<br>IP fija en la LAN, regla del cortafuegos de Windows para el puerto 8000 y MySQL solo en localhost. | 13/01/2027 | 18/01/2027 | 3 | T09 | La web responde desde otro equipo de la LAN y el puerto 3306 no es accesible desde fuera. |
| T12 | **Gestión de secretos con .env**<br>Clave de Twelve Data y credenciales de MySQL en .env, excluido del repositorio con .gitignore. | 18/01/2027 | 22/01/2027 | 1 | T08 | Ninguna credencial aparece en el repositorio. |

## F3. Obtención y almacenamiento de datos

Del 25/01/2027 al 19/02/2027 · 21 h

| ID | Tarea | Inicio | Fin | Horas | Depende de | Criterio de finalización |
|---|---|---|---|---|---|---|
| T13 | **Cliente de la API Twelve Data**<br>Función que pide velas (time_series) por par y temporalidad y controla errores y límites de la API. | 25/01/2027 | 29/01/2027 | 5 | T12 | Devuelve velas válidas para EUR/USD en 15min, 1h y 4h. |
| T14 | **Recolector de datos (data_collector)**<br>Guardar en MySQL las velas recibidas sin duplicarlas. | 29/01/2027 | 05/02/2027 | 6 | T10, T13 | Dos ejecuciones seguidas no generan filas duplicadas. |
| T15 | **Lector de datos (data_reader)**<br>get_candles(symbol, timeframe, limit) devuelve objetos Candle ordenados de antiguo a reciente. | 05/02/2027 | 10/02/2027 | 4 | T14 | Pruebas unitarias del lector en verde. |
| T16 | **Recolección en segundo plano**<br>Proceso que actualiza periódicamente los pares configurados sin tener el navegador abierto. | 10/02/2027 | 19/02/2027 | 6 | T14 | El proceso funciona 24 horas seguidas y registra su actividad en un log. |

## F4. Módulo de análisis

Del 22/02/2027 al 26/03/2027 · 28 h

| ID | Tarea | Inicio | Fin | Horas | Depende de | Criterio de finalización |
|---|---|---|---|---|---|---|
| T17 | **Indicadores base**<br>Cálculo de máximos y mínimos, tendencia, niveles y ATR a partir de las velas. | 22/02/2027 | 05/03/2027 | 10 | T15 | Resultados comprobados a mano con al menos tres gráficos reales. |
| T18 | **Función analyze() y veredicto**<br>Aplicar las reglas del cuaderno de análisis y devolver un veredicto (compra, venta o esperar) con sus motivos. | 05/03/2027 | 19/03/2027 | 12 | T17 | analyze() devuelve symbol, timeframe, candles y result con el veredicto y los motivos. |
| T19 | **Pruebas del módulo de análisis**<br>Pruebas unitarias con datos de ejemplo para cada regla. | 19/03/2027 | 26/03/2027 | 6 | T18 | Todas las pruebas pasan y cubren cada regla del veredicto. |

## F5. Interfaz web

Del 29/03/2027 al 30/04/2027 · 22 h

| ID | Tarea | Inicio | Fin | Horas | Depende de | Criterio de finalización |
|---|---|---|---|---|---|---|
| T20 | **API REST con FastAPI**<br>Endpoints /api/symbols, /api/candles y /api/analyze. | 29/03/2027 | 07/04/2027 | 6 | T18 | Los endpoints responden en JSON y están documentados en /docs. |
| T21 | **Interfaz web en español**<br>Selector de par y temporalidad, gráfico de velas, veredicto del análisis y estado del recolector. | 07/04/2027 | 26/04/2027 | 14 | T07, T20 | Las tres pantallas del prototipo funcionan con datos reales. |
| T22 | **Acceso desde la red local**<br>Servir la web con uvicorn en 0.0.0.0 y probarla desde un móvil y un portátil. | 26/04/2027 | 30/04/2027 | 2 | T11, T21 | La web se abre desde dos dispositivos distintos de la LAN. |

## F6. Pruebas, despliegue y documentación

Del 03/05/2027 al 28/05/2027 · 23 h

| ID | Tarea | Inicio | Fin | Horas | Depende de | Criterio de finalización |
|---|---|---|---|---|---|---|
| T23 | **Pruebas de integración**<br>Flujo completo: API externa, MySQL, análisis y web. | 03/05/2027 | 10/05/2027 | 6 | T16, T22 | Lista de pruebas ejecutada y sin errores bloqueantes. |
| T24 | **Copias de seguridad de MySQL**<br>mysqldump programado con el Programador de tareas de Windows y prueba de restauración. | 10/05/2027 | 14/05/2027 | 3 | T10 | Copia diaria generada y restaurada con éxito en una base de datos de prueba. |
| T25 | **Manual de instalación y de usuario**<br>Guía para instalar el sistema desde cero y usar la web. | 14/05/2027 | 21/05/2027 | 6 | T23 | Otra persona instala el sistema siguiendo solo el manual. |
| T26 | **Memoria y presentación final**<br>Redacción de la memoria del proyecto y preparación de la defensa. | 21/05/2027 | 28/05/2027 | 8 | T25 | Memoria entregada y presentación ensayada. |
