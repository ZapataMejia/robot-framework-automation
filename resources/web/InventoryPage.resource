*** Settings ***
Documentation    Page Object for the SauceDemo inventory/catalog page.
Library          Browser
Library          Collections
Resource         ../common/config.resource


*** Variables ***
${INVENTORY_ITEM_CARD}       css=.inventory_item
${INVENTORY_ITEM_NAME}       css=.inventory_item_name
${CART_BADGE}                css=.shopping_cart_badge
${CART_LINK}                 css=.shopping_cart_link
${SORT_DROPDOWN}             [data-test="product-sort-container"]


*** Keywords ***
Verify Inventory Page Loaded
    [Documentation]    Asserts the inventory page shows the expected number of products.
    [Arguments]    ${expected_count}=6
    ${count_int}=    Convert To Integer    ${expected_count}
    Get Element Count    ${INVENTORY_ITEM_CARD}    equal    ${count_int}

Get Product Names
    [Documentation]    Returns a list with all product names currently displayed.
    ${names}=    Get Texts    ${INVENTORY_ITEM_NAME}
    RETURN    ${names}

Add Product To Cart By Name
    [Documentation]    Adds a product to the cart by matching its name (case sensitive).
    [Arguments]    ${product_name}
    ${locator}=    Set Variable    xpath=//div[contains(@class,"inventory_item")][.//div[text()="${product_name}"]]//button
    Click    ${locator}

Remove Product From Cart By Name
    [Documentation]    Inverse of Add Product To Cart By Name.
    [Arguments]    ${product_name}
    ${locator}=    Set Variable    xpath=//div[contains(@class,"inventory_item")][.//div[text()="${product_name}"]]//button
    Click    ${locator}

Verify Cart Item Count
    [Documentation]    Asserts the cart badge displays the expected number.
    [Arguments]    ${expected}
    ${expected_str}=    Convert To String    ${expected}
    Get Text    ${CART_BADGE}    equal    ${expected_str}

Open Cart
    [Documentation]    Clicks the cart icon.
    Click    ${CART_LINK}

Sort Products By
    [Documentation]    Selects a sort option. Accepted values: az, za, lohi, hilo.
    [Arguments]    ${option}
    Select Options By    ${SORT_DROPDOWN}    value    ${option}
