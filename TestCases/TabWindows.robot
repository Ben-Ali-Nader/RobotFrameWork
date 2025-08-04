*** Settings ***
Library  SeleniumLibrary
*** Variables ***
${url}  http://demo.automationtesting.in/Windows.html
${browser}  chrome
*** Test Cases ***
TabWindows Test
    open browser  ${url}  ${browser}
    maximize browser window
    sleep  2
    click button  xpath=//*[@class='btn btn-info']
    sleep  2
    switch window  title=Frames & windows
    sleep  2
    switch window  title=Selenium
    sleep  2
    execute javascript  window.scrollBy(0,500);
    sleep  1
    execute javascript  window.scrollBy(0,-500);
    sleep  1
    execute javascript  window.scrollTo(0,document.body.scrollHeight)
    sleep  2
    execute javascript  window.scrollTo(0,0)
    sleep  2
*** Keywords ***
