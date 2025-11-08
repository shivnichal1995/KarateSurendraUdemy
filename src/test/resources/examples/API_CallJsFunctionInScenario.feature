@callJsFunction @parallel
Feature: Call JS function example

  Scenario: Write multiple results
    * def add = function(a, b){ return a + b }
    * def result = add(5, 10)
    * def sub = function(a, b){ return a - b }
    * def newResult = sub(15, 2)

    # Collect everything in one string
    * def output = 'result: ' + result + '\nnewResult: ' + newResult
    * print output
    * karate.write(output, 'output.txt')
