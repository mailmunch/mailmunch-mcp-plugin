---
name: landing-page
description: Build a landing page in MailMunch from a description or a template, preview it, and publish it. Use when the user wants a launch page, lead magnet page, waitlist or offer page that collects sign-ups.
---

# Landing page

A MailMunch landing page collects sign-ups into a list, is hosted by MailMunch, and opens in the MailMunch page builder for later edits.

1. **Brief.** Ask for the purpose, the offer, the audience, and the list that sign-ups should join (`list_lists`).
2. **Start point.** Show designs with `list_landing_page_templates`, or build from the description with `create_landing_page` without a template. Use the user's words, brand colours and pictures (`upload_image`).
3. **Review.** Show the page preview and change copy, colours or sections with `edit_landing_page` until the user is happy. `update_landing_page_settings` sets the page address, title and sharing details.
4. **Follow-up.** Offer a welcome email for people who sign up (`draft_email`, kind welcome).
5. **Publish.** Only when the user clearly says so, use `switch_landing_page`. It first returns a plan: show it in plain words and wait for a clear yes before confirming. Then give the user the page link.
