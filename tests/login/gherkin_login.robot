*** Settings ***
Documentation     A test suite with a single Gherkin style test.
...
...               This test is functionally identical to the example in
...               valid_login.robot file.
Resource          login_resource.robot
Test Teardown     Close Browser

*** Test Cases ***
Valid Login
    Given Browser is opened to login page
    When User "demo" logs in with password "mode"
    Then Welcome Page Should Be Open


*** Keywords ***
Browser is opened to login page
    Open Browser To Login Page

User "${username}" logs in with password "${password}"
    Input Username    ${username}
    Input Password    ${password}
    Submit Credentials