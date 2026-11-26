# live-screen: show a herdr pane live on a meeting page

Copied from AskEffi/live-notes `tools/herdr-live-screen/` (26 November 2026, Nitsan and Peter pairing), so Vibe users have it here.

1. Make a Markdown page with a slot: `PUT <agent link>/pages/vibe-live?agent=<name>` whose body has a line `<?slot screen?>`; keep the answer's `owner_key` in a file (never commit it).
2. `LINK=<agent link> AGENT=<name> PAGE=vibe-live KEY=<key file> sh tools/live-screen.sh &` — every 5 s, when the pane changed, it sends the pane verbatim to the slot. Nothing goes through the agent's context.
