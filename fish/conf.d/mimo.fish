# duckcode (mimo provider): the API key lives in the macOS Keychain, not in
# this file. Put it there once with:
#   security add-generic-password -a $USER -s MIMO_API_KEY -w
set -l mimo_key (security find-generic-password -a $USER -s MIMO_API_KEY -w 2>/dev/null)
and set -gx MIMO_API_KEY $mimo_key
