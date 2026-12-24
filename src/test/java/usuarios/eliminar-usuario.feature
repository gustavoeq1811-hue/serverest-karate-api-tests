@usuarios @eliminar
Feature: DELETE /usuarios/{_id} - Eliminar usuario

  Background:
    * url baseUrl
    * call read('classpath:common/limpieza.feature')
    * def nuevo = call read('classpath:common/crear-usuario.feature')

  @smoke @positivo
  Scenario: Eliminar un usuario existente
    Given path 'usuarios', nuevo.id
    When method delete
    Then status 200
    And match response == { message: 'Registro excluído com sucesso' }

    Given path 'usuarios', nuevo.id
    When method get
    Then status 400
    And match response == { message: 'Usuário não encontrado' }

  @negativo
  Scenario: Eliminar dos veces el mismo usuario
    Given path 'usuarios', nuevo.id
    When method delete
    Then status 200

    Given path 'usuarios', nuevo.id
    When method delete
    Then status 200
    And match response == { message: 'Nenhum registro excluído' }

  @negativo
  Scenario: Eliminar un ID que no existe
    * karate.appendTo('creados', nuevo.id)
    Given path 'usuarios', generador.idInexistente()
    When method delete
    Then status 200
    And match response == { message: 'Nenhum registro excluído' }
