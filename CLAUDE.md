# Odontome

Dental practice management app. Its users are dental professionals who aren't technical, so all UI copy is warm, simple and free of jargon.

## Conventions

- Use Tabler components before custom styling, so every screen looks and behaves the same.
- Add every string to all three locales (`config/locales/{en,es,pt}.yml`): practices use the app in each of them.
- Never use `default:` on `I18n.t` calls: a default hides a missing translation, and the other two locales ship without it.
- Stick to Rails conventions: model scopes, controller private methods and concerns, no query objects, service layers or patterns from other frameworks.
- Commit messages: `feat/fix/refactor(scope): description`.
- Tests: `bin/rails test` (the whole suite, about 30 s; a Stop hook runs it before you finish), or `bin/rails test test/functional/path`.

## The agent's MCP server

- Its tools return only names and internal IDs needed for scheduling, never a patient's email, phone, address, date of birth, allergies, medical history or insurance: these are patient records. A test checks every reading tool's response for them.
- When you change anything in the agent's MCP code (tools, parameters, auth, responses, security), update `docs/mcp-server.md` to match: practices connect their own assistants by it.
- `.env` is closed to Claude; anything that needs a secret from it goes through a script that reads it itself, as `bin/bugsnag` does.
