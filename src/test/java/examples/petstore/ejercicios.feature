Feature: Ejercicios Basicos

  Scenario: CP01 - Login exitoso
    Given url 'https://petstore.swagger.io/v2'
    And path '/user/login'
    And param username = 'admin'
    And param password = '1234'
    When method get
    Then status 200

  Scenario: CP02 - Crear order
    Given url 'https://petstore.swagger.io/v2'
    And path '/store/order'
    And request
    """
    {
      "id": 0,
      "petId": 0,
      "quantity": 0,
      "shipDate": "2026-02-25T01:59:56.180Z",
      "status": "placed",
      "complete": true
    }
    """
    When method post
    Then status 200



  Scenario: CP03 - Encontrar pet por status
    Given url 'https://petstore.swagger.io/v2'
    And path '/pet/findByStatus'
    And param status = 'available,pending,sold'
    When method get
    Then status 200


  Scenario: CP03 - Crear registro con variables
    * def bodyOrder =
     """
    {
      "id": 0,
      "petId": 0,
      "quantity": 0,
      "shipDate": "2026-02-25T01:59:56.180Z",
      "status": "placed",
      "complete": true
    }
    """
    Given url 'https://petstore.swagger.io/v2'
    And path '/store/order'
    * print bodyOrder
    And request bodyOrder
    When method post
    * print response
    * print 'Hola este es una prueba: {}', response
    Then status 200


  Scenario: Prueba de assert
    * def color  = 'red '
    * def num = 5
    
    Then assert color + num == 'red 5'


  Scenario: CP04 - Actualizar información mascota
    Given url 'https://petstore.swagger.io/v2'
    And path '/pet'
    And request
    """{
  "id": 0,
  "category": {
    "id": 0,
    "name": "string"
  },
  "name": "doggie",
  "photoUrls": [
    "string"
  ],
  "tags": [
    {
      "id": 0,
      "name": "string"
    }
  ],
  "status": "available"
}

    """
    When method post
    Then status 200
    And match response.category.name == 'dog'
    And match response.status == 'available'


Scenario: CP05 - Crear order
  Given url 'https://petstore.swagger.io/v2'
  And path '/store/order'
  And request
    """
    {
      "id": 0,
      "petId": 0,
      "quantity": 0,
      "shipDate": "2026-02-25T01:59:56.180Z",
      "status": "placed",
      "complete": true
    }
    """
  When method post
  Then status 200
  And match response.status == 'placed'
  And match response.complete == true
















