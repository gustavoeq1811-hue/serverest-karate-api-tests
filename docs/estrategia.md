# Informe: estrategia de automatización y patrones

## Alcance
CRUD completo de `/usuarios`.

## Estrategia
- **Un feature por endpoint**, con escenarios positivos y negativos etiquetados.
- **Validación en tres niveles:** código de estado, esquema de la respuesta y reglas de negocio
  (por ejemplo, releer con GET después de un POST o PUT para confirmar que se guardó).
- **Escenarios independientes:** cada uno crea sus propios datos con valores únicos, por lo que
  pueden ejecutarse en paralelo (5 hilos) y en cualquier orden.
- **Limpieza automática:** los usuarios creados se registran y se eliminan en `afterScenario`,
  incluso si el escenario falla.
- **Integración continua:** GitHub Actions ejecuta la suite en cada push o pull request.

## Patrones utilizados
| Patrón | Dónde |
|---|---|
| Features reutilizables (`call read`) | `common/` |
| Generación dinámica de datos (factory) | `helpers/GeneradorDatos.java` |
| Validación por esquema con fuzzy matchers | `schemas/` |
| Data-driven (`Scenario Outline`) | validaciones de campos e IDs |
| Configuración centralizada | `karate-config.js` |
