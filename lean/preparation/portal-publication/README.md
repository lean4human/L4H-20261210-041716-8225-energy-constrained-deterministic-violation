# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    D’Avino–Senno–Alimuddin–Acín conjecture on energy-constrained deterministic-input violations

## Original statement

    Consider the binary prepare-and-measure scenario in which the devices may share entanglement. The conjecture asks whether, for every real energy budget $0<\omega<1/2$, there is a behavior satisfying the same energy budget on both inputs, with
    $$
    p(0\mid 0)=1,\qquad
    E_1=p(0\mid 1)-p(1\mid 1)<2(1-2\omega)^2-1.
    $$
    The right-hand side is the lower bound in Eq. (12) for separable devices with $p(0\mid 0)=1$. The Lean target asks for finite-dimensional witnesses.

## Source or original work

    Raffaele D’Avino, Gabriel Senno, Mir Alimuddin and Antonio Acín, Entanglement in the energy-constrained prepare-and-measure scenario: applications to randomness certification and channel discrimination, arXiv:2510.27559v3 (15 January 2026), DOI 10.48550/arXiv.2510.27559. §4.1, printed and PDF p. 6, last paragraph before §4.2, following Eq. (13). “We conjecture that this holds for all ω > 0.” The strict violation is of Eq. (12), with p(0|0) = 1.

## Definitions and assumptions

    Let $P,S,M$ be the preparation, transmitted and measurement-memory systems. The shared state $\sigma_{PM}$ is positive semidefinite with trace one. Each channel $\Lambda_x$ for $x\in\{0,1\}$ is a complex-linear map from matrices on $P$ to matrices on $S$, completely positive under every finite identity amplification and trace-preserving on every input matrix. A single binary POVM on $S\otimes M$ has positive semidefinite effects $\Pi^0,\Pi^1$ that sum to the identity. The conditional probabilities are
    $$
    p(b\mid x)=\operatorname{Re}\operatorname{Tr}\bigl[\Pi^b(\Lambda_x\otimes\mathrm{id}_M)(\sigma_{PM})\bigr].
    $$
    The same Hermitian Hamiltonian $H$ on $S$ has a unit ground vector $g$ with $Hg=0$ and $H\succeq I_S-|g\rangle\langle g|$, which gives a nondegenerate ground state and a spectral gap of at least one. For both inputs the transmitted marginal obeys
    $$
    \operatorname{Re}\operatorname{Tr}\bigl[H\Lambda_x(\operatorname{Tr}_M\sigma_{PM})\bigr]\leq\omega.
    $$
