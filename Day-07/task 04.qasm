// Implement SWAP using three CNOT gates.

OPENQASM 3.0;
include "stdgates.inc";

qubit[2] q;
bit[2] c;

x q[1];
cx q[1], q[0];
cx q[0],q[1];
cx q[1],q[0];
c = measure q;