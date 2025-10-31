*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${ENV}          QA
${QA_URL}       https://duckduckgo.com
${PROD_URL}     https://duckduckgo.com

*** Keywords ***
Get Base URL
    [Documentation]    Return environment-specific base URL
    ${url}=    Run Keyword If    '${ENV}' == 'PROD'    Set Variable    ${PROD_URL}
    ...    ELSE    Set Variable    ${QA_URL}
    RETURN    ${url}

Open DuckDuckGo
    ${url}=    Get Base URL
    Open Browser    ${url}    chrome
    Maximize Browser Window
    Set Selenium Speed    0.3s