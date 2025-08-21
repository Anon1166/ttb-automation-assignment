*** Settings ***
Documentation     Test scenarios for the-internet.herokuapp.com login page.
Resource          ../resources/login_keywords.robot


*** Test Cases ***

Login failed - Password incorrect
    [Documentation]    Verifies login fails with incorrect password.
    [Tags]             negative
    Open Login Page
    Attempt To Login    ${VALID_USERNAME}    ${INVALID_PASSWORD}
    Verify Failed Login    ${ERROR_MSG_INVALID_PASSWORD}
    [Teardown]    Close Browser
