Feature: Autenticaciones

  Scenario: Autenticacion Basica
    * def credenciales = "admin:password123"
    * def encoded = Java.type('java.util.Base64').encoder.encodeToString(credenciales.getBytes())

    Given url "http://localhost:3000"
    And path "protected-basic"
    And header Authorization = 'Basic ' + encoded
    When method get
    Then status 200
    And match response == "Hello admin, you have accessed a protected endpoint!"

  Scenario: Autenticacion Basica con error
    * def credenciales = "admin:password1234"
    * def encoded = Java.type('java.util.Base64').encoder.encodeToString(credenciales.getBytes())

    Given url "http://localhost:3000"
    And path "protected-basic"
    And header Authorization = 'Basic ' + encoded
    When method get
    Then status 401
    And match response == "Unauthorized"


  Scenario: Bearer authentication
    Given url "http://localhost:3000"
    And path "login"
    And request {  "username": "automation"  }
    And method post
    And status 200
    And def accesToken = $.data.accessToken
    And path "protected-bearer"
    And header Authorization = "Bearer " +accesToken
    When method get
    Then status 200
    And match response == "Hello automation, you have accessed a protected endpoint!"