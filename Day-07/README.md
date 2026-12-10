# Day 07 – Quantum Algorithms

**10 December 2026**

## Session overview

| Topic | Algorithms and techniques | Main idea |
|---|---|---|
| Query-model algorithms | Deutsch, Deutsch–Jozsa, Bernstein–Vazirani, Simon | Learn a property of a hidden function by querying an oracle. |
| Search and boosting | Grover’s search, amplitude amplification | Increase the probability of measuring a marked result. |
| Numbers and transforms | Shor’s algorithm, quantum Fourier transform (QFT), quantum phase estimation | The QFT helps extract phase information. In Shor’s factoring algorithm, phase estimation can reveal the order of a number modulo an integer. |
| Hybrid algorithms | Variational quantum eigensolver (VQE), quantum approximate optimization algorithm (QAOA) | A classical optimizer tunes a quantum circuit. Both methods are studied for use on noisy quantum processors. |

## Simon’s algorithm

Given a two-to-one function with a hidden XOR mask, the goal is to recover the mask. Each circuit run produces a clue. Independent clues determine the mask through binary equations.

[Simon’s algorithm presentation](./Simons_Algorithm.pptx)

### Start with two bits

Suppose 00 and 11 give the same output, and 01 and 10 give another shared output. XOR marks the positions where two strings differ. Both pairs give the same mask, **s = 11**. Applying that mask to either input gives its partner.

- **Two-to-one** means exactly two distinct inputs give each observed output. The same nonzero mask connects every pair.
- **One-to-one** means each input has its own output. In the version of Simon’s problem that allows this case, its mask is 00. XOR with 00 leaves every input where it started.
- **Why exclude 00 as the secret?** The two-to-one promise requires two distinct inputs per output. For example, the measurement clue 11 gives the equation “the two secret bits are equal.” Both 00 and 11 solve that equation. The promise singles out 11. Measuring 00 is still possible. As a clue it just gives 0 = 0.

### A complete three-bit run

Each row pairs two inputs that produce the same output. Their XOR gives the same mask in all four rows. The circuit only has access to the function through its oracle.

| Input | Partner | Shared output | XOR of inputs |
|---|---|---|---|
| 000 | 101 | 000 | 101 |
| 001 | 100 | 100 | 101 |
| 010 | 111 | 010 | 101 |
| 011 | 110 | 110 | 101 |

1. **Prepare.** Start with two registers, each in |000⟩. Apply H to each of the three input qubits. All eight inputs now have amplitude $1/\sqrt{8}$.
2. **Query.** The oracle maps |x⟩|000⟩ to |x⟩|f(x)⟩ for every term. Inputs in the same row now carry the same output label.
3. **Follow one pair.** Suppose measurement of the output register gives 000. The input state becomes $(|000\rangle+|101\rangle)/\sqrt{2}$. This optional measurement makes the arithmetic easier to follow. Leaving the output register alone gives the same input measurement probabilities.
4. **Interfere.** Apply H to each input qubit again. For each possible measurement string, add the amplitudes contributed by the two inputs. The calculation below shows exactly which survive.
5. **Measure and repeat.** One run gives one string, called $y$. Start again with fresh registers to collect another clue.
6. **Solve.** Write the unknown secret as $abc$. Suppose two runs return 010 and 101. The first gives $b=0$. The second gives $a+c=0\pmod 2$, so $a=c$. That leaves 000 and 101. The two-to-one promise gives **s = 101**. As a check, 001 XOR 101 gives 100, and the table assigns both inputs the same output.

### How does H applied to each qubit of |101⟩ determine the signs?

The two columns of the Hadamard gate give its action on the two basis states. $H|0\rangle=(|0\rangle+|1\rangle)/\sqrt{2}$ and $H|1\rangle=(|0\rangle-|1\rangle)/\sqrt{2}$. Both states give 50/50 when measured on their own. The minus belongs to the |1⟩ term in the second expression. It makes the two columns orthogonal, as the original |0⟩ and |1⟩ states were.

For input 101, use the second expression on the left and right bits and the first expression on the middle bit. To get the sign of any output, multiply the three corresponding signs. For output 100 the signs are (−)(+)(+), giving −. For output 101 they are (−)(+)(−), giving +.

| Measurement string y | 000 | 001 | 010 | 011 | 100 | 101 | 110 | 111 |
|---|---|---|---|---|---|---|---|---|
| Sign from input 000 | + | + | + | + | + | + | + | + |
| Sign from input 101 | + | − | + | − | − | + | − | + |
| Combined amplitude from the pair | ½ | 0 | ½ | 0 | 0 | ½ | 0 | ½ |
| Ideal probability | 25% | 0% | 25% | 0% | 0% | 25% | 0% | 25% |

Each signed contribution has magnitude $1/4$ here. The pair started with amplitude $1/\sqrt{2}$ per input, and three Hadamards contribute another factor of $1/\sqrt{8}$. Add the two contributions **before** squaring to get the probability.

### Why does every clue obey y · s = 0 mod 2?

The dot product counts positions where both strings have a 1. Taking it mod 2 keeps just the parity. In this example, the partner 101 differs from 000 at the left and right positions. Each changed position flips the relative sign if the corresponding bit of y is 1.

- For **y = 100**, one changed position contributes a flip. The signs oppose each other and the amplitudes cancel.
- For **y = 101**, two changed positions contribute flips. The signs agree and the amplitudes add. This is why a dot product of **2** works just like **0**.
- For **y = 010**, the only 1 lies in the middle. There are zero flips, so this outcome also survives.

For any pair $x$ and $x\oplus s$, the same counting argument gives the relative sign $(-1)^{y\cdot s}$. Even parity gives +1 and odd parity gives −1. That is where the equation comes from. The oracle has already paired the inputs using its hidden structure, so the circuit can produce clues before the secret is known.

### What does one measurement reveal?

A clue rules out secret strings with odd overlap. In this example one possible clue, 101, happens to equal the secret. Another equally likely clue is 010. Enough independent equations determine the secret uniquely. Repeating 010 adds no information, and given 010 and 101, their XOR 111 adds no new constraint either.

For an n-bit nonzero secret, collect **n − 1 independent equations** and solve them using binary arithmetic. This can take more than n − 1 runs. A classical collision search instead waits for two inputs with the same output, then XORs them. For a constant success probability, the classical randomized query count grows on the order of $2^{n/2}$, while the quantum method needs on the order of $n$ oracle queries.
