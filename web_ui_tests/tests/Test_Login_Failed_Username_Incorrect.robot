*** Settings ***
Documentation     Test scenarios for the-internet.herokuapp.com login page.
Resource          ../resources/login_keywords.robot


*** Test Cases ***

Login failed - Username not found
    [Documentation]    Verifies login fails with non-existent username.
    [Tags]             negative
    Open Login Page
    Attempt To Login    ${INVALID_USERNAME}    ${INVALID_PASSWORD}
    Verify Failed Login    ${ERROR_MSG_INVALID_USERNAME}
    [Teardown]    Close Browser