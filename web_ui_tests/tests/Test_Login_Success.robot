*** Settings ***
Documentation     Test scenarios for the-internet.herokuapp.com login page.
Resource          ../resources/login_keywords.robot


*** Test Cases ***
Login success
    [Documentation]    Verifies successful login with correct credentials.
    [Tags]             positive
    Open Login Page
    Attempt To Login    ${VALID_USERNAME}    ${VALID_PASSWORD}
    Verify Successful Login
    Logout From Secure Area
    [Teardown]    Close Browser