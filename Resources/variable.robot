*** Variables ***
${URL}                  https://www.saucedemo.com/  ##to open the webpage we need to url , here is the url
${BROWSER}              Google Chrome                ##browser used is chrome
${Valid_user}           standard_user                ##giving valid user that is standard user
${Valid_password}       secret_sauce                 ##giving valid password that is secret_sauce
${Invalid_user}         locked_out_user              ## giving the invalid user that is locked_out_user
${Invalid_password}     wrong_pass                  ##giving the invalid password that is wrong_pass
${First_name}           Vidhya                     ##providing first name as vidhya
${Last_name}            V                           ##last name as V
${Postal_input}         123456                     ##postal input as 123456

# Locators of Elements
${Username_field}       css=#user-name
${Password_field}       css=#password
${Login_button}         css=#login-button
${Title}                css=div.app_logo
${Error_msg}            css=button.error-button
${Menu_button}          css=button#react-burger-menu-btn
${Logout_button}        css=a#logout_sidebar_link
${Add_to_cart}          css=button#add-to-cart-sauce-labs-backpack
${Cart_icon}            css=a.shopping_cart_link
${Cart_items}           css=.cart_item
${Check_out}            css=button#checkout
${Checkout_page}        css=span.title
${First_name_field}     css=input#first-name
${Last_name_field}      css=input#last-name
${Postal_code_field}    css=input#postal-code
${Continue_checkout}    css=input#continue
${Checkout_Summary}     css=.summary_info
${Finish}               css=button#finish
${Order_msg}            css=h2.complete-header

# Locators of Products
@{Products_list}    sauce-labs-bike-light    sauce-labs-bolt-t-shirt    sauce-labs-fleece-jacket