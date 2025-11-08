@sampleGetRequest
Feature: Sample GET API test
  Background:
  // Disable SSL verification:
  // This tells Karate to trust all SSL certificates — even if they are self-signed or expired.
  // Only use this for testing or in non-production environments. It defeats the purpose of SSL security.
    * configure ssl = true

    Given url 'https://restful-booker.herokuapp.com'

  #  Scenario: Get all ids
  #    And path '/booking'
  #    When method get
  #    Then status 200
  #    And print 'Get all ids Response:', response

  Scenario: Get id 1
    And path '/booking/4344'
    And header Accept = '*/*'
    And header Accept-Encoding = 'gzip, deflate, br'
    And header Cache-Control = 'no-cache'
    And header Connection = 'keep-alive'
    When method get
    Then status 200
    And print 'Get id 1 Response:', response
    And print 'firstname in the response is : ',response.firstname

