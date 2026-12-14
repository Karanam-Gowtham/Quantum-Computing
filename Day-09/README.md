# Day 09 – Shor’s Algorithm

**14 December 2026**

## What is Shor’s algorithm?

Shor’s algorithm is a quantum algorithm for factoring integers efficiently in theory. For example, N = 15 has prime factors 3 and 5, because 3 × 5 = 15. Factoring sufficiently large integers is difficult for known classical algorithms, whereas Shor’s quantum algorithm has polynomial complexity in the bit length of N.

### Applications and motivation

- Integer factorization.
- Cryptography and understanding the security of RSA.
- Modular exponentiation and quantum period finding (techniques used in the algorithm).

RSA relies on the difficulty of factoring a large public modulus. A sufficiently powerful fault-tolerant quantum computer running Shor’s algorithm could factor an RSA modulus and potentially recover the associated private key. This matters for systems that protect information and communications, including some banking security applications. The small demonstration here does not break real-world RSA.

| Classical factorization | Shor’s quantum factorization |
|---|---|
| Classical bits and arithmetic | Qubits and superposition |
| Classical factoring algorithms | Quantum modular exponentiation and period finding |
| Can test candidate factors or use more advanced methods | Extracts order information via phase estimation, then performs classical arithmetic |

## Mathematical foundations

### Modular arithmetic

The modulo operation gives the remainder after division.

| Calculation | Result |
|---|---:|
| 17 mod 5 | 2 |
| 10 mod 3 | 1 |
| 12 mod 5 | 2 |
| 15 mod 4 | 3 |
| 16 mod 15 | 1 |
| 20 mod 6 | 2 |

### Modular exponentiation and period finding

Let N be the number to factor, a the chosen base coprime to N, and r the smallest positive integer such that a^r mod N = 1.

The function is f(x) = a^x mod N. For N = 15 and a = 2:

| x | Calculation | Result |
|---|---|---:|
| 0 | 2^0 mod 15 | 1 |
| 1 | 2^1 mod 15 | 2 |
| 2 | 2^2 mod 15 | 4 |
| 3 | 2^3 mod 15 | 8 |
| 4 | 2^4 mod 15 | 1 |
| 5 | 2^5 mod 15 | 2 |

The sequence 1, 2, 4, 8 repeats every four steps. The period (order) is r = 4. The quantum stage is designed to obtain clues about this period without enumerating the entire sequence.

### Tensor product

The tensor product combines quantum register states. For example, the column vectors (1, 2, 3) and (2, 3, 4) give the column vector (2, 3, 4, 4, 6, 8, 6, 9, 12). Multiply each component of the first vector by the entire second vector.

## Quantum phase estimation (QPE) and quantum Fourier transform (QFT)

QPE estimates the eigenphase of a unitary operation. In Shor’s algorithm these phases encode fractions related to the order r. The work register starts at |1⟩, which is a superposition of eigenstates of modular multiplication, so different runs can return different phase fractions.

QPE uses counting qubits, Hadamard gates, controlled unitary operations, inverse QFT and measurement. The QFT maps amplitudes to a frequency-like representation; the inverse QFT in phase estimation helps convert phase information into measurable bits.

| Gate | Role |
|---|---|
| H | Hadamard transformation |
| P | Phase rotation |
| Controlled P | Conditional phase rotation |
| SWAP | Reverses qubit order when required |

The supplied circuit uses iterative QPE: a single counting qubit is reset and reused, with measurement-dependent phase corrections replacing the explicit multi-qubit inverse QFT.

## Complete flow

| Step | Operation | Example result |
|---|---|---|
| 1 | Choose N | 15 |
| 2 | Choose a | 2 |
| 3 | Check gcd(a, N) | 1; continue |
| 4 | Initialize registers | Work = 0001, count = 0 |
| 5 | Apply H | Counting-qubit superposition |
| 6 | Controlled modular multiplication | Encodes periodic information |
| 7 | QPE / inverse QFT | Extract phase bits |
| 8 | Measure | Classical bit string |
| 9 | Classical processing | Candidate period r = 4 |
| 10 | GCD calculations | Factors 3 and 5 |

If gcd(a, N) is already nontrivial, a factor has been found without quantum period finding.

## Hands-on practical: factoring 15 using OpenQASM

[Training circuit – iterative Shor period finding](./shor_period_finding.qasm)

The uploaded circuit declares one counting qubit, four working qubits, and **four classical measurement bits**. There are five quantum qubits in total. A single count qubit is recycled across four rounds.

1. Initialize work[0] with X to encode 1.
2. Apply H to the count qubit to prepare a control superposition.
3. Round 1 (U^8): for this special example the unitary power is identity on the relevant states. Apply H and measure into c[0].
4. Reset the count qubit. Round 2 (U^4): again identity, followed by H and measurement into c[1].
5. Reset and apply H. Round 3 (U^2): two controlled cyclic shifts implement multiplication by 4 modulo 15 on the relevant states. Apply H and measure into c[2].
6. Reset and apply H. Round 4 (U): one controlled cyclic shift implements multiplication by 2 modulo 15.
7. If c[2] is 1, apply P(−π/2) to the counting qubit. This corrects the phase before the final H.
8. Measure into c[3]. Read the classical string as c[3] c[2] c[1] c[0].

Each controlled cyclic shift uses three controlled-SWAP gates. On the relevant cycle it maps 0001 → 0010 → 0100 → 1000 → 0001. It is a specialized circuit for N = 15 and a = 2, not a general modular multiplier. The state 1111 is outside the valid residue range and is never reached from the initial state.

### Expected ideal measurement results

| Classical string | Integer m | Phase m/16 |
|---|---:|---:|
| 0000 | 0 | 0 |
| 0100 | 4 | 1/4 |
| 1000 | 8 | 1/2 |
| 1100 | 12 | 3/4 |

Each is expected with probability 25% in the ideal circuit. The fractions 1/4 and 3/4 reveal denominator 4. The fraction 1/2 gives a candidate denominator 2, which fails the order check (2^2 mod 15 ≠ 1); 0 does not reveal the period. Repeat as needed and verify candidates via modular exponentiation.

## Classical post-processing

For r = 4, which is even:

- a^(r/2) = 2^2 = 4
- gcd(4 − 1, 15) = gcd(3, 15) = 3
- gcd(4 + 1, 15) = gcd(5, 15) = 5

Therefore 15 = 3 × 5.

This step requires a valid even period and a^(r/2) not congruent to −1 modulo N. If these conditions fail, repeat with another appropriate base or obtain a better period estimate.

[Python example – classical post-processing](./classical_postprocessing.py)

## Takeaway

The quantum circuit estimates phase information related to modular exponentiation; the classical processing converts a valid order into factors. The circuit and predicted outputs are a training example, not a hardware execution record.
