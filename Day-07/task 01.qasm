// Demonstrate the difference between global phase and relative phase.

OPENQASM 3.0;
include "stdgates.inc";

qubit[2] q;
bit[1] c;
h q[0];
z q[0];
x q[1];
z q[1];
h q[1];
z q[1];
