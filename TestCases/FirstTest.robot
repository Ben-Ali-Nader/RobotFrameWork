*** Settings ***
Library  SeleniumLibrary
*** Variables ***
${url}  https://opensource-demo.orangehrmlive.com/web/index.php/auth/login
${browser}  chrome


*** Test Cases ***
Login Test
    open browser  ${url}  ${browser}
    sleep   3 seconds
    maximize browser window
    sleep  2
    LoginApp
    sleep  3


*** Keywords ***
LoginApp
    input text  name:username  Admin
    input text  name:password  admin123
    click element  css=[type='submit']