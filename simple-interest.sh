#!/usr/bin/env bash

set -euo pipefail

is_non_negative_number() {
  [[ "$1" =~ ^[0-9]+([.][0-9]+)?$ ]]
}

read -r -p "Enter the principal amount: " principal
if ! is_non_negative_number "$principal"; then
  echo "Error: Principal must be a non-negative number." >&2
  exit 1
fi

read -r -p "Enter the rate of interest (annual %): " rate
if ! is_non_negative_number "$rate"; then
  echo "Error: Rate of interest must be a non-negative number." >&2
  exit 1
fi

read -r -p "Enter the time period (in years): " time_period
if ! is_non_negative_number "$time_period"; then
  echo "Error: Time period must be a non-negative number." >&2
  exit 1
fi

if command -v awk >/dev/null 2>&1; then
  interest=$(awk -v p="$principal" -v r="$rate" -v t="$time_period" 'BEGIN { printf "%.2f", (p * r * t) / 100 }')
  total=$(awk -v p="$principal" -v i="$interest" 'BEGIN { printf "%.2f", p + i }')
else
  interest=$(( (principal * rate * time_period) / 100 ))
  total=$(( principal + interest ))
fi

echo "Simple Interest: $interest"
echo "Total Amount: $total"