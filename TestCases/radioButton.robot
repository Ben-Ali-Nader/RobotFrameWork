*** Settings ***
Library  SeleniumLibrary

*** Variables ***

${url}  https://bookonwardticket.com/dummy-ticket/?gad_source=1&gclid=CjwKCAjwvKi4BhABEiwAH2gcw2CSO2v2Er6dSuiTbHtDGrSte66Zsa9eupauYKLdUSCAOz6zqIFErhoCLWUQAvD_BwE
${browser}  chrome
${url1}  https://the-internet.herokuapp.com/checkboxes
*** Test Cases ***
RadioButton Test
    open browser  ${url}  ${browser}
    maximize browser window
    sleep  2
    select radio button  dummy-payment  PayPal
    sleep  3

CheckBox Test
    open browser  ${url1}  ${browser}
    maximize browser window
    sleep  2
    select checkbox  xpath=//form[@id='checkboxes']/input[1]
    sleep  3
    checkbox should be selected  xpath=//form[@id='checkboxes']/input[1]
    sleep  2
    unselect checkbox   xpath=//form[@id='checkboxes']/input[2]
    sleep  2
    checkbox should not be selected  xpath=//form[@id='checkboxes']/input[2]
*** Keywords ***
