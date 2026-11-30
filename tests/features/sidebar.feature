@sidebar
Feature: Sidebar
    As a visitor
    I want to view the profile and contact information in the sidebar
    So that I can learn more about the portfolio owner and contact him

    Background:
        Given the visitor opens the About page

    # Profile information

    @smoke
    Scenario: Display the profile information
        Then the profile picture should be visible
        And the profile picture should have the correct alternative text
        And the sidebar should display the name "Bishal Thapaliya"
    
    Scenario: Display the professional titles
        Then the sidebar should display the professional titles:
            | QA Engineer                           |
            | Frontend Quality & Test Automation    |

    Scenario: Preserve profile information when toggling the sidebar
        When the visitor expands the sidebar
        And the visitor collapses the sidebar
        Then the profile information should remain visible
