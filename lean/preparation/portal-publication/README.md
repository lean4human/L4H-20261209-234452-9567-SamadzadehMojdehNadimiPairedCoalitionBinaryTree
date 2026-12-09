# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Paired coalition numbers of perfect binary trees (Samadzadeh–Mojdeh–Nadimi, Conjecture 1)

## Original statement

    For every positive integer $h$, let $T(h)$ be the perfect binary tree of height $h$. The conjecture asserts that
    $$
    \operatorname{PC}(T(h)) =
    \begin{cases}
    5 & \text{if } h=2,\\
    3 & \text{if } h\text{ is odd},\\
    0 & \text{otherwise}.
    \end{cases}
    $$

## Source or original work

    Mohammad Reza Samadzadeh, Doost Ali Mojdeh and Reza Nadimi, “Paired coalition in graphs”, arXiv:2402.10842v4 (13 August 2024), DOI 10.1080/09728600.2024.2389070. §4.2 “Perfect binary trees”, Conjecture 1, printed and PDF p. 12.

## Definitions and assumptions

    In $T(h)$ the root has depth $0$, each internal vertex has two children, and all leaves have depth $h$. The tree is viewed as a finite simple undirected graph.
    
    A set $S$ of vertices of $G$ is paired dominating if every vertex outside $S$ has a neighbor in $S$ and the induced graph $G[S]$ has a perfect matching. Two disjoint vertex sets form a paired coalition if neither is paired dominating and their union is paired dominating.
    
    A paired coalition partition is a partition of the vertices into nonempty parts such that each part forms a paired coalition with another part. The paired coalition number $\operatorname{PC}(G)$ is the largest number of parts in such a partition, or $0$ if no such partition exists.
