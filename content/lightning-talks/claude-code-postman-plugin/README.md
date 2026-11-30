# Claude Code + Postman Booth Demo

> [Lightning talk](../../../templates/formats/lightning-talk.md) — target length **10 minutes**.
> Delivered at booths and meetups.

A repeatable ~10 minute tradeshow booth demo showcasing the [Postman Plugin for Claude Code](https://github.com/postmanlabs/postman-plugin) ([docs](https://learning.postman.com/docs/postman-plugin/overview)). Uses the real [Postman Liftoff Content API](https://www.postman.com/liftoff/api/content) as demo content.

**The story:** Your APIs aren't ready for AI agents. The Postman Claude Code plugin takes you from bare endpoints to an AI- and production-ready API — spec generation, a runnable collection with tests, a local mock, and agent readiness scoring — all through natural language, using tools developers already love.

## Product summary

- **Product:** Postman Claude Code Plugin
- **Use case:** Help developers turn their APIs into AI- and production-ready services using natural language in Claude Code.
- **Duration:** 10m
- **CTA:** Claude Code Plugin install commands (`claude plugin install postman@claude-plugins-official`, `npx @postman/postman-plugin@latest`) and the [Building with AI learning path](https://www.postman.com/liftoff/learning-paths/building-with-ai/)

## Pre-requisites

| Requirement | How to get it |
|---|---|
| **Claude Code** v1.0.33+ | [claude.ai/code](https://claude.ai/code) |
| **Postman account** | [postman.com/signup](https://www.postman.com/signup) — free tier works |
| **Postman API Key** | [Settings > API Keys](https://go.postman.co/settings/me/api-keys) — generate a key named "Claude Code" |
| **Postman Claude Code Plugin** | `claude plugin marketplace add anthropics/claude-plugins-official` then `claude plugin install postman@claude-plugins-official`, or `npx @postman/postman-plugin@latest` to install into every detected agent |

### Postman workspace setup

Optional. The demo runs locally and needs no workspace. Only create one if you want to show the collection in Postman (cloud) after pushing it:

1. Go to [postman.com](https://www.postman.com)
2. Create a new **Personal** workspace named "Liftoff Booth Demo"
3. Note the workspace ID from the URL (you'll select it during setup)

## Setup

Run the setup script before each demo session:

```bash
./scripts/setup.sh
```

The script checks:
- Claude Code CLI is installed
- Postman plugin is installed (installs if missing) and updated to the latest version
- `POSTMAN_API_KEY` is set
- `sample-api/` is clean (no leftover spec from a prior run)
- Presentation file is in place and opened in browser

### Authentication

**Option A: API Key (recommended for demos — no browser needed)**
```bash
export POSTMAN_API_KEY=PMAK-your-key-here
```
Add to `~/.zshrc` or `~/.bashrc` to persist across terminal sessions.

**Option B: Browser sign-in (interactive)**
1. Run `postman login` in a terminal (the plugin installs the Postman CLI when it's missing), or let the agent prompt you the first time a task needs the cloud
2. A browser window opens for Postman sign-in

Local work (spec, collection, local mock) needs no account.

### Pre-demo checklist

- [ ] Terminal open in this directory with Claude Code running
- [ ] Font size large enough for booth audience (Cmd+= to increase)
- [ ] Presentation open on booth monitor (`presentation/index.html`)
- [ ] No `postman/` or `.postman/` folder left in this directory or in `sample-api/` (setup and teardown remove them)
- [ ] No `openapi.yaml` in `sample-api/` (teardown removes it; the demo generates it live)

---

## Talk Track & Click Track

**Total time: ~10 minutes**

The demo story: "AI agents are the new consumers of your APIs. But most APIs aren't ready — no spec, no structured errors, no discoverability. The Postman Claude Code plugin makes your APIs AI- and production-ready, all through natural language in tools you already use."

---

### Act 1: The Problem (1 min)

#### Talk Track

> "AI agents are going to call your APIs. Not humans clicking buttons — autonomous agents that need to discover endpoints, understand schemas, handle errors, and recover from failures. The question is: are your APIs ready for that?"

> "Most aren't. And the first reason is simple — most APIs don't even have a spec. Without a spec, an AI agent can't discover what your API does. Let me show you how the Postman plugin for Claude Code fixes that."

> "Here's a real API — the Postman Liftoff Content API. It has two endpoints: one for learning paths, one for modules. No spec, no documentation. An AI agent would have no idea this API exists. Let's change that."

#### Click Track

**Show:** Open a browser tab to `https://www.postman.com/liftoff/api/content/learning-paths` so the audience can see the raw JSON response — real data, no spec wrapping it.

**Show:** Open a second tab to `https://www.postman.com/liftoff/api/content/modules` — same thing, raw JSON, no documentation.

**Show:** Switch to the terminal with Claude Code running in this directory. The audience should see the empty `sample-api/` folder — no spec exists yet.

---

### Act 2: Generate the Spec (2 min)

#### Talk Track

> "Step one toward AI readiness: your API needs a spec. Writing one by hand takes half a day. Let's do it in 30 seconds."

_(wait for Claude to finish generating)_

> "Claude called the live endpoints, analyzed the response shapes, and produced a complete OpenAPI spec — endpoints, schemas, real examples from the actual API. That's the foundation every AI agent needs to discover and understand your API."

#### Click Track

**Show:** The Claude Code terminal, focused so the audience can read the prompt and watch Claude work.

**Do:** Type this prompt into Claude Code:

```
I have an API with two endpoints:
- https://www.postman.com/liftoff/api/content/learning-paths
- https://www.postman.com/liftoff/api/content/modules
Call both endpoints, examine the responses, and generate an OpenAPI 3.0 spec. Save it to sample-api/openapi.yaml
```

**Show:** After Claude finishes, open `sample-api/openapi.yaml` in the editor so the audience can see the generated spec — schemas, examples, metadata all derived from the live API.

---

### Act 3: Collection and Tests (2 min)

#### Talk Track

> "A spec on disk is good. A collection you can run is better. The plugin turns the spec into a Postman collection, saved as plain files in the repo, so you review and commit it like any other code."

_(wait for the collection and tests)_

> "No account, no cloud, nothing to click. The collection is a folder of YAML files next to the spec, and Claude added a test to every request."

#### Click Track

**Do:** Type this prompt into Claude Code:

```
Create a Postman collection from sample-api/openapi.yaml, add tests to every request, and run them.
```

**Show:** Open the new `postman/collections/` folder in the editor (Claude may create it at the repo root or inside `sample-api/`): one YAML file per request, plus an environment file with the base URL, and the tests. Point out that it is plain files, ready for a pull request.

**Show:** The test run output in the terminal. Replay with plugin 2.6.0: 2 requests, 10 assertions, all passing, in 40 to 75 seconds (14 assertions with 2.3.0). Claude checks status, JSON content type, `total` against the array length, required fields and types, and unique ids against the live API.

> Local work needs no sign-in. Pushing to a Postman workspace (cloud) is a separate, optional step that asks you to sign in first. Skip it in this demo.

---

### Act 4: Mock Server (2 min)

#### Talk Track

> "AI agents need reliable, predictable responses to test against. A mock gives them that, and your frontend team gets to build in parallel."

_(wait for the mock to start)_

> "Claude generated a mock from the spec. It is a small folder with a config and a handler, and it runs on localhost. Same idea, no infrastructure."

#### Click Track

**Do:** Type this prompt into Claude Code:

```
Create a mock for this API from the spec, run it, and call GET /learning-paths on it with curl.
```

**Show:** The mock folder `postman/mocks/<name>/` (`config.yaml` and `default.js`), then the curl response coming back from `localhost`.

> The mock serves the paths the spec declares, including the server base path (for example `/liftoff/api/content/learning-paths/`, not `/learning-paths`; the live API redirects to the trailing-slash form, so the generated spec may use it). In both replays Claude worked this out on its own.
>
> The mock invents values from the schema, so its data is thin: 2 items while `total` says 5, `"string"` as the `id`, random numbers, malformed URLs. Say so on stage, it sets up Act 5.

**Optional:** To get a shareable URL, ask Claude to deploy the mock. This needs `postman login`, so only do it when you are signed in.

---

### Act 5: Test Against the Mock (1.5 min)

#### Talk Track

> "Now the loop closes. The same tests that ran against the real API run against the mock, in the same command line. That is what a CI job does on every pull request."

#### Click Track

**Do:** Type this prompt into Claude Code:

```
Run the collection tests against the mock instead of the live API.
```

**Show:** The run in the terminal. Replay result: with 2.6.0, 4 of 10 assertions pass and 6 fail (with 2.3.0, 10 of 14 passed). The status and content-type checks pass; `total` against the array length, the item schema (an `http://` URL) and unique ids fail, because the mock returns 2 items for a `total` of 5 and every `id` is `"string"`. Claude adds a `Mock` environment file pointing at `localhost:4510` to run the same collection. Do not hide it, it is the point:

> "The same tests that passed on the real API fail on the mock. They caught that my mock doesn't behave like the real API. That is what you want from tests."

If time is short, skip this act and go straight to Act 6.

---

### Act 6: AI Agent Readiness, the Punchline (2 min)

#### Talk Track

> "Now for the big question, the one this whole demo has been building toward. Is this API actually ready for AI agents?"

_(wait for the readiness report)_

> "The plugin scores the spec out of 100. This API is small and simple, so it scores 100. But look at what it could not measure: error handling, rate limits, response size. A perfect score with unmeasured signals is not the same as ready."

> "When we started, this API had no spec, no collection, no mock. Now it has all three, plus a score, an honest list of what is still unknown, and the fixes. Real examples in the spec would also repair the mock from Act 4."

#### Click Track

**Do:** Type this prompt into Claude Code:

```
Is my Liftoff Content API ready for AI agents?
```

**Show:** Walk the audience through the answer: the overall score and its bucket (Limited, Fair, Good or Excellent), then the signals the tool could not measure and the fixes Claude proposes.

**Replay result (same with 2.3.0 and 2.6.0):** 100/100 (Excellent) on both the spec and the collection, with 3 and 5 unmeasured signals. Claude itself pointed out that 100 overstates readiness: no documented error responses, no rate limit information, no saved examples.

**Do (if time allows):** Ask Claude to add the live API's real responses as examples in the spec and regenerate the mock. This fixes the data from Act 4 and the failing tests from Act 5.

> The score will not go up from 100. Do not promise a number or a score change on stage, the exact result depends on the spec generated that run. The story is what the score cannot see.

---

### Act 7: The Close (30 sec)

#### Talk Track

> "AI agents are coming for your APIs. The question isn't if, it's when. The Postman plugin for Claude Code gets you ready — from zero spec to AI-ready, all through natural language."

> "And this isn't just Claude Code. The Postman plugin also works with Cursor, Codex, Antigravity, and GitHub Copilot CLI — the same capabilities, in whatever tool you already use."

> "Open source. Free. One command."

> "Want to try it yourself? Walk through the Building with AI learning path on Postman Liftoff — it takes you through everything you just saw, step by step."

#### Click Track

**Show:** The presentation slide with the install command (slide 5 — navigate to it manually).

**Show:** Point to the CTA URL on the slide or have it ready in a browser tab:

`https://www.postman.com/liftoff/learning-paths/building-with-ai/`

---

## Tear Down / Reset

Run the teardown script after each demo:

```bash
./scripts/teardown.sh
```

The script:
- Deletes all generated files in `sample-api/` (including the spec)
- Reminds you to clean up Postman artifacts (collections, mocks, environments)
- Prints quick-cleanup commands you can run in Claude Code

### Full reset between demo days

```bash
./scripts/teardown.sh
./scripts/setup.sh
```

## Troubleshooting

| Issue | Fix |
|---|---|
| Plugin not loading | `claude plugin list` to verify. Reinstall with `claude plugin install postman@claude-plugins-official` (or `npx @postman/postman-plugin@latest`) |
| Auth expired | Re-run `postman login` or refresh your API key |
| Collection or tests missing | Check that `sample-api/openapi.yaml` exists, then re-run the Act 3 prompt. Run `postman status` to see what is set up. |
| Mock returns "Endpoint not defined" | Call the path the spec declares, including the server base path. Check the mock's startup log for the route list. |
| "MCP server restarting" | Normal after OAuth. Wait 5 seconds and retry. |

## Additional Resources

| Resource | Link |
|---|---|
| **Building with AI** learning path (CTA) | https://www.postman.com/liftoff/learning-paths/building-with-ai/ |
| Postman Claude Code Plugin repo | https://github.com/postmanlabs/postman-plugin |
| Postman plugin docs | https://learning.postman.com/docs/postman-plugin/overview |
| Postman Liftoff platform | https://www.postman.com/liftoff |
| Postman MCP Server docs | https://learning.postman.com/docs/ai/model-context-protocol/ |
| Claude Code Plugin module (Liftoff) | https://www.postman.com/liftoff/modules/claude-code-plugin |
| Postman MCP module (Liftoff) | https://www.postman.com/liftoff/modules/postman-mcp |
| Agent Mode Basics module (Liftoff) | https://www.postman.com/liftoff/modules/agent-mode-basics |
