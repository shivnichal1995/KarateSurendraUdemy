@getAllBookingIds
Feature: Restful booker api assertions

  Background:
    * url 'https://restful-booker.herokuapp.com'
  Scenario: Verify booking ID
    Given path 'booking'
    And header Accept = '*/*'
    And header Accept-Encoding = 'gzip, deflate, br'
    And header Cache-Control = 'no-cache'
    And header Connection = 'keep-alive'
    When method get
    Then status 200
    * match each response == { bookingid: '#number' }

