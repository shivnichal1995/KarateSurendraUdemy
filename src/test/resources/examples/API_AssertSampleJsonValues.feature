Feature: Validate key counts in complex JSON with simple and array values

  Scenario: Assert number of keys in array objects within a larger JSON object

    # Define a JSON object with simple keys and two JSON arrays
    * def complexJson =
      """
      {
        "status": "success",
        "timestamp": "2025-10-10T12:00:00Z",
        "users": [
          { "id": 1, "name": "User_Alice", "age": 25 },
          { "id": 2, "name": "User_Bob", "age": 30, "city": "New York" }
        ],
        "products": [
          { "product": "Laptop", "price": 1200, "brand": "Dell", "stock": 50 },
          { "product": "Phone", "price": 800, "brand": "Samsung" }
        ]
      }
      """

    # Assert top-level simple keys exist
    * match complexJson.status == 'success'
    * match complexJson.timestamp == '2025-10-10T12:00:00Z'

    # Match no of keys in users array
    * match complexJson.users == "#[2]"

    # Match user  arrays first entry has 3 values
    * def user0 = complexJson.users[0]
    * def user0KeyCount = karate.sizeOf(Object.keys(user0))
    * match user0KeyCount == 3

    # Match every name in the user array contains 'User_'
    And match each complexJson.users[*].name contains "User_"



