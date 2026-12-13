# Manuscript 1 — Independent mathematical review reconciliation

Date: 2026-12-11 (Pacific time)
Base: confirmed pushed main commit `00a2b54` — Refine Manuscript 1 framing and add abstract.

## Review scope and conclusion

Two separately obtained AI-assisted mathematical assessments of the complete assembled source were supplied by the author. Both support Theorems 1–5 and Proposition 1, including the IID normalized power-law limit and the Markov neutral-boundary convergence and exact variance arguments. Review 1 recommends no required corrections; Review 2 identifies four localized corrections. These assessments are not journal peer review.

The review attachment and the Rmd from the previously applied framing patch were verified byte-for-byte identical. The author confirmed the framing commit was pushed. No new theoretical development is authorized: H1–H12 remain frozen.

## Reconciliation decisions

| Item | Decision |
|---|---|
| Ordinary limiting versus harmonic-time frequency (Corollary 3A, B.2) | Accept substantive correction. If ordinary frequency converges, Abel summation gives the same harmonic-time proportion. Neither limiting frequency alone guarantees convergence of the centered harmonic series. Equation (10) unchanged. |
| Radial degeneracy (Methods after Eq. 3) | Accept. The polynomial has degree at most two and can vanish identically, e.g. at tau = 1/[G+n(G-1)], c = 0, W = n(n+1)A. Every radius then satisfies the equality. Distinguish equality points from crossings and confine maximal-radius construction to strict regime. |
| B.4 partial-sum indices | Accept. Use inclusive partial sums from n0 and exact corresponding Abel identity; revise tail proof consistently. Proposition 1 unchanged. |
| Persistence monotonicity after Eq. 15 | Accept. Nondecreasing for nonnegative persistence; strictly increasing with at least two updates at fixed stationary marginal. Both reviews noted the issue. |
| Positivity of finite-step multiplier | Accept. Reference existing B.5 identity immediately after Eq. (7); preserves A_n > 0 and licenses logarithms. |
| Sequential standing assumptions / initial scale | Accept. Collect fixed G, tau, n0, positive on-threshold initial scale, and persistent strict regime before Theorem 2. Fix initial realized state throughout, clarifying deterministic normalization constant in Theorem 4. Independence is stated for the scalar trajectory, not unspecified orientation choices. |
| Natural filtration in B.5 | Accept. Specify sigma(I_n0,...,I_n). |
| L2 correction series in B.5 | Accept. Deterministic tail and boundary bounds imply L2 convergence. |
| Limiting variance | Accept. L2 convergence identifies limit as Var(L_rho). |
| Reuse of rho | Clarify local meaning rather than rename across entire manuscript and figures. |
| Zero-radius convention | Accept within radial clarification; no new boundary-case theory or change to package behavior. |
| IID radius nonconvergence prose | Use separated positive-probability intervals instead of exact recurring alignment values, consistent with existing B.3 for continuous laws. |
| Discussion | Clarify zero exponent versus convergence at neutrality. |
| Additional counterexamples in review 2 | Retain as reviewer reasoning, not new manuscript results. |

## Verification

- All 67 displayed math blocks retained; exactly one changed (the unnumbered Abel identity in B.4).
- All numbered equations, theorem/proposition/corollary labels, figure/table paths, abstract, Introduction, reference list, Appendix A and B.3 unchanged. No package code, simulation scripts or numerical assets changed.
- Independent arithmetic check in Python of the existing 5,000-update theoretical Markov quantities (G=3, tau=0.8, n0=4, c1=-0.5, c2=0.5): p*=0.35361498905772004; expected log ratio=0.022879632181433643. SDs at rho=-0.5, 0, 0.5, 0.8: 0.1959113995, 0.3148616488, 0.5113644757, 0.8041599249. These agree with reported values. This was not a rerun of the R simulations.
- No Word regeneration or R package check performed in this environment. Regenerate the Word document locally, inspect equations and layout, stage relevant files, and commit after acceptance.
- Full original reviewer reports were supplied in conversation; this memo records decisions rather than embedding both extensive reports.

## Disposition

Accept the four localized corrections and bounded exposition refinements. No replacement stochastic proof, new theorem, simulation, or H13 is required. After the revised render and Git checkpoint, proceed to journal selection and reproducibility release. Final bibliographic, formatting and reproducibility checks remain pending.
