*** Settings ***
Documentation    End-to-end purchase flow — from catalog to order confirmation.
...              Demonstrates multi-page navigation using composed page objects.
Resource         ../../resources/common/config.resource
Resource         ../../resources/common/hooks.resource
Resource         ../../resources/web/LoginPage.resource
Resource         ../../resources/web/InventoryPage.resource
Resource         ../../resources/web/CheckoutPage.resource
Library          ../../libraries/DataGeneratorLib.py    seed=42
Force Tags       web    checkout    e2e
Suite Setup      Open Test Browser
Suite Teardown   Close Test Browser
Test Setup       Start Test Context
Test Teardown    Close Test Context


*** Test Cases ***
Complete End To End Purchase
    [Documentation]    Full happy path: log in, add two products, check out, confirm order.
    [Tags]    smoke    e2e
    Open Login Page
    Login As Standard User
    Verify Login Succeeded
    Add Product To Cart By Name    Sauce Labs Backpack
    Add Product To Cart By Name    Sauce Labs Bike Light
    Verify Cart Item Count    2
    Open Cart
    Verify Cart Item Count Equals    2
    Proceed To Checkout

    ${user}=    Generate User Profile
    Fill Checkout Information
    ...    first_name=${user}[first_name]
    ...    last_name=${user}[last_name]
    ...    postal_code=${user}[zipcode]

    ${subtotal}=    Get Order Subtotal
    Log    Order subtotal reported as: ${subtotal}
    Finalize Order
    Verify Order Confirmed

Checkout Form Rejects Missing First Name
    [Documentation]    Negative path: the checkout form must block submission without a first name.
    [Tags]    regression    negative
    Open Login Page
    Login As Standard User
    Verify Login Succeeded
    Add Product To Cart By Name    Sauce Labs Backpack
    Open Cart
    Proceed To Checkout
    Fill Checkout Information    first_name=${EMPTY}    last_name=Zapata    postal_code=12345
    Get Text    [data-test="error"]    contains    First Name is required
