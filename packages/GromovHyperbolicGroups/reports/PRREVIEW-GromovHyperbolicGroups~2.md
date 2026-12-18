# Review of GromovHyperbolicGroups (pull request #7168 at c9e85cc)
**Verdict:** needs changes

**Summary.** Changes are needed. Two `Suggested.lean` statements are false as written. The 2.1 bound lacks the geodesic-space hypothesis, and the 2.1 and 3.4 statements both fail for a negative Rips constant. Two Checks are false (1.2 and 11.5). The finite-presentability statement is an `instance` proved by `sorry`. Four headlines that can be stated at the pins are missing from `Suggested.lean`. The Švarc–Milnor, Morse, Dehn and centralizer theorems also have owners in two open roadmaps. A converse that RelativelyHyperbolicGroupsAndDehnFilling takes from 5.2 has no owner, and one supplier section is cited for an object it does not define. There are ten small corrections and three format notes. The humans decide what becomes of the HyperbolicGroups and QuasiIsometries pull requests.

## R01 (P2) — The Lean form of 2.1, `infDist_geodesic_le`, drops the geodesic-space hypothesis and is false without it

The README states the bound "for a Rips `δ`-hyperbolic geodesic space" (2.1, line 359), and the docstring says the same. The signature (`Suggested.lean`, lines 292–294), however, assumes only `[PseudoMetricSpace X]` and `IsRipsHyperbolicWith X δ`, so an implementer is asked to prove a false statement.

Counterexample: in `ℝ²`, take `X = {p} ∪ [x, y]` with `p = (1, 1)`, `x = (0, 0)` and `y = (2, 0)`. No geodesic segment leaves the isolated point `p`. Every geodesic triangle is therefore degenerate inside the segment or constant at `p`, so `X` is Rips `0`-hyperbolic. For the straight segment, `infDist p [x, y] = 1`, while `(x|y)_p + 0 = (√2 + √2 − 2)/2 = √2 − 1 ≈ 0.414`. DK18's Lemma 11.22 holds for geodesic spaces only: its proof uses the triangle `T(p, x, y)`. The fix is to add `[IsGeodesicSpace X]` to the signature. A copy of the file with that binder elaborates.

## R02 (P2) — The statements of 2.1 and 3.4 are false for a negative Rips constant, since Rips hyperbolicity does not force `δ ≥ 0`

`IsRipsHyperbolicWith X δ` uses `Metric.cthickening δ`, which for `δ < 0` is the closure (the Dictionary notes this in its §3.3 Check). In `ℝ`, a geodesic segment from `x` to `y` has the interval between them as its image. Every side of a triangle lies in the union of the other two, so `ℝ` is Rips `δ`-hyperbolic for every real `δ`.

Take `δ = −1`, `k = 1 > −8` and `c = id` on `[0, 1]`. Then `IsLocalGeodesic c 0 1 1` holds, but the conclusion of `IsLocalGeodesic.isQuasiIsometricEmbedding` (`Suggested.lean`, lines 326–330) requires `0 ≤ 2δ = −2` at `s = t`. An `example` added to a copy of the file derives `False` from that conclusion. In 2.1, `ℝ` with `δ = −1` gives `d(p, [x, y]) = (x|y)_p > (x|y)_p − 2`.

The README's standing hypotheses for Layers 2 and 3 (lines 342 and 479) and the 3.4 statement (line 549) carry no sign condition. DK18's Theorem 11.45 assumes `δ > 0`. The fix is to add `0 ≤ δ` to the standing hypotheses of Layers 2–3 and `(hδ : 0 ≤ δ)` to both theorems.

## R03 (P2) — Finite presentability is an `instance` proved by `sorry`

Lines 422–424 declare `instance (priority := 100) IsHyperbolicGroup.isFinitelyPresented … := sorry`. `Suggested.lean` may contain no `def`, `instance` or `opaque` whose body is `sorry`. A sorried instance is also used by instance search in every statement after it.

The statement follows in two lines from `exists_isDehnPresentation` and Mathlib's `Group.Presentation.isFinitelyPresented`; a copy of the file proves it that way. The fix is to make it a `theorem`, or to delete it as a corollary of the Dehn-presentation statement.

## R04 (P2) — The fourth Check of 1.2 is false: for `r = 1` the set `S` contains the swap

The Check (lines 212–213) puts `ℤ × ℤ/2` on `ℝ × {0, 3}` with `R = 1` and `r = 1`, and claims that `S` lies in `ℤ × {0}`. By 1.2, `B = B̄(x₀, 2R + r) = B̄((0, 0), 3)`, which contains `(0, 3)`. The swap `(0, 1)` sends `(0, 3)` to `(0, 0) ∈ B`, so `(0, 1) ∈ S`. More generally `(n, 1) ∈ S` for `|n| ≤ 3`, so `S` generates the whole group.

To get the example that was intended, put the lines at distance 4 (`ℝ × {0, 4}`), or take `R = ½`, so that `B̄(x₀, 2R + r)` misses the second line.

## R05 (P2) — The second Check of 11.5 is false: with both inclusions the identity, `C` is the whole factor and so is malnormal

Lines 1572–1573 say that, in `ℤ ∗_ℤ ℤ` with both inclusions the identity, `C` "is not almost malnormal in either factor". Here `C = A`, so no `g ∈ A ∖ C` exists. `C` is therefore almost malnormal, and even malnormal (`TauCeti.IsTISubgroup` holds vacuously). The hypothesis of the corollary holds, and the Check shows nothing about necessity.

A true Check of the same kind would use the Klein-bottle group `ℤ ∗_{2ℤ} ℤ = ⟨a, b | a² = b²⟩`. Its edge group `2ℤ` is not almost malnormal in either factor, and the group contains `ℤ² = ⟨a², ab⁻¹⟩`, so it is not hyperbolic. That shows the hypothesis cannot simply be dropped.

## R06 (P2) — Four headline theorems that can be stated at the pins are missing from `Suggested.lean`, and the module docstring does not call them unstatable

The summary's headlines include the following, none of which `Suggested.lean` states:

- *Local-to-global* (3.4): `k`-local `(L, C)`-quasi-geodesics are global quasi-geodesics. Only local geodesics are stated.
- *The boundary of `ℍⁿ`* (4.5): `∂ℍⁿ ≃ₜ Sⁿ⁻¹`, through `TauCeti.UpperHalfSpace`. Only `UpperHalfPlane` is stated. GeometricallyFiniteKleinianGroups builds `∂ℍ³ ≃ₜ Ĉ` on this statement.
- *Type `FP_∞`, and `FL` when torsion-free* (5.4). The pinned Tau Ceti has `TauCeti.IsOfTypeFPn` and `TauCeti.IsOfTypeFL` (`TauCeti/RepresentationTheory/Homological/FinitenessConditions/Basic.lean`).
- *Bowditch's identification* (7.6): "the space being equivariantly its boundary". `isHyperbolicGroup_of_isUniformConvergenceAction` stops at "hyperbolic and not virtually cyclic".

The docstring's list (lines 32–52) names none of these as unstatable. In a copy of the file, the local-to-global statement (quantifiers `∀ δ L C, ∃ k L' C'`), the `UpperHalfSpace` boundary statement and Bowditch's identification all elaborate. The identification is written with an existential action compatible with left multiplication, in the pattern of `exists_isUniformConvergenceAction`, and an `IsHomeomorph` equivariant map `Y → WordBoundary P`. The fix is to state the four, or to name in the docstring any of them that turns out not to be statable, with the carrier it lacks.

## R07 (P2) — The theorems of Layers 1, 3, 5 and 6 have a second owner in two open roadmaps, and calling those roadmaps superseded does not settle ownership

HyperbolicGroups (#6802, its README line 522, "Owned here") owns the Morse lemma, quasi-isometry invariance, Dehn presentations, the word problem, undistorted cyclic subgroups, centralizers and the absence of `ℤ²`. Here these are 3.2, 3.3, 5.1–5.3, 6.1 and 6.2. QuasiIsometries (#6800, its README line 657) owns coarsely geodesic spaces, the Milnor–Schwarz lemma and the finite-index, free-group and `ℤⁿ` consequences, which are 1.1, 1.2 and 1.4 here. CoarseGeometryOfGroupsDictionary on main also routes the Švarc–Milnor lemma, the Morse lemma and quasi-isometry invariance to those two roadmaps (its README, lines 1329–1330).

The README calls HyperbolicGroups superseded and consumes neither roadmap (lines 1681–1698). As things stand, each of these objects has two planned owners. The two plans also use different conventions: QuasiIsometries has its own constants, while this roadmap uses the Dictionary's.

The repair is one owner per object. One option is for the maintainers to close HyperbolicGroups and QuasiIsometries, or narrow them to what this roadmap does not state; the paragraph here then stays as credit. The other is for this roadmap to cite their sections. The choice is not the author's alone (see below).

## R08 (P2) — The converse "linear isoperimetric inequality implies hyperbolic" is cited from 5.2 by a consumer, but 5.2 does not state it and the Scope excludes it

RelativelyHyperbolicGroupsAndDehnFilling, §8.2 (its README at #7204, line 738, with its *Needs:* line 744), bounds the hyperbolicity constant of filled cusped spaces by "a linear isoperimetric function with bounded relator length". It cites "BH III.H.2.9, through GromovHyperbolicGroups §5.2". 5.2 (lines 779–789) proves only the forward direction: hyperbolic implies Dehn implies linear isoperimetric. "Not treated here" (line 1710) excludes "the subquadratic isoperimetric characterization". The statement that the Dehn-filling theorem rests on therefore has no owner.

The natural owner is this roadmap, since the statement is about absolute hyperbolicity. The fix is to add a target to 5.2: a coarsely simply connected geodesic space, or a finite presentation, with a linear isoperimetric function is hyperbolic, with `δ` bounded in terms of the constant and the relator length (BH III.H.2.9; DK18, Theorem 11.181, qualitatively). "Not treated here" should then be narrowed to the subquadratic gap. Alternatively, the consumer states the result and stops citing 5.2.

## R09 (P2) — 5.4 cites FinitenessAndDualityOfGroups §4.4 for the Euler characteristic, which that section does not define

5.4 (lines 858–860) refers to "the Euler characteristic of FinitenessAndDualityOfGroups §4.4", and the supplier contracts (lines 1819–1820) list "§4.4 Euler characteristics". On main, §4.4 defines virtual finiteness types and finite homological type. The Euler characteristic `χ(G) = χ_ℚ(H)/[G : H]` is in §8.4, with `χ_ℚ` in §8.3 and the conventions in its Conventions.

The fix is to cite §§4.4 and 8.4 (finite homological type, then `χ`) in 5.4, in its *Needs:* line (line 872) and in the contracts.

## C01 — Many backticked names in the README are this roadmap's own but are not declared in `Suggested.lean`, or are declared under another name

A reader cannot match the prose to the Lean statements. The README uses one name where `Suggested.lean` uses another in these cases:

- `isQuasiconvex_sup_of_far` / `gitik_ping_pong`
- `IsLocalGeodesic.isQuasiGeodesic` / `IsLocalGeodesic.isQuasiIsometricEmbedding`
- `Group.isHyperbolic_iff` / `isHyperbolicGroup_iff`
- `isHyperbolic_of_isUniformConvergenceAction` / `isHyperbolicGroup_of_isUniformConvergenceAction`
- `Group.IsHyperbolic.computablePred_wordProd_eq_one` / `computablePred_wordProd_eq_one`
- `P.IsDehn` / `IsDehnPresentation`
- `Subgroup.IsUndistorted` / `IsUndistorted`
- `Subgroup.height` / `height`

These names are declared nowhere: `local_to_global`, `QuasiIsometry.boundaryHomeomorph`, `isHyperbolic_of_hallways_flare`, `IsThinHyperbolicWith`, `IsInsizeHyperbolicWith`, `IsQuasiconvexSet`, `cayleySerreGraph`, `Presentation.area`. Use one name for each object, and write proposed names in prose.

## C02 — The converse in 7.1 is attributed to DK18, Theorem 11.135, which states the forward direction for quasi-actions

DK18, Theorem 11.135 (p. 412) says that a geometric quasi-action extends to a uniform convergence action when every point is an `R`-centroid. The README's converse (uniform convergence plus the centroid hypothesis implies geometric, line 1036) is the second half of the proof of Theorem 11.132. That theorem's printed statement omits the centroid hypothesis, and the README's own tripod Check shows the hypothesis is needed (see Source issues). Cite the proof of Theorem 11.132 with the added hypothesis.

## C03 — Constants and locators in 4.1 do not match DK18 and mix the Gromov constant of Layer 4 with DK18's Rips constant

- "At most `8δ` eventually uniformly (DK18, Lemma 11.75)": the lemma gives `2δ` for every `t`, with `δ` the Rips constant.
- The `5δ`-thin ideal triangles and `60δ` centroids (Exercise 11.86, Corollary 11.89; also used in 7.1) are for the Rips constant. Layer 4's `δ` is Gromov's (line 581); with it the cited results give `15δ` and `180δ`, by the Dictionary's `3δ`.
- Geodesic lines between distinct boundary points are DK18's Lemma 11.83 (visibility), not Lemma 11.74, which gives rays only.

Say which `δ` is meant, and adjust the locators.

## C04 — The module docstring of `Suggested.lean` names no headline as unstatable

The docstring should name the ones that are. Examples are the Bestvina–Feighn theorem for graphs of groups with flaring hallways (11.4: hallways live in `X_P`, which is not at the pins) and the malnormal core and induced peripheral structure (9.4), each with the carrier it lacks.

## C05 — Three Lean statements are narrower than their README sections without saying so

- `nonempty_homeomorph_wordBoundary_freeGroup` is rank 2 only, while 4.5 has rank `n ≥ 2`. It is statable with `FreeGroup (Fin k)` and `2 ≤ k`.
- `isUndistorted_of_of_isUndistorted_base` (11.1) and `exists_isQuasiconvex_base_iff_height_lt_top` (11.6) are amalgams only, while the README has graphs of groups and HNN extensions. Tau Ceti's `TauCeti.GraphOfGroups` and Mathlib's `HNNExtension` carry the general forms.

Either state the README's generality, or say in the docstrings that these are the special cases tested.

## C06 — `visualMetric_topology_eq` follows from the definition of `IsVisualMetric` alone

The two-sided bounds give `ρ₂ ≤ (ρ₁/k₁)^{ε₂/ε₁}` and the reverse, so the hypotheses `hX`, `ProperSpace` and `IsGeodesicSpace` are unused. As a target it asks for little. Mark it as a sanity check of the definition, or drop the unused hypotheses.

## C07 — Three named consumers and owners exist nowhere

CubulatedHyperbolicGroupsAreVirtuallySpecial (Summary line 66, consumers lines 1623–1626, and the Scope, line 1677, which gives it "Agol's Lemma 4.1 itself and Theorem 3.1 itself"), SeifertFiberedSpacesAndGraphManifolds and HyperbolizationOfHakenManifolds (line 1627) are not on main, not open and not on the board. The pull request's description also says the roadmap "feeds … CubulatedHyperbolicGroupsAreVirtuallySpecial". Say that these are planned and outside this roadmap, or drop them.

## C08 — The last two Checks of 4.3 and the consumer entry on line 1630 misdescribe GeometricTopology §7.2 and TeichmullerGeometry §5.2

Both roadmaps are on main and state their own boundary extensions; neither cites this roadmap. GeometricTopology §7.2 derives the extension through its own Morse lemma in `ℍⁿ`, and TeichmullerGeometry §5.2 needs only its own §§4.2, 4.5 and 5.1. The two Checks are not checks either. Rephrase them as comparisons: these are special cases that the general extension in 4.3 covers.

## C09 — The Check of 7.4 pairs cylinder sets with their complements, which are not annuli under the definition just given

7.4 asks that the complement of `A⁻ ∪ A⁺` be nonempty. The intended system is the pairs `(C_{wx}, ∂F ∖ C_w)`, for reduced words `wx` extending `w` by one letter.

## C10 — 2.1 says that BH III.H.1.17's "constants are the ones pinned" but states no constants

An implementer cannot tell which linear changes of constant are asked for. Write them in the statement.

## N01 — Pull-request numbers, URLs and process wording appear in the README and in two docstrings

In the README they are at lines 160, 191, 225, 235, 251, 264, 290, 453, 1681–1707, 1790 and 1889–1893 ("open pull request", "Prior art and overlap"); in `Suggested.lean` at lines 272 and 299. Cite roadmaps by name and section; the credit can stay as prose.

## N02 — Three library names do not resolve as written

At the pins, `TauCeti.FreeGroup.injective_lift_of_ping_pong_pair` and `…_zpow` are `FreeGroup.injective_lift_of_ping_pong_pair` and `FreeGroup.injective_lift_of_ping_pong_zpow`. `HNNExtension.ReducedWord` is `HNNExtension.NormalWord.ReducedWord`. The `IsOfTypeFPn` of 5.4 is Tau Ceti's `TauCeti.IsOfTypeFPn`.

## N03 — Twelve theorem signatures install the word metric with `letI := P.normedGroup`

The statements are correct. They would read more uniformly with the Dictionary's type-synonym convention or a named local instance.

## Questions for the author

- 11.5 extends the malnormal-amalgam corollary to almost malnormal edge groups, and 11.6 the height statements, on the authority of Kapovich 2001. Which statement of that paper is meant, with its hypotheses (torsion, almost malnormality in one factor or both)? The text could not be read legally.
- 2.2 cites Ghys–de la Harpe, Chapitre 2, for the tree approximation with error `2δ′⌈log₂ n⌉` for `n` points plus a base point. Does the source count the base point among the `2^k + 1` (or `2^k + 2`) points? The text could not be read legally.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.2 Švarc–Milnor bounds | chain of `n ≤ L·d + C` steps; generator moves `x₀` | `\|g\| ≤ L·d(x₀,gx₀)+C`; `d(x₀,sx₀) ≤ 2(2R+r)` | holds | none |
| 1.2 Check `ℝ × {0,3}` | `R = r = 1`, `B = B̄(x₀,3)` | `(0,3) ∈ B`, swap sends it to `(0,0)`; `(n,1) ∈ S` for `\|n\| ≤ 3` | Check false | R04 |
| 1.3 Cayley realization | `ℤ/3`, `ℤ/2` and `ℤ` with `(1)` and `(1,1)` | circle of length 3, midpoint at `3/2`; `ℤ/2` circle of length 2; transfer `δ+3` from `4·½` moves | holds | none |
| 2.1 Lean bound | `{(1,1)} ∪ [(0,0),(2,0)]`, `δ = 0`; `ℝ`, `δ = −1` | LHS `1` vs RHS `√2−1`; `(x\|y)_p` vs `(x\|y)_p − 2` | false | R01, R02 |
| 2.3 quasiconvexity | DK18 Def. 11.47, items 1–2, Ex. 11.48, Lemma 11.53 | balls `δ`; union `R₁+R₂+δ`; hulls `2δ`; projection `(2, 2R+9δ)` | matches | none |
| 2.4 `ℍ` is `log 24`-hyperbolic | cosh bounds; quasi-ultrametric `M` | `cosh d ∈ [M²/2ab, 3M²/2ab]`; product constant 4 (four cases); `δ = log4+log3+log2` | holds | none |
| 3.2 Morse lemma | DK18 Thm 11.40; `L ≤ 0`; `C < 0` | `D(L,A,δ)` before `X`; degenerate `L, C` force bounded or empty domains | holds | none |
| 3.4 local geodesics | `ℝ`, `δ = −1`, `k = 1`, `c = id`; circle of length `ℓ` | needs `0 ≤ −2`; circle is `(ℓ/2)`-local, `ℓ/4`-slim | false for `δ < 0` | R02 |
| 4.1 boundary | DK18 Lemmas 11.74–11.76, 11.103, Thm 11.104, Ex. 11.86, Cor. 11.89 | bijection and homeomorphism hold; Lemma 11.75 gives `2δ`, not `8δ` | true, locators off | C03 |
| 4.3 extension | DK18 Thm 11.108; `n ↦ n`, `x ↦ −x` | functoriality and closeness match; swap of `±∞` | holds | none |
| 4.4 boundary of a group | DK18 Lemma 11.130; `D∞`; cone types of `ℤ` | `0, 2` or continuum; kernel `⟨r⟩` infinite when `\|∂\| = 2`; three cone types | holds | none |
| 5.2 Dehn | DK18 Lemma 11.150; `⟨a \| a²⟩`; `[aⁿ,bⁿ]` | `12δ` relators; `u = aa, v = []`; area `n² > 4n` for `n ≥ 5` | holds | R03 |
| 5.4 Rips complex | faces of `ripsComplex x (d/2)`; `ℤ/2` face `{1,s}` | diameter `≤ d`; Lean `12(δ+3)+2 = 4·3(δ+3)+2`; sign module | holds | R09 (citation) |
| 6.1, 6.3 Checks | `F(a,b)`; `D∞` | `τ(ab) = 2`, `τ(aba⁻¹) = 1`; `s rᵐ s⁻¹ = r⁻ᵐ` | holds | none |
| 6.4 independent loxodromics | `h ∉ E(g)`; `a, b` and `a, a²` in `F₂` | fixed pairs `{g^±}`, `h{g^±}` disjoint; `N = 1` works for `a, b` | holds | N02 |
| 7.1 Freden–Tukia | DK18 Thm 11.132; trivial group on three rays | 6 triples, compact, properly discontinuous; tripod unbounded | forward holds; printed converse false | C02 |
| 7.2 Tits alternative | DK18 item 4 after Problem 11.127; `PSL(2,ℤ)`; `ℤ × ℤ/2` | squares of the two unipotents generate `F₂`; `ℤ × ℤ/2` hyperbolic | holds | none |
| 7.6 Bowditch | DK18 Thm 11.134; finite `G` | homeomorphism `Z → ∂G` stated there; `Θ₃` not compact for infinite perfect `Y` | Lean omits identification | R06 |
| 8.2 limit sets | normal closure `N` of `a`, `⟨b⟩` | `N ∩ ⟨b⟩ = 1`, `ΛN = ∂F₂` | Check holds | none |
| 9.1 height | AGM16 Def. 3.23, Lemma 3.24; `N` in `F₂`; Lean `n = 0` term | left cosets; `bⁱN` distinct, height `∞`; empty meet `= G` gives `0` | holds | none |
| 9.2 finite height | Agol Cor. A.33 | quasiconvex implies finite height (Agol cites GMRS) | holds | none |
| 9.4 malnormal core | Agol Def. A.5, Remark A.6; `H = ⟨a, bab⁻¹⟩` | height 2; `D = {⟨a⟩, ⟨bab⁻¹⟩}`; `P = {⟨a⟩}` | holds | none |
| 10.1 Gitik | Thm 1 with `H₁ = H`, `K₁ = K`; `ℤ`, `2ℤ`, `3ℤ` | length condition equivalent to distance from `L` (cosets, inverses); `d(2, 6ℤ) = 2` | holds | C01 (name) |
| 10.2 conjugate free products | `F₂`, `H₀ = H₁ = ⟨a⟩`, `F = {b}`; `F₂ × ℤ/2` | `⟨a, b⁻³ab³⟩` free, `b` excluded by exponent sum; central `ℤ/2` blocks a free product | holds as stated | none |
| 11.1 vertex groups | AGM16 Lemma 3.20; `BS(1,2)` | excursions lie in edge groups; `\|a^(2^k)\| ≤ 2k+1` | holds | C05 |
| 11.5 Check `ℤ ∗_ℤ ℤ` | `C = A` | no `g ∈ A ∖ C`: vacuously malnormal | Check false | R05 |
| 11.6 Mitra | Thm 4.6 (Proc. Indian Acad. Sci. 114, pp. 40, 48); double of `F₂` along `⟨a⟩` | equivalence for hyperbolic `G`; `F₃`, height 1 | holds | C05 |
| `visualMetric_topology_eq` | bounds only | `ρ₂ ≤ (ρ₁/k₁)^{ε₂/ε₁}` and the reverse | holds without `hX` | C06 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | CoarseGeometryOfGroupsDictionary §§1.2, 1.4 | main | yes | coarse Lipschitz maps, quasi-isometries; word metric `d_P` |
| 1.1 | QuasiIsometries §2.1 | #6800 head | credit only | chains and coarsely geodesic spaces; not a *Needs* (R07) |
| 1.2 | CoarseGeometryOfGroupsDictionary §§1.2, 1.4, 2.2 | main | yes | quasi-isometries; change of finite family is bi-Lipschitz; geometric actions |
| 1.2 | QuasiIsometries §§4.2–4.3 | #6800 head | credit only | generation and the lemma; not a *Needs* (R07) |
| 1.3 | PolyhedralAndCubicalComplexesDictionary §§2.2, 4.1, 7.3 | #6414 head | yes | string metric; dimension ≤ 1 complexes are Serre graphs; `d₁` combinatorial on vertices, `d₁ = d₂` in dimension 1 |
| 1.3 | CoarseGeometryOfGroupsDictionary §§1.4, 2.2, 3.1, 3.2, 3.3 | main | yes | `dist_cayleySimpleGraph`; geometric actions; Gromov's inequality; sequential boundary; Rips–Gromov comparison |
| 1.3 | HyperbolicGroups §2.1 | #6802 head | credit only | geometric realization of a graph; not a *Needs* (R07) |
| 1.4 | CoarseGeometryOfGroupsDictionary §§1.2, 1.4, 2.2 | main | yes | quasi-isometries; word metrics; finite-index subgroups act geometrically |
| 1.4 | QuasiIsometries §§5.3–5.4 | #6800 head | credit only | free abelian and free groups; not a *Needs* (R07) |
| 1.5 | CoarseGeometryOfGroupsDictionary §§1.2, 1.4 (Checks also §4.2) | main | yes | QI embeddings; change of generators; the `BS(1, 2)` and diagonal-of-`ℤ²` Checks are there |
| 2.1 | CoarseGeometryOfGroupsDictionary §§3.1, 3.3 | main | yes | slim triangles, Gromov's inequality, `isHyperbolicWith_three_mul`, `isRipsHyperbolicWith_three_mul` |
| 2.2 | CoarseGeometryOfGroupsDictionary §§3.1, 3.3 | main | yes | Rips constant and Gromov-form constant `δ'` |
| 2.3 | CoarseGeometryOfGroupsDictionary §§3.1, 3.3 (text also §4.2) | main | yes | Rips hyperbolicity; `IsQuasiconvex` named only for contrast |
| 2.4 | CoarseGeometryOfGroupsDictionary §§3.1, 3.3 | main | yes | four-point form (§3.1 API); slim triangles from Gromov's inequality (§3.3) |
| 2.4 | HyperbolicGroups §§1.2, 2.3 | #6802 head | credit only | first examples; the hyperbolic plane; not a *Needs* (R07) |
| 3.1 | CoarseGeometryOfGroupsDictionary §1.3 | main | yes | quasi-geodesics, not assumed continuous |
| 3.2 | CoarseGeometryOfGroupsDictionary §§1.3, 3.3 | main | yes | quasi-geodesics; the `t + sin t` Check is §1.3's |
| 3.3 | CoarseGeometryOfGroupsDictionary §§1.2, 3.1, 3.3 | main | yes | QI embeddings; Gromov hyperbolicity; Rips–Gromov for geodesic spaces |
| 3.4 | CoarseGeometryOfGroupsDictionary §1.3 | main | yes | quasi-geodesic inequalities, localized here |
| 4.1 | CoarseGeometryOfGroupsDictionary §3.2 | main | yes | `∂X`, its topology, rays and the map `∂_∞X → ∂X`; bijectivity is cited there, proved here |
| 4.2 | CoarseGeometryOfGroupsDictionary §3.2 | main | yes | extended Gromov product and Gromov topology |
| 4.3 | CoarseGeometryOfGroupsDictionary §§1.2, 3.2, 4.3 | main | yes | quasi-isometries; isometric action on `∂X`; `∂_S G`, whose cited statement is a target here |
| 4.3 | TeichmullerGeometry §5.2 | main | no | Check describes a consumer that uses its own §§4.2, 4.5, 5.1 (C08) |
| 4.3 | GeometricTopology §7.2 | main | no | Mostow rigidity there uses its own Morse lemma in `ℍⁿ` (C08) |
| 4.4 | CoarseGeometryOfGroupsDictionary §§1.4, 1.5, 4.3 | main | yes | word metric; `∂_S G`; §1.5 not visibly used by 4.4 |
| 4.5 | CoarseGeometryOfGroupsDictionary §§1.5, 3.2, 4.3 (Check also §4.1) | main | yes | ends as `SimpleGraph.end`; boundary; the `ℤ²` Check |
| 4.5 | GeometricTopology §7.1 | main | yes | closed hyperbolic manifolds are `ℍⁿ/Γ`, `Γ` torsion-free, cocompact, discrete |
| 4.5 | FuchsianOrbifolds §2.3 | main | yes | Poincaré's polygon theorem; regular `4g`-gon angle sum `4g·2π/4g = 2π` |
| 5.1 | CoarseGeometryOfGroupsDictionary §§1.4, 2.2, 3.1, 4.1 | main | yes | word metric; geometric actions; hyperbolic groups for some finite set; `ℤ²` Check |
| 5.3 | FreeGroupsAndLimitGroups §1.1 | main | yes | conjugacy by cyclic reduction and rotation |
| 5.4 | FinitenessAndDualityOfGroups §§1.2, 1.6, 4.1 | main | yes | `IsOfTypeFPn`; finite index; vcd |
| 5.4 | FinitenessAndDualityOfGroups §4.4 | main | no | §4.4 has finite homological type; `χ` is §8.4 (R09) |
| 5.5 | CoarseGeometryOfGroupsDictionary §1.4 | main | yes | word metric; finite balls |
| 6.1 | CoarseGeometryOfGroupsDictionary §§1.3, 4.2, 5.2 | main | yes | discrete quasi-geodesics; `IsQuasiconvex`; `IsLoxodromic` |
| 6.1 | FreeGroupsAndLimitGroups §4.6 | main | yes | its Check has `ℓ(ab) = 2`, `ℓ(aba⁻¹) = 1` |
| 6.2 | FreeGroupsAndLimitGroups §1.6 | main | yes | centralizer is the cyclic group of the maximal root |
| 7.1 | CoarseGeometryOfGroupsDictionary §§2.1, 2.2, 5.1, 5.2 (Check also §5.4) | main | yes | `IsCocompactAction`; geometric; convergence; conical; the free-group Check is §5.4's |
| 7.1 (text) | RelativelyHyperbolicGroupsAndDehnFilling §4.1 | #7204 head | yes | consumer owns the general case; not a *Needs* |
| 7.2 | CoarseGeometryOfGroupsDictionary §§5.1, 5.2 | main | yes | convergence actions; elliptic, parabolic, loxodromic (cited there) |
| 7.3 | CoarseGeometryOfGroupsDictionary §§5.1, 5.2 | main | yes | `limitSet`; dynamical conical points |
| 7.4 | CoarseGeometryOfGroupsDictionary §§2.1, 5.1 | main | yes | cocompactness on `distinctTriples` |
| 7.5 | CoarseGeometryOfGroupsDictionary §§3.1, 3.3 | main | yes | Gromov hyperbolic path metric |
| 7.6 | CoarseGeometryOfGroupsDictionary §§2.1, 5.1 | main | yes | cocompact convergence action on triples |
| 8.1 | CoarseGeometryOfGroupsDictionary §4.2 | main | yes | `IsQuasiconvex`; finite generation, bi-Lipschitz inclusion |
| 10.1 | FreeGroupsAndLimitGroups §4.5 | main | yes | one-edge graphs of groups are `Monoid.PushoutI` |
| 10.2 | FreeGroupsAndLimitGroups §§4.1, 4.2 | main | yes | graphs of groups and their `π₁` |
| 11.1 | FreeGroupsAndLimitGroups §§4.1, 4.2, 4.7 | main | yes | Bass–Serre tree |
| 11.2 | FreeGroupsAndLimitGroups §§4.1, 4.2, 4.5, 4.7 | main | yes | Bass–Serre tree; amalgams and HNN extensions |
| 11.3 | CoarseGeometryOfGroupsDictionary §1.4 | main | yes | change of finite generating family |
| 11.5 | FreeGroupsAndLimitGroups §§4.7, 4.9 | main | yes | Bass–Serre tree; elliptic–hyperbolic dichotomy |

- Downstream use: Agol's Lemma 4.1 ping-pong step (10.2; Summary and consumers), 7 clauses: non-elementary hyperbolic `G` → `IsHyperbolicGroup` and `¬ Group.IsVirtuallyCyclic` (5.1, Dictionary §4.1); quasiconvex `Hᵢ` → Dictionary §4.2; infinite index → Mathlib `Subgroup.index = 0`; finite `F ⊆ G ∖ H₀` → `Finset`; conjugates → `MulAut.conj`; quasiconvex join avoiding `F` → 10.2 (with 10.1, 8.4, 6.4); free product → Mathlib `Monoid.CoprodI.lift` (torsion-free; the general tree of finite edge groups is README only).
- Downstream use: RelativelyHyperbolicGroupsAndDehnFilling §8.2, uniform hyperbolicity of fillings, 4 clauses: relative Dehn function linear → that roadmap's §3.3; Osin's filling bound → its own source; coned-off isoperimetric bound → AGM09 Lemma 2.2 there; linear isoperimetric implies bounded `δ` → cited "GromovHyperbolicGroups §5.2", no provider (R08).
- Downstream use: GeometricallyFiniteKleinianGroups, `∂ℍ³ ≃ₜ Ĉ`, 3 clauses: `ℍ³` → Tau Ceti `TauCeti.UpperHalfSpace`; boundary and visual topology → Dictionary §3.2 and `IsVisualMetric` (4.2); `∂ℍⁿ ≃ₜ OnePoint ℝⁿ⁻¹` → README 4.5, absent from `Suggested.lean` (R06). The statement elaborates in a copy of the file.
- Downstream use: the induced peripheral structure (RelativelyHyperbolicGroupsAndDehnFilling §6.3), 3 clauses: almost malnormal collections → 9.1; finitely many minimal intersections → 9.3 (AGM09, Corollary 3.5); finite index in commensurators → 8.3. All are provided in the README, not in Lean (C04).
- Source locators checked against the text: 51. DK18: 33 (Lemmas 11.22, 11.53, 11.57, 11.74–11.76, 11.103, 11.105, 11.130, 11.150; Thms 11.40, 11.45, 11.49, 11.50, 11.104, 11.108, 11.132–11.135; others). AGM16: 3. Agol: 6. AGM09: 4. Mitra: 2. Gitik: 1. Halder–Sardar: 2.
- Library declarations opened at the pins: Mathlib `Geometry/Group/WordMetric.lean` (`normedGroup`, left-invariant `dist_eq_norm_inv_mul` in `Analysis/Normed/Group/Basic.lean`) and `GroupTheory/HNNExtension.lean`. Tau Ceti: `Topology/MetricSpace/Length.lean` (`IsGeodesicSegment`, `IsGeodesicSpace`), `CechRips/Basic.lean` (faces of diameter `≤ 2r`), `UpperHalfSpace/Distance.lean`, `SurfaceGroup/Basic.lean` (`Orientable g m`), `Amenable/Basic.lean`, `FreeGroup/PingPong.lean`, `FinitenessConditions/Basic.lean`, `GraphOfGroups/Basic.lean`. 70 names checked with `#check`; 3 do not resolve as written (N02).
- Cross-roadmap citations resolved: 35, in CoarseGeometryOfGroupsDictionary, FreeGroupsAndLimitGroups, FinitenessAndDualityOfGroups, GeometricTopology, FuchsianOrbifolds and TeichmullerGeometry (main), PolyhedralAndCubicalComplexesDictionary (#6414 head) and RelativelyHyperbolicGroupsAndDehnFilling (#7204 head).
- Elaboration: `lake env lean` on `Suggested.lean` gives 45 `sorry` warnings and nothing else. The elaborated types of all 78 declarations were compared with the README: no needed section binder is lost. A copy of the file extended by five statements (local-to-global, `∂ℍⁿ`, Bowditch's identification, the repaired 2.1 and finite presentability as a theorem) elaborates; the last is proved from `exists_isDehnPresentation`.
- Dependency check: `depcheck: 42 roadmaps, 140 edges, 0 problem(s)` (no UPWARD or CYCLE line). The supplier PolyhedralAndCubicalComplexesDictionary is earlier in the merge order.

Overlap check: read CoarseGeometryOfGroupsDictionary, FreeGroupsAndLimitGroups and FinitenessAndDualityOfGroups (main), and RelativelyHyperbolicGroupsAndDehnFilling, HyperbolicGroups, QuasiIsometries, CubicalHierarchiesAndCombination, GeometricallyFiniteKleinianGroups and CATZeroSpacesPartII (open). The coarse vocabulary is owned by the Dictionary and cited. Graphs of groups are owned by FreeGroupsAndLimitGroups, and finiteness types by FinitenessAndDualityOfGroups. Proper actions inducing convergence actions are owned by RelativelyHyperbolicGroupsAndDehnFilling §4.1, with the cocompact case here. Švarc–Milnor, the Morse lemma, QI invariance, Dehn presentations and centralizers have two owners (R07). "Linear isoperimetric implies hyperbolic" has none (R08).

Source independence: 17 passages compared with 7 sources (DK18, AGM09, AGM16, Agol, Mitra, Gitik, Halder–Sardar); no run of more than 4 shared words. The 9.4 construction follows Agol's Definition A.5 step by step, as the definition forces. The largest share is DK18, about 50 of 190 locators. Contents compared with DK18 Chapter 11 (§§11.1–11.16): independent. Layers 2–4 keep the order that the *Needs:* lines force (3.2 needs 2.1–2.2 and 3.1; 4.1 needs 3.2), with different sectioning (local geodesics are 3.4 here and §11.5 there). Layers 1 and 5–11 draw on DK18 Chapter 8, BH III.Γ, GMRS, Agol and Bestvina–Feighn.

Research link: Layers 9–11 are the hyperbolic-group inputs to Agol's proof of the virtual Haken conjecture (Agol, Doc. Math. 2013, with Groves–Manning): finite height (Corollary A.33, after Gitik–Mitra–Rips–Sageev 1998), the malnormal core (Definition A.5), the ping-pong step of Lemma 4.1 and Bestvina–Feighn in Theorem 3.1. This rests on Agol's text and the README's motivation.

Scope: mainstream mathematics — geometric group theory; headlines stated in Druţu–Kapovich, AMS Colloquium Publications 63 (2018, DOI checked), Gitik–Mitra–Rips–Sageev, Trans. AMS 350 (1998, DOI checked), Mitra, Proc. Indian Acad. Sci. 114 (header read), Bridson–Haefliger, Springer (1999); no cited author is the PR's author.

## Not verifiable

- Bridson–Haefliger (Springer, no open copy): I.1.9 (1.3), III.H.1.17 (2.1), III.H.1.6, 1.7 (3.2), III.H.3.21 (4.2), III.Γ.2.6, 3.23 (5.2, 5.4).
- Ghys–de la Harpe (Birkhäuser): Chapitre 2 (2.2), Chapitre 8 §3 and Corollaire 36 (4.4, 7.2).
- Gitik–Mitra–Rips–Sageev, Trans. AMS 350 (1998): the publisher's PDF was refused (HTTP 403); the MSRI preprint 1995-053 has an abstract page only. Affects Definitions 0.1–0.3, Lemma 1.2 and Theorem 2.2 (9.1, 9.2), and Lemmas 2.6–2.10 (8.2, 8.3).
- Bowditch, *Relatively hyperbolic groups* (IJAC 2012), Proposition 6.1 (7.2): publisher 403; the Warwick copy's URL does not name the author.
- Kapovich 2001 (IJAC, 11.5, 11.6): publisher 403, no arXiv version.
- Tukia 1994 and Bowditch 1999 (7.2): not fetched; outside the readable hosts tried.

Automatic checks set aside as false positives: the TeX-syntax hits at five places (the shadow topology in 4.1, the visual-metric bound in 4.2, the union in 8.4) all lie inside code spans, where ASCII is allowed. Five of the six "own name not declared" hits are CoarseGeometryOfGroupsDictionary's declarations in its `Suggested.lean`, cited as supplier names (`IsQuasiconvex.exists_prod_eq`, `isGeometricAction_iff`, `isHyperbolicWith_three_mul`, `isHyperbolicWith_two_mul_of_basepoint`, `isRipsHyperbolicWith_three_mul`).

## Source issues

- **Error** in DK18 at Theorem 11.132, p. 411: the source says that, for `|∂X| ≥ 3`, an isometric action is geometric if and only if the boundary action is a uniform convergence action. It should say that the converse needs every point of `X` to lie uniformly near a centroid of an ideal triangle; the trivial group on three glued rays fails it. Affects a stated result.
- **Error** in Halder–Sardar (arXiv:2506.20161v1) at Lemma 3.10: the source says that the limit set of every infinite subgroup (and, in (1), of every properly discontinuous group) is the minimal closed invariant subset. It should say non-elementary: for `H = ⟨h⟩`, `{h^{+∞}}` is a smaller closed invariant set. Affects a stated result.
- **Misprint** in DK18 in the remark after Theorem 11.49, p. 380: the source says the hyperbolicity of `Y` follows as in "Theorem 11.43"; it should say Corollary 11.43. Affects nothing.

## For the human reviewers

- Ownership (R07): HyperbolicGroups (#6802) and QuasiIsometries (#6800), by another author, own Morse, QI invariance, Dehn and Švarc–Milnor; the Dictionary on main (lines 1329–1330) routes these to them. Whether to close or narrow them is the maintainers' call.
- Licence: the README takes the proof that `ℍ` is `log 24`-hyperbolic and several Checks from HyperbolicGroups and QuasiIsometries, with credit (lines 452–453, 1690–1698); whether that reuse needs the other author's agreement is open.
