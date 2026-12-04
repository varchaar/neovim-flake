# UI comparison scenarios (data table).
# Format: name|pre|keys
#   pre:  "" = empty buffer at startup | "fixture" = open tests/fixtures/sample.lua
#   keys: ';'-separated tokens; 'l:foo' literal text (send-keys -l), 'Space'/'Down'/
#         'Escape'/'CR'/'C-w' etc = named keys (C-w keeps its dash)
# Mask lines per case: see mask() in shot.sh (random pokemon header).
CASES=(
  "dashboard||"
  "whichkey||Space"
  "explorer|fixture|Space;e"
  "buffer|fixture|"
  "completion|txt|i;l:hello"
  "split|fixture|C-w;v;C-w;h"
  "telescope|fixture|Space;ff"
  "grep|fixture|Space;/"
  "sr|fixture|Space;s;r"
  "xx|fixture|Space;x;x"
  "gg|fixture|Space;g;g"
  "tsx|tsx|"
)
