*** Settings ***
Documentation     DuckDuckGo Search Tests (Environment-Aware)
Resource          ../../resources/environment.resource
Resource          ../../resources/duckduckgo_keywords.resource
Suite Setup       Open DuckDuckGo
Suite Teardown    Close Browser Session
Test Teardown     Capture Page Screenshot

*** Test Cases ***
Verify Home Page Title
    ${title}=    Get Title
    Should Contain    ${title}    DuckDuckGo

Search Multiple Terms
    [Template]    Search For Term
    Robot Framework
    Data Quality
    Automation Testing