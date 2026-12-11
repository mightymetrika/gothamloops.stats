# Manuscript 1 Results Part II — Reconciliation decisions

## Source reviewed

- Original Part II R Markdown and Word draft (v1).
- Reviewer's Word document containing genuine tracked changes and 14 embedded comments.
- Gemini's mathematical, structural, and editorial critique supplied with the review.

The clean revised manuscript (v2) and its R Markdown source are authoritative. The supplied marked-up Word file was reviewed rather than mechanically accepted.

## Incorporated

1. **Topical subsection headings.** Removed redundant "Theorem 3/4/5" headings while retaining formal numbered theorem statements.
2. **Five-theorem architecture.** Relabeled the stationary-ergodic growth statement as **Proposition 2** and the neutral two-state Markov result as **Theorem 5**. Theorem 5 remains the climax of the section.
3. **Uniform remainder from the starting index.** Clarified that the bounded $O(n^{-2})$ error holds for all $n\ge n_0$ in the unique-crossing regime; finitely many terms can be absorbed into the constant.
4. **Exact finite-$n$ formulas.** Added $a_n=a_\infty-[G(n+1)]^{-1}$ and $\gamma_n=1+[\tau(n-1)+1]^{-1}$ to Appendix B.1; this makes the uniform lower bound for $a_n$ transparent.
5. **Nonconvergent deterministic schedules.** Added a short, qualified block-schedule illustration. The block lengths must be chosen so positive and negative *harmonic contributions* offset; simply alternating equal-sized exponential blocks does not suffice.
6. **Normalization used in Figure 4.** Kept the mathematically standard Theorem 4 normalization and explained that expressing the limit relative to $A_{n_0}$ and $N/n_0$ changes only a deterministic constant.
7. **IID assumption.** Replaced redundant conditioning language with IID alignments independent of the initial state.
8. **Markov persistence range.** Stated the implementation's convenient strict-interior condition $-\min\{p/(1-p),(1-p)/p\}<\rho<1$. It ensures every transition probability is strictly in $(0,1)$, but does *not* purport to list every admissible boundary case.
9. **Sign of $\delta_n$.** Added a direct proof that $m_n(c)$ is strictly increasing in $c$ on the threshold frontier, using the exact relation between $W_{n+1}/A_{n+1}$ and normalized radius. This is stronger and safer than the proposed shortcut.
10. **Finite-horizon neutral log mean.** Clarified that the $O(n^{-2})$ expected log increments sum to a generally nonzero constant. In the canonical simulation the *theoretical expected log ratio* is approximately $0.0229$.
11. **Mathematical delimiters.** Verified the rendered Word equation objects visually: bracketed domains, parentheses in $p(1-p)$ and $(1-\rho)S_N$, expectation brackets, and positivity intervals are present. The stripped delimiters in some text extractions are not proof of missing Word glyphs.

## Intentionally not adopted as suggested

1. **"Every negative direction has multiplier below one" is false.** For example, with $G=3$, $\tau=0.8$, and $n=4$, alignment $c=-0.01$ gives $m_n(c)\approx1.0169>1$. This is consistent with the exact finite-$n$ neutral direction from H9. The correct claim is only that $m_n(c_1)<m_n(c_2)$ whenever $c_1<c_2$ in the theorem's regime.
2. **"The positive expected log remainder explains medians of about 1.02 across persistence levels" is not valid.** A mean of the logarithm does not determine the median on the original scale. The simulated medians in Figure 5 vary around 1 (approximately 0.97–1.03), including a value below 1. The revision states the expectation and the empirical median range separately.
3. **Change to $c_-$/$c_+$ notation.** Retained $c_1<0<c_2$ and $\ell_{n,1},\ell_{n,2}$ because the existing Methods draft already uses this convention. Consistency is more important than either particular style. A global notation change can be considered only when assembling the full manuscript.

## Scope and next step

The section is a reconciliation of Theorems 3–5, not an extension of H1–H12. No additional simulations or new mathematical claims were introduced.

After substantive review of this revised Part II, conduct the planned manuscript-wide proof and notation audit across Methods, Results Part I, Results Part II, Appendix A, and Appendix B. Do not create H13 by default.
