# Review of RenyiDivergenceAndPrivacy (pull request #9236 at e237581)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 441 changed lines since `ef0d3d9`. Accepted: no finding. Every statement the change extends to the orders `0` and `1` (the definition, positivity, the singularity criterion, the Gaussian formula, monotonicity, data processing, products, the chain bound, the privacy definition) was recomputed on two-point and Dirac instances with the `ℝ≥0∞` conventions of the Lean definition, the new locators were read in van Erven–Harremoës, and the eleven units recorded as editorial were compared with `main`. There are four small corrections and three format notes, none blocking; two facts are left to the human reviewers.

## C01 — `renyiDiv_one` and `renyiDiv_zero` hold by unfolding the definition

As targets they ask an implementer for nothing: for probability measures the normalizations are `1⁻¹ • P` and `1⁻¹ • Q`, and on a copy of `TauCetiRoadmap/RenyiDivergenceAndPrivacy/Suggested.lean` both theorems (lines 53 and 58) close with the single tactic `simp [renyiDiv]`. `renyiDiv_smul_smul` does not close that way and is a real target.

If the two are kept as sanity checks that the definition has the intended values at the extended orders, would you say so in their docstrings? Otherwise the *Values* bullet of 1.2 already carries them as prose.

## C02 — The locator of the singularity criterion in 1.3 still restricts Theorem 24 to `α ∈ (0, 1)`

`renyiDiv_eq_top_iff_mutuallySingular` is now stated for `0 ≤ α < 1`, but its citation (README line 195) reads "the equivalence of (i) and (iii) for `α ∈ (0, 1)`", so a reader takes the order `0` to be an extension beyond the source. Theorem 24 of van Erven–Harremoës (p. 15) has (iii) "for some `α ∈ [0, 1)`", and its proof treats `D_0 = ∞` first. Change the parenthesis to "for `α ∈ [0, 1)`".

## C03 — Untouched text: Scope and ownership says StatisticalLearningTheory is "an open roadmap, not on main"

README line 561. StatisticalLearningTheory is on `main` (its Layer 7 and its list of refinements of privacy are in `TauCetiRoadmap/StatisticalLearningTheory/README.md`). "StatisticalLearningTheory, Layer 7, defines …" says the same without a status. For a separate pull request.

## C04 — Untouched text: four points of the earlier review of this roadmap still stand in 4.1, 4.3, 4.4 and the References

They are not affected by this change and are for a separate pull request. (a) 4.3 and 4.4 take `1 < α` although their routes are 3.3 and 3.2 with 1.4, which this change now states for every `α ≥ 0`; either weaken them or say that the restriction follows Mironov's definition. (b) The `k`-fold sentence of 4.3 omits the countability hypothesis each induction step needs. (c) The References place the Laplace–Gaussian example in 2.2; it is the fourth Check of 2.1. (d) `hA : MeasurableSet A` in `measureReal_le_of_renyiDiv_le` is not needed, and the Summary already says "every event".

## N01 — The new steps at the orders `0` and `1` use declarations that the *Needs:* lines and the supplier contracts do not name

All exist at the pins: `Real.klDiv_gaussianReal` (`TauCeti/InformationTheory/KullbackLeibler/Gaussian.lean`) for the order `1` of 1.4; `ENNReal.lintegral_mul_le_Lp_mul_Lq` for the Hölder step of 2.2; `InformationTheory.klDiv_comp_right_le` for 3.1 (named in the route only); `InformationTheory.klDiv_compProd_eq_add` or `TauCeti.klDiv_compProd_eq_add_lintegral` for the order `1` of 3.3. The supplier contracts lack `InformationTheory.klDiv_eq_zero_iff`, `ENNReal.log` and `TauCeti.klDiv_prod_prod_eq_add`, and "From Tau Ceti" still says the Rényi-entropy file is the only one used.

## N02 — The paragraph of 1.2 on Tau Ceti's `renyiDiv` is conditional where the pin settles it

"If Tau Ceti's `renyiDiv` is this bare formula" (README line 138): at the pin it is, `TauCeti.renyiDiv` in `TauCeti/InformationTheory/RenyiDivergence/Basic.lean`. Stating that as a fact at the pin, with the file, would read better than the conditional.

## N03 — 3.1 could cite Theorem 9 of van Erven–Harremoës for the extended orders

The citation of 3.1 says Theorem 1 is "for sub-σ-algebras and simple orders", which is right; Theorem 9 (p. 8) is the source's statement for every order in `[0, ∞]`, the generality 3.1 now has.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.2 `renyiDiv` at orders `0`, `1` | `Ber(1/2)`, `Ber(1/4)`; `Q(·∣A)` of `(0.2, 0.3, 0.5)`; `0`, `0` | `D_0 = 0`, `D_1 = 0.143841`; `log 2 = 0.693147` at both orders; `renyiDiv 0 0 0 = ∞` (junk, closes by `simp`) | as README | none |
| 1.2 `renyiDiv_one`, `renyiDiv_zero` | one-tactic probe | both close with `simp [renyiDiv]` | hold by unfolding | C01 |
| 1.2 `renyiDiv_smul_smul` | `P = 2 • δ₀`, `Q = δ₀`; `P` or `Q` zero or infinite; `P` with no Lebesgue decomposition | `0` at every order, `klDiv P Q = 2 log 2 − 1 = 0.386294`; normalizations of `c • P`, `P` coincide exactly; positivity sets agree `Q`-a.e. for finite `Q`, `Q' = 0` otherwise | holds for all measures; not closed by `simp` | none |
| 1.3 `renyiDiv_eq_zero_iff` | `α = 1`; `α = 0` on `Ber(1/2)`, `Ber(1/4)`; `α = 0` on `δ₀`, `Ber(1/2)` | `klDiv = 0 ↔ P = Q` (Mathlib); `D_0 = 0` with `P ≠ Q`, `Q ≪ P`; `D_0 = log 2`, `Q` not `≪ P` | holds; `0 < α` needed; order-`0` sentence true | none |
| 1.3 `renyiDiv_eq_top_iff_mutuallySingular` | `α = 0`: `δ₀`, `δ₁`; `Ber(1/2)`, `δ₀`; `α = 1`: `Ber(1/2)`, `δ₀` | `−log 0 = ∞`, singular; `D_0 = 0`, `D_{1/2} = 0.693147`, not singular; `D_1 = ∞`, not singular | holds on `[0, 1)`; fails at `1` as the Check says | C02 |
| 1.4 `renyiDiv_gaussianReal` | `α = 0`; `α = 1` with `N(0,1)`, `N(1,1)`; `v = 0` | `−log 1 = 0 = ofReal 0`; `1/2 = klDiv` (`Real.klDiv_gaussianReal`); `∞` against `0` | holds for `α ≥ 0`; `v ≠ 0` needed | N01 |
| 2.1 limits | definition near `1` | for probability measures and `α ∉ {0, 1}` the new definition is the old one; limit `klDiv P Q = renyiDiv 1 P Q` | unchanged statement | none |
| 2.2 `renyiDiv_le_renyiDiv_of_le` | `Ber(1/2)`, `Ber(1/4)`; `Ber(1/2)`, `δ₀`; `δ₀`, `Ber(1/2)` | `0 ≤ 0.069336 ≤ 0.143841 ≤ 0.287682`; `0 ≤ 0.693147 ≤ ∞`, Hölder `0.7071 ≤ 1`; `0.693147` at `0`, `1/2`, `1` | holds on `[0, ∞)` | N01 |
| 3.1 `renyiDiv_comp_le` | merging kernel on `δ₀`, `Ber(1/2)` at `0` and `1`; identity | `0 ≤ 0.693147` twice; equality | holds; Markov used in `κ x B ≤ 1` | N03 |
| 3.2 `renyiDiv_prod` | `(δ₀, Ber(1/2))` squared at `0` and `1`; `(δ₀, δ₁)` factor | `−log(1/4) = 1.386294 = 2 · 0.693147`; `∞ = ∞ + x` | holds | none |
| 3.3 `renyiDiv_compProd_le` | `μ = ν` uniform on two points, `κ 0 = η 0`, `κ 1 = δ₀`, `η 1 = Ber(1/2)` | order `0`: joint `−log(3/4) = 0.287682 ≤ 0 + 0.693147`; order `1`: `0.346574 ≤ 0.693147` | holds | N01 |
| 4.2 `IsRenyiDP` | constant mechanism; `M D = δ_D` on `Bool`, order `0` | `0 ≤ 0`; `−log δ₁(p > 0) = ∞` | Checks true at every order `≥ 0` | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| — | none | — | — | no `*Needs:*` clause of a changed section cites another roadmap |

- Source locators checked against the text: 12 of van Erven–Harremoës, arXiv:1206.2459v2 (Definition 1 and the extended orders, Definition 2, (10), Example 1, Theorems 1, 3 with its proof, 4, 5, 8, 9, 24, 28 with (42)); Mironov, arXiv:1702.07476v3: Definition 4, Propositions 1, 3, 7, 10, Corollary 3 found at the cited pages. All agree.
- Library declarations opened at the pin: `TauCeti.renyiDiv` (bare formula) and `TauCeti.hellingerIntegral`; `InformationTheory.klDiv_eq_zero_iff`, `klDiv_comp_right_le`, `klDiv_compProd_eq_add`; `TauCeti.klDiv_prod_prod_eq_add`, `TauCeti.klDiv_compProd_eq_add_lintegral`, `Real.klDiv_gaussianReal`; `ENNReal.log`, `EReal.toENNReal`. Each exists with hypotheses covering the use.
- Cross-roadmap citations resolved: FDivergencesAndStatisticalInformation (same pull request): its section *Implementation provenance: Statlib* exists, and its Scope and "From RenyiDivergenceAndPrivacy" agree with what this README says each owns. HypothesisTestingExponents cites §§1.1–3.2 here as their owner; no id changes.
- Record against `main`: 4 layers and 13 sections kept under their ids and subjects; no item removed. Fingerprint record: 8 strengthened, 11 editorial; each editorial unit (the four layer openings, 1.1, the remark of 1.2, 2.1 and its route, 4.1, 4.3, 4.4) read on both sides, statements unchanged for probability measures.
- Dependency check: `depcheck: 163 roadmaps, 866 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against ef0d3d9e98b3`. Automatic checks: all passed.
- Elaboration of `Suggested.lean`: 15 `sorry` warnings and nothing else. Elaborated types of the 18 declarations compared with the README: no binder lost, generality agrees. One-tactic probe on the three added theorems: two close (C01), one does not.
- Headline theorems of the README, all stated: positivity, singularity criterion, Gaussian formula, two limits, monotonicity, data processing, additivity, chain bound, conversion, adaptive composition, Gaussian mechanism. Downstream use: the right limit at order `0` in FDivergencesAndStatisticalInformation 5.3, 3 clauses: `renyiDiv 0` → 1.2; finite measures → normalization in 1.2; monotone limit → 2.2.
- Filed text: none found.

Overlap check: read HypothesisTestingExponents, FDivergencesAndStatisticalInformation, RefinedMinimaxLowerBounds, EValues, ImportanceSamplingAndVarianceReduction, StatisticalLearningTheory, MathematicalStatisticsNonparametric; nothing shared. The Hellinger integral and `renyiDiv` are owned here and cited by the others; the limit at order `0`, the variational formula, the exact chain rule and countable products are owned by FDivergencesAndStatisticalInformation and not stated here.

Source independence: 12 passages compared with 1 source, changed passages only (the definition and API of 1.2, the routes of 1.3, 2.2, 3.1, 3.2, 3.3 at the orders `0` and `1`), none shared beyond formulas; largest share van Erven–Harremoës; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: The extended orders `0` and `1` are those of van Erven and Harremoës (2014), Theorems 3–5, 8, 9, 24 and 28; Layer 4 is Mironov (2017). FDivergencesAndStatisticalInformation and HypothesisTestingExponents build on the definition; rests on the README's references and the two texts read.

Scope: mainstream mathematics — the added orders are stated in van Erven–Harremoës, IEEE Transactions on Information Theory 60 (2014), DOI 10.1109/TIT.2014.2320500 on the arXiv record; Layer 4, unchanged, in Mironov, Proc. IEEE CSF 2017, pp. 263–275 (arXiv journal reference). Statlib, co-authored by the pull request's author, is cited for implementation only.

## Filed text

Filed text: none found.

## Not verifiable

- That Statlib's `renyiDiv` has the same values as the definition of 1.2 at the simple orders for measures of mass other than `1`: its formula there is written with a Hellinger divergence of that repository, which was not unfolded.

## Source issues

- none

## For the human reviewers

- **Licence.** README 1.2 (lines 141–143) says the definition may be copied from Statlib (github.com/stat-lib/statlib, `Statlib/Divergence/Renyi/Basic.lean`, Apache 2.0, authors Rémy Degenne and Lorenzo Luccioli); the order `0` and `1` branches of `renyiDiv` in `Suggested.lean` have that file's shape.
- **Change to the library.** README 1.2 (lines 138–140) asks that the existing `TauCeti.renyiDiv` be redefined (normalized arguments, orders `0` and `1`) and its lemmas restated; eight sections are recorded as strengthened.
