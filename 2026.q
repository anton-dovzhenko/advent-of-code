// Helper functions
quad: {[a;b;c] d:(b*b)-4*a*c; ((neg b)+1 -1*sqrt d)%2*a};

.aoc2026.d1: {
    x: "J"$trim each "\n" vs x;
    x: count each  group x;
    x: key[x] @ iasc value x;
    (prd -3#x), prd 3#x
 };


.aoc2026.d2.t1: {
    x: "r", x;
    wp: "roygbv";
    pairs: wp cross wp;
    wp: wp!til count wp;
    pairs: pairs ! {?[x>0;x;x+6]} -1 * (-)./:wp pairs;
    sum pairs (-1_x),' (1_x)
 };


.aoc2026.d2.t2: {
    x: "r", x;
    wp: "roygbv";
    pairs: wp cross wp;
    wp: wp!til count wp;
    pairs: pairs! {?[x>0;x;x+6]} -1 * (-)./:wp pairs;
    x: count each group x;
    k: key x;
    k: raze 1#'{[p;k]
        if[1=count k;:k];
        ks: (1#k) cross (1_k);
        ks: ks#p;
        prefix: 1_first where ks=max ks;
        prefix, (1_k) except prefix
    }[pairs] scan k;
    k: (-1_k),'(1_k);
    sum (pairs k), 6 * sum x - 1
 };


.aoc2026.d3.t1: {
    x: "#"=trim each "\n" vs x;
    p: {x cross y}'[where each x;til count x];
    p: p where 0<count each p;
    up: `#raze p;
    `long$sum raze {[up;line]
         pts: line cross line;
         pts: pts where 0<pts[;2] - pts[;0];
         pts: {d: x[2]-x[0]; 2 cut x + (0;d;0;d)} each pts;
         all each pts in up
     }[up] each p
 };


.aoc2026.d3.t2: {
    x: "#"=trim each "\n" vs x;
    p: raze {x cross y}'[where each x;til count x];
    p: `u#100*p;
    s: sum {[p;x]
        a: x 0;
        c: x 1;
        if[a~c;:0b];
        v: c - a;
        v2: (neg v 1;v 0);
        o: a + 0.5*v;
        // b and d are integers, because p is multiplied by 100
        b: `long$o + 0.5*v2;
        d: `long$o - 0.5*v2;
        all (b;d) in p
    }[p] each (enlist each p) cross (enlist each p);
    `long$s%4
 };


.aoc2026.d4.t1: {
    x: trim each "\n" vs x;
    x: {1+first where
        {[x;c] all 2>count each {x except "?"} each distinct each flip {[c;x] x,(c-count x)#"?"}[c]
            each c cut x}[x] each 1+til count x} each x;
    sum x
 };


.aoc2026.d4.t2: {
    x: raze trim each "\n" vs x;
    c: 1;
    run: 1b;
    while[run;
          run: not {[c;x] all 2>count each {x except "?"} each distinct each flip {[c;x] x,(c-count x)#"?"}[c] each c cut x}[c;x];
          c+: run];
    c
 };


.aoc2026.d5.runCmd: {[cap;x;cmd]
    res: 0N;
    if[cmd~"equal"; res: x];
    if[cmd~"bksp"; res: x div 10];
    if[cmd~"oct"; res: $[x=0;0;"J"$raze string 8 vs x]];
    if["*" = first cmd; res: x * "J"$1_cmd];
    if["/" = first cmd; res: x div "J"$1_cmd];
    if[cmd like "*->*"; cmd: "->" vs cmd; res: "J"$ssr[string x;cmd 0;cmd 1]];
    if[null res; res: (10 * x) + "J"$cmd];
    $[res>cap;x;res]
 };


.aoc2026.d5.t1: {
    x: -1_'1_'" " vs x;
    x: x, enlist "equal";
    n: distinct .aoc2026.d5.runCmd[`long$1e9;0] each x;
    n: distinct .aoc2026.d5.runCmd[`long$1e9] ./: n cross enlist each x;
    n: distinct .aoc2026.d5.runCmd[`long$1e9] ./: n cross enlist each x;
    sum asc n
 };


.aoc2026.d5.t2: {
    x: -1_'1_'" " vs x;
    x: x, enlist "equal";
    n: enlist 0;
    nn: distinct .aoc2026.d5.runCmd[9999;0] each x;
    while[sum[nn] > sum[n]; n: nn; nn: distinct .aoc2026.d5.runCmd[9999] ./: n cross enlist each x];
    sum asc n
 };


.aoc2026.d6.t1: {
    x: "-" vs/:trim each "\n" vs x;
    x[;0]: "J"$x[;0];
    x[;1]: "J"$"," vs/:x[;1];
    x: raze {x cross y} ./: x;
    x: x, reverse each x;
    while[9<count distinct x[;0];
          keep: {where x=4} count each group x[;0];
          x: x where (x[;0] in `u#keep)&(x[;1] in `u#keep)];
    first where 4=count each group x[;0]
 };


.aoc2026.d7.t1: {
    x: " " vs/:trim each "\n" vs x;
    At: flip `loc`xy ! flip {(`$first x; "J"$"," vs last x)} each x where 4=count each x;
    From: flip `loc`fr`xy ! flip {(`$first x; `$last x;"J"$"," vs x[2])} each x where 5=count each x;
    Between: flip `loc`fr`to ! flip {`$x 0 3 5} each x where 6=count each x;
    x: At uj From uj Between;
    while[2<>exec first count each xy from x where loc=`SHOVEL;
          x: x lj 1!select fr: loc, start: xy from x where null fr;
          x: x lj 1!select to: loc, end: xy from x where null fr;
          x: update xy: xy+'start, fr: ` from x where null to, 2=count each start;
          x: update xy: 0.5*start+'end, fr: `, to: ` from x where not null to, 2=count each start, 2=count each end;
          x: delete start, end from x
         ];

    "," sv string `long$exec first xy from x where loc=`SHOVEL
 };


.aoc2026.d8.t1: {
    x: last each ": " vs/: trim each "\n" vs x;
    seed: x 0;
    start: "J"$x 1;
    len: "J"$x 2;
    n: 0;
    while[count[seed] < start + len; seed,: reverse (n;n+1) sublist seed; n+:1];
    (start-1;len) sublist seed
 };


.aoc2026.d8.t2: {
    x: last each ": " vs/: trim each "\n" vs x;
    seed: x 0;
    start: "J"$x 1;
    len: "J"$x 2;
    seed@ -1 +
    {[s;i]
        while[i>s;
              m: ceiling max quad[1;1;2*s-i];
              n: `long$(s + m * 0.5 * (m-1));
              i: i - n; i: (2*m) - i];
        i
     }[count seed] each (100000000000000 + start) + til len
 };


.aoc2026.d9.t1: {
    x: trim each "\n" vs x;
    N: count x;
    x: (enlist (N)#"#"), x;
    x: x, (enlist (N)#"#");
    x: "#",'x;
    x: x,'"#";

    g: (!) . flip {((y mod x;y div x);z)}[count x]'[til count raze x;raze x];
    map: (1 1 0 0;1 0 1 0;1 0 0 1;0 1 1 0;0 1 0 1;0 0 1 1)!"L|JF-7";
    map,: (-1 -1 0 0;-1 0 -1 0;-1 0 0 -1;0 -1 -1 0;0 -1 0 -1;0 0 -1 -1)!"7-FJ|L";
    score: "|-F7LJ" ! 2 3 5 7 11 13;
    dots: count g;

    while[dots>count where g=".";
        dots: count where g=".";
        g,: (!) . flip {[map;g;x]
            c: x+/:(0 -1;1 0;0 1; -1 0);
            top: g c 0;
            right: g c 1;
            bottom: g c 2;
            left: g c 3;
            top: $[top="."; 0; $[top in "|F7";1;-1]];
            right: $[right="."; 0; $[right in "7J-";1;-1]];
            bottom: $[bottom="."; 0; $[bottom in "|LJ";1;-1]];
            left: $[left="."; 0; $[left in "FL-";1;-1]];
            pos: (top;right;bottom;left);
            if[2=sum pos=1; pos: 0|pos];
            if[2=sum pos=-1; pos: 0&pos];
            (x;"."^map pos)
        }[map;g] each where g="."];

    sum {[p;s] s * 1 + (-1+p 1) + 1000*(-1 + p 0)}'[key g;0^score value g]

 };


.aoc2026.d10.t1: {
    x: "\n\n" vs x;
    x: {
        x: trim each "\n" vs x;
        getPos: {reverse each raze {x cross y}'[til count x; x]};
        S: getPos where each x="S";
        R: getPos where each x="@";
        P: getPos where each x=".";
        res: {[S;P;R]
            first {
                  s:x 0; i:x 1; p:x 2; r:x 3;
                  if[0=count r; :x;];
                  r:raze r+/:\:(-1 0;1 0;0 -1;0 1);
                  found:r inter key s;
                  r:r inter p;
                  p:p except r;
                  if[0<count found; s:found!(count found)#i];
                  (s;i+1;p;r)
              } over (S!(count S)#0W;1;P;R)
        }[S; P] each enlist each R;
        sum raze value each res;
    } each x;
    prd x
 };


.aoc2026.d11.t1: {
    x: " if " vs/:6_'trim each "\n" vs x;
    {[a;x]
        expr: x 0;
        clause: $[2=count x;x 1;"1b"];
        expr: ssr[expr;"acc";string a];
        clause: ssr[clause;"acc";string a];
        clause: eval parse clause;
        $[clause;eval parse expr;a]
    } over 2026, x
 };