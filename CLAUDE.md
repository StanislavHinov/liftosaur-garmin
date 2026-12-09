# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

The project guide for every coding agent is AGENTS.md: commands, definition of done, architecture, testing rules, Connect IQ traps and the Liftosaur API facts. It is imported here so there is one source to keep current.

@AGENTS.md

## Claude Code specifics

- Simulator runs (`scripts/test.sh`, `scripts/preview.sh`) take 15-60 s and share one simulator: run them one at a time, never in parallel.
- To see a preview, capture only the simulator window (find its id with `CGWindowListCopyWindowInfo`, then `screencapture -l <id>`), never the whole screen.
- Background tests take about 5 minutes per wake-up: run them with `run_in_background` and wait for the notification.
- Commit as the noreply identity already set in the repo's git config. Use it in the Liftosaur fork too (`git config user.email` there), never the account email.
- Don't merge pull requests, even your own: the auto-mode check blocks it, and the maintainer merges. Open the PR, then say what to merge and what comes after (for a release: merge, then `scripts/release.sh <version>`).
- Social posts (Reddit, LinkedIn) and store listing text are drafts in the reply: the user publishes them. Comment on or close GitHub issues only when asked.
- The Liftosaur fork is cloned at `../liftosaur` (remotes `origin` = fork, `upstream` = astashov). This machine's Node 26 is too new for it: run its tools as `npx -y -p node@22 node <script>`, for example `TS_NODE_TRANSPILE_ONLY=1 npx -y -p node@22 node node_modules/mocha/bin/mocha.js -r ts-node/register --timeout 0 test/api.test.ts`.
- Store upload folders from before this repo (`../release-*`) hold old packages and form text; `../release-1.3.0` and `../release-1.4.0` belong to the earlier listing, not to versions of this one.
