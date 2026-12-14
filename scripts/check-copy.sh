#!/usr/bin/env bash
# Fails if the public changelog names a vendor or leaks internal details.
# Say the kind of provider instead: "auth provider", "listing data source",
# "identity verification provider", "payments provider", "messaging provider".
set -euo pipefail

cd "$(dirname "$0")/.."

BANNED=(
  # Vendors and providers
  'trestle' 'realtyapi' 'realty api' 'realtor\.com' 'apartments\.com' 'zillow' 'bright ?mls'
  'stytch' 'auth0' 'clerk' 'cognito'
  'stripe' 'persona'
  'posthog' 'onesignal' 'twilio' 'sendgrid' 'resend' 'mailgun'
  'calendly' 'cal\.com' 'arcade' 'youtube'
  'openai' 'anthropic' 'gemini' 'vertex' 'claude' 'gpt-?[0-9]' 'langchain' 'adk'
  'google maps' 'mapbox'
  'aws' 's3' 'ecs' 'rds' 'cloudfront' 'cloud run' 'gcp' 'google cloud' 'vercel'
  'notion' 'dependabot' 'cursor'
  # Internal details
  'api key' 'secret' 'env var' 'migration' 'drizzle' 'postgres' 'bun_public' '/api/v[0-9]'
  '@houzed\.ai' '@yopmail'
)

pattern="\\b($(IFS='|'; echo "${BANNED[*]}"))\\b"
files=(docs/*.md)

if grep -nEi "$pattern" "${files[@]}"; then
  echo
  echo "The lines above name a vendor or an internal detail. Use neutral wording (see README)." >&2
  exit 1
fi
echo "Copy check passed: ${files[*]}"
