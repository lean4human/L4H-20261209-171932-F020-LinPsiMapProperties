# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Lin’s Example 3.6 on the a-property and g-property of the map Ψ

## Original statement

    For each integer $n\ge 1$, take $A,X,B\in\mathbb C^{n\times n}$ such that $\begin{pmatrix}A&X\\ X^*&B\end{pmatrix}$ is positive semidefinite. Define $\Psi(T)=2(\operatorname{tr}T)I_n-T$, where $I_n$ is the identity matrix and $X^*$ is the conjugate transpose of $X$.
    
    Does the block matrix $\begin{pmatrix}\Psi(A)&\Psi(X)\\ \Psi(X^*)&\Psi(B)\end{pmatrix}$ always have both the a-property and the g-property? In other words, do both inequalities
    
    $$
    2s_j(\Psi(X))\le \lambda_j(\Psi(A)+\Psi(B)),
    \qquad
    s_j(\Psi(X))\le \lambda_j(\Psi(A)\#\Psi(B))
    $$
    
    hold for every $j=1,\ldots,n$?

## Source or original work

    Minghua Lin, New properties for certain positive semidefinite matrices, arXiv:1609.08231v1 (27 September 2016), DOI 10.48550/arXiv.1609.08231. §3, p. 7, Example 3.6 and the shared setup immediately before Example 3.5. See Definition 1.1(iii)–(iv), p. 2, and §5, p. 11, first item (†).

## Definitions and assumptions

    The singular values $s_j$ and Hermitian eigenvalues $\lambda_j$ are indexed in nonincreasing order, counting multiplicity. The symbol $\#$ denotes the matrix geometric mean. For positive definite $P,Q$, it is $P^{1/2}(P^{-1/2}QP^{-1/2})^{1/2}P^{1/2}$. For positive semidefinite $P,Q$ it is the limit along $(P+\varepsilon I_n,Q+\varepsilon I_n)$ as $\varepsilon\downarrow 0$. The given block positivity allows singular diagonal blocks, including zero blocks.
