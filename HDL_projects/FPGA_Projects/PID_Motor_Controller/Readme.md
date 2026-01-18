\# PID Motor Controller (FPGA – Verilog HDL)



This project implements a \*\*PID (Proportional–Integral–Derivative) motor

controller\*\* using Verilog HDL. The design is modular and supports both

\*\*simulation-based verification\*\* and \*\*hardware-oriented FPGA deployment\*\*.



The controller adjusts motor speed by comparing a desired setpoint with

feedback and generating a PWM signal accordingly.



---



\## Project Structure





---



\## Top-Level Modules



\### 1. `top\_pid\_motor\_simulated.v`

\- Simulation-focused top module

\- Uses a \*\*modeled motor plant\*\*

\- No physical motor or encoder required

\- Ideal for:

&nbsp; - PID tuning

&nbsp; - Functional verification

&nbsp; - Understanding control behavior



\### 2. `top\_pid\_motor.v`

\- Hardware-oriented top module

\- Uses speed/encoder feedback logic

\- Intended for FPGA-based implementation

\- Can be extended to real motor hardware



---



\## Module Description



\- \*\*pid\_controller.v\*\*  

&nbsp; Implements the PID control algorithm (P, I, and D terms) and generates

&nbsp; a control output based on setpoint error.



\- \*\*motor\_plant.v\*\*  

&nbsp; Behavioral model of a DC motor used for simulation and verification.



\- \*\*pwm\_generator.v\*\*  

&nbsp; Converts the PID output into a PWM signal suitable for motor driving.



\- \*\*speed\_counter.v\*\*  

&nbsp; Measures or estimates motor speed (encoder-style feedback).



\- \*\*seven\_seg\_driver.v\*\*  

&nbsp; Displays real-time speed or control values on a 7-segment display.



---



\## Functional Flow



1\. Desired speed (setpoint) is provided

2\. Motor speed feedback is obtained

3\. PID controller computes control effort

4\. PWM generator drives the motor

5\. Feedback loop continuously updates speed



---



\## Simulation vs Hardware



\- \*\*Simulation Mode\*\*  

&nbsp; Uses `motor\_plant.v` to emulate motor behavior without hardware.



\- \*\*Hardware Mode\*\*  

&nbsp; Uses `speed\_counter.v` and FPGA peripherals for real-time operation.



This separation ensures safe verification before hardware deployment.



---



\## Tools Used

\- Verilog HDL

\- Xilinx Vivado

\- Vivado Simulator / GTKWave



---



\## Notes

\- The design follows synthesizable coding practices

\- Vivado-generated files are intentionally excluded from this repository

\- The project can be extended to closed-loop hardware control



---



\## Author

Dhananjay Agrahari



