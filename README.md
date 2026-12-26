# Proyecto Clase 5 – Integración y transformación de datos con dbt

## 1. Descripción

Proyecto académico de la Maestría en Inteligencia Artificial y Análisis de Datos, correspondiente a la asignatura Introducción a la Integración de Datos.

El objetivo es aplicar dbt para transformar y organizar datos previamente integrados mediante Airbyte y almacenados en MotherDuck.

## 2. Tecnologías utilizadas

- **Airbyte:** extracción e integración de datos.
- **MotherDuck:** almacenamiento de los datos.
- **dbt Core:** transformación, documentación y pruebas de calidad.
- **DuckDB:** motor de base de datos utilizado por dbt.
- **Python:** entorno de ejecución.

## 3. Fuentes de datos

Las fuentes se encuentran en la base de datos `airbyte_curso`, esquema `main`:

- **PokeAPI:** información de Pokémon, almacenada en la tabla `pokemon`.
- **OpenWeather:** información meteorológica, almacenada en la tabla `current_weather`.

## 4. Modelos dbt

Los modelos se organizan en capas:

| Capa | Modelo | Descripción |
|---|---|---|
| Staging | `stg_pokemon` | Preparación de los datos de Pokémon. |
| Staging | `stg_weather` | Preparación de los datos meteorológicos. |
| Intermediate | `int_pokemon` | Conversiones de unidades y clasificación analítica de Pokémon. |
| Marts | `mart_pokemon` | Tabla final de Pokémon preparada para análisis. |

Los modelos se materializan en el esquema `dbt_clase5` de MotherDuck.

Las dos fuentes mantienen ramas independientes en el DAG, ya que representan dominios de información sin una relación directa definida.

## 5. Estructura del proyecto

```text
proyecto_clase5/
│
├── analyses/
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
├── .gitignore
├── dbt_project.yml
└── README.md
```

## 6. Configuración y ejecución

Se requiere Python, dbt Core, el adaptador dbt-duckdb y acceso a MotherDuck.

El perfil de conexión se configura en `profiles.yml`, fuera del directorio del proyecto. El token de MotherDuck se proporciona mediante la variable de entorno `MOTHERDUCK_TOKEN`; no debe incluirse en el repositorio.

Comandos principales:

```powershell
dbt debug --target motherduck
dbt parse --target motherduck
dbt run --target motherduck
dbt test --target motherduck
dbt docs generate --target motherduck
dbt docs serve
```

## 7. Documentación y calidad

El proyecto incluye definiciones de fuentes en `_sources.yml`, descripciones de modelos y columnas, y pruebas de calidad de datos como `not_null` y `unique`.

La documentación generada mediante `dbt docs` permite consultar los modelos, las fuentes y sus dependencias a través del DAG.

## 8. Alcance

Este proyecto desarrolla un flujo inicial de transformación de datos para dos fuentes independientes. La rama de Pokémon incluye staging, transformación intermedia y un modelo final de análisis. La rama meteorológica incluye su correspondiente modelo de staging.

El trabajo puede ampliarse incorporando nuevos modelos, pruebas y análisis sobre las fuentes integradas.