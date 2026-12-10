# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Ducuara–Susa–Skrzypczyk quantum steering ellipsoid conjecture on the sharp F₃ threshold

## Original statement

    Let $\rho$ be a two-qubit density matrix. Write $c_B(\rho)$ for the Euclidean length of the centre of Bob's quantum steering ellipsoid, and $F_3(\rho)$ for the optimized three-setting steering value. The steering inequality is violated when $F_3(\rho)>1$.
    
    Does every such state satisfy
    $$
    F_3(\rho)\le \max\{\sqrt{3(1-c_B(\rho))},1\},
    $$
    and, for every real $t$ with $0\le t<2/3$, does there exist a two-qubit density matrix $\rho$ with $c_B(\rho)=t$ and $F_3(\rho)>1$? Together these conditions say that the centre lengths allowing a violation are exactly $[0,2/3)$.

## Source or original work

    Andrés F. Ducuara, Cristian E. Susa, and Paul Skrzypczyk, “Locally inaccessible hidden quantum correlations,” Phys. Rev. A 110, 022435 (2024), DOI 10.1103/PhysRevA.110.022435, arXiv:2406.03945v1. §II, p. 3, QSE conjecture, its F₃ discussion, and Fig. 1(b). The first research question in §V, p. 8, asks for analytical proofs.

## Definitions and assumptions

    A two-qubit density matrix is a positive semidefinite complex matrix of trace one on $\mathbb C^2\otimes\mathbb C^2$. Let $\boldsymbol{\sigma}=(\sigma_x,\sigma_y,\sigma_z)$ be the Pauli matrices, and define the marginal Bloch vectors $\mathbf a,\mathbf b$ and the correlation matrix $T$ by
    $$
    a_i=\operatorname{Re}\operatorname{tr}[\rho(\sigma_i\otimes I)],\quad
    b_j=\operatorname{Re}\operatorname{tr}[\rho(I\otimes\sigma_j)],\quad
    T_{ij}=\operatorname{Re}\operatorname{tr}[\rho(\sigma_i\otimes\sigma_j)].
    $$
    Bob's quantum steering ellipsoid describes the states to which Alice can steer Bob by local measurements on her qubit. Its centre is
    $$
    \mathbf c_B=
    \begin{cases}
    (\mathbf b-T^{\mathsf T}\mathbf a)/(1-\|\mathbf a\|_2^2), & \|\mathbf a\|_2<1,\\
    \mathbf b, & \|\mathbf a\|_2=1.
    \end{cases}
    \qquad c_B(\rho)=\|\mathbf c_B\|_2.
    $$
    In the second case Alice's marginal is pure and Bob's ellipsoid is a single point. The optimized value $F_3(\rho)$ is the supremum of
    $$
    \frac{1}{\sqrt{3}}\left|\sum_{i=1}^3
    \operatorname{tr}\bigl[\rho((\boldsymbol\alpha_i\cdot\boldsymbol\sigma)\otimes
    (\boldsymbol\beta_i\cdot\boldsymbol\sigma))\bigr]\right|
    $$
    over three real unit vectors $\boldsymbol\alpha_i\in\mathbb R^3$ and an orthonormal frame $(\boldsymbol\beta_1,\boldsymbol\beta_2,\boldsymbol\beta_3)$ in $\mathbb R^3$. This optimization gives the singular-value expression $\sqrt{s_1^2+s_2^2+s_3^2}$ in Eq. (3), where $s_i$ are the singular values of $T$.
