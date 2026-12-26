#!/usr/bin/env bash
# Simulate both designs with Icarus Verilog. Usage: bash run_sim.sh
set -e
ROOT="$(cd "$(dirname "$0")" && pwd)"
TMP="$(mktemp -d)"; trap 'rm -rf "$TMP"' EXIT

echo "== Clock and PWM generator (takes a minute or two)"
P="$ROOT"
# Delay reset by one delta in a temporary copy, because Icarus orders
# time-0 events differently from ModelSim.
sed 's/reset_n = 0; #105;/#0 reset_n = 0; #105;/' "$P/testbench/tb_clock_pwm.v" > "$TMP/tb.v"
printf '`timescale 1ns/1ns\nmodule stopper; initial #23000000 $finish; endmodule\n' > "$TMP/stop.v"
iverilog -g2012 -o "$TMP/pwm" "$P"/code/*.v "$TMP/tb.v" "$TMP/stop.v"
(cd "$TMP" && vvp -n pwm)

