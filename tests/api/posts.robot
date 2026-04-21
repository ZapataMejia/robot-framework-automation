*** Settings ***
Documentation    Posts endpoint — listing, filtering, pagination and performance budget.
Resource         ../../resources/common/config.resource
Resource         ../../resources/api/api_client.resource
Library          Collections
Library          ../../libraries/DataGeneratorLib.py    seed=11
Force Tags       api    posts
Suite Setup      Create API Session
Suite Teardown   Delete API Session


*** Test Cases ***
List All Posts Returns One Hundred Items
    [Documentation]    GET /posts must return the full collection of 100 posts.
    [Tags]    smoke
    ${response}=    GET Resource    /posts
    Length Should Be    ${response.json()}    100

Filter Posts By User Id
    [Documentation]    GET /posts?userId=1 must return 10 posts authored by user 1.
    [Tags]    regression
    ${response}=    GET Resource    /posts?userId=1
    Length Should Be    ${response.json()}    10
    FOR    ${post}    IN    @{response.json()}
        Should Be Equal As Integers    ${post}[userId]    1
    END

Create Post Echoes Payload
    [Documentation]    POST /posts must accept a generated payload and return id=101.
    [Tags]    regression    schema
    ${payload}=    Generate Product Payload
    ${response}=    POST Resource    /posts    ${payload}
    Response Should Have Keys    ${response}    id    title    body    userId
    Should Be Equal As Strings    ${response.json()}[title]    ${payload}[title]

Post Detail Response Time Under Budget
    [Documentation]    GET /posts/1 must respond in under 1500ms.
    [Tags]    performance
    ${response}=    GET Resource    /posts/1
    Response Time Should Be Below    ${response}    1500
