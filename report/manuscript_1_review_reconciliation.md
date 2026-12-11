# Manuscript 1 — reconciliation of full-manuscript review

**Status:** Integrated working draft revised; mathematical theory remains frozen through H12. Source: `report/manuscript_1_full.Rmd` and matching Word render. The reviewer supplied 18 comments; all were assessed against the assembled manuscript and established derivations. This is an editorial and proof-completeness reconciliation, not a new theory extension.

## Priority scientific corrections (accepted)

| Reviewer item | Decision and implementation |
|---|---|
| 1. Missing Proposition 1 | **Accepted.** Relabeled the stationary-ergodic result as Proposition 1. The theorem map now calls the unnumbered ANOVA update formulas foundational identities, not an unprinted Proposition 1. The five main theorems remain unchanged. |
| 2. Exact finite-n neutral policy missing | **Accepted.** Added the already established H9 formula as an unnumbered remark after Theorem 2 and a short complete derivation and admissibility proof in Appendix A.5. The Figure 2 trajectory therefore has an explicit mathematical source. No new theorem was introduced. |
| 3. Figure 3 uses undefined Gotham label | **Accepted.** Replaced the image with the same analytic curve, changing the y-axis label to “Asymptotic drift, h(c).” Updated the R figure-building script to use the revised terminology. Simplified plotted annotations to avoid collisions. |
| 4. IID distributions not specified | **Accepted.** Methods now states the three exact finite-support laws and probability vectors. Removed internal “accepted” wording from Table 1. |
| 5. Unsupported oscillatory example | **Accepted.** Appendix B.1 now constructs blocks by alternately reaching harmonic partial-sum thresholds 1 and 0. Finite stopping times and vanishing overshoots prove bounded nonconvergence. |
| 6. Unnamed convergence theorems | **Accepted.** Named Kolmogorov's convergence criterion for the independent centered series and the $L^2$ martingale convergence theorem for the dependent series. Added verified textbook citation Williams (1991). |
| 7. Unnamed package/local paths | **Accepted with qualification.** Named `gothamloops.stats` in Methods; moved detailed paths to Code availability with repository URL. A tagged, archived reproducibility release is **still required before submission**; this draft does not claim a DOI exists. |

## Editorial streamlining (accepted selectively)

| Item | Decision |
|---|---|
| 8. Repeat sample ICC caveat | **Accepted.** Retained the explicit sample ICC definition in Methods; removed the redundant stochastic-parameter aside and condensed the Discussion. |
| 9. Repeated simulation quantile warning | **Accepted.** Kept the definition once in Methods; figures now say central 95% simulation ranges. |
| 10. Repeat Gaussian/inference disclaimers | **Accepted in substance.** Kept the simple algebraic no-Gaussian statement in Methods and one concise limitation paragraph in Discussion. Removed redundant Results-scope prose. |
| 11. Excess Theorem 1 hedging | **Accepted.** Removed two unneeded caveats. |
| 12. Repetitive geometric interpretation subsection | **Accepted.** Replaced it with a two-sentence transition into directional balance. |
| 13. IID qualification redundancies | **Accepted.** Removed the redundant degenerate-case afterthought and illustration-as-proof afterthought, but **retained** the nondegeneracy assumption in the actual radius nonconvergence statement. |
| 14. Markov/log-moment qualifications | **Partly accepted.** Deleted implementation-boundary commentary and excess Appendix B wording. Retained a concise essential statement that the mean/variance in question are for **log** structural ratio. It would be imprecise to imply the corresponding original-scale moments are always invariant. |
| 15. Redundant Synthesis | **Accepted.** Removed the subsection so the Discussion follows the substantive results directly. |
| 16. Abstract Introduction opening | **Accepted.** Begins directly with the ICC and a constructive geometric question. |
| 17. Defensive Introduction ending | **Accepted.** Replaced with a short positive roadmap. |
| 18. Defensive Discussion illustration sentence | **Accepted.** Removed. |

## Exact finite-n policy (proof check)

Starting from the established normalized frontier equation

\[
-a_nz_n^2+2cz_n+\gamma_n=0,
\]

exact neutrality $m_n(c)=1$ implies $c=-z_n/[2(n+1)]$ and hence

\[
c_n^\star=-\frac12\sqrt{\frac{\gamma_n}{(n+1)[1+(n+1)a_n]}}.
\]

Because $0<\gamma_n<2$, $n\ge2$, and $a_n>0$ in the theorem's regime,

\[
0<(c_n^\star)^2<\frac1{2(n+1)}<1.
\]

Thus the previously proven neutral direction exists uniquely in $(-1,0)$ and is attainable for $G\ge3$.

## Reproducibility and outstanding items

- The new plotted Figure 3 uses the original $G=3$, $\tau=0.80$ formula and the same mixture probabilities; no underlying results or numerical data were altered.
- Figures 1, 2, 4, and 5 and both comparison tables are unchanged. The tables remain image-backed in this working Word document; corresponding CSVs remain under `report/manuscript_1_assets/`.
- The integrated Word draft was re-rendered and inspected after the edits. Equation labels (1)–(15), five theorem labels, one supporting proposition, five figure captions, and both tables remain present.
- The `gothamloops.stats` repository URL is grounded in the existing project; before journal submission, create a release tag and stable archive citation or DOI if required by the target journal.
- Before external submission: independent stochastic-proof review, journal formatting/author information, polished abstract, figure-table editability, and final reference cross-check.
- Theory remains limited to the balanced centered one-way sample ICC framework. **No H13.**
