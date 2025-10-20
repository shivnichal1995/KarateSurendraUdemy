Feature: Create booking

  Scenario:
    Given url 'https://restful-booker.herokuapp.com'
    And path 'booking'
    And header Accept = '*/*'
    And header Accept-Encoding = 'gzip, deflate, br'
    And header Cache-Control = 'no-cache'
    And header Connection = 'keep-alive'
    And request
      """
      {
        "firstname": "Jim",
        "lastname": "Brown",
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
    * def bookingId = response.bookingid
    * def result = { bookingId: bookingId }
