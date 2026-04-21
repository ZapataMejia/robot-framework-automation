*** Settings ***
Documentation    Page Object for the SauceDemo login page.
...              Selectors are grouped at the top; keywords expose business actions.
Library          Browser
Resource         ../common/config.resource


*** Variables ***
${LOGIN_USERNAME_INPUT}     [data-test="username"]
${LOGIN_PASSWORD_INPUT}     [data-test="password"]
${LOGIN_SUBMIT_BUTTON}      [data-test="login-button"]
${LOGIN_ERROR_BANNER}       [data-test="error"]
${INVENTORY_CONTAINER}      id=inventory_container


*** Keywords ***
Open Login Page
    [Documentation]    Navigates to the base URL (login is the landing page).
    Go To    ${BASE_URL}
    Get Element Count    ${LOGIN_SUBMIT_BUTTON}    equal    1

Login With Credentials
    [Documentation]    Fills credentials and submits. Does not assert outcome.
    [Arguments]    ${username}    ${password}
    Fill Text    ${LOGIN_USERNAME_INPUT}    ${username}
    Fill Text    ${LOGIN_PASSWORD_INPUT}    ${password}
    Click        ${LOGIN_SUBMIT_BUTTON}

Login As Standard User
    [Documentation]    Convenience wrapper using default credentials.
    Login With Credentials    ${DEFAULT_USERNAME}    ${DEFAULT_PASSWORD}

Verify Login Succeeded
    [Documentation]    Asserts the user landed on the inventory page.
    Get Element Count    ${INVENTORY_CONTAINER}    equal    1

Verify Login Failed With Message
    [Documentation]    Asserts the error banner is visible with the expected text.
    [Arguments]    ${expected_text}
    Get Text    ${LOGIN_ERROR_BANNER}    contains    ${expected_text}
