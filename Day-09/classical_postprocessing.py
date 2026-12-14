"""Demonstrate classical post-processing for the N=15, a=2 circuit."""
from fractions import Fraction
from math import gcd

N, a = 15, 2
# Example ideal measurement, not a hardware result.
measurement = "0100"
phase = Fraction(int(measurement, 2), 2 ** len(measurement))
r = phase.limit_denominator(N).denominator

if phase == 0 or pow(a, r, N) != 1 or r % 2:
    print("No suitable order from this sample; repeat phase estimation.")
else:
    half_power = pow(a, r // 2, N)
    p, q = gcd(half_power - 1, N), gcd(half_power + 1, N)
    if 1 < p < N and 1 < q < N and p * q == N:
        print(f"Phase: {phase}, order: {r}, factors: {p} and {q}")
    else:
        print("No nontrivial factor pair; try another sample or base.")
