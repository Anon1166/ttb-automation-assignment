*** Settings ***
Library           SeleniumLibrary


*** Variables ***
${BROWSER}           Chrome
${LOGIN_URL}         http://the-internet.herokuapp.com/login
${VALID_USERNAME}    tomsmith
${VALID_PASSWORD}    SuperSecretPassword!
${INVALID_USERNAME}  tomholland
${INVALID_PASSWORD}  Password!
${ERROR_MSG_INVALID_PASSWORD}    Your password is invalid!
${ERROR_MSG_INVALID_USERNAME}    Your username is invalid!


*** Keywords ***
Open Login Page
    Open Browser    ${LOGIN_URL}    ${BROWSER}
    Wait Until Page Contains Element    id:username    timeout=5s
    Page Should Contain    Login Page

Attempt To Login
    [Arguments]    ${username}    ${password}
    Input Text    id:username    ${username}
    Input Text    id:password    ${password}
    Click Button    css:button[type="submit"]

Verify Successful Login
    Wait Until Page Contains Element    css:.flash.success    timeout=5s
    Page Should Contain    You logged into a secure area!

Logout From Secure Area
    Click Link    css:a.button[href="/logout"]
    Wait Until Page Contains    You logged out of the secure area!
    Page Should Contain    Login Page

Verify Failed Login
    [Arguments]    ${expected_message}
    Wait Until Page Contains Element    css:.flash.error    timeout=5s
    Page Should Contain    ${expected_message}