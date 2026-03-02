#!/usr/bin/env bash
set -euo pipefail
TRACE_NAME="hotel_wifi_01"
IFACE="${1:-eth0}"
DELAY_MS="40"
JITTER_MS="6"
LOSS_PCT="0.2"
echo "Applying tc/netem replay for ${TRACE_NAME} on ${IFACE}"
sudo tc qdisc del dev "${IFACE}" root 2>/dev/null || true
sudo tc qdisc add dev "${IFACE}" root handle 1: htb default 10
sudo tc class add dev "${IFACE}" parent 1: classid 1:10 htb rate 5.76mbit ceil 5.76mbit
sudo tc qdisc add dev "${IFACE}" parent 1:10 handle 10: netem delay ${DELAY_MS}ms ${JITTER_MS}ms loss ${LOSS_PCT}%

cleanup() {
  sudo tc qdisc del dev "${IFACE}" root 2>/dev/null || true
}
trap cleanup EXIT

while true; do
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 5.76mbit ceil 5.76mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 4.35mbit ceil 4.35mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 3.81mbit ceil 3.81mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 4.81mbit ceil 4.81mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 4.82mbit ceil 4.82mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 3.56mbit ceil 3.56mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 1.81mbit ceil 1.81mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 2.17mbit ceil 2.17mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 4.53mbit ceil 4.53mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 5.58mbit ceil 5.58mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 4.99mbit ceil 4.99mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 4.35mbit ceil 4.35mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 5.79mbit ceil 5.79mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 4.93mbit ceil 4.93mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 5.06mbit ceil 5.06mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 5.81mbit ceil 5.81mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 5.05mbit ceil 5.05mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 5.97mbit ceil 5.97mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 5.19mbit ceil 5.19mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 5.56mbit ceil 5.56mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 4.98mbit ceil 4.98mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 5.62mbit ceil 5.62mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 5.40mbit ceil 5.40mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 4.95mbit ceil 4.95mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 1.89mbit ceil 1.89mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 2.32mbit ceil 2.32mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 5.89mbit ceil 5.89mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 4.47mbit ceil 4.47mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 5.47mbit ceil 5.47mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 5.38mbit ceil 5.38mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 5.95mbit ceil 5.95mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 4.63mbit ceil 4.63mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 5.92mbit ceil 5.92mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 5.35mbit ceil 5.35mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 6.09mbit ceil 6.09mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 5.86mbit ceil 5.86mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 6.13mbit ceil 6.13mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 4.44mbit ceil 4.44mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 4.41mbit ceil 4.41mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 5.46mbit ceil 5.46mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 5.35mbit ceil 5.35mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 4.75mbit ceil 4.75mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 2.07mbit ceil 2.07mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 2.16mbit ceil 2.16mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 4.34mbit ceil 4.34mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 5.40mbit ceil 5.40mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 3.94mbit ceil 3.94mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 5.18mbit ceil 5.18mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 4.09mbit ceil 4.09mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 4.90mbit ceil 4.90mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 3.60mbit ceil 3.60mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 4.01mbit ceil 4.01mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 4.95mbit ceil 4.95mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 3.15mbit ceil 3.15mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 4.52mbit ceil 4.52mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 3.93mbit ceil 3.93mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 4.34mbit ceil 4.34mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 4.22mbit ceil 4.22mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 4.06mbit ceil 4.06mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 3.15mbit ceil 3.15mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 1.00mbit ceil 1.00mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 2.02mbit ceil 2.02mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 2.87mbit ceil 2.87mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 3.74mbit ceil 3.74mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 3.76mbit ceil 3.76mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 3.36mbit ceil 3.36mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 3.60mbit ceil 3.60mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 3.29mbit ceil 3.29mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 3.14mbit ceil 3.14mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 3.34mbit ceil 3.34mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 4.28mbit ceil 4.28mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 3.59mbit ceil 3.59mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 2.66mbit ceil 2.66mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 3.27mbit ceil 3.27mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 2.43mbit ceil 2.43mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 3.16mbit ceil 3.16mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 2.37mbit ceil 2.37mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 3.54mbit ceil 3.54mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 1.04mbit ceil 1.04mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 1.12mbit ceil 1.12mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 3.15mbit ceil 3.15mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 3.15mbit ceil 3.15mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 2.83mbit ceil 2.83mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 3.93mbit ceil 3.93mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 2.52mbit ceil 2.52mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 3.54mbit ceil 3.54mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 2.99mbit ceil 2.99mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 3.66mbit ceil 3.66mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 3.86mbit ceil 3.86mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 2.15mbit ceil 2.15mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 5.62mbit ceil 5.62mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 2.93mbit ceil 2.93mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 1.88mbit ceil 1.88mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 2.97mbit ceil 2.97mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 3.34mbit ceil 3.34mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 3.40mbit ceil 3.40mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 1.03mbit ceil 1.03mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 1.36mbit ceil 1.36mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 3.72mbit ceil 3.72mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 3.22mbit ceil 3.22mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 3.92mbit ceil 3.92mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 3.24mbit ceil 3.24mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 3.99mbit ceil 3.99mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 3.90mbit ceil 3.90mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 5.08mbit ceil 5.08mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 4.72mbit ceil 4.72mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 4.63mbit ceil 4.63mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 4.89mbit ceil 4.89mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 4.38mbit ceil 4.38mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 5.21mbit ceil 5.21mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 5.35mbit ceil 5.35mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 4.74mbit ceil 4.74mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 4.52mbit ceil 4.52mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 4.99mbit ceil 4.99mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 1.76mbit ceil 1.76mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 1.92mbit ceil 1.92mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 5.66mbit ceil 5.66mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 5.07mbit ceil 5.07mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 4.80mbit ceil 4.80mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 4.34mbit ceil 4.34mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 5.41mbit ceil 5.41mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 5.23mbit ceil 5.23mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 5.54mbit ceil 5.54mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 4.85mbit ceil 4.85mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 5.88mbit ceil 5.88mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 4.46mbit ceil 4.46mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 5.16mbit ceil 5.16mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 5.68mbit ceil 5.68mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 6.40mbit ceil 6.40mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 4.91mbit ceil 4.91mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 4.46mbit ceil 4.46mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 5.63mbit ceil 5.63mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 2.36mbit ceil 2.36mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 2.24mbit ceil 2.24mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 4.88mbit ceil 4.88mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 7.19mbit ceil 7.19mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 5.03mbit ceil 5.03mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 5.67mbit ceil 5.67mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 4.01mbit ceil 4.01mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 5.82mbit ceil 5.82mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 5.27mbit ceil 5.27mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 5.69mbit ceil 5.69mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 4.88mbit ceil 4.88mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 5.11mbit ceil 5.11mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 5.01mbit ceil 5.01mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 5.64mbit ceil 5.64mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 4.37mbit ceil 4.37mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 5.98mbit ceil 5.98mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 5.00mbit ceil 5.00mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 4.40mbit ceil 4.40mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 1.53mbit ceil 1.53mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 1.91mbit ceil 1.91mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 4.71mbit ceil 4.71mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 4.63mbit ceil 4.63mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 5.28mbit ceil 5.28mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 4.67mbit ceil 4.67mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 5.41mbit ceil 5.41mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 4.43mbit ceil 4.43mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 4.22mbit ceil 4.22mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 4.16mbit ceil 4.16mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 4.73mbit ceil 4.73mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 3.78mbit ceil 3.78mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 3.47mbit ceil 3.47mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 4.18mbit ceil 4.18mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 3.40mbit ceil 3.40mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 3.82mbit ceil 3.82mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 3.21mbit ceil 3.21mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 4.01mbit ceil 4.01mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 0.73mbit ceil 0.73mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 0.75mbit ceil 0.75mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 4.42mbit ceil 4.42mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 3.36mbit ceil 3.36mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 2.36mbit ceil 2.36mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 4.32mbit ceil 4.32mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 2.88mbit ceil 2.88mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 3.11mbit ceil 3.11mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 3.29mbit ceil 3.29mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 2.92mbit ceil 2.92mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 2.92mbit ceil 2.92mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 2.20mbit ceil 2.20mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 4.03mbit ceil 4.03mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 3.52mbit ceil 3.52mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 3.62mbit ceil 3.62mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 4.11mbit ceil 4.11mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 3.05mbit ceil 3.05mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 2.91mbit ceil 2.91mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 1.37mbit ceil 1.37mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 0.93mbit ceil 0.93mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 2.91mbit ceil 2.91mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 3.86mbit ceil 3.86mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 2.61mbit ceil 2.61mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 2.45mbit ceil 2.45mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 3.44mbit ceil 3.44mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 3.62mbit ceil 3.62mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 3.26mbit ceil 3.26mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 2.88mbit ceil 2.88mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 3.32mbit ceil 3.32mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 3.77mbit ceil 3.77mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 3.95mbit ceil 3.95mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 3.02mbit ceil 3.02mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 3.17mbit ceil 3.17mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 3.04mbit ceil 3.04mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 4.10mbit ceil 4.10mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 3.35mbit ceil 3.35mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 0.93mbit ceil 0.93mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 1.05mbit ceil 1.05mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 3.88mbit ceil 3.88mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 3.65mbit ceil 3.65mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 3.30mbit ceil 3.30mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 5.11mbit ceil 5.11mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 4.39mbit ceil 4.39mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 4.43mbit ceil 4.43mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 4.41mbit ceil 4.41mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 3.23mbit ceil 3.23mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 4.04mbit ceil 4.04mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 4.97mbit ceil 4.97mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 3.95mbit ceil 3.95mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 5.38mbit ceil 5.38mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 3.11mbit ceil 3.11mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 4.28mbit ceil 4.28mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 5.76mbit ceil 5.76mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 4.23mbit ceil 4.23mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 1.27mbit ceil 1.27mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 1.33mbit ceil 1.33mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 4.39mbit ceil 4.39mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 5.52mbit ceil 5.52mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 4.92mbit ceil 4.92mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 4.98mbit ceil 4.98mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 5.19mbit ceil 5.19mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 4.71mbit ceil 4.71mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 4.10mbit ceil 4.10mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 5.69mbit ceil 5.69mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 4.77mbit ceil 4.77mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 6.09mbit ceil 6.09mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 5.59mbit ceil 5.59mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 4.70mbit ceil 4.70mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 5.14mbit ceil 5.14mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 5.36mbit ceil 5.36mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 5.26mbit ceil 5.26mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 4.28mbit ceil 4.28mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 1.61mbit ceil 1.61mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 1.45mbit ceil 1.45mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 5.18mbit ceil 5.18mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 5.86mbit ceil 5.86mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 6.80mbit ceil 6.80mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 4.53mbit ceil 4.53mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 4.69mbit ceil 4.69mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 5.81mbit ceil 5.81mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 6.49mbit ceil 6.49mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 5.21mbit ceil 5.21mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 4.87mbit ceil 4.87mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 4.49mbit ceil 4.49mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 5.14mbit ceil 5.14mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 5.15mbit ceil 5.15mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 4.51mbit ceil 4.51mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 4.37mbit ceil 4.37mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 5.14mbit ceil 5.14mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 4.51mbit ceil 4.51mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 1.13mbit ceil 1.13mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 0.72mbit ceil 0.72mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 4.49mbit ceil 4.49mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 4.22mbit ceil 4.22mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 4.36mbit ceil 4.36mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 4.50mbit ceil 4.50mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 3.59mbit ceil 3.59mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 4.10mbit ceil 4.10mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 3.87mbit ceil 3.87mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 3.83mbit ceil 3.83mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 5.06mbit ceil 5.06mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 3.57mbit ceil 3.57mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 4.33mbit ceil 4.33mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 3.41mbit ceil 3.41mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 3.25mbit ceil 3.25mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 4.36mbit ceil 4.36mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 3.61mbit ceil 3.61mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 3.72mbit ceil 3.72mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 0.90mbit ceil 0.90mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 1.05mbit ceil 1.05mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 3.81mbit ceil 3.81mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 3.78mbit ceil 3.78mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 2.95mbit ceil 2.95mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 3.23mbit ceil 3.23mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 3.44mbit ceil 3.44mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 2.15mbit ceil 2.15mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 3.15mbit ceil 3.15mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 3.67mbit ceil 3.67mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 2.82mbit ceil 2.82mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 2.79mbit ceil 2.79mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 3.72mbit ceil 3.72mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 2.84mbit ceil 2.84mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 3.31mbit ceil 3.31mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 3.04mbit ceil 3.04mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 3.58mbit ceil 3.58mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 2.65mbit ceil 2.65mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 0.87mbit ceil 0.87mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 0.83mbit ceil 0.83mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 2.31mbit ceil 2.31mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 4.26mbit ceil 4.26mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 3.12mbit ceil 3.12mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 3.16mbit ceil 3.16mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 4.02mbit ceil 4.02mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 2.99mbit ceil 2.99mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 3.81mbit ceil 3.81mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 3.60mbit ceil 3.60mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 2.54mbit ceil 2.54mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 2.52mbit ceil 2.52mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 3.36mbit ceil 3.36mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 3.54mbit ceil 3.54mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 3.90mbit ceil 3.90mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 4.29mbit ceil 4.29mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 4.22mbit ceil 4.22mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 4.73mbit ceil 4.73mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 1.23mbit ceil 1.23mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 1.32mbit ceil 1.32mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 4.96mbit ceil 4.96mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 5.31mbit ceil 5.31mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 4.34mbit ceil 4.34mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 3.84mbit ceil 3.84mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 4.97mbit ceil 4.97mbit
  sleep 1
  sudo tc class change dev "${IFACE}" parent 1: classid 1:10 htb rate 4.02mbit ceil 4.02mbit
  sleep 1
done
