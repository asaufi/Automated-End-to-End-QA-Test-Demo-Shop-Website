*** Settings ***
Library    Collections
Library    RequestsLibrary

*** Variables ***
${BASE_URL}    https://jsonplaceholder.typicode.com

*** Test Cases ***
Validate API Response Schema
    [Documentation]    Check that /users endpoint returns valid JSON
    Create Session    jsonapi    ${BASE_URL}
    ${response}=    GET On Session    jsonapi    /users/1
    Should Be Equal As Integers    ${response.status_code}    200
    Dictionary Should Contain Key   ${response.json()}   name
    Dictionary Should Contain Key   ${response.json()}   email
