# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Sequence Machine’s Dirichlet inverse conjecture for OEIS A322026

## Original statement

    Prove that for every positive integer $n$, the A322026 term at index $n$ equals the A323884 term at index $25n$.
    $$
    a(n)=a(25n)+b(25n).
    $$

## Source or original work

    Antti Karttunen, OEIS A322026, entry dated 3 December 2018, revision 41. The FORMULA contribution dated 8 September 2024 attributes the conjecture to Sequence Machine.

## Definitions and assumptions

    For a positive integer $m$, let $v_2(m)$ and $v_3(m)$ denote its $2$-adic and $3$-adic valuations, and put $c(m)=2^{v_2(m)}3^{v_3(m)}$, the largest $3$-smooth divisor of $m$ (A065331). The formula $a(m)=\mathrm{A071521}(c(m))$ for A322026 counts the $3$-smooth numbers up to $c(m)$.
    $$
    a(m)=\#\{(i,j)\in\mathbb{Z}_{\ge 0}^2 : 2^i3^j\le c(m)\}.
    $$
    Let $b$ be the integer-valued Dirichlet inverse of $a$. Since $a(1)=1$, this is the unique arithmetic function satisfying
    $$
    \sum_{d\mid m}a(d)b(m/d)=
    \begin{cases}
    1 & \text{if }m=1,\\
    0 & \text{if }m>1.
    \end{cases}
    $$
    The sum ranges over positive divisors. A323884 is the pointwise sum $a+b$.
