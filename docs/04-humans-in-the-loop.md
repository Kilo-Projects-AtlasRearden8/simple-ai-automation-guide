# 4. Keeping humans in the loop

"Human in the loop" means a person reviews and approves something before the automation finishes its most important step. You stay in charge. The computer does the prep work; you make the call.

## Why it matters

Automation is fast. People are careful. Combining them means:

- The computer drafts; you edit.
- The computer sorts; you confirm.
- The computer sends a draft email; you click Send.

This is especially important with AI, because AI can sound confident while being wrong. A human reviewer catches mistakes before they reach anyone else.

## The review gate pattern

A review gate is a checkpoint where the automation pauses and waits for you.

Typical review-gate flow:

1. **Trigger:** New form submission arrives.
2. **AI step:** Draft a reply email based on the submission.
3. **Pause:** Save the draft to a folder or send it to you as a notification. Do NOT send it yet.
4. **You:** Open the draft, edit if needed, click Send.
5. **Optional final step:** Log that you handled it.

## Step-by-step: review gate in Zapier

We will build a flow where a new Google Form response creates a Gmail draft — but you send it.

### Step 1: Trigger

1. New Zap. Trigger: **Google Forms** — "New Response."
2. Connect your Google account. Test the trigger.

### Step 2: Draft the reply (AI step)

1. Add step: **AI by Zapier** (or "Write text" / "Draft email").
2. Prompt example:

   ```
   Write a friendly, short reply email to this form submission. Thank them for reaching out, say someone will follow up within one business day, and ask what they would like to discuss. Keep it under 60 words.

   Submission details: {{form responses}}
   ```

3. Test the step. Read the draft carefully.

### Step 3: Pause for you

1. Add step: **Gmail** — "Create Draft."
2. Fill in:
   - **To:** The submitter's email from the form.
   - **Subject:** "Thanks for reaching out"
   - **Body:** The AI-generated draft from the previous step.
3. Test. Confirm the draft appears in Gmail — but nothing was sent.

### Step 4: You send it

Open Gmail, find the draft, read it, make any changes, and click Send.

### Step 5: Optional log

Add a final step: **Google Sheets** — "Create Spreadsheet Row." Log the date, the submitter's name, and "Handled by human." This creates a paper trail.

## Kill switch

Every automation should have a way to stop it quickly:

- In Zapier: turn the Zap off.
- In Make: turn the scenario off.
- Keep a list of your active automations somewhere you can find it (the worksheet in Chapter 5 helps).

If an automation ever behaves unexpectedly, turn it off first, investigate later.

## What should always have a human in the loop

- Sending emails or messages to clients, patients, or customers
- Posting publicly (social media, reviews, listings)
- Spending money or moving money
- Anything involving health information, legal documents, or personal identifiers
- Anything where a mistake would embarrass someone or cause real harm

## What can run without a human

- Saving email attachments to a folder
- Logging form responses to a spreadsheet
- Setting calendar reminders for yourself
- Summarizing articles for your own reading (not for sharing)

If you are unsure, add a human review step. It costs one minute and prevents many headaches.

---

*Credit: Asdale Dynamics, LLC (Indiana, formed October 2026). Beginner-friendly AI education, books, and practical tools.*
