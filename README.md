# Pruebas automatizadas de la API de Usuarios - ServeRest (Karate DSL)

Suite de pruebas para el CRUD de `/usuarios` de [ServeRest](https://serverest.dev/).

## Requisitos

| Herramienta | Versión |
|---|---|
| JDK | 17 o superior |
| Maven | 3.8 o superior |

## Ejecución

Las pruebas se ejecutan contra `https://serverest.dev`:

```bash
mvn clean test
```

Filtrar por etiquetas:

```bash
mvn clean test "-Dkarate.options=--tags @smoke"
mvn clean test "-Dkarate.options=--tags @negativo"
```

Etiquetas disponibles: `@smoke`, `@positivo`, `@negativo`, `@listar`, `@registrar`, `@buscar`, `@actualizar`, `@eliminar`.

## Reportes

Al terminar, abrir `target/karate-reports/karate-summary.html`.

## Estructura

```
src/test/java
├── karate-config.js          # URL base, esquemas y generador de datos
├── logback-test.xml
├── common/                   # pasos reutilizables (crear, eliminar, limpieza)
├── helpers/GeneradorDatos.java
├── schemas/                  # esquemas JSON de las respuestas
└── usuarios/                 # un feature por endpoint + runner JUnit 5
```

## Cobertura (33 escenarios)

| Endpoint | Positivos | Negativos |
|---|---|---|
| GET /usuarios | 3 | 2 |
| POST /usuarios | 2 | 10 |
| GET /usuarios/{_id} | 1 | 4 |
| PUT /usuarios/{_id} | 3 | 5 |
| DELETE /usuarios/{_id} | 1 | 2 |

La estrategia y los patrones están en [docs/estrategia.md](docs/estrategia.md).

## Integración continua

`.github/workflows/api-tests.yml` ejecuta la suite en cada push o pull request y publica el reporte.
