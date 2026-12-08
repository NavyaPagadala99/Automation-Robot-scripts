*** Settings ***
Library    SeleniumLibrary
Library    ExcelHelper_ST.py
Test Teardown    Close All Browsers
 
*** Variables ***
${INPUT_FILE}     C:/Users/ext-navya.pagadala/Desktop/smoke_testing/ServiceTechnicians_testcases.xlsx
${OUTPUT_FILE}    ${CURDIR}/current_run.xlsx
 
*** Test Cases ***
Execute Chatbot Validation
 
    # Launch Edge with persistent profile
    ${options}=    Evaluate    sys.modules['selenium.webdriver'].EdgeOptions()    sys, selenium.webdriver
 
    Call Method    ${options}    add_argument    --user-data-dir\=C:/Users/ext-navya.pagadala/EdgeAutomationProfile
    Call Method    ${options}    add_argument    --profile-directory\=Default
    Call Method    ${options}    add_argument    --start-maximized
    Call Method    ${options}    add_argument    --disable-notifications
 
    Create Webdriver    Edge    options=${options}
 
    Go To    https://business.jcb.com/irj/portal
    Maximize Browser Window
    Wait Until Keyword Succeeds    36x    5s
    ...    Switch Window
    ...    url:https://servicepromax.jcb.com/
 
    ${records}=    Read Test Data    ${INPUT_FILE}
 
    FOR    ${record}    IN    @{records}
 
        ${tc}=        Set Variable    ${record}[0]
        ${serial}=    Set Variable    ${record}[1]
 
        Sleep  5s
        Wait Until Element Is Visible
        ...    xpath=//button[.//span[normalize-space()="New Chat"]]
        ...    180s
 
        Click Element
        ...    xpath=//button[.//span[normalize-space()="New Chat"]]
       
        Sleep  5s
       
        Wait Until Element Is Visible
        ...    xpath=//textarea[@placeholder='Enter machine VIN or PIN to start…']
        ...    10s
 
        Input Text
        ...    xpath=//textarea[@placeholder='Enter machine VIN or PIN to start…']
        ...    ${serial}
 
        Click Element
        ...    xpath=//button[.//span[normalize-space()="Send"]]
 
        sleep   90s
 
        Wait Until Element Is Visible
        ...    xpath=(//div[contains(@class,'rounded-3xl')])[last()]
        ...    30s
 
        ${response}=    Get Text
        ...    xpath=(//div[contains(@class,'rounded-3xl')])[last()]
 
       
        Write Result
        ...    ${OUTPUT_FILE}
        ...    ${tc}
        ...    ${serial}
        ...    ${response}
 
        Log To Console
        ...    Completed ${tc} | Serial=${serial}
 
    END
    Close Browser
 