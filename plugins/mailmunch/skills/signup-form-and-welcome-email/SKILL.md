---
name: signup-form-and-welcome-email
description: Set up a sign-up form or popup on the user's website plus a welcome email or welcome series in Mailmunch. Use when the user wants to grow their list, add a popup, or greet new subscribers.
---

# Sign-up form and welcome email

Goal: a form that collects sign-ups into a list, a welcome email (or short series) for people who join, and the install code for the website. Everything is created switched off until the user says to switch it on.

1. **Site and list.** `list_sites`, then `list_lists`. Use the list the user names, or suggest one; create it with `create_list` only if they want a new one.
2. **Plan check.** `get_account_limits` to confirm forms and welcome emails are within the plan.
3. **Form.** Ask what kind (popup, embedded, top bar, slide-in) and the offer, if any (discount, guide, updates).
   - To start from a design, show options with `list_form_templates` and let the user pick.
   - Or design from scratch with `create_form` without a template.
   - Show the result with the form preview and adjust with `edit_form` until the user is happy.
4. **Welcome email.** Create it with `draft_email` (kind welcome) for the same list, or `draft_drip_series` / `draft_journey` (trigger: joined the list) for a series. Write it in the user's voice; keep the first email short and deliver anything promised on the form.
5. **Test.** Offer `send_test_email` to the user's own address.
6. **Install.** `get_install_code` and explain where it goes (for example the site header, or the Mailmunch app for their platform).
7. **Switch on.** Only when the user clearly says so, use `switch_form`, and `switch_welcome_email`, `switch_drip_series` or `switch_journey` for the emails. These tools first return a plan: show it in plain words and wait for a clear yes before confirming.
