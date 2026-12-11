// effect of x and z gate order 

OPENQASM 3.0;
include "stdgates.inc";

qubit[2] q;
bit[2] c;

x q[0];z q[0];

z q[1]; x q[1];
c = measure q;