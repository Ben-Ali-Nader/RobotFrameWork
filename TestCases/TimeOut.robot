*** Settings ***
Library  SeleniumLibrary

*** Variables ***
${url}  http://demowebshop.tricentis.com/register
${browser}  chrome
*** Test Cases ***
TimeOut Test
    ${time}=  get selenium timeout
    log to console  ${time}
    open browser  ${url}  ${browser}
    maximize browser window
    sleep  2
    set selenium timeout  10
    wait until page contains  Registerr
    input text  id:FirstName  ferhat
    sleep  2

    ${time}=  get selenium timeout
    log to console  ${time}




*** Keywords ***
