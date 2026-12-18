# What matters in an Odontome review

Odontome holds dental patients' records, for practices run by people who aren't technical.

## Always Important

- **Patient data leaving the app.** The agent's MCP tools (`app/controllers/api/agent/`) may return only names and internal IDs. Any email, phone, address, date of birth, allergies, medical history or insurance in a response, a log line, an error message or a third-party call (Bugsnag, Stripe, mail) is Important. So is a change to those tools that doesn't update `docs/mcp-server.md`.
- **One practice seeing another's data.** Every query for practice data is scoped to the current practice.
- **Money.** Stripe webhooks, billing and subscription status.
- **Losing or changing a record the user didn't ask to change:** appointments, patients, odontograms.

## How to report

- A claim about behaviour cites the file and line that shows it.
- When a bug is one case of a pattern, say so and list every place it occurs.
- Copy that isn't in all three locales (`en`, `es`, `pt`) is a bug.
- Style and naming are Nits, five at most.
- Skip lockfiles, generated files and anything CI already checks.
