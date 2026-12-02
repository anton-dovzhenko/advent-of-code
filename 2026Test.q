//------------------------------------
//Task 1
.input.aoc2026.d1:
    "57
    57
    55
    57
    76
    78
    57
    45
    43
    78
    43
    76
    43
    78
    57
    45
    57
    76
    43
    43
    76";
if[not 186276 193050 ~ .aoc2026.d1 .input.aoc2026.d1; '"[AssertionException] .aoc2026.d1"];


//------------------------------------
//Task 2
if[not 16 11 30 35 ~ .aoc2026.d2.t1 each ("obbvb";"roygbv";"vbgyor";"vvvvvv"); '"[AssertionException] .aoc2026.d2.t1"];
if[not 32 33 55 103 ~ .aoc2026.d2.t2 each ("rybryb";"vrvbvg";"groovyyoyo";"roygbvroygbvroygbv"); '"[AssertionException] .aoc2026.d2.t2"];

