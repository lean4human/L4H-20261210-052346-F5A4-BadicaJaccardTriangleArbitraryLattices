# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    The Jaccard triangle inequality on arbitrary lattices for supermodular and log-submodular valuations

## Original statement

    Define the generalized Jaccard distance on $L$ by
    $$
    d_{f,J}(A,B)=1-\frac{f(A\wedge B)}{f(A\vee B)}.
    $$
    Under the stated assumptions on $f$, does the triangle inequality
    $$
    d_{f,J}(A,C)\le d_{f,J}(A,B)+d_{f,J}(B,C)
    $$
    hold for every $A,B,C\in L$?

## Source or original work

    Costin Bădică and Amelia Bădică, On the Triangle Inequality for the Jaccard Distance in Arbitrary Lattices, arXiv:2608.18194v1, 18 August 2026. DOI 10.48550/arXiv.2608.18194. §8, second bullet, “Arbitrary lattices for supermodular valuations”, printed and PDF p. 12.

## Definitions and assumptions

    Let $L$ be an arbitrary lattice with meet $\wedge$ and join $\vee$. Let $f\colon L\to\mathbb{R}$ be strictly positive and monotone, meaning $f(X)>0$ for every $X\in L$ and $f(X)\le f(Y)$ whenever $X\le Y$. Assume that $f$ is supermodular and log-submodular. For all $X,Y\in L$ these assumptions give
    $$
    f(X)+f(Y)\le f(X\vee Y)+f(X\wedge Y)
    $$
    and
    $$
    \log f(X\vee Y)+\log f(X\wedge Y)\le \log f(X)+\log f(Y).
    $$
