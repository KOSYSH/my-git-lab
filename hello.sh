#!/usr/bin/env bash
function hello() {
  case "${1:-hello}" in
    hello) echo 'Bonjour du Lab – version Hello' ;;
    goodbye) echo 'Au revoir du Lab – version Goodbye' ;;
    *) printf 'Usage: %s [hello|goodbye]\n' "$0" >&2; return 2 ;;
  esac
}
hello "$@"
