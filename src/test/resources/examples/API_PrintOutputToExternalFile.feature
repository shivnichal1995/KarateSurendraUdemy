@printOutputInExternalFile @parallel
Feature: Print to file demo

  Scenario: Example
    * def city = 'New York'
    * print 'City is:', city
    * karate.log('Logged city:', city)
    And karate.write(city,"output.txt")
