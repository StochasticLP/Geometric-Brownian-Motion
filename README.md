# Geometric Brownian Motion with Stochastic Resetting (srGBM) - MATLAB Implementation

## Overview

This MATLAB code implements and analyzes **Geometric Brownian Motion with Stochastic Resetting (srGBM)**, a mathematical model used to study income dynamics and economic mobility. The implementation is based on research examining the "American Dream" and income inequality in the United States.

## What Was Accomplished

### 1. Core srGBM Simulation
- **Income Path Simulation**: Implemented the stochastic differential equation for srGBM where income evolves according to:
  - Growth with drift parameter `μ` (mu)
  - Volatility with parameter `σ` (sigma)
  - Stochastic resetting with rate `r` that resets income to initial value `X₀`
- **Visualization**: Plotted example trajectories showing income evolution over time with resetting events

### 2. First Passage Time Analysis
- **Mean First Passage Time (MFPT)**: Calculated the average time for income to reach a threshold value (`Xthresh`)
- **Monte Carlo Simulation**: Simulated `n` income paths (default: 10,000) to compute empirical MFPT
- **Validation**: Compared numerical simulations with analytical formulas from the research papers

### 3. Stationary Distribution Analysis
- **Theoretical PDF**: Implemented the analytical stationary probability density function for srGBM, which follows a power-law distribution
- **Empirical PDF**: Generated sample income distributions by simulating multiple income paths over extended time periods
- **Comparison**: Validated that simulated income data converges to the theoretical stationary distribution

### 4. Empirical Data Integration
The code reads and processes real-world economic data:
- **Unemployment rates** (1989-2007)
- **Top 1% wealth share** in the United States
- **Population growth** statistics
- Attempted integration of UK and Canada unemployment data for comparative analysis

### 5. Parameter Estimation Framework
Developed functions to:
- **Fit model parameters** (`μ` and `σ`) to match empirical income distributions
- **Calculate income shares** for different percentiles (particularly top 1%)
- **Optimize parameters** to minimize squared differences between model predictions and real data
- **Find critical thresholds** (X₉₉) corresponding to specific income percentiles

## Key Functions Implemented

| Function | Purpose |
|----------|---------|
| `PS()` | Calculate stationary PDF value at a single point |
| `PSS()` | Calculate stationary PDF for a vector of values |
| `SquaredDiff()` | Fit μ and σ to match unemployment and wealth data |
| `share()` | Calculate income share for top percentiles |
| `int_PS()` | Integrate PDF up to threshold |
| `error_function()` | Objective function for finding income thresholds |

## Applications

This implementation addresses critical questions about economic mobility:
1. How long does it take for low-income workers to reach middle or high-income status?
2. What fraction of workers can realistically achieve significant upward mobility during their working life?
3. How do economic parameters (growth, volatility, job turnover) affect income dynamics?
4. What is the optimal policy intervention rate (resetting rate) to maximize mobility?

## Model Parameters

- **μ (mu)**: Drift/growth rate of income
- **σ (sigma)**: Volatility/randomness in income dynamics
- **r**: Resetting rate (frequency of job changes/retirements)
- **X₀**: Initial/reset income value
- **Xthresh**: Target income threshold

## Validation

The code validates the model by:
- Comparing simulated MFPT with analytical formulas
- Verifying that sample distributions converge to theoretical stationary PDFs
- Fitting model parameters to real US income inequality data

## Research Context

This implementation supports research on:
- Income inequality and mobility measurement
- The "American Dream" feasibility analysis
- Policy optimization for improving economic mobility
- Comparison of theoretical models with empirical income data

## Technical Notes

- Uses Itô convention for stochastic calculus
- Implements efficient array preallocation for large simulations
- Includes numerical integration and optimization routines
- Time step `dt = 0.001` for discretization of continuous-time process
