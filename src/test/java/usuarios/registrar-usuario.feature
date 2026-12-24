@usuarios @registrar
Feature: POST /usuarios - Registrar usuario

  Background:
    * url baseUrl
    * call read('classpath:common/limpieza.feature')

  @smoke @positivo
  Scenario Outline: Registrar un usuario válido con administrador = <administrador>
    * def usuario = generador.usuario({ administrador: '<administrador>' })
    Given path 'usuarios'
    And request usuario
    When method post
    Then status 201
    And match response == schemas.registroExitoso
    * def id = response._id
    * karate.appendTo('creados', id)

    Given path 'usuarios', id
    When method get
    Then status 200
    And match response == karate.merge(usuario, { _id: id })

    Examples:
      | administrador |
      | true          |
      | false         |

  @negativo
  Scenario: No permite registrar un email ya usado
    * def existente = call read('classpath:common/crear-usuario.feature')
    * karate.appendTo('creados', existente.id)
    Given path 'usuarios'
    And request generador.usuario({ email: existente.usuario.email })
    When method post
    Then status 400
    And match response == { message: 'Este email já está sendo usado' }

  @negativo
  Scenario: Cuerpo vacío informa todos los campos obligatorios
    Given path 'usuarios'
    And request {}
    When method post
    Then status 400
    And match response ==
      """
      {
        nome: 'nome é obrigatório',
        email: 'email é obrigatório',
        password: 'password é obrigatório',
        administrador: 'administrador é obrigatório'
      }
      """

  @negativo
  Scenario Outline: Validación de campo: <caso>
    * def usuario = generador.usuario()
    * set usuario.<campo> = <valor>
    Given path 'usuarios'
    And request usuario
    When method post
    Then status 400
    And match response == { <campo>: "<mensaje>" }

    Examples:
      | caso                        | campo         | valor             | mensaje                                 |
      | nombre vacío                | nome          | ''                | nome não pode ficar em branco           |
      | email vacío                 | email         | ''                | email não pode ficar em branco          |
      | email con formato inválido  | email         | 'correo-invalido' | email deve ser um email válido          |
      | password vacío              | password      | ''                | password não pode ficar em branco       |
      | password numérico           | password      | 12345             | password deve ser uma string            |
      | administrador no permitido  | administrador | 'si'              | administrador deve ser 'true' ou 'false' |
      | campo no esperado           | edad          | '30'              | edad não é permitido                    |

  @negativo
  Scenario: Cuerpo que no es un JSON válido
    Given path 'usuarios'
    And header Content-Type = 'application/json'
    And request 'esto no es un json'
    When method post
    Then status 400
    And match response == schemas.mensaje
