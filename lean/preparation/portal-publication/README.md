# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Costa’s quantitative upper bound for the three-term Erdős–Sárközy threshold

## Original statement

    For integers $k\ge 3$ and $n\ge 1$, let $g_k(n)$ be the least positive integer $N$ such that there is an $n$-element set $A\subseteq\{1,\ldots,N\}$ whose subset sums contain no nonconstant $k$-term arithmetic progression.
    
    For every real $\varepsilon>0$, there exists an integer $n_0\ge 1$ such that for every integer $n\ge n_0$,
    
    $$
    g_3(n)\le \left(\frac{511}{1000}+\varepsilon\right)\frac{3^n}{n^{1/3}}.
    $$

## Source or original work

    Simone Costa, A Quantitative Bound for the Erdős–Sárközy Problem, arXiv:2609.06303v2 (3 December 2026), printed p. 2, Theorem 1.1, inequality (1). The proof is in Section 4.3, pp. 9–10.

## Definitions and assumptions

    For a finite set $A$ of distinct positive integers, write $H(A)=\{\sum_{a\in B}a\mid B\subseteq A\}$ for its subset sums, including $0$ from the empty subset. In increasing order, a nonconstant $k$-term arithmetic progression in $H(A)$ has terms $x+id\in H(A)$ for all integers $0\le i<k$, with integers $x\ge 0$ and $d>0$.
