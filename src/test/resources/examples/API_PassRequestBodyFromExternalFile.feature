@readReqBodyFromExternalJson
Feature: Create booking

  Scenario: Create a booking with dynamic first and last name
    # Read values passed at runtime or set defaults
    * def firstname = karate.properties['firstname'] || 'Jim'
    * def lastname = karate.properties['lastname'] || 'Brown'

    * print 'Firstname:', firstname
    * print 'Lastname:', lastname

    # Read request body from external file
    * def requestBody = read('CreateBookingRequestBody.json')

    Given url 'https://restful-booker.herokuapp.com'
    And path 'booking'
    And header Accept = '*/*'
    And header Accept-Encoding = 'gzip, deflate, br'
    And header Cache-Control = 'no-cache'
    And header Connection = 'keep-alive'
    And request requestBody
    When method post
    Then status 200

    * def bookingId = response.bookingid
    * print 'Booking ID:', bookingId
