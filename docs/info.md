<!---

This file is used to generate your project datasheet. Please fill in the information below and delete any unused
sections.

You can also include images in this folder and reference them in the markdown. Each image must be less than
512 kb in size, and the combined size of all images must be less than 1 MB.
-->

## How it works

This project implements a hardware 8-bit PWM controller for standard servo motors operating at 50Hz (20ms period) using a 1MHz system clock.

## How to test

Set the 8-bit input `ui_in` between 0 and 250 to generate a pulse width from 1.0ms to 2.0ms on output pin `uo_out[0]`.

## External hardware

List external hardware used in your project (e.g. PMOD, LED display, etc), if any
