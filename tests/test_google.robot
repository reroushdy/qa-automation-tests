*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${URL}     https://www.google.com

*** Test Cases ***
Open Google And Verify Title
    [Documentation]    Open Google and verify that the title contains 'Google'
    Open Browser    ${URL}    Chrome
    Title Should Be    Google
    Sleep    2s
    Close Browser