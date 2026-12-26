# Clock Divider and PWM Generator

A Verilog design for an Intel Cyclone IV E FPGA (EP4CE22F17C6). It passes its testbench in Icarus Verilog simulation.

## Why it matters
Clock division and PWM are basic tools for controlling motor speed, servo position and LED brightness.

## How it works
- `frequency_scaling` divides the 50 MHz input to 5 MHz.
- `pwm_generator` makes a 500 Hz clock, and a PWM signal with a 2 ms period from an internal 10 kHz clock.
- `pulse_width` (0 to 20) sets the duty cycle in 5% steps.
- `clock_pwm_top` connects the two modules.


## How it was built
Two counter-based modules, one per job, joined by a top-level module.

## Simulation
**Quartus Prime Lite 20.1 with ModelSim:** open `clock_pwm.qpf`, compile, then choose Tools > Run Simulation Tool > RTL Simulation.

**Icarus Verilog:** `bash run_sim.sh`

## Known limitations
- The PWM design uses a divided signal as a clock; a clock enable would be better practice on real hardware.

## Credits
Team eYRC#2633 (Logic Quest theme, eYRC 2026-27): Tamanna Kumari, Priyanshu Singh, Pranjal Singh, Amlan Mishra.

Boilerplate and testbenches are from the [e-Yantra theme repository](https://github.com/eYantra-Robotics-Competition/eYRC_26-27_Logic-Quest); file and module names were changed here.
