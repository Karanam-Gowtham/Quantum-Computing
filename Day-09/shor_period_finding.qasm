OPENQASM 3.0;
include "stdgates.inc";

qubit[1] count;
qubit[4] work;
bit[4] c;

// Initialization
x work[0];

barrier count, work;

// Round 1: U^8
h count[0];

barrier count, work;

h count[0];
measure count[0] -> c[0];

barrier count, work;

// Round 2: U^4
reset count[0];
h count[0];
h count[0];
measure count[0] -> c[1];

barrier count, work;

// Round 3: U^2
reset count[0];
h count[0];

cswap count[0], work[2], work[3];
cswap count[0], work[1], work[2];
cswap count[0], work[0], work[1];

cswap count[0], work[2], work[3];
cswap count[0], work[1], work[2];
cswap count[0], work[0], work[1];

h count[0];
measure count[0] -> c[2];

barrier count, work;

// Round 4: U^1
reset count[0];
h count[0];

cswap count[0], work[2], work[3];
cswap count[0], work[1], work[2];
cswap count[0], work[0], work[1];

// Phase correction
if (c[2] == true) p(-pi / 2) count[0];

h count[0];
measure count[0] -> c[3];

barrier count, work;
