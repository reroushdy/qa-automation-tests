*** Settings ***
Library    SeleniumLibrary

*** Keywords ***
Search For Term
    [Arguments]    ${term}
    Input Text    xpath=//input[@name="q"]    ${term}
    Press Keys    xpath=//input[@name="q"]    ENTER
    Wait Until Page Contains    ${term}    timeout=10s

Close Browser Session
    Close All Browsers