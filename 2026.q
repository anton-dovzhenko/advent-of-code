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

