# DESIGN-LengthSpacesAndPointedLimitsDictionary: design report

## What the design covers

`packages/LengthSpacesAndPointedLimitsDictionary/design/README.md` and `design/plan.json` describe a
dictionary roadmap in 5 layers, 21 targets and 64 Checks, with no gap entry
(`design.validate_plan`: no problems; `design_summary`: "5 layers, 21 targets, 64 tests, 0 gaps").

| Layer | Sections | Content |
| --- | --- | --- |
| 1 Pointed Gromov–Hausdorff convergence | 1.1–1.6 | `(R, ε)`-approximations and convergence along filters; coupling and relation forms; uniqueness of proper limits; ball criterion for length limits; Sun–Zhang's capped distance; pmGH convergence |
| 2 Rescaled spaces, tangent cones and asymptotic cones | 2.1–2.4 | rescaled type synonym; tangent cones (moving base points, regular points); measured tangent cones; asymptotic cones |
| 3 The Euclidean cone over a metric space | 3.1–3.5 | cone metric and angle sphere; cross-sections, properness, length structure, comparison with Tau Ceti's smooth cone; `k`-symmetric cones (`ℓ²`); cone measures; flat cones |
| 4 Piecewise Riemannian metrics on simplicial complexes | 4.1–4.3 | metrics on closed simplices of Tau Ceti realizations; length pseudometric; finite complexes |
| 5 Bracket-generating families and Carnot–Carathéodory distances | 5.1–5.3 | Hörmander condition and step; sub-Riemannian structures (ABB Def. 3.2 generality); admissible curves and `d_CC` |

Map from the triage's targets: T1 → Layer 1; T2 → Layer 2; T3 → Layer 3; T4 → Layer 4; T5 → 5.1;
T6 → 5.2–5.3. Every target of the triage is planned; no target was merged into this one.

### Departures from the triage, with reasons

1. **Carrier of the piecewise Riemannian metrics (Layer 4).** The triage made
   PolyhedralAndCubicalComplexesDictionary the supplier of complexes of simplices. That target
   (TauCetiProject/TauCetiRoadmapJobs issue 34082) is still `state:available`: it is not on the
   board, not in `ORDER.txt`, not on main and not in an open pull request, so it cannot supply.
   Tau Ceti already has the realization of an abstract simplicial complex
   (`AbstractSimplicialComplex.Realization`, faces, carriers, quotient presentation, compactness of
   finite realizations; recorded in GeometricTopology §11.1). Layer 4 is stated on it. The papers
   need no more: BGM, Theorem B and §3.3, use simplicial complexes; Lafont–Ruffoni §2.1.4 uses
   `M_κ` cell complexes, which stay with the polyhedral dictionary (Scope). The triage's non-example
   "infinitely many edges between two vertices" is not a simplicial complex; it became two-edge
   paths `a – m_n – b`.
2. **No `M_κ` agreement Check.** For `κ ≠ 0` a geodesic simplex read in barycentric coordinates
   through a gnomonic or Klein chart depends on the chart, and the charts of two simplices disagree
   on a shared face by a projective map, so face compatibility in barycentric coordinates is not
   automatic. The flat case (`κ = 0`, metrics from edge lengths) is in 4.1 with a computed Check.
   The comparison belongs to the later dictionary that owns `M_κ` complexes.
3. **Suppliers trimmed.** SmoothBundlesConnections B2.2 is not used: the Euclidean bundle of 5.2 is
   Mathlib's `Bundle.ContMDiffRiemannianMetric`. OptimalTransport 8.1 is not used: absolutely
   continuous curves on a manifold are chart-wise (Mathlib `AbsolutelyContinuousOnInterval`).
   TopologicalDataAnalysis 5.4, OptimalTransport 14.1 and DifferentialGeometry Layer 4 are cited
   through the Tau Ceti declarations that realize them.
4. **Flat cones.** The triage's definition ("locally Euclidean off the singular set", with the
   singular set defined as the points without Euclidean neighbourhood) is a tautology: every space
   satisfies it. 3.5 defines a flat metric cone by "every point other than the vertex is locally
   Euclidean". The triage's example "`ℝⁿ/Γ` for finite `Γ ⊂ O(n)`" is false without freeness:
   `ℝ³/⟨rotation by π⟩` is singular along a line. The Check now assumes `Γ` acts freely on
   `S^(n−1)`.
5. **Regular points (2.2)** follow BPS, DSS and Székelyhidi (unique tangent cone `ℝⁿ`); "locally
   Euclidean point" (3.5) is the different, metric notion, and 3.5 relates the two.

## Catches recorded in the adversarial pass

- **GMS, Proposition 3.28, (A) ⇒ (B).** As printed, (B4) integrates `φ ∘ f_n` over all of `X_n`
  for `φ` bounded continuous with bounded support. When the limit is bounded, `φ = 1` qualifies and
  (A) ⇒ (B) fails: `X_n = [0, 1] ∪ {n}` with `m_n = Leb|[0,1] + δ_n` converges pmGH to
  `([0, 1], Leb, 0)` (the far point leaves every ball), but every Borel `f_n : X_n → [0, 1]` gives
  `∫ 1 ∘ f_n dm_n = 2 ≠ 1`. GMS's proof sets `f_n` "arbitrary" off `B_{R_n}`. The design states the
  single-sequence form with the integral over `B̄(p_n, R_n)` and keeps the example as a Check (1.6).
- **Support quotient.** The triage contrasted Check 4 of T1 with "the support quotient of
  OptimalTransport §15.6"; the supports `[0, 1]` do not converge to `{0}` in Hausdorff distance, so
  the contrast is with the Gromov–Prokhorov limit (as GromovHausdorffProkhorov 6.2 notes).
- **Ball criterion.** Dong–Song state it for length spaces `X_i`; only the limit's length structure
  is used, and only for one implication (1.4).
- **Admissible curves.** Without the Lipschitz requirement the Cantor curve gives
  `d_CC((0,0),(1,0)) = 0`; without bounded controls ABB Remark 3.6's curve would be admissible
  (5.3, Checks).
- **Smooth cone comparison** needs `Z` connected (two circles: cone distance `2`, smooth-cone
  distance `∞`).

## Adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1 distortion convention | `{0, 2}` → point | distortion `2`; `ghDist = 1` (`ghDist_eq_iInf_distortion`) | unhalved, consistent with Tau Ceti | witness in Conventions |
| 1.1 margin `R − ε` | `{0} ∪ {2^(−2^j)}`, `t_j = 2^(−2^j)/(1+1/j)` | rescaled points `1 + 1/j`, `≤ 2^(1−2^j)`, `≥ 2^(2^(j−1))`; unit balls → `{0}`, limit ball `{0,1}` | covering `B̄(q, R)` would fail at `R = 1` | Check in 2.2, cited by 1.4 |
| 1.1 base point | `([−i,i], 0)`, `([−i,i], i)` | limits `ℝ`, `[0, ∞)` | holds | Check |
| 1.1 spheres | radius `R`, chordal `ρ`-ball | vertical defect `h ≤ ρ²/R`; arc − chord `O(ρ³/R²)` | holds for both metrics | Check states the bounds |
| 1.1 → `GHSpace` | `[0,1] ∪ {i}`; constant `([0,1], 1/2)` | `ghDist ≥ (i−1)/2`; GH-convergent, not pointed to `([0,1],0)` | diameter bound needed; converse false | two non-examples |
| 1.1 restriction | `(R, ε)` → `(R′, 3ε)` | `d(x,p) ≤ d(y,q) + 2ε ≤ R′ − ε` | holds | API |
| 1.1 dense subsets | constant `(ℝ,0)` → `(ℚ,0)` | approximations by rounding to rationals | holds | API, Check in 1.3 |
| 1.2 (b) ⇒ (a) | coupling with cross `< ε` | distortion `≤ 2ε`; `d(x, p_i) < R − ε` for `y ∈ B̄(q, R−3ε)` | holds | route |
| 1.2 (c) covering clauses | relation `{(p_i, q)}` | distortion `0` | clauses needed | Check (the triage-era "empty relation" fails since `(p_i,q) ∈ C`) |
| 1.2 coupling from relation | GHP 1.4 needs a correspondence | apply on domain/range of `C`, extend by `comp`, `of_isometry` | holds | route names the extension |
| 1.3 uniqueness | `ℚ` vs `ℝ`; `([0,1],0)` vs `([0,1],1/2)` | non-isometric limits without completeness; isometric but not pointed | properness needed; base points matter | Checks; BBI Chapter 8 locator dropped (not readable), "proved here" |
| 1.3 surjectivity step | isometric self-map of compact ball | `Isometry.surjective_of_compactSpace` (Tau Ceti) | available at pin | cited |
| 1.4 ⇒ (length limit) | `y` with `D < d(y,q) ≤ D+δ`; `y ∈ B̄(q,D)` | moves `≤ 2δ` and `≤ 4δ` | holds with only `Y` length | constants corrected |
| 1.4 X_i not length | `(1/i)ℤ` | balls `(1/i)ℤ ∩ [−D, D]` → `[−D, D]` | holds | Check |
| 1.5 capped distance | `({0,a},0)` vs point | `min(1/2, a/2, 1/a)`; `a = 4`: `1/4`; `a = 1`: `1/2` | computed both directions | Check |
| 1.5 cap | point vs `(ℝ,0)` | admissible needs `2/ε ≤ 2ε`, i.e. `ε ≥ 1` | value `1/2` | Check |
| 1.5 triangle inequality | `ε₁, ε₂ < 1/2`, `ε₁+ε₂ < 1/2` | need `1/(ε₁+ε₂) + 2ε₁ ≤ 1/ε₂` ⇔ `ε₂(ε₁+ε₂) ≤ 1/2` (here `< 1/4`) | holds | route |
| 1.5 metric vs pseudometric couplings | add `δ` to cross distances | axioms preserved (`d ≤ 2(φ+δ)`) | same infimum | sentence in 1.5 |
| 1.6 test functions | `([−i,i], Leb)` → `(ℝ, Leb)` | `∫ 1 d Leb = ∞` | bounded support needed | Check |
| 1.6 whole carrier | `Leb/i + (1−1/i)δ₀` on `[0,1]` | restricted measures → `δ₀`; supports `[0,1]` at Hausdorff distance `1` from `{0}` | pmGH limit `([0,1],δ₀,0)`; GP limit a point | Check corrected |
| 1.6 Prop 3.28 | `[0,1] ∪ {n}`, `Leb + δ_n` | `∫ 1 ∘ f_n dm_n = 2`, limit mass `1` | GMS (B4) fails for bounded limits | integral over the ball; Check |
| 2.1 rescaling | `{0,1}` by `2` | `{0,2}` not isometric | rescaling changes the space | Check |
| 2.2 interval | interior point, endpoint `0` | `ℝ`, `[0,∞)` | holds | Check |
| 2.2 non-uniqueness | `{0} ∪ {4^(−k)}`, `t = 4^(−k)` vs `2·4^(−k)` | distances from base point `4^ℤ` vs `2·4^ℤ`; `1` in first only | two tangent cones | Check |
| 2.2 moving base points | `[0,1]`, `x_n = t_n`, `√t_n`, `0` | `([0,∞),1)`, `(ℝ,0)`, `([0,∞),0)` | limits need not be cones | Check |
| 2.2 Riemannian | chart with isometric differential | metric within `1 ± δ` of `g_x` on small balls | unique tangent cone `ℝⁿ` (boundaryless, connected) | Check with route via Tau Ceti comparisons |
| 2.3 normalization | `(ℝⁿ, Leb)`; `([0,∞), Leb)` | `Leb/ω_n`; `θ = ω_n`; unit-ball mass `1` | consistent | Checks |
| 2.4 base point | `[0,∞)` at `5` | limit `([0,∞), 0)` | limit base point is the end | Check |
| 2.4 compact, `ℤ` | diameter `→ 0`; gaps `1/t_n → 0` | point; `ℝ` | holds | Checks |
| 3.1 truncation | `d(a,b) = 4` | `2` vs `2|sin 2| ≈ 1.8186` | truncation pinned | Conventions + Check |
| 3.1 sphere metric | antipodal `u, −u` | chordal: `2 sin 1 ≈ 1.683`; angle: `2` | chordal sphere wrong | Check |
| 3.1 degenerate | `Z` = point, `Z = ∅` | `[0,∞)`, `{o}` | holds | Check |
| 3.1 `β = 1/k` | circle of length `2π/k` | `min_j |re^{iφ} − se^{i(ψ+2πj/k)}|` = cone formula | holds (`θ ≤ π/k ≤ π`) | Check |
| 3.2 properness | `Z = ∅`; compact `Z`; unit sphere | sphere metric `2 sin(min(π,d)/2) ≥ (2/π)·min(π,d)` | proper ⇔ `Z` compact | API |
| 3.2 length structure | `Z = {a,b}`, `d = 1` | `2 sin(1/2) ≈ 0.959` vs curves `≥ 2` | not length, as BBI 3.6.17 predicts | Check |
| 3.2 smooth comparison | `Z` two circles at distance `π` | cone `2`; smooth cone `∞` | connectedness needed | hypothesis + Check |
| 3.3 product metric | `ℝ × C(S⁰)`; `(0,0)`–`(1,1)` | sup `1`, `ℓ²` `√2` | `WithLp 2` needed | Check |
| 3.3 `k = n` | `ℝⁿ = ℝⁿ × C(∅)` | `C(∅) = {o}` | holds | Check |
| 3.4 exponent | circle `2π`, `N = 2`; Ketterer's exponent read as `N` | `π`; `2π/3` | convention pinned | Conventions + Check |
| 3.4 sphere | `toSphere` of Lebesgue, `N = n`; `n = 1` | Lebesgue via `measurePreserving_homeomorphUnitSphereProd`; `toSphere {1} = vol (0,1) = 1` | holds | Check |
| 3.5 cone angle | `β < 1`, `β = 1`, `β > 1` | diameter `2ε sin(πβ/2) < 2ε`; six points at gaps `πβ/3 > π/3`, pairwise `> ε` | vertex Euclidean iff `β = 1` | Check |
| 3.5 quotients | `Γ` free, `Γ ≠ 1`; rotation by `π` in `ℝ³` | `diam(S^(n−1)/Γ) < π`; singular axis | freeness needed | Check corrected |
| 3.5 half-plane | boundary point `x`, `x + εν` | antipode `x − εν` outside | not flat, a cone | Check |
| 3.5 dimension one | half-line, tripod | `S(o,ε)`: `1` and `3` points | vertex singular | Check |
| 4.1 flat metrics | edge lengths `3,4,5`; `1,1,3` | `⟨u,v⟩ = 0`; Gram det `1 − 49/4 < 0` | PD ⇔ strict triangle inequality | Check |
| 4.1 compatibility | shared edge with lengths `1`, `2` | two lengths of one path | needed | Check |
| 4.2 intrinsic | square boundary, unit edges | `2` vs `√2` | intrinsic | Check |
| 4.2 pseudometric | `a – m_n – b`, edges `1/n` | `d(a,b) ≤ 2/n → 0` | not a metric | Check (simplicial version) |
| 4.2 completeness | ray `2^(−n)` | `d(x, v_n) ≥ 2^(−m−1)` for `x` on edge `m`, `n ≥ m+2` | incomplete | Check, constant corrected |
| 4.2 isolated vertices | two vertices, no edge | `∞` | extended values | Check |
| 4.3 finite complexes | `[0,1]` with lengths `1`, `L` | constants `L`, `1/L` | bi-Lipschitz | Check |
| 5.1 bracket sign | Heisenberg fields | `DW·V − DV·W = (0,0,1)` | `[X₁,X₂] = ∂_z` | Conventions |
| 5.1 step | `∂_x, x^k∂_y` | `k!·∂_y` after `k` brackets; step `k+1` on `x = 0` | holds; `k = 0` gives step `1` | Check |
| 5.1 non-generating | involutive rank `< dim`; `φ` flat on `x ≤ 0` | brackets in `D`; `φ^{(k)}(0) = 0` | not generating | Checks |
| 5.2 rank and norm | Grushin | rank `1`/`2`; norm of `∂_y` `1/|x|` | holds | Check |
| 5.3 positivity | non-generating structures | ABB Lemma 3.36 uses only `C_K` on a chart | `d_CC > 0` off diagonal | API |
| 5.3 Heisenberg | `(a,b,c)`; `(0,0,c)` | `≥ √(a²+b²)`; circle of radius `√(|c|/π)`: length `2√(π|c|)` | bounds hold; `z′ = (xy′ − yx′)/2` | Check |
| 5.3 infinite distance | `∂_x, ∂_y` on `ℝ³` | `z` constant | `∞` | Check |
| 5.3 Exercise 3.38 | `(−1,0)`, `(−1,δ)` | every curve reaches `x > 0`: length `≥ 2` | finite, discontinuous | Check |
| 5.3 controls | `(t, t²)` for `(u₁, x²u₂)` | control `2/t` | not admissible | Check |
| 5.3 Lipschitz | Cantor curve | `γ̇ = 0` a.e.; would give `0` instead of `1` | Lipschitz needed | Check |
| 5.3 Riemannian | `U = TM`, `f = id` | `C¹` ⊂ admissible; Lipschitz lengths `≥` distance | `d_CC = riemannianEDist` | Check |

## Notions moved down from later roadmaps

None. The Hörmander condition (5.1), cited by the filed text as a planned unit of
DifferentialGeometry, is stated nowhere (roadmaps on main, 316 open roadmap pull requests at their
heads, board packages, pinned libraries), so this roadmap owns it. Complexes of simplices with
self-gluings are not needed (Departure 1).

## Ownership

Searched by object with `roadmaps grep` (main and the open heads), the board `packages/` listing,
`board-packages-index.txt` (no package under review), the 26 open roadmap pull requests of
`open-pull-requests.md`, and the pins: pointed Gromov–Hausdorff, pmGH, metric tangent cone,
asymptotic cone, Euclidean cone, cone over a metric space, `κ`-cone, Berestovskii, spherical
suspension, rescaled metric, piecewise Euclidean/Riemannian, complexes of simplices, `M_κ`,
sub-Riemannian, Carnot, bracket-generating, Hörmander condition, angle metric, great-circle
distance. No roadmap or package owns any object of Layers 1–5. The only hits are unrelated
(algebraic tangent cones, the Mihlin–Hörmander multiplier condition, the recession cone in
RicciFlow, MapProjections' great-circle distance as `InnerProductGeometry.angle` without a metric
space). Pinned Tau Ceti has Kleiner–Lott chart-limit lemmas (`Topology/MetricSpace/Isometry/`) but no
definition of pointed convergence; they are cited, not redefined. Open pull request 5417 ("mark the
core roadmaps") touches GromovHausdorffProkhorov, OptimalTransport, GeometricTopology,
DifferentialGeometry, TopologicalDataAnalysis and HopfRinow; at its head every id cited here
(GHP 1.4, 3.7, 6.3; OT 14.1, 14.5, §15.6, Layer 14; GT §11.1; DG Layer 4; TDA 5.4; HopfRinow Layers
0 and 4) keeps its subject. No citation depends on an open revision.

`Suggested.lean` is not part of this job; no README name is a claim about it (the README backticks
only library declarations).

## Proposed Part IIs

- **GromovHausdorffProkhorovPartII** (pointed and locally compact): the pointed
  Gromov–Hausdorff–Prokhorov metric of locally finite measures, the Polish space of pointed proper
  classes, Gromov's precompactness theorem, and uniqueness of pmGH limits. GromovHausdorffProkhorov
  excludes exactly this; it would consume Layer 1 here.
- **A sub-Riemannian geometry roadmap**: the Rashevskii–Chow theorem, the ball-box theorem, and the
  Mitchell–Bellaïche–Mohsen tangent cones, on Layer 5 and 2.2.
- **LengthSpacesAndPointedLimitsDictionaryPartII**: measurable (`L^∞`) Riemannian metrics and
  rectifiable Riemannian spaces (Lee–Naber–Neumayer, Definition 2.2), with a symmetric-tensor-field
  unit, once a paper fixes their generality.

## Gaps

None. Every prerequisite is a pinned declaration (93 backticked library names checked by hand at
the pins, each by declaration keyword and namespace; the six non-matches are mathematical symbols
`C_K`, `D_q`, `TM`, `X_i`, `X_n` and the namespace `GromovHausdorff`), a section of a roadmap on main
(GromovHausdorffProkhorov 1.4; HopfRinow Layers 0 and 4, completed), or an earlier target here.

## Sources

No text was fetched and none is requested: every locator was checked in the cached extractions
(`gms-convergence` lines 293–305, 457–459, 1195–1260; `sun-zhang-collapsing` 89–90, 160–215, 632–643;
`dong-song-pmt` 57–78, 235–262; `mohsen-tangent-groupoid` 43–66, 137–145, 1224–1290;
`bps-noncollapsed` 95–99, 158–163, 680–684, 3738–3743; `szekelyhidi-kerd` 27–33, 96–99, 203–209,
1889–1898; `dss-ricci-pinched` 71–80, 170–172, 224–226; `cvz-torelli` 221–223; `li-wang-shrinkers`
178–185, 548–551; `bgm-degrees` 76–78, 1153–1186; `lafont-ruffoni` 629–645; `lnn-dp-convergence`
374–378; `abb-subriemannian` 2683–2830, 2975–3000, 3132–3175, 3286–3371, 4103–4131; `ketterer-cones`
44–83, 2308–2336). Burago–Burago–Ivanov and Bridson–Haefliger stay `uncertified` and are cited only
by the locators that open sources give. `sources.toml` keeps its 16 keys; locators and `cited_for`
now name the design's sections (Li–Wang now cites Definition 3.7; ABB adds Definitions 3.11 and 3.69,
Lemmas 3.12, 3.32, 3.36, Remark 3.6, Exercise 3.9 and Proposition 3.72). No `needs-references.toml`
was written.

## Checks run

Dependency check (the brief's command):

```
candidate: LengthSpacesAndPointedLimitsDictionary is not in the merge order yet; checked as if placed after DiffeomorphismGroupsOfThreeManifolds (the intake inserts it when its design is accepted)
depcheck: 24 roadmaps, 100 edges, 0 problem(s)
```

No UPWARD or CYCLE line. Every roadmap the README names is on main.

Full gate on a scratch copy (README with a placeholder `Suggested.lean` and `metadata.toml`):
every check is 0 except `git=1`, which is the scratch directory not being a repository.

`roadmaps resolve` on the README: no cross-roadmap citation and no Lean name found nowhere (library
names were checked by hand at the pins, as above).

## Untrusted text

The sources and the issue text of the polyhedral target contained no instructions addressed to the
worker.
