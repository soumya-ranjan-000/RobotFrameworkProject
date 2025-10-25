*** Settings ***
Library    SeleniumLibrary
Library    String


*** Variables ***
${BROWSER}    chrome
${URL}        https://ecommerce-playground.lambdatest.io/index.php



*** Test Cases ***
Register New User And Login
    Navigate To Homepage
    Navigate To Registration Page
    ${temp_firstname}=    Generate Random String    8    [LETTERS]
    ${temp_lastname}=     Generate Random String    8    [LETTERS]
    ${temp_email}=        Generate Random String    5    [LETTERS]
    Fill The Registration Form    ${temp_firstname}    ${temp_lastname}    ${temp_email}@xyz.com    1234567890    TempPass123
    Logout User
    Navigate To Login Page
    Login User    ${temp_email}@xyz.com    1234567890
    Close All Browsers

















*** Keywords ***
Navigate To Homepage
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window

Navigate To Registration Page
    Click Element    xpath://header//span[contains(text(),'My account')]
    Sleep    2s
    Page Should Contain    New Customer
    Click Element    xpath://h2[text()='New Customer']/../a[text()='Continue']
    Sleep    2s
    Page Should Contain    Register Account

Fill The Registration Form
    [Arguments]    ${firstname}    ${lastname}    ${email}    ${telephone}    ${password}
    Input Text    firstname    ${firstname}
    Input Text    lastname    ${lastname}
    Input Text    email    ${email}
    Input Text    telephone    ${telephone}
    Input Text    password    ${password}
    Input Text    confirm    ${password}
    Click Element    xpath://input[@name='agree']/../label
    Click Button    xpath://input[@value='Continue']
    Sleep    4s
    Page Should Contain    Your Account Has Been Created!
    Log To Console    "Registration Successfull."

Navigate To Login Page
    Click Link    //a[contains(text(),'Login')]
    Sleep    3s

Login User
    [Arguments]    ${email}    ${password}
    Input Text    input-email    ${email}
    Input Text    input-password    ${password}
    Click Button    xpath://input[@value='Login']
    Sleep    5s
    Page Should Contain    My Account
    Log To Console    "Login Successfull."

Logout User
    Click Link    //a[contains(text(),'Logout')]
    Sleep    3s
    Page Should Contain    Account Logout
    Log To Console    Logout Successfull