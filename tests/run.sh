#!/usr/bin/env bash
# tmux screenshot harness. Compares the real nixvim config vs the lazyvim config,
# driving scripted keystrokes and diffing captured text grids against committed
# references (one ref per config+case), plus a human side-by-side REPORT.md.
#
# Why tmux and not mini.test: the nixpkgs wrappers inject their config via
# --cmd/VIMINIT; with mini.test's mandated --clean that config is dropped
# (verified: mapleader=nil, packpath absent), so only a real pty running the
# wrapper binary exercises the actual UI.
set -u
HERE=$(cd "$(dirname "$0")" && pwd)
source "$HERE/cases.sh"

NIXVIM=${NIXVIM:-$(nix build .#default --no-link --print-out-paths)/bin/nvim}
LAZYVIM=${LAZYVIM:-./result/bin/nvim}
MODE=${1:-test}   # test | shot | report
[ $# -gt 0 ] && shift
[ "${1:-}" = "--only" ] && CASE_OVERRIDE="${2:-}"

TMP=$(mktemp -d)
export XDG_CONFIG_HOME=$TMP/config XDG_DATA_HOME=$TMP/data XDG_STATE_HOME=$TMP/state XDG_CACHE_HOME=$TMP/cache
mkdir -p "$TMP/config" "$TMP/data" "$TMP/state" "$TMP/cache"
# fixtures run from an isolated non-git dir: telescope find_files falls back to cwd
# (no volatile repo file list), gitsigns finds no repo (stable sign column)
mkdir -p "$TMP/fixtures" && cp "$HERE/fixtures/sample.lua" "$HERE/fixtures/sample.txt" "$HERE/fixtures/sample.tsx" "$TMP/fixtures/"
export TERM=xterm-256color LANG=C.UTF-8
unset GIT_DIR GIT_WORK_TREE

trap 'tmux kill-session -t uitest 2>/dev/null; sleep 0.5; rm -rf "$TMP" 2>/dev/null || true' EXIT
mkdir -p "$HERE/screenshots"

capture() { tmux capture-pane -pt uitest 2>/dev/null; }

wait_idle() { # poll-until-stable (R3); max ~10s
  local prev="" cur i=0
  while [ $i -lt 40 ]; do
    sleep 0.25; cur=$(capture)
    [ -n "$cur" ] && [ "$cur" = "$prev" ] && return 0
    prev=$cur; i=$((i+1))
  done
}

send_seq() {
  local IFS=';'
  for t in $1; do
    case $t in
      l:*) tmux send-keys -t uitest -l -- "${t#l:}" ;;
      *)   tmux send-keys -t uitest "$t" ;;
    esac
    sleep 0.3
  done
}

# Mask unstable regions per case (R5):
# - all: clock in statusline (lualine shows wall time)
# - all: transient LSP progress spinner line (lazyvim attaches lua_ls slower)
# - dashboard/whichkey: pokemon header (random per run) masked before first marker
mask() {
  local case=$1
  case $case in
    explorer) awk '{print substr($0,1,40)}' ;; # crop to explorer box: preview pane border height animates
    dashboard) awk '/[Ff]ind [Ff]ile/{m=1} {if(!m) print "[MASKED-HEADER]"; else print}' ;;
    whichkey) awk '/➜/{f=1} f' | sed -E 's/^[^➜]*//' ;;
    sr) awk 'NR==40{print "[MASKED-SR-SL]"; next} 1' ;; # statusline row: pending-key echo ("s") lingers variably
    *) cat ;;
  esac | sed -E 's/[0-9]{1,2}:[0-9]{2}/[MASKED-TIME]/g; s/.*Neovim loaded.*/[MASKED-FOOTER]/; s|/tmp/tmp\.[A-Za-z0-9]+|[TMPDIR]|g' | grep -v 'Loading workspace\|Progress'
}

settle() { # wait until LSP spinner (if any) finishes; predicate not sleep (R3)
  local i=0
  while [ $i -lt 60 ]; do
    tmux capture-pane -pt uitest 2>/dev/null | grep -q 'Loading workspace\|Progress' || break
    sleep 0.5; i=$((i+1))
  done
  # let which-key popup / box animations finish (R3): screen stops changing
  wait_idle
}

take_shot() { # $1=cfg-name $2=bin $3=file-or-empty $4=keys
  local bin=$2 file=$3 keys=$4
  tmux kill-session -t uitest 2>/dev/null
  # per-config XDG dirs: nixvim's swap from the same fixture must not leak into lazyvim
  XDG_DATA_HOME=$TMP/data-$1 XDG_STATE_HOME=$TMP/state-$1 XDG_CACHE_HOME=$TMP/cache-$1 \
  mkdir -p "$TMP/data-$1" "$TMP/state-$1" "$TMP/cache-$1"
  XDG_DATA_HOME=$TMP/data-$1 XDG_STATE_HOME=$TMP/state-$1 XDG_CACHE_HOME=$TMP/cache-$1 \
  tmux new-session -d -s uitest -c "$TMP/fixtures" -x 120 -y 40 "$bin --cmd 'set noswapfile' ${file:+$file}"
  wait_idle
  [ -n "$keys" ] && { send_seq "$keys"; settle; wait_idle; }
  capture
}

fail=0
for c in "${CASES[@]}"; do
  IFS='|' read -r name pre keys <<< "$c"
  [ -n "${CASE_OVERRIDE:-}" ] && [ "$name" != "$CASE_OVERRIDE" ] && continue
  file=""; case "$pre" in fixture) file="$TMP/fixtures/sample.lua";; txt) file="$TMP/fixtures/sample.txt";; tsx) file="$TMP/fixtures/sample.tsx";; esac

  n=$(take_shot nixvim "$NIXVIM" "$file" "$keys" | mask "$name")
  l=$(take_shot lazyvim "$LAZYVIM" "$file" "$keys" | mask "$name")

  case $MODE in
    shot)
      printf '%s\n' "$n" > "$HERE/screenshots/nixvim-$name.txt"
      printf '%s\n' "$l" > "$HERE/screenshots/lazyvim-$name.txt"
      echo "shot: $name"
      ;;
    report)
      { echo "## $name"
        echo "### nixvim"; printf '%s\n' "$n" | sed 's/^/    /'
        echo "### lazyvim"; printf '%s\n' "$l" | sed 's/^/    /'
        echo
      }
      ;;
    test)
      for pair in "nixvim:$n" "lazyvim:$l"; do
        cfg=${pair%%:*}; shot=${pair#*:}
        ref="$HERE/screenshots/$cfg-$name.txt"
        [ -f "$ref" ] || { printf '%s\n' "$shot" > "$ref"; echo "note: created $cfg-$name"; continue; }
        if ! diff -q "$ref" <(printf '%s\n' "$shot") >/dev/null; then
          echo "FAIL $cfg/$name:"; diff "$ref" <(printf '%s\n' "$shot") | head -20
          fail=1
        else
          echo "ok $cfg/$name"
        fi
      done
      ;;
  esac
done

[ "$MODE" = report ] && { mkdir -p "$HERE/screenshots"; exit 0; }
exit $fail
