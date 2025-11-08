@scemaValidations1
Feature: Full Karate schema validation example with nested JSON and comments

  Scenario: Validate all schema options in one scenario

    # Sample nested JSON stored in a variable
    * def response =
      """
      {
        "id": 101,
        "name": "John Doe",
        "email": "john@example.com",
        "profile": {
          "age": 30,
          "gender": "male",
          "address": {
            "city": "New York",
            "zip": "10001"
          }
        },
        "roles": ["admin", "editor"],
        "metadata": {
          "created": "2023-10-01T10:00:00Z",
          "updated": "2023-10-10T12:30:00Z"
        },
        "extraField": "ignore this"
      }
      """

    # Matching the full response against expected schema using matchers
    * match response ==
      """
      {
        id: '#number',
        name: '#string',
        email: '#string',
        profile: {
          age: '#number',
          gender: '#string',
          address: {
            city: '#string',
            zip: '#string'
          }
        },
        roles: '#[] #string',
        metadata: {
          created: '#string',
          updated: '#string'
        },
        extraField: '#ignore',
        someField: '#notpresent'
      }
      """

    # Partial match - only check subset of keys
    * match response contains { name: 'John Doe', id: 101 }

    # Custom JavaScript-based matcher using #?
    * match response.id == '#? _ > 0'
    * match response.email == '#? _.includes("@")'

    # Check presence only
    * match response.email == '#present'

    # Check field is not present (fails if exists)
    * match response == '#? response.someField == null || response.someField === undefined'

