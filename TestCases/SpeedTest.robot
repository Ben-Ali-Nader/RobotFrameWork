*** Settings ***
Library  SeleniumLibrary
*** Variables ***
${url}  http://demowebshop.tricentis.com/register
${browser}  chrome
*** Test Cases ***
Speed Test
    ${speed}=  get selenium speed
    log to console  ${speed}
    open browser  ${url}  ${browser}
    maximize browser window
    sleep  2
    set selenium speed  2
    input text  id:FirstName  ferhat
    input text  id:LastName  kaabeche
    sleep  2
    ${speed}=  get selenium speed
    log to console  ${speed}
*** Keywords ***
