*** Settings ***
Documentation     Test cases for the core features of the Minimal-Todo app.
Resource          ../resources/app_keywords.robot
Test Setup       Start Application
Suite Teardown    Close Down Application


*** Test Cases ***
TC_Add_New_Item_001
    [Documentation]    Add a New To-Do Item.
    [Tags]             positive core-todo
    ${todo_text}=    Set Variable    My First Automated Todo
    Add New Todo Item    ${todo_text}
    Verify Todo Item Exists In List    ${todo_text}
