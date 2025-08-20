*** Settings ***
Documentation     Test cases for the core features of the Minimal-Todo app.
Resource          ../resources/app_keywords.robot
Test Setup       Start Application
Suite Teardown    Close Down Application


*** Test Cases ***
TC_Add_New_Item_001
    [Documentation]    Add a New To-Do Item.
    Add New Todo Item    My First Automated Todo
    Verify Todo Item Exists In List    My First Automated Todo
