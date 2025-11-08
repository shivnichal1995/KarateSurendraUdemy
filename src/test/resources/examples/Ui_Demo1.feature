@ui1
Feature: Verify ui browser launch

  Background:
    * configure driver = {type:'chrome',headless:false, timeout: 15000}

  Scenario: open any web app
    Given driver 'http://the-internet.herokuapp.com/login'
    * maximize()
    And waitFor('#username')
    And input('#username','tomsmith')
    And input('#password','SuperSecretPassword!')
    And click("//button[@type='submit']")
    And delay(2000)
    And waitFor("//*[contains(text(),'You logged into a secure area!')]")
    * def title = driver.title
    * print "Title is:-> ",title
    * match title == 'The Internet'
    * def currentUrl = driver.url
    * print "Url is:-> ",currentUrl


  #Browser Control Actions
  #Command	Description	Example
  #driver <url>	  Opens a URL in a browser	      Given driver 'https://example.com'
  #reload()	      Reloads the current page	      * reload()
  #back()	      Go back in browser history	  * back()
  #forward()	  Go forward in browser history	  * forward()
  #maximize()	  Maximizes browser window	      * maximize()
  #minimize()	  Minimizes browser window	      * minimize()
  #fullscreen()	  Makes window full-screen	      * fullscreen()
  #close()	      Closes current tab or browser	  * close()
  #quit()	      Quits the browser session	      * quit()