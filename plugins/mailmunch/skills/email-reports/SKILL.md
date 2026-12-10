---
name: email-reports
description: Explain how the user's Mailmunch emails, forms, automations and list growth are performing, and suggest improvements. Use when the user asks about results, open or click rates, sign-ups, or what to improve.
---

# Reports and what to do next

1. **Pick the scope.** One email (`get_email_report`), the best recent emails (`top_emails`), two emails side by side (`compare_emails`), a form (`get_form_report`), an automation (`get_journey_report`), or the list over time (`get_list_growth`). `get_account_overview` gives the big picture.
2. **Explain in plain words.** Lead with the one or two numbers that matter for the user's question, compare with their own recent results rather than generic benchmarks, and say when numbers are too small to draw conclusions.
3. **If a number is unavailable**, say so; don't treat it as zero.
4. **Suggest next steps** that the user can do with Mailmunch, for example:
   - Low opens: a clearer, more specific subject line next time, or check the sender address.
   - Good opens but few clicks: one clear call to action, higher up in the email.
   - Many sign-ups but weak first emails: improve the welcome email.
   - Slow list growth: a popup or landing page with a clear offer; `set_up_ab_test` can try two versions of a form or landing page.
5. Offer a chart of the numbers if it helps the user see the trend.
