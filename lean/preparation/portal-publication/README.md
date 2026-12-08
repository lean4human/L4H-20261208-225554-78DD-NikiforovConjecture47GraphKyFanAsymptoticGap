# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Nikiforov’s Conjecture 4.7 on asymptotic gaps for graph Ky Fan norms

## Original statement

    For integers $n\ge k\ge 1$, let $\xi_k(n)$ be the maximum, over all simple graphs $G$ on $n$ vertices, of the sum of the $k$ largest singular values of the real adjacency matrix of $G$. Prove that there are infinitely many positive integers $k$ for which $\lim_{n\to\infty}\xi_k(n)/n$ exists and is strictly less than $(1+\sqrt{k})/2$.

## Source or original work

    Vladimir Nikiforov. Extrema of graph eigenvalues. arXiv:1502.00359v1, posted 2 February 2015. Section 4, p. 15, defines the graph maximum. Conjecture 4.7 on p. 17 asks for infinitely many indices with a strict limiting gap.

## Definitions and assumptions

    Graphs are undirected and loopless. Singular values are counted with multiplicity and ordered from largest to smallest. For a real symmetric adjacency matrix they are the absolute values of its eigenvalues sorted in that order. Each limit keeps $k$ fixed. Lean indexes all orders by natural numbers, extending the singular-value list by zero. This gives the same limit as using only orders $n\ge k$.
