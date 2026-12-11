# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Is DomiRank entropy nonincreasing with competition?

## Original statement

    Is the DomiRank entropy of every finite connected nonregular simple graph $G$ nonincreasing throughout the stable competition interval? Equivalently, for every pair $0<\sigma<\tau<-1/\lambda_{\min}(A)$, does the following inequality hold?
    
    $$H_G(\tau)\le H_G(\sigma).$$

## Source or original work

    Yingying Zhang and Chengye Zhao. Theoretical Analysis of DomiRank Centrality: Automorphism, Entropy, and Graph Transformations. arXiv 2610.00107v1 (2026). Section 4.1, Remark 4.6, page 13. The parameter domain and equilibrium are given in Theorem 2.1 and Remark 2.2. The entropy and clipping are given in equation 8 and Algorithm 1.

## Definitions and assumptions

    Write $V$ for the vertex set of $G$, $A$ for its real adjacency matrix, and $\lambda_{\min}(A)$ for the smallest eigenvalue of $A$. Nonregularity means that two vertices have different degrees. Let $I$ be the identity matrix and $\mathbf{1}$ the all-ones vector.
    
    For $0<s<-1/\lambda_{\min}(A)$, use dominance threshold $1$ and define the equilibrium scores, their positive parts, and the normalized probabilities by
    
    $$\Gamma_G(s)=s(I+sA)^{-1}A\mathbf{1},\qquad c_i(s)=\max\{(\Gamma_G(s))_i,0\},\qquad p_i(s)=\frac{c_i(s)}{\sum_{j\in V}c_j(s)}.$$
    
    The DomiRank entropy in bits is
    
    $$H_G(s)=-\sum_{i\in V}p_i(s)\log_2 p_i(s),$$
    
    where $0\log_2 0=0$.
