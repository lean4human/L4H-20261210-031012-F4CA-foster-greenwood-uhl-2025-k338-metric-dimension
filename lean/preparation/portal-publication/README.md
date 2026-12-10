# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    The metric dimension of the direct product K₃ × K₃ × K₈

## Original statement

    Foster-Greenwood and Uhl’s Example 5.2 gives the bounds
    $$
    15 \le \dim(K_3 \times K_3 \times K_8) \le 16.
    $$
    Determine the exact metric dimension. Is $\dim(K_3 \times K_3 \times K_8)=16$?

## Source or original work

    Briana Foster-Greenwood and Christine Uhl, “Metric Dimension of a Direct Product of Three Complete Graphs: The Middle Cone Family,” arXiv:2507.16169v1 (2025). §5.1, p. 19, Example 5.2 and the preceding open question about the upper cone. The 16-landmark resolving set is shown in Figure 2 on p. 20.

## Definitions and assumptions

    The vertices are triples $(x_1,x_2,x_3)$ with $x_1,x_2\in\{1,2,3\}$ and $x_3\in\{1,\ldots,8\}$. Two vertices are adjacent exactly when they differ in all three coordinates. Write $d_G$ for shortest-path distance in this graph.
    
    A set $W$ of vertices resolves $G$ if for each pair of distinct vertices $u,v$ there is a landmark $w\in W$ such that $d_G(u,w)\ne d_G(v,w)$. Pairs containing a landmark are distinguished by distance zero to that landmark, so this agrees with the paper’s definition using pairs outside $W$. The metric dimension $\dim(G)$ is the smallest cardinality of a resolving set.
