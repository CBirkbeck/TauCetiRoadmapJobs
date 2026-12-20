# Review of LabelledPosetsAndRankSelection (pull request #6060 at 4610b53)
**Verdict:** needs changes

**Summary.** Changes are needed, for two reasons. This roadmap and GradedPosetsAndGeometricLattices each name the other as a supplier, so no merge order can place them; and the binomial formula for the order polynomial in §2.2, with the cone bound of §1.2 it rests on, fails for the empty poset at `m = 0`, against the README's own Check. Every other statement was recomputed and holds, and the Lean file elaborates with `sorry` as its only warning. There are two small corrections and four format notes, none blocking; one licence question is left for the human reviewers.

## R01 (P2) — This roadmap and GradedPosetsAndGeometricLattices cite each other as suppliers, so neither can be placed before the other

A roadmap has one direction of supply, and the merge order is built from the needs lines at the level of roadmaps. Here §§2.4, 3.1, 3.2 and 3.3 need GradedPosetsAndGeometricLattices §§1.1 and 1.4 (lines 339, 388, 417, 447, and the contract at line 537), while, at this head, `TauCetiRoadmap/GradedPosetsAndGeometricLattices/README.md` §3.2 has the needs line "§§1.1, 1.4; EulerianPosetsAndCdIndex §1.1; LabelledPosetsAndRankSelection §1.1" (line 548) and a contract `### From TauCetiRoadmap.LabelledPosetsAndRankSelection` (line 669). No section-level cycle results (this roadmap's §1.1 needs only WordAndPermutationStatistics §1.1), which is why the mechanical checks are silent; GradedPosetsAndGeometricLattices is also not yet in the merge order, so the direction check does not see the pair.

The smallest repair moves the consumed part down. GradedPosetsAndGeometricLattices §3.2 uses this roadmap only for the type of linear extensions, in its bullets "Linear extensions" (`e(P) = c_n(⊥, ⊤)` in `LowerSet P`) and "Examples" (`e(P ⊕ Q)`, `e(Fin 2 × Fin k)`). State those two bullets here instead, as a new section at the end of Layer 1 (§1.3, needing §1.1, GradedPosetsAndGeometricLattices §§1.1 and 1.4 and EulerianPosetsAndCdIndex §1.1), and drop this roadmap from the needs line and the contracts of GradedPosetsAndGeometricLattices. The Conventions bullet there (line 96) may keep "as in LabelledPosetsAndRankSelection §1.1" as a comparison, since it is not a needs line.

## R02 (P2) — The binomial formula for `Ω_(P,γ)(m)` in §2.2 and the cone bound of §1.2 are false for the empty poset at `m = 0`

In §2.2 (lines 229–230) the formula `Ω_(P,γ)(m) = Σ_w ((m − 1 − des(γ ∘ w) + p) choose p)` is claimed "for every natural `m`, the binomial coefficient read as `0` when `m ≤ des(γ ∘ w)`". For `p = 0` there is one linear extension, with `des = 0`; at `m = 0` the convention reads the term as `0`, but the empty map is a `(P, γ)`-partition with values below `0`, so `Ω(0) = 1`, as the Check at line 256 says ("`p = 0`: `Ω(m) = 1` for every `m`"). The source of the slip is the last clause of §1.2 (lines 149–150): "`f` has values below `m` exactly when `Σ_i a_i ≤ m − 1 − des(γ ∘ w)`" fails at `p = 0`, `m = 0`, where the left side holds vacuously and the right side is `0 ≤ −1`. For `p ≥ 1` both statements are correct at every `m` (at `m = 0` there is no map and the sum is empty), and for `p = 0`, `m ≥ 1` the formula gives `((m − 1) choose 0) = 1`.

Add "for `p ≥ 1` or `m ≥ 1`" to both sentences. The route of §2.2 already restricts the series identity to `d < p`, and Theorem 3.15.8 carries `p ≥ 1`, so nothing else changes.

## C01 — Gessel's §8.1 is on p. 12 of the arXiv version, not p. 11

The source line of §3.1 (line 385) gives "Gessel 2016, §8.1 (p. 11)". In arXiv:1506.03508v1, p. 11 carries §7.3 (`α` and `β` of a labelled poset by chains of order ideals), and §8.1, which names the flag f- and h-vectors of a graded poset, begins on p. 12. "§7.3 (p. 11) and §8.1 (p. 12)" would be right, and both are relevant.

## C02 — The module docstring gives a reason for the supplier stand-ins that the pull request's own files contradict

The docstring of `Suggested.lean` (lines 22–26) says the descent set of a word and the involution `x_t ↦ x_t⁻¹` "have no Lean form in a file this one can import". At this head `TauCetiRoadmap/WordAndPermutationStatistics/Suggested.lean` declares `descentSet` with the same body, and `TauCetiRoadmap/SymbolicMethodAndCombinatorialClasses/Suggested.lean` declares `invVars` and `injective_aeval_inv_X`. The true reason is that a roadmap's `Suggested.lean` imports no other roadmap's module; say that, and name the two supplier declarations the stand-ins copy.

## N01 — `Suggested.lean` imports another roadmap's module

Line 3 imports `TauCetiRoadmap.EulerianPosetsAndCdIndex.Suggested` for `flagF` and `flagH`; a `Suggested.lean` imports Mathlib and Tau Ceti modules only, and the push is refused otherwise. Restate the two definitions (five lines) in the section of supplier stand-ins, as is done for `descents` and `invVars`, and drop the import and the `open … (flagF flagH)` line.

## N02 — Five `<!-- UNVERIFIED: … -->` comments stand in the README

Lines 163, 472, 599, 603 and 606. They are process notes in a text meant to be timeless. Either settle each locator or drop the locator it marks: the locator of the fundamental lemma in Gessel 1984 can go (the sentence already cites EC1, Stanley 1972 and Gessel 2016 for it); the three page ranges and the Handbook pages 903–904 need a look at the printed volumes.

## N03 — `\widehat{…}` is TeX inside code spans

Lines 373, 379, 380, 395, 399 and 407 write `\widehat{P_S}` and `\widehat{(B_n)_S}`. The Conventions already define `Q̂`; `P̂_S`, or "`P_S` with `0̂` and `1̂` adjoined", reads without TeX.

## N04 — Two Lean statements carry an instance argument that nothing uses

`flagF_submodule_mul_prod` and `flagH_submodule` take `[Fintype (Submodule F (Fin n → F))]`, but `flagF` and `flagH` need only the partial order and the grading, and the right-hand sides do not mention it. It can be dropped.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 translation from Stanley's convention (and `stanley_iff_isPPartition_toDual`) | chain `a < b`, `ω = (1, 2)`, two values | Stanley: `(0,0),(1,0),(1,1)`; `(Pᵒᵈ, ω̄)`: same three; `Pᵒᵈ` uncomplemented: only `(1,0)` | holds; matches EC1 Def. 3.15.1 | none |
| 1.1 `Des(γ̄ ∘ w)` is the complement | chain `s < t`; `p = 0` | word `0 1`: `∅`; `γ̄` word `1 0`: `{0}`; `p = 0`: both `∅` | holds | none |
| 1.1 dependence on cover descents | cover `s ⋖ t` with `γ, γ′` disagreeing | extension with `s, t` adjacent (prefix `↓t \ {s, t}`), `a = 0` there: `f(s) = f(t)` separates | both directions hold | none |
| 1.2 fundamental lemma | `{r < s, r < t}`, `γ = (1, 0, 2)`; antichain, constant map | cones `f(r) < f(s) ≤ f(t)`, `f(r) ≤ f(t) < f(s)`; union is `{f(r) < f(s), f(r) ≤ f(t)}`; constant map only in `s t` | holds | none |
| 1.2 cone parametrization and size | chain `0 < 1 < 2`, labels `2 1 0`, `a = 0` | `f = (0, 1, 2)`, size `3`; `comaj = 2 + 1 = 3`; `Σ_k Σ_(i ≤ k) a_i = Σ (p − i) a_i` | holds | none |
| 1.2 bound "values below `m` iff `Σ a_i ≤ m − 1 − des`" | `p = 0, m = 0`; `p = 1, m = 0` | `p = 0`: left true, right `0 ≤ −1` false; `p = 1`: both false | fails at `p = 0, m = 0` | R02 |
| 2.1 `F_w D_w = N_w`, Thm. 3.15.5 | chain natural; chain with descent; antichain; empty | `1/((1−x_t)(1−x_s x_t))`; numerator `x_t`; sum `(1 − x_s x_t)/((1−x_s)(1−x_t)(1−x_s x_t))`; `1` | holds | none |
| 2.2 Thm. 3.15.7 with `comaj` | chain `a < b < c`, `γ = (1, 2, 0)`; Lean `decide` | word `1 2 0`: `comaj = 1`, least size `1`; `maj` would give `2`; `comaj ![1,2,0] = 1` | holds | none |
| 2.2 binomial formula for `Ω` | `p = 0`, `m = 0, 1`; 2-antichain | `p = 0`: formula `0` vs `Ω(0) = 1`; `m = 1`: `1 = 1`; antichain: `C(m+1,2) + C(m,2) = m²` | fails at `p = 0, m = 0` | R02 |
| 2.2 Thm. 3.15.8, `p ≥ 1`; order polynomial | 2-antichain; `p = 0` | `Σ m² x^m (1−x)³ = x + x²`; `p = 0`: `1 ≠ x`, hypothesis needed; `orderPoly = e(0) = 1` | holds | none |
| 2.3 Lemma 3.15.9, Thm. 3.15.10 | chain `s < t`; one point; `p = 0` | `x_s x_t · x_t/D = x_s x_t²/D = F(1/x)`; `x/(1−x) = −1/(1−1/x)`; `1 = 1` | holds | none |
| 2.3 (3.67) reflections | general `w`; `p = 0` | `comaj + comaj̄ = C(p,2)`; `(1+des) + (1+des̄) = p + 1`; `p = 0`: `reflect 1 x = 1 ≠ x` | holds with `p ≥ 1` for `A` | none |
| 2.3 Cor. 3.15.12, same chain | chain `s < t` at `m = 2`; one point; antichain | weak `3`, strict `1`, `Ω(−2) = 1`; `−Ω(−m) = m`; `(−1)^p (−m)^p = m^p` | holds | none |
| 2.4 Cor. 3.15.13, Thm. 3.15.16 | `{a<b<c, d<c}`, natural; `p`-chain; 2-antichain | words `0123, 0213, 2013`: `W = 1 + x² + x³`, degree `3 = 6 − 3`, not palindromic, `Iic c` not uniform; `W = 1`; `1 + x` | holds | none |
| 2.4 Cor. 3.15.18 | `{a<b} ⊔ {c}`; `p`-chain | `Ω(−2) = −2 ≠ −1`; `Ω(−p) = C(−1, p) = (−1)^p`, zeros at `−1…−(p−1)` | holds | none |
| 3.1 (3.53), (3.54) for every finite `S` | `B_3`, `S = {1,2}`; 2-chain, `S = {0}`, `{2}` | `β = 6−3−3+1 = 1`, `μ = −1+6−6 = −1`; `β = 0`, `μ = 0`; `β = −1`, `μ = −1` | holds | none |
| 3.1 `α(S)` = maximal chains of `P_S` | 2-chain, `S = {2}` | `α = 0` but `Flag ∅` has one element: `S ⊆ {0..n}` needed, and is assumed | holds | none |
| 3.2 Cor. 3.13.2 (`flagH_finset`) | `n = 3`, `S = {1}`, `{1,2}`; `n = 0` | `β = 2` (`1 0 2`, `2 0 1`), `β = 1` (`2 1 0`); `n = 0`: `1 = 1` | holds | none |
| 3.3 Thm. 3.13.3 and flag count | `n = 3`, `Q = 2`; `n = 2` | `α({1}) = 7`, `β = 6 = 2 + 4`; `α({1,2}) = 21`, `β = 8 = 2³`; `Q + 1`, `Q` | holds | none |

Citations of other roadmaps on the needs lines (all sections are new):

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1, 1.2, 2.1, 2.2 | WordAndPermutationStatistics §1.1 | yes | yes | `descentSet`, complement for injective words |
| 2.3 | SymbolicMethodAndCombinatorialClasses §2.4 | yes | yes | `invVars`, value of a rational series, polynomial reciprocity over any commutative ring |
| 2.3 | HadamardProductsAndDFiniteSeries §2.3 | yes | yes | `MvPowerSeries.IsRational` |
| 2.4 | GradedPosetsAndGeometricLattices §1.1 | yes | yes | grading iff all maximal chains of `Set.Iic t` equinumerous; mutual citation, R01 |
| 3.1 | EulerianPosetsAndCdIndex §§1.1–1.2 | yes | yes | Hall's theorem at `m = 1`; `α`, `β`, `α(S) = 0` above `n` |
| 3.1 | GradedPosetsAndGeometricLattices §1.1 | yes | yes | maximal chains of `[s, t]` have `ρ(t) − ρ(s) + 1` elements |
| 3.2 | MobiusFunctionsOfLattices §6.3 | yes | yes | flag h-vector of `LowerSet Q` by descent sets, natural labelling |
| 3.2 | GradedPosetsAndGeometricLattices §1.4 | yes | yes | lower sets graded by cardinality |
| 3.2 | WordAndPermutationStatistics §§1.1, 2.1 | yes | yes | `betaDescent` |
| 3.3 | GradedPosetsAndGeometricLattices §1.4 | yes | yes | grading of `Submodule` by `finrank` |
| 3.3 | MatricesOverFiniteFields §§1.1–1.2 | yes | yes | partial flags of a type as a q-multinomial; `[n]_q!` |
| 3.3 | SieveMethodsAndRookTheory §1.4 | yes | yes | (2.20) and `β_n(S, q)` |
| 3.3 | WordAndPermutationStatistics §§1.1–1.3 | yes | yes | inversions, q-multinomial coefficients |

Headline theorems (from the Summary): the decomposition by linear extensions (`isPPartition_iff_existsUnique`, `exists_equiv_isCompatible`, `pPartitionGF_mul_prod_extDen`); reciprocity (`prod_X_mul_ratGF_complLabel`, `orderPoly_eval_neg`, `uniformlyGraded_iff_orderPoly`); rank selection (`flagH_eq_neg_mu`, `flagH_finset`, `flagH_submodule`). All are stated in `Suggested.lean`; none is declared not statable.

Downstream use: SymmetricFunctions §5.2 fundamental expansion `K_(P,γ) = Σ_w F_(comp(γ ∘ w))`, 5 clauses: finite poset with injective `γ` → §1.1; `(P, γ)`-partitions → §1.1 `IsPPartition`; `LinExt P` → §1.1; `(w, γ)`-partitions and disjoint union → §1.2; values below `d` → §1.2 bound (see R02 for `p = 0`).
Downstream use: OrderAndChainPolytopes §2.1 `Σ L_O(P)(m) z^m = Σ_w z^des(w) / (1 − z)^(n+1)`, 4 clauses: natural labelling → Conventions; `Ω(P, m)` as partitions below `m` → §2.2 `orderCount`; split over linear extensions → §1.2; series identity for `n ≥ 1` → §2.2 (Thm. 3.15.8).
Downstream use: IncidenceAlgebrasAndBinomialPosets §4.5 rank-selected Möbius functions of the Boolean and subspace posets, 3 clauses: `β(S) = −(−1)^(#S) μ` → §3.1; Boolean values → §3.2; subspace values → §3.3.

Overlap check: read EulerianPosetsAndCdIndex, MobiusFunctionsOfLattices, OrderAndChainPolytopes (as this head leaves them), and searched CombinatorialConvexPolytopes and DifferentialPosets; flag vectors and Hall's theorem are owned by EulerianPosetsAndCdIndex §§1.1–1.2, the flag h-vector of `LowerSet Q` by MobiusFunctionsOfLattices §6.3, the polytope form of the order polynomial by OrderAndChainPolytopes, each cited so; linear extensions and the order polynomial are owned here and cited from there; nothing shared with the two open roadmaps.

Dependency check output: `depcheck: 52 roadmaps, 175 edges, 0 problem(s)`. Section check output: `sections: 0 finding(s)`. The mutual citation of R01 was found by reading the two needs lines.

- Source locators checked against the text: 24 (EC1 Def. 3.15.1, Lemmas 3.15.3–3.15.4, Thms. 3.15.5, 3.15.7, 3.15.8, Lemma 3.15.9, Thm. 3.15.10, (3.67), Lemma 3.15.11, Cors. 3.15.12–3.15.13, Lemmas 3.15.15, 3.15.17, Thm. 3.15.16, Cor. 3.15.18, (3.52)–(3.54), Cor. 3.13.2, Thm. 3.13.3 with their pages; Gessel 2016 §2, (2.1)–(2.3), §7.1, p. 12, §8.1, §8.5; Wachs §3.4, Example 3.4.3, Exercise 3.4.7; Ardila §4.3); one wrong page (C01).
- Library declarations opened at the pins: `Finset.instGradeMinOrder_nat` (`Mathlib/Data/Finset/Grade.lean`), `Finset.sum_powerset_neg_one_pow_card`, `Polynomial.reflect`, `Polynomial.eq_of_infinite_eval_eq`, `MvPowerSeries.invOfUnit`, `Order.height`, `Order.krullDim`, `Finset.inversions` (`TauCeti/Data/Finset/Inversions.lean`): 8, all present.
- Cross-roadmap citations resolved at this head: 13 rows above, plus the four consumer sections named under Downstream consumers.
- Duplication by object: no `(P, ω)`-partition, order polynomial, type of linear extensions, or rank-selected subposet in the pinned Mathlib or Tau Ceti (Mathlib's `LinearExtension` is a type synonym carrying one extension, a different object).
- Elaboration: `Suggested.lean` elaborates with 29 `sorry` warnings and nothing else; `#check @name` on 18 declarations compared with the README (hypotheses agree; `orderPoly_eval_natCast` needs no injectivity, which is true); one-tactic probes (`rfl`, `simp` with the definition) on `isPPartition_iff_monotone`, `isPPartition_iff_strictMono`, `injective_labelWord`, `flagF_eq_sum_flagH` close none; `descents ![1,0,2] = {0}` and `comaj ![1,2,0] = 1` by `decide`.
- Pull request text: the row for this roadmap and the sentence naming it as a new supplier of SymmetricFunctions §5.2 agree with the head; `metadata.toml` has `topic = "math.CO"` and `core = true`.

Source independence: 16 passages compared with 4 sources (EC1, Gessel 2016, Wachs, Ardila), none shared (the README works in the order-preserving convention and restates each result); largest share EC1, 30 of 60 source mentions; contents compared with EC1 §§3.13 and 3.15: §§2.1–2.4 run parallel to §§3.15.1–3.15.4, an order the needs lines force (2.2 needs 2.1; 2.3 needs 2.1–2.2; 2.4 needs 2.2–2.3), while Layer 1 and Layer 3 are arranged independently; Gessel 1984, Stanley 1972 and the two Handbook chapters could not be read.

Research link: Layer 1 is the fundamental lemma behind Gessel's quasisymmetric expansion (Gessel 1984, as SymmetricFunctions §5.2 uses it); Layer 3 gives the rank-selected Möbius invariants that Björner–Wachs shellability computes topologically (Wachs 2007, §3.4); Layer 2 is Stanley's 1972 reciprocity. Rests on the README and on Gessel 2016 and Wachs as read.

Scope: mainstream mathematics — combinatorics; headline targets in Stanley, Enumerative Combinatorics 1, 2nd ed., Cambridge University Press 2012 (§§3.13, 3.15, read in the author's version), with Gessel's survey (arXiv:1506.03508, read) and Wachs (arXiv:math/0602226, read); AMS volume data for the last two as the README gives them, not checked at the publisher.

## Not verifiable

- Gessel 1984 (Contemp. Math. 34): no legal copy found; its order-preserving convention is confirmed only through footnote 8 of Gessel 2016, and the locator of its fundamental lemma is not checked.
- Stanley 1972 (Mem. Amer. Math. Soc. 119), Lemma 6.1, §§18–19, Prop. 19.3: memoir not read; the three locators are as Gessel 2016 cites them (pp. 2 and 10), which was checked.
- Adin–Roichman, Handbook pp. 903–904, and the page ranges of the three book chapters (Gessel 169–188, Ardila 3–172, Adin–Roichman 895–974): printed volumes not read.
- The Axiom Math repository files named in the source lines and the Provenance table: not opened.

Automatic checks set aside as false positives: the report of a change outside the roadmap folders names the fingerprint-classification file under `goals/fingerprint-changes/`, which the repository requires for the pull request's edits to existing roadmaps and which no part of this folder's change causes.

## Source issues

- none

## For the human reviewers

- Licence: the README cites the Axiom Math formalization (Apache-2.0, commit 21382f1) as a reading aid; `Suggested.lean` uses other names and the opposite convention, but the two were not compared file by file.
