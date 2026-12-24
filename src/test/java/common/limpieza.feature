@ignore
Feature: Registra el borrado automático de los usuarios creados en cada escenario

  # Se invoca con "call read" en el Background para compartir variables y configuración.
  # Cada escenario agrega IDs a 'creados' y se eliminan al terminar, incluso si falla.
  Scenario: Configurar limpieza
    * def creados = []
    * configure afterScenario =
      """
      function() {
        var ids = karate.get('creados');
        for (var i = 0; i < ids.length; i++) {
          karate.call('classpath:common/eliminar-usuario.feature', { id: ids[i] });
        }
      }
      """
