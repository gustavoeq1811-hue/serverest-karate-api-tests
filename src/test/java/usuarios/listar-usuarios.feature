@usuarios @listar
Feature: GET /usuarios - Listar usuarios

  Background:
    * url baseUrl
    * call read('classpath:common/limpieza.feature')
    * def nuevo = call read('classpath:common/crear-usuario.feature')
    * karate.appendTo('creados', nuevo.id)

  @smoke @positivo
  Scenario: Obtener la lista de todos los usuarios
    Given path 'usuarios'
    When method get
    Then status 200
    And match response == { quantidade: '#number', usuarios: '#[] schemas.usuario' }
    And match response.quantidade == response.usuarios.length
    And match response.usuarios[*]._id contains nuevo.id

  @positivo
  Scenario: Filtrar por email devuelve solo ese usuario
    Given path 'usuarios'
    And param email = nuevo.usuario.email
    When method get
    Then status 200
    And match response.quantidade == 1
    And match response.usuarios[0] == karate.merge(nuevo.usuario, { _id: nuevo.id })

  @positivo
  Scenario: Filtrar por perfil administrador
    Given path 'usuarios'
    And param administrador = 'true'
    When method get
    Then status 200
    And match each response.usuarios[*].administrador == 'true'

  @negativo
  Scenario: Filtrar por un email no registrado devuelve lista vacía
    Given path 'usuarios'
    And param email = generador.usuario().email
    When method get
    Then status 200
    And match response == { quantidade: 0, usuarios: [] }

  @negativo
  Scenario: Parámetro de búsqueda no permitido
    Given path 'usuarios'
    And param inexistente = 'x'
    When method get
    Then status 400
    And match response == { inexistente: 'inexistente não é permitido' }
