@usuarios @buscar
Feature: GET /usuarios/{_id} - Buscar usuario por ID

  Background:
    * url baseUrl
    * call read('classpath:common/limpieza.feature')

  @smoke @positivo
  Scenario: Buscar un usuario existente
    * def nuevo = call read('classpath:common/crear-usuario.feature')
    * karate.appendTo('creados', nuevo.id)
    Given path 'usuarios', nuevo.id
    When method get
    Then status 200
    And match response == schemas.usuario
    And match response == karate.merge(nuevo.usuario, { _id: nuevo.id })

  @negativo
  Scenario: Buscar un ID que no existe
    Given path 'usuarios', generador.idInexistente()
    When method get
    Then status 400
    And match response == { message: 'Usuário não encontrado' }

  @negativo
  Scenario Outline: ID con formato inválido: <id>
    Given path 'usuarios', '<id>'
    When method get
    Then status 400
    And match response == { id: 'id deve ter exatamente 16 caracteres alfanuméricos' }

    Examples:
      | id                |
      | abc               |
      | 12345678901234567 |
      | 1234-5678-9012-34 |
