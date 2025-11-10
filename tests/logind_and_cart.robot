*** Settings ***
Library           SeleniumLibrary
Resource          ../resources/keywords.robot
Suite Setup       Open Browser To Login Page
Suite Teardown    Close Browser

*** Variables ***
${URL}            https://www.saucedemo.com/
${USERNAME}       standard_user
${PASSWORD}       secret_sauce

*** Test Cases ***
Login And Add Product To Cart
    [Documentation]    Logs in and adds an item to the cart
    Input Text         id:user-name    ${USERNAME}
    Input Text         id:password     ${PASSWORD}
    Click Button       id:login-button
    Wait Until Page Contains Element   class:inventory_item
    Click Button       xpath://button[contains(., 'Add to cart')]
    Element Text Should Be   xpath://a[@class='shopping_cart_link']/span   1
