*** Settings ***
Documentation    DuckDuckGo Search Test Suite (Parameterized)
Resource         ../../resources/browser_setup.resource

Suite Setup      Open Browser To DuckDuckGo
Suite Teardown   Close Browser Session

*** Variables ***
${SEARCH_TERM}          Robot Framework
${EXPECTED_RESULT}      Robot Framework

*** Test Cases ***
Verify Home Page Title
    [Documentation]    Verify that DuckDuckGo homepage loads correctly.
    ${title}=    Get Title
    Should Contain    ${title}    DuckDuckGo
    Log To Console    ✅ Title check passed for: ${OUTPUT DIR}

Search For Given Term
    [Documentation]    Perform a search and confirm that the expected term appears.
    Wait Until Element Is Visible    //input[@name="q"]    10s
    Input Text    //input[@name="q"]    ${SEARCH_TERM}
    Press Keys    //input[@name="q"]    RETURN
    Wait Until Page Contains    ${EXPECTED_RESULT}    timeout=10s