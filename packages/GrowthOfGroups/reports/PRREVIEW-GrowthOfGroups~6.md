# Review of GrowthOfGroups (pull request #6804 at 6ad5c2b)
**Verdict:** needs changes

**Summary.** Needs changes, for one finding about suppliers: the needs lines take finite balls, change of generators, quasi-isometry of groups, slim triangles and hyperbolic groups from two roadmaps that are still open pull requests, although CoarseGeometryOfGroupsDictionary on main states each of them and says it owns them. The mathematics was recomputed statement by statement and every theorem, formula and Check came out right; `Suggested.lean` elaborates with `sorry` as its only warning. There are three small corrections and two format notes, none blocking. One point is left to the human reviewers: the main source could not be read, so the wording and the arrangement were not compared with it.

## R01 (P2) — Five of the seven supplier sections the needs lines cite are stated, and claimed, by CoarseGeometryOfGroupsDictionary on main, which the README never names

The needs lines of §§1.1–1.4 and 3.4 (lines 93, 128, 157, 189, 363), the two Dependencies paragraphs and the supplier contracts cite QuasiIsometries §§3.1, 3.3, 3.4, 5.1, 5.2 and HyperbolicGroups §§2.2, 4.1. Neither roadmap is on main, so none of the ten citations resolves there, and this roadmap cannot be scheduled or merged before both. For most of them that wait is unnecessary, and it points at a second owner.

CoarseGeometryOfGroupsDictionary is on main. Its §1.4 states that closed balls are finite for a finite family, the change of generators (`|g|_Q ≤ M·|g|_P`), that a homomorphism between groups with finite families is Lipschitz, and quasi-isometry of finitely generated groups for some, hence all, finite families; its §3.3 states slim triangles against Gromov's inequality with the constant `3δ` each way; its §4.1 defines hyperbolic groups through the word metric of a finite family. Its "Scope and ownership" says so object by object: QuasiIsometries §§3.1–3.3, the Lipschitz property of its §3.4 and its §5.1 "are 1.4", HyperbolicGroups §2.2 "is 3.3" and §4.1 "is 4.1", and "those objects are owned here". The same section lists growth as left to GrowthOfGroups, so the two fit without overlap.

The smallest change: cite CoarseGeometryOfGroupsDictionary §1.4 where the needs lines now have QuasiIsometries §§3.1, 3.3 and 5.1, and CoarseGeometryOfGroupsDictionary §§3.3 and 4.1 where §3.4 has HyperbolicGroups §§2.2 and 4.1; make the same change in the two Dependencies paragraphs, the Neighbours list, "Left to QuasiIsometries and HyperbolicGroups", the supplier contracts and the module docstring of `Suggested.lean`. The Dictionary does not use the names `WithWordMetric`, `Group.QuasiIsometric` or `Group.IsHyperbolic`, so those are then described in words. Two citations have no owner on main and stay: QuasiIsometries §5.2 (a subgroup of finite index is quasi-isometric to the group), and QuasiIsometries §3.4 for the inequality `(P.map f hf).wordLength (f g) ≤ P.wordLength g` behind `growth_map_le`, unless that one line is proved here from Mathlib's `Group.Generators.wordLength_le_iff` and `Group.Generators.map_val`. The description's "Depends on" then loses HyperbolicGroups and gains a sentence on the Dictionary.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | QuasiIsometries §3.1 | open head only | yes: finite balls for finite `ι` | Dictionary §1.4 on main states it |
| 1.2 | QuasiIsometries §3.3 | open head only | yes: `Q.wordLength g ≤ K * P.wordLength g` | Dictionary §1.4 on main states it |
| 1.2 | QuasiIsometries §3.4 | open head only | yes: word length under `P.map` | Dictionary §1.4 has the Lipschitz statement only |
| 1.2 | QuasiIsometries §5.1 | open head only | yes: `Group.QuasiIsometric`, independent of the families | Dictionary §1.4 on main states it |
| 1.2 | QuasiIsometries §5.2 | open head only | yes: finite index gives a quasi-isometry | no owner on main |
| 1.3 | QuasiIsometries §5.1 | open head only | yes | as for 1.2 |
| 1.4 | QuasiIsometries §§3.1, 5.1 | open head only | yes | as for 1.1, 1.2 |
| 3.2 | ClassicalArithmeticCompletion §2.26 | main | yes: `Sequences.IsRational`, `Q.coeff 0 ≠ 0 ∧ f * Q = P` | the copy in `Suggested.lean` has the same body |
| 3.4 | HyperbolicGroups §2.2 | open head only | yes: slim triangles and the four-point form | Dictionary §3.3 on main states it |
| 3.4 | HyperbolicGroups §4.1 | open head only | yes: the four-point inequality for `P.wordLength (g⁻¹ * h)`, independent of the family | Dictionary §4.1 on main states it |

## C01 — The citation of neumannShapiro95 for "finitely many cones iff regular geodesics" carries no locator, and the arXiv version of that paper never mentions cones

In the last item of §3.1 (line 284) the equivalence is attributed to Theorem 12.2 of the main source and to neumannShapiro95, the latter with no theorem or page. In the arXiv version (math/9401201v1) the word "cone" does not occur. Its §4 has Proposition 4.1 (a fellow-traveller condition makes the geodesic words regular), Proposition 4.2 with the transition-matrix argument for the series of a regular language, and Theorem 4.3. That supports the proof sketch of §3.2 and the regularity in §3.4, not the equivalence of §3.1. A reader who opens the paper for §3.1 finds nothing to check. Either give the place in the published version that states the equivalence, or move the citation to §3.2 as "§4, the paragraph after Proposition 4.2" and let §3.1 rest on Theorem 12.2 and on Mathlib's Myhill–Nerode theorem, which is the proof the README gives.

## C02 — `metadata.toml` has no `core = true`

The roadmap is group theory (`topic = "math.GR"`), and its two siblings on main, ThompsonGroupF and AsymptoticDimension, carry the key. Without it, workers that choose a roadmap for themselves pass this one over. Add the line `core = true` after the topic.

## C03 — The statement two consumers take from §1.3 is statable at the pins and is not in `Suggested.lean`

ThompsonGroupF §4.5 on main proves `Group.HasExponentialGrowth ThompsonF` from "GrowthOfGroups §1.3: exponential growth passes from finitely generated subgroups", and LamplighterGroups §4.1 concludes `Group.HasExponentialGrowth` as well. The module docstring leaves the predicate and this statement to the README, although neither lacks a carrier. The following elaborates when appended to the file:

```lean
def HasExponentialGrowth (G : Type*) [Group G] : Prop :=
  ∃ (n : ℕ) (P : Group.Generators G (Fin n)), GrowthLE (fun k ↦ 2 ^ k) (growth P)

theorem hasExponentialGrowth_of_subgroup {G : Type*} [Group G] [Group.FG G] (K : Subgroup G)
    (h : HasExponentialGrowth K) : HasExponentialGrowth G := by
  sorry
```

The attempt shows one thing the prose of §1.3 says only in its opening clause: the ambient group needs `Group.FG`, since the predicate is false of a group with no finite family. Declaring the predicate and this theorem would give the consumers something to state against; it is offered, not required, since `growthLE_growth_subgroup` already carries the content.

## N01 — §1.3 cites `Subadditive.tendsto_lim`, while the same Mathlib file has the multiplicative form

`Submultiplicative.tendsto_lim` and `Submultiplicative.lim_le_rpow` (`Mathlib/Analysis/Subadditive.lean`) give the convergence of `u n ^ (n : ℝ)⁻¹` and the bound `lim ≤ u n ^ (n : ℝ)⁻¹` for a nonnegative submultiplicative sequence directly, with no logarithm; they would be the closer citation on the needs line.

## N02 — cannon84 is cited without a place in the paper

In §3.4 the first item says "Cannon" and the sketch "cannon84"; the entry in the references gives the pages of the whole article. A theorem or section number would let a reader find the finiteness of cones there.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 growth, spheres, Checks | `ℤ` with `(1)`; `ℤ` with `(2, 3)`; `ℤ/5` with `(1)`; trivial group | `2n+1` and `2`; spheres `1, 4, 8, 6, 6` (new elements `±1, ±4, ±5, ±6`, then `±(3n−2), ±(3n−1), ±3n`); `1, 2, 2, 0`; `growth = 1` | all as stated | none |
| 1.1 `add_one_le_growth` | Mathlib `Finset.add_one_le_card_pow` at the pin | hypotheses `1 ∈ X` and infinite closure; README's set contains `1` | matches | none |
| 1.2 `GrowthLE` reflexive, transitive | `C = 1`; constants `C`, `D` | `f n ≤ C·g(Cn) ≤ CD·h(DCn)`, no monotonicity used | true | none |
| 1.2 Checks | `2n+1` vs `n+1`; `(n+1)²` vs `n+1`; constants 3, 5; `2ⁿ`, `3ⁿ` | `C = 2`; `(n+1)² ≤ C(Cn+1)` fails for large `n`; `5 ≤ 2·3`, `5 ≤ 3` false; `3ⁿ ≤ 2·2^{2n}` | all as stated | none |
| 1.2 `growthLE_of_quasiIsometricEmbedding` | general `u`, `c`; `c = 0` | ball `n` maps into ball `cn + c + |u 1|`, fibres of size at most `growth P c`; `c = 0` forces `G` trivial | true, with `C = max(growth P c, 2c + |u 1|, 1)` | none |
| 1.2 `growth_map_le`, subgroups, generators | image of a ball; `K = max Q-length of P.val i` | ball of `H` is the image of the ball of `G`; `P.growth n ≤ Q.growth (Kn)` | true | none |
| 1.3 growth rate | finite group; `F₂` with basis and with the ball of radius 2 | `ω = 1`; `ω = 3` and `9`; `ω > 1 ⇒ β(Cn) ≥ 2ⁿ` for `ω^C ≥ 2`; converse gives `ω ≥ 2^{1/C}` | iff holds, `C = 0` excluded by `2ⁿ ≤ 0` | none |
| 1.4 `growth_freeAbelian` | `d = 0, 1, 2` | `1 ≤ 1 ≤ 1` with `n / 0 = 0`; `2n+1`; `2n²+2n+1` between `(2⌊n/2⌋+1)²` and `(2n+1)²` | true | none |
| 1.4 `sphereGrowth_freeGroup`, `growthRate_freeGroup` | `k = 0, 1, 2` | `0 = 2·0·(0 − 1)ⁿ` in `ℕ` (trivial group, empty spheres); `2`; `4·3ⁿ`; rate `2k − 1` in `ℝ`, false at `k = 0` (`−1`), excluded by `1 ≤ k` | true | none |
| 2.1 `mk_growth_mul`, Checks | `ℤ` with `(1)`, `(2, 3)`; `ℤ/2` | `1 + X`; `1 + 3X + 4X² − 2X³`; `1 + X` | as stated | none |
| 2.1 radius of convergence | infinite `G`, `ω = 1` and `ω > 1` | spheres are `≥ 1`, so limsup of roots is `≥ 1`; `β(n) ≤ (n+1)·max σ` gives limsup `= ω` | radius `1/ω ∈ (0, 1]` | none |
| 2.2 `growthSeries_prod`, `growthSeries_coprod` | `ℤ × ℤ`; `ℤ/2 * ℤ/3`; trivial `H` | `1, 4, 8, 12`; `(1+X)(1+2X)/(1−2X²) = 1 + 3X + 4X² + …`, matching 3 and 4 elements counted by hand; `S = S_G` | as stated; cleared form equivalent | none |
| 2.3 `growthSeries_freeGroup`, `growthSeries_freeAbelian` | `k = 0, 1`; `d = 0, 1` | `1·(1 + X)`; `(1+X)/(1−X)`; `1 = 1`; same | true, integer subtraction `2k − 1` in `ℤ` | none |
| 3.1 cone recursion, `finite_range_cone_iff` | `ℤ`, `F_k`, `ℤ²` | 3, `2k + 1`, 9 cones; `|gsh| = |g|+1+|h|` iff `|sh| = |h|+1` and `|gsh| = |g|+|sh|` | true; left quotients are `∅` or determined by the cone | none |
| 3.2 `isRational_languageGrowthSeries`, Checks | all words; `{aⁿbⁿ}`; no `aa` | `(1 − mX)⁻¹`; `(1 − X²)⁻¹`; `1, 2, 3, 5, 8` from `(1+X)/(1−X−X²)` | as stated | none |
| 3.3 normal forms, Check | geodesic words of `ℤ²` | `4(2ⁿ − 2) + 4 = 4·2ⁿ − 4`: `4, 12, 28` against `4, 8, 12` | as stated | none |
| 3.4 hyperbolic groups | `ℤ²` control; four-point form | four-point inequality for `|g⁻¹h|` is the hypothesis of HyperbolicGroups §4.1 and of Dictionary §3.1; `ℤ²` has 9 cones and is not hyperbolic | consistent | none |
| Downstream: `HasExponentialGrowth` from a subgroup | the statement written out in C03 | elaborates with `[Group.FG G]` | statable | C03 |

- Downstream use: quasi-isometric groups have equivalent growth functions (Summary), 4 clauses: growth function → §1.1; `≃` → §1.2; quasi-isometry of groups → QuasiIsometries §5.1, or Dictionary §1.4 on main; finite families → conventions. Not statable for want of a declared carrier, as the docstring says; the one-map form is stated.
- Downstream use: a hyperbolic group has a rational growth series (Summary), 4 clauses: growth series → §2.1; rational → ClassicalArithmeticCompletion §2.26; hyperbolic → the written-out four-point inequality; every finite family → the family is a variable. Stated as `isRational_growthSeries_of_fourPoint`.
- Downstream use: exponential growth passes from finitely generated subgroups (ThompsonGroupF §4.5), 3 clauses: the predicate → §1.3; the comparison → §1.2 `growthLE_growth_subgroup`; finite generation of the ambient group → opening clause of §1.3. In Lean: C03.
- Source locators checked against the text: 2 (epsteinEtAl92's two numbers as quoted in Lemma 3.3 of arXiv:1808.06886; neumannShapiro95 §4 in the arXiv version); 10 could not be read.
- Library declarations opened at the pin: `Group.Generators`, `Group.Generators.map`, `map_val` (`Mathlib/GroupTheory/Generators.lean`); `wordLength`, `IsGeodesic`, `wordLength_mul_le`, `wordLength_le_iff` (`Mathlib/Geometry/Group/WordMetric.lean`); `wordProd` (`Mathlib/Geometry/Group/WordProd.lean`); `Finset.add_one_le_card_pow`; `Language.isRegular_iff_finite_range_leftQuotient`; `Subadditive.tendsto_lim`, `Submultiplicative.tendsto_lim`; `FreeGroup.norm`; Tau Ceti `Monoid.CoprodI.boolEquivCoprod`. No growth function of a generating family, cone or rationality predicate for power series exists in either library.
- Cross-roadmap citations resolved: 11 (table above), plus DehnFunctions §2.1 in the conventions, ThompsonGroupF §4.5 and AsymptoticDimension on main citing §§1.3 and 1.4, RightAngledArtinGroups §4.1 and LamplighterGroups §4.1 at their open heads.
- Dependency check: `depcheck: 51 roadmaps, 174 edges, 0 problem(s)`. Section check: ten unresolved citations, the ten of R01's table without the row for §3.2; no cycle, no section without a needs line.
- Elaboration: 25 `sorry` warnings and nothing else. One-tactic probe (`simp` with the definitions unfolded, `rfl`, `exact?`) on a copy: none of the 25 theorems closed. The 36 elaborated signatures were compared with the README; none lost a binder.
- Nothing outside the roadmap folder changes.

Overlap check: read HyperbolicGroups, QuasiIsometries, RightAngledArtinGroups, DehnFunctions, EndsOfGroups, LamplighterGroups, AsymptoticDimension, ThompsonGroupF, CoarseGeometryOfGroupsDictionary, and by object GromovHyperbolicGroups and NoncommutativeRationalAndAlgebraicSeries; growth functions, growth series, cones and their rationality theorems are owned here alone (the Dictionary, RightAngledArtinGroups, ThompsonGroupF and LamplighterGroups leave them to this roadmap); word metrics, quasi-isometry of groups and hyperbolic groups are owned by CoarseGeometryOfGroupsDictionary (R01); GromovHyperbolicGroups §4.4 uses the finiteness of cone types as a step of a proof route, with cones as sets of words, and states no target on it; NoncommutativeRationalAndAlgebraicSeries §3 proves rationality of the characteristic series of a regular language in noncommuting letters, not of its series by length.

Source independence: 6 passages compared with 2 sources (the arXiv versions of neumannShapiro95 and of the paper quoted for epsteinEtAl92), none shared; largest share clayMargalit17, 8 of 12 locators; its text and contents could not be read, so the arrangement was not compared.

Research link: Cannon (1984) proved that hyperbolic groups have finitely many cone types and rational growth; Neumann–Shapiro (1995) extend regular geodesics and rational growth to geometrically finite hyperbolic groups; growth type is the invariant of Gromov's polynomial growth theorem. From the README's references and the arXiv text of Neumann–Shapiro, §4.

Scope: mainstream mathematics — geometric group theory. Headline sources: Clay–Margalit (eds.), Princeton University Press 2017; Cannon, Geom. Dedicata 16 (1984); Neumann–Shapiro, Invent. Math. 120 (1995); Bridson–Haefliger, Springer 1999. Verified: the Neumann–Shapiro DOI resolves to the Springer journal and its arXiv text; the others by their DOI prefixes only.

## Not verifiable

- clayMargalit17, Office Hour 12 (Theorems 12.1–12.3, Exercises 2 and 4–8, the introduction, §§12.3–12.4): no legal copy; the sources service found none.
- bridsonHaefliger99, Chapter III.Γ, Theorem 2.18: the DOI resolves only to a paywalled page.
- cannon84: the DOI resolves only to a paywalled page.
- epsteinEtAl92, Proposition 2.5.11 and Theorem 3.4.5: the book was not readable; the two numbers were confirmed only as quoted in Lemma 3.3 of arXiv:1808.06886 for the regularity of geodesic and of shortlex words.
- neumannShapiro95 in its published form: only the arXiv version was read (C01).

Automatic checks set aside as false positives: the unresolved citations of QuasiIsometries §§3.4 and 5.2, which exist at the head of the open pull request that adds QuasiIsometries, named in the description as a dependency; the other eight are R01.

## Source issues

- none

## For the human reviewers

- Not tested: the source with the largest share of the locators, clayMargalit17 (8 of 12), could not be read, nor its table of contents; the wording and the arrangement of the README were not compared with Office Hour 12.
