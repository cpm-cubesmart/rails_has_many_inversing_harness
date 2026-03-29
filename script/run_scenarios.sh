#!/usr/bin/env bash
set -u -o pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SCENARIO_DIR="${SCRIPT_DIR}/scenarios"

SCENARIOS=(
  "rails5_baseline.sh"
  "rails6_baseline.sh"
  "rails6_no_has_many_inversing.sh"
  "rails6_no_sms_event_inverse.sh"
  "rails6_no_sms_event_presence.sh"
)

overall_status=0

for scenario in "${SCENARIOS[@]}"; do
  scenario_script="${SCENARIO_DIR}/${scenario}"

  echo
  echo "=================================================="
  echo "RUNNING SCENARIO: ${scenario}"
  echo "=================================================="

  if [[ ! -x "${scenario_script}" ]]; then
    echo "ERROR: scenario script is missing or not executable: ${scenario_script}" >&2
    overall_status=1
    continue
  fi

  if "${scenario_script}" "$@"; then
    echo
    echo "SCENARIO PASSED: ${scenario}"
  else
    status=$?
    echo
    echo "SCENARIO FAILED: ${scenario} (exit ${status})"
    overall_status=1
  fi
done

exit "${overall_status}"