#!/usr/bin/env zsh

main() {
  emulate -LR zsh

  ztr test '[[ $ABBR_TMPDIR == ${_abbr_tmpdir%/*} ]]' \
    "Tmpdir does not have to end in a slash"

  ztr skip '@TODO' 'Distinct tmpdirs for privileged and unprivileged users'
}

main
