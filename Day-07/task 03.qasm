// Prepare two qubits in the state |01> and interchange their values using SWAP.

OPENQASM 3.0;
include "stdgates.inc";

qubit[2] q;
bit[2] c;

x q[1];
swap q[0], q[1];
c = measure q;
