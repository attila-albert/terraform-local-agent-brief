# terraform-local-agent-brief

A tiny, dependency-free Terraform / OpenTofu module for writing a **six-line project brief** before you hand a task to an AI coding agent such as Claude Code, Codex, Gemini CLI or a local model. Also available for [Erlang/Elixir on Hex](https://hex.pm/packages/agent_brief), [Dart](https://pub.dev/packages/agent_brief), [Rust](https://crates.io/crates/agent-brief), [Go](https://pkg.go.dev/github.com/attila-albert/agent-brief) and [TypeScript on JSR](https://jsr.io/@ninjabuilder/agent-brief).

Vague requests make agents guess, and they guess big. A brief with six parts keeps the first version small and makes the agent's report easy to check:

1. **For**: who will use it, in one sentence
2. **Job**: the one thing version one must do end to end
3. **Done when**: two to five checks you can do yourself
4. **Out of scope**: what to leave for later
5. **Stack**: limits on the tech
6. **Report**: how the agent should tell you what changed

## Usage

```hcl
module "brief" {
  source  = "attila-albert/agent-brief/local"
  version = "0.1.0"

  audience     = "A yoga teacher who takes bookings by WhatsApp today"
  job          = "Students book a class and get a confirmation email"
  done         = ["I can book from my phone", "A full class shows as full"]
  out_of_scope = ["payments", "accounts"]
  stack        = "Plain HTML and one serverless function"
  report       = "Short list of files changed and what to test"
}
```

The module writes `BRIEF.md` (change it with `path`) and returns the text as the `brief` output. A `done` list with fewer than two or more than five checks fails validation.


## Why six lines

Each line answers a question the agent would otherwise answer for you. "Done when" is the most important one: checks you can do yourself, in a browser or on your phone, turn "it's finished" into something you can verify. "Out of scope" stops the agent from adding log-in, payments or an admin panel nobody asked for.

## Related

Made by the team behind [Ninja Builder](https://ninjabuilder.app), a desktop app for building apps with the AI plan you already pay for (Claude, ChatGPT, Gemini or a local model), with a live preview, checkpoints and playbooks.

## License

MIT

