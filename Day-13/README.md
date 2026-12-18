# Day 13 – Variational Quantum Eigensolver (VQE) and Quantum Processor Architecture

**Date:** 18 December 2026

## 1. Variational Quantum Eigensolver (VQE)

VQE is a hybrid quantum-classical algorithm used to approximate the lowest eigenvalue of a Hamiltonian. For a physical system, this is its ground state energy.

- **Variational:** Try different circuit parameters to improve the result.
- **Quantum:** Prepare trial quantum states and estimate their energies using quantum circuits.
- **Eigensolver:** Search for the smallest eigenvalue of an operator.

### Simple example

Imagine walking through a hilly landscape to find its lowest point. Measure your current height, adjust your direction and repeat.

| Landscape analogy | VQE equivalent |
|---|---|
| Landscape | Possible energy values |
| Adjustable direction | Circuit parameters |
| Height measurement | Energy estimation |
| Decision maker | Classical optimizer |
| Lowest point | Ground state energy |

### Key concepts

| Component | Purpose |
|---|---|
| Hamiltonian (H) | Mathematical operator representing the system's energy |
| Ansatz | Chosen parameterized quantum circuit that prepares trial states |
| Parameters (θ) | Adjustable values, such as rotation angles |
| Quantum state | State prepared by the ansatz |
| Classical optimizer | Updates parameters to reduce estimated energy |

The energy of a normalized trial state is its Hamiltonian expectation value:

$$E(\theta)=\langle\psi(\theta)|H|\psi(\theta)\rangle.$$

The variational principle gives $E(\theta)\geq E_0$, where $E_0$ is the lowest eigenvalue. Minimizing the expectation value therefore seeks an approximation to the ground state energy.

### VQE workflow

1. Define the problem, for example estimating the lowest energy of a molecule.
2. Construct the Hamiltonian representing the system.
3. Build an ansatz using gates such as RY, RZ and CNOT.
4. Choose initial parameters, for example θ = 0.5 radians.
5. Prepare the trial state and estimate its energy from measurements of the Hamiltonian terms.
6. Send the estimated energy to a classical optimizer.
7. Update the parameters and repeat the quantum circuit.
8. Stop when the convergence or iteration criterion is met; return the best estimated energy and associated parameters.

```mermaid
flowchart TD
    A[Define problem and Hamiltonian] --> B[Choose ansatz and initial parameters]
    B --> C[Prepare trial quantum state]
    C --> D[Estimate energy]
    D --> E{Stopping condition met?}
    E -->|No| F[Classical optimizer updates parameters]
    F --> C
    E -->|Yes| G[Return best estimated energy]
```

### Potential applications

| Area | How VQE could help |
|---|---|
| Molecular research and drug discovery | Estimate molecular energies to study electronic structure, stability and chemical reactions |
| Battery development | Estimate energies of candidate materials to support comparison of their theoretical properties |
| Optimization and logistics | Encode a suitable cost function into a Hamiltonian and search for states with low expected cost |

These are potential applications, not guarantees of commercial usefulness or quantum advantage.

## 2. Quantum Processor Architecture

A quantum computer is a stack of software, classical control electronics, hardware connections, a quantum processing unit (QPU), and measurement systems.

### From quantum program to results

| Stage | Components | Role |
|---|---|---|
| Input program | Laptop, browser or notebook | Describe gates and measurements in a language such as OpenQASM or Python |
| Compiler and cloud queue | Classical servers | Translate circuits to native gates, map logical qubits to physical qubits and schedule jobs |
| Control electronics | FPGAs, arbitrary waveform generators, microwave sources and mixers | Generate precisely timed control signals |
| Cables and filters | Coaxial cables, attenuators and filters | Carry signals while reducing thermal and electrical noise |
| Quantum chip (QPU) | Physical qubits and couplers | Execute quantum gates and hold quantum information |
| Readout and amplifiers | Readout resonators and amplifiers | Detect and amplify weak measurement signals |
| Digitizer | Analog-to-digital converter and FPGA | Convert signals to digital measurement results over many shots |
| Results and storage | Cloud database, user device | Return measurement counts, histograms or other requested results |

```mermaid
flowchart TD
    A[Write quantum circuit] --> B[Compiler and cloud queue]
    B --> C[Control electronics]
    C --> D[Cables and filters]
    D --> E[Quantum processing unit]
    E --> F[Readout and amplification]
    F --> G[Digitization]
    G --> H[Measurement results]
    I[Cooling and shielding] -.-> E
```

### Cooling systems

Superconducting quantum processors operate at temperatures on the order of tens of millikelvin, often around 10–20 mK. Pulse-tube coolers and dilution refrigerators help achieve these temperatures. Vacuum and shielding help reduce heat and environmental interference.

Trapped-ion and neutral-atom platforms use different hardware, including vacuum chambers, lasers and optical detection systems.

### Qubit connectivity and scaling

- Qubit connectivity determines which physical qubits can interact directly.
- Limited connectivity can require additional routing operations, such as SWAP gates.
- Increasing the number of qubits creates challenges in wiring, cooling and control electronics.
- Cryogenic control electronics are one possible research direction for reducing wiring overhead.

## Key takeaway

VQE combines quantum-state preparation and energy estimation with classical parameter optimization. Quantum processor architecture explains how software instructions become physical control signals and ultimately measurement results.
