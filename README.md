# Proyecto dbt – Clases 5 y 6: transformación y calidad de datos

## 1. Descripción

Proyecto académico de la Maestría en Inteligencia Artificial y Análisis de Datos, correspondiente a la asignatura Introducción a la Integración de Datos.

**Estudiante:** Sofía Rivas Gaona

Este repositorio reúne los trabajos de dos clases, desarrollados sobre un mismo proyecto dbt:

| Clase | Trabajo | Contenido | Commits |
|---|---|---|---|
| Clase 5 | Transformación de datos con dbt | Fuentes, modelos por capas, documentación inicial y DAG. | `a6415b4` |
| Clase 6 | Calidad y testing de datos | dbt-expectations, 18 pruebas de calidad, corrección de `int_pokemon` y documentación ampliada. | `00ba41e`, `7803e0e` |

La versión entregada en la Clase 5 puede consultarse en el [commit a6415b4](https://github.com/Hopiitas/proyecto-clase5-dbt/tree/a6415b4). La rama `main` contiene la versión actual, que incluye ambos trabajos.

## 2. Tecnologías utilizadas

- **Airbyte:** extracción e integración de datos.
- **MotherDuck:** almacenamiento de los datos.
- **dbt Core 1.12.8:** transformación, documentación y pruebas de calidad.
- **dbt-duckdb 1.12.0:** adaptador que conecta dbt con MotherDuck.
- **dbt-expectations 0.10.10:** paquete de pruebas de calidad adicionales.
- **Python:** entorno de ejecución.

## 3. Fuentes de datos

Las fuentes se encuentran en la base de datos `airbyte_curso`, esquema `main`:

- **PokeAPI:** información de Pokémon, almacenada en la tabla `pokemon`.
- **OpenWeather:** información meteorológica, almacenada en la tabla `current_weather`.

## 4. Modelos dbt (Clase 5)

| Capa | Modelo | Descripción |
|---|---|---|
| Staging | `stg_pokemon` | Preparación de los datos de Pokémon. |
| Staging | `stg_weather` | Preparación de los datos meteorológicos. |
| Intermediate | `int_pokemon` | Conversiones de unidades y clasificación analítica de Pokémon. |
| Marts | `mart_pokemon` | Tabla final de Pokémon preparada para análisis. |

Los modelos se materializan en el esquema `dbt_clase5` de MotherDuck.

Las dos fuentes mantienen ramas independientes en el DAG, ya que representan dominios de información sin una relación directa definida.

## 5. Calidad de datos (Clase 6)

El proyecto incluye 18 pruebas:

| Tipo | Cantidad | Pruebas |
|---|---|---|
| Genéricas | 13 | `not_null` (9), `unique` (3) y `relationships` (1). |
| dbt-expectations | 3 | Humedad entre 0 y 100, temperatura entre -10 y 50 °C, y valores permitidos en `size_category`. |
| Personalizadas | 2 | `assert_experiencia_vacia_sin_categoria` y `assert_clima_no_es_del_futuro`. |

Además, se corrigió `int_pokemon`: cuando `base_experience` está vacío, la categoría de experiencia también queda vacía, en lugar de clasificarse como "Alta".

Resultado de `dbt build`: 22 elementos aprobados (4 modelos y 18 pruebas), sin errores ni advertencias.

## 6. Estructura del proyecto

```text
proyecto_clase5/
│
├── analyses/
├── capturas/
│   ├── dag.png
│   └── documentacion_mart_pokemon.png
├── macros/
├── models/
│   ├── _sources.yml
│   ├── schema.yml
│   ├── staging/
│   │   ├── pokemon/
│   │   │   └── stg_pokemon.sql
│   │   └── weather/
│   │       └── stg_weather.sql
│   ├── intermediate/
│   │   └── int_pokemon.sql
│   └── marts/
│       └── mart_pokemon.sql
├── seeds/
├── snapshots/
├── tests/
│   ├── assert_clima_no_es_del_futuro.sql
│   └── assert_experiencia_vacia_sin_categoria.sql
├── .gitignore
├── dbt_project.yml
├── package-lock.yml
├── packages.yml
└── README.md
```

## 7. Configuración y ejecución

Se requiere Python, dbt Core, el adaptador dbt-duckdb y acceso a MotherDuck.

El perfil de conexión se configura en `profiles.yml`, fuera del directorio del proyecto. El token de MotherDuck se proporciona mediante la variable de entorno `MOTHERDUCK_TOKEN`; no debe incluirse en el repositorio.

Comandos principales:

```powershell
dbt deps
dbt debug --target motherduck
dbt build --target motherduck
dbt docs generate --target motherduck
dbt docs serve
```

## 8. Documentación

Las fuentes se describen en `_sources.yml`, y los modelos y sus columnas en `schema.yml`. La documentación generada mediante `dbt docs` permite consultar los modelos, las fuentes, las pruebas y sus dependencias a través del DAG.

### DAG del proyecto

![DAG del proyecto](capturas/dag.png)

### Documentación de mart_pokemon

![Documentación de mart_pokemon](capturas/documentacion_mart_pokemon.png)

## 9. Alcance y limitaciones

La rama de Pokémon incluye staging, transformación intermedia y un modelo final de análisis. La rama meteorológica incluye su modelo de staging.

Cada tabla contiene actualmente un solo registro, por lo que las pruebas se validaron con muy pocos datos. El trabajo puede ampliarse incorporando más registros, modelos y pruebas.
