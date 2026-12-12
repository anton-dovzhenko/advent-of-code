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


//------------------------------------
//Task 3
.input.aoc2026.d3.t1: (
    "#.###
    .##.#
    ##.##
    .#.#.
    .##.#";
    "#...#..
    .......
    ..#...#
    .......
    #...#..
    .......
    ..#...#";
    "#.#.#
    .....
    #.#.#
    .....
    #.#.#";
    "#####
    #####
    #####
    #####
    #####"
    );
.input.aoc2026.d3.t2: (
    ".#...
    ....#
    .....
    #....
    ...#.";
    "..#....
    ....#..
    .#....#
    ...#...
    #....#.
    ..#....
    ....#..";
    "#.###
    .##.#
    ##.##
    .#.#.
    .##.#";
    "#######
    #######
    #######
    #######
    #######
    #######
    #######"
    );
if[not 1 2 5 30 ~ .aoc2026.d3.t1 each .input.aoc2026.d3.t1; '"[AssertionException] .aoc2026.d3.t1"];
if[not 1 6 5 196 ~ .aoc2026.d3.t2 each .input.aoc2026.d3.t2; '"[AssertionException] .aoc2026.d3.t2"];

//------------------------------------
//Task 4
.input.aoc2026.d4.t1:
    "rgbrgbrgbr
    ?rv
    o??v???y
    ??bg?v??
    ??b?????
    ???";
.input.aoc2026.d4.t2:
    "rro??
    ?g
    ?g???
    ??r?????
    ??g?
    ??
    yy?v?o
    ???v
    b?g??
    ?y??v?or
    ????r?o
    ??
    ?????
    ?r??v?r";
if[not 16 ~ .aoc2026.d4.t1 .input.aoc2026.d4.t1; '"[AssertionException] .aoc2026.d4.t1"];
if[not 16 ~ .aoc2026.d4.t2 .input.aoc2026.d4.t2; '"[AssertionException] .aoc2026.d4.t2"];

//------------------------------------
//Task 5
if[not 4268 ~ .aoc2026.d5.t1 "[9] [*9] [/2] [1->9] [oct] [bksp]"; '"[AssertionException] .aoc2026.d5.t1"];
if[not 35332647 ~ .aoc2026.d5.t2 "[9] [*9] [/2] [1->9] [oct] [bksp]"; '"[AssertionException] .aoc2026.d5.t2"];

//------------------------------------
//Task 8
.input.aoc2026.d8:
    "Seed: abcde
    Password start: 60
    Password length: 8";
if[not "dceacbed" ~ .aoc2026.d8.t1 .input.aoc2026.d8; '"[AssertionException] .aoc2026.d8.t1"];
if[not "edebcaac" ~ .aoc2026.d8.t2 .input.aoc2026.d8; '"[AssertionException] .aoc2026.d8.t2"];


