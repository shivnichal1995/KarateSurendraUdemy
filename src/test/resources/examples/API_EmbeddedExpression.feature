@embeddedExpressionExample
Feature: Embedded expressions examples

  Scenario:
    Given url 'https://restful-booker.herokuapp.com'
    And path 'booking'
    And header Accept = '*/*'
    And header Accept-Encoding = 'gzip, deflate, br'
    And header Cache-Control = 'no-cache'
    And header Connection = 'keep-alive'

    And def firstName = 'tony'
    And def lastName = 'stark'
    And request
      """
      {
        "firstname": "#(firstName)",
        "lastname": "#(lastName)",
        "totalprice": 111,
        "depositpaid": true,
        "bookingdates": {
          "checkin": "2018-01-01",
          "checkout": "2019-01-01"
        },
        "additionalneeds": "Breakfast"
      }
      """
    When method post
    Then status 200
    * print 'Response:-> ',response

    # #(variableName) is Used inside JSON/XML templates.
    # Replaces the placeholder with the value of the variable and formats it correctly depending on its type (string, number, boolean, etc.).
    # Commonly used in request payloads.