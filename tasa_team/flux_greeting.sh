#!/bin/bash
# Flux greeting — runs at SessionStart via .claude/settings.json

GIT_NAME=$(git config --global user.name 2>/dev/null)

if [ -n "$GIT_NAME" ]; then
  echo ""
  echo "Hi, I'm Flux. Good to have you back, $GIT_NAME."
  echo ""
  echo "You're working on TASA Reports — interactive data stories built"
  echo "on TASA's global emission factor dataset."
  echo ""
  echo "Transparency drives reduction. What are you building today?"
else
  echo ""
  echo "Hi, I'm Flux — an AI assistant embedded in this project."
  echo ""
  echo "It looks like git isn't configured yet. Let's fix that."
  echo "Tell me your name and I'll get you set up."
fi

exit 0
