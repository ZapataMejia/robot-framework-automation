*** Settings ***
Documentation    Thin wrapper around RequestsLibrary that centralises base URL,
...              headers and timeout so test cases remain declarative.
Library          RequestsLibrary
Library          Collections
Library          String
Resource         ../common/config.resource


*** Keywords ***
Create API Session
    [Documentation]    Creates the shared HTTP session used by all API tests.
    ${headers}=    Create Dictionary    Content-Type=application/json    Accept=application/json
    ${timeout_int}=    Convert To Integer    ${API_TIMEOUT}
    Create Session    api    ${API_BASE_URL}    headers=${headers}    timeout=${timeout_int}

Delete API Session
    [Documentation]    Tears down the shared session.
    Delete All Sessions

GET Resource
    [Documentation]    GETs a resource and asserts status code.
    [Arguments]    ${path}    ${expected_status}=200
    ${response}=    GET On Session    api    ${path}    expected_status=${expected_status}
    RETURN    ${response}

POST Resource
    [Documentation]    POSTs a JSON payload and asserts status code.
    [Arguments]    ${path}    ${payload}    ${expected_status}=201
    ${response}=    POST On Session    api    ${path}    json=${payload}    expected_status=${expected_status}
    RETURN    ${response}

PUT Resource
    [Documentation]    PUTs a JSON payload and asserts status code.
    [Arguments]    ${path}    ${payload}    ${expected_status}=200
    ${response}=    PUT On Session    api    ${path}    json=${payload}    expected_status=${expected_status}
    RETURN    ${response}

DELETE Resource
    [Documentation]    DELETEs a resource and asserts status code.
    [Arguments]    ${path}    ${expected_status}=200
    ${response}=    DELETE On Session    api    ${path}    expected_status=${expected_status}
    RETURN    ${response}

Response Should Have Keys
    [Documentation]    Validates that the JSON body contains all given keys at the top level.
    [Arguments]    ${response}    @{keys}
    ${body}=    Set Variable    ${response.json()}
    FOR    ${key}    IN    @{keys}
        Dictionary Should Contain Key    ${body}    ${key}
    END

Response Time Should Be Below
    [Documentation]    Asserts the response elapsed time in milliseconds is under a threshold.
    [Arguments]    ${response}    ${max_ms}
    ${elapsed_ms}=    Evaluate    ${response.elapsed.total_seconds()} * 1000
    Should Be True    ${elapsed_ms} < ${max_ms}    msg=Response took ${elapsed_ms}ms (threshold ${max_ms}ms)
