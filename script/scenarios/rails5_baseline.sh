#!/usr/bin/env bash
set -euo pipefail
export BUNDLE_GEMFILE=Gemfile.rails5
export DISABLE_SPRING=1
export HARNESS_SMS_EVENT_PRESENCE=1
export HARNESS_SMS_EVENT_INVERSE=1

bundle exec rspec "$@"
