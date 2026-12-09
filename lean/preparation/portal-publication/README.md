# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    The monoid conjecture for bracelet bistochastic matrices (Conjecture 9)

## Original statement

    For every positive integer $d$, does the set $L_d$ of real $d\times d$ bracelet bistochastic matrices form a monoid under ordinary matrix multiplication? The conjecture asserts that $I_d\in L_d$ and that $AB\in L_d$ for every $A,B\in L_d$.

## Source or original work

    Grzegorz Rajchel-Mieldzioć, Kamil Korzekwa, Zbigniew Puchała and Karol Życzkowski, Algebraic and geometric structures inside the Birkhoff polytope, arXiv:2101.11288v1 (2021). § III.A, Conjecture 9 (p. 5). Definition 1, Eq. (3) (p. 3), and Definition 7, Eqs. (9a)–(9b) (p. 4).

## Definitions and assumptions

    A real matrix $B=(B_{jk})_{1\le j,k\le d}$ is bistochastic if $B_{jk}\ge 0$ for all $j,k$, $\sum_{j=1}^{d}B_{jk}=1$ for each $k$, and $\sum_{k=1}^{d}B_{jk}=1$ for each $j$. Membership in $L_d$ also requires both bracelet conditions below.
    
    For every pair of distinct columns $k\ne l$,
    
    $$
    2\max_{1\le j\le d}\sqrt{B_{jk}B_{jl}}\ \le\ \sum_{j=1}^{d}\sqrt{B_{jk}B_{jl}}.
    $$
    
    For every pair of distinct rows $j\ne k$,
    
    $$
    2\max_{1\le l\le d}\sqrt{B_{jl}B_{kl}}\ \le\ \sum_{l=1}^{d}\sqrt{B_{jl}B_{kl}}.
    $$
    
    The product is $(AB)_{jk}=\sum_{l=1}^d A_{jl}B_{lk}$. Matrix multiplication supplies associativity. The Lean dimension ranges over $\mathbb N$. At $d=0$, the unique empty matrix is the identity and the entry, sum and distinct-pair requirements are vacuous.
