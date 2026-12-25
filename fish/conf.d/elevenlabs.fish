# The ElevenLabs API key lives in the macOS Keychain, not in this file.
# Put it there once with:
#   security add-generic-password -a $USER -s ELEVENLABS_API_KEY -w
set -l elevenlabs_key (security find-generic-password -a $USER -s ELEVENLABS_API_KEY -w 2>/dev/null)
and set -gx ELEVENLABS_API_KEY $elevenlabs_key
