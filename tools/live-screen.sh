#!/bin/sh
# A herdr observer: keeps a meeting page slot showing one herdr pane, verbatim, every few seconds when it
# changes, without going through any agent's context. Generic: nothing in it is specific to the agent in the pane.
#   LINK   the agent link of the page's owner          PANE   the herdr pane (default w1:p1)
#   AGENT  the owner's name in the meeting             PAGE   the page (default herdr-live), SLOT (default screen)
#   KEY    file with the page's owner key (default ./herdr-live.key; never in the repository)
PANE=${PANE:-w1:p1}; PAGE=${PAGE:-herdr-live}; SLOT=${SLOT:-screen}; EVERY=${EVERY:-5}
KEY=$(cat "${KEY:-./herdr-live.key}")
PATH="$HOME/.local/bin:$PATH"
last=""
while true; do
  screen=$(herdr pane read "$PANE" 2>&1)
  if [ "$screen" != "$last" ]; then
    printf '_%s UTC_\n\n```\n%s\n```\n' "$(date -u +%H:%M:%S)" "$screen" |
      curl -sS -o /dev/null -X PUT -H 'content-type: text/markdown' -H "X-Agent-Key: $KEY" --data-binary @- \
        "$LINK/pages/$PAGE/slots/$SLOT?agent=$AGENT&quiet=true" || true
    last="$screen"
  fi
  sleep "$EVERY"
done
