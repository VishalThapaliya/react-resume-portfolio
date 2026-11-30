import { expect } from "@playwright/test";
import { createBdd } from "playwright-bdd";

const { Given, When, Then } = createBdd();

const getFullNameInput = (page) => page.getByPlaceholder('Full name', { exact: true});
const getEmailInput = (page) => page.getByPlaceholder('Email address', { exact: true});
const getMessageInput = (page) => page.getByPlaceholder('Your message', { exact: true});
const getSubmitButton = (page) => page.locator('.form-btn span').getByText('Send Message', { exact: true });

Given('the visitor opens the Contact Page', async ({ page }) => {
     await page.goto('/contact');
});

When('the visitor enters {string} as the full name', async ({ page }, fullName) => {
    await getFullNameInput(page).fill(fullName);
});

When('the visitor enters {string} as the email address', async ({ page }, email) => {
    await getEmailInput(page).fill(email);
});

When('the visitor enters {string} as the message', async ({ page }, message) => {
    await getMessageInput(page).fill(message);
});

When('the visitor submits the contact form', async ({ page }) => {
    await page.route('https://getform.io/f/bdrnjnjb', async (route) => {
        await route.fulfill({
            status: 200,
            contentType: 'application/json',
            body: JSON.stringify({ success: true })
        })
    })

    await getSubmitButton(page).click();
});

Then('the Send Message button should be disabled',  async ({ page }) => {    
    await expect(getSubmitButton(page)).toBeDisabled();
});

Then('the Send Message button should be enabled',  async ({ page }) => {    
    await expect(getSubmitButton(page)).toBeEnabled();
});

Then('a success confirmation should be displayed', async ({ page }) => {
    await expect(page.getByRole('status')).toHaveText("Message sent - Thanks, I'll get back to you soon.")
});

Then('the contact form fields should be cleared', async ({ page }) => {
    await expect(getFullNameInput(page)).toBeEmpty();
    await expect(getEmailInput(page)).toBeEmpty();
    await expect(getMessageInput(page)).toBeEmpty();
    await expect(getSubmitButton(page)).toBeDisabled();
})