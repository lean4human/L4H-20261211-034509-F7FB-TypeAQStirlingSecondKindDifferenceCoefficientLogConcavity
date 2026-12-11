# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Gy’s coefficient log-concavity conjecture for type A q-Stirling differences of the second kind

## Original statement

    For every such triple $(n,p,j)$, form the polynomial
    $$
    \begin{aligned}
    S_2^{n,p,j}(q)={}&S_q(p,j)S_q(n,p)S_q(n+1,j+1)\\
    &-S_q(p+1,j+1)S_q(n+1,p+1)S_q(n,j).
    \end{aligned}
    $$
    
    Conjecture that its coefficient sequence is log-concave. For a nonzero polynomial of degree $d$, put $a_t=[q^t]S_2^{n,p,j}(q)$ for $0\le t\le d$, including the zero coefficients at missing powers. Then
    $$
    a_t^2\ge a_{t-1}a_{t+1}\qquad\text{for all }1\le t<d.
    $$
    The condition is vacuous for the zero polynomial.

## Source or original work

    René Gy, On Certain Products of Three Stirling Numbers, Integers 26 (2026), article A108. DOI 10.5281/zenodo.22082106. Section 5, printed page 15, the second-kind clause of the unnumbered coefficient log-concavity conjecture immediately after Conjecture 5.2.

## Definitions and assumptions

    Let $n,p,j$ be integers with $1\le j\le p\le n$. For $i\ge 1$ set $[i]_q=\sum_{u=0}^{i-1}q^u$. For nonnegative integers $m,r$ with $r\le m$, use the type A q-Stirling numbers of the second kind
    $$
    S_q(m,r)=h_{m-r}([1]_q,\ldots,[r]_q),
    $$
    where $h_d$ is the complete homogeneous symmetric polynomial of degree $d$, the sum of all monomials of total degree $d$ in the listed variables. Use $h_0=1$, including on the empty list, and set $S_q(m,r)=0$ for $r>m$.
