# Review of L1MetricsAndTheCutCone (pull request #3350 at eee3af6)

**Verdict:** accepted

**Summary.** Accepted: this head repairs both findings of the previous review, and every statement, Check and route step survived recomputation, including the new closedness target 1.4 and the rewritten route of 3.2 (5005 sets, 4630 independent, 40 forms, 76 and 65 orbits, all recomputed exactly). There are two small corrections and two format notes, none blocking. The Deza–Laurent report still could not be read from a legal place, so its locators are unverified, and the licence and scope questions below are left for the human reviewers.

## C01 — The pinned Tau Ceti already has the separation that the README attributes to a newer commit, and the support-reduction step of 1.2–1.4

An implementer reads "Dependencies: Mathlib only" and, in the paragraph on prior formalization, that separating a point from a finitely generated cone without closedness needs Tau Ceti "newer than the commit pinned here". At the pin, `TauCeti.exists_nonneg_sum_smul_eq_zero_and_forall_coeff_add_dual_pos` (Tucker's theorem, `TauCeti/Geometry/Convex/Cone/Alternative.lean:159`, over any linearly ordered field) gives it directly: apply it to the fifteen cuts together with `−d`; either `−d` has a positive coefficient in the relation, so `d ∈ CUT(X)`, or the functional `y` has `y(δ_S) ≥ 0` for all `S` and `y(d) < 0`. That is the form `c` of 3.2, with no closedness and no Hahn–Banach. Likewise `TauCeti.exists_pos_sub_smul_nonneg_support_ssubset` (`TauCeti/Geometry/Convex/Cone/Relations.lean:45`) is the step "`λ − tμ` is a nonnegative representation with fewer terms" of 1.2, 1.3 and 1.4.

No stated result changes and the routes as written are sound. The smallest change: a `### From Tau Ceti` entry naming these two declarations, and in the Tau Ceti bullet of the prior-formalization paragraph a clause saying that at the pin Tucker's theorem already gives the separation of 3.2.

## C02 — Fact (b) of 3.2 needs "nonzero"

"A form in `D` that vanishes on nine linearly independent nonzero cuts is a positive multiple of a triangle form … or of a pentagonal form" (lines 273–275) fails for the zero form, which lies in `D` and vanishes on every cut. The use in (a) is unaffected: the forms produced there are nonzero (they span the annihilator of a hyperplane). Write "A nonzero form in `D` …".

## N01 — The prior-formalization paragraph dates itself

Commit hashes of outside repositories and "at commit 1170c0e of its main branch (newer than the commit pinned here)" (line 494) describe the moment of writing; after the next pin bump the sentence is wrong about the pin. Naming the declaration and file without the comparison to the pin would stay true.

## N02 — Two details of the Mathlib contract for 1.4

`LinearMap.isClosedEmbedding_of_injective` (`Mathlib/Topology/Algebra/Module/FiniteDimension.lean:568`) also assumes the target Hausdorff; the contract line omits it (harmless for `X → X → ℝ`). The cones `hull(T)` on linearly independent `T` in the route are Mathlib's `PointedCone.IsSimplicial` (`Mathlib/Geometry/Convex/Cone/Simplicial.lean:43`, with `IsSimplicial.hull` at :49); the route could name it.

## Earlier findings

- R01 (the examples do not separate hypermetric from `ℓ¹`): repaired. The Summary now reads "so the second implication of the chain is strict, and the triangle inequality does not imply negative type" (lines 21–22); 3.4 states three distinct classes among semimetrics and that hypermetric and `ℓ¹`-embeddable coincide on at most five points (lines 324–326), proved in the Examples of Layer 3 (lines 344–351; recomputed: `Q = 2(L − R)`).
- R02 (`λ > 0`): repaired. Line 268 has "`≥ 0` (for `λ = 0`, `e′ = e`)", and the case is a Check (lines 291–295; recomputed: eight zero cuts of rank 8, `e(δ_{{2,4}}) = 0`, `c(δ_{{2,4}}) = 2`).
- C01 (closedness as a target): repaired, 1.4 with `isClosed_cutCone`; 3.2 and 4.3 point at it.
- C02 (the enumeration in 3.2): repaired in substance. (b) is a stated fact with the enumeration as its Check and a reduction to 65 orbits.
- C03 (SecondOrderRandomFields, FactorRigidity): repaired, lines 452–455. C04 (description): repaired.
- N01 (namespace, docstring): repaired. N02: 3.1 now has a locator; 3.4 remains "(Proved here.)", which is accurate. N03: partly, see N01 above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.0 definitions | `X` empty, one point; asymmetric `d(0,1)=1, d(1,0)=2`; three points | one point: both classes `{0}`; asymmetric in neither; `δ_0+δ_1+δ_2 = 2` off diagonal, `f(i)=½eᵢ` gives `1` | determines the object | none |
| 1.1 Assouad–Deza | `X` empty; line distance, values `a_p < a_q` | cuts `Sⱼ` separate for `p ≤ j < q`; sum `a_q − a_p`; nonzero diagonal fails both sides | true both ways | none |
| 1.2 dimension | `n = 0, 1, 2, 3, 4, 5` | `N = 0, 0, 1, 3, 6, 10`; nonzero cuts `0, 0, 1, 3, 7, 15`, rank `N` | true | none |
| 1.3 rational | equilateral `1` on three points | perimeter `3` odd; `2d` by `100, 010, 001`; `N = 2` | true, `N ≥ 1` needed | none |
| 1.4 closedness | cone on `(1, 1/k)` in `ℝ²` | slopes fill `(0, 1]`; `(1, 0)` is a limit and not a member | true; Check true | none |
| 2.0 definitions | weights `1,1,−1`; `2,−1`; squared `1,1,4` | `2(d_xy − d_xz − d_yz)`; `−4d`; `Q = −2(∑bu)²`, `4 > 1+1` | Checks true | none |
| 2.1 | one cut, `β ∈ ℤ` | `Q = 2β(1−β)`: `0` at `β = 0, 1`, `−4` at `β = 2, −1` | true | none |
| 2.2 | `kb + e_{x₀}`; `X` empty | `k²Q(b) + 2k∑b_y d(x₀,y) ≤ 0`; empty: `Q = 0` | true | none |
| 3.1 four points | pairs `01, 23, 02, 13` symbolically; 4-point facets | each pair returns `d_ij`; 7 cuts, 21 five-sets all independent, 12 facet forms | true | none |
| 3.2 forward | cut with `a` of the `xᵢ`, `c` of the `yⱼ` | right − left `= (a−c)(a−c−1)`; values `0, 0, 2, 2, 6` for `a−c = 0, 1, 2, −1, 3` | true | none |
| 3.2 (a) | both-sign case; one-sign case with `λ = 0` | positive set shrinks by ≥ 1 in each summand; example: 8 zero cuts, rank 8, `min e/c = 0` | sound | none |
| 3.2 (b) | all nine-sets of the 15 cuts; zero form | 5005 sets, 4630 independent, 40 forms = 30 + 10; 76 orbits, 65 independent; forms in 2 orbits; zero form fails | true for nonzero forms | C02 |
| 3.2 separation | Tucker at the pin on cuts and `−d` | `x_d > 0` gives `d ∈ CUT`; `x_d = 0` gives `y(d) < 0`, `y(δ_S) ≥ 0` | route input exists at pin | C01 |
| 3.3 `K₂,₃` | weights `3,3,−2,−2,−2`; pentagonal | `Q = 2(18 + 24 − 36) = 12`; `8` against `6` | true | none |
| 3.4 `K₁,₁,₃` | points `(½,½,½,±½)`, `eᵢ`; weights `1,1,1,−1,−1` | squared distances `1, 1, 2` as required; `Q = 2(6+1−6) = 2`; pentagonal fails by `1` | true | none |
| Layer 3 Example (hypermetric = `ℓ¹`, ≤ 5 points) | `b = ∑e_{xᵢ} − ∑e_{yⱼ}`, repetitions | sum `1`; `Q = 2(L − R)`; `2, −1` gives `−4d` | true | none |
| 4.1 even cycles | `n = 0, 2, 4, …, 16` | `d = ∑_{i<k} δ_{Sᵢ}` holds for each; 4-cycle `= δ_{{0,1}} + δ_{{1,2}}` | true | none |
| 4.2 odd cycles | `n = 1, 3, …, 17` | perimeter of `0, k, k+1` is `n`; `∑δ_{Aᵢ} = 2d` for each; `n = 1` zero metric | true, `3 ≤ n` needed | none |
| 4.3 Euclidean | `p = 0`; three points of `ℝ²` | `d = 0`; `c = √(2/π)`; equilateral lies in `CUT` | true | none |
| Lean against README | 23 elaborated types | 13 theorems, 10 definitions; binders lost only where unused (`Fintype`, `DecidableEq` on predicates) | agree | none |

- Source locators checked against the text: 4 of M13 (Proposition 1.4.1, M13 line 409; Proposition 1.4.2, M13 line 476; Section 1.5, M13 lines 523–559; Section 2.5, M13 lines 1202–1244); 0 of DL93.
- Seeded sample: 1.1, 1.2, 4.3 checked against M13; 1.3, 2.0–2.2, 3.1–3.3, 4.1, 4.2 cite DL93 only (not readable) and were recomputed; 1.0, 1.4, 3.4 have no outside locator and were recomputed.
- Library declarations opened at the pin: 17 (the 14 the README cites, among them `LinearMap.isClosedEmbedding_of_injective` `Topology/Algebra/Module/FiniteDimension.lean:568`, `Set.Finite.isClosed_biUnion` `Topology/Basic.lean:185`, `PointedCone.mem_hull_set` `Geometry/Convex/Cone/Pointed.lean:195`, `geometric_hahn_banach_point_closed` `Analysis/LocallyConvex/Separation.lean:223`, `Convex.integral_mem` `Analysis/Convex/Integral.lean:56`; `PointedCone.DualFG` `Geometry/Convex/Cone/DualFinite.lean:45`, which has no `FG ↔ DualFG`; and the two Tau Ceti declarations of C01).
- Cross-roadmap citations resolved on main: 4 (KernelsAndSpectralMethods 5.1 and 10.3, SecondOrderRandomFields 5.2, FactorRigidity §4.1).
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Elaboration: `Suggested.lean` elaborates with `sorry` the only warning (13). One-tactic probe (`rfl`, `simp` with the ten definitions unfolded, `infer_instance`) closes none of the 13 theorems.
- Duplication: no closedness of finitely generated cones, cut semimetrics, hypermetric or negative type distances in the pinned Mathlib or Tau Ceti; no other roadmap, on main or open, states them.
- Automatic checks: all passed on this head.

Overlap check: the three closest-roadmap lists are empty; by object search read KernelsAndSpectralMethods, SecondOrderRandomFields, FactorRigidity: nothing shared (conditionally negative definite functions on `ℝ^d` and on groups are theirs; negative type of a distance on a finite set is owned here and the README says so).

Source independence: 6 passages compared with 1 source (M13: lines 409–441, 476–488, 489–498, 523–559, 1202–1244 against 1.1, 1.2, 1.4, 4.3 and two docstrings), none shared; largest share DL93, about 15 of 19 locators; contents compared with M13: independent (Layers 1–4 against its Sections 1.4, 1.5, 2.5, no run in common); the text and contents of DL93 could not be read.

Research link: 1.1 is the cut decomposition Matoušek 2013 uses for nonembeddability of expanders in `ℓ¹` (Section 3.6), and 1.2 underlies his Corollary 1.4.3; the cut cone is the subject of Deza–Laurent 1993. Rests on M13 as read and on the README's references.

## Not verifiable

- Every locator into DL93 (Propositions 2.5, 2.7, 2.8, 6.7, Theorem 2.11, Section 4.1.2 with (4.2)–(4.4), Lemmas 4.8–4.9, Theorem 4.20, Example 4.21, Remark 4.22 (i), Section 8.3 (iii)), the remark of 2.0 on how DL93 defines negative type, and the attribution of 3.2 to Deza 1960: the report's cited copy is on a host the sources service places in no licence class; a request for the text is recorded.
- The description's statement that Example 4.21 of DL93 prints the two distances of `K₂,₃` swapped: same reason, so no entry under source issues.
- The README's and the description's statements about outside Lean repositories (atlas-lean, lean-pool, math-proof/lemma and the others) and about Tau Ceti at a commit newer than the pin: not opened.

## Source issues

- none

## For the human reviewers

- **Licence.** DL93 is cited from `www.di.ens.fr/reports/1993/`, the issuing department's report server; the sources service has no licence class for that host, so the text was not read.
- **Licence.** The README (lines 462–501) describes files of atlas-lean (Apache-2.0 with a no-ML-training notice), lean-pool and math-proof/lemma (no licence stated) and says nothing is taken from them; those repositories were not opened.
- **Not tested.** DL93 carries about 15 of the 19 locators; neither its wording nor its table of contents was compared with the README.
- **Scope.** Both cited sources are unrefereed in the form cited (a 1993 technical report, 2013 lecture notes); the README cites no journal or book version of these results.
