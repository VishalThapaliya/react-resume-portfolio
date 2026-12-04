@sidebar
Feature: Sidebar
    As a visitor
    I want to view the profile and contact information in the sidebar
    So that I can learn more about the portfolio owner and contact him

    Background:
        Given the viewport width is 390 pixels
        And the visitor opens the About page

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
        Then the sidebar contacts should be hidden
        And the sidebar toggle should have the label "Show contacts"
        And the sidebar toggle should have aria-expanded set to "false"

    @smoke
    Scenario: Expand and collapse the sidebar
        When the visitor expands the sidebar
        Then the sidebar contacts should be visible
        And the sidebar toggle should have the label "Hide contacts"
        And the sidebar toggle should have aria-expanded set to "true"
        When the visitor collapses the sidebar
        Then the sidebar contacts should be hidden
        And the sidebar toggle should have the label "Show contacts"
        And the sidebar toggle should have aria-expanded set to "false"

    Scenario: Toggle the sidebar repeatedly
        When the visitor toggles the sidebar 4 times
        Then the sidebar contacts should be hidden
        And the sidebar toggle should have aria-expanded set to "false"

    Scenario Outline: Expand and collapse the sidebar using the keyboard
        When the visitor focuses the sidebar toggle and press "<key>"
        Then the sidebar contacts should be visible
        And the sidebar toggle should have aria-expanded set to "true"

        Examples:
            |   key     |
            |   Enter   |
            |   Space   |
        
    Scenario: Display a visible focus indicator on the sidebar toggle
        When the visitor focuses the sidebar toggle using the keyboard
        Then the sidebar toggle should have a visible focus indicator

    # Contact information

    @smoke
    Scenario: Display the contact information
        When the visitor expands the sidebar
        Then the contact information should display the email address "vishal.thapaliya@gmail.com"
        And the email link should have the href "mailto:vishal.thapaliya@gmail.com"
        And the contact information should contain the location "Grenoble, France"
        And the location should not be a link

    Scenario: Hide contact information after collapsing the sidebar
        When the visitor expands the sidebar
        And the visitor collapses the sidebar
        Then the sidebar contacts should be hidden

    Scenario: Restore contact information after reopening the sidebar
        When the visitor expands the sidebar
        And the visitor collapses the sidebar
        And the visitor expands the sidebar
        Then the contact information should be visible

    # Social media links

    @smoke
    Scenario: Display all social media links
        When the visitor expands the sidebar
        Then the sidebar should display the following social links:
            |   GitHub      |
            |   LinkedIn    |
            |   X           |
            |   Xing        |

    Scenario Outline: Verify social media link destinations
        Given the visitor expands the sidebar
        Then the "<social platform>" link should have the href "<url>"

        Examples:
            | social platform   |   url |
            | GitHub            |   https://github.com/VishalThapaliya                      |
            | LinkedIn          |   https://www.linkedin.com/in/bishal-thapaliya-571643109/ |
            | X                 |   https://x.com/BishalThapaliy5                           |
            | Xing              |   https://www.xing.com/profile/Bishal_Thapaliya           |

    Scenario: Open social links in a new tab
        When the visitor expands the sidebar
        Then all social links should open in a new tab

    Scenario: Secure external social links
        When the visitor expands the sidebar
        Then all social links should have rel attributes containing:
            | noopener      |
            | noreferrer    |

    Scenario: Provide accessible names for social links
        When the visitor expands the sidebar
        Then every social link should have an accessible name

    # Responsive behaviour

    Scenario Outline: Display the correct toggle layout at mobile widths
        Given the viewport width is <width> pixels
        Then the sidebar toggle should be visible
        And the sidebar toggle should display the chevron icon as expected

        Examples:
            | width |
            | 390   |
            | 579   |

    Scenario: Display the text toggle at the 580px breakpoint
        Given the viewport width is 580 pixels
        Then the sidebar toggle should be visible
        And the sidebar toggle should display the "Show contacts" text
        And the  sidebar toggle should not display the chevron icon

    Scenario: Display contacts in a single column below 768px
        When the visitor expands the sidebar
        And the viewport width is 767 pixels
        Then the contact list should use a single-column layout

    Scenario: Display contacts in two columns at 768px
        When the visitor expands the sidebar
        And the viewport width is 768 pixels
        Then the contact list should use a two-column layout

    Scenario: Keep the sidebar collapsible at 1249px
        Given the viewport width is 1249 pixels
        Then the sidebar toggle should be visible
        And the sidebar contacts should initially be hidden

    Scenario: Keep the contacts permanently visible at 1250px
        Given the viewport width is 1250 pixels
        Then the sidebar toggle should be hidden
        And the sidebar contacts should be visible
    
    Scenario: Display the full sidebar on desktop
        Given the viewport width is 1440 pixels
        Then the sidebar toggle should be hidden
        And the sidebar contacts should be visible
        And the contact list should use a single-column layout
    
    # Accessibility and navigation

    Scenario: Keep the current page when expanding the sidebar
        When the visitor expands the sidebar
        Then the current page URL should remain unchanged

    Scenario Outline: Keep the sidebar available when navigation between pages
        When the visitor navigates to the "<page>" page
        Then the sidebar should remain visible
        
        Examples:
            |   page        |
            |   Resume      |
            |   Portfolio   |
            |   Contact     |

    # Responsive state edge cases

    Scenario: Preserve the expanded state when resizing from mobile to desktop
        When the visitor expands the sidebar
        And the viewport width changes to 1440 pixels
        Then the sidebar contacts should be visible
        And the sidebar toggle should be hidden

    Scenario: Preserve the collapsed state when resizing from desktop to mobile
        Given the viewport width is 1440 pixels
        When the viewport width changes to 390 pixels
        Then the sidebar contacts should be hidden
        And the sidebar toggle should be visible
    
    Scenario: Preserve the expanded state when resizing from desktop to mobile
        When the visitor expands the sidebar
        And the viewport width changes to 1440 pixels
        And the viewport width changes to 390 pixels
        Then the sidebar contacts should be visible
        And the sidebar toggle should have aria-expanded set to "true"