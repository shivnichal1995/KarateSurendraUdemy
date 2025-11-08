@readCsv
Feature: Data-driven testing using CSV in Karate

  Scenario: Validate user data from CSV
    * def data = read('testData.csv')
    * print 'CSV Data:', data

  Scenario: Validate user data from JSON
    * def data = read('testDataJson.json')
    * print 'JSON Data:', data
