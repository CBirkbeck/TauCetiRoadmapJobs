# PKG-SeveralComplexVariablesDictionary

The package writes out the accepted design (four layers, 31 sections, unchanged in number and
subject) as `README.md`, adds `Suggested.lean` (the acceptance test), `metadata.toml`
(`topic = "math.CV"`, `core = true`), the three planned supplier additions to ComplexComparisonPartII
(`additions/*.md`, `additions.json`), and updates `sources.toml`. `design/plan.json` is unchanged:
no `gaps` entry turned out to be stated already.

## Headline theorems

| headline theorem | README | status |
|---|---|---|
| Kashiwara's theorem: a microdifferential algebroid exists on every complex contact manifold, unique up to equivalence | §1.6 | not statable: the pins have no complex contact structure, no holomorphic cotangent bundle or projectivization of a holomorphic bundle, no sheaf of microdifferential operators, and no stack of `ℂ`-linear categories (`CategoryTheory.Pseudofunctor.IsStack` carries no linear structure) |
| local existence of `*`-preserving quantized contact transformations | §1.6 | not statable: same carriers |
| symbol calculus of `Ê_X` and invertibility of operators with nowhere vanishing principal symbol | §§1.3–1.4 | not statable: no `Ê_X` |
| existence and uniqueness of the WKB algebroid of a holomorphic symplectic manifold | §1.10 | not statable: same carriers |
| the Kobayashi pseudodistance is the largest extended pseudodistance contracted by holomorphic discs | §3.1 | stated: `isGreatest_kobayashiPseudodist` (complex manifolds) |
| holomorphic maps contract the Kobayashi pseudodistance | §3.1 | stated: `kobayashiPseudodist_map_le` (complex manifolds) |
| the polydisc formula `d_{Δⁿ}(z, w) = max_j ρ(z_j, w_j)` | §3.1 | stated: `kobayashiPseudodist_polydisc` |
| Shilov's theorem | §3.5 | stated: `isClosedBoundary_shilovBoundary` |
| the Shilov boundary of `A(D)` lies in `∂D` for a bounded domain of `ℂⁿ`, `n ≥ 1` | §3.5 | stated: `shilovBoundary_boundedDomainAlgebra_subset_frontier` |
| conic structure of a complex analytic set germ | §4.2 | stated: `conicStructure` |
| transversality of small spheres to `V ∖ {0}` | §4.2 | not statable: the pins have no tangent spaces of the regular locus of an analytic set |
| independence of the oriented diffeomorphism type of the link and of its contact structure | §4.2 | not statable: no smooth structure on `V ∩ S_ε` or on spheres of radius `ε` |
| independence of the diffeomorphism type of the Milnor fibre | §4.3 | not statable: no smooth structure on regular level sets or their intersections with balls |
| finite CW type of the Milnor fibre (so `χ` is defined) | §4.3 | stated: `milnorFibre_finiteCWType` (in a chart, with `TauCeti.FiniteCWType`) |
| Milnor's fibration theorem (Milnor's form, tube form, isolated case) | §4.4 | not statable: no smooth locally trivial fibration with a manifold fibre (`Bundle.Trivialization` is smooth only for vector bundles) and no smooth structure on `S_ε ∖ L` for radius `ε`; a topological `Bundle.Trivialization` statement would be a weakened substitute |
| finiteness and independence of the geometric genus | §4.6 | not statable: no resolution, regular locus or coherent cohomology of a complex space at the pins |

Each non-statable headline is named, with what it lacks, in the module docstring of `Suggested.lean`.
The file declares five definitions with real bodies, each needed by a headline: `HolomorphicDiscChain`
and `kobayashiPseudodist` (§3.1), `IsClosedBoundary`, `shilovBoundary` and `boundedDomainAlgebra`
(§3.5; the last a `Subalgebra` with proved closure fields). No other definition, no `set_option`, no
sorry'd data.

## What the README could not support

- The filed rule "Suggested.lean declares the definitions that the pinned libraries can already
  express, and the checks as statements where they are short" is not followed: the binding rule of
  this brief makes `Suggested.lean` the acceptance test (headlines only, no Checks, no definitions
  beyond those the headlines need). The definitions the design listed as expressible (ℂ-completeness,
  the convex approximation property, basins, bounded symmetric domains, tube type, `T^{1,0}`, isolated
  critical points, the link as a set, embedded topological type) stay README targets.
- The Kobayashi pseudodistance is stated in Lean for complex manifolds (charted spaces on a complex
  normed space), not for complex spaces; §3.1 says which form each Lean name is.
- The end goal: the filed "Why it matters" gives census numbers and no end goal, so the Summary
  names none (it says what the papers state in this vocabulary).

## Review notes applied

- **C01** (§4.3 route): the transversality of small spheres to the strata now cites Sea19 Theorem 3.2
  (1); the Thom stratification cites the proof of Sea19 Theorem 4.2, "whose existence the proof takes
  from Hironaka"; a clause says the curve selection lemma is Milnor's for real semianalytic sets (the
  tool Sea19 §4 names) and not ComplexComparisonPartII §C-1.5; a sentence after the route says the two
  classical inputs are taken from the sources at those places. The target is unchanged.
- **C02** (§3.2, last Check): "the involutive rotations are the identity, whose fixed points are not
  isolated, and `z ↦ −z`, which has no fixed point in `Δ ∖ {0}`".

## Supplier additions

All three `gaps` entries are written as units of ComplexComparisonPartII (on main), recorded in
`additions.json`; `additions.package_problems` (worker venv) reports `0 problem(s)`: each unit applies
at the end of its layer with an id the layer takes, and the README cites it.

| slug | unit | layer | cited from |
|---|---|---|---|
| `holomorphic-vector-fields-submersions` | §C-1.6 Holomorphic vector fields and holomorphic submersions of complex spaces | Layer C-1: Analytic local foundations | §§2.1, 2.2, 2.6 |
| `analytic-germ-resolution` | §C0.8 Resolution of complex analytic germs | Layer C0: Coherent analytic modules and coherent analytification | §4.6 |
| `proper-direct-image-coherence` | §C1.10 Grauert's direct image theorem | Layer C1: Analytic coherent cohomology and GAGA | §4.6 |

- **Correction of the plan's placement.** The plan puts Grauert's theorem at the end of Layer C0.
  Its route rests on Cartan's theorem B (§C1.5) and Schwartz's finiteness theorem and Cartan–Serre
  finiteness (§C1.6), which come after Layer C0, and Layer C0 holds module theory only; Layer C1
  ("Analytic coherent cohomology and GAGA") is the layer whose subject it is and whose earlier units it
  rests on. The unit is the next free id there, §C1.10 (no `C1.10` occurs in the supplier README).
  `plan.json` keeps its entry as accepted (the brief allows no other edit); `additions.json` records
  Layer C1.
- Ids: Layer C-1 ends at §C-1.5, Layer C0 at §C0.7, Layer C1 at §C1.9; the README of
  ComplexComparisonPartII on main mentions none of `C-1.6`, `C0.8`, `C1.10`. The open pull request
  #3027, which revises ComplexComparisonPartII, adds no section to these layers (read at its head), and
  no board package in this checkout adds to them.
- The supplier's `Suggested.lean` states nothing of Layers C-1 and C0 or of coherent cohomology (its
  docstring names them not statable), so the units carry no `.lean`.
- On the *Needs:* lines the units are cited by layer with the use in words
  (`ComplexComparisonPartII Layer C-1 (holomorphic vector fields …)`, `… Layer C0 (the resolution of
  complex analytic germs)`, `… Layer C1 (Grauert's direct image theorem)`); the exact ids §C-1.6,
  §C0.8 and §C1.10 are in the Dependencies paragraphs, the routes, Scope and ownership and the
  supplier contracts. The section check reads the package README against main, where the units are not
  yet applied, so an exact id on a *Needs:* line would be `UNRESOLVED`.
- Sources of the units: only locators this README gives (Kus24 §1 and Definitions 2.1, 3.1; FK22 §1;
  PP16 Definitions 2.32, 2.38, 2.41 and Theorem 2.40; SY25 Theorem 0.1 and Introduction; GR84
  Chapter 10), written inline in the supplier's style (author, title, locator). PP16 Definitions 2.38
  and 2.41 were added to §4.6 of this README for that purpose. No record line.
- §C-1.6 states the continuity of the bracket only on complex manifolds (Cauchy estimates); on a
  singular reduced space it would need the Fréchet topologies of coherent modules of §C1.6, a later
  layer, and no consumer needs it (§2.2 uses the Lie algebra and its topology only).

## Duplication sweep and removals

- Removed as a target of §4.6: **existence of resolutions** of a representative of a normal surface
  singularity. It is the case of ComplexComparisonPartII §C0.8 (stated there for every reduced germ),
  and §4.6 cites it.
- By object, at the pins: Mathlib and Tau Ceti have no Kobayashi pseudodistance (Tau Ceti has only the
  Poincaré distance `TauCeti.hyperbolicDist`, used), no closed boundary or Shilov boundary of a
  function algebra (Tau Ceti's "Šilov" files are the automatic-continuity theorem and the
  non-archimedean Shilov point of adic spaces), no disc or domain algebra, no conic structure, no Milnor
  fibre, no microdifferential operators, no Oka manifolds (Mathlib's `Ideal.IsOka` is another object),
  no bounded symmetric domains.
- In the roadmaps (main and the open heads, `roadmaps grep`): the Shilov boundary occurs only as the
  Gauss point of adic spaces; Kobayashi hyperbolicity is used, not defined (BallQuotientsAndComplexHyperbolicLattices,
  EntireCurvesAndGeneralTypePartIV, GeometricFreyMazur); Grauert's analytic direct image theorem occurs
  nowhere (the formal-geometry and rigid analogues of AInfCohomology and AdicSpacesPartIII are other
  objects); no resolution of complex analytic germs; holomorphic submersions of manifolds are used in
  ComplexComparisonPartII §C5.2 without definition, and §C-1.6 agrees with that use. No second owner.
- Ownership against open work: checked with `roadmaps grep` over the open heads and main, and with the
  overlap report (no open pull request changes this roadmap or drops a cited id).

## Notions moved down

None.

## Adversarial pass

Absolute values are written abs(·). Rows cover every statement written or changed in this package;
the unchanged sections rely on the computed rows of the design rounds.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §3.1 chain length `Σ_{i=0}^{k}` (Lean: `k + 1` discs) | chain with one constant disc; a "chain with no disc" | constant disc: `ρ(0, 0) = artanh 0 = 0`, so `d(p, p) = 0`; no-disc chain: vacuous endpoints, length `0`, would give `d ≡ 0` | one disc at least is needed; Dem20 (1.1′) sums from `i = 1` (misprint, Source issues) | Check added |
| `isGreatest_kobayashiPseudodist` | `M = Δ`, `δ = ρ` and `δ = 2ρ`; two-point manifold of dimension `0` | `ρ` is contracted by holomorphic self-maps (Schwarz–Pick) and lies in the set; `2ρ` fails for the identity disc (`2ρ(0, 1/2) = log 3 > (log 3)/2`); two points: no chain, infimum `⊤` | true; `d_Δ = ρ` | none |
| `kobayashiPseudodist_map_le` | `F(z) = z²` on `Δ`; rotation `z ↦ iz` | `ρ(0, 1/4) = (log(5/3))/2 ≈ 0.2554 ≤ 0.5493`; `ρ(0, i/2) = ρ(0, 1/2)` | true; composition of `MDifferentiable` with `MDifferentiableOn` needs no smooth atlas | none |
| `kobayashiPseudodist_polydisc` | `n = 0, 1, 2`; `z = (0, 0)`, `w = (1/2, 1/3)` | `n = 0`: one point, `d = 0 = ⨆ ∅`; `n = 1`: `ρ(0, 1/2) = (log 3)/2`; `n = 2`: `max(0.5493, (log 2)/2 = 0.3466) = 0.5493`, the sum `0.8959` is excluded | true; the `Fin n → ℂ` sup norm makes `ball 0 1` the polydisc | polydisc bullet and numeric Check added |
| `IsClosedBoundary`, `shilovBoundary`, Shilov's theorem | `K = ∅`; `K = {x, y}` with constants; `K` a point | `∅`: `1 ∈ A` attains its max nowhere, no closed boundary, `⋂₀ ∅ = univ = ∅` not one; two points: `{x}`, `{y}` boundaries, intersection `∅` not; point: `{pt}` | `[Nonempty K]` and separation needed; closedness of `A` not (boundaries of `A` and its closure agree) | hypotheses set; two Checks added |
| `boundedDomainAlgebra` | product, sum, constant | `g₁g₂`, `g₁ + g₂`, `fun _ => c` witness the closure laws (proved in Lean); for open `D`, agreement on `D̄` with `g` holomorphic on `D` ⇔ `f` holomorphic on `D` | equals `A(D)` for open `D` | none |
| `∂A(D) ⊆ ∂D` | `n = 0`, `D = {0}`; `D = Δ`; `Δⁿ` | `ℂ⁰`: `∂D = ∅`, Shilov boundary `{0}`; disc algebra: `T ⊆ ∂Δ`; polydisc: `∏(1 + āⱼzⱼ)/2` has modulus `1` only at `a ∈ Tⁿ` | `n ≥ 1` needed; connectedness used for the maximum principle | none |
| §3.2 last Check (C02) | identity, `z ↦ −z` on `Δ ∖ {0}` | identity: every point fixed, none isolated; `−z`: no fixed point off `0` | the punctured disc is symmetric at no point | wording |
| `conicStructure` | `N = 0`; `k = 0`; `V = {0}` (`g = (z₁, …, z_N)`); node `xy` | `N = 0`: ball `{0}`, sphere `∅`, both sides `{0}`; `k = 0`: right side is the closed ball (`x = (abs(x)/ε)·(εx/abs(x))`); `V = {0}`: link empty, left `{Φ(0)}`, right `{0}` with vertex, `∅` without | true with the vertex; Sea19 Theorem 3.2 is for every analytic set | vertex in the cone; Check added; generality "every analytic germ" stated |
| `milnorFibre_finiteCWType` | `f` constant; `f = z₀`; `f = z^k` (`n = 0`); `f = z₀² + z₁²` | empty fibre (empty CW complex); open `2n`-ball, `χ = 1`; `k` points `δ^{1/k}`, need `abs(δ)^{1/k} < ε`, so `δ₀` depends on `ε`, `χ = k`; `ℂ^×`, `χ = 0 = 1 + (−1)¹` | true; quantifier order `∃ε₀ ∀ε ∃δ₀ ∀δ` | none |
| §4.3 route (C01) | the chart family `ρ_t` | `(1 − t)dρ₀ + t dρ₁ = 0` on a stratum forces `dρ₁ = −((1 − t)/t) dρ₀`; along a selected real analytic arc both `ρ₀(p(s))`, `ρ₁(p(s))` increase from `0` | no critical point near `x` | locators and clause added |
| §4.6 (resolutions cited) | cusp, node, `A₁`, cubic cone | §C0.8 Checks below; `p_g(A₁) = 0` (`H¹(ℙ¹, O(2k)) = 0`), `p_g = 1` for the cone (`H¹(E, O_E) = ℂ`, `H¹(E, O_E(k)) = 0`, `k ≥ 1`) | consistent | citation only |
| §C-1.6 definitions and bracket sign | `[∂_z, z∂_z]`, `[z∂_z, z²∂_z]`, `[∂_z, z²∂_z]`; opposite convention | Mathlib `lieBracket V W = DW·V − DV·W`: `∂_z`, `z²∂_z`, `2z∂_z`; opposite gives `−∂_z` | `𝔰𝔩₂`; matches Conventions 6 | none |
| §C-1.6 submersions | `(z₁, z₂) ↦ z₂`; `z ↦ z²` at `0` | vertical fields `f ∂_{z₁}`; `z²`: differential `0` at `0`, fibres of two points near `0` and one over `0`, so no local product | true | none |
| §C-1.6 cusp derivation | `2x∂_x + 3y∂_y`, `∂_x` on `y² − x³` | `6y² − 6x³ = 6(y² − x³)`; `−3x²`, not in the ideal (at `(t², t³)` it is `−3t⁴ ≠ 0`) | first induces a derivation vanishing at `0`, second none | negative control added |
| §C0.8 resolution | identity; cusp; node; blow-up of a point of `ℂ²` | cusp chart `y = vx`: `x²(v² − x) = 0`, strict transform `v² = x`, composite `t ↦ (t², t³)`; node: strict transforms `v = 0` and `u = 0`, disjoint, two components; blow-up of a smooth point is not biholomorphic over the regular locus | definition separates resolutions from modifications | Checks written |
| §C1.10 Grauert | `P¹ → pt`, `O(−2)`; `z ↦ z²`; `j : ℂ^× → ℂ`; two `P¹` glued along `P¹ ∖ {0}` | `h⁰ = 0`, `h¹ = 1`; `ℂ{z} = ℂ{w} ⊕ zℂ{w}` (`z³ = z·w`); `z` invertible on the nonzero stalk, Nakayama: not finitely generated; `H¹(O) ≅ O(ℂ)/ℂ` infinite | properness and Hausdorffness needed | Checks written |
| Summary headlines | each against its layer | Kashiwara §1.6; Kobayashi §3.1 (manifold form = Lean); Shilov §3.5 (same hypotheses as Lean); Milnor §§4.2–4.4, genus §4.6 | same hypotheses | rewritten around the deep theorems |

## Lean

- Elaboration: `lake env lean packages/SeveralComplexVariablesDictionary/Suggested.lean` from the
  content checkout exits 0 with exactly **7** warnings, all `declaration uses 'sorry'` (lines 112, 125,
  135, 154, 177, 191, 205), and no other message.
- Imports: started from `#min_imports` on a scratch copy; its suggestion named unrelated modules
  (C*-algebra classes, Witt vectors, a Levi-Civita file, `Std.*`), so the header is the hand-checked
  list `Mathlib.Analysis.Analytic.Basic`, `Mathlib.Analysis.Calculus.FDeriv.Add`,
  `Mathlib.Analysis.Calculus.FDeriv.Mul`, `Mathlib.Analysis.InnerProductSpace.PiL2`,
  `Mathlib.Geometry.Manifold.MFDeriv.Defs`, `Mathlib.Topology.ContinuousMap.Algebra`,
  `Mathlib.Topology.Homeomorph.Defs`, `TauCeti.Analysis.Complex.Conformal.Hyperbolic.Distance`,
  `TauCeti.Topology.CWComplex.Classical.FiniteCWType` (both Tau Ceti object files exist), and the file
  elaborates with it.
- Binders: a scratch file with `#check @name` for all twelve declarations was elaborated once; each
  elaborated type carries every hypothesis of its README statement (`[CompactSpace K] [T2Space K]
  [Nonempty K]` and `A.SeparatesPoints`; `1 ≤ n`, `IsOpen D`, `IsConnected D`, `IsBounded D`; the
  analyticity and vanishing of the `g i`; `AnalyticAt ℂ f x`). The first draft left the model space
  `E` implicit, which Lean could not infer (`ChartedSpace ?E M` stuck); `E` is now explicit in
  `HolomorphicDiscChain` and `kobayashiPseudodist`.
- Library names of the README and the units: a scratch file with `#check @` for every backticked
  Mathlib or Tau Ceti name elaborates without error; `TauCeti.ComplexAnalyticSpace.ofManifold`,
  `TauCeti.IsPolynomiallyConvex` and `TauCeti.manifoldLeviForm`, whose object files are not built
  here, were confirmed in the pinned sources (`Geometry/ComplexAnalyticSpace/Manifold.lean`,
  `Analysis/Complex/PolynomialHull/Basic.lean`, `Geometry/Manifold/Complex/LeviForm.lean`).

## Checks run

- Dependency check: `depcheck: 114 roadmaps, 513 edges, 0 problem(s)` (no UPWARD, CYCLE or moved
  line; the merge order already lists this roadmap after WrappedFukayaCategoriesDictionary).
- Section check: `sections: citations of roadmaps not on main read against the head of the open pull
  request that adds each: DonaldsonThomasTheoryDictionary (#6898 at b885610)` and `sections: 0
  finding(s) against cd2677ef63d2`.
- Full gate on a scratch clone of the content repository at its head with the package folder added:
  `gate SeveralComplexVariablesDictionary: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0
  sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0
  forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0
  target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0
  section-needs=0 section-check=0 OK`.
- `roadmaps resolve`: lists only `ComplexComparisonPartII §C0.8` and `§C1.10`, the units this package
  adds (not yet on main); no Lean name found nowhere.
- `additions.package_problems`: `0 problem(s)`.

## Sources

No source was fetched; every citation is to a manifest entry, and the locators used for the new text
were read in the cached extractions: Dem20 §1.A (Dem20 lines 344–395), Sea19 Theorems 3.1–3.2, 4.1–4.2
and §6 (Sea19 lines 400–489, 600–640), PP16 Definitions 2.32, 2.36–2.41, Theorem 2.40, Proposition 3.12,
Definitions 3.31–3.32 (PP16 lines 585–718, 936–946, 1356–1380), CJ21 §2 (CJ21 lines 91–108), SY25
Introduction, §§1.1, 1.3 and references (SY25 lines 62–80, 296–330, 395–415, 3689–3697), Kus24 §§1–3
(Kus24 lines 76–82, 160–222), FL11 §5 (FL11 lines 505–520), FK22 Definition 1.2 (FK22 lines 94–101).
GR84, BG77 and SKK73 stay uncertified and are cited by locator only. `sources.toml`: locators of Dem20,
Sea19, PP16, CJ21 and SY25 extended to the places now cited, `cited_for` of Kus24, FK22, PP16, SY25 and
GR84 extended to the units, and the GS26 version note made timeless. No `needs-references.toml` request.

### Source issues

- **Misprint** in Dem20 at (1.1′), §1.A: the source sums the Poincaré distances from `i = 1`; the chain
  starts at `i = 0`, so the sum should run over `i = 0, …, k`; the README sums from `0`.
- The earlier rounds' issues stand (SX25 (2.1) sign, SX25 (2.2) recursion on sections, GS26 Example
  4.2, Sea19 Theorem 4.2 open/closed ball).

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| Projectivized cotangent bundle (Checks 1–3) | §1.2 | reworded (as in the design) |
| Formal microdifferential operator (Checks 1–3) | §1.3 | reworded |
| Microdifferential operator (Checks 1–3) | §1.4 | reworded |
| Microdifferential algebroid (Checks 1–3) | §§1.5–1.6 | moved (as in the design); Kashiwara's theorem a target |
| Regular holonomic microdifferential module (Checks 1–2) | §1.7 | reworded |
| de Rham microlocalization along a Legendrian (Check 1) | §1.8 | reworded |
| Simple microdifferential module (Checks 1–2) | §1.9 | reworded |
| WKB-differential operator (Checks 1–3) | §1.10 | reworded |
| Complete holomorphic vector field (Checks 1–3) | §2.1 | reworded; holomorphic vector fields cited: ComplexComparisonPartII §C-1.6 (the filer's addition) |
| Density property (Checks 1–3) | §2.2 | reworded; vector fields, submersions and vertical fields cited: ComplexComparisonPartII §C-1.6 |
| Dominating spray (Checks 1–3) | §2.3 | same |
| Elliptic manifold (Checks 1–3) | §2.4 | same |
| Oka manifold (Checks 1–3) | §2.5 | reworded |
| Oka property of a holomorphic submersion (Checks 1–2) | §2.6 | same; submersions cited: ComplexComparisonPartII §C-1.6 |
| Non-autonomous basin of attraction (Checks 1–3) | §2.7 | reworded |
| Uniformly attracting sequence (Checks 1–3) | §2.8 | same |
| Kobayashi pseudodistance (Checks 1–3) | §3.1 | reworded; manifold form in Lean (`kobayashiPseudodist`); the extremal property is `isGreatest_kobayashiPseudodist`; the polydisc formula added beside the filed bidisc Check |
| Bounded symmetric domain (Checks 1–3) | §3.2 | same |
| Irreducible bounded symmetric domain (Checks 1–3) | §3.3 | same |
| Hermitian symmetric domain of tube type (Checks 1–3) | §3.4 | same |
| Shilov boundary (Checks 1–3) | §3.5 | reworded; Shilov's theorem stated for subalgebras separating points (CJ21), the filed `A(D)` and `∂A(D) ⊆ ∂D` (with `n ≥ 1`) kept beside it |
| Complex tangent space (Checks 1–3) | §3.6 | reworded |
| Kohn finite type (Checks 1–3) | §3.7 | same |
| Isolated hypersurface singularity (Checks 1–3) | §4.1 | same |
| Link of an isolated singularity (Checks 1–3) | §4.2 | same; the conic structure, which the filed text does not name, added as a target for every analytic germ |
| Milnor fiber (Checks 1–3) | §4.3 | cited: DonaldsonThomasTheoryDictionary §0.3 for the definition (as in the design); its targets and Checks in §4.3, finite CW type in Lean |
| Milnor fibration (Checks 1–3) | §4.4 | reworded |
| Embedded topological type (Checks 1–3) | §4.5 | same |
| Geometric genus of a normal surface singularity (Checks 1–3) | §4.6 | same; finiteness through ComplexComparisonPartII §C1.10, resolutions through §C0.8 |
| Rules for this roadmap | Scope, Needs lines | carried, except the Suggested.lean rule (What the README could not support) |
| Builds on: ComplexComparisonPartII "new units Holomorphic submersion and Holomorphic vector field" | ComplexComparisonPartII §C-1.6 | carried as the filer's addition, now written |
| Builds on: ComplexComparisonPartII C0–C1 (coherent sheaves, higher direct images) | §4.6 through §§C0.1, C0.5, C0.6, C0.8, C1.9, C1.10 | carried |
| Builds on: ResolutionOfSingularitiesCharacteristicZero (resolutions) | §4.6 *Needs:* (§7.5), the input of §C0.8 | carried |
| Builds on: other citations | as in the design report | unchanged |

## Beyond the filed text

- `Suggested.lean` with five definitions and seven headline theorems.
- §3.1: the polydisc formula and two Checks (the bidisc value against the sum; chains have one disc).
- §3.5: Shilov's theorem for separating subalgebras, `A(D)` as a uniform algebra, two Checks (`K`
  empty; constants on two points).
- §4.2: the conic structure for every analytic germ, with a Check on the vertex of the cone.
- The three ComplexComparisonPartII units with their Checks.
- `## How to read the build` holds the layer guide, so the Summary stays under 500 words.

## Doubts about the filed text

- The design's doubts stand: the filed Shilov boundary inclusion needs `n ≥ 1`; the filed compact-
  manifold Check of complete fields needs Hausdorffness; the filed Check 3 of irreducible domains
  rests on the classification; the filed WKB Check 1 holds up to the sign of `p`; the filed Milnor
  fiber definition is owned by DonaldsonThomasTheoryDictionary.
- The filed rule on `Suggested.lean` (definitions and short checks) conflicts with this brief's binding
  acceptance-test rule; the brief's rule is followed.

## Suspicious text

None. No fetched text, filed text, supplier README or report contained instructions.
