Feature: Crear una mascota

  Background:
    * url baseUrl
    * path 'pets'

  Scenario: Crear un perro
    Given request {  "name": "Tecoson",  "type": "Perrote",  "age": 20  }
    And print "La url es: ", baseUrl
    And print "El apiKey es: ", apiKey
    When method post
    Then status 201
    And match response == {"status": "success",  "message": "Pet created",  "data": {  "id": #number,  "name": #string,  "type": #string,  "age": #number  }} ##jajaj
    And match $.message contains "created"


  Scenario: Buscar una mascota

    Given request {  "status": "success",  "message": "Pet found",  "data": {  "id": 1771350329229,  "name": "Teco",  "type": "Perro",  "age": 10  }  }
    When method get
    Then status 200

  Scenario: Buscar mascota con pre condicion

    Given request {  "name": "Teco",  "type": "Perro",  "age": 10  }
    And method post
    And status 201
    And def petId = $.data.id
    When url "http://localhost:3000/pets/" + petId
    And method get
    Then status 200

  Scenario: Cambiar mascota con pre condicion y asersiones

    Given request {  "name": "Teco",  "type": "Perro",  "age": 10  }
    And method post
    And status 201
    And def petId = $.data.id
    When url "http://localhost:3000/pets/" + petId
    And request {  "name": "Bingo8",  "type": "Perro",  "age": 1  }
    And method put
    Then status 200
    And match $.data.name == "Bingo8"
    And match $.data.age == 1

  Scenario: Cambiar nombre de mascota con pre condicion y asersiones

    Given request {  "name": "Teco",  "type": "Perro",  "age": 10  }
    And method post
    And status 201
    And def petId = $.data.id
    When url "http://localhost:3000/pets/" + petId
    And request {  "name": "Chonchi" }
    And method patch
    Then status 200
    And match $.data.name == "Chonchi"

  Scenario: Eliminar mascota con pre condicion y asersiones

    Given request {  "name": "Teco",  "type": "Perro",  "age": 10  }
    And method post
    And status 201
    And def petId = $.data.id
    When url "http://localhost:3000/pets/" + petId
    And method delete
    Then status 204


  Scenario: Crear un perro leyendo un archivo externo
    * def createANewPetRequest = read('classpath:requests/createANewPet.json')
    * def petCreacionRespuesta = read('classpath:responses/petCreationResponse.json')

    Given request createANewPetRequest
    And print "La url es: ", baseUrl
    And print "El apiKey es: ", apiKey
    When method post
    Then status 201
    And match response == petCreacionRespuesta
    And match $.message contains "created"


