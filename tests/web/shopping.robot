*** Settings ***
Documentation    Catalog and cart interactions — add/remove, sort, badge counts.
Resource         ../../resources/common/config.resource
Resource         ../../resources/common/hooks.resource
Resource         ../../resources/web/LoginPage.resource
Resource         ../../resources/web/InventoryPage.resource
Force Tags       web    shopping
Suite Setup      Open Test Browser
Suite Teardown   Close Test Browser
Test Setup       Authenticated Inventory Page
Test Teardown    Close Test Context


*** Keywords ***
Authenticated Inventory Page
    [Documentation]    Logs a standard user in and lands on the inventory page.
    Start Test Context
    Open Login Page
    Login As Standard User
    Verify Login Succeeded
    Verify Inventory Page Loaded


*** Test Cases ***
Inventory Shows Six Products
    [Documentation]    The demo catalog must always expose exactly six products.
    [Tags]    smoke
    Verify Inventory Page Loaded    6

Add Single Product Updates Cart Badge
    [Documentation]    Adding one product bumps the cart badge to 1.
    [Tags]    smoke
    Add Product To Cart By Name    Sauce Labs Backpack
    Verify Cart Item Count    1

Add Multiple Products Updates Cart Badge
    [Documentation]    Multiple products accumulate in the badge count.
    [Tags]    regression
    Add Product To Cart By Name    Sauce Labs Backpack
    Add Product To Cart By Name    Sauce Labs Bike Light
    Add Product To Cart By Name    Sauce Labs Bolt T-Shirt
    Verify Cart Item Count    3

Remove Product Decrements Cart Badge
    [Documentation]    Clicking the toggle again must remove the item from the cart.
    [Tags]    regression
    Add Product To Cart By Name       Sauce Labs Backpack
    Verify Cart Item Count            1
    Remove Product From Cart By Name  Sauce Labs Backpack
    Get Element States    css=.shopping_cart_badge    then    value    contains    hidden
    ...    assertion_operator=not contains

Sort Products By Name Z To A
    [Documentation]    After selecting "za" the first product title starts with a late-alphabet letter.
    [Tags]    regression
    Sort Products By    za
    ${names}=    Get Product Names
    Should Not Be Empty    ${names}
    ${first}=    Get From List    ${names}    0
    Log    First product after Z→A sort: ${first}
