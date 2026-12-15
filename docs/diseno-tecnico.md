# Diseño técnico de ForexBot v1

La primera versión de ForexBot funciona en un único servidor Windows de la red local. Obtiene las velas del mercado de la API de Twelve Data, las guarda en MySQL, las analiza con Python y publica el resultado en una web en español a la que se accede desde cualquier dispositivo de la LAN.

## Diagrama de infraestructura y red

![Infraestructura](diagramas/infraestructura.png)

Archivo editable: [infraestructura.svg](diagramas/infraestructura.svg)

El router hace NAT y no tiene puertos abiertos hacia Internet, así que la web solo es accesible desde la red local. El servidor tiene IP fija (192.168.1.10) y el cortafuegos de Windows solo admite conexiones entrantes al puerto TCP 8000. MySQL escucha únicamente en 127.0.0.1, de forma que la base de datos no es accesible desde otros equipos. La única conexión saliente del servidor es la petición HTTPS a la API de Twelve Data.

## Componentes y flujo de datos

![Componentes](diagramas/componentes.png)

Archivo editable: [componentes.svg](diagramas/componentes.svg)

1. El planificador lanza `data_collector.py` cada N minutos.
2. El recolector pide las velas a Twelve Data y las inserta en MySQL. La clave única evita duplicados.
3. Cuando el usuario elige un par en la web, `web.py` llama a `analyze()`.
4. `analyze()` obtiene las velas con `get_candles()` de `data_reader.py`, aplica las reglas y devuelve un diccionario con `symbol`, `timeframe`, `candles` y `result`.
5. El navegador recibe el JSON y dibuja el gráfico y el veredicto.

## Modelo de datos

![Modelo de datos](diagramas/modelo-datos.png)

Archivo editable: [modelo-datos.svg](diagramas/modelo-datos.svg) · Script SQL: [db/schema.sql](../db/schema.sql)

## Especificación técnica

| Componente | Función | Sistema operativo o tecnología | Configuración prevista |
|---|---|---|---|
| SRV-FOREXBOT | Servidor que aloja todos los servicios | Windows 11 | IP fija 192.168.1.10/24, puerta de enlace 192.168.1.1, carpeta C:\ForexBot |
| Servidor web | Servir la web y la API REST | Python 3, FastAPI, Uvicorn | 0.0.0.0:8000, regla de entrada en el cortafuegos solo para la LAN |
| Recolector | Descargar y guardar velas | Python 3 (data_collector.py) | Intervalo de 5 minutos, pares y temporalidades configurables, log de actividad |
| Módulo de análisis | Calcular el veredicto | Python 3 (analysis.py, data_reader.py) | Últimas 100 velas por defecto |
| Servidor de base de datos | Almacenar pares y velas | MySQL Server 8 | 127.0.0.1:3306, BD forexbot, usuario forexbot_app con SELECT, INSERT y UPDATE |
| Copias de seguridad | Proteger los datos | mysqldump + Programador de tareas | Copia diaria a C:\ForexBot\backups, se conservan 7 días |
| API externa | Fuente de cotizaciones | Twelve Data (REST, HTTPS 443) | Clave en .env, límite diario de peticiones del plan gratuito |
| Router | Salida a Internet | Router doméstico con NAT | 192.168.1.1, DHCP 192.168.1.100-199, sin redirección de puertos |
| Clientes | Consultar la web | Windows, Linux, Android, iOS con navegador | http://192.168.1.10:8000 |

## Prototipos de la interfaz

El prototipo está hecho en HTML ([prototipo.html](prototipos/prototipo.html)), que es el archivo editable. Las imágenes son capturas de cada pantalla.

### Panel de mercado
![Panel de mercado](prototipos/01-panel-mercado.png)

Pantalla principal. El usuario elige el par y la temporalidad y pulsa Analizar. Se muestra el gráfico de velas con soporte y resistencia, el precio actual, el veredicto y un resumen de los indicadores.

### Detalle del análisis
![Detalle del análisis](prototipos/02-detalle-analisis.png)

Explica el veredicto: qué reglas se cumplen, los niveles de entrada, stop loss y take profit propuestos y los últimos veredictos.

### Estado del sistema
![Estado del sistema](prototipos/03-estado-sistema.png)

Pantalla de administración: estado del recolector y de MySQL, número de velas guardadas, consumo de la API, pares vigilados y registro de actividad.
