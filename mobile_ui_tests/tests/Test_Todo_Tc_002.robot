*** Settings ***
Documentation     Test cases for the core features of the Minimal-Todo app.
Resource          ../resources/app_keywords.robot
Test Setup       Start Application
Suite Teardown    Close Down Application


*** Test Cases ***
TC_Delete_Item_002
    [Documentation]    Delete a To-Do Item.
    [Tags]             positive core-todo
    ${todo_text}=    Set Variable    Item to be deleted
    Add New Todo Item    ${todo_text}
    Verify Todo Item Exists In List    ${todo_text}
    Delete Todo Item    ${todo_text}
    Verify Todo Item Does Not Exist    ${todo_text}
