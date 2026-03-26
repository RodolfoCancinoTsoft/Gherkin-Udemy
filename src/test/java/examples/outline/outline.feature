Feature: Crear varias mascotas

  Background:
    * url baseUrl
    * path 'pets'

  Scenario Outline: Crear varias mascotas
    Given request {  "name": "#(name)",  "type": "#(type)",  "age": #(parseInt(age))  }
    And print "La url es: ", baseUrl
    And print "El apiKey es: ", apiKey
    When method post
    Then status 201
    And match response == {"status": "success",  "message": "Pet created",  "data": {  "id": #number,  "name": #string,  "type": #string,  "age": #number  }} ##jajaj
    And match $.message contains "created"

    Examples:
      | name     | type      | age |
      | chonchi  | gata      | 10  |
      | chuquis  | enferma   | 5   |
      | blanquis | tranquila | 8   |
      | negris   | conchito  | 3   |
      | tecoson  | perrosqui | 15  |


  Scenario Outline: Crear varias mascotas con <description>
    Given request {  "name": "<name>",  "type": "<type>",  "age": <age>  }
    And print "La url es: ", baseUrl
    And print "El apiKey es: ", apiKey
    When method post
    Then status <expectedStatus>
    And match response == {"status": "success",  "message": "Pet created",  "data": {  "id": #number,  "name": #string,  "type": #string,  "age": #number  }} ##jajaj
    And match $.message contains "<expectedMessage>"

    Examples:
      | name           | type      | age | description           | expectedStatus | expectedMessage |
      | chonchi 1414   | gata      | 10  | string +numero        | 201            | Pet created     |
      | chuquis ()&%%  | enferma   | 5   | string +simbolos      | 201            | Pet created     |
      | blanquis 15651 | tranquila | 8   | string +numero        | 201            | Pet created     |
      | negris   -{{-  | conchito  | 3   | string +simbolos      | 201            | Pet created     |
      | tecoson  .25   | perrosqui | 15  | string + punto numero | 200            | Pet created     |