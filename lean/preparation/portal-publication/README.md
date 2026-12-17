# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Almost-sure infinite absolute limsup for completely multiplicative random sums (Va99, item 1.11)

## Original statement

    Let $f$ be the completely multiplicative random sign function specified below. Does the following hold with probability one?
    
    $$\limsup_{N\to\infty}\frac{\left|\sum_{n=1}^{N}f(n)\right|}{\sqrt N}=+\infty.$$

## Source or original work

    Some of Paul’s Favorite Problems, Budapest conference booklet, July 1999, printed p. 2, item 1.11.

## Definitions and assumptions

    For each prime $p$, choose an independent sign $\varepsilon_p$, taking each of $-1$ and $1$ with probability $1/2$. For each positive integer $n$, set $f(n)=\prod_{p\mid n}\varepsilon_p^{\nu_p(n)}$, where $\nu_p(n)$ is the exponent of $p$ in $n$. The empty product gives $f(1)=1$. Use the product probability law of the prime signs.
