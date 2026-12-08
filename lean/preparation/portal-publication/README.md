# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Dencil’s Question on Positive Coefficients of the Odd-Degree Endpoint Polynomial

## Original statement

    Does Dencil’s polynomial $C_n(t)$ satisfy $[t^k]C_n(t)>0$ for every odd integer $n\ge 3$ and every integer $1\le k\le 2n-4$?

## Source or original work

    J. A. D. Miuran Dencil, Boundary modulus monotonicity and sharp parameter classification for terminating hypergeometric polynomials, arXiv:2612.04540v1, 2 December 2026. DOI 10.48550/arXiv.2612.04540. §24, paragraph after Conjecture 24.1 (p. 42). Definitions (12.4)–(12.5) on p. 19, (12.10) on p. 20, and Proposition 12.5 on p. 21.

## Definitions and assumptions

    Let $a$ be an indeterminate. Define the Mittag–Leffler polynomials by
    
    $$
    g_0(a)=1,\qquad g_1(a)=2a,\qquad
    (m+1)g_{m+1}(a)=2a g_m(a)+(m-1)g_{m-1}(a)\quad(m\ge 1).
    $$
    
    Set $h_n(a)=(a)_n/n!$, with $(a)_0=1$ and $(a)_n=\prod_{i=0}^{n-1}(a+i)$. With $U=g_n(a)$, $V=(n-1)g_{n-1}(a)$, and $H=h_n(a)$, define
    
    $$
    B_n(a)=n^2U^2-2aUV-V^2-2H\bigl[n^2U-(a+n)V\bigr],\qquad
    C_n(t)=\frac{B_n(1+t)}{t(1+t)^3}.
    $$
    
    For odd $n$ at least $3$, Proposition 12.5 gives exact division, degree $2n-4$, and $C_n(0)<0$.
