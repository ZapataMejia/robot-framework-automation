*** Settings ***
Documentation    Authentication flows for the SauceDemo demo application.
...              Covers happy path, negative paths and the "locked out" edge case.
Resource         ../../resources/common/config.resource
Resource         ../../resources/common/hooks.resource
Resource         ../../resources/web/LoginPage.resource
Force Tags       web    login
Suite Setup      Open Test Browser
Suite Teardown   Close Test Browser
Test Setup       Start Test Context
Test Teardown    Close Test Context


*** Test Cases ***
Standard User Can Log In
    [Documentation]    Happy path: the default standard user reaches the inventory page.
    [Tags]    smoke
    Open Login Page
    Login As Standard User
    Verify Login Succeeded

Login Fails With Blank Credentials
    [Documentation]    Submitting the form empty must surface the "Username is required" error.
    [Tags]    regression
    Open Login Page
    Login With Credentials    ${EMPTY}    ${EMPTY}
    Verify Login Failed With Message    Username is required

Login Fails With Wrong Password
    [Documentation]    Wrong password must surface the generic authentication error.
    [Tags]    regression
    Open Login Page
    Login With Credentials    standard_user    wrong_password
    Verify Login Failed With Message    Username and password do not match

Locked Out User Cannot Log In
    [Documentation]    The "locked_out_user" account must be rejected with the lockout message.
    [Tags]    regression    negative
    Open Login Page
    Login With Credentials    locked_out_user    ${DEFAULT_PASSWORD}
    Verify Login Failed With Message    Sorry, this user has been locked out
