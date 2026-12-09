# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Dudarov et al.’s diameter bound for the mean of a distance Perron vector

## Original statement

    Does there exist a single function $f\colon\mathbb{N}\to\mathbb{R}$ with $\lim_{k\to\infty}f(k)=0$ such that for every finite connected simple graph $G$ of order $n$ and diameter $d$, and for every nonnegative Euclidean unit Perron eigenvector $v$ of its distance matrix, the following inequality holds?
    
    $$\frac{1}{n}\sum_{i\in V}v_i \ge \frac{1+f(d)}{\sqrt{2}}.$$

## Source or original work

    William Dudarov, Noah Feinberg, Raymond Guo, Ansel Goh, Andrea Ottolini, Alicia Stepin, Raghavendra Tripathi, and Joia Zhang. On the image of graph distance matrices. arXiv:2307.04740v1 (10 July 2023). §2.3, p. 6, the unnumbered “Problem” beginning “Let G be a graph on n vertices with distance matrix D.” Section 1 (p. 1) specifies the graphs and distances. The first paragraph of §2.3 (p. 5) fixes the sign and Euclidean norm.

## Definitions and assumptions

    Write $V$ for the vertex set, $n=|V|$, and $D_{ij}=\operatorname{dist}_G(i,j)$ for shortest-path distance. The eigenvalue is the spectral radius $r=\rho(D)$, and $Dv=rv$, $v_i\ge 0$ for every $i\in V$, and $\sum_{i\in V}v_i^2=1$. The quantifier over graphs includes the one-vertex graph with $d=0$.
