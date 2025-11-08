@matchExamples
Feature: Match examples using sampleVariable

  Scenario: Various ways to match values in Karate

    * def sampleVariable =
      """
      {
        name: "John",
        age: 30,
        gender: "male",
        address: {
          city: "New York",
          zip: "10001"
        },
        tags: ["user", "admin"],
        accounts: [
          { id: 1, type: "savings" },
          { id: 2, type: "checking" }
        ]
      }
      """

    # 1. Direct key match
    * match sampleVariable.name == "John"
    * match sampleVariable.age == 30

    # 2. Nested key using dot notation
    * match sampleVariable.address.city == "New York"

    # 3. Partial match using 'contains'
    * match sampleVariable contains { gender: "male" }
    * match sampleVariable.address contains { zip: "10001" }

    # 4. Type checking with '#'
    * match sampleVariable.age == '#number'
    * match sampleVariable.name == '#string'
    * match sampleVariable.gender == '#present'
    * match sampleVariable.address.zip == '#notnull'

    # 5. Array match with 'each'
    * match each sampleVariable.accounts contains { id: '#number' }
    * match each sampleVariable.accounts contains { type: '#string' }

    # 6. Table-driven / full match
    * match sampleVariable.address ==
      """
      {
        city: "New York",
        zip: "10001"
      }
      """

    # 7. Using assert
    * assert sampleVariable.age > 25
    * assert sampleVariable.tags.length == 2

    # 8. Using JsonPath
    * match sampleVariable['address']['city'] == 'New York'

    # 9. Print for debug (embedded expression)
    * print 'User city is: ${sampleVariable.address.city}'
