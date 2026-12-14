<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/34357#issuecomment-7712809354 -->
Red team round 2 pass a (claude) of 45d3d72

Verdict: accepted

**Source independence:** 21 passages compared with 7 sources (the definitions of 1.5, 1.6, 2.2, 2.4, 3.1, 3.3, 5.1, 5.2, 5.3, the API of 1.1, 1.6 and 3.2, the statement of 5.4, two Checks of 5.3, and the docstrings of `IsCappedAdmissible`, `SubRiemannianStructure`, `IsAdmissible` and `rashevskii_chow`), none shared beyond formulas, standard names and lists of hypotheses; largest share `abb-subriemannian`, 26 of about 95 locators; contents compared with `abb-subriemannian` Chapter 3 (§3.1 with 3.1.1–3.1.4, §3.2 with 3.2.1–3.2.2, §§3.3–3.7): independent. Only Layer 5 draws on it; 5.2 and 5.3 each take from several of §3.1, 3.1.1, 3.1.3, §3.2, 3.2.2 and §3.6, and 3.1.2, 3.1.4, §§3.3–3.5 have no counterpart; the order 5.1, 5.2, 5.3, 5.4 is forced by the needs lines 5.2 ← 5.1, 5.3 ← 5.2, 5.4 ← 5.1–5.3. The texts of `bbi-metric-geometry` and `bridson-haefliger` could not be read.

**Research link:** Layers 1–3 fix the notions in which Bruè–Pigati–Semola (2026), Sun–Zhang (2024), Dong–Song (2025) and Deruelle–Schulze–Simon (2025) state theorems on tangent and asymptotic cones; Layer 5 gives the metric space of Mohsen (2024, Theorem A); Layer 4 the metrics of Berdnikov–Guth–Manin (2024). Rests on the README's consumers section and on these texts at the locators.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

No finding (P1 or P2). One small correction and one format note, neither blocking. Every line of
`packages/LengthSpacesAndPointedLimitsDictionary/README.md` (1156 lines) and of
`packages/LengthSpacesAndPointedLimitsDictionary/Suggested.lean` (358 lines) was read. The package
makes no supplier addition (`additions.json` is `{"additions": []}`), and the pull request changes
only the package folder (README, Lean file, `additions.json`, `metadata.toml`, `sources.toml`, three
reports).

## Round 1: each earlier remark against this head

| round-1 remark | state | witness at this head |
|---|---|---|
| pass a, F01 (P2) and pass b, C01: the bound `3ε` in the routes of 1.2 and 1.3 | repaired | 1.2 route (lines 183–190): an `(R + ε, ε)`-approximation, preimages with `d(f(x_y), y) ≤ 2ε`, "distortion at most `5ε`: at most `ε` between two pairs of the graph, `3ε` between a pair of the graph and a pair `(x_y, y)`, and `5ε` between two pairs", then `ε/6`. Recomputed: `ε`, `ε + 2ε`, `ε + 4ε`; `5ε/6 < ε`. On pass a's instance `3ε + 1/k + 1/l ≤ 5ε` for `k, l ≥ 1/ε`. 1.3 (lines 210–213): "`6/n` (`5/n` for the first step, `1/n` for the second)"; recomputed `1/n + 4/n` and `+ 1/n`. 1.1 restriction bullet (line 126): "within `2ε`", giving `d(x, p) ≤ R′ − 3ε + 2ε + ε = R′`. |
| pass a, C01: the definition of 4.1 attributed to BGM | repaired | lines 664–665: "These are the simplexwise Riemannian metrics of BGM, §3.3, which names them in the remark before Proposition 3.5 without a definition; this is the roadmap's reading of that term." The term occurs once, undefined (`bgm-degrees` line 1181). |
| pass a, C02: the unbounded-step clause on an example of bounded step | repaired | the `x^k ∂_y` Check (lines 791–792) no longer carries the clause; a last Check of 5.1 (lines 799–803) gives `∂_x, ψ(x)∂_y`. Recomputed: brackets of length `j + 1` are `0` or `±ψ^(j)∂_y`; `ψ^(j)(m) = 0` for `j < m`, `≠ 0` for `j = m`, so step `m + 1` on `{x = m}`; signs `σ_(m+1) = (−1)^(m+1) σ_m` keep `ψ ≠ 0` between integers. The locator is right (`abb-subriemannian` lines 2692–2693). "5.1, Check 4" still names the flat-function example. |
| pass b, C02: the ultrafilter limit "on the product of these compact balls" | repaired | lines 214–222: the theorem is applied to `A = B̄(q, k)`, `B = B̄(q′, k + 1)`, first along `atTop`, then along the previous ultrafilter. This matches the pinned signature (`[PseudoMetricSpace A] [MetricSpace B] [CompactSpace B]`, `[l.NeBot]`, returns `U ≤ l`); `U₂ ≤ U₁` between ultrafilters gives `U₂ = U₁`. `h_n` is defined on `B̄(q, k)` for `n ≥ k + 1` and lands in `B̄(q′, k + 1)` for `n ≥ 6`. |
| pass b, C03: the coupling of a relation had no label | repaired | lines 173–181, **The coupling of a relation**. Recomputed the mixed inequality: `φ(x, y) + φ(x″, y) ≥ d(x, x′) + d(x″, x‴) + 2η + d(y′, y‴) ≥ d(x, x′) + d(x″, x‴) + d(x′, x‴) ≥ d(x, x″)`. `C = ∅` gives `φ = ∞`, a coupling (the pinned `TauCeti.IsMetricCoupling` has only the four inequalities; `TauCeti.isMetricCoupling_top`). |
| pass b, N01: two unused binders in Layer 5 | repaired | the `variable` line of Layer 5 (lines 274–278) no longer has them; the elaborated types of `ccEDist_pos` and `rashevskii_chow` keep `IsManifold I ∞ M`, `ContMDiffVectorBundle ∞ F U I`, `FiberBundle`, `VectorBundle`, `T2Space`, `ConnectedSpace`, both `FiniteDimensional` binders and `I.Boundaryless`. |

No repair introduced an error: each changed passage was recomputed (rows above and the tables
below).

## C01 — In the smooth comparison of 3.2 the lower bound is stated in the wrong direction

The route of the last item of 3.2 (line 549–550) says that a curve `(r(t), z(t))` "has cone speed
`√(r′² + r²|z′|²)`, which bounds the cone distance from below". The inequality that holds, and that
the route needs, is the opposite one: the integral of that speed is the length of the curve in the
smooth cone, and it is at least the cone distance of the endpoints, so the cone distance bounds the
Riemannian distance from below. The next clause ("give the upper bound") shows this is what is
meant. An implementer reading the sentence literally looks for `length ≤ coneDist`, which is false
(a curve of length `10` between `[1, z]` and `[2, z]`, at cone distance `1`). Smallest change: "whose
integral is at least the cone distance of the endpoints, so the Riemannian distance is at least the
cone distance".

## N01 — "already completeness fails without it" in the first Check of 1.3 can be read two ways

The sentence (line 231) can mean "the limit need not even be complete" (what the example `(ℚ, 0)`
shows) or "completeness of the limits is not enough for uniqueness" (which the example does not
show, `ℚ` being incomplete). Wording such as "without it a limit need not even be complete" would
remove the doubt.

## The pass: declarations of `Suggested.lean`

27 declarations (11 definitions and structures, 2 instances, 4 further definitions of Layer 5, 10
theorems with `sorry`; the 28th entry of the elaboration listing is the word `on` of a docstring).
I ran no Lean. I compared the elaborated type of each declaration, as recorded for this head, with
its README statement. The four definitions of Layer 5 listed as having lost section binders lost
none: `[∀ x, TopologicalSpace (U x)]`, `[∀ x, AddCommGroup (U x)]` and `[∀ x, Module ℝ (U x)]` are
present in their elaborated types as anonymous instance binders.

| declaration | section and context | instances tried, values on each side | result | change |
|---|---|---|---|---|
| `IsPointedApprox` (1.1) | Layer 1; `X : Type u`, `Y : Type v`, `MetricSpace` | `X = [0,1]`, `Y = [0, 1+ε]`, `f(x) = x` (`x < 1`), `f(1) = 1 − ε/2`: distortion `ε/2`; `infDist(1+ε, image) = ε`, no `x` with `d(f x, 1+ε) ≤ ε`; `R < 0`: both balls empty | closed thickening, as README | none |
| `PointedGHConverges` (1.1) | filter `l` on `ι`, `X : ι → Type u` | `([−i,i], 0) → (ℝ, 0)`; `([−i,i], i) → ([0,∞), 0)`; `l = ⊥`: every limit | as README | none |
| `PointedGHConverges.exists_isometryEquiv` (1.3) | `[l.NeBot]`, `Y`, `Y′` proper, universes `u, v, w` | constant `(ℝ,0)` to `(ℝ,0)` and `(ℚ,0)`: `ℚ` not proper; `([0,1],0)` and `([0,1],1/2)`: distances from base reach `1` against `1/2`; `l = ⊥` would give both, excluded; `h_n(q) = f′_n(p) = q′`; `g ∘ f` maps each compact ball into itself, onto by `Isometry.surjective_of_compactSpace` | true | none |
| `pointedGHConverges_iff_closedBall` (1.4) | `[TauCeti.IsLengthSpace Y]` (class on `PseudoEMetricSpace`), nothing on `X i`, any `l` | `⇐`, any `Y`: `D = R`, extend by `q`; `closedBall q (R − ε) ⊆ B̄(q, D)`. `⇒`: from a `(D, δ)`-approximation, images at distance `≤ D + δ` moved `≤ 2δ` into the ball (distortion `5δ`); `y ∈ B̄(q, D)` moved `≤ 4δ` into `B̄(q, D − 3δ)`, preimage in `B̄(p, D)` at `≤ 2δ`, total `≤ 8δ`; for `R < D`: `d(x, p) ≤ R − ε + 13δ ≤ R`. Without length: `{0} ∪ {2^(−2^j)}`, unit balls `→ {0}`, limit ball `{0, 1}` | true as typed | none |
| `IsCappedAdmissible`, `cappedPointedDist` (1.5) | `φ : X → Y → ℝ≥0∞`; `sInf (insert (1/2) …)` | `({0,a},0)` against `∗`: `s = φ(0,∗) < ε` (strict, since `0` is within `1/ε` of itself), `t = φ(a,∗)`, `|s − t| ≤ a ≤ s + t`; admissible iff `ε > a/2` or `ε ≥ 1/a` (and `ε < 1/2`); value `min(1/2, a/2, 1/a)`: `1/4` at `a = 4`, `1/2` at `a = 2`. Point against `(ℝ, 0)`: `2/ε ≤ 2ε` impossible, value `1/2`. Empty admissible set: `sInf {1/2} = 1/2`. An admissible coupling is finite: `φ(x, y) ≤ d(x, p) + φ(p, q) + d(q, y)` | as README and Sun–Zhang, Definition 2.1 | none |
| `cappedPointedDist_triangle` | three universes | glue by `⨅ y, φ₁ x y + φ₂ y z` (`TauCeti.IsMetricCoupling.comp`); `d(y, q) < 2ε₁ + 1/(ε₁+ε₂) ≤ 1/ε₂` iff `ε₂(ε₁+ε₂) ≤ 1/2`, true since `ε₁ + ε₂ < 1/2`; the symmetric bound needs `ε₁(ε₁+ε₂) ≤ 1/2`; sum `≥ 1/2`: cap | true | none |
| `pointedGHConverges_iff_tendsto_cappedPointedDist` | any `l`, any metric spaces | `⇒`: 1.2 (b) at `R = 1/ε`, built from `(R + ε′, ε′)`-approximations so that all of `B̄(q, R)` is covered; `⇐`: admissible `ε″ < min(ε, 1/R, 1/2)` gives `B̄(p, R) ⊆ {d < 1/ε″}`, then (b)⇒(a): distortion `2ε`, `y ∈ B̄(q, R − 3ε)` has `x` with `d(x, p) < R − ε`; `l = ⊥`: both sides true | true | none |
| `Rescaled`, `Rescaled.instMetricSpace` (2.1) | Layer 2; `c : {c : ℝ // 0 < c}` | `{0,1}` by `2`: `{0,2}`; `c ≤ 0` excluded by the subtype; proofs real | real bodies | none |
| `IsTangentCone` (2.2) | `ProperSpace Y ∧ ∃ c n → ∞, …` | `[0,1]` at `0`: `[0, n] → [0, ∞)`; `{0} ∪ {4^(−k)}`: `{0} ∪ 4^ℤ` along `4^(−k)`, `{0} ∪ ½·4^ℤ = {0} ∪ 2·4^ℤ` along `2·4^(−k)`; `2·4^m = 1` has no solution | as README | none |
| `isTangentCone_unique_of_tendsto` | filter `comap Subtype.val atTop` on `{c > 0}` | existence: `c n = n + 1`; uniqueness: any `c′ n → ∞` tends to the filter, then 1.3 along `atTop`; `ProperSpace Y′` comes from `IsTangentCone` | true; not one tactic | none |
| `EuclideanCone`, `coneDist`, `exists_metricSpace_euclideanCone` (3.1) | Layer 3; `Option ({r // 0 < r} × Z)` | radicand `≥ (r − s)²`; zero forces `r = s` and `min(π, d) = 0`; `Z = ∅`: a point; two points at distance `1`: `2 sin(1/2) ≈ 0.9589`; at `π` or `4`: `2` (untruncated `2|sin 2| ≈ 1.8186`); triangle inequality when `θ₁₂ + θ₂₃ ≥ π`: the planar broken line meets the ray opposite to the first point at `Q`, length `≥ r₁ + |Q| + r₃ − |Q|` | metric | none |
| `AngleSphere`, `AngleSphere.instMetricSpace`, `exists_equiv_euclideanCone_angleSphere` | `n : ℕ` | `n = 0`: sphere empty, both sides one point; `n = 1`: two points at angle `π`, cone `ℝ`; `‖ru − sv‖² = r² + s² − 2rs cos(angle)`, angle `≤ π`; `dist(0, sv) = s` | true for every `n` | none |
| `properSpace_euclideanCone_iff` (3.2) | any `MetricSpace (EuclideanCone Z)` with `dist = coneDist` | `Z = ∅`: point, proper, `∅` compact; `Z = ℕ` discrete: unit sphere closed, bounded, not compact; sphere metric `2 sin(min(π, d)/2)` has the topology of `Z` | true | none |
| `iteratedBrackets`, `IsBracketGenerating` (5.1) | Layer 5; `𝒳 : Set (Π x, TangentSpace I x)` | Heisenberg: `[X₁, X₂] = (½ + ½)∂_z`; `∂_x, x^k∂_y`: `k!·∂_y` at length `k + 1`; `dim M = 0`: span in the zero space is `⊤`; nesting as in ABB (3.1) | as README | none |
| `SubRiemannianStructure`, `horizontalFields`, `IsAdmissible`, `ccEDist` (5.2–5.3) | `[IsManifold I ∞ M] [ContMDiffVectorBundle ∞ F U I]` in each type | constant curve with control `0`: admissible, `ccEDist x x = 0`; Cantor curve: not Lipschitz, excluded; `(t, t²)` for `(u₁, x²u₂)`: control `2/t`, excluded; `∫⁻` unchanged by an a.e. change of `u` | as README | none |
| `ccEDist_pos` (5.3) | `[T2Space M] [FiniteDimensional ℝ E] [FiniteDimensional ℝ F]`; no connectedness, boundary allowed | line with two origins: `d(0₁, 0₂) ≤ 2δ`, excluded by `T2Space`; rank `0`: `∞ > 0`; with boundary: `M` is still locally compact and the chart estimate `|γ(1) − γ(0)| ≤ C_K ∫|u|` holds | true | none |
| `rashevskii_chow` (5.4) | adds `[ConnectedSpace M] [I.Boundaryless]`, `IsBracketGenerating I S.horizontalFields` | two planes: `∞` between them; `e^(−1/x)` on `x > 0`: `d((−1,0),(−1,δ)) ≥ 2`; `dim M = 0`: a point; `ε = ⊤` in the basis gives `M`; no second countability needed (the proof is local, and the conclusion makes `M` metrizable) | true | none |

## The pass: README targets

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions | `{0,2}` to a point; cone at distance `4`; Heisenberg; cone measure | distortion `2`, `ghDist = 1`; `2` against `1.819`; `[X₁,X₂] = ∂_z`; `2π·½ = π` | hold | none |
| 1.1 API and Checks | restriction `R′ ≤ R`; Dong–Song form; dense subset and completion; spheres; compact case | `d(x,p) ≤ R′`; `d(x,p) ≤ R − ε + 2ε′`; `(R, ε/2)` gives `(R, ε)` to the completion; heights `≤ ρ²/(2R)`; correspondence of distortion `ε + 4ε`; `ghDist ≥ (i − 1)/2` | hold | none |
| 1.2 | (a)⇒(c)⇒(b)⇒(a); empty and one-pair relations | `5ε/6 < ε`; `η = ε/2`; `(R, 3ε)`; `φ = ∞`; distortion `0` | hold | none |
| 1.5 other bullets | `δ` added to cross distances; distance `0` between proper spaces | still a metric on `X ⊔ Y`, same infimum; constant sequence and 1.3 | hold | none |
| 1.6 and API | `Leb/i + (1 − 1/i)δ₀` on `[0,1]`; `[0,1] ∪ {n}` with `Leb + δ_n`; single sequence ⇒ definition | identity maps, limit `δ₀` on `[0,1]`; a constant map to `{0}` has distortion `1`; integral of `1` over `X_n` is `2`; `μ_n ≤ ν_n`, equal on `B(q, R − ε_n)`, supported in `B̄(q, R + ε_n)`, squeeze when the sphere is `m`-null | hold | none |
| 2.1–2.2 | `(cR, cε)`; `t_n/c`; locality; `{0} ∪ {2^(−2^j)}`; moving base points | approximations rescale; `2^(2^(j−1))(1 + 1/j) → ∞`, `2^(−2^j)(1 + 1/j) ≤ 2^(1−2^j)`; `([0, 1/t_n], 1/√t_n) → (ℝ, 0)` | hold | none |
| 2.3 | `ℝⁿ`; `[0,∞)` at `0` | push-forward of `Leb` by `x/t` is `tⁿ Leb`, so `Leb/ω_n`; `θ·m_Y = Leb`; unit ball mass `1` | hold | none |
| 2.4 | `ℤ`; `[0,∞)` at `5`; `{0} ∪ {4^k}`; change of base point | `(ℝ,0)`; `5/t_n → 0`; `4^ℤ`, `2·4^ℤ`; distortion grows by `d(p,p′)/t_n` | hold | none |
| 3.1 Checks | chordal sphere; `β = 1/k` | `2 sin 1 ≈ 1.683`; chord `≤ 2 < π` and chord `<` arc; `min_g |x − g y| = √(r² + s² − 2rs cos θ_min)` | hold | none |
| 3.2 | length criterion; two circles at distance `π`; `Z = {a, b}` | agrees with Ketterer, Remark 5.2; cone distance `2`, Riemannian `∞`; `0.959` against length `≥ 2` | hold | C01 |
| 3.3–3.4 | `ℝⁿ`, `k = n`; sup metric; ball mass; dilation; `n = 1` | `C(∅) = {o}`; `1` against `√2`; `m_Z(Z) R^N/N`; `(δ_c)_♯ μ = c^(−N) μ`; `toSphere` gives mass `1·Leb(0,1) = 1` to each point | hold | none |
| 3.5 | `C_β`; `ℝⁿ/Γ`; half-plane; tripod; vertex of a compact cone | `2ε sin(πβ/2) < 2ε`; six points at spacing `πβ/3 > π/3`, chords `> ε`; a pair at distance `π` forces `Γ = 1`; no point at `2ε`; three points pairwise `2ε` | hold | none |
| 4.1–4.3 | `3,4,5`; `1,1,3`; ray `2^(−n)`; two-edge paths of length `2/n`; edge of lengths `1`, `L` | `(9+16−25)/2 = 0`; `1 − 49/4 < 0`; `d(v_(m+1), v_n) ≥ 2^(−m−1)`; distance `0`; constants `L`, `1/L` | hold | none |
| 5.1–5.2 | `[aX, bY]`; Grushin; scaling by `t⁻²` | `ab[X,Y] + aX(b)Y − bY(a)X`; `∂_y = (1/x)X₂`, norm `1/|x|`; norms divided by `t` | hold | none |
| 5.3–5.4 | Heisenberg; two origins; `e^(−1/x²)`; reversed flows | `2√(π|c|)`; `|z| ≤ L²/2`; `2δ`; `φ(a) = √δ`, cost `2a + √δ → 0`; `e^(−ŝ₁X₁) ∘ ⋯ ∘ e^(−ŝ_nX_n)` undoes `X_n` first | hold | none |

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | GromovHausdorffProkhorov 1.4 | yes, on main | yes: the coupling `⨅ d(x,x′) + η + d(y′,y)` of a correspondence of distortion `≤ 2η`, carriers in `Type` | 1.2 proves the form for relations in any universe itself |
| 2.1 | GromovHausdorffProkhorov 3.7 | yes | yes: scaling of compact classes | comparison only |
| 1.6 Check, scope | OptimalTransport §15.6 | yes | yes: Gromov–Prokhorov distance by common embeddings, measured convergence on supports | comparison only |
| scope | GromovHausdorffProkhorov 6.3 | yes | yes: measured convergence on the support quotient | comparison only |
| scope | OptimalTransport 3.9 | yes | yes: the measured-metric carrier; `TauCeti.MetricMeasureSpace` is pinned | — |
| scope | OptimalTransport 14.5, Layer 14 | yes | yes: heat flows under pointed measured Gromov convergence; curvature-dimension | not consumed |
| scope | TopologicalDataAnalysis 5.4 | yes | yes: correspondences and the distortion formula | pinned |
| 2.2 | HopfRinow Layer 0 (Completed/HopfRinow) | yes | yes: the restriction of the Riemannian distance to open submanifolds | used by the Riemannian Check only |
| 5.3 | HopfRinow Layer 0 (Completed/HopfRinow) | yes | yes: the piecewise `C¹` comparison of the Riemannian distance | `*Needs:*` lists it for the first Check only |
| contracts | HopfRinow Layer 0 (Completed/HopfRinow) | yes | yes: both of the above | Checks only |
| scope, contracts | Completed/HopfRinow Layer 4 | yes | yes: the metric length-space and geodesic-space API | pinned |
| scope | GeometricTopology §11.1 | yes | yes: the realization | pinned |
| scope | DifferentialGeometry Layer 4 | yes | yes: distributions, Frobenius | pinned |
| scope | CATZeroSpaces | yes, on main | named only as not treated here | no dependency |

Dependency check, as run on this head:

    depcheck: 24 roadmaps, 100 edges, 0 problem(s)

No UPWARD and no CYCLE line. Every supplier is on main or completed.

## Verified sound

- Declarations read: 27 of 27. No `set_option`, no `lemma`, no sorry'd data, no `True` placeholder,
  no hypothesis containing its conclusion, no `#check`/`#eval`, no line over 100 characters. No
  declaration is padding by the one-tactic probe. All 27 names appear in the README.
- Headline theorems of the summary: uniqueness of proper limits and of the tangent cone, the ball
  criterion, the capped distance (triangle inequality, convergence), the cone metric, properness,
  the isometry of the cone over the angle sphere with `ℝⁿ`, positivity of the Carnot–Carathéodory
  distance and Rashevskii–Chow are stated; the finite piecewise Riemannian complexes are named in
  the module docstring as not statable, with the missing carriers.
- Targets read: 22 sections; about 60 Checks recomputed, none false, vacuous or a restatement.
- Pinned declarations opened at the pins: all 32 Tau Ceti names of the contracts (file and
  namespace as written; `TauCeti.IsLengthSpace` is a class on `PseudoEMetricSpace`, so 4.2 may use
  it for an extended pseudometric; `TauCeti.IsGeodesicSpace` needs `PseudoMetricSpace`, which 4.3
  supplies on components) and 21 Mathlib names. The pinned Tau Ceti has no
  `isMetricCoupling_of_isCorrespondence` yet and nothing that states a target of this roadmap.
- Ownership: searched every roadmap on main, the completed ones and the 26 open heads for pointed
  Gromov–Hausdorff convergence, tangent and asymptotic cones of metric spaces, Euclidean cones over
  metric spaces, piecewise Riemannian metrics, Carnot–Carathéodory distances and Rashevskii–Chow.
  The hits (RicciFlow, GeometricCurrents, RiemannianGeometry, PositiveScalarCurvature,
  YoungIntegrationAndRoughPaths, ContinuumRandomTrees, OptimalTransport, QuasiregularMaps) use the
  words for other objects or name the notion as outside their scope. No second owner; no package on
  the board overlaps.
- Locators verified against the texts in this pass: 57. `abb-subriemannian`: Definitions 3.1 (with
  the remark on unbounded step), 3.2 (i)–(iii), 3.3, (3.4), 3.4, Remark 3.6, Definition 3.8,
  Exercise 3.9, Definitions 3.11, 3.14, Lemma 3.12, §3.1.3 Examples 1 and 4, Definition 3.30,
  Theorem 3.31, (3.25), Lemmas 3.32, 3.33, 3.36, Remark 3.35, Steps 1–3, §3.2.2, Exercise 3.38,
  Definition 3.69, Proposition 3.72. `gms-convergence`: (2.1), (3.1a,b), Definition 3.24 and its
  attribution to BBI 8.1.1, Remarks 3.25, 3.27, Proposition 3.28. `sun-zhang-collapsing`: Theorem
  1.2, §2.1, Definition 2.1, Lemmas 2.2, 2.3, §2.2, Example 3.12. `dong-song-pmt`: §2.3 (both
  uses). `mohsen-tangent-groupoid`: introduction, Theorem A, §8, (32). `bps-noncollapsed`: (1.3)
  and the regular set, Theorem 1.4 (ii), Lemma 12.16. `dss-ricci-pinched`: (1.3), §1.
  `ketterer-cones`: introduction, Definition 5.1, Remark 5.2. `bgm-degrees`: Theorem B, the remark
  before Proposition 3.5. `szekelyhidi-kerd`: Theorems 4 and 36.
- Policy: no pull-request number, process narrative or machine path in the README, the Lean file
  or `sources.toml`.

Source independence: 21 passages compared with 7 sources (the definitions of 1.5, 1.6, 2.2, 2.4,
3.1, 3.3, 5.1, 5.2, 5.3, the API of 1.1, 1.6 and 3.2, the statement of 5.4, two Checks of 5.3, and
the docstrings of `IsCappedAdmissible`, `SubRiemannianStructure`, `IsAdmissible` and
`rashevskii_chow`), none shared beyond formulas, standard names and lists of hypotheses; largest
share `abb-subriemannian`, 26 of about 95 locators; contents compared with `abb-subriemannian`
Chapter 3 (§3.1 with 3.1.1–3.1.4, §3.2 with 3.2.1–3.2.2, §§3.3–3.7): independent. Only Layer 5
draws on it; 5.2 and 5.3 each take from several of §3.1, 3.1.1, 3.1.3, §3.2, 3.2.2 and §3.6, and
3.1.2, 3.1.4, §§3.3–3.5 have no counterpart; the order 5.1, 5.2, 5.3, 5.4 is forced by the needs
lines 5.2 ← 5.1, 5.3 ← 5.2, 5.4 ← 5.1–5.3. The texts of `bbi-metric-geometry` and
`bridson-haefliger` could not be read.

Research link: Layers 1–3 fix the notions in which Bruè–Pigati–Semola (2026), Sun–Zhang (2024),
Dong–Song (2025) and Deruelle–Schulze–Simon (2025) state theorems on tangent and asymptotic cones;
Layer 5 gives the metric space of Mohsen (2024, Theorem A); Layer 4 the metrics of
Berdnikov–Guth–Manin (2024). Rests on the README's consumers section and on these texts at the
locators.

## Not verifiable

- `bbi-metric-geometry` (Chapter 3, Theorem 3.6.17, Definition 8.1.1) and `bridson-haefliger`
  (Theorem I.7.50): no text. Checked only through Ketterer, Remark 5.2, and Gigli–Mondino–Savaré,
  §3.5, which cite the first two.
- Not opened in this pass: the exponents of BPS §3.2 and BPS Theorems 1.1, 1.6; DSS Theorem 1.3;
  Székelyhidi (3); Chen–Viaclovsky–Zhang Theorem 1.13; Li–Wang Definition 3.7 and Theorem 1.3;
  Lee–Naber–Neumayer Definition 2.2; Lafont–Ruffoni §2.1.4; Dong–Song Theorem 1.3. None supports
  a stated result; they are cited for the use of the vocabulary or as out of scope.
- Elaboration: I ran no Lean. The signature comparison uses the elaborated types recorded for this
  head.
- The sentence of 2.1 that no pinned library has rescaling of noncompact spaces, and the module
  docstring's claim that the pins have no Riemannian metric on closed simplices: I found none by
  searching the pinned metric-space and realization files, which is not a proof of absence.
- Publication data of Bruè–Pigati–Semola and Li–Wang (journal, volume, year).

## Source issues

- **Misprint** in gms-convergence at Proposition 3.28, item (B4): the source says the test function composed with the map is integrated over the whole approximating space; it should be over the ball of radius `R_n` about the base point, where alone the map is controlled; affects a stated result.

## For the human reviewers

- Scope: the roadmap is a dictionary. Its own theorems are textbook facts (uniqueness of proper
  pointed limits, the cone metric, Rashevskii–Chow); the 2023–2026 papers are cited for their
  vocabulary, and none of their theorems is proved (README lines 9–11).
- Licence: `abb-subriemannian` was read as the authors' draft of 6 February 2019 from an author's
  page (`sources.toml`); its numbering was not compared with the 2020 printed book.
- Not tested: `bbi-metric-geometry` and `bridson-haefliger` are uncertified; four README mentions
  of the first and one of the second rest on citing papers only.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "45d3d72f7f616741a3be7970a453a03e6015013b", "job": "RT-LengthSpacesAndPointedLimitsDictionary~2a", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
