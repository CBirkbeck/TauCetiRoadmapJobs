# Review of L1MetricsAndTheCutCone (pull request #3350 at 0f903dd)

**Verdict:** needs changes

**Summary.** Changes are needed, for two false sentences; every stated theorem survived recomputation. The README says the two five-point examples make both implications of the chain `ℓ¹` ⇒ hypermetric ⇒ negative type strict, but by its own 3.2 hypermetric and `ℓ¹` coincide on at most five points; and one step of the route of 3.2 asserts `λ > 0` where `λ = 0` occurs. There are four small corrections and three format notes, none blocking. The Deza–Laurent report could not be read from a legal place, so its locators are unverified, and two licence questions are left for the human reviewers.

## R01 (P2) — The two five-point examples do not show that `ℓ¹` ⇒ hypermetric is strict, and on five points it is not strict

A reader takes from the Summary ("so both implications of the chain are strict", line 21) and from 3.4 ("the classes `ℓ¹` ⊂ hypermetric ⊂ negative type are distinct already among graph metrics on five points", lines 285–286) that some five-point distance is hypermetric and not `ℓ¹`-embeddable. None exists. A hypermetric `d` satisfies the triangle inequality (the Check of 2.0, with nonnegativity from the weights `2, −1`) and `Pentagonal d` (the weight that counts `x₁, x₂, x₃` with `+1` and `y₁, y₂` with `−1`, repetitions allowed, is integer of sum `1`, and the zero diagonal removes the repeated terms), so by 3.2 it lies in `CUT(X)` whenever `|X| ≤ 5`. The Scope section itself places the first failure of `CUT_n = HYP_n` at `n ≥ 7`. What the examples give: `K₂,₃` is a semimetric that is not of negative type (`Q = 12` at the weights `3, 3, −2, −2, −2`), and `K₁,₁,₃` is of negative type and not hypermetric (`Q = 2` at `−1, −1, 1, 1, 1`); the second implication is strict, and nothing in the roadmap separates hypermetric from `ℓ¹`.

The smallest change: in the Summary, "so the second implication of the chain is strict, and the triangle inequality does not imply negative type"; in 3.4, "the classes hypermetric ⊂ negative type ⊂ semimetric are distinct already among graph metrics on five points, while by 3.2 hypermetric and `ℓ¹`-embeddable coincide on at most five points". That last equivalence would also make a good stated corollary of 3.2.

## R02 (P2) — In the route of 3.2 the constant `λ` need not be positive

In the case `e ≥ 0` on all cuts the route sets `λ = min{e(δ_S)/c(δ_S) : c(δ_S) > 0}` and asserts `λ > 0` (line 245). The form `e` is only known to vanish where `c` does and not to be a multiple of `c`; it may vanish on a further cut. On five points, with pairs in the order `01, 02, 03, 04, 12, 13, 14, 23, 24, 34`, take `c = f₁ + f₂` with `f₁ = (−1, −1, 1, 1, −1, 1, 1, 1, 1, −1)` (pentagonal) and `f₂ = (−1, 0, 0, 1, 0, 0, 1, 0, 0, 0)` (triangle): the cuts on which `c` vanishes have rank `8`, `e = f₁` is admissible, and the minimum is `0`. The argument is unaffected, since for `λ = 0` the form `e′ = e` lies in `D`, is nonzero and vanishes on a cut where `c` is positive. Replace `> 0` by `≥ 0`.

## C01 — Closedness of `CUT(X)` is used by 3.2 and 4.3 but is not a target

The closedness argument stands inside the route of 3.2 and depends only on 1.2, yet 4.3 lists "3.2 (closedness of `CUT(X)`)" among its needs and Layer 4 depends on Layer 3 for it alone. An implementer of the Euclidean inclusion is thereby placed behind the five-point theorem, which it does not use. Stating "the cut cone of a finite type is closed in `X → X → ℝ`" as an item of Layer 1 (needs 1.2), and pointing 3.2 and 4.3 at it, removes the detour. No closedness statement for finitely generated pointed cones was found in the pinned Mathlib.

## C02 — The backward direction of 3.2 rests on solving 5005 linear systems

The route's last step identifies the forty extreme forms by running through all nine-element sets of cuts. The count is right (recomputed exactly: `5005` sets, `40` forms, `30` triangle and `10` pentagonal), but as written the proof is a machine enumeration, which the README otherwise keeps to its Checks. It would help to state what must be proved in a form a person can check: a form nonnegative on the fifteen cuts and vanishing on nine independent ones is a positive multiple of a triangle or pentagonal form, with the enumeration as its Check, and a remark that permutations of the five points and switching by a cut reduce the cases to a handful.

## C03 — The Scope section omits the roadmap on main that states the negative type of the Euclidean distance

The Scope section names KernelsAndSpectralMethods 10.3 for the conditional negative definiteness of `‖x − y‖`, where it appears inside a proof. SecondOrderRandomFields 5.2 on main states it as a target (the power variograms, `‖h‖^α` conditionally negative definite on `ℝ^d` for `0 < α ≤ 2`, in `README.md` line 725) and FactorRigidity §4.1 owns conditionally negative definite functions on groups. The Example of Layer 4 is the case `α = 1` restricted to finitely many points. Add one sentence naming SecondOrderRandomFields 5.2 and saying that `IsNegativeType` here is the same condition for a distance on a finite set; SecondOrderRandomFields leaves conditionally negative definite kernels on metric spaces out of its scope (line 1121), so the definition here has no second owner.

## C04 — The description repeats the claim of R01

The description says the roadmap gives "two five-point examples showing that the chain is strict". Text that would be right: "two five-point examples: a semimetric that is not of negative type, and one of negative type that is not hypermetric".

## N01 — Form of `Suggested.lean`

The namespace is `L1MetricsAndTheCutCone` where the house form is `TauCetiRoadmap.L1MetricsAndTheCutCone`, and the module docstring does not say that every headline theorem is statable at the pins and stated.

## N02 — 3.1 and 3.4 carry "(Proved here.)" and no locator

The Summary credits the four-point statement to Deza; a locator for it at 3.1 would let a reader find the source.

## N03 — The "Prior formalization" paragraph records a search

"Of the public Lean repositories searched" and "read at commit …" describe how the text was prepared; the facts about the two repositories can stand without them.

## Questions for the author

- The description says Example 4.21 of the Deza–Laurent report prints the two distances of `K₂,₃` swapped. Is that so in the report as cited? I could not open the report (see below), so no entry is made in the source issues.
- Does the report's Theorem 4.20 state the implications (ii) ⇒ (iii) ⇒ (iv) for arbitrary symmetric functions with zero diagonal, as 2.1–2.2 do, or for semimetrics only? The statements here are true as written (recomputed); the question is only whether the locator covers them.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.0 definitions | `X` empty; one point; asymmetric `d(0,1)=1, d(1,0)=2`; `δ_∅` | empty: both classes are everything; one point: both `{0}`; asymmetric: in neither; `δ_∅ = 0` | determines the object | none |
| 1.1 Assouad–Deza | `|X| = 0, 1, 2`; line distance with values `a₁<a₂<a₃` | telescoping sum `a_q − a_p`; `d(x,x)=c≠0` fails both sides | true both directions | none |
| 1.2 dimension | `n = 0, 1, 2, 3` | `N = 0, 0, 1, 3`; `n ≤ 1` forces `d = 0`; equilateral needs `3` cuts | true | none |
| 1.3 rational | equilateral `1` on three points | perimeter `3` odd, not Hamming; `2d` by `100, 010, 001` | true, `N ≥ 1` needed | none |
| 2.0 definitions | weights `1,1,−1`; `2,−1`; squared distances `1,1,4` | `2(d_xy − d_xz − d_yz)`; `−4d ≤ 0`; `Q = −2(∑bu)²` | Checks true | none |
| 2.1 | one cut, `β ∈ ℤ` | `Q = 2β(1 − β) ≤ 0`; `β = 0, 1` give `0` | true | none |
| 2.2 | `kb + e_{x₀}`; `X` empty | `k²Q(b) + 2k∑b_y d(x₀,y) ≤ 0` | true | none |
| 3.1 four points | six pairs symbolically; `|X| ≤ 3` | each pair recovers `d_ij`; coefficients are half triangle or labelling inequalities | true | none |
| 3.2 five points | cut with `a`, `c` points inside; exact enumeration | `(a−c)(a−c−1) ≥ 0`; 15 cuts, rank 10, 5005 sets, 40 forms (30 + 10) | true; route slip | R02 |
| 3.2 route, `λ > 0` | `c = f₁ + f₂`, `e = f₁` | zero cuts of rank 8; `min e/c = 0` | false as written | R02 |
| 3.3 `K₂,₃` | weights `3,3,−2,−2,−2`; pentagonal | `Q = 2(18 + 24 − 36) = 12`; `8 − 6 = 2` | true | none |
| 3.4 `K₁,₁,₃` | points of `ℝ⁴`; weights `−1,−1,1,1,1` | ten squared distances match; `Q = 2`; least facet value `−1` | theorem true | none |
| 3.4 "distinct on five points" | hypermetric on `≤ 5` points | triangle and pentagonal hold, so in `CUT(X)` by 3.2 | false sentence | R01 |
| 4.1 even cycles | `n = 0, 2, 4, …, 16` | `d = ∑_{i<k} δ_{Sᵢ}` holds for each; `n = 2`: `S₀ = {0}` | true | none |
| 4.2 odd cycles | `n = 1, 3, …, 17` | perimeter of `0, k, k+1` is `2k+1`; `∑ δ_{Aᵢ} = 2d`; `n = 1` zero metric | true, `3 ≤ n` needed | none |
| 4.3 Euclidean | `p = 0`; three points of `ℝ²` | `d = 0`; `c = √(2/π)`; equilateral in `CUT` | true | C01 |
| Lean against README | all 22 elaborated types | generality equal; binders dropped only where unused (`Fintype`, `DecidableEq` on predicates) | agree | N01 |

- Source locators checked against the text: 4 of M13 (Proposition 1.4.1, M13 line 409; Proposition 1.4.2, line 476; Section 1.5, lines 523–617; Section 2.5, lines 1202–1400); 0 of DL93.
- Seeded sample: 1.1, 1.2 and 4.3 checked against M13; 1.3, 2.0–2.2, 3.2, 3.3, 4.1, 4.2 cite DL93 only (not readable); 1.0, 3.1, 3.4 have no locator and were recomputed.
- Library declarations opened at the pin: 16 (`PointedCone.hull` at `Mathlib/Geometry/Convex/Cone/Pointed.lean:187`, `PointedCone.convex` :125, `hammingDist` `InformationTheory/Hamming.lean:41`, `SimpleGraph.Connected.dist_triangle` `Combinatorics/SimpleGraph/Metric.lean:278`, `cycleGraph_adj'` `CycleGraph.lean:53`, `SimpleGraph.edge` `Operations.lean:141`, `completeBipartiteGraph` `Basic.lean:154`, `stdGaussian` and its three lemmas `Probability/Distributions/Gaussian/Multivariate.lean:65–113`, `gaussianReal_map_const_mul` `Gaussian/Real.lean:327`, `geometric_hahn_banach_point_closed` `Analysis/LocallyConvex/Separation.lean:223`, `Convex.integral_mem` `Analysis/Convex/Integral.lean:56`; `PointedCone.mem_hull_set` `Pointed.lean:195`, `IsGaussian.map_eq_gaussianReal`, a field of the class, `Gaussian/Basic.lean:47`).
- Cross-roadmap citations resolved: 2 (KernelsAndSpectralMethods 5.1 and 10.3, on main); by object: SecondOrderRandomFields 5.2, FactorRigidity §4.1.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates with `sorry` the only warning (12). One-tactic probes (`simp` with the definitions unfolded; `rfl`, `decide`, `infer_instance`, `exact?`): none of the 12 theorems closes. Every `#check` type was compared with its README statement; nothing changed.
- Automatic checks: all passed on this head. No change outside the roadmap folder.
- Duplication: nothing on cut semimetrics, hypermetric or negative type distances, or hypercube embeddings in the pinned Mathlib or Tau Ceti; ownership was checked against main and the open roadmap heads by search.

Overlap check: read HeatEquationOnTheLineAndWidder (the only roadmap in the three lists); nothing shared. By object search: conditionally negative definite functions are owned by FactorRigidity §4.1 (groups) and used by SecondOrderRandomFields 5.2 (`ℝ^d`); negative type of a distance on a finite set is owned here (C03).

Source independence: 8 passages compared with 1 source (M13), none shared; largest share DL93, about 13 of 17 locators; contents compared with M13: independent (Layers 1–4 against its Sections 1.4, 1.5, 2.5, 3.6, no run in common); the text and contents of DL93 could not be read.

Research link: 1.1 is the cut decomposition that Matoušek 2013 uses for the nonembeddability of expanders in `ℓ¹` (Lemma 3.6.2 and the second proof of Lemma 3.6.3) and 1.2 underlies his Corollary 1.4.3; the cut cone is the subject of Deza–Laurent 1993. Rests on M13 as read and on the README's references.

## Not verifiable

- Every locator into DL93 (Propositions 2.5, 2.7, 2.8, Theorem 2.11, Section 4.1.2 with (4.2)–(4.4), Lemmas 4.8–4.9, Theorem 4.20, Example 4.21, Remark 4.22 (i), Section 8.3 (iii)): the report's only cited copy is on a host the sources service places in no licence class; a request for the text is recorded.
- The attribution of 3.2 to Deza 1960 and the README's remark in 2.0 on how DL93 defines negative type: same reason.
- The description's statements about outside Lean repositories (atlas-lean, lean-pool and the others): not opened.

## Source issues

- none

## For the human reviewers

- **Licence.** DL93 is cited from `www.di.ens.fr/reports/1993/`, the issuing department's report server; the sources service has no licence class for that host, so the text was not read.
- **Licence.** The description says the body of `IsSemimetric` had coincided with a definition in facebookresearch/atlas-lean (Apache-2.0 with a no-ML-training notice, README line 416) and was restated; that repository was not opened in this review.
- **Not tested.** DL93 carries about 13 of the 17 locators; neither its wording nor its table of contents was compared with the README.
- **Scope.** Both cited sources are unrefereed in the form cited (a 1993 technical report, 2013 lecture notes); the README cites no journal or book version of these results.
