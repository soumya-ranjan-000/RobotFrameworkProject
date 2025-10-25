*** Settings ***
Library    String
Library    SeleniumLibrary

*** Test Cases ***
Create A Random String
    Navigate To Homepage
    Log To Console    We are going to generate a random string
    Generate Random String  10
    Log To Console    We finished generating a random string
    Teardown

*** Keywords ***
Navigate To Homepage
    Open Browser    https://testautomationpractice.blogspot.com/    chrome
    Maximize Browser Window
Teardown
    Close All Browsers    
  