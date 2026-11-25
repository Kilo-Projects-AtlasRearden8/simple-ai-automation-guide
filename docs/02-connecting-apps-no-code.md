# 2. Connecting apps with no-code tools

"No-code" means you build the connection by clicking and choosing, not by writing code. Think of it like building with LEGO bricks: you pick a trigger ("when this happens") and one or more actions ("then do that").

## Popular no-code tools

| Tool | Best for | Free tier? |
|------|----------|------------|
| Zapier | Simple two-app connections, easy to learn | Yes (limited) |
| Make (formerly Integromat) | Visual workflow builder, more steps for free | Yes (generous) |
| Microsoft Power Automate | If you already use Office 365 | Yes (limited) |
| IFTTT | Very simple home/app connections | Yes |

This chapter uses **Zapier** as the main example, because it is the most beginner-friendly. The ideas transfer to Make and Power Automate.

## Anatomy of an automation (Zapier calls it a "Zap")

Every Zap has two parts:

1. **Trigger** — The event that starts it. Example: "New email in Gmail."
2. **Action** — What happens next. Example: "Save attachment to Google Drive."

You can add more actions after the first one. Example: "Save attachment to Google Drive, then send me a Slack message, then log the row in a Google Sheet."

## Step-by-step: your first Zap

We will connect Gmail to Google Drive: whenever you receive an email with an attachment, save the attachment to a folder called "AI Automation Inbox."

### Step 1: Create a free Zapier account

Go to zapier.com and sign up with an email address. Use the free plan to start.

> **Privacy tip:** Use a dedicated email address for automations if you have one, and never paste passwords, API keys, or patient/client data into tool descriptions. This guide is local-first and secret-free by design.

### Step 2: Click "Create Zap"

Give it a name, like "Save Gmail attachments to Drive."

### Step 3: Choose the trigger

1. Search for **Gmail**.
2. Select the event **New Attachment**.
3. Connect your Gmail account when prompted (Zapier will ask to log in through Google).
4. Choose your inbox or label.
5. Click **Continue** and **Test trigger**. Zapier will show you a recent email with an attachment as a sample.

### Step 4: Choose the action

1. Search for **Google Drive**.
2. Select the event **Upload File**.
3. Connect your Google Drive account.
4. Map the fields:
   - **Drive:** Choose "My Drive" or a specific folder.
   - **File:** Choose "Attachment" from the Gmail trigger.
   - **File Name:** Choose "Attachment Name."
5. Click **Continue** and **Test action**. Check your Google Drive folder to confirm the file appeared.

### Step 5: Turn it on

Click **Turn on Zap**. Your automation is now live.

## Step-by-step: add an AI step (optional)

If your no-code tool has an AI step (Zapier has "AI by Zapier"; Make has AI modules), you can insert it between trigger and action:

Example flow:
1. **Trigger:** New email in Gmail.
2. **AI step:** "Summarize this email in two sentences."
3. **Action:** Send the summary to yourself as a Slack message or SMS.

This is where automation becomes AI automation: the tool reads the email and writes something new from it.

## Common beginner mistakes

- **Too many steps at once.** Build one trigger + one action first. Test it. Then add more.
- **Forgetting to test.** Every step has a "Test" button. Use it before turning the Zap on.
- **Leaving test Zaps on.** Turn off or delete Zaps you were just experimenting with, so they do not run forever.
- **Connecting the wrong accounts.** Double-check which Gmail or Drive account is linked.

## When you outgrow no-code

No-code tools are wonderful, but they can get expensive as your task volume grows. If you find yourself paying a lot for simple moves, that is a good sign to look at lightweight scripts or local tools later. This guide keeps you in no-code territory because it is the gentlest place to start.

---

*Credit: Asdale Dynamics, LLC (Indiana, formed October 2026). Beginner-friendly AI education, books, and practical tools.*
