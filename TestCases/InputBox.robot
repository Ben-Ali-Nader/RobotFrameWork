*** Settings ***
Library  SeleniumLibrary

*** Variables ***
${url}  https://opensource-demo.orangehrmlive.com/web/index.php/auth/login
${browser}  chrome
*** Test Cases ***
Test InputBox
    open browser  ${url}  ${browser}
    sleep  2
    maximize browser window
    title should be  OrangeHRM
    sleep  2
    ${"username"}  set variable  name:username
    element should be visible  ${"username"}
    element should be enabled  ${"username"}
    element should not be visible  ${"username"}
    input text  ${"username"}  ferhat
    sleep  3
*** Keywords ***
