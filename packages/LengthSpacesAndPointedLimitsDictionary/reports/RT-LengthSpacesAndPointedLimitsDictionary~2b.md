<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/34357#issuecomment-7712803927 -->
Red team round 2 pass b (claude) of 45d3d72

Verdict: accepted

**Source independence:** 11 passages compared with 7 sources (the definitions of 1.1, 1.5, 1.6, 2.2, 2.4, 3.1, 4.1, 5.1, 5.2, 5.3 and the statement of 5.4, against `gms-convergence`, `sun-zhang-collapsing`, `dong-song-pmt`, `mohsen-tangent-groupoid`, `ketterer-cones`, `bgm-degrees`, `abb-subriemannian`), none shared beyond formulas and lists of hypotheses (longest run about six words, "morphism of vector bundles … fibrewise linear"); largest share `abb-subriemannian`, 26 of 83 source mentions in the layers and scope; contents compared with `abb-subriemannian` Chapter 3 (3.1 with 3.1.1–3.1.4, 3.2 with 3.2.1–3.2.2, 3.3–3.7): independent. Only Layer 5 draws on it; 5.1, 5.2 and 5.3 all take from its 3.1, 5.3 also from 3.1.1, 3.2, 3.2.2 and 3.6, and 3.1.2, 3.1.4, 3.3–3.5 have no counterpart; the order 5.1, 5.2, 5.3, 5.4 is forced by the needs lines of 5.2, 5.3 and 5.4. The texts of `bbi-metric-geometry` and `bridson-haefliger` could not be read.

**Research link:** Layers 1–3 fix the notions in which Bruè–Pigati–Semola (2026), Sun–Zhang (2024), Dong–Song (2025), Deruelle–Schulze–Simon (2025) and Székelyhidi (2025) state results on tangent cones and pointed limits; Layer 5 gives the metric space of Mohsen (2024, Theorem A); Layer 4 the metrics of Berdnikov–Guth–Manin (2024). Rests on the README's consumers section and on those texts.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

No finding (P1 or P2). One small correction and two format notes, none blocking. Every line of
`packages/LengthSpacesAndPointedLimitsDictionary/README.md` (1156 lines) and of
`packages/LengthSpacesAndPointedLimitsDictionary/Suggested.lean` (358 lines) was read. The seven
remarks of round 1 are all repaired at this head and no repair introduced an error (first section).
The package makes no supplier addition (`additions.json` is `{"additions": []}`) and the pull
request changes only the package folder (README, Lean file, `additions.json`, `metadata.toml`,
`sources.toml`, three reports).

## Round 1 remarks at this head

| round 1 remark | state | the repaired passage (README line) and what I recomputed |
|---|---|---|
| pass a F01 (P2) and pass b C01: the bound `3ε` in the routes of 1.2 and 1.3 | repaired | 1.2, route (183–189): "the graph of an `(R + ε, ε)`-approximation … one approximate preimage `x_y` … chosen with `d(f(x_y), y) ≤ 2ε` … distortion at most `5ε` … taking `ε/6`". Recomputed: graph–graph `ε`; graph–preimage `ε + 2ε = 3ε`; preimage–preimage `ε + 2·2ε = 5ε`; `5ε/6 < ε`. On pass a's instance the value `3ε + 1/k + 1/l` is `≤ 5ε` for `k, l ≥ 1/ε`. `B̄(q, R) = B̄(q, (R+ε) − ε)` is covered, so the relation meets the covering clauses of (c). 1.3 (210–213): "`d(f_n(x_y), y) ≤ 2/n` … distortion at most `6/n` (`5/n` for the first step, `1/n` for the second)": `1/n + 4/n = 5/n`, plus `1/n`. 1.1 API (125–127): "within `2ε` of some `f(x)`": `d(f x, q) ≤ R′ − 3ε + 2ε`, so `d(x, p) ≤ R′`. |
| pass a C01: 4.1 attributed its definition to BGM §3.3 | repaired | 4.1 (664–665): "the simplexwise Riemannian metrics of BGM, §3.3, which names them in the remark before Proposition 3.5 without a definition; this is the roadmap's reading of that term". Source: the term occurs once, undefined, directly before Proposition 3.5 (`bgm-degrees` line 1180–1182; §3.3 begins at line 1153). |
| pass a C02: "step need not be bounded" attached to a bounded example | repaired | 5.1, second Check (791–792) no longer has the clause; new last Check (799–803) with `∂_x`, `ψ(x)∂_y`. Recomputed: `[∂_x, a(x)∂_y] = a′∂_y`, `[ψ∂_y, a∂_y] = 0`, so a bracket of length `j+1` is `0` or `±ψ^(j)∂_y`; at `x = m`, `ψ^(j)(m) = 0` for `j < m` and `ψ^(m)(m) = ±m! ≠ 0`, step `m + 1`; signs `s_m = (−1)^(m+1) s_(m+1)` make `ψ` nonzero on `(m, m+1)`. Source: remark after Definition 3.1 (`abb-subriemannian` line 2692–2693). "5.1, Check 4" cited from 5.3 and 5.4 is still Exercise 3.38. |
| pass b C02: the ultrafilter limit applied to "the product of compact balls" | repaired | 1.3 (214–222): the theorem is applied to `A = B̄(q, k)`, `B = B̄(q′, k + 1)`, first along `atTop`, then along the ultrafilter of the previous step. Pinned declaration (`TauCeti/Topology/MetricSpace/Isometry/CompactLimit.lean`, `TauCeti.exists_isometric_ultrafilter_limit`): `[PseudoMetricSpace A] [MetricSpace B] [CompactSpace B]`, `{l : Filter ι} [l.NeBot]`, returns `U ≤ l`; an ultrafilter below an ultrafilter is equal to it. `d(h_n y, q′) ≤ k + 6/n ≤ k + 1` for `n ≥ 6`, so the maps land in `B` for large `n`. |
| pass b C03: the coupling of a relation had no statement of its own | repaired | 1.2 (173–181), bold label "The coupling of a relation". Rechecked against the four fields of `TauCeti.IsMetricCoupling` at the pin: `f x y ≤ edist x x' + f x' y` and its mirror by the triangle inequality inside the infimum; `edist x x' ≤ f x y + f x' y`: `d(x,a) + η + d(b,y) + d(x′,a′) + η + d(b′,y) ≥ d(x,a) + d(x′,a′) + d(a,a′) ≥ d(x,x′)` using `d(a,a′) ≤ d(b,b′) + 2η`. `X = {0,2}`, `Y = {c}`, `C = X × Y`: `η = 1` gives `φ = 1`, `2 ≤ 1 + 1`; `η = 0.9` gives `2 ≤ 1.8`, false, and the hypothesis `distortion ≤ 2η` excludes it. Empty relation: `φ = ∞`, all four hold. |
| pass b N01: two unused binders in the Layer 5 `variable` line | repaired | `Suggested.lean` lines 274–278 no longer have `IsTopologicalAddGroup (U x)` and `ContinuousConstSMul ℝ (U x)`. The elaborated types of the six Layer 5 declarations at this head still carry `IsManifold I ∞ M`, `ContMDiffVectorBundle ∞ F U I`, `FiberBundle F U`, `VectorBundle ℝ F U`, and the two theorems `T2Space`, both `FiniteDimensional`, and (5.4) `ConnectedSpace`, `I.Boundaryless`. Mathlib's `Bundle.ContMDiffRiemannianMetric` has the two classes in its section variables, but its fields (`E b →L[ℝ] E b →L[ℝ] ℝ`) do not use them, which agrees with the elaboration. |

## C01 — In the first Check of 1.3 the clause "already completeness fails without it" does not say what fails

The Check reads "Properness cannot be dropped, and already completeness fails without it: the
constant sequence `(ℝ, 0)` converges both to `(ℝ, 0)` and to `(ℚ, 0)`" (line 231–232). A reader
can take the clause three ways: that completeness of the limits would not rescue uniqueness (the
example does not show this, since `ℚ` is not complete), that a limit need not be complete (what the
example shows), or that some completeness theorem fails. The example and the last API bullet of 1.1
support only the second. A wording that says it: "Properness cannot be dropped: without it a limit
need not even be complete, since the constant sequence `(ℝ, 0)` converges both to `(ℝ, 0)` and to
`(ℚ, 0)`". Whether uniqueness holds for complete limits that are not proper is then visibly left
open by the Check; if the author wants to settle it, that needs an example of its own.

## N01 — The letter `F` names the family of vector fields in 5.1 and the model fibre in 5.2 and in the Lean file

5.1 writes `iteratedBrackets I F j` and `IsBracketGenerating I F` with `F` a family of fields
(lines 771–778); 5.2 writes `SubRiemannianStructure I M F U` with `F` the model fibre (line 807–808),
as `Suggested.lean` does (its family is `𝒳`). Another letter for the family in 5.1 would avoid the
clash.

## N02 — The Conventions give two filters for the same limit of rescalings

"Limits along filters" says the limit as `t → 0⁺` uses the filter of right neighbourhoods of `0`
(line 70–71); "Rescaling" says the spaces are indexed by the scale factor `c`, and
`isTangentCone_unique_of_tendsto` uses `c → ∞`. The two are the same limit under `c = t⁻¹`; one
clause saying so in the first bullet would do.

## The pass: declarations of `Suggested.lean`

Context: sections `Layer1`–`Layer3` have no `variable`; every binder is in the signatures. Section
`Layer5` has `E, H, I, M, F, U` with the bundle instances listed in the table of round 1 remarks;
`SubRiemannianStructure` and its namespace add `[IsManifold I ∞ M] [ContMDiffVectorBundle ∞ F U I]`.
I ran no Lean; the comparison uses the elaborated types recorded for this head, in which the
`∀ x` instances on `U x` appear as `(x : M) → …` and no needed binder is missing.

| declaration | section, context | instances tried and values | result |
|---|---|---|---|
| `IsPointedApprox` (def) | 1.1 | `R < 0`: ball empty, never used (`R > 0` in convergence). `X=[0,1]`, `Y=[0,1+ε]`, `f(1)=1−ε/2`, `f=id` else: distortion `ε/2`, `infEdist(1+ε, image) = ε`, so the thickening clause holds although no `f(x)` is within `ε` | as README |
| `PointedGHConverges` (def) | 1.1, filter `l`, universes `u`, `v` | `l = ⊥`: true; constant family: `f = id` | as README |
| `PointedGHConverges.exists_isometryEquiv` | 1.3, `[l.NeBot]`, `Y`, `Y'` proper | `l = ⊥` would give every pair isometric: excluded by `NeBot`. `(ℝ,0)` constant with limits `ℝ`, `ℚ`: `ℚ` not proper. `([0,1],0)` and `([0,1],1/2)`: base points decide. Route recomputed (`5/n + 1/n`) | true |
| `pointedGHConverges_iff_closedBall` | 1.4, `[TauCeti.IsLengthSpace Y]` | (⇐) any `Y`: a map of `D`-balls with parameters `(D+ε, ε)` extended by `q` is a `(D, ε)`-approximation. (⇒): `y` with `D < d(q,y) ≤ D+δ` is within `2δ` of `B̄(q,D)`; `y ∈ B̄(q,D)` within `4δ` of `B̄(q, D−3δ)`; total covering error `2δ+2δ+4δ = 8δ`, distortion `δ + 4δ`; also for radii `R < D` with `ρ = min(R, D)`. Without length: `X = {0} ∪ {2^(−2^j)}`, limit `{0,1}`, unit balls tend to `{0}` | true |
| `IsCappedAdmissible`, `cappedPointedDist` (defs) | 1.5 | admissible set is an up-set of `(0,1/2)` (same `φ`); `sInf (insert (1/2) …)` over a set bounded below by `0`. `({0,a},0)` against a point: admissible iff `ε > a/2` or `ε ≥ 1/a`; `a = 4`: `1/4`; `a = 3`: `1/3`; `a = 3/2`: none, value `1/2`. Point against `(ℝ,0)`: `2/ε ≤ 2ε` impossible, value `1/2` | as README |
| `cappedPointedDist_triangle` | 1.5 | sum `≥ 1/2`: trivial. Else `ε₁ + ε₂ < 1/2`: `φ(p,r) ≤ ε₁+ε₂`; `d(y,q) < 2ε₁ + 1/(ε₁+ε₂) ≤ 1/ε₂` iff `ε₂(ε₁+ε₂) ≤ 1/2` (here `< 1/4`); mirror with `ε₁(ε₁+ε₂)` | true |
| `pointedGHConverges_iff_tendsto_cappedPointedDist` | 1.5, any `l` | (⇒) 1.2 (b) with `R = 1/ε`; (⇐) coupling gives `f` of distortion `≤ 2ε`, `B̄(q, R−3ε)` within `2ε` of the image, so an `(R, 3ε)`-approximation | true |
| `Rescaled`, `Rescaled.instMetricSpace` | 2.1, `c : {c // 0 < c}` | `c·d = 0` iff `d = 0` since `c ≠ 0`; `{0,1}` by `2` is `{0,2}` | real bodies |
| `IsTangentCone` (def) | 2.2 | `[0,1]` at `0`: `[0, c_n] → [0,∞)`; `{0} ∪ {4^(−k)}`: `c = 4^k` gives `{0} ∪ 4^ℤ`, `c = 4^k/2` gives `{0} ∪ 2·4^ℤ`; `1 ∉ 2·4^ℤ` | as README |
| `isTangentCone_unique_of_tendsto` | 2.2, `[ProperSpace Y]` | `comap Subtype.val atTop` is nontrivial; `c_n = n+1` tends to it, giving `IsTangentCone x y`; uniqueness is 1.3 along `atTop`; `Y'` proper from its hypothesis | true |
| `EuclideanCone`, `coneDist` (defs) | 3.1 | `r² + s² − 2rs·cos θ = (r−s)² + 2rs(1−cos θ) ≥ 0`, zero iff `r = s`, `z = w`; `d = 4`: `2`, not `√(2−2cos 4) ≈ 1.819`; `Z = ∅`: one point | as README |
| `exists_metricSpace_euclideanCone` | 3.1 | triangle through the vertex: `d ≥ |r−s|` and `d ≤ r+s`; `θ₁₂+θ₂₃ ≥ π`: `d₁₂+d₂₃ ≥ r₁+r₃` | true |
| `AngleSphere`, `AngleSphere.instMetricSpace` | 3.1 | `n = 0`: empty; `n = 1`: `{±1}` at distance `π` | real bodies |
| `exists_equiv_euclideanCone_angleSphere` | 3.1, all `n` | `‖ru − sv‖² = r²+s²−2rs⟨u,v⟩`, `cos(min(π, angle)) = ⟨u,v⟩`; `n = 0`: point to point; `n = 1`: `[1,1]`, `[1,−1]` at `2` | true |
| `properSpace_euclideanCone_iff` | 3.2, metric given with `dist = coneDist` | `Z = ∅`: both sides true; `Z = ℕ` discrete: unit sphere closed, bounded, infinite and `2 sin(1/2)`-separated, not compact; `EuclideanCone` is a `def`, so the instance argument meets no other instance | true |
| `iteratedBrackets`, `IsBracketGenerating` (defs) | 5.1 | Heisenberg: `[X₁,X₂] = (0,0,½) − (0,0,−½) = ∂_z`, level `1`; `∂_x`, `x^k∂_y`: level `k` gives `k!∂_y` | as README (left-nested brackets, as ABB (3.1)) |
| `SubRiemannianStructure`, `horizontalFields` | 5.2 | `U = TM`, `anchor = id`: horizontal fields are all smooth fields; Grushin: rank `1` on `x = 0` | as README |
| `IsAdmissible`, `ccEDist` (defs) | 5.3 | Cantor curve: not Lipschitz, excluded; `(t, t²)` for `(u₁, x²u₂)`: control `2/t` unbounded, excluded; no admissible pair: `⊤`; constant curve, `u = 0`: `ccEDist x x = 0` | as README |
| `ccEDist_pos` | 5.3, `[T2Space M]`, both `FiniteDimensional`; boundary allowed | line with two origins: `2δ`, so `T2` needed; in a chart `|γ̇| ≤ C_K|u|` on a compact `K ∌ y`, so length `≥ ρ/C_K`; finite rank gives `C_K < ∞` | true |
| `rashevskii_chow` | 5.4, adds `ConnectedSpace`, `Boundaryless` | two planes: `∞`; `dim M = 0`: one point, both clauses hold; `e^(−1/x²)` field: conclusion without hypothesis (not an iff); non-metrizable `M`: no bracket-generating structure exists, statement vacuous there | true |

Padding probe: no theorem follows by one tactic or one library lemma, none restates a definition or
mirrors a Check. Headline theorems of the Summary: uniqueness of proper limits and of the tangent
cone, the ball criterion, the capped distance (triangle inequality, convergence), the cone metric,
properness, the cone over the round sphere, positivity of `d_CC`, Rashevskii–Chow are stated. The
finite-complex theorem of 4.3 is named in the module docstring as not statable, with the missing
carriers; I found no Riemannian metric on closed simplices and no simplexwise path length in the
pinned realization files.

## The pass: README targets

| target | instances tried and values | result |
|---|---|---|
| Conventions | `{0,2}` to a point: distortion `2`, distance `1`; `[0,1]` at `0` by `t = 1/n`: `[0,n]`; cone over a circle of length `2π`, `N = 2`: `2π·(1/2) = π`; Heisenberg bracket `∂_z` | true |
| 1.1 | `([−i,i], i) → ([0,∞),0)` by `x ↦ i − x`; sphere: height defect `c²/(2R)`, distortion `≤ ρ²/(2R)`; `[0,1] ∪ {i}`: Gromov–Hausdorff distance `≥ (i−1)/2`; Dong–Song form implies 1.1 with `ε′ ≤ min(ε/2, 1/R)`, converse with `Y` length by moving `4δ` inward | true |
| 1.2 | (a)⇒(c) `5ε`; (c)⇒(b) `η = ε/2`; (b)⇒(a) `d(x,p) < R − 3ε + 2ε`; one-pair relation has distortion `0` | true |
| 1.3 | see declaration table | true |
| 1.4 | see declaration table; `(1/i)ℤ → ℝ` with balls | true |
| 1.5 | see declaration table; zero distance between proper spaces gives a pointed isometry by 1.3 on a constant family | true |
| 1.6 | single sequence ⇐: `f_n` is eventually an `(R, 3ε_n)`-approximation; pushed measures differ from the restriction only on the annulus `R ± ε_n`, of limsup mass `≤ m(sphere) = 0` for all but countably many `R`. `[0,1] ∪ {n}`, `Leb + δ_n`: integral of `1` over the space is `2`. `Leb/i + (1−1/i)δ₀`: limit `([0,1], δ₀, 0)`; no `(R, ε)`-approximation `[0,1] → {0}` for `ε < 1` | true |
| 2.1 | `(R, ε)` for `d` is `(cR, cε)` for `c·d`; normed space by `x ↦ cx` | true |
| 2.2 | `{0} ∪ {2^(−2^j)}`, `t_j = 2^(−2^j)/(1+1/j)`: the point goes to `1 + 1/j`, the next larger to `2^(2^(j−1))(1+1/j) → ∞`, smaller ones `≤ 2^(1−2^j)`; moving base points `t_n`, `√t_n`: `([0,∞),1)`, `(ℝ,0)` | true |
| 2.3 | `ℝⁿ`: `Leb/(ω_n tⁿ)` under `x/t` is `Leb/ω_n`; `[0,∞)`: `m(B̄(0,t)) = t`, limit `Leb`; `t^(−N)m = (m(B̄)/t^N)·m/m(B̄)` | true |
| 2.4 | `d(p,p′)/t_n → 0`; `ℤ`: `ℝ`; `{0} ∪ {4^k}`: two cones | true |
| 3.1 | chordal antipodes: `2 sin 1 ≈ 1.683`; `β = 1/k`: `ℝ²/(ℤ/k)`; chordal sphere fails the length criterion (chord `<` arc; `n = 1` no curve) | true |
| 3.2 | unit sphere metric `2 sin(min(π,d)/2)`; `{a,b}` at distance `1`: `2 sin(1/2) ≈ 0.959 < 2`; length criterion both directions (curve of length `ℓ < π` develops to a planar sector; projection of a short curve avoids `o`); smooth cone with `d_Z ≥ π`: `r + s` by curves at radius `δ`, cost `δ·d_Z` | true |
| 3.3 | `ℝⁿ = ℝ^k × C(S^(n−k−1))`, `k = n` with `C(∅)`; sup metric gives `1`, not `√2` | true |
| 3.4 | ball `m_Z(Z)R^N/N`; `μ(δ_c A) = c^N μ(A)`, push-forward `c^(−N)μ`; `toSphere` of `S⁰`: `1·Leb(0,1) = 1` per point; Ketterer's exponent: `2π/3` | true |
| 3.5 | `β < 1`: diameter `2ε sin(πβ/2)`; `β > 1`: six points at circle distance `πβ/3 > π/3`, cone distance `> ε`, impossible on a circle of radius `ε`; free `Γ ≠ 1`: no `u, v` with `γv = −u` for all `γ`, diameter `< π`; half-plane boundary point | true |
| 4.1 | `3,4,5`: `(9+16−25)/2 = 0`; `1,1,3`: Gram determinant `1 − 49/4 = −45/4`, equal to `4·Area²` by Heron from every vertex | true |
| 4.2 | square boundary `2`; `d ≤ 2/n` gives `0`; ray: distance `≥ 2^(−m−1)`; length-space property in the sense of `TauCeti.IsLengthSpace` (a class on `PseudoEMetricSpace`): variation of a simplexwise path is at most its `g`-length | true |
| 4.3 | lower bound by the `ℓ²` coordinate distance on finitely many simplices; compact weak topology to a Hausdorff metric topology is a homeomorphism; edge of lengths `1`, `L` | true |
| 5.1 | `[aX, bY]` formula; module of combinations has the same `Lie^s_q` by induction on length | true |
| 5.2 | Grushin norm of `∂_y`: `1/|x|` | true |
| 5.3 | `z′ = (xy′ − yx′)/2`; circle of area `|c|`: length `2√(π|c|)`; Exercise 3.38 structure: `≥ 2` | true |
| 5.4 | reversed flows in the order `e^{−ŝ_1X_1} ∘ ⋯ ∘ e^{−ŝ_nX_n} ∘ ψ` send `ŝ` to `q₀`; `φ(a) = √δ` at `1/a² = ½ln(1/δ)`, cost `2a + δ/√δ`; Heisenberg `|z| ≤ L²/2` | true |

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2, contracts | GromovHausdorffProkhorov 1.4 | yes, on main ("1.4 Correspondences and metric couplings") | yes: the formula for a correspondence of distortion `≤ 2η`, carriers in `Type` | 1.2 states and proves the relation form itself |
| 2.1 | GromovHausdorffProkhorov 3.7 | yes ("3.7 Scaling") | yes | comparison only |
| 1.6 Check, scope | OptimalTransport §15.6 | yes | yes | comparison only |
| scope | GromovHausdorffProkhorov 6.3 | yes | yes | compared, not consumed |
| scope | OptimalTransport 3.9, 14.5, Layer 14 | yes | yes | 3.9 is `TauCeti.MetricMeasureSpace` at the pin |
| scope | TopologicalDataAnalysis 5.4 | yes | yes | pinned declarations exist |
| 2.2 Check, contracts | Completed/HopfRinow Layer 0 | yes ("Layer 0: the reconciled Riemannian distance") | yes: its item "Restriction to open submanifolds" | used by the Check only, as the needs line says |
| 5.3 | HopfRinow Layer 0 (Completed/HopfRinow) | yes ("Layer 0: the reconciled Riemannian distance") | yes: its item "Corner smoothing and the piecewise-`C¹` comparison" states that the piecewise `C¹` infimum equals `Manifold.riemannianEDist`, which is what the first Check of 5.3 uses after the chart comparison of 2.2 | cited by the needs line of 5.3 "for the first Check only" and in that Check; no target of 5.3 depends on it |
| scope, contracts | Completed/HopfRinow Layer 4 | yes | yes: its items "Metric length-space API" and "Metric geodesic-space API" | |
| scope | GeometricTopology §11.1 | yes ("11.1 The realization and its CW structure") | yes | |
| scope | DifferentialGeometry Layer 4 | yes ("Layer 4: distributions, Frobenius and leaves") | yes | |
| scope | CATZeroSpaces | yes, on main | exclusion only; its "cone" is the cone of positive definite matrices | no dependency |

All suppliers are on main or completed.
Dependency check, as run: `depcheck: 24 roadmaps, 100 edges, 0 problem(s)`; no UPWARD or CYCLE line.

Ownership: I searched the roadmaps on main, the open heads and the board's packages for the
Euclidean cone over a metric space, pointed Gromov–Hausdorff convergence, asymptotic and tangent
cones of metric spaces, piecewise or simplexwise Riemannian metrics, sub-Riemannian structures,
Carnot–Carathéodory distances and Rashevskii–Chow, and for the fully qualified names of the Lean
file. The hits (GeometricCurrents, RiemannianGeometry, RicciFlow, Modality,
YoungIntegrationAndRoughPaths, ContinuumRandomTrees) use the words for other objects or list the
notion as not treated. No second owner; no name of the Lean file is declared elsewhere.

## Verified sound

- Declarations read: 27 of 27 (10 theorems, 15 definitions and structures, 2 instances), each against its README statement and its elaborated type.
- Targets read: 22 sections (1.1–1.6, 2.1–2.4, 3.1–3.5, 4.1–4.3, 5.1–5.4), the Summary and the
  Conventions; about 62 Check bullets recomputed (values in the tables above); none false, vacuous
  or a restatement.
- Pinned declarations opened this round: 21 of Tau Ceti and 12 of Mathlib, each in the file the
  contracts name: among them `TauCeti.IsMetricCoupling` (four fields, values in `ℝ≥0∞`, carriers
  in independent universes), `.comp`, `.swap`, `TauCeti.distortion` (relations between
  pseudometric spaces, `ℝ≥0∞`-valued), `TauCeti.IsLengthSpace` and `.exists_eVariationOn_lt`,
  `TauCeti.exists_isometric_ultrafilter_limit`, `Isometry.surjective_of_compactSpace`,
  `TauCeti.isGeodesicSpace_of_properSpace`, `TauCeti.MetricMeasureSpace` and `.support`,
  `ODE.exists_contDiffOn_localFlow` (`ContDiffOn ℝ (n + 1)`, `n : ℕ∞`),
  `Bundle.ContMDiffRiemannianMetric.cone`, `AbstractSimplicialComplex.Realization` and its
  companions, `InnerProductGeometry.eq_of_angle_eq_zero_of_norm_eq`,
  `MeasureTheory.Measure.measurePreserving_homeomorphUnitSphereProd` (radial factor
  `volumeIoiPow (dim E − 1)`), `EMetricSpace.toMetricSpace`, `ContDiffAt.toOpenPartialHomeomorph`.
- Sibling citations checked: 11 rows (table above).
- Locators verified against the texts this round: 31. `sun-zhang-collapsing` Definition 2.1, §2.1
  (tangent cones, asymptotic cones, the remark before Lemma 2.3), Lemmas 2.2 and 2.3, §2.2,
  Theorem 1.2; `dong-song-pmt` §2.3 (the approximations and the ball criterion for length `X_i`);
  `gms-convergence` (2.1), (3.1a), Definition 3.24, Remarks 3.25 and 3.27, Proposition 3.28;
  `ketterer-cones` Definition 5.1, Remark 5.2; `bps-noncollapsed` Theorem 1.4, Lemma 12.16;
  `dss-ricci-pinched` (1.3); `szekelyhidi-kerd` Theorems 4 and 36; `mohsen-tangent-groupoid`
  introduction, (32); `bgm-degrees` §3.3 and the remark before Proposition 3.5;
  `abb-subriemannian` Definitions 3.1, 3.2, 3.4, the remark after Definition 3.1, Remark 3.6,
  Theorem 3.31, Lemmas 3.32, 3.33, 3.36, Remark 3.35, Exercise 3.38, Proposition 3.72. The other
  locators were verified by both passes of round 1 and the sentences that carry them are unchanged.
- Policy: no `lemma`, no `set_option`, no `#eval`, no sorry'd data, no process narrative, no
  pull-request number and no machine path in the README, the Lean file or `sources.toml`;
  `sources.toml` changes only four `cited_for` lists, each agreeing with the sections that cite the
  source.

Source independence: 11 passages compared with 7 sources (the definitions of 1.1, 1.5, 1.6, 2.2, 2.4, 3.1, 4.1, 5.1, 5.2, 5.3 and the statement of 5.4, against `gms-convergence`, `sun-zhang-collapsing`, `dong-song-pmt`, `mohsen-tangent-groupoid`, `ketterer-cones`, `bgm-degrees`, `abb-subriemannian`), none shared beyond formulas and lists of hypotheses (longest run about six words, "morphism of vector bundles … fibrewise linear"); largest share `abb-subriemannian`, 26 of 83 source mentions in the layers and scope; contents compared with `abb-subriemannian` Chapter 3 (3.1 with 3.1.1–3.1.4, 3.2 with 3.2.1–3.2.2, 3.3–3.7): independent. Only Layer 5 draws on it; 5.1, 5.2 and 5.3 all take from its 3.1, 5.3 also from 3.1.1, 3.2, 3.2.2 and 3.6, and 3.1.2, 3.1.4, 3.3–3.5 have no counterpart; the order 5.1, 5.2, 5.3, 5.4 is forced by the needs lines of 5.2, 5.3 and 5.4. The texts of `bbi-metric-geometry` and `bridson-haefliger` could not be read.

Research link: Layers 1–3 fix the notions in which Bruè–Pigati–Semola (2026), Sun–Zhang (2024), Dong–Song (2025), Deruelle–Schulze–Simon (2025) and Székelyhidi (2025) state results on tangent cones and pointed limits; Layer 5 gives the metric space of Mohsen (2024, Theorem A); Layer 4 the metrics of Berdnikov–Guth–Manin (2024). Rests on the README's consumers section and on those texts.

## Not verifiable

- `bbi-metric-geometry` (Definition 8.1.1, Chapter 3, Theorem 3.6.17) and `bridson-haefliger`
  (Theorem I.7.50): recorded as uncertified. The length criterion of 3.2 was checked against
  `ketterer-cones` Remark 5.2, which cites the theorem, and by the direct argument in the table.
- Elaboration: I ran no Lean. The comparison uses the elaborated types recorded for this head.
- Journal data in the References (volumes and years of Bruè–Pigati–Semola, Li–Wang,
  Deruelle–Schulze–Simon, Székelyhidi) and agreement of arXiv numbering with the printed versions:
  only the versions the README names were read.
- Whether a complete, non-proper pointed space can have a non-isometric complete limit partner
  (the question C01 leaves open): not computed.
- Resemblance of `Suggested.lean` to public formalisations outside the pinned libraries: not
  searched.

## Source issues

- **Error** in gms-convergence at Proposition 3.28, item B 4): the source says the integral of the test function composed with the map is taken against the measure on the whole approximating space, where the map is unconstrained off the ball; it should be the integral over the ball of radius `R_n` about the base point; affects a stated result.
- **Gap** in gms-convergence at Proposition 3.28, proof of (A) ⇒ (B): the source says choosing the indices `N(ε_k, R_k)` of the definition yields item 4; it should also take them large enough that the pushed measures are close to the limit in a metric for weak convergence; affects the proof.

## For the human reviewers

- Scope: the README says it proves no theorem of the 2015–2026 papers it cites (lines 9–11); its own theorems are textbook statements (uniqueness of proper pointed limits, the cone metric, Rashevskii–Chow, `abb-subriemannian` Theorem 3.31).
- Licence: `abb-subriemannian` was read as the authors' draft of 6 February 2019 (manifest class author-page); the README cites the 2020 Cambridge book with the draft's numbering.
- Not tested: `bbi-metric-geometry` and `bridson-haefliger` are uncertified; their four locators rest on papers that cite them.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "45d3d72f7f616741a3be7970a453a03e6015013b", "job": "RT-LengthSpacesAndPointedLimitsDictionary~2b", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
