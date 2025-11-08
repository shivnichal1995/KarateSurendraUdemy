@callJavaFile
Feature: Call external Java class to add two numbers

  Scenario: Add two numbers using external Java file
    * def Calculator = Java.type('examples.Calculator')
    * def result = Calculator.add(10, 20)
    * print 'The result is:', result
    * match result == 30
