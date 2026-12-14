<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/34357#issuecomment-7710669312 -->
Red team round 1 pass a (claude) of b615c72

Verdict: needs_changes

**Source independence:** 12 passages compared with 6 sources (GMS Def. 3.24 and Prop. 3.28, Sun–Zhang Def. 2.1 and the asymptotic-cone paragraph, Dong–Song §2.3, Ketterer Def. 5.1, Mohsen §8, ABB Defs 3.1, 3.2, 3.4, Rem. 3.6, Lemma 3.36), none shared beyond wording the mathematics forces; largest share abb-subriemannian, 26 of 87 locators; contents compared with abb-subriemannian (§3.1 with 3.1.1–3.1.4, §3.2 with 3.2.1–3.2.2, §3.3): independent. Sections 5.1–5.3 all draw on its §3.1 and omit 3.1.2, 3.1.4 and 3.3; the order families, structures, curves and distance, theorem is forced by the needs lines of 5.2, 5.3 and 5.4; Layers 1–4 have no counterpart there.

**Research link:** Layers 1–3 fix the notions in which Bruè–Pigati–Semola (2026, Thms 1.1, 1.4), Sun–Zhang (2024, Thm 1.2) and Dong–Song (2025, Thm 1.3) state their results; Layer 5 gives the metric space of Mohsen (2024, Thm A); Layer 4 the metrics of Berdnikov–Guth–Manin (2024, Thm B). Rests on the README's consumer section and on these sources, read at the locators.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The route of 1.2 from (a) to (c) claims distortion at most `3ε`, which fails for every relation the route builds

   An implementer who follows the route of 1.2 ("the graph of an approximation on the ball together
   with one approximate preimage of each point of `B̄(q, R)`, with distortion at most `3ε`", README
   line 172–173) cannot prove the bound, and the README contradicts itself: the third Check of 1.1
   (line 151–153) explains that the closed thickening is an infimum, so a point of the limit has
   preimages only at distance `ε + δ`, and uses `2ε` and `5ε` for the same construction.

   Counterexample, computed. Fix `0 < ε ≤ 1`, `L ≥ 10`. In `ℝ` let
   `Y = {0, L/2, L} ∪ {u_k = ε + 1/k} ∪ {v_l = L − ε − 1/l}` with `q = L/2`, and
   `X = {L/2} ∪ {a_k = 3ε/2 + 1/k} ∪ {b_l = L − 3ε/2 − 1/l}` with `p = L/2`; `f(p) = q`,
   `f(a_k) = u_k`, `f(b_l) = v_l`. Then `d(a_k, a_k′) = d(u_k, u_k′)`,
   `d(u_k, v_l) − d(a_k, b_l) = ε`, `d(q, u_k) − d(p, a_k) = ε/2`, so the distortion of `f` is `ε`;
   and `inf_k d(u_k, 0) = ε`, `inf_l d(v_l, L) = ε`, so for `R ≥ L` the map `f` is an
   `(R, ε)`-approximation in the sense of 1.1. Any relation containing the graph of `f` and relating
   `0` to some `a_k` and `L` to some `b_l` has
   `|d(a_k, b_l) − d(0, L)| = 3ε + 1/k + 1/l > 3ε`; relating `0` or `L` to any other point of `X` is
   worse (compare with the pairs `(b_l, v_l)` or `(a_k, u_k)`).

   Smallest repair: take approximate preimages at distance at most `2ε`, as the Check of 1.1 does, and
   write "with distortion at most `5ε`" (`ε + 2·2ε`; on the instance above this gives
   `3ε + 1/k + 1/l ≤ 5ε` for `k, l ≥ 1/ε`). The conclusion of 1.2 is unaffected, since (c) is asked
   for every `ε`.

One finding (P2), two small corrections, no format note. Every Lean statement was found true as
typed and at the README's generality; every supplier citation resolves; no padding and no missing
statable headline.

## C01 — The definition of a piecewise Riemannian metric in 4.1 is the roadmap's own, but is attributed to BGM §3.3 as if stated there

After the full definition (smooth extension to a neighbourhood of each closed simplex,
compatibility on faces) 4.1 cites "BGM, §3.3: simplexwise Riemannian metrics on simplicial
complexes" (README line 642–643). BGM use the term once, without a definition, in the sentence
before Proposition 3.5 that lists such complexes as examples of nearly Euclidean complexes
(`bgm-degrees` line 1180–1181). A reader looking for the compatibility condition there finds
nothing. 3.5 handles the same situation for flat cones with the sentence "This is the roadmap's
reading of a term that those passages use without defining it"; the same sentence in 4.1 would
do.

## C02 — In the second Check of 5.1 the sentence on unbounded step is attached to an example whose step is bounded

The Check computes that `∂_x, x^k ∂_y` has step `k + 1` on `{x = 0}` and `1` elsewhere, then adds
"the step need not be bounded on `M` (ABB, remark after Definition 3.1)" (README line 768–770).
In this example the step is at most `k + 1`, so the example does not show what the clause says.
Either separate the clause as a remark with its locator, or give an instance: `∂_x` and
`ψ(x) ∂_y` on `ℝ²` with `ψ` smooth, vanishing exactly at the integers `m ≥ 1`, to order `m` at
`m`, has step `m + 1` on `{x = m}`.

## The pass: Suggested.lean declarations

27 declarations (the 28th entry of the elaboration listing, `on`, is a word of a docstring, not a
declaration). I ran no Lean; the elaborated types were compared, one by one, with the README
statements. The four definitions of Layer 5 flagged as having lost section binders lost only
`[∀ x, IsTopologicalAddGroup (U x)]` and `[∀ x, ContinuousConstSMul ℝ (U x)]`, which their types
do not use; both theorems of Layer 5 carry them. Nothing changed.

| declaration | context | instances tried, values on each side | result |
|---|---|---|---|
| `IsPointedApprox` (1.1) | `X : Type u`, `Y : Type v`, metric | `X=[0,1]`, `Y=[0,1+ε]`, `f(x)=x` (`x<1`), `f(1)=1−ε/2`: distortion `ε/2`, `infDist(1+ε, image)=ε`, so it is an approximation although no `x` has `d(f x, 1+ε) ≤ ε`; `R<0`: both balls empty | matches README (closed thickening) |
| `PointedGHConverges` (1.1) | filter `l`, family `X i : Type u` | `([−i,i],0)→(ℝ,0)`; `([−i,i],i)→([0,∞),0)`; `l=⊥`: true for every limit | matches |
| `PointedGHConverges.exists_isometryEquiv` (1.3) | `[l.NeBot]`, `Y`, `Y′` proper, three universes | constant `(ℝ,0)` to `(ℝ,0)` and `(ℚ,0)`: `ℚ` not proper, hypothesis excludes it; `l=⊥` excluded by `NeBot` (else `([0,1],0)`, `([0,1],1/2)` both limits); proof: isometric embeddings both ways, `g∘f` maps each compact ball into itself, onto by `Isometry.surjective_of_compactSpace` | true |
| `pointedGHConverges_iff_closedBall` (1.4) | `[TauCeti.IsLengthSpace Y]`, no hypothesis on `X i` | `⇐` for any `Y`: `D=R`, extend by `q`; `⇒`: point at distance in `(D, D+δ]` within `2δ` of `B̄(q,D)` (curve of length `< D+2δ`), point of `B̄(q,D)` within `4δ` of `B̄(q,D−3δ)`; preimage radius `≤ (d−3δ)+2δ+δ = d`; failing instance without length: `X={0}∪{2^(−2^j)}`, scale `(1+1/j)·2^(2^j)`: limit `{0,1}`, unit balls `→{0}` | true |
| `IsCappedAdmissible`, `cappedPointedDist` (1.5) | `sInf (insert (1/2) {…})`, bounded below by `0`, nonempty | `({0,a},0)` against a point: coupling `s=φ(0,∗)`, `t=φ(a,∗)`, `|s−t| ≤ a ≤ s+t`; admissible iff `ε ≥ 1/a` or `a/2 < ε < 1/a`; value `min(1/2, a/2, 1/a)`; `a=4`: `1/4`; `(ℝ,0)` against a point: `2/ε ≤ 2ε` impossible, value `1/2` | matches README Checks |
| `cappedPointedDist_triangle` (1.5) | three universes | `1/ε₂ − 1/(ε₁+ε₂) = ε₁/(ε₂(ε₁+ε₂)) ≥ 2ε₁` iff `ε₂(ε₁+ε₂) ≤ 1/2`; holds since `ε₁+ε₂ < 1/2`; symmetric bound for the other side; admissibility upward closed (same `φ`); sum `≥ 1/2` trivial | true |
| `pointedGHConverges_iff_tendsto_cappedPointedDist` (1.5) | any filter | `⇒` by 1.2 (b) with `R=1/ε`; `⇐`: `ε′ < min(ε, 1/R, 1/2)` gives `B̄(p,R) ⊆ {d < 1/ε′}`; `l=⊥` both sides true | true |
| `Rescaled`, `Rescaled.instMetricSpace` (2.1) | `c : {c // 0<c}` | `{0,1}` by `2` is `{0,2}`; proofs real | matches |
| `IsTangentCone` (2.2) | `ProperSpace Y ∧ ∃ c n → ∞ …` | `[0,1]` at `0`: `[0,n]→[0,∞)`; `{0}∪{4^(−k)}`: limits `{0}∪4^ℤ` and `{0}∪2·4^ℤ` (`1` is a distance from the base point only in the first) | matches |
| `isTangentCone_unique_of_tendsto` (2.2) | filter `comap Subtype.val atTop` on `{c>0}`, NeBot | existence via `c n = n+1`; uniqueness by 1.3 along `atTop` after composing with `c′ n → ∞`; needs filter monotonicity plus 1.3, not one tactic | true |
| `EuclideanCone`, `coneDist` (3.1) | `Option ({r // 0<r} × Z)` | `Z=∅`: one point; two points at distance `4`: `√(2−2cos π)=2`, untruncated `2|sin 2|≈1.8186`; two points at distance `1`: `2 sin(1/2)≈0.9589` | matches |
| `exists_metricSpace_euclideanCone` (3.1) | every metric `Z` | triangle inequality: planar comparison if `θ₁₂+θ₂₃ ≤ π`, else `d₁₂+d₂₃ ≥ r₁+r₃ ≥ d₁₃`; separation: `r=s`, `θ=0` | true |
| `AngleSphere`, `AngleSphere.instMetricSpace` (3.1) | `n : ℕ` | `n=0`: empty; `n=1`: `{±1}` at distance `π`; chord `=2 sin(angle/2)` | matches |
| `exists_equiv_euclideanCone_angleSphere` (3.1) | every `n` | `‖ru−sv‖² = r²+s²−2rs cos(angle)`, `min(π, angle)=angle`; `n=0`: point to point; `n=1`: two rays at angle `π` give `ℝ`; chordal sphere instead: antipodes at `2 sin 1≈1.683 ≠ 2` | true |
| `properSpace_euclideanCone_iff` (3.2) | metric structure on the cone with `dist = coneDist` as hypothesis | `Z` compact: balls are images of `[0,R]×Z`; converse: unit sphere closed and bounded, homeomorphic to `Z`; `Z=∅`: both sides true; `Z=ℕ` discrete: unit sphere infinite and `2 sin(1/2)`-separated | true |
| `iteratedBrackets`, `IsBracketGenerating` (5.1) | arbitrary family, left-nested brackets | Heisenberg: `[X₁,X₂] = (1/2+1/2)∂_z`; `∂_x, x^k∂_y`: `ad^k = k!∂_y`; span of left-nested brackets is the generated Lie algebra (ABB (3.1)) | matches |
| `SubRiemannianStructure`, `horizontalFields` (5.2) | `[IsManifold I ∞ M] [ContMDiffVectorBundle ∞ F U I]` | Grushin: rank `1` on `{x=0}`; norm of `∂_y` is `1/|x|` | matches ABB Def. 3.2 (i)–(ii) |
| `IsAdmissible`, `ccEDist` (5.3) | pair `(γ, u)` on `[0,1]` | Cantor curve excluded by the Lipschitz clause; `(t,t²)` for `(u₁, x²u₂)`: control `2/t` unbounded, excluded; integrand measurable because the control is measurable into the total space and the fibre metric is continuous there | matches |
| `ccEDist_pos` (5.3) | `[T2Space M]`, `E`, `F` finite-dimensional; boundary allowed | chart ball `K` about `x`, `y∉K`, `K` closed by Hausdorffness; coordinate speed `≤ C_K·|u|` on `K` (finite rank); exit costs `≥ ρ/C_K`; two origins: `d=0`, excluded by `T2Space` | true |
| `rashevskii_chow` (5.4) | adds `ConnectedSpace`, `Boundaryless`, bracket generation | `ε=⊤` ball is `M` (finiteness); two planes: bracket-generating, `d=∞`, excluded by connectedness; ABB Ex. 3.38: `d((−1,0),(−1,δ)) ≥ 2`, excluded by bracket generation | true |

## The pass: README targets

| target | instances tried, values | result |
|---|---|---|
| 1.1 restriction to `(R′, 3ε)` | preimage at `ε+δ`: `d(x,p) ≤ R′−3ε+(ε+δ)+ε ≤ R′` for `δ ≤ ε` | sound |
| 1.1 Dong–Song comparison | their form with `ε′ ≤ min(ε/2, 1/R)`: `d(x,p) ≤ R−ε+2ε′ ≤ R` | sound; source checked |
| 1.1 Checks | sphere: height `≤ ρ²/(2R)`, distortion `≤ ρ²/R`; `[0,1]∪{i}`: diameters `i` and `1`, distance `≥ (i−1)/2`; pairs with `d(f x,y) ≤ 2ε`: `ε+4ε=5ε` | sound |
| 1.2 (a)⇒(c) | see R01: `3ε+1/k+1/l` | **R01** |
| 1.2 (c)⇒(b), (b)⇒(a) | `d(x,x″) ≤ d(x,a)+d(b,y)+2η+d(y,b′)+d(a′,x″)`; `d(x,p) < (R−3ε)+2ε` | sound |
| 1.6 definition and one-sequence form | `[0,1]∪{n}`, `Leb+δ_n`: integral over `X_n` is `2`, over the ball `1`; annulus mass `→ m(sphere)=0` for a.e. `R` | sound; see Source issues |
| 1.6 Checks | `Leb/i+(1−1/i)δ₀ → δ₀` on carrier `[0,1]` | sound |
| 2.1 | `(R,ε)` for `d` is `(cR,cε)` for `c·d` | sound |
| 2.2 API and Checks | `2^(−2^(j+1))/t_j ≤ 2^(1−2^j)`; `2^(−2^(j−1))/t_j → ∞`; `[0,1]`, `x_n=t_n`: `([0,∞),1)`; `x_n=√t_n`: `(ℝ,0)` | sound |
| 2.3 | `ℝⁿ`: `t^n Leb/(ω_n t^n)`; `[0,∞)`: `m(B̄(0,t))=t` | sound |
| 2.4 | `ℤ→ℝ`; `{0}∪{4^k}` as 2.2; base point shift `d(p,p′)/t_n→0` | sound |
| 3.1 Checks | `2 sin 1≈1.683`; circle of length `2π/k` | sound |
| 3.2 | length criterion against Ketterer Remark 5.2; two circles at distance `π`: cone distance `2`, smooth distance `∞` | sound |
| 3.3 | `ℝ×C(S⁰)` with sup metric: `1` against `√2` | sound |
| 3.4 | ball mass `m_Z(Z)R^N/N`; circle, `N=2`: `π`; exponent `2`: `2π/3`; `(δ_c)_*μ = c^(−N)μ` | sound |
| 3.5 Checks | `β<1`: diameter `2ε sin(πβ/2)`; `β>1`: six points at spacing `πβ/3 > π/3`; `Γ≠1` free: no pair at angle `π` in the quotient (`n=1`: quotient a point) | sound |
| 4.1 Checks | `3,4,5`: `(16+9−25)/2=0`; `1,1,3`: `1−49/4` | sound |
| 4.2, 4.3 | ray: `2^(−m−1)`; two edges of length `1/n`: distance `0`; lower bound by coordinate length on a finite complex; edge with lengths `1`, `L` | sound |
| 5.1–5.2 | `[aX,bY]` formula; Grushin | sound |
| 5.3 Checks | circle of area `|c|`: circumference `2√(π|c|)`; Cantor curve; two origins `2δ` | sound |
| 5.4 Checks | `|z| ≤ L·L/2`; `φ=e^(−1/x²)`, `1/a²=½ln(1/δ)`: `φ(a)=√δ`, cost `2a+√δ→0` | sound |

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | GromovHausdorffProkhorov 1.4 | yes (`TauCetiRoadmap/GromovHausdorffProkhorov/README.md`, "1.4 Correspondences and metric couplings") | yes, the formula, for correspondences on carriers in `Type` | 1.2 says so and verifies the four inequalities itself for relations in any universe |
| 1.6 (Check) | OptimalTransport §15.6 | yes | yes (its Check: `([0,1], δ₀)` and a point at Gromov–Prokhorov distance `0`) | comparison only |
| 2.1 | GromovHausdorffProkhorov 3.7 | yes | yes (scaling of compact classes) | comparison only |
| 2.2 | HopfRinow Layer 0 | yes (`Completed/HopfRinow/README.md`, "Layer 0: the reconciled Riemannian distance") | yes (piecewise `C¹` comparison; restriction to open submanifolds) | used by the Riemannian Check of 2.2 only |
| 5.3 | HopfRinow Layer 0 | yes (same heading) | yes (the infimum over piecewise `C¹` paths equals the infimum over `C¹` paths, which the Check's comparison with `Manifold.riemannianEDist` uses) | the `*Needs:*` line of 5.3 marks it as used by the first Check only |
| Scope | Completed/HopfRinow Layer 4 | yes | yes (length and geodesic space API) | |
| Scope | TopologicalDataAnalysis 5.4 | yes | yes (correspondences, unhalved distortion, `ghDist_eq_iInf_distortion`) | |
| Scope | OptimalTransport 3.9, 14.5, Layer 14 | yes | yes | 14.5 uses pointed measured Gromov convergence; not consumed |
| Scope | GromovHausdorffProkhorov 6.3 | yes | yes | compared, not consumed |
| Scope | GeometricTopology §11.1 | yes | yes (realizations at the pin) | |
| Scope | DifferentialGeometry Layer 4 | yes | yes (names `TauCeti.IsContMDiffDistribution`, `TauCeti.IsInvolutiveDistribution`) | |
| Scope | CATZeroSpaces | yes | n/a (exclusion) | owns no cone over a metric space |

Dependency check output: `depcheck: 24 roadmaps, 100 edges, 0 problem(s)`. All cited roadmaps are
on main. No supplier addition, no gap.

Ownership: I searched the roadmaps on main, the completed ones, the 26 open heads given and the
board's packages for pointed Gromov–Hausdorff convergence, tangent and asymptotic cones of metric
spaces, the Euclidean cone over a metric space, piecewise Riemannian or polyhedral metrics,
bracket-generating families, sub-Riemannian structures, Carnot–Carathéodory distances and the
Rashevskii–Chow theorem. No other roadmap states any of them (hits are homonyms: convex-analytic
tangent cones, cones of positive matrices, cone complexes of toric geometry;
GromovHausdorffProkhorov and ContinuumRandomTrees list the pointed noncompact case as not treated).
The pinned Mathlib and Tau Ceti contain none of the 27 declarations or their objects.

## Verified sound

- Declarations read: 27 of 27, each against its README statement and its elaborated type.
- Targets read: all of 1.1–1.6, 2.1–2.4, 3.1–3.5, 4.1–4.3, 5.1–5.4, the Conventions and the Summary.
- Checks tested by computation: all of the README's Checks (about 60 bullets, values in the tables
  above); one false sentence found (R01), in a route, none in a Check.
- Library declarations looked up at the pins: 22 of Mathlib and 32 of Tau Ceti named in the supplier
  contracts with a file; all exist in the files named (`TauCeti.Manifold.Cone.radiusDomain` is in
  `TauCeti/Geometry/Manifold/Cone.lean`). `TauCeti.IsLengthSpace` is a class on
  `PseudoEMetricSpace`, so it applies to the extended pseudometric of 4.2;
  `TauCeti.IsMetricCoupling` allows cross distance `0` and value `∞`, as 1.5 uses;
  `TauCeti.exists_isometric_ultrafilter_limit` and `ODE.exists_contDiffOn_localFlow` state what
  1.3 and 5.4 say of them.
- Sibling citations checked: 12 (table above).
- Locators verified in the texts: 70. GMS (2.1), (3.1a,b), Def. 3.24, Rem. 3.25, 3.27, Prop. 3.28;
  Sun–Zhang Thm 1.2, §2.1, Def. 2.1, Lemmas 2.2, 2.3, §2.2, Ex. 3.12; Dong–Song Thm 1.3, §2.3;
  Mohsen introduction, Thm A, §8, (32); BPS (1.3), Thms 1.1, 1.4, 1.6, §3.2, Lemma 12.16; DSS
  (1.3), §1, Thm 1.3; Székelyhidi (3), Thms 4, 36; Ketterer introduction, Def. 5.1, Rem. 5.2; BGM
  Thm B, §3.3, Prop. 3.5; ABB Defs 3.1–3.4, 3.8, 3.11, 3.14, 3.30, 3.69, (3.4), (3.25), Rem. 3.6,
  3.35, Ex. 3.9, 3.38, Lemmas 3.12, 3.32, 3.33, 3.36, Thm 3.31 with Steps 1–3, §3.1.3 Examples 1
  and 4, §3.2.2, Prop. 3.72; Li–Wang Def. 3.7, Thm 1.3; Chen–Viaclovsky–Zhang Thm 1.13;
  Lafont–Ruffoni §2.1.4; Lee–Naber–Neumayer Def. 2.2.
- Headline theorems: uniqueness of proper limits and of the tangent cone, the ball criterion, the
  capped distance (triangle inequality, convergence), the cone metric, properness, the cone over
  the round sphere, positivity of `d_CC`, Rashevskii–Chow: all stated. The finite-complex theorem
  of 4.3 is named in the module docstring as not statable, with the missing carrier (a Riemannian
  metric on the closed simplices of a realization and simplexwise `C¹` paths); I agree that these
  are not simple definitions. No padding: no declaration follows by one tactic or restates a
  definition.
- Policy: no `lemma`, no `set_option`, no `#eval`, no sorry'd data, no process narrative, no
  machine path, no pull-request number; the pull request changes only the package folder;
  `additions.json` is empty.

Source independence: 12 passages compared with 6 sources (GMS Def. 3.24 and Prop. 3.28, Sun–Zhang
Def. 2.1 and the asymptotic-cone paragraph, Dong–Song §2.3, Ketterer Def. 5.1, Mohsen §8, ABB
Defs 3.1, 3.2, 3.4, Rem. 3.6, Lemma 3.36), none shared beyond wording the mathematics forces;
largest share abb-subriemannian, 26 of 87 locators; contents compared with abb-subriemannian
(§3.1 with 3.1.1–3.1.4, §3.2 with 3.2.1–3.2.2, §3.3): independent. Sections 5.1–5.3 all draw on
its §3.1 and omit 3.1.2, 3.1.4 and 3.3; the order families, structures, curves and distance,
theorem is forced by the needs lines of 5.2, 5.3 and 5.4; Layers 1–4 have no counterpart there.

Research link: Layers 1–3 fix the notions in which Bruè–Pigati–Semola (2026, Thms 1.1, 1.4),
Sun–Zhang (2024, Thm 1.2) and Dong–Song (2025, Thm 1.3) state their results; Layer 5 gives the
metric space of Mohsen (2024, Thm A); Layer 4 the metrics of Berdnikov–Guth–Manin (2024, Thm B).
Rests on the README's consumer section and on these sources, read at the locators.

## Not verifiable

- BBI, Definition 8.1.1, Chapter 3 and Theorem 3.6.17, and Bridson–Haefliger, Theorem I.7.50: the
  texts are recorded as uncertified. The length criterion of 3.2 was checked against Ketterer,
  Remark 5.2, which cites the BBI theorem for it, and by a direct argument, not against BBI.
- Agreement of the arXiv numbering with the published versions (GMS, Sun–Zhang, Mohsen, BPS,
  Ketterer; ABB's draft of 6 February 2019 against the 2020 book): only the versions the README
  names were read.
- Truth of the Lean statements beyond the hand arguments recorded above: no Lean was run in this
  pass; elaboration was taken from the supplied elaborated types.
- Resemblance of `Suggested.lean` to public formalisations outside the pinned libraries: not
  searched.

## Source issues

- **Error** in gms-convergence at Proposition 3.28, item B 4): the source says the test integral of `ϕ ∘ f_n` is taken against `m_n` on all of `X_n`, with `f_n` arbitrary off the ball; it should be the integral over the ball of radius `R_n` about the base point (unit mass escaping to infinity while the limit is bounded gives `2`, not `1`); affects a stated result.
- **Gap** in gms-convergence at Proposition 3.28, proof of (A) ⇒ (B): the source says taking `N_k = N(ε_k, R_k)` and the maps of the definition gives item 4; it should also choose `N_k` so large that the pushed measures are close to the limit in a metric for weak convergence, since the definition gives convergence for fixed `(R, ε)` only; affects the proof.

## For the human reviewers

- Scope: the roadmap states that it proves no theorem of the research papers it cites; its headline theorems are textbook statements (uniqueness of pointed limits, the cone metric, Rashevskii–Chow: BBI Ch. 3 and 8, abb-subriemannian Theorem 3.31).
- Licence: abb-subriemannian was read from the authors' draft of 6 February 2019 (manifest class author-page); the README cites the 2020 Cambridge book with the draft's numbering.
- Not tested: bbi-metric-geometry and bridson-haefliger are uncertified; four locators into them (Definition 8.1.1, Chapter 3, Theorem 3.6.17, Theorem I.7.50) rest on other sources' citations of them.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "b615c727dfbe80548c29a0b9228982b48a598f51", "job": "RT-LengthSpacesAndPointedLimitsDictionary~1a", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
