# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Malkoun’s real-part lower bound for tree amplitudes (Conjecture C)

## Original statement

    Let $T=(V,E)$ be a finite simple undirected tree, where a tree is connected and acyclic. Its configuration space is
    
    $$C_T(\mathbb R^3)=\{x:V\to\mathbb R^3\mid x(u)\ne x(v)\text{ whenever }\{u,v\}\in E\}.$$
    
    For $x\in C_T(\mathbb R^3)$, let $D_T=\{(u,v)\in V^2\mid \{u,v\}\in E\}$ be the set of directed edges. For $e=(u,v)\in D_T$, write $\bar e=(v,u)$ and set $d_e=(x(v)-x(u))/\lVert x(v)-x(u)\rVert$. Choose a unit vector $\psi_e\in\mathbb C^2$ in the eigenspace with eigenvalue $1$ for the Pauli matrix combination in direction $d_e$. In coordinates this means
    
    $$\begin{pmatrix}
    d_{e,3}&d_{e,1}-\mathrm i d_{e,2}\\
    d_{e,1}+\mathrm i d_{e,2}&-d_{e,3}
    \end{pmatrix}\psi_e=\psi_e,
    \qquad |\psi_{e,1}|^2+|\psi_{e,2}|^2=1.$$
    
    Let $P_T$ be the group of permutations of $D_T$ that preserve the first vertex of each directed edge, and let $E^+$ contain one of the two directed edges for each edge in $E$. With $\omega(a,b)=a_1b_2-a_2b_1$, define the tree amplitude by
    
    $$A_T(x)=
    \frac{\displaystyle\sum_{\sigma\in P_T}\prod_{e\in E^+}
    \omega(\psi_{\sigma(e)},\psi_{\sigma(\bar e)})}
    {\displaystyle\prod_{e\in E^+}\omega(\psi_e,\psi_{\bar e})}.$$
    
    Malkoun's Conjecture C asserts that for every such tree $T$ and every $x\in C_T(\mathbb R^3)$,
    
    $$\operatorname{Re}(A_T(x))\ge 1.$$

## Source or original work

    Joseph Malkoun, Finite graphs and configurations of points, arXiv preprint 2508.13472, version three (2026). Section Three, page nine, Conjecture C, on the real part of the amplitude of a tree.

## Definitions and assumptions

    Nonadjacent vertices may coincide. For each directed edge $e$, the vectors $\psi_e$ and $\psi_{\bar e}$ lie in the two distinct eigenspaces of the same Hermitian matrix for direction $d_e$, so the denominator is nonzero. The ratio is independent of the unit eigenvector phases and the chosen edge orientations.
