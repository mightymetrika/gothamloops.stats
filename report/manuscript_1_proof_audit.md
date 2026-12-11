---
title: "Same ICC, Different Geometry — Internal Proof Audit"
subtitle: "Methods, Theorems 1–5, Proposition 2, and Appendices A–B"
---

# Audit scope and verdict

**Verdict:** No fatal mathematical contradiction identified in the audited statements. The proof architecture is suitable for continued manuscript development, subject to a small number of precision corrections. The audit is an *internal consistency review*, not an independent peer-review certification or a substitute for external mathematical refereeing.

I reviewed the accepted **Methods v2 Word draft**, the **Results Part I v1 R Markdown source**, the **reconciled Results Part II v2 R Markdown source**, and the five-result theorem map. The Methods v2 **Rmd source was not available** in the accessible snapshot, so its text was reviewed from the Word draft and was **not modified**. The two Results Rmd files are supplied in full with targeted changes. Generated Results Word files were **not overwritten**, preserving the ability to assess those revisions through the source and re-render them intentionally.

The complete model remains restricted to a realized balanced one-way sample ICC, $G\ge3$, centered update proposals, positive threshold $0<\tau<1$, $A>0$, and the persistent unique-positive-crossing regime. This audit does **not** introduce H13 or expand the model.

# Theorem-by-theorem audit

**Methods — realized ICC and centered updates.** Consistent definitions and algebra; no Methods change required.

**Theorem 1 — unique crossing and monotonicity.** Quadratic signs, root count, and implicit derivative are correct. Appendix A.1 needs the direct $W=0$ boundary case.

**Theorem 2 — recurrence and fixed-alignment limits.** Normalization and summable $O(n^{-2})$ log remainder support the three regimes; retain unchanged.

**Theorem 3 — deterministic drift.** Exact decomposition and limit classifications are sound. Clarify that zero *exponent* need not mean a convergent *scale*.

**Corollary 3A — neutral mixture.** Formula correctly balances first-order nonlinear drift. Add the harmonic-time convergence qualification.

**Theorem 4 — IID limits and convexity.** Weighted-series convergence and Jensen's argument are correct. State the nondegenerate condition when claiming radius nonconvergence.

**Proposition 2 — stationary ergodicity.** Birkhoff's theorem and summation by parts justify the first-order exponent; retain unchanged.

**Theorem 5 — neutral Markov limit and moments.** The martingale argument, covariance expression, and log-variance are consistent. Show the absolute summability of the differences of $\delta_n$.

## Precision corrections made

**1. Zero within-group SS.** Appendix A.1 previously used $q=MS_B/MS_W$ without separately treating $MS_W=0$. When $W=0$ and $A>0$, the current and zero-radius updated ICCs both equal 1. This is now stated directly; the formula for zero-radius headroom still holds at $\rho=1$ by substitution.

**2. Harmonic neutrality.** If the weighted positive-direction proportion tends to $p^*$, the leading coefficient of $\log N$ vanishes, but the residual drift need not converge. A finite positive structural limit requires the additional convergence of the centered harmonic drift series. This limitation is now explicit in the main-text Corollary 3A and Appendix B.2.

**3. Radius convergence at IID neutrality.** When $E[h(C)]=0$, $A_N$ converges almost surely to a finite positive random limit, but the individual frontier radii fail to converge only when the IID alignment law is nondegenerate. The added Appendix B.3 argument uses recurrent separated alignment intervals, uniform convergence $z_n\to z_\infty$, and monotonicity of $z_\infty$.

**4. Markov weighted-sum convergence.** Appendix B.5 already has the essential martingale argument. The added bounded-variation step verifies $\sum |\delta_n-\delta_{n-1}|<\infty$ from $\delta_n=b/n+O(n^{-2})$, making the summation-by-parts conclusion self-contained.

**5. R Markdown formatting.** A literal `\n\n` embedded after Theorem 4's normalization remark was changed to an actual paragraph break. This does not affect the mathematics.

# Independent checks

The following were recalculated from the explicit model definitions rather than inferred from figures:

- $a_n=a_\infty-1/[G(n+1)]$ and $\gamma_n=1+1/[\tau(n-1)+1]$.
- Substitution of the ICC threshold into the radial equation yields the normalized quadratic $-a_n z^2+2cz+\gamma_n=0$.
- The exact headroom formula agrees with direct algebraic substitution of the ANOVA mean-square ratios (for $W>0$).
- Strict convexity formula $h''(c)=2(1+t)^2(2-t)/a_\infty$ is algebraically correct, with $t=c/\sqrt{c^2+a_\infty}$.
- For $G=3$, $\tau=0.80$, and $n_0=4$, a mildly opposing alignment $c=-0.01$ gives $m_4(-0.01)\approx1.016887>1$. Thus an opposing move need not contract $A$ at finite $n$.
- The neutral $\pm0.5$ stationary positive share is $p^*\approx0.353615$, with exact expected log ratio after 5,000 updates $0.0228796$ independently of Markov persistence.
- Theoretical SDs of the finite-horizon log ratio at $\rho=-0.5,0,0.5,0.8$ are $0.195911$, $0.314862$, $0.511364$, and $0.804160$, consistent with the manuscript illustrations.

# Cross-section and editorial consistency

The working equation numbering is internally ordered: Methods (1)–(4), Results Part I (5)–(8), Results Part II (9)–(15). These numbers should be verified and finalized only when the sections are combined into a single manuscript. Existing $c_1<c_2$ notation and the Markov persistence symbol $\rho$ are consistent with the Methods; the ICC threshold remains $\tau$. The distinction between the sample ICC, geometric scale $A_n$, the stochastic drift exponent, and the **log-scale** Markov variance is preserved.

The five-headline-theorem structure remains intact. Proposition 2 supports, rather than replaces, Theorem 5. Computations validate implementations and illustrate the theory; they are not substitutes for proofs.

## Residual checks before submission

1. Re-render Parts I and II from their revised Rmd sources and inspect the equation objects visually, including parentheses and brackets. Do not infer missing symbols solely from DOCX text extraction.
2. During full assembly, reconcile numbering and formal references to Figures 1–5, Equations (1)–(15), Theorems 1–5, and Appendices A–B.
3. Have an independent mathematical reader examine the martingale argument and the exact Markov variance expression before submission, even though the internal check found them coherent.
4. Keep source and Word render synchronized before the next Git checkpoint.

**Stopping rule:** This audit does not justify expanding beyond the established ICC paper or adding new theorems. Continue with manuscript assembly and proof/layout verification.
