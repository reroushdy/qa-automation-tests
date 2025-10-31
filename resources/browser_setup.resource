*** Settings ***
Library    SeleniumLibrary
Resource   variables.resource

*** Keywords ***
Open Browser To DuckDuckGo
    Open Browser    about:blank    chrome    options=add_argument("--disable-blink-features=AutomationControlled")
    Go To    https://duckduckgo.com
    Maximize Browser Window
    Set Selenium Speed    0.3s

Close Browser Session
    Close All Browsers