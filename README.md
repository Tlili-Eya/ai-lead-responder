# AI Lead Responder and CRM Qualifier

An n8n workflow that reads each new enquiry, scores it, saves it to a CRM and replies in the customer's language: English, Arabic or French.

![86-second demo: enquiries run through the workflow, the CRM fills and replies arrive](images/demo.gif)

[Download the demo in full quality](https://github.com/Tlili-Eya/ai-lead-responder/raw/main/docs/demo.mp4) · [Case study (PDF)](docs/case-study.pdf) · [Test results](docs/test-results.md)

## Architecture

![Architecture diagram](images/architecture-diagram.png)

> This is a portfolio project. The business, Azure Crest Properties, is fictional and all enquiries are test data.

## Results from the test runs (9 December 2026)

| What I tested | What happened |
|---|---|
| Normal run, 10 enquiries | Finished in 36.6 s. 9 qualified, 1 rejected for an invalid email |
| Main AI model forced to fail | The second model qualified all 9 valid enquiries |
| Both AI models unavailable | Fixed rules handled all 9 valid enquiries |
| Valid enquiries lost over 4 runs | 0 |

Everything ran on free tiers.

## How it works

1. **Receive:** a webhook accepts enquiries from a form or any other tool.
2. **Check:** invalid requests get a `422` response that lists the problems.
3. **Qualify:** an AI model returns JSON with the intent, budget, timeline and a score from 0 to 100.
4. **Verify:** code checks the AI's answer before anything uses it. Unknown values are replaced and scores are kept in range.
5. **Act:** three branches run from the same result:
   - save or update the lead in Google Sheets
   - alert the owner about hot leads and complaints
   - reply by email, except to spam

| CRM filled by the workflow | Reply in Arabic |
|---|---|
| ![CRM sheet](images/01-crm-sheet.png) | ![Arabic reply](images/03-reply-arabic.png) |

More: [owner alert](images/02-owner-alert-hot-lead.png) · [French reply](images/04-reply-french.png) · [English reply](images/05-reply-english.png)

## When something fails

| Failure | Response |
|---|---|
| Groq fails after 3 tries | Gemini takes over |
| Gemini also fails | Fixed rules score the lead and send a safe reply |
| Google Sheets fails after 3 tries | One alert to the owner, and replies are still sent* |
| Email fails after 3 tries | The response is marked `reply_failed_queued_for_human` |

*Built into the workflow, but not part of the four recorded test runs.

## Run it yourself

You need n8n (tested on 2.50.7), a Google account, and free Groq and Gemini API keys.

1. In n8n, import `workflow.json`.
2. Create a Google Sheet with a tab named `Leads`, and paste the headers from `crm-sheet-headers.csv` into row 1.
3. Add your credentials in n8n:
   - **Groq node:** Header Auth, name `Authorization`, value `Bearer YOUR_KEY`
   - **Gemini node:** Query Auth, name `key`, value `YOUR_KEY`
   - **Google Sheets and Gmail nodes:** Google OAuth
4. Open the **Settings** node and enter your email and Google Sheet ID.
5. Keep `demo_mode: true`, so every reply goes to your own inbox.
6. Run **Manual Test Run**. To test the webhook instead, use `test/send-test-leads.ps1` in PowerShell.

## Known limits

- The webhook has no authentication. Add it before using this in production.
- Leads are matched by email, or by phone if there is no email. A second enquiry from the same person updates the first row.
- The WhatsApp branch is included but switched off, and has not been tested live.
- Scores come from an AI model, so they can vary slightly between runs.

## Built with

n8n, JavaScript, Groq (`openai/gpt-oss-120b`), Gemini Flash-Lite, Google Sheets API, Gmail API

---

Built by Eya Tlili, computer engineering student at ESPRIT, Tunisia.
