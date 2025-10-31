*** Settings ***
Library    SeleniumLibrary

*** Test Cases ***
Open Example Page
    Open Browser    https://example.com    chrome
    Title Should Be    Example Domain
    Close Browser