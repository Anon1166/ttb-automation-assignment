*** Settings ***
Documentation     Test cases for the core features of the Minimal-Todo app.
Resource          ../resources/app_keywords.robot
Test Setup       Start Application
Suite Teardown    Close Down Application


*** Test Cases ***
TC_Delete_Item_002
    [Documentation]    Delete a To-Do Item.
    Add New Todo Item    Item to be deleted
    Verify Todo Item Exists In List    Item to be deleted
    Delete Todo Item    Item to be deleted
    Verify Todo Item Does Not Exist    Item to be deleted
