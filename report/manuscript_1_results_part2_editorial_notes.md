# Theoretical Results, Part II — editorial and proof notes

## Scope and manuscript placement

This working draft is a continuation of `manuscript_1_results_part1.Rmd`; it does not replace Part I or the Methods section. It converts frozen H7–H12 into Theorems 3–5, with Appendix B providing their proofs. It introduces no H13 and no additional model or structural criterion.

## Main-text structure

- Theorem 3: uniform nonlinear harmonic drift and its asymmetric neutral mixture (H7–H8).
- Theorem 4: IID almost-sure growth classification and strict convexity (H10).
- Theorem 5A: stationary-ergodic first-order exponent (H11).
- Theorem 5B: two-state Markov neutral limit and exact log-variance formula (H12).

The 'A/B' subdivision keeps the theorem map's five main results while separating the weaker ergodic classification from the stronger Markov neutral-boundary conclusion.

## Proof coverage

- Appendix B.1 proves the *uniform*, summable asymptotic remainder for changing alignments.
- Appendix B.2 proves the symmetric drift asymmetry and neutral weighting rule, distinguishing harmonic-time balance from ordinary frequency.
- Appendix B.3 invokes convergence of independent centered weighted series, proves the strictly convex drift, and obtains the three IID regimes.
- Appendix B.4 invokes the ergodic theorem and Abel summation. Stationary ergodicity alone is not presented as sufficient for convergence at zero drift.
- Appendix B.5 uses the Markov conditional-expectation identity, a square-summable martingale difference series, and a summation-by-parts rearrangement to prove dependent neutral-boundary convergence. It then derives the exact finite-horizon log-variance formula using the Markov covariance function.

## Editorial discipline

- Equations (9)–(15) continue the provisional numbering from Methods (1)–(4) and Theorems 1–2 (5)–(8).
- Theorem 5 does not claim E[A_N] is persistence-invariant; the stated invariant expectation concerns log(A_N/A_start).
- Theorems and proofs remain limited to the balanced one-way sample ICC and centered proposals.
- Simulated examples are illustrative checks rather than mathematical proofs.
- When assembling the manuscript, combine Appendices A and B and update numbering/cross-references. The source is designed for minimal textual changes to the accepted Parts I and Methods.

- Notation uses c_1<0<c_2, p^star, and ell_{n,1}/ell_{n,2}, matching the Methods labels and avoiding poorly rendered signed subscripts.