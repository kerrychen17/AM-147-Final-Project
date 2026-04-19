# AM-147-Final-Project
# Double Pendulum Simulation and Numerical Method Comparison

This project simulates a double pendulum in MATLAB and compares the performance of several numerical methods for solving the system over time.

## Overview

The double pendulum is a nonlinear dynamical system that is very sensitive to method choice and step size. In this project, I converted the second-order equations of motion into a first-order system and implemented three fixed-step numerical methods:

- Euler
- Trapezoid
- RK4 (fourth-order Runge-Kutta)

I then compared these methods against MATLAB's built-in `ode45` solver, which was used as the reference solution. The comparison focused on runtime, RMSE, and final-time absolute error across multiple parameter settings. :contentReference[oaicite:0]{index=0}

## Goal

The goal of this project was to evaluate how numerical method order and time step size affect accuracy and stability when simulating a nonlinear system.

## Methods Used

- MATLAB
- Euler method
- Trapezoid method
- RK4 method
- `ode45` reference solver
- Error analysis using:
  - RMSE
  - Final-time absolute error
  - Runtime comparison

## Configurations Tested

The system was tested under multiple parameter combinations:

- `dt = 0.1`
- `dt = 0.01`
- `L2 = 0.25`
- `L2 = 0.50`

For each configuration, I compared the numerical methods on the same grid to evaluate them fairly. The `ode45` solution was sampled on a uniform grid using `deval`. :contentReference[oaicite:1]{index=1}

## Main Findings

- Euler had the largest errors and was the least reliable.
- Trapezoid improved the solution noticeably compared to Euler.
- RK4 consistently produced the smallest errors overall.
- Reducing the time step from `0.1` to `0.01` improved all methods.
- RK4 gave the best overall balance of accuracy and computational cost. :contentReference[oaicite:2]{index=2}

At `L2 = 0.25` and `dt = 0.1`, Euler and Trapezoid were unstable, while RK4 remained stable. :contentReference[oaicite:3]{index=3}

## Files

Example structure:

- `main_script.m` — runs all configurations and comparisons
- `double_pendulum_ode.m` — defines the system of differential equations
- `euler_step.m` — Euler method step
- `trapezoid_step.m` — Trapezoid method step
- `rk4_step.m` — RK4 method step
- `ode45_reference.m` — computes the reference solution
- `animate_double_pendulum.m` — creates animation of the pendulum motion

## Outputs

This project generates:

- trajectory comparison plots
- error plots
- runtime and error summaries
- double pendulum animation

The visual results showed that RK4 stayed closest to `ode45`, while Euler had the largest deviations, especially in the more difficult cases. :contentReference[oaicite:4]{index=4}

## Conclusion

This project showed that both numerical method choice and time step size matter a lot when solving nonlinear systems like the double pendulum. Lower-order methods were much less accurate at larger step sizes, while RK4 performed best overall and was the recommended method based on the results. :contentReference[oaicite:5]{index=5}

## Author

Kerry Chen, Brandon Lee, Trevan Cooley 
AM 147 – Numerical Methods
UC Santa Cruz
