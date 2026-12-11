# Manuscript 1 — Focused literature and positioning review

**Working title:** *Same ICC, Different Geometry: Directional Asymmetry and Stochastic Dynamics on an Intraclass-Correlation Frontier*  
**Review date:** 16 October 2026  
**Status:** Focused first-pass positioning review based on identifiable scholarly publications and journal aims. This is not a systematic review and does not establish that no earlier mathematical equivalent exists.

## Executive decision

Position the paper as a **theoretical and computational study of the level set of a particular sample ICC estimator under structured sequential updates**. Do not frame the novelty as the general observation that one summary statistic can hide different datasets. That proposition, and algorithms for constructing examples, are well established.

The specific contribution is an exact, directionally anisotropic *sample-ICC frontier* for centered updates to balanced groups, followed by a scale-free dynamical recurrence, nonlinear neutrality conditions, an IID stochastic drift classification, and a neutral two-state Markov dependence result. Preserve this as one continuous story rather than treating H1–H12 as separate discoveries.

**Important terminological safeguard:** ICC has many definitions. Our constraint is the *realized, balanced one-way ANOVA, single-measure ICC estimator*. It is **not** a generic statement about all ICC forms, nor a theorem about preserving a population random-intercept variance ratio. The target level τ is applied to the updated finite sample.

## Closest research strands and contribution boundaries

### 1. ICC definitions, models, and statistical interpretation

**Shrout and Fleiss (1979)** develop distinctions among ICC formulations for reliability studies. **McGraw and Wong (1996)** examine inference about ICC coefficients within ANOVA-based models. **Koo and Li (2016)** stress reporting the exact model, type, and definition of ICC. **Eldridge and Ukoumunne (2009)** address definitions of ICC in cluster-randomized trials, where the coefficient has a separate design and interpretation role.

- **What they establish:** ICC is neither a single universal statistic nor a full description of the observations. Its meaning depends on the model and design.
- **What Gotham studies instead:** fixing one explicitly specified ANOVA ICC estimator, characterizing exactly which centered proposed observations remain admissible, and deriving the sequential geometry of the resulting updates.
- **Positioning rule:** state the ICC form at the outset and avoid generic assertions about ``the ICC'' without qualification.

Sources: [Shrout & Fleiss (1979)](https://doi.org/10.1037/0033-2909.86.2.420); [McGraw & Wong (1996)](https://doi.org/10.1037/1082-989X.1.1.30); [Koo & Li (2016)](https://doi.org/10.1016/j.jcm.2016.02.012); [Eldridge & Ukoumunne (2009)](https://doi.org/10.1111/j.1751-5823.2009.00092.x).

### 2. Same summary statistics, different observations — critical prior art

**Anscombe (1973)** gave the classic graphical demonstration. **Chatterjee and Firat (2007)** developed a genetic-algorithm approach to construct datasets with matching summaries but dissimilar graphs. **Matejka and Fitzmaurice (2017)** used simulated annealing to generate markedly different data displays while preserving specified statistics. **Haslett and Govindaraju (2009)** constructed datasets with identical multiple-regression fits.

- **Established principle:** fixing summary statistics leaves many distinguishable datasets. Constructing such datasets is not, by itself, novel.
- **Material overlap to acknowledge:** Chatterjee and Firat and Matejka and Fitzmaurice both employ iterative modifications subject to summary-statistic constraints; Haslett and Govindaraju provide an exact matching-data construction in a different setting.
- **Differentiating contribution:** instead of searching for visually dissimilar data with several preserved summaries, Gotham derives an analytic *directional boundary* for a specified ICC and studies its repeated movement with closed recurrences and stochastic limit results. The distinction is in **geometry and dynamics**, not simply in generating a second data set.
- **Positioning rule:** cite this strand early, preferably immediately before the gap statement. A reviewer familiar with Anscombe/Datasaurus should see that we understand this prior art.

Sources: [Anscombe (1973)](https://doi.org/10.1080/00031305.1973.10478966); [Chatterjee & Firat (2007)](https://doi.org/10.1198/000313007X220057); [Matejka & Fitzmaurice (2017)](https://doi.org/10.1145/3025453.3025912); [Haslett & Govindaraju (2009)](https://doi.org/10.1111/j.1467-842X.2009.00560.x).

### 3. Geometry of statistical constraints

**Higham (2002)** analyzes a convex-analytic problem on the set of correlation matrices (positive semidefinite matrices with unit diagonal). **Aubin's Viability Theory (2009 edition)** treats evolution subject to constraints in a broader dynamical-system setting.

- **Relation:** they supply mathematical vocabulary for constrained sets and viable dynamics.
- **Limit:** Higham optimizes over correlation matrices and Aubin develops a general constraint-evolution theory; neither should be described as already proving or directly studying the sample-ICC update frontier derived here.
- **Positioning rule:** optional brief related-work discussion or methods footnote, **not** a major Introduction strand. Avoid claiming the ICC frontier is a standard convex body: its exact geometry depends on current sufficient statistics and the proposed update.

Sources: [Higham (2002)](https://doi.org/10.1093/imanum/22.3.329); [Aubin (2009)](https://doi.org/10.1007/978-0-8176-4910-4).

### 4. Stochastic recurrences and Markov dependence

**Meyn and Tweedie (2009)** provide standard mathematical foundations for Markov-chain stability and convergence. More broadly, multiplicative and random recurrence processes are a mature area of probability.

- **Established methods:** asymptotic analysis for stochastic processes, stationary ergodic arguments, and Markov dependence are not new mathematical ideas.
- **Gotham contribution:** the **particular nonlinear drift function** `h(c) = 2c z_infinity(c)` emerges from the constrained ICC update; its convexity yields the mean-zero expansion result, and the neutral Markov two-state setup yields an exact variance formula for the finite-horizon log-geometry.
- **Positioning rule:** describe stochastic limit arguments as applications/adaptations of standard probability tools to this newly specified recurrence. Do **not** claim a new general theorem for Markov chains.

Source: [Meyn & Tweedie (2009)](https://doi.org/10.1017/CBO9780511626630).

## Novelty audit

| Claim | Classification | Recommended presentation |
|---|---|---|
| One number fails to identify a full dataset | Established, not new | Motivation, with Anscombe and successor work |
| Several datasets can be constructed with unchanged summaries | Established | Explicitly acknowledge Chatterjee–Firat, Matejka–Fitzmaurice, Haslett–Govindaraju |
| Balanced one-way *sample* ICC has a directional radius frontier under the specified centered update | Manuscript derivation | Main theorem, with precise assumptions |
| The frontier radius increases with alignment under the proved unique-crossing condition | Manuscript derivation | Main geometric result |
| Repeated threshold-hugging updates reduce to a scale-free recurrence | Manuscript derivation | Second main result |
| Ordinary zero-mean alignment need not be structurally neutral | Manuscript consequence of the recurrence | Central interpretation / figure |
| IID growth exponent is E[h(C)] rather than E[C] | Application of probability to the derived Gotham recurrence | Stochastic theorem with standard assumptions |
| Mean-zero nondegenerate IID alignment is expansive | New corollary within this model, from convexity | Highlight, not a universal claim about all ICC procedures |
| Dependence changes neutral-boundary log-scale variance at fixed stationary marginal | Derived for this two-state Markov policy | Final theorem; do not extrapolate to all dependent processes |
| No earlier article contains mathematically equivalent results | **Not established** | Do not state; targeted searches found no clearly matching result, not a novelty proof |

## Recommended manuscript vocabulary

- **Use:** *realized/sample ICC estimator*; *balanced one-way ANOVA ICC*; *centered update*; *fixed-ICC level set* or *ICC frontier*; *frontier radius*; *alignment*; *threshold-hugging update*; *group-offset sum of squares*; *nonlinear drift*; *neutral stationary marginal*.
- **Clarify:** the `c` alignment is computed against the **current** centered group-means vector. The threshold is an exact finite-sample condition, not a population parameter constraint. ``Neutral'' refers to structural scale rather than a claim that all aspects of the data are unchanged.
- **Avoid:** universal ICC claims, proof of general ``summary-statistic insufficiency,'' assertions that ICC is a full measure of dependence, and claims that neutral first-order exponent implies no finite-sample variation.
- **Write clearly:** For the two-state stochastic result, the persistent process has the **same stationary alignment distribution** and zero nonlinear drift, but different variance of log structural scale.

## Introductory narrative: the preferred five moves

1. Define what ICC summarizes and why it matters, with model-specific caution.
2. Acknowledge the established lesson that identical summaries need not imply identical data.
3. State the specific unresolved *constructive and sequential* question for one sample ICC estimator.
4. Introduce the balanced centered frontier and five concise results, without full derivations.
5. State the narrow scope and the manuscript organization. Keep figures and lengthy proofs in Results/appendix.

**Preferred novelty sentence:**

> Rather than showing only that distinct datasets can share a statistic, we characterize the exact directional frontier of updates preserving a specified sample ICC and derive the deterministic and stochastic dynamics induced by repeatedly following that frontier.

## Journal/readership decision (tentative; not a submission recommendation yet)

1. **Statistical Papers** — the most natural preliminary fit for a theorem-forward statistical-methods article. The journal explicitly seeks methodological foundations and potentially broad applications. Its editors will expect the general relevance of this particular ICC geometry to be articulated clearly. [Official aims](https://link.springer.com/journal/362/aims-and-scope).
2. **The American Statistician** — attractive if the paper is shortened into a broad-interest, primarily expository account with clear geometric figures and technical proofs in supplement; its aims emphasize accessible methodology and statistical practice over a long theorem-centered presentation. [Official aims](https://www.tandfonline.com/journals/utas20).
3. **Journal of Computational and Graphical Statistics** — potential only if the computational construction, algorithmic insights, and graphics become the central deliverable. This paper currently foregrounds proofs and the recurrence more than a generally useful new computation or visualization algorithm. [Official aims](https://www.tandfonline.com/journals/ucgs20/about-this-journal).
4. **Computational Statistics** — plausible if the reproducible `gothamloops.stats` workflow and construction tools play a more prominent statistical-computing role. This is not our current preferred story. [Official aims](https://link.springer.com/journal/180/aims-and-scope).

**Working decision:** Draft **journal-neutral** prose for now, pitched to statistically trained readers. Revisit journals after a complete draft and a focused scan of recent relevant articles in those outlets. Do not distort the theory to fit a presumed journal prematurely.

## Short reference list with verified DOI destinations

- Anscombe, F. J. (1973). Graphs in statistical analysis. *The American Statistician, 27*(1), 17–21. https://doi.org/10.1080/00031305.1973.10478966
- Aubin, J.-P. (2009). *Viability theory* (Modern Birkhäuser Classics ed.). Birkhäuser. https://doi.org/10.1007/978-0-8176-4910-4
- Chatterjee, S., & Firat, A. (2007). Generating data with identical statistics but dissimilar graphics: A follow up to the Anscombe dataset. *The American Statistician, 61*(3), 248–254. https://doi.org/10.1198/000313007X220057
- Eldridge, S. M., & Ukoumunne, O. C. (2009). The intra-cluster correlation coefficient in cluster randomized trials: A review of definitions. *International Statistical Review, 77*(3), 378–394. https://doi.org/10.1111/j.1751-5823.2009.00092.x
- Haslett, S. J., & Govindaraju, K. (2009). Cloning data: Generating datasets with exactly the same multiple linear regression fit. *Australian & New Zealand Journal of Statistics, 51*(4), 499–503. https://doi.org/10.1111/j.1467-842X.2009.00560.x
- Higham, N. J. (2002). Computing the nearest correlation matrix—A problem from finance. *IMA Journal of Numerical Analysis, 22*(3), 329–343. https://doi.org/10.1093/imanum/22.3.329
- Koo, T. K., & Li, M. Y. (2016). A guideline of selecting and reporting intraclass correlation coefficients for reliability research. *Journal of Chiropractic Medicine, 15*(2), 155–163. https://doi.org/10.1016/j.jcm.2016.02.012
- Matejka, J., & Fitzmaurice, G. (2017). Same stats, different graphs: Generating datasets with varied appearance and identical statistics through simulated annealing. In *Proceedings of the 2017 CHI Conference on Human Factors in Computing Systems* (pp. 1290–1294). ACM. https://doi.org/10.1145/3025453.3025912
- McGraw, K. O., & Wong, S. P. (1996). Forming inferences about some intraclass correlation coefficients. *Psychological Methods, 1*(1), 30–46. https://doi.org/10.1037/1082-989X.1.1.30
- Meyn, S. P., & Tweedie, R. L. (2009). *Markov chains and stochastic stability* (2nd ed.). Cambridge University Press. https://doi.org/10.1017/CBO9780511626630
- Shrout, P. E., & Fleiss, J. L. (1979). Intraclass correlations: Uses in assessing rater reliability. *Psychological Bulletin, 86*(2), 420–428. https://doi.org/10.1037/0033-2909.86.2.420

## Explicitly deferred

Other structure criteria, unbalanced groups, noncentered proposals, multilevel extensions, spatial/Fourier loops, KPZ, and downstream inferential simulation remain outside Manuscript 1. This memo should **not** be used as an excuse to reopen the theory freeze.
