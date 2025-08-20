*** Settings ***
Library    AppiumLibrary

*** Variables ***
${FAB_ADD_TODO}          id=addToDoItemFAB
${EDIT_TEXT_TODO}        id=userToDoEditText
${FAB_SAVE_TODO}         id=makeToDoFloatingActionButton

*** Keywords ***
Start Application
    [Documentation]    Opens the Minimal-Todo application on the emulator.
    Open Application    http://localhost:4723
    ...                 platformName=Android
    ...                 platformVersion=7.0
    ...                 deviceName=emulator-5554
    ...                 app=${CURDIR}/../app/Minimal-Todo.apk
    ...                 automationName=Uiautomator2
    ...                 appPackage=com.avjindersinghsekhon.minimaltodo
    ...                 appActivity=com.example.avjindersinghsekhon.toodle.MainActivity
    Wait Until Page Contains Element    ${FAB_ADD_TODO}    timeout=15s

Close Down Application
    [Documentation]    Closes application Minimal-Todo.
    Close Application

Add New Todo Item
    [Arguments]    ${todo_text}
    Wait Until Page Contains Element    ${FAB_ADD_TODO}
    Click Element                     ${FAB_ADD_TODO}
    Wait Until Page Contains Element    ${EDIT_TEXT_TODO}
    Input Text                        ${EDIT_TEXT_TODO}    ${todo_text}
    Click Element                     ${FAB_SAVE_TODO}
    Wait Until Page Contains Element    ${FAB_ADD_TODO}    timeout=10s

Verify Todo Item Exists In List
    [Arguments]    ${todo_text}
    Wait Until Page Contains    ${todo_text}    timeout=5s
    Page Should Contain Text      ${todo_text}

Delete Todo Item
    [Arguments]    ${todo_text}
    ${locator}=    Set Variable    xpath=//android.widget.TextView[@text='${todo_text}']/..

    ${location}=    Get Element Location    ${locator}
    ${size}=        Get Element Size        ${locator}

    ${start_x}=     Evaluate    ${location}[x] + ${size}[width] * 0.9
    ${y_level}=     Evaluate    ${location}[y] + ${size}[height] / 2
    ${end_x}=       Evaluate    ${location}[x] + ${size}[width] * 0.1

    Swipe    start_x=${start_x}    start_y=${y_level}    end_x=${end_x}    end_y=${y_level}

    Sleep    3s

Verify Todo Item Does Not Exist
    [Arguments]    ${todo_text}
    Wait Until Page Does Not Contain    ${todo_text}    timeout=5s
    Page Should Not Contain Text           ${todo_text}

Navigate To Settings
    Click Element    xpath=//android.widget.ImageView[@content-desc='More options']
    Click Element    xpath=//android.widget.TextView[@text='Settings']

Change Theme To Dark
    Sleep    1s
    Wait Until Element Is Visible    xpath=//android.widget.TextView[@text='Night mode is off']    timeout=5s
    Click Element    xpath=//android.widget.TextView[@text='Night Mode']
    Wait Until Element Is Visible    xpath=//android.widget.TextView[@text='Night mode is on']    timeout=5s

Navigate Back To Main Screen
    Press Keycode    4
    Wait Until Page Contains Element    ${FAB_ADD_TODO}