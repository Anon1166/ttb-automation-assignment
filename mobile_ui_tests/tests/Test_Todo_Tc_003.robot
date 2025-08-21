*** Settings ***
Documentation     Test cases for the core features of the Minimal-Todo app.
Resource          ../resources/app_keywords.robot
Test Setup       Start Application
Suite Teardown    Close Down Application


*** Test Cases ***
TC_Change_Theme_003
    [Documentation]    Change App Theme.
    [Tags]             positive settings
    Navigate To Settings
    Change Theme To Dark
    Navigate Back To Main Screen