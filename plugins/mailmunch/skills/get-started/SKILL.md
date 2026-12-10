---
name: get-started
description: First steps after connecting Mailmunch. Use when the user has just connected Mailmunch, asks what it can do, or doesn't know where to start.
---

# Get started with Mailmunch

1. Call `list_sites` to see which Mailmunch sites this connection can reach. If there is more than one, ask which site to work on and use that site for the rest of the conversation.
2. Call `get_account_overview` for that site to see contacts, lists, forms, emails and recent results, and `get_account_limits` to see what the plan allows.
3. Give the user a short summary in plain words: how many contacts, the main lists, what is switched on, and anything that needs attention (for example no verified sender address, or a form with no welcome email).
4. Offer two or three next steps that fit what you found, such as:
   - "Add a sign-up popup with a welcome email"
   - "Draft this month's newsletter"
   - "Build a landing page for a launch or offer"
   - "Show how my last emails performed"

What this connection can do depends on the permission the user picked when connecting: see the account, make drafts, or also send and switch things on. If a tool says the permission is too low, tell the user they can reconnect Mailmunch with a higher level.
