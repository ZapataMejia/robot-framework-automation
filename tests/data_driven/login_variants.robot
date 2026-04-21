*** Settings ***
Documentation    Data-driven login coverage — same test template, many rows.
...              Rows come from `data/login_credentials.csv` via the DataDriver library.
...              Demonstrates how to cover N variations without duplicating test logic.
Library          DataDriver    ../../data/login_credentials.csv    dialect=unix
Resource         ../../resources/common/config.resource
Resource         ../../resources/common/hooks.resource
Resource         ../../resources/web/LoginPage.resource
Force Tags       web    data_driven
Suite Setup      Open Test Browser
Suite Teardown   Close Test Browser
Test Setup       Start Test Context
Test Teardown    Close Test Context
Test Template    Verify Login Outcome


*** Keywords ***
Verify Login Outcome
    [Documentation]    Template executed once per CSV row. Routes to a success or failure assertion.
    [Arguments]    ${username}    ${password}    ${expected_result}    ${expected_message}
    Open Login Page
    Login With Credentials    ${username}    ${password}
    IF    "${expected_result}" == "success"
        Verify Login Succeeded
    ELSE
        Verify Login Failed With Message    ${expected_message}
    END


*** Test Cases ***
Verify Login Outcome    default    default    default    default
