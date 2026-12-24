@usuarios @actualizar
Feature: PUT /usuarios/{_id} - Actualizar usuario

  Background:
    * url baseUrl
    * call read('classpath:common/limpieza.feature')
    * def original = call read('classpath:common/crear-usuario.feature')
    * karate.appendTo('creados', original.id)

  @smoke @positivo
  Scenario: Actualizar todos los datos de un usuario existente
    * def cambios = generador.usuario({ administrador: 'false' })
    Given path 'usuarios', original.id
    And request cambios
    When method put
    Then status 200
    And match response == { message: 'Registro alterado com sucesso' }

    Given path 'usuarios', original.id
    When method get
    Then status 200
    And match response == karate.merge(cambios, { _id: original.id })

  @positivo
  Scenario: Actualizar conservando el mismo email
    * def cambios = karate.merge(original.usuario, { nome: 'Nombre actualizado' })
    Given path 'usuarios', original.id
    And request cambios
    When method put
    Then status 200
    And match response == { message: 'Registro alterado com sucesso' }

  @positivo
  Scenario: PUT con un ID inexistente crea un usuario nuevo
    Given path 'usuarios', generador.idInexistente()
    And request generador.usuario()
    When method put
    Then status 201
    And match response == schemas.registroExitoso
    * karate.appendTo('creados', response._id)

  @negativo
  Scenario: No permite usar el email de otro usuario
    * def otro = call read('classpath:common/crear-usuario.feature')
    * karate.appendTo('creados', otro.id)
    Given path 'usuarios', original.id
    And request karate.merge(original.usuario, { email: otro.usuario.email })
    When method put
    Then status 400
    And match response == { message: 'Este email já está sendo usado' }

    # El registro original no debe haber cambiado
    Given path 'usuarios', original.id
    When method get
    Then status 200
    And match response.email == original.usuario.email

  @negativo
  Scenario Outline: No permite actualizar sin el campo <campo>
    * def cambios = generador.usuario()
    * remove cambios.<campo>
    Given path 'usuarios', original.id
    And request cambios
    When method put
    Then status 400
    And match response == { <campo>: '<campo> é obrigatório' }

    Examples:
      | campo         |
      | nome          |
      | email         |
      | password      |
      | administrador |
