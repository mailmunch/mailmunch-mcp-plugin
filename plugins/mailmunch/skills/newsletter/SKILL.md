---
name: newsletter
description: Plan, write and send a newsletter or one-off broadcast email with MailMunch. Use when the user wants to email their list, announce something, or send a regular newsletter.
---

# Newsletter or broadcast

1. **Audience.** Ask who should get it. `list_lists` and `list_segments` show the options; `preview_audience` shows how many contacts match. Make a segment with `create_segment` if the user describes a group that doesn't exist yet.
2. **Look back.** `top_emails` and `get_email_report` on recent sends show which subjects and topics did well. Use that to suggest a subject line and angle.
3. **Design.** Offer a template gallery with `list_email_templates`, or design from scratch. Create the draft with `draft_email` and refine with `edit_email`. Add the user's pictures with `upload_image` if they share any.
4. **Check before sending.**
   - A verified sender address (`list_senders`; `add_sender` if none).
   - Subject, preview text and a clear call to action.
   - `send_test_email` to the user's own address.
   - If they want, `start_ab_test` to compare two subject lines.
5. **Send or schedule.** Only when the user clearly asks, call `send_broadcast`. It first returns a plan (audience size, time, subject): show it in plain words and wait for a clear yes before confirming. Sending can't be undone. A scheduled send can be stopped with `cancel_scheduled_broadcast`.
6. **Afterwards.** Offer to check results with `get_email_report` a day later, and `resend_to_non_openers` if the user wants a second try.
