@uiWildCardLocators
Feature: Verify ui browser launch

  Background:
    * configure driver = {type:'chrome',headless:false, timeout: 5000}

  Scenario: open any web app
    Given driver 'http://the-internet.herokuapp.com/login'
    * waitFor('#username')
    * input('#username','tomsmith')
    * input('#password','SuperSecretPassword!')
    * click("//button[@type='submit']")
    #* delay(2000)
    * waitFor("//*[contains(text(),'You logged into a secure area!')]")
    # smart locator
    * waitFor("{}Elemental Selenium")


  # examples of smart locators:
  #    * waitFor("{}Image")     # text ends with "Image"
  #    * waitFor("{Loading}")   # text contains "Loading"
  #    * waitFor("Welcome{}")   # text starts with "Welcome"
  #    * waitFor("{}Next{}")    # text contains "Next" (same as {Next})


  #    Friendly Locator	Example	Meaning
  #    rightOf()	input("Password") rightOf("Username")	element to the right
  #    leftOf()	    click("Cancel") leftOf("Submit")	    element to the left
  #    above()	    click("Label") above("Password")	    element above
  #    below()	    input("Password") below("Username")	    element below
  #    near()	    click("Help") near("Password")	        element close to
  #    inside()	    input("Email") inside("#form")	        element inside container