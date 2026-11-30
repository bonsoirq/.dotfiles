# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

@AGENTS.md

## Claude-specific rules

- Commits and PRs: no Claude attribution. Omit `Co-Authored-By: Claude ...` trailers, "Generated with Claude Code" footers, and any other mention of Claude.
- Subagents: when spawning any subagent (Agent tool), start its prompt with an instruction to invoke the `chisle:chisle` skill first, so it runs in chisle mode.
