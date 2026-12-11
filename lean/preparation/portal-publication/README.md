# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Complete versus mutual information contraction for qubit depolarization at noise one half

## Original statement

    Let $A$ and $B$ be qubits, and let $\mathcal D_{1/2}$ be the channel that sends each density matrix $\tau$ on $A$ to $\tfrac12\tau+\tfrac12(I_2/2)$ on $B$, where $I_2$ is the qubit identity. For an auxiliary system $X$, write $\omega'_{XB}=(\mathrm{id}_X\otimes\mathcal D_{1/2})(\omega_{XA})$. Subscripts on states denote reduced states.
    
    Using Umegaki relative entropy $D$, define the complete relative entropy contraction coefficient by
    $$
    \eta_D^{\mathrm c}(\mathcal D_{1/2})=
    \sup_{\substack{R,\,\rho_{RA},\,\sigma_{RA}\\
    \rho_R=\sigma_R,\;0<D(\rho_{RA}\Vert\sigma_{RA})<\infty}}
    \frac{D(\rho'_{RB}\Vert\sigma'_{RB})}{D(\rho_{RA}\Vert\sigma_{RA})}.
    $$
    For quantum mutual information $I(X:Y)_\omega=D(\omega_{XY}\Vert\omega_X\otimes\omega_Y)$, define
    $$
    \eta_{\mathrm{MI}}(\mathcal D_{1/2})=
    \sup_{\substack{C,\,\rho_{CA}\\0<I(C:A)_\rho<\infty}}
    \frac{I(C:B)_{\rho'}}{I(C:A)_\rho}.
    $$
    
    Is $\eta_{\mathrm{MI}}(\mathcal D_{1/2})<\eta_D^{\mathrm c}(\mathcal D_{1/2})$?

## Source or original work

    Christoph Hirche, Ian George, Theshani Nuradha, and Mark M. Wilde, Conditional contraction coefficients and their applications to quantum networks, arXiv:2608.27171v1, posted August 27, 2026. Section Three, subsection Three, printed page twenty, the conjecture following Equation Three dot Sixty-Five and the right-hand comparison of Equation Three dot Sixty-Six.

## Definitions and assumptions

    Each of $R$ and $C$ ranges independently over all finite-dimensional quantum systems, with no bound on the dimension. All optimized states are density matrices on the indicated joint systems. For $\operatorname{supp}\rho\subseteq\operatorname{supp}\sigma$, the relative entropy is $D(\rho\Vert\sigma)=\operatorname{Tr}[\rho(\log\rho-\log\sigma)]$, with the trace evaluated on the finite support branch. Otherwise $D(\rho\Vert\sigma)=+\infty$. Any empty ratio optimization has value zero.
