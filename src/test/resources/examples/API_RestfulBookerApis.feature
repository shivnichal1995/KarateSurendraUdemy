@restfulBookerApiAsserions
Feature: Restful booker api assertions

  Background:
    # Call another feature file
    * def createBookingResult = callonce read('API_PostCreateBooking.feature')
    * def bookingId = createBookingResult.bookingId
    * print 'Booking ID:', bookingId

  # 1) Assert booking id is not null
  Scenario: Verify booking ID
    * match bookingId != null

  Scenario: Get booking by ID
    Given url 'https://restful-booker.herokuapp.com'
    And path 'booking', bookingId
    And header Accept = '*/*'
    And header Accept-Encoding = 'gzip, deflate, br'
    And header Cache-Control = 'no-cache'
    And header Connection = 'keep-alive'
    When method get
    # ------------------------------------------------------------------------------------------------------------------
    # 2) Assert status code
    Then status 200

    # ------------------------------------------------------------------------------------------------------------------
    # 3) Assert data types of all the field in the response or schema of a response
    * match response ==
      """
      {
    firstname: #string,
    lastname: #string,
    totalprice: #number,
    depositpaid: #boolean,
    bookingdates: {
    checkin: #string,
    checkout: #string
    },
    additionalneeds: #string
    }
    """
    # ------------------------------------------------------------------------------------------------------------------
    # 4) Assert exact response
    * match response ==
      """
      {
        firstname: 'Jim',
        lastname: 'Brown',
        totalprice: 111,
        depositpaid: true,
        bookingdates: {
          checkin: '2018-01-01',
          checkout: '2019-01-01'
        },
        additionalneeds: 'Breakfast'
      }
      """
    # ------------------------------------------------------------------------------------------------------------------
    # 5) Assert Values in response
    * match response.firstname == 'Jim'
    # ------------------------------------------------------------------------------------------------------------------
    # 6) Asser data type of each value
    * match response.firstname == '#string'
    # ------------------------------------------------------------------------------------------------------------------
    # 7) Assert key existence
    * match response contains { firstname: '#present', bookingdates: '#present' }
    * match response.bookingdates contains { checkin: '#present', checkout: '#present' }
    # 8) Assert response header
    Then match header Content-Type contains 'application/json'




  # notes --------------------------------------------------------------------------------------------------------------

  # Difference between call and call once:
  # Call: Always executes the called feature file (or JS function) every time it is encountered.
  # * def result1 = call read('API_PostCreateBooking.feature')
  # * def result2 = call read('API_PostCreateBooking.feature')  // runs again

  # callonce: Executes the called feature only once, even if used multiple times in the same test context (e.g., Background or Scenario Outline loop).
  # * def result1 = callonce read('API_PostCreateBooking.feature')
  # * def result2 = callonce read('API_PostCreateBooking.feature')  // NOT run again, result is reused


