@contact @smoke
Feature: Contact Page
    As a visitor
    I want to send a message through the contact form
    So that I can get in touch with the portfolio owner

    Background:
        Given the visitor opens the Contact Page

    Scenario: Keep the Send Message button disabled initially
        Then the Send Message button should be disabled

    Scenario: Keep the Send Message button with an invalid email
        When the visitor enters "Bishal Thapaliya" as the full name
        And the visitor enters "invalid-email" as the email address
        And the visitor enters "I would like to discuss a project." as the message
        Then the Send Message button should be disabled

    Scenario: Enable the Send Message button when all fields are valid
        When the visitor enters "Bishal Thapaliya" as the full name
        And the visitor enters "bishal@example.com" as the email address
        And the visitor enters "I would like to discuss a project." as the message
        Then the Send Message button should be enabled
        When the visitor submits the contact form
        Then a success confirmation should be displayed
        And the contact form fields should be cleared