*** Keywords ***
Open Saucedemo page
    Open Browser    ${URL}  ${BROWSER}            ##to open the browser using url
    Maximize Browser Window                          ##to maximise the browser window

##to login with the credentials
Login with credentials
    [Arguments]    ${username}    ${password}          ##arguments used here is username and password
    Input text  ${Username_field}   ${username}             ##giving the valid username
    Input text  ${Password_field}   ${password}             ##giving the valid password
    Click Button    ${Login_button}                         ##to click the button that is to login

##to verify the succesful login
Verify Successful Login
    Wait Until Page Contains Element    ${Title}          ##wait is imported as it takes some time to check that element
    Click Button    ${Menu_button}                         ##to click button
    Wait Until Page Contains Element   ${Logout_button}     ##wait is imported as it takes time to find logout button

##to verify the unsuccesful login
Verify UnSuccessful Login
    Wait Until Page Contains Element    ${Error_msg}              ## wait is imported until error message is seen

## To add single product to the cart
Add Single Product To Cart
    Click Button    ${Add_to_cart}                               ##to click the button to add it to cart
    Click Element   ${Cart_icon}                                 ### to click element

##to add multiple products to cart
Add Multiple Products To Cart
    FOR    ${item}    IN    @{Products_list}                                          ## for that particular item in product list
        Wait Until Element Is Visible    css=button[data-test="add-to-cart-${item}"]    10s    ##wait of 10secs as it take stime to find that elemnet
    Click Button    css=button[data-test="add-to-cart-${item}"]                                  ##once found click button
    END                                                                                        ## finishing the product selection
    Click Element   ${Cart_icon}                                                              ##clicking on cart icon
    Wait Until Page Contains Element    ${Cart_items}                                         ## Wait until the cart items is visible

##to verify the checkout page
Verify Checkout page
    Click Button    ${Check_out}                                                  ## to click the button of checkout
    Wait Until Page Contains Element    ${Checkout_page}                              ##wait until check out page is seen
    Input text      ${First_name_field}     ${First_name}                               ## inputing with first name
    Input text      ${Last_name_field}      ${Last_name}                               ##inputing with second name
    Input text      ${Postal_code_field}    ${Postal_input}                            ## inputing with postal code
    Click Element   ${Continue_checkout}                                             ## to checkout
    Wait Until Page Contains Element    ${Checkout_Summary}                         ## wait until summary of checkout appears
    Click Button    ${Finish}                                                      ##finish the process
    Wait Until Page Contains Element    ${Order_msg}                                  ## wait untill ordered appears on screen

##to close the browser
Close Browser
    Close All Browsers