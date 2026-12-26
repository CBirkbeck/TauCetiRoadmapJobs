# Review of IdentifiabilityOfFiniteMixtures (pull request #4769 at e6352d1)

**Verdict:** accepted

**Summary.** Accepted: no finding. All nine statements, their routes and every Check were recomputed, with the degenerate cases (empty and non-injective families, `k = 0`, `n = 0`, variance `0`, a non-probability family, empty parameter sets), and every cited library declaration exists at the pins with the hypotheses the routes use; `Suggested.lean` elaborates with `sorry` as its only warning and none of its nine theorems closes with one tactic. There are two small corrections and two format notes, none blocking. For a human: the survey that carries seven of the eight in-text source locators, and the three primary papers, could not be read here, so those locators and the wording against that survey are unchecked.

## C01 — The neighbour `KMeansAndHierarchicalClustering` named in Scope is neither on main nor among the open roadmaps

A reader who looks for the roadmap that "leaves Gaussian-mixture identifiability out of its scope" (Scope and ownership, Neighbours, line 455) finds no folder of that name on main and none at the head of an open roadmap pull request; the only other mentions are another open roadmap's links to a proposal. The sentence therefore says something about a text that cannot be opened. Drop the sentence, or say that no roadmap on main treats Gaussian-mixture identifiability, which is what the search shows (StandardDistributions describes mixtures as `Measure.bind` only; ConjugatePriorsAndPosteriorUpdates and AgeingClassesAndCoherentSystems state closure and conjugacy results, no uniqueness of the mixing weights).

## C02 — Sections 5.1 and 5.2 give no source for their statements

Both routes say "Proved here" and nothing else, so a reader cannot tell that the two results are classical, and the two targets are the only ones without a locator. For 5.1 a source the README already cites has the statement for mixing laws: Ye and Bickel, Appendix A, say that arbitrary mixtures of Poisson laws are identifiable (as a consequence of a criterion for infinitely divisible power-series families) and point to Teicher (1961) for arbitrary mixtures (YeBickel2021 lines 1522–1528). Adding "(Ye and Bickel, Appendix A, for probability mixing laws; the extension to finite mixing measures is proved here)" to 5.1 would do. For 5.2 I found no statement in the three readable sources; a reference for scale mixtures of normal laws with a locator, if the author has one at hand, would complete it.

## N01 — `StdSimplex` in Conventions does not resolve as written

In Conventions (line 40), `StdSimplex ℝ≥0 Θ` is Mathlib's structure from `Mathlib/Geometry/Convex/ConvexSpace/Defs.lean`; with the `open` lines of `Suggested.lean` the bare name is unknown (Tau Ceti's file reaches it through `open Convexity`). Writing the qualified name would let a reader find it.

## N02 — Several reference entries are cited by no section, and one of them would serve 1.1

Definition 2.8 and Corollary 2.14 of the survey, Green §3.1 and Holzmann–Munk–Gneiting §2.2 and §4 appear only in References. The opening of §2 of Holzmann–Munk–Gneiting states the Yakowitz–Spragins equivalence (HolzmannMunkGneiting2006 lines 115–117) and could be cited at 1.1 beside the survey; Green §3.1 states that normal and gamma finite mixtures are identifiable and binomial ones are not (Green2017 lines 389–390) and could be cited at Layer 3.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 Yakowitz–Spragins | `Θ = ∅`; `F θ = F θ'`; `δ₀, 2δ₀`; uniform laws | both sides true; both false; mixture mass `1 + w 1` fixes `w` though `2F0 − F1 = 0`; `2U[0,2]` and `U[0,1]+U[1,2]` both Lebesgue on `[0,2]` | true; probability hypothesis needed for (⇒) only | none |
| 1.1 definitions | `IsMixingWeights 0`; `k = 0`; "all `k`" versus unbounded | sum `0 ≠ 1`; `IdentifiableUpTo F 0` vacuous; equivalent since supports are finite | intended objects | none |
| 2.1 dominance | `c = 0`; `φ θ₀ = 0`; Exp(1), Exp(3) | intersection is `univ`, conclusion trivial; ratio `x/0 = 0` yet `c = single θ₀ 1` is a relation; `3(1−t)/(3−t) → 0` at `1⁻` | true; non-vanishing needed | none |
| 2.2 Teicher | `F θ = F θ'`; `F θ = 0`; `Θ = ∅`; weights not of mass one | ratio `1`, excluded; transform `0`, excluded by non-vanishing; vacuous; route never uses the normalisation | true for finite measures | none |
| Layer 2 Examples | `½Exp(1)+½Exp(3)` at `t = ½` | `½·2 + ½·(3/2.5) = 1 + 3/5 = 8/5` | agrees | none |
| 3.1 gamma | `r < r'`; `r = r'`, `a > a'`; order `(r, −a)` | numerator `→ (1 − r/r')^(−a')` finite, denominator `→ ∞`; ratio `(1 − t/r)^(a − a') → 0`; `Iio r` monotone in the order | true | none |
| 3.2 normal | `v' < v`; `v' = v`, `m' < m`; `δ₀` versus `N(0,1)` | exponent `t²((v'−v)/2 + (m'−m)/t) → −∞`; exponent `t(m'−m) → −∞`; ratio `exp(−t²/2) → 0` with `N(0,1) < δ₀` | true, `v = 0` included | none |
| 4.1 binomial threshold | `k = 0`; `(n,k) = (0,1), (1,1), (1,2), (2,2), (3,2)` | vacuous, `0 ≤ n+1`; `Bin(0,p) = δ₀` and `2 > 1`; mass `p` at `1` and `2 ≤ 2`; Bernoulli(½) twice; both `(1/3,1/3,1/3)`; `(5/18,1/6,1/3,2/9)` versus `(2/9,1/3,1/6,5/18)` | both directions agree with `2k ≤ n+1` | none |
| 4.1 construction (b) | nodes `0,1/3,2/3,1` | `v = (−9/2, 27/2, −27/2, 9/2)`, `b = 18`, weights `¼δ₀+¾δ_{2/3}` and `¾δ_{1/3}+¼δ₁`; positives occupy `⌈(n+2)/2⌉ ≤ k` iff `n+2 ≤ 2k` | as stated | none |
| 4.1 fact (a) | `n = 2, r = 1, p` | `2p(1−p) + 2p² = 2p = C(2,1)p` | holds | none |
| 5.1 mixed Poisson | `ρ = 2δ₁`; `ρ = 0`; integrability | mass `2e⁻¹` at `0`; zero law; `∫ e^{x/2}e^{−x} dρ ≤ ρ(univ)` | true for finite `ρ` | none |
| 5.2 variance mixtures | `ρ = δ₀`, `δ₁`; `u = t²/2` | `exp(itm)` versus `exp(itm − t²/2)`, differ for `t ≠ 0`; every `u ≥ 0` attained at `t = √(2u)` | true | none |
| 6.1 product theorem | `Θ = ∅`; rectangles `A ×ˢ B`; non-normalised weights | product side vacuous while `G` arbitrary; value `∑ c_A(θ')·G θ' B`; reduction by total mass, zero mass gives zero weights | true; nonempty needed for (⇒) | none |
| Layer 4 Examples | fixed `n`, `k > (n+1)/2` | `FiniteMixtureIdentifiable` is "for all `k`", fails at such `k` | true | none |
| Layer 5 Examples | `ρ = ∑ w r·δ_r` | bind is `∑ w r·poissonMeasure r`; distinct `δ_r` determine `w` | true | none |

- Source locators checked against the text: 1 of 8 in-text (Ye and Bickel, Appendix A: YeBickel2021 lines 1539–1541, "size at least `2K − 1`", necessary and sufficient); 7 into the survey not readable.
- Library declarations opened at the pins: 41 of Mathlib and 10 of Tau Ceti, all present with the hypotheses used (among them `Lagrange.coeff_eq_sum`, `MeasureTheory.Measure.add_left_inj`, `TauCeti.Measure.ext_of_forall_integral_exp_neg_mul_eq`, `MeasureTheory.Measure.charFun_bind`).
- Cross-roadmap citations resolved: 4 named neighbours; HankelFormsAndRealMomentProblems 2.1, StandardDistributions and HiddenMarkovIdentifiabilityAndGrowthTransforms as described; one not found (C01). No supplier citation.
- Automatic checks: all passed. Dependency check: `depcheck: 156 roadmaps, 808 edges, 0 problem(s)`. The section check is unavailable in this checkout.
- Elaboration: `Suggested.lean` elaborates, nine `sorry` warnings and nothing else. Elaborated signatures of the 13 declarations compared with the README statements: equal generality, no lost binder.
- One-tactic probe (`simp`, `rfl`, `infer_instance`, `tauto`, `simp` with the four definitions unfolded) on a scratch copy: all nine theorems stay open.
- Duplication: no identifiability or mixing-measure uniqueness statement for these families in pinned Mathlib or Tau Ceti (only `TauCeti.MeasureTheory.Measure.ext_of_bind_infinitePi_eq`, as the README says); none on main or at the open heads.
- Filed text: none found.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| none | no `*Needs:*` line cites another roadmap | n/a | n/a | suppliers are Mathlib and Tau Ceti only |

Overlap check: read StandardDistributions, ConjugatePriorsAndPosteriorUpdates, AgeingClassesAndCoherentSystems, RandomTelegraphProcess, CharacterizationsOfTheNormalLaw, HankelFormsAndRealMomentProblems, HiddenMarkovIdentifiabilityAndGrowthTransforms; nothing shared.

Downstream use: 1.1 (headline of the Summary), 4 clauses: family of probability measures → Mathlib `IsProbabilityMeasure`; mixture and mixing weights → 1.1 definitions; identifiability → 1.1 definition; linear independence on measurable sets → Mathlib `LinearIndependent`, `Measure.real`.
Downstream use: 4.1, 3 clauses: `Bin(n, p)`, `p ∈ [0,1]` → Mathlib `ProbabilityTheory.binomial`, `unitInterval`; at most `k` components → `IdentifiableUpTo`; threshold → `2 * k ≤ n + 1` in ℕ, no subtraction.
Downstream use: 6.1, 3 clauses: product family → Mathlib `Measure.prod`; nonempty parameter sets → `Nonempty`; identifiability of each side → 1.1 definition. The README names no downstream consumer; its own headlines are the results.

Source independence: 6 passages compared with 3 sources (YeBickel2021, Green2017, HolzmannMunkGneiting2006), none shared; largest share the Setiawaty survey, 7 of 8 in-text locators; its text and contents could not be read; by number, Layers 1, 2, 3, 6 ↔ 2.16, 2.11, 2.13/2.12, 2.19–2.20, not in the survey's order, Layers 4, 5 no counterpart.
Research link: Teicher (1963) and Yakowitz–Spragins (1968) are the base of Holzmann, Munk and Gneiting (2006) on elliptical mixtures and of Ye and Bickel (2021) on binomial mixtures; rests on those two texts (§1–2 and Appendix A).
Scope: mainstream mathematics — Teicher, Ann. Math. Statist. 34 (1963) and 38 (1967), Yakowitz–Spragins, Ann. Math. Statist. 39 (1968): DOIs resolve to Project Euclid, data as printed in Green and in Holzmann–Munk–Gneiting, Scand. J. Statist. 2006 (read); statistics with theorems; author matches no source.

## Filed text

Filed text: none found.

## Not verifiable

- Setiawaty, Theorems 2.11, 2.16, 2.19, 2.20 and Lemmas 2.12, 2.13 (the locators of 1.1, 2.1, 2.2, 3.1, 3.2, 6.1): the sources service refuses the journal's host as unclassified, and no other legal copy was found.
- Teicher (1963), Teicher (1967), Yakowitz–Spragins (1968), Teicher (1961): the DOI landing pages on Project Euclid gave no PDF link through the sources service.
- 5.1 and 5.2 carry no locator, so nothing was checked against a source for 5.2; for 5.1 see C02.
- The outside formalisations named under "Prior formalization": one file opened (the PaperLib file of Gaussian identifiability; its four declarations exist as described and differ in name and statement from this roadmap's); the other three files were not opened.
- The section check: unavailable in this checkout.

## Source issues

- none

## For the human reviewers

- Not tested: the Setiawaty survey (JMA, IPB, 2004) carries 7 of the 8 in-text locators and could not be read; neither its wording nor its contents was compared with the README.
- Licence: the README states that 1.1 (one direction), 3.2 and 5.1 are already proved in google-deepmind Lean repositories; the one file opened shows different names and statements and no licence header in the file.
