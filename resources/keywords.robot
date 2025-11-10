*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${BASE_URL}      https://www.saucedemo.com/
${USERNAME}      standard_user
${PASSWORD}      secret_sauce

# Common locators (makes maintenance easier)
${USERNAME_FIELD}    id:user-name
${PASSWORD_FIELD}    id:password
${LOGIN_BUTTON}      id:login-button
${CART_ICON}         xpath://a[@class='shopping_cart_link']/span
${ADD_TO_CART_BTN}   xpath://button[contains(., 'Add to cart')]

*** Keywords ***
Open Browser To Login Page
    [Documentation]    Opens the browser and navigates to the login page.
    Open Browser    ${BASE_URL}    chrome
    Maximize Browser Window
    Wait Until Page Contains Element    ${USERNAME_FIELD}

Login With Valid Credentials
    [Documentation]    Logs in using the default username and password.
    Input Text    ${USERNAME_FIELD}    ${USERNAME}
    Input Text    ${PASSWORD_FIELD}    ${PASSWORD}
    Click Button  ${LOGIN_BUTTON}
    Wait Until Page Contains Element    ${ADD_TO_CART_BTN}

Add First Product To Cart
    [Documentation]    Adds the first product to the cart and verifies count.
    Click Button    ${ADD_TO_CART_BTN}
    Wait Until Element Is Visible    ${CART_ICON}
    Element Text Should Be    ${CART_ICON}    1

Logout From Application
    [Documentation]    Logs out from the menu.
    Click Element    id:react-burger-menu-btn
    Wait Until Element Is Visible    id:logout_sidebar_link
    Click Element    id:logout_sidebar_link
