# 27. An AI assistant changes the rules through MCP

Status: accepted. Extends [26](0026-the-visa-data-is-checked-every-week.md).

## Context

Some rules are announced before Wikipedia's tables show them, and conditions are written by hand. An AI assistant can find and word them, but it should not edit JSON by hand: a typo in a code or a way in breaks the data, and the two files that hold a rule must agree.

## Decision

- `tool/data/data_mcp.py` is a Model Context Protocol server over stdin and stdout, standard library only. `.mcp.json` registers it for Claude Code in this repo.
- Its tools read the rules, and add or remove announced changes with a date and conditions in both languages of the app. Every call is checked with the converter's own rules, and the passport's file is rewritten from the hand-written file with `build_passport.apply_curated`, without reading Wikipedia.
- It only writes the working tree. Changes reach the app through a pull request and its checks, like any other.
- The documents in the app stay out of reach: they are stored on the phone, and the app has no server.

## Consequences

- A refused call says why, so the assistant can correct itself.
- Rules from Wikipedia's tables and perks still change only through the weekly sync and by hand.
- Letting an assistant add a document to the app would need a link the app opens with the form filled in, or a server; neither exists yet.
