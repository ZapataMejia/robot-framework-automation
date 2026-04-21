*** Settings ***
Documentation    Page Object for the SauceDemo cart + checkout flow.
Library          Browser
Resource         ../common/config.resource


*** Variables ***
${CART_ITEM}                   css=.cart_item
${CHECKOUT_BUTTON}             [data-test="checkout"]
${FIRST_NAME_INPUT}            [data-test="firstName"]
${LAST_NAME_INPUT}             [data-test="lastName"]
${POSTAL_CODE_INPUT}           [data-test="postalCode"]
${CONTINUE_BUTTON}             [data-test="continue"]
${FINISH_BUTTON}               [data-test="finish"]
${COMPLETE_HEADER}             css=.complete-header
${SUBTOTAL_LABEL}              css=.summary_subtotal_label


*** Keywords ***
Verify Cart Item Count Equals
    [Documentation]    Asserts how many items appear in the cart view.
    [Arguments]    ${expected}
    ${expected_int}=    Convert To Integer    ${expected}
    Get Element Count    ${CART_ITEM}    equal    ${expected_int}

Proceed To Checkout
    [Documentation]    Clicks the "Checkout" button on the cart view.
    Click    ${CHECKOUT_BUTTON}

Fill Checkout Information
    [Documentation]    Fills the shipping form and advances to the overview step.
    [Arguments]    ${first_name}    ${last_name}    ${postal_code}
    Fill Text    ${FIRST_NAME_INPUT}      ${first_name}
    Fill Text    ${LAST_NAME_INPUT}       ${last_name}
    Fill Text    ${POSTAL_CODE_INPUT}     ${postal_code}
    Click        ${CONTINUE_BUTTON}

Finalize Order
    [Documentation]    Confirms the order on the overview step.
    Click    ${FINISH_BUTTON}

Verify Order Confirmed
    [Documentation]    Asserts the "Thank you for your order!" confirmation is visible.
    Get Text    ${COMPLETE_HEADER}    contains    Thank you for your order

Get Order Subtotal
    [Documentation]    Returns the subtotal string from the overview step (e.g. "Item total: $29.99").
    ${subtotal}=    Get Text    ${SUBTOTAL_LABEL}
    RETURN    ${subtotal}
