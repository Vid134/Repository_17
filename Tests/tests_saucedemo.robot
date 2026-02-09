*** Settings ***
## imports selenium library to interact with the browser
Library     SeleniumLibrary
Resource    ../Resources/variable.robot    #### Imports variables from variables.robot
Resource    ../Resources/keyword.robot
## Imports keyword from keyword.robot

Test Setup       Open Saucedemo page   ##this setups the test by opening the saucedemo page
Test Teardown    Close Browser         ##this closes the test by closing the saucedemo page

*** Test Cases ***
##test case using valid credentials to login saucedemo page
Test Case 1: Login with Valid credentials of Saucedemo
    [Documentation]    Test to verify user can login successfully of Saucedemo page.
    Login With Credentials    ${Valid_user}    ${Valid_password}    ##giving valid username and password
    Verify Successful Login                                        ##to verify if the login is succesful

##test case using invalid credentials to login saucedemo page
Test Case 2: Login with Invalid credentials of Saucedemo
    [Documentation]    Test to verify user see an Errormessage of Saucedemo page.
    Login With Credentials    ${Invalid_user}    ${Invalid_password}   ##giving invalid username and password
    Verify UnSuccessful Login                                         ##to verify if the login is unsuccesful

##testcase to add single product and verify the cart
Test Case 3: Add Single product & verify cart
    [Documentation]    Test to verify user can Add a product to cart on Saucedemo page.
    Login With Credentials    ${Valid_user}    ${Valid_password}     ##giving valid credentials
    Add Single Product To Cart                                         ##adiing single product to the cart and verify

##testcase to add multiple products and verify the cart
Test Case 4: Add Multiple product & verify cart Items
    [Documentation]    Test to verify user can Add Multiple products to cart on Saucedemo page.
    Login With Credentials    ${Valid_user}    ${Valid_password}     ##giving valid credentials
    Add Multiple Products To Cart                                     ##adding multiple products to the cart
    Verify Checkout page                                               ##to verify the checkout page


