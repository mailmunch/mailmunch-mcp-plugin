# Mailmunch for Claude, ChatGPT and Codex

Run your [Mailmunch](https://www.mailmunch.com) email marketing by asking your AI assistant: find and
segment contacts, build sign-up forms, popups and landing pages, draft newsletters and welcome emails,
set up automations, and read your reports.

## What's inside

- **Mailmunch connector**: connects your assistant to `https://mcp.mailmunch.com/mcp`. You sign in
  with your Mailmunch account; no API key is needed.
- **Skills** that guide the assistant through common jobs:
  - `get-started`: a tour of your account and good first steps
  - `signup-form-and-welcome-email`: a form or popup, a welcome email, and the install code
  - `newsletter`: plan, write, test and send a broadcast
  - `landing-page`: build, preview and publish a landing page
  - `email-reports`: explain results and suggest what to improve

The same skills are used by the Claude plugin (`.claude-plugin/`) and the ChatGPT and Codex plugin
(`openai/plugin.json` and `openai/mcp.json`).

## Connecting and permissions

The first time your assistant uses Mailmunch, Mailmunch opens a "Connect an app" screen where you
choose which sites it may reach and what it may do:

- **See your account**: contacts, lists, tags, segments, forms, landing pages, emails, automations
  and reports.
- **Make drafts**: also add and update contacts and create forms, pages, emails and automations,
  all switched off.
- **Send and switch things on**: also send broadcasts, switch forms, pages and automations on,
  import or export contacts, and manage team members. The assistant shows you a plan and waits for
  your yes every time, and sends or deletions that can't be undone are marked as such.

Change the sites or lower the permission, or disconnect, any time in Mailmunch under
**My Account > Connected apps**.

## What the Mailmunch tools can do

Most tools only read your account or make drafts that stay switched off. These tools act for real,
and only when you gave the connection the **Send and switch things on** permission. Each one first
shows you a plan, and does nothing until you say yes:

- **Send email**: send or schedule a broadcast (`send_broadcast`), resend a broadcast to people who
  didn't open it (`resend_to_non_openers`), and cancel a scheduled broadcast
  (`cancel_scheduled_broadcast`). A test email (`send_test_email`) only goes to your site's own verified sender addresses, never to
  contacts.
- **Publish**: switch a sign-up form or popup, landing page, automation, drip series or welcome
  email on or off (`switch_form`, `switch_landing_page`, `switch_journey`, `switch_drip_series`,
  `switch_welcome_email`), add display rules to a form (`add_form_display_rule`), and create discount
  coupons (`create_coupon`).
- **Delete, permanently**: delete a contact, list, tag, segment, form, email, automation or landing
  page (`delete_item`); delete a whole site with everything in it (`delete_site`, account owner
  only); remove a sending or landing page domain (`remove_domain`) or tracking domain
  (`remove_tracking_domain`); delete an unused team role (`delete_role`). These can't be undone.
- **Change who has access**: invite a team member (`invite_team_member`, which emails them), resend
  an invitation, change a member's role (`change_member_role`), create or edit roles (`save_role`),
  and remove a member's access (`remove_team_member`).
- **Move contact data**: import contacts (`import_contacts`) and export them to a file
  (`export_contacts`).

None of the tools take payments or change your Mailmunch plan or billing.

## Install

- **Claude and Claude desktop**: add Mailmunch from the directory, or add a custom connector with the
  URL `https://mcp.mailmunch.com/mcp`.
- **Claude Code**:
  ```
  /plugin marketplace add mailmunch/mailmunch-mcp-plugin
  /plugin install mailmunch@mailmunch
  ```
  Then run `/mcp`, pick `mailmunch` and choose **Authenticate**.
- **ChatGPT and Codex**: find Mailmunch in the plugin directory once it is listed. Until then, add
  `https://mcp.mailmunch.com/mcp` as a custom connector where your workspace allows it.

## What the plugin sends where

The skills are instructions only; they run no code. All Mailmunch data goes between your assistant
and Mailmunch's own server at `mcp.mailmunch.com`. See the
[Mailmunch privacy policy](https://legal.mailmunch.com/privacy/) for how Mailmunch handles your data.

## Building the ChatGPT and Codex package

`scripts/build-openai-zip.sh` zips `openai/plugin.json`, `openai/mcp.json` and `openai/assets/` with the
shared `skills/` and `LICENSE` from `plugins/mailmunch` into `dist/mailmunch-openai-plugin-<version>.zip`.

## Support

Email support@mailmunch.com.
