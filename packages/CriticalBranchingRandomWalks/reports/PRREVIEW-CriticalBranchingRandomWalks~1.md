# Review of CriticalBranchingRandomWalks (pull request #6628 at 67c6f8d)

**Verdict:** accepted

**Summary.** Accepted: no finding. The four headline results (convergence of the derivative martingale, the smoothing identity, Chen's criterion with the zero event, the Seneta–Heyde limit) are stated with the hypotheses their sources and the proof routes need, every estimate in the routes of Layers 1–4 was recomputed and holds, and each supplier section cited states what is used. There is one small correction (the scope paragraph should name the open stopping-lines roadmap, which builds the same marked law at a barrier by another construction) and three format notes, none blocking. Two points are left for the human reviewers.

## C01 — The scope paragraph describes, without naming it, a second construction of the marked law at a barrier that an open roadmap makes

A reader of the scope section (lines 516–520) is told that "any construction with this identity has the same joint law on fields and slots", but not that such a construction is planned elsewhere, so the two texts can be formalised as two unrelated measures. BranchingRandomWalkStoppingLines (pull request #6629, open, not on main) §2.1 constructs, for any harmonic path weight, the unique law on field and selected slots with the fixed-address identity, and its §4.2 specialises it to the weight `1{min_j (a + x_j) ≥ 0} · w_n(x_n) · h(a + x_n)/h(a)` for any harmonic `h` vanishing on the negative half-line (its `killed_spine` in `TauCetiRoadmap/BranchingRandomWalkStoppingLines/Suggested.lean`). At `t = 1`, `h = R` this is exactly the identity of §2.2 here (`marked_prefix`), so the law `M` of §2.2 is that roadmap's unique spine law for the killed renewal weight.

Neither text can replace its own construction by the other's: §2.3 here needs the law on sequences of family–slot pairs and the conditional means given all pairs, which the other roadmap does not expose, and the other roadmap needs general path weights. The smallest change is one sentence in the scope paragraph: that BranchingRandomWalkStoppingLines §4.2 obtains the same law on fields and slots for `h = R` by extension from path weights, that the two agree by the cylinder uniqueness already stated, and that this roadmap owns the pair-sequence law `Q_a` and its insertion while neither roadmap depends on the other.

## N01 — Mathematics is written with TeX delimiters throughout the README

Inline `$…$` and displayed `$$…$$` formulas, with `\mathbb`, `\sum`, `\frac`, appear from the summary to the worked example; the house style asks for Unicode with code spans or indented code blocks.

## N02 — `Suggested.lean` imports two roadmap modules

The header imports `TauCetiRoadmap.BranchingRandomWalks.Suggested` and `TauCetiRoadmap.RandomWalksConditionedToStayPositive.Suggested`, so the carriers of every headline (`Family`, `fieldLaw`, `W`, `R`, `killed`) are another roadmap's prototypes and not pinned declarations. The module docstring says so; it would also say that every headline theorem is stated, since it is the place a reader looks for what is not statable.

## N03 — The needs line of §2.2 omits BranchingRandomWalks §3.3

The text of §2.2 (line 183) uses the insertion of BranchingRandomWalks §3.3, while its needs line (line 199) lists only §3.4 there. Adding §3.3 costs nothing, since §2.1 already needs it.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 normalisation `X ↦ tX + ψ(t)` | general `t`; `t = 0`; reflected twins at `t = −1`; wrong sign `tX − ψ` | new weight `e^{−tX}/m(t)`, mean 1; first moment `−tψ′+ψ = 0`; `t=0` forces `E N = 1`; wrong sign gives `m(t)²` | holds; Check true | none |
| 1.1 `D_n` martingale, `W_n → 0`, lower bound | twins example, `n = 1` | `D₁ ∈ {−4ℓ, ℓ, 0}` with probabilities 1/8, 1/2, 3/8: mean 0; selected log-weight mean `tψ′−ψ = 0`, so Biggins's test fails | holds | none |
| 1.2 killed many-to-one, `E U_n = e^{−a}q_n(a)`, `E H_n = h(a)` | `n = 0`; twins `a = 0, ℓ`, `n = 1`; path `0,−1,1` | `n=0`: `e^{−a}g(a)` both sides; `E U₁(0) = 1/2 = q₁(0)`; `E H₁(0) = 1`; `E H₁(ℓ) = 2/8 + 3/4 = 1 = h(ℓ)`; path gives 0 at `a=0`, `e^{−2}` at `a=1` | holds | none |
| 1.3 `D_∞ = d e^a H_∞(a)` | squeeze with `R(y) ∈ (1/d ± δ)y` | `e^a H_n(a)` between `(1/d ∓ δ)(D_n + aW_n)`; `W_n → 0`; limit `D_∞/d` | holds; matches Biggins–Kyprianou §11.1 | none |
| 2.1 law `Q_a` on pairs | one-step kernel mass; twins from `0` and `ℓ` | mass `E_μ R(x+X)/R(x) = 1`; from 0 up with probability 1; from `ℓ` down with `(1/2)·R(0)/R(ℓ) = 1/4` | holds; negative endpoints get weight 0 since `R = 0` there | none |
| 2.2 densities `H_n(a)/h(a)` and `e^a U_n(a)` | fixed address; total mass | `e^{−V(u)}R(y_u)/R(a) = h(y_u)/h(a)`; sum `H_n/h(a)`; second mass `e^a E U_n = q_n(a)`; `n=1, a=0`: 1/2 | holds | C01 (scope wording only) |
| 2.3 family density `T_x/h(x)`, conditional means | `E_L T_x`; `n = 1`; twins at `x = ℓ` | `E_L T_x = e^{−x}E_μR(x+X) = h(x)`; `n=1`: `h(S₁) + Σ_{i≠I₀} h(a+X_i) = T_a(F₀)`; `T_ℓ ∈ {2, 3/2}`, mean 1 | holds; Check true | none |
| 3.1 capped family cost summable, `→ 0` as `a → ∞` | bounds on `T_x`; `∫ x f(x) dx` split at `4 log⁺A`; cases `Z ≤ Y²`, `Z > Y²` | `T_x/h ≤ C(Y+Z/(1+x))`, `T_x ≤ Ce^{−x/2}A`; integral `≤ C·E[Y(1+(log⁺A)²)+Z(1+log⁺A)]`; `A ≤ 2max(1,Y)²` or `A ≤ 2Z` | holds under (L) | none |
| 3.2 large families when (L) fails | lower bounds; Tonelli integrals; error term | `T_x/h ≥ c(Y−Y₋+Z/(1+x))`; `∫x·1{Y≥Kbe^x}dx = ½(log⁺(Y/Kb))²`; `∫₀^r x/(1+x) = r−log(1+r)`; error `∫xμ(X<−x/2)dx = 2E[(X⁻)²]` | holds | none |
| 3.3 `H_n(a)` uniformly integrable iff (L) | both directions | (L): conditional means `≤ sup h + ΣT_{S_j}(F_j) < ∞`; not (L): `H_{j+1}(a) ≥ T_{S_j}(F_j)`, limsup ∞, density dichotomy gives `H_∞ = 0`, `E H_n = h(a) > 0` | holds | none |
| 3.4 smoothing, Chen's criterion, zero event | means; twins | `E Σ_i h(a+X_i) = h(a)`; `E[e^aH_∞(a)] = R(a) ↑ ∞`; twins: `f(s) = 3/8 + 5s²/8`, fixed points 3/5 and 1, so `q = 3/5` | holds; matches Chen Theorem 1.1 | none |
| 4.1 change of horizon | second moment of the density; `n = 0`; twins `n = 1, a = 0` | `R(a)q_n^{−2}∫K_n(a,dy)/R(y)`; below `√n`: `O(n^{−1})`; above: `q_n/(c√n)`; `n=0`: 1; twins: `4·1/4 = 1` | bounded in `n`; holds | none |
| 4.2 first moment and tail first moment | `n = 0`; limit of the capped functional | `e^{−a} ≤ C h(a)`; `√n e^{−a}q_n → θh(a)`; limit `min(1,(C/ε)ΣT_j) ≤ C′Σ min(1,e^{−S_j/4}A(F_j))` | holds; agrees with Boutaud–Maillard Propositions 3.1–3.2 | none |
| 4.3 `J_n(a) → θH_∞(a)` in L¹ | variance part; tail part | second moment `≤ ε·C h(y_u)`; centred sum `≤ √(Cεh(a))`; tails `≤ h(a)E_{Q_a} r_ε(S_k) → 0` | holds | none |
| 4.4 Seneta–Heyde limit | constants; twins; fair signs | `e^aθH_∞(a) = θD_∞/d = c_σD_∞`; twins: `θ = √(2/π)`, `c_σ = √(2/π)/ℓ`; `q_n(0) ∼ √(2/(πn))` | holds; matches Aïdékon–Shi Theorem 1.1 | none |
| Worked example | all values | mean count 5/4; weights 1/2 + 1/2; `σ² = ℓ²`, `d = ℓ`, `R(x) = 1+⌊x/ℓ⌋`; `U₁(0) = 1`, `H₁(0) = 2` | every value correct | none |
| Lean `Boundary`, `normalize_boundary` | binders; `W` equality for every `ω` | `1 < mean ∧ m 1 = 1 ∧ CenteredFiniteVariance`; presence unchanged; `e^{−(t·pos+nψ)} = e^{−t·pos}/m^n` | agrees with §1.1 | none |
| Lean `chen`, `smoothing`, `seneta_heyde`, `derivative_convergence` | hypotheses against README | `smoothing`, `derivative_convergence` need (B) only; `chen` three clauses; `seneta_heyde` needs (L), both laws | agree with §§1.3, 3.4, 4.4 | none |
| Lean `spine_means` (pointwise in the pairs) | sibling below the barrier; `n − j − 1` | `h(y) = 0` and empty alive set for `y < 0`; `j < n` so subtraction exact | agrees with §2.3 | none |

Citations of other roadmaps in the needs lines:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | BranchingRandomWalks §§1.1–1.2 | yes | yes | field, positions, filtration |
| 1.1 | BranchingRandomWalks §§2.1–2.3 | yes | yes | tilt, many-to-one, attained minimum |
| 1.1 | BranchingRandomWalks §3.1 | yes | yes | additive martingale and its limit |
| 1.1 | BranchingRandomWalks §§4.1–4.2 | yes | yes | signed moment `ψ′`; limit zero when the test fails |
| 1.1 | RandomWalksConditionedToStayPositive §1.1 | yes | yes | hypothesis (F) |
| 1.2 | BranchingRandomWalks §1.2, §2.2 | yes | yes | branching at a generation; path many-to-one |
| 1.2 | RandomWalksConditionedToStayPositive §1.1, §1.3, §2.1 | yes | yes | killed kernels, `R`, harmonicity for `x ≥ 0` |
| 1.3 | RandomWalksConditionedToStayPositive §1.3 | yes | yes | `R(x)/x → 1/m` |
| 2.1 | BranchingRandomWalks §3.3 | yes | yes | pair law `r_i(f)L(df)` |
| 2.1 | RandomWalksConditionedToStayPositive §§2.1–2.2 | yes | yes | Doob kernel and prefix law, closed case |
| 2.2 | BranchingRandomWalks §3.4 | yes | yes | fixed-address identity on the whole past |
| 2.3 | BranchingRandomWalks §1.2, §§3.3–3.4 | yes | yes | independent subfields off the spine |
| 3.1 | RandomWalksConditionedToStayPositive §1.3 | yes | yes | `c(1+x) ≤ R ≤ C(1+x)` |
| 3.1 | RandomWalksConditionedToStayPositive §4.5 | yes | yes | finite expectation and decay at large starts; added by this pull request |
| 3.2 | RandomWalksConditionedToStayPositive §1.3, §4.5 | yes | yes | divergence direction at every start |
| 3.3 | BranchingRandomWalks §1.2 | yes | yes | filtration generates the field σ-algebra |
| 3.3 | KestenStigumAndCriticalBranching §1.2 | yes | yes | finite `μ`, probability `ν`, extended densities; `X = ∞` `μ`-a.e. iff `∫X dν = 0` |
| 3.4 | BranchingRandomWalks §§1.1–1.2, §1.4 | yes | yes | fixed point below one, events containing extinction |
| 3.4 | RandomWalksConditionedToStayPositive §1.3, §2.1 | yes | yes | monotone `R`, harmonicity |
| 4.1 | RandomWalksConditionedToStayPositive §1.1, §1.3, §3.1 | yes | yes | `q_n > 0`, survival equivalent and bound |
| 4.1 | RandomWalksConditionedToStayPositive §4.1 | yes | yes | `K_n(x,[r,r+1]) ≤ C w(x)w(r)n^{−3/2}`, `w(t) ≤ 1+t` |
| 4.2 | RandomWalksConditionedToStayPositive §1.3, §3.1 | yes | yes | as above |
| 4.2 | RandomWalksConditionedToStayPositive §4.6 | yes | yes | escape above `a log n`, uniform over `n/2 < k ≤ n`; added by this pull request |
| 4.3 | BranchingRandomWalks §1.2 | yes | yes | branching at `G_k` |
| 4.3 | RandomWalksConditionedToStayPositive §4.6 | yes | yes | `S_k → ∞` under the Doob law |
| 4.4 | BranchingRandomWalks §1.4 | yes | yes | positive survival probability |

- Source locators checked against the text: 20 in-text locators in 5 sources (BK 5, C 4, A 1, AS 1, BM 9), all found and supporting the statements; AS Theorem 1.1 is on printed p. 4.
- Library declarations opened at the pin: `ProbabilityTheory.Kernel.trajMeasure` (Mathlib/Probability/Kernel/IonescuTulcea/Traj.lean), `MeasureTheory.ae_mem_limsup_atTop_iff` (Mathlib/Probability/Martingale/BorelCantelli.lean), `MeasureTheory.TendstoInMeasure` (Mathlib/MeasureTheory/Function/ConvergenceInMeasure.lean), `TauCeti.Probability.markovChainLaw` (TauCeti/Probability/Process/MarkovChain.lean). Neither library has the derivative martingale or a killed branching sum.
- Cross-roadmap citations resolved: 26 rows above, all on main or in this pull request's own supplier folder; none found missing.
- Dependency check: `depcheck: 37 roadmaps, 142 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates with 23 `declaration uses sorry` warnings and no other message; no `set_option`, no sorried data. `#check @name` was run for 36 declarations in one probe file and each type compared with the README: no binder is lost (the definitions that omit `L` do not depend on it).
- Padding: decided by reading; each of the 23 sorried theorems is an integral identity or an almost sure statement about `fieldLaw L`, none closes by unfolding or by one library lemma.
- Downstream use: Chen's criterion (summary and §3.4), 6 clauses: family law on optional slots → BranchingRandomWalks §1.1 (`Family`, `fieldLaw`); (B) → §1.1 (`Boundary`); `D_∞` → §1.3 (`derivativeLimit`); `Y`, `Z`, (L) → §3.1 (`LogMoments`); positivity iff (L), infinite mean → §3.4 (`chen`); zero event is extinction → BranchingRandomWalks §1.4 (`Extinct`).
- Downstream use: Seneta–Heyde limit (summary and §4.4), 5 clauses: `W_n` → BranchingRandomWalks §3.1 (`W`); `c_σ` → §4.4 (`constantSH`, supplier `sigma`); (B), (L) → as above; convergence in probability → Mathlib `TendstoInMeasure`; conditioning on survival → Mathlib `ProbabilityTheory.cond`. Downstream use: smoothing identity (§3.4), 3 clauses: `D_∞` → §1.3; child weights → BranchingRandomWalks §3.2 (`r`); subtree fields → BranchingRandomWalks §1.1 (`subtree`). The elaborated file is the witness for all three.

Overlap check: read BranchingRandomWalkStoppingLines (#6629), RandomRecursiveTreesAndPreferentialAttachment, GrowthFragmentations, LocalWeakConvergenceOfGraphs, SelfSimilarFragmentations, BranchingRandomWalks, GrowthFragmentationSpinesAndIntrinsicArea; one shared object, the marked law at a lower barrier with a harmonic weight: the general path-weight law is BranchingRandomWalkStoppingLines §§2.1, 4.2, the pair-sequence law `Q_a` and its insertion are this roadmap's §§2.1–2.2, and they coincide on fields and slots for `h = R` (C01). BranchingRandomWalks excludes derivative martingales and barrier estimates from its scope; nothing else shared.

Source independence: 9 passages compared with 5 sources, none shared; largest share BM, 9 of 20 locators; contents compared with BM (§§2–5 and Appendix A against Layer 4, which opens with BM Lemma 5.1, then Propositions 3.1–3.2, then a variance argument BM does not use): independent.

Research link: The headline targets are Biggins–Kyprianou (2004) Theorem 5.1, Chen (2014, arXiv v1) Theorem 1.1 and the Seneta–Heyde norming of Aïdékon–Shi (2011, arXiv v4) Theorem 1.1, in the form of Boutaud–Maillard (2019); read in those texts and cited in the README's references.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- **Scope of two open proposals.** Pull requests #6628 and #6629 (same author) each construct the marked law at a lower barrier, by different routes (§§2.1–2.2 here; BranchingRandomWalkStoppingLines §§2.1, 4.2). Neither cites the other; the merge order between them is yours to set.
- **Carriers.** `TauCetiRoadmap/CriticalBranchingRandomWalks/Suggested.lean` lines 3–4 import two roadmap modules, so its headlines are stated on roadmap prototypes and not on pinned library declarations.
