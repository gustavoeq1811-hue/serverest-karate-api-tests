@ignore
Feature: Precondición reutilizable - registrar un usuario

  Scenario: Registrar usuario y devolver sus datos
    * def usuario = karate.get('datos') || generador.usuario()
    Given url baseUrl
    And path 'usuarios'
    And request usuario
    When method post
    Then status 201
    And match response == schemas.registroExitoso
    * def id = response._id
