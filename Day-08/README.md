# Day 08 – Grover’s Search Algorithm

## What is Grover’s algorithm?

Grover’s algorithm searches an unstructured space for a marked item. Imagine 100 boxes, one containing a gold coin. A classical search may check boxes one at a time; Grover uses an oracle and interference to increase the probability of finding the marked box.

| Classical search | Grover’s quantum search |
|---|---|
| Checks candidates individually | Prepares a superposition of candidates |
| Needs O(N) queries in general | Needs O(√N) oracle queries for one marked item |
| Uses classical information | Uses amplitudes, phase and interference |

This is a quadratic query speedup, not a guarantee of faster wall-clock execution for every problem. Building the oracle also has a cost.

## Main components

- **Oracle:** marks the desired state by reversing its amplitude’s sign. It does not immediately change measurement probabilities.
- **Diffusion operator:** reflects amplitudes about their mean, converting the relative phase difference into a probability difference.
- **Amplitude amplification:** repeats the oracle and diffusion operations to increase the marked state's probability. Too many iterations can reduce it again.

## Algorithm flow

Initialize qubits → Apply Hadamard gates → Mark the solution using the oracle → Apply diffusion → Repeat as required → Measure.

## Two-qubit example

The training circuit has four candidates: 00, 01, 10, 11. A controlled-Z oracle marks 11. The two Hadamards prepare equal amplitudes of 1/2; after the oracle the amplitudes are 1/2, 1/2, 1/2, −1/2.

The mean is (1/2 + 1/2 + 1/2 − 1/2)/4 = 1/4. Reflection about the mean uses a_new = 2 × mean − a_old.

| State | Initial amplitude | After oracle | After ideal diffusion | Final probability |
|---|---:|---:|---:|---:|
| 00 | 1/2 | 1/2 | 0 | 0% |
| 01 | 1/2 | 1/2 | 0 | 0% |
| 10 | 1/2 | 1/2 | 0 | 0% |
| 11 | 1/2 | −1/2 | 1 | 100% |

Reflection preserves the norm of the state and uses interference to cancel the unmarked amplitudes. The circuit shown in class implements the diffusion operator up to an overall minus sign, which has no effect on measurement probabilities.

## Hands-on practical

[OpenQASM 3.0 – two-qubit Grover search](./grover_search.qasm)

| Circuit stage | Gates |
|---|---|
| Prepare superposition | H on both qubits |
| Oracle | CZ |
| Diffusion | H on both, X on both, CZ, X on both, H on both |
| Readout | Measure both qubits |

Expected ideal output: 11 with 100% probability after one iteration. This code reconstructs the supplied circuit diagram; the probabilities are theoretical, not recorded hardware results.

## Takeaway

Grover’s algorithm does not read every candidate simultaneously. It uses an oracle to mark the target and interference to amplify its probability before measurement.
