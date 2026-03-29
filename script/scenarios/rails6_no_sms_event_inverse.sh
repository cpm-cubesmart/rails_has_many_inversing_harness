#!/usr/bin/env bash
set -euo pipefail
export BUNDLE_GEMFILE=Gemfile.rails6

export DISABLE_SPRING=1
# export HARNESS_SMS_EVENT_INVERSE=1
export HARNESS_SMS_EVENT_PRESENCE=1
export HARNESS_HAS_MANY_INVERSING=1
bundle exec rspec "$@"
