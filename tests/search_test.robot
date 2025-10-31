*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${URL}           https://www.google.com
${BROWSER}       Chrome
${SEARCH_TERM}   Robot Framework

*** Test Cases ***
Search For Robot Framework
    [Documentation]    Open Google, search for Robot Framework, and verify results load
    Open Browser    ${URL}    ${BROWSER}
    Wait Until Element Is Visible    name=q    10s
    Input Text    name=q    ${SEARCH_TERM}
    Press Keys    name=q    RETURN
    Wait Until Page Contains    ${SEARCH_TERM}    10s
    Title Should Be    ${SEARCH_TERM}
    [Teardown]    Close Browser