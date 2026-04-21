*** Settings ***
Documentation    CRUD contract tests against a public REST API (JSONPlaceholder).
...              Demonstrates RequestsLibrary + custom response assertions + schema checks.
Resource         ../../resources/common/config.resource
Resource         ../../resources/api/api_client.resource
Library          Collections
Library          ../../libraries/DataGeneratorLib.py    seed=7
Force Tags       api    users
Suite Setup      Create API Session
Suite Teardown   Delete API Session


*** Test Cases ***
Get All Users Returns Ten Items
    [Documentation]    The users endpoint must return exactly 10 items (JSONPlaceholder contract).
    [Tags]    smoke
    ${response}=    GET Resource    /users
    Length Should Be    ${response.json()}    10

Get Single User Returns Expected Fields
    [Documentation]    GET /users/1 must expose the documented top-level fields.
    [Tags]    smoke    schema
    ${response}=    GET Resource    /users/1
    Response Should Have Keys    ${response}    id    name    username    email    address    phone    website    company

Create User Returns 201 And Echoes Payload
    [Documentation]    POST /users must echo back the sent payload plus an id field.
    [Tags]    regression
    ${payload}=    Generate User Profile
    ${response}=    POST Resource    /users    ${payload}    expected_status=201
    Dictionary Should Contain Key    ${response.json()}    id
    Should Be Equal As Strings    ${response.json()}[email]    ${payload}[email]

Update User Returns Merged Representation
    [Documentation]    PUT /users/1 must reflect the new payload.
    [Tags]    regression
    &{payload}=    Create Dictionary    name=Santiago QA    username=santiqa    email=qa@example.com
    ${response}=    PUT Resource    /users/1    ${payload}
    Should Be Equal As Strings    ${response.json()}[name]        Santiago QA
    Should Be Equal As Strings    ${response.json()}[username]    santiqa

Delete User Returns 200
    [Documentation]    DELETE /users/1 must succeed with 200 (JSONPlaceholder is a fake API).
    [Tags]    regression
    DELETE Resource    /users/1
