// Grover search: one marked state |11>, reconstructed from the training circuit.
OPENQASM 3.0;
include "stdgates.inc";

qubit[2] q;
bit[2] c2;

// Equal superposition
h q[0];
h q[1];
barrier q;

// Oracle: mark |11> with a relative phase of -1
cz q[0], q[1];
barrier q;

// Diffusion (equivalent to reflection about the mean up to global phase)
h q[0];
h q[1];
x q[0];
x q[1];
cz q[0], q[1];
x q[0];
x q[1];
h q[0];
h q[1];
barrier q;

// Ideal result: 11
measure q[0] -> c2[0];
measure q[1] -> c2[1];
