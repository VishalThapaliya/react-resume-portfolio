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

    # Sidebar expand and collapse

    @smoke
    Scenario: Keep contacts collapse initially on mobile
        Given the viewport width is 390 pixels
        Then the sidebar contacts should be hidden
        And the sidebar toggle should have the label "Show contacts"
        And the sidebar toggle should have aria-expanded set to "false"

    @smoke
    Scenario: Expand and collapse the sidebar
        Given the viewport width is 390 pixels
        When the visitor expands the sidebar
        Then the sidebar contacts should be visible
        And the sidebar toggle should have the label "Hide contacts"
        And the sidebar toggle should have aria-expanded set to "true"
        When the visitor collapses the sidebar
        Then the sidebar contacts should be hidden
        And the sidebar toggle should have the label "Show contacts"
        And the sidebar toggle should have aria-expanded set to "false"

    Scenario: Toggle the sidebar repeatedly
        Given: the viewport width is 390 pixels
        When the visitor toggles the sidebar 4 times
        Then the sidebar contacts should be hidden
        And the sidebar toggle should have aria-expanded set to "false"

    Scenario Outline: Expand and collapse the sidebar using the keyboard
        Given the viewport width is 390 pixels
        When the visitor focuses the sidebar toggle and press "<key>"
        Then the sidebar contacts should be visible
        And the sidebar toggle should have aria-expanded set to "true"

        Examples:
            |   key     |
            |   Enter   |
            |   Space   |
        
    Scenario: Display a visible focus indicator on the sidebar toggle
        Given the viewport width is 390 pixels
        When the visitor focuses the sidebar toggle using the keyboard
        Then the sidebar toggle should have a visible focus indicator

    # Contact information

    @smoke
    Scenario: Display the contact information
        Given the visitor expands the sidebar
        Then the contact information should contain the "<email address>" "vishal.thapaliya@gmail.com"
        And the email link should have the href "mailto:vishal.thapaliya@gmail.com"
        And the contact information should contain the "<location>" "Grenoble, France"
        And the location should not be a link

    Scenario: Hide contact information after collapsing the sidebar
        Given the visitor expands the sidebar
        When the visitor collapses the sidebar
        Then the sidebar contacts should be hidden

    Scenario: Restore contact information after reopening the sidebar
        Given the visitor expands the sidebar
        When the visitor collapses the sidebar
        And the visitor expands the sidebar
        Then the contact information should be visible