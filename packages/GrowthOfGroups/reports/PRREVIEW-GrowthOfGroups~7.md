# Review of GrowthOfGroups (pull request #6804 at 0ab177e)
**Verdict:** needs changes

**Summary.** Needs changes, for one finding: the exponential growth rate of a finite generating family and the existence of its limit are stated here as targets, while EntropySpeedAndLiouvillePropertyOfRandomWalks, on main since 17 December, states the same limit in logarithmic form and lists the growth exponent among the objects it owns; the README never names that roadmap. The earlier finding and all three earlier small corrections are repaired. Every statement, formula and Check was recomputed and came out right, and `Suggested.lean` elaborates with `sorry` as its only warning. There are two small corrections and one format note, none blocking. One point is left to the human reviewers: the main source could not be read.

## R01 (P2) — The limit defining `growthRate` is already a target of EntropySpeedAndLiouvillePropertyOfRandomWalks on main, which owns the growth exponent; §1.3 restates it and cites nobody

An implementer of §1.3 would prove Fekete's lemma for balls a second time, and two roadmaps would each carry the growth rate of a generating family with no stated relation between the two numbers.

EntropySpeedAndLiouvillePropertyOfRandomWalks §3.2 on main proves, for a finite generating family, that `log |B(n)| / n → v`, and its `Suggested.lean` defines `growth P n` as the number of `g` with `P.wordLength g ≤ n` (with `Set.ncard`, the same function as `growth` here) and `growthExponent P = ⨅ n, log (growth P (n + 1)) / (n + 1)`; the first clause of its `avezEntropy_le_walkSpeed_mul_growthExponent` is `Tendsto (fun n ↦ Real.log (growth P n) / n) atTop (𝓝 (growthExponent P))` under `[Finite ι]`. Its "Scope and ownership" lists "the volume growth exponent of a finite generating family" as owned there. Here §1.3 (lines 167–170) defines `P.growthRate` as the limit of `(P.growth n) ^ (1 / n)` and asks to "Prove that the limit exists (`tendsto_growthRate`) and equals the infimum". The two are one statement: `P.growthRate = Real.exp (growthExponent P)`, and the values agree (for the basis of a free group of rank `k ≥ 2`, `v = log (2k − 1)` there and `ω = 2k − 1` here). A roadmap on main is the earlier owner.

The smallest change: in §1.3 say that the limit is that of EntropySpeedAndLiouvillePropertyOfRandomWalks §3.2 in exponential form, state the comparison `Real.log P.growthRate = v` as the item proved here, and put that section on the needs line of §1.3, in the Dependencies of Layer 1, in "Scope and ownership" (as left to that roadmap) and in the supplier contracts; the docstring of `tendsto_growthRate` in `Suggested.lean` would say the same. What that roadmap does not state stays here unchanged: `1 ≤ ω`, `ω ^ n ≤ β(n)`, `ω > 1` iff exponential growth, the invariance statements and the value for free groups.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | DehnFunctions §2.1 | open head (new roadmap) | yes: `f n ≤ C * g (C * n + C) + C * n + C`, with additive terms | comparison only |
| 1.1 | CoarseGeometryOfGroupsDictionary §1.4 | main | yes: closed balls are finite for a finite family | |
| 1.2 | CoarseGeometryOfGroupsDictionary §1.2 | main | yes: `(L, C)`-quasi-isometric embeddings; a quasi-isometry is an `(L, 3C)`-embedding | |
| 1.2 | CoarseGeometryOfGroupsDictionary §1.4 | main | yes: `|g|_Q ≤ M·|g|_P`; quasi-isometry of groups independent of the families | |
| 1.2 | QuasiIsometries §5.2 | open head (new roadmap) | yes: the inclusion of a subgroup of finite index is a quasi-isometry | no owner on main |
| 1.3 | CoarseGeometryOfGroupsDictionary §1.4 | main | yes | as for 1.2 |
| 1.3 | (none) | — | — | EntropySpeedAndLiouvillePropertyOfRandomWalks §3.2 on main states the limit: R01 |
| 1.4 | CoarseGeometryOfGroupsDictionary §1.4 | main | yes | as for 1.2 |
| 3.2 | ClassicalArithmeticCompletion §2.26 | main | yes: `Sequences.IsRational`, `Q.coeff 0 ≠ 0 ∧ f * Q = P` | the copy in `Suggested.lean` has the same body |
| 3.4 | CoarseGeometryOfGroupsDictionary §3.1 | main | yes: `δ`-hyperbolic iff the four-point form with `2δ` | |
| 3.4 | CoarseGeometryOfGroupsDictionary §3.3 | main | yes: slim triangles against Gromov's inequality, `3δ` each way | |
| 3.4 | CoarseGeometryOfGroupsDictionary §4.1 | main | yes: hyperbolic group, for some finite generating set | independence of the set is cited there, not proved |
| 3.4 | HyperbolicGroups §4.1 | open head (new roadmap) | yes: `Group.isHyperbolic_iff`, independence of the family | |

## C01 — The last line of "Downstream consumers" names two roadmaps for a theorem that neither states

Line 412 lists KestenAmenabilityAndSpectralRadius and AmenableGroups for "a group of subexponential growth is amenable" and adds that the statement "is not made here". Neither README on main contains the statement: AmenableGroups never mentions growth, and KestenAmenabilityAndSpectralRadius has cogrowth only; neither cites this roadmap. A reader takes the line to mean that one of them proves it from §1.3. Say instead that the theorem is outside this roadmap and that no roadmap states it, or drop the two names.

## C02 — The description's sentence on the section check no longer describes this head

The description says that on this branch alone the section check "reports the citations of the roadmaps that are not on `main` yet as unresolved". At this head it reports ten, and eight of them are the citations of CoarseGeometryOfGroupsDictionary, which is on main: the branch's merge base predates that roadmap. Merging main into the branch leaves the two citations of QuasiIsometries §5.2 and HyperbolicGroups §4.1, which is what the sentence says. After R01 the "Depends on" paragraph also names EntropySpeedAndLiouvillePropertyOfRandomWalks among the roadmaps on main.

## N01 — cannon84 is still cited without a place in the paper

§3.4 has "Cannon" in its first item and "cannon84" in the sketch; the reference gives the pages of the whole article. A theorem or section number would let a reader find the finiteness of cones.

## Verified sound

Earlier findings, at this head:

- R01 of the previous review (supplier sections owned by CoarseGeometryOfGroupsDictionary): repaired. The needs lines now read, for example, "*Needs:* §1.1; CoarseGeometryOfGroupsDictionary §§1.2, 1.4; QuasiIsometries §5.2" (line 149) and "CoarseGeometryOfGroupsDictionary §§3.1, 3.3, 4.1; HyperbolicGroups §4.1" (line 395); `growth_map_le` is proved here from Mathlib.
- C01 (neumannShapiro95 without locator in §3.1): repaired; §3.2 now has "neumannShapiro95, §4, the proof of Proposition 4.2", which the arXiv text confirms.
- C02 (`core = true`): repaired. C03 (`HasExponentialGrowth` and its passage from a subgroup): repaired, lines 116–123 of `Suggested.lean`.
- N01 (`Submultiplicative.tendsto_lim`): repaired. N02 (cannon84): not repaired, N01 above.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Conventions, quasi-isometry constants | `(L, C)` with `L ≥ 1`, `C ≥ 0`; `c ≥ 1` | `c ≥ max(L, LC)` gives `c ≥ C`; `d ≤ L d' + LC`; `c⁻¹d − c ≤ c⁻¹d − 1 ≤ d'` | true | none |
| Conventions, four-point constant | Dictionary §3.1 | four-point with `2δ` iff `δ`-hyperbolic, so constant `δ` is `δ/2` | true | none |
| 1.1 growth, spheres, Checks | `ℤ` with `(1)`, `(2, 3)`; `ℤ/5`; `ℤ²` | `2n+1`, `2`; spheres `1, 4, 8, 6, 6` (ball `[−3n, 3n]` for `n ≥ 2`); `1, 2, 2, 0`; `4n`, `2n²+2n+1` | as stated | none |
| 1.1 `add_one_le_growth` | `Finset.add_one_le_card_pow` at the pin | needs `1 ∈ X` and infinite closure; the README's set has both | matches | none |
| 1.2 `GrowthLE` transitive, Checks | constants `C`, `D`; `3` vs `5`; `2ⁿ` vs `3ⁿ` | `f n ≤ CD·h(CD·n)`, no monotonicity; `5 ≤ 2·3`; `3ⁿ ≤ 2·2^{2n}` | true | none |
| 1.2 `growthLE_of_quasiIsometricEmbedding` | general `u`, `c`; `c = 0`; `n = 0` | fibres in balls of radius `c`; image of ball `n` in ball `cn + c + |u 1|`; `1 ≤ C` at `n = 0`; `c = 0` forces `G` trivial | true | none |
| 1.2 `growth_map_le`, subgroup, generators | junk value for infinite `ι` | ball of `H` is the image of the ball of `G`; `[Finite ι]` present in each | true | none |
| 1.3 `tendsto_growthRate` | Entropy roadmap §3.2 | `log β(n)/n → v` there; `ω = exp v`; `k = 2`: `log 3` and `3` | same statement | R01 |
| 1.3 `one_lt_growthRate_iff` | `ω > 1`; finite `G` | `β(Cn) ≥ ω^{Cn} ≥ 2ⁿ` for `ω^C ≥ 2`; converse `ω ≥ 2^{1/C}`; finite: `1` and false | iff holds | none |
| 1.3 `hasExponentialGrowth_of_subgroup` | `K` not finitely generated; `G` not | predicate false on each; `[Group.FG G]` present | true | none |
| 1.4 `growth_freeAbelian`, `growthEquiv_pow_iff` | `d = 0, 1, 2`; `d < e` | `1 ≤ 1 ≤ 1` (`n / 0 = 0`); `2n+1`; `(n+1)^e ≤ C(Cn+1)^d` fails | true | none |
| 1.4 `sphereGrowth_freeGroup`, `growthRate_freeGroup` | `k = 0, 1, 2` | `0 = 0·0ⁿ` in `ℕ`; `2`; `4·3ⁿ`; rate `2k − 1`, `−1` at `k = 0` excluded | true | none |
| 2.1 `mk_growth_mul`, radius, Checks | `ℤ` with `(2, 3)`; infinite `G` | `1 + 3X + 4X² − 2X³`; radius `min(r, 1) = 1/ω` and `σ(n) ≥ 1` | as stated | none |
| 2.2 `growthSeries_prod`, `growthSeries_coprod` | `ℤ²`; `ℤ/2 * ℤ/3`; trivial `H` | `1, 4, 8, 12`; `S_G + S_H − S_G S_H = 1 − 2X²`; `S = S_G` | as stated | none |
| 2.3 free and free abelian series | `k = 0, 1`; `d = 0, 1` | coefficient `(2k−1)^{n−1}·2k`; `k = 0`: `1·(1 + X)`; `1 = 1` | true | none |
| 3.1 cone recursion, `finite_range_cone_iff` | `ℤ`, `F_k` (`k = 0` too), `ℤ²` | `|g|+1+|h| ≤ |g|+|sh| ≤ |g|+1+|h|`; 3, `2k+1`, 9 cones; left quotients are cones plus possibly `∅` | true | none |
| 3.2 `isRational_languageGrowthSeries`, Checks | all words; `{aⁿbⁿ}`; no `aa` | `(1 − mX)⁻¹`; `(1 − X²)⁻¹`; `1, 2, 3, 5` | as stated | none |
| 3.3 normal forms, Check | geodesic words of `ℤ²` | `4·2ⁿ − 4`: `4, 12, 28` against `4, 8, 12` | as stated | none |
| 3.4 hyperbolic groups | `ℤ²`; Lean four-point pairing | pairs `(wx, yz)`, `(wy, xz)`, `(wz, xy)` as in Dictionary §3.1; `ℤ²` has 9 cones, not hyperbolic | consistent | none |

- Downstream use: quasi-isometric groups have equivalent growth functions (Summary), 4 clauses: growth function → §1.1; `≃` → §1.2; quasi-isometry of groups → CoarseGeometryOfGroupsDictionary §1.4; finite families → Conventions. The one-map form is stated in Lean and implies it.
- Downstream use: a hyperbolic group has a rational growth series for every finite family (Summary), 4 clauses: series → §2.1; rational → ClassicalArithmeticCompletion §2.26; hyperbolic → Dictionary §4.1 with HyperbolicGroups §4.1 for the family; family → a variable. Stated as `isRational_growthSeries_of_fourPoint`.
- Downstream use: exponential growth passes from subgroups (ThompsonGroupF §4.5 on main, LamplighterGroups §4.1), 3 clauses: predicate → §1.3 `HasExponentialGrowth`; comparison → §1.2; finite generation of the ambient group → `[Group.FG G]`. In the file, elaborates.
- Source locators checked against the text: 1 (neumannShapiro95, arXiv v1, §4, proof of Proposition 4.2: neumannShapiro95 lines 359–377); 11 could not be read.
- Library declarations opened at the pin: `Group.Generators`, `map`, `map_val` (`Mathlib/GroupTheory/Generators.lean`); `wordLength`, `IsGeodesic`, `wordLength_le_iff`, `wordLength_mul_le` (`Mathlib/Geometry/Group/WordMetric.lean`); `wordProd`; `Finset.add_one_le_card_pow`; `Submultiplicative`, `.tendsto_lim`, `.lim_le_rpow` (`Mathlib/Analysis/Subadditive.lean`); `Language.isRegular_iff_finite_range_leftQuotient`; `Language.IsRegular`; `FreeGroup.norm`; `Group.FG`; Tau Ceti `Monoid.CoprodI.boolEquivCoprod`.
- Cross-roadmap citations resolved: 12 (table above), plus ThompsonGroupF §4.5 and AsymptoticDimension on main, RightAngledArtinGroups §4.1 and LamplighterGroups §4.1 at their open heads, citing §§1.1, 1.3, 1.4, 2.1, 2.2 here.
- Dependency check: `depcheck: 52 roadmaps, 176 edges, 0 problem(s)`. Section check: ten citations reported as unresolved, no cycle, no section without a needs line.
- Elaboration: 26 `sorry` warnings and nothing else. One-tactic probe (`rfl`, `simp` with the definitions unfolded, `infer_instance`, `exact?`) on a copy: none of the 26 theorems closed. The 38 elaborated signatures were compared with the README; none lost a binder.
- Nothing outside the roadmap folder changes.

Overlap check: read HyperbolicGroups, RightAngledArtinGroups, EndsOfGroups, DehnFunctions, QuasiIsometries, LamplighterGroups, AsymptoticDimension, CoarseGeometryOfGroupsDictionary, ThompsonGroupF, and by object EntropySpeedAndLiouvillePropertyOfRandomWalks and GromovHyperbolicGroups; the growth exponent and its limit are owned by EntropySpeedAndLiouvillePropertyOfRandomWalks on main (R01); word metrics, quasi-isometry of groups and hyperbolic groups by CoarseGeometryOfGroupsDictionary, cited; growth functions and their comparison, growth types, growth series, cones and the rationality theorems are owned here alone (GromovHyperbolicGroups uses cone types inside a proof route and states no target on them).

Source independence: 5 passages compared with 1 source (the arXiv text of neumannShapiro95, §4), none shared; largest share clayMargalit17, 9 of 14 locators; its text and contents could not be read, so the arrangement was not compared.

Research link: Cannon (1984) proved that hyperbolic groups have finitely many cone types and rational growth; Neumann–Shapiro (1995) extend regular geodesics and rational growth to geometrically finite hyperbolic groups; growth type is the invariant of Gromov's polynomial growth theorem. From the README's references and the arXiv text of Neumann–Shapiro, §4.

Scope: mainstream mathematics — geometric group theory. Headline sources: Clay–Margalit (eds.), Princeton University Press 2017; Cannon, Geom. Dedicata 16 (1984); Neumann–Shapiro, Invent. Math. 120 (1995); Bridson–Haefliger, Springer 1999. Verified: the Neumann–Shapiro arXiv text read; the others not readable, venues as their DOIs give them.

## Not verifiable

- clayMargalit17, Office Hour 12 (Theorems 12.1–12.3, Exercises 2 and 4–8, the introduction, §§12.3–12.4): no legal copy was found.
- bridsonHaefliger99, Chapter III.Γ, Theorem 2.18, and cannon84: paywalled.
- epsteinEtAl92, Proposition 2.5.11 and Theorem 3.4.5: the book was not readable.
- neumannShapiro95 in its published form: only the arXiv version, whose numbering the README uses, was read.
- The external formalisations that EntropySpeedAndLiouvillePropertyOfRandomWalks names (below, for the human reviewers) were not opened.

Automatic checks set aside as false positives: the section check's eight unresolved citations of CoarseGeometryOfGroupsDictionary, which is on main but absent at the branch's merge base; and its unresolved citations of QuasiIsometries §5.2 and HyperbolicGroups §4.1, which exist at the heads of the open pull requests that add those roadmaps, named in the description as dependencies.

## Source issues

- none

## For the human reviewers

- Not tested: the source with the largest share of the locators, clayMargalit17 (9 of 14), could not be read, nor its table of contents; wording and arrangement were not compared with Office Hour 12.
- Licence: EntropySpeedAndLiouvillePropertyOfRandomWalks/README.md on main reports `Group.Generators.growth` (facebookresearch/atlas-lean) and `Group.growthRate` (google-deepmind/formal-papers) as the same functions as `growth` and `growthRate` here; those repositories were not opened.
