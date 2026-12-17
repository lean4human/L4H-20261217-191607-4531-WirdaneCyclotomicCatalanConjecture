# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Wirdane’s cyclotomic Catalan conjecture

## Original statement

    Does the identity
    
    $$
    C^{(\mu)}_{n,n}=\frac{1}{\mu}\binom{n+1}{(n+1)/\mu}
    $$
    
    hold for every nonnegative integer $n$ and positive integer $\mu$ such that $\mu\mid(n+1)$?

## Source or original work

    Wirdane Youssouf, Combinatorial Study of the q-Catalan Triangle and Its Generalizations, arXiv 2605.14682v1, 14 May 2026. Section 6, Conjecture 6.6 (Cyclotomic Catalan), page 8.

## Definitions and assumptions

    Fix $\omega=\exp(2\pi i/\mu)$. Let $S_n(312)$ be the permutations $\pi$ of $\{1,\ldots,n\}$ with no indices $a<b<c$ satisfying $\pi_b<\pi_c<\pi_a$. For $1\le r\le\mu$, define
    
    $$
    \operatorname{inv}_r(\pi)=\left|\{(a,b):1\le a<b\le n,\ \pi_a>\pi_b,\ \pi_a\equiv r\pmod{\mu}\}\right|.
    $$
    
    The index $r=\mu$ represents residue zero. The diagonal sums over all of $S_n(312)$ and sets each residue variable to $\omega$. Its value is
    
    $$
    C^{(\mu)}_{n,n}=\sum_{\pi\in S_n(312)}\prod_{r=1}^{\mu}\omega^{\operatorname{inv}_r(\pi)}.
    $$
