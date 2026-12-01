.aoc2026.d1: {
    x: "J"$trim each "\n" vs x;
    x: count each  group x;
    x: key[x] @ iasc value x;
    (prd -3#x), prd 3#x
 };