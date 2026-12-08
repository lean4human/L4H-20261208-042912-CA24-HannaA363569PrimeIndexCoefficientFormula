# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hanna's A363569 prime-index coefficient formula

## Original statement

    Let $i$ be the complex imaginary unit. For $m\in\mathbb N=\{0,1,2,\ldots\}$, let $a(m)=[x^m]A(x)$, where
    $$
    A(x)=\sum_{j\in\mathbb Z}x^j(i+x^j)^{2j}
    $$
    is interpreted coefficientwise in $\mathbb C[[x]]$. Use the polynomial summand as written for $j\geq 0$, including the term $1$ at $j=0$. For $j=-k$ with $k\geq 1$, rewrite the term as
    $$
    x^{2k^2-k}\big((1+ix^k)^{2k}\big)^{-1}.
    $$
    The denominator has constant coefficient $1$, so the inverse is a formal power series. At degree $m$, sum the coefficients for $0\leq j\leq m$ and $1\leq k\leq m$. Each omitted summand has no terms of degree at most $m$.
    
    Prove that every prime $p>3$ satisfies
    $$
    a(p)=p\,(-1)^{(p-1)/2}-1.
    $$

## Source or original work

    Paul D. Hanna added the prime-index conjecture to OEIS A363569 in revision 2 on July 31, 2023. The fixed internal entry lists it as the final FORMULA line. TrureTuring issue #18666 records a complete written proof and its Lean result covers the same prime range.

## Definitions and assumptions

    The index $p$ is a natural prime greater than $3$. Thus $(p-1)/2$ is a natural number. The coefficient and the right-hand side are compared in $\mathbb C$.
