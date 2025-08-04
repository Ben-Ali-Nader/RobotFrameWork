*** Settings ***
Library  SeleniumLibrary
*** Variables ***
${url}  https://www.google.com/
${url1}  https://www.bing.com/
${browser}  chrome
*** Test Cases ***
MultipleBrowsers Test
    open browser  ${url}  ${browser}
    maximize browser window
    sleep  2

    open browser  ${url1}  ${browser}
    maximize browser window
    sleep  2

    switch browser  1
    ${title}=  get title
    log to console  ${title}
    sleep  2

    switch browser  2
    ${title2}=  get title
    log to console   ${title2}
    sleep  2
*** Keywords ***
