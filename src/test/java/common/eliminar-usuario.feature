@ignore
Feature: Limpieza reutilizable - eliminar un usuario

  Scenario: Eliminar usuario por ID
    Given url baseUrl
    And path 'usuarios', id
    When method delete
    Then status 200
