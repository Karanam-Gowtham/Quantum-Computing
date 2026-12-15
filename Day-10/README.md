# Day 10 – Quantum Approximate Optimization Algorithm (QAOA)

**Date:** 15 December 2026

## What is QAOA?

QAOA is a hybrid quantum-classical algorithm used to find approximate solutions to combinatorial optimization problems. Optimization means finding a good solution among many possible choices while satisfying constraints.

## How QAOA works

1. Define the optimization problem.
2. Convert the objective and penalties into a cost Hamiltonian.
3. Initialize the qubits using Hadamard (H) gates.
4. Apply the cost operator using gamma (γ), followed by the mixer operator using beta (β).
5. Repeat the cost and mixer operations for `p` layers.
6. Measure the qubits and estimate the expected cost from the measurement results.
7. Use a classical optimizer to update γ and β, and repeat the circuit until the stopping condition is met.
8. Select the best candidate solution found.

## QAOA components

| Component | Purpose |
|---|---|
| Qubits | Encode possible decisions |
| Cost Hamiltonian | Represents the objective and constraint penalties |
| Mixer operator | Explores alternative combinations |
| Gamma (γ) | Controls cost-dependent phases |
| Beta (β) | Controls state mixing |
| Measurement | Produces candidate solutions |
| Classical optimizer | Tunes parameters to improve expected cost |

## Potential real-world applications

### 1. Logistics and delivery route optimization

Imagine a company with 100 delivery vehicles, 500 delivery locations, 50 employees and limited fuel, time and resources.

The goal is to decide which vehicles should visit which locations, assign employees, choose delivery sequences and reduce travel distance and fuel consumption.

| QAOA component | Logistics example |
|---|---|
| Qubits | Encode route and assignment decisions |
| Cost Hamiltonian | Distance and constraint penalties |
| Mixer | Explores alternative assignments |
| Measurement | Candidate route or assignment |

This type of problem is relevant to delivery businesses such as Amazon and Flipkart; it is an illustrative application, not a claim that they use QAOA.

### 2. Electricity distribution and smart grid optimization

Imagine a city with multiple power stations supplying different areas. The goal is to select active stations, decide generation levels, reduce operating and distribution costs, and balance supply and demand.

| QAOA component | Smart grid example |
|---|---|
| Qubits | Encode station activation decisions and discretized generation choices |
| Cost Hamiltonian | Operating costs and constraint penalties |
| Mixer | Explores alternative station configurations |
| Measurement | Candidate station configuration |

## Key takeaway

QAOA combines quantum circuits and classical optimization to explore complex decision-making problems. These applications are research possibilities; an optimal solution or quantum advantage is not guaranteed.

**Session scope:** Introductory exploration of QAOA and its applications; no practical implementation documented.
