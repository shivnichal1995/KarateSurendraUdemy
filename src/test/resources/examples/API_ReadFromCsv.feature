@readFromCsv
Feature: Read data from CSV example

  Scenario: Read CSV and loop through data
    # Read CSV file
    * def users = read('testData.csv')

    # Print all data
    * print 'All users:', users

    # Loop through each row
    * each user in users
    * print 'Username:', user.username, 'Password:', user.password
