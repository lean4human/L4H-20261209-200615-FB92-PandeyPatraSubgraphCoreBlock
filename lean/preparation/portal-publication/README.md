# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Pandey–Patra subgraph core conjecture (Conjecture 3.25)

## Original statement

    Let $G$ be a finite simple connected undirected graph. For a vertex $v\in V(G)$, let $f_G(v)$ count the connected subgraphs of $G$ containing $v$. The subgraph core is
    $$
    S_c(G)=\{v\in V(G)\mid f_G(v)\ge f_G(w)\text{ for every }w\in V(G)\}.
    $$
    Prove that there exists a block $B$ of $G$ satisfying $S_c(G)\subseteq V(B)$.

## Source or original work

    Dinesh Pandey and Kamal Lochan Patra, Some new central parts of connected graphs, arXiv:2110.00738v1, 2 October 2021. §3.2, p. 9 (PDF p. 9), Conjecture 3.25: “The subgraph core of a graph G is contained in a block of G.” Definition 3.23 on p. 9 defines the subgraph number and core. §1, p. 1 defines the graph domain, cut vertices and blocks.

## Definitions and assumptions

    Connected subgraphs are counted as actual subgraphs, including single-vertex subgraphs and distinct choices of edges on the same vertex set. A block is an inclusion-maximal connected subgraph without cut vertices. In a subgraph without cut vertices, after deleting any vertex, every pair of remaining vertices is joined by a path, vacuously so if none remain. This convention includes single-vertex graphs and bridge-edge blocks. There is no lower bound on the order beyond connectedness.
