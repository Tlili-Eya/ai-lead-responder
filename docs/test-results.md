# Project 1 - Test results (9 Dec 2026)

Workflow: AI Lead Responder & CRM Qualifier (EN/AR/FR) - Azure Crest demo (fictional client, demo data)
Environment: n8n 2.50.7 self-hosted, Groq free tier (openai/gpt-oss-120b), Gemini free tier (gemini-flash-lite-latest), Google Sheets + Gmail

| Run | Scenario | Result |
|---|---|---|
| 1 | Groq model unavailable + Gemini overloaded/timeouts | All 9 valid leads answered by rule-based fallback, saved to CRM, replies sent. 0 leads lost |
| 2 | Normal run | 10 leads in 33 s. 9 qualified by Groq, 1 invalid rejected (422) |
| 3 | Normal run after fixes | 10 leads in 36.6 s. Emails delivered to inbox, phone numbers kept, scoring tuned |
| 4 | Failure test: Groq forced to fail | Gemini qualified all 9 leads automatically, replies sent (89 s incl. retries) |

## Lead outcomes (run 3)
| Lead | Lang | Request | Budget | Score | Tier |
|---|---|---|---|---|---|
| Khalid Al Mansoori | AR | 2-bedroom apartment purchase | 2.5 million AED | 88 | hot |
| Noura Al Qahtani | AR | off-plan investment | AED 1.5-2 million | 58 | warm |
| Claire Dubois | FR | villa rental | 250,000 AED per year | 55 | warm |
| James Carter | EN | investment | AED 4M | 90 | hot |
| Sophie Martin | EN | property management | - | 55 | warm |
| Youssef Benali | FR | furnished studio rental | - | 60 | warm |
| Fatima Al Zahra | AR | refund (complaint) | - | 10 | needs human |
| Lukas Becker | EN | market information | - | 20 | cold |
| SEO spam | EN | SEO services | $49 | 5 | spam, no reply |
| Ahmed | AR | invalid email | - | - | rejected 422 |

## Headline numbers for the case study
- ~3.7 s average per lead end-to-end (10 leads / 36.6 s, AI calls throttled 1 per 2 s on purpose)
- 3 languages (Arabic incl. Gulf dialect, French, English), replies personalised to area, budget and dates
- 0 leads lost across 4 runs, including both-AI-down and primary-AI-down scenarios
- $0 running cost (free tiers)
