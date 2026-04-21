*** Settings ***
Documentation    Suite-level setup and teardown hooks for browser sessions.
...              Opens a single browser per suite and creates one context/page
...              per test — balancing speed and isolation.
Library          Browser    timeout=${DEFAULT_TIMEOUT}    retry_assertions_for=3s
Resource         config.resource


*** Keywords ***
Open Test Browser
    [Documentation]    Launches browser once per suite with viewport + headless flags from env.
    ${headless_bool}=    Convert To Boolean    ${HEADLESS}
    ${slowmo_int}=       Convert To Integer    ${SLOWMO}
    New Browser
    ...    browser=${BROWSER}
    ...    headless=${headless_bool}
    ...    slowMo=${slowmo_int}ms

Start Test Context
    [Documentation]    Creates an isolated context + page per test (cookies/storage reset).
    ${width_int}=    Convert To Integer    ${VIEWPORT_WIDTH}
    ${height_int}=   Convert To Integer    ${VIEWPORT_HEIGHT}
    New Context    viewport={"width": ${width_int}, "height": ${height_int}}
    New Page       ${BASE_URL}

Close Test Context
    [Documentation]    Tears down the context after each test.
    Close Context

Close Test Browser
    [Documentation]    Closes the browser at the end of the suite.
    Close Browser
