#!/usr/bin/env zsh

main() {
  emulate -LR zsh

  ztr test '[[ $ABBR_TMPDIR == ${_abbr_tmpdir%/*} ]]' \
    "Tmpdir does not have to end in a slash"

  ztr test '[[ $_abbr_tmpdir == *-${EUID} ]]' \
    "Tmpdir is user-specific"
}

main
