*** Settings ***
Library  SeleniumLibrary
*** Variables ***
${url}  http://demowebshop.tricentis.com/register
${browser}  chrome
*** Test Cases ***
ImpliciteWait Test
    ${ImplicitWait}=  get selenium implicit wait
    log to console  ${ImplicitWait}
    open browser  ${url}  ${browser}
    maximize browser window
    set selenium implicit wait  10
    sleep  2
    input text  id:FirstNamee  ferhat
    input text  id:LastName  kaabeche
    sleep  2
    ${ImplicitWait}=  get selenium implicit wait
    log to console  ${ImplicitWait}
*** Keywords ***
