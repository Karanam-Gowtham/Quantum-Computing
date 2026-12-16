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

**Initial session scope:** Introductory exploration of QAOA and its applications.

## Continued learning — 16 December 2026

### 1. Graph theory and weighted optimization

A graph represents locations as vertices and their connections as edges. A weight describes the importance or cost of an edge. Choose weights based on the business objective: distance (km) for shorter routes, travel time for faster routes, or another relevant measure.

The weighted graph is represented by G = (V, E, W). A weight matrix stores the edge weights. Max-Cut is a specific optimization problem: partition vertices into two groups to maximize the total weight of edges crossing between the groups. It is not a shortest-route algorithm.

### 2. Worked example: four locations

Vertices: A, B, C, D. Edges: AB = 5, AC = 2, AD = 1, BC = 3, CD = 4. There is no BD edge.

**Weight matrix W**

| | A | B | C | D |
|---|---:|---:|---:|---:|
| A | 0 | 5 | 2 | 1 |
| B | 5 | 0 | 3 | 0 |
| C | 2 | 3 | 0 | 4 |
| D | 1 | 0 | 4 | 0 |

Assign 0 to Team 1 and 1 to Team 2, using vertex order ABCD. For example, 0101 assigns A and C to Team 1, B and D to Team 2.

The cut indicator is C_ij = |x_i − x_j|: 1 for different teams and 0 for the same team.

**Cut matrix for 0101**

| | A | B | C | D |
|---|---:|---:|---:|---:|
| A | 0 | 1 | 0 | 1 |
| B | 1 | 0 | 1 | 0 |
| C | 0 | 1 | 0 | 1 |
| D | 1 | 0 | 1 | 0 |

| Edge | Weight | Cut indicator | Contribution |
|---|---:|---:|---:|
| AB | 5 | 1 | 5 |
| AC | 2 | 0 | 0 |
| AD | 1 | 1 | 1 |
| BC | 3 | 1 | 3 |
| CD | 4 | 1 | 4 |

Total cut = 5 + 1 + 3 + 4 = **13**. Sum each undirected edge only once. The cut matrix alone identifies group differences; multiply by weights to calculate the objective. A missing edge contributes zero even when its endpoints are in different groups.

**Compare all assignments**

Four binary decisions give 2⁴ = 16 bitstrings. Complementary bitstrings swap team labels and have identical cut values, so eight representatives suffice.

| ABCD | Team 1 | Team 2 | Crossing edges | Cut value |
|---|---|---|---|---:|
| 0000 | A, B, C, D | — | — | 0 |
| 0001 | A, B, C | D | AD(1) + CD(4) | 5 |
| 0010 | A, B, D | C | AC(2) + BC(3) + CD(4) | 9 |
| 0011 | A, B | C, D | AC(2) + AD(1) + BC(3) | 6 |
| 0100 | A, C, D | B | AB(5) + BC(3) | 8 |
| 0101 | A, C | B, D | AB(5) + AD(1) + BC(3) + CD(4) | 13 |
| 0110 | A, D | B, C | AB(5) + AC(2) + CD(4) | 11 |
| 0111 | A | B, C, D | AB(5) + AC(2) + AD(1) | 8 |

Maximum cut: **13**, achieved by 0101 and its complement 1010.

### 3. Connecting Max-Cut to QAOA

The classical objective is

$$F(x)=\sum_{(i,j)\in E}w_{ij}|x_i-x_j|.$$

Encode each vertex using one qubit. Since Pauli Z has eigenvalues +1 for 0 and −1 for 1, the cost Hamiltonian for maximization is

$$H_C=\sum_{(i,j)\in E}\frac{w_{ij}}{2}(I-Z_iZ_j).$$

For this graph, the weighted interactions are AB(5), AC(2), AD(1), BC(3), CD(4). The mixer Hamiltonian is $H_B=X_A+X_B+X_C+X_D$.

- Initialize four qubits using H gates.
- Select initial angles, for example γ = 0.2 and β = 0.3 radians.
- Apply the cost evolution using weighted RZZ gates (for $e^{-i\gamma H_C}$, angles are −γw), ignoring a global phase.
- Apply RX(2β) to each qubit for the mixer evolution.
- For p = 1, use one cost/mixer layer; larger p repeats the layers with their own parameters.
- Measure in the computational basis and score each sampled bitstring using F(x).
- A classical optimizer adjusts γ and β to increase the estimated average cut value.
- Repeat until a stopping condition is met and retain the best candidate sampled.

The exact classical answer 13 is a benchmark, not a claimed quantum measurement. QAOA is approximate; a single layer or starting parameter choice does not guarantee the optimum.

### 4. Assignment: five-location weighted graph

Given eight weighted connections:

AB = 6, AC = 4, BC = 2, BD = 3, BE = 1, CD = 4, CE = 5, DE = 7.

**Weight matrix**

| | A | B | C | D | E |
|---|---:|---:|---:|---:|---:|
| A | 0 | 6 | 4 | 0 | 0 |
| B | 6 | 0 | 2 | 3 | 1 |
| C | 4 | 2 | 0 | 4 | 5 |
| D | 0 | 3 | 4 | 0 | 7 |
| E | 0 | 1 | 5 | 7 | 0 |

Five vertices give 2⁵ = 32 assignments. The following 16 representatives cover all assignments up to swapping team labels.

| ABCDE | Team 1 | Team 2 | Crossing edges | Cut value |
|---|---|---|---|---:|
| 00000 | A, B, C, D, E | — | — | 0 |
| 00001 | A, B, C, D | E | BE(1) + CE(5) + DE(7) | 13 |
| 00010 | A, B, C, E | D | BD(3) + CD(4) + DE(7) | 14 |
| 00011 | A, B, C | D, E | BD(3) + BE(1) + CD(4) + CE(5) | 13 |
| 00100 | A, B, D, E | C | AC(4) + BC(2) + CD(4) + CE(5) | 15 |
| 00101 | A, B, D | C, E | AC(4) + BC(2) + BE(1) + CD(4) + DE(7) | 18 |
| 00110 | A, B, E | C, D | AC(4) + BC(2) + BD(3) + CE(5) + DE(7) | 21 |
| 00111 | A, B | C, D, E | AC(4) + BC(2) + BD(3) + BE(1) | 10 |
| 01000 | A, C, D, E | B | AB(6) + BC(2) + BD(3) + BE(1) | 12 |
| 01001 | A, C, D | B, E | AB(6) + BC(2) + BD(3) + CE(5) + DE(7) | 23 |
| 01010 | A, C, E | B, D | AB(6) + BC(2) + BE(1) + CD(4) + DE(7) | 20 |
| 01011 | A, C | B, D, E | AB(6) + BC(2) + CD(4) + CE(5) | 17 |
| 01100 | A, D, E | B, C | AB(6) + AC(4) + BD(3) + BE(1) + CD(4) + CE(5) | 23 |
| 01101 | A, D | B, C, E | AB(6) + AC(4) + BD(3) + CD(4) + DE(7) | 24 |
| 01110 | A, E | B, C, D | AB(6) + AC(4) + BE(1) + CE(5) + DE(7) | 23 |
| 01111 | A | B, C, D, E | AB(6) + AC(4) | 10 |

**Optimal assignment: 01101**

Team 1: A, D. Team 2: B, C, E.

| | A | B | C | D | E |
|---|---:|---:|---:|---:|---:|
| A | 0 | 1 | 1 | 0 | 1 |
| B | 1 | 0 | 0 | 1 | 0 |
| C | 1 | 0 | 0 | 1 | 0 |
| D | 0 | 1 | 1 | 0 | 1 |
| E | 1 | 0 | 0 | 1 | 0 |

Crossing edges: AB, AC, BD, CD, DE.

Maximum cut = 6 + 4 + 3 + 4 + 7 = **24**. The complementary solution is 10010.

### Learning outcome

Graph representation → weight matrix → binary assignment → cut matrix → weighted objective → cost Hamiltonian → QAOA circuit and classical optimization.

Max-Cut is a useful introductory model for partitioning weighted networks. Shortest delivery routes require a different formulation such as the traveling salesperson problem; balanced team sizes would also require additional constraints.

**Session scope:** Classical worked examples and conceptual QAOA circuit workflow; no quantum execution results were supplied.
