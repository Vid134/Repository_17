SauceDemo Automation Testing – Robot Framework
📌 Project Overview
This project is an end-to-end automation test suite for the SauceDemo web application using Robot Framework with SeleniumLibrary.

It validates core user workflows such as login, cart operations, and checkout functionality.

The framework follows a keyword-driven and modular design, making it easy to maintain and extend.


🛠 Tech Stack
Language: Python
Test Framework: Robot Framework
Automation Tool: SeleniumLibrary
Browser: Google Chrome
IDE: PyCharm / VS Code
OS: Windows


📑 Test Scenarios Covered
Invalid Login Verification
Verify error message for incorrect username/password

Valid Login
Login using valid credentials

Add Single Product to Cart
Add one product
Verify cart navigation

Add Multiple Products to Cart
Add multiple products using loop
Verify cart items
Proceed to checkout and fill user details

🧩 Framework Design
Test cases are written in tests_saucedemo.robot
Reusable keywords are maintained in keyword.robot
Locators, credentials, and test data are stored in variable.robot
Uses FOR loop for handling multiple products
Implements explicit waits for synchronization


⚙️ Prerequisites
Make sure the following are installed:
Python 3.x
Robot Framework
SeleniumLibrary
Google Chrome
ChromeDriver (matching Chrome version)


📊 Test Reports
After execution, the following reports are generated in the Results folder:
log.html – Detailed execution logs
report.html – Summary report
output.xml – Execution data

Open log.html or report.html in a browser for detailed analysis.

🚨 Common Issues & Solution
Element not found error
Ensure correct locator strategy
Use Wait Until Element Is Visible for synchronization

Browser compatibility issues
Check ChromeDriver version compatibility
