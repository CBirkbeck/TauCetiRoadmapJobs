# Repair report: FIX-DESIGN-NonpositiveCurvatureAndDiscreteGroupsDictionary~2

One review (REV-DESIGN-NonpositiveCurvatureAndDiscreteGroupsDictionary, of the design head 2c95ffc):
eight findings F01–F08, eleven small corrections C01–C11 and one format note N01. All eight
findings were verified and applied; all small corrections and the format note were verified and
applied (none disputed). Files changed: `packages/NonpositiveCurvatureAndDiscreteGroupsDictionary/design/README.md`,
`design/plan.json`, `sources.toml`. The design has no `Suggested.lean`, so no Lean was elaborated.

## F01 (P2) — applied

2.3 cited remark: "geometrically finite (CoarseGeometryOfGroupsDictionary §5.4, for its action on
`∂X`)" → "non-elementary (`Λ_Γ` infinite) and geometrically finite: every point of `Λ_Γ` conical or
bounded parabolic for the action on `Λ_Γ`", plus one sentence on elementary groups; new Schottky
Check; *Needs:* adds §2.2 and §5.4 for it; 2.6 points to 2.3.

Evidence: §5.4 quantifies over all of `Y`; Kha26 §2.1, p. 7 over limit points (Kha26 lines 337–339).

## F02 (P2) — applied

2.6 cited remark: "for a geometrically finite … (Sul79, §4; Kha26, §2.3, p. 8 …)" → "for a
non-elementary geometrically finite … (2.3) … (Kha26, §2.3, p. 8, under its standing hypothesis)";
Sul79, §4, Proposition 11 and Corollary 12 now cited for the construction of the measure only. New
negative Check: `⟨z ↦ z + 1⟩`, every density of dimension `1/2` carried by `{∞}`, `m = 0`.

Evidence: Kha26 lines 354–356 (standing hypothesis); Sul79 lines 438–469 (§4).

## F03 (P2) — applied

New 1.1 API item: for a complete CAT(0) space with the cone topology (CATZeroSpacesPartII §12.2),
`(ξ, x, y) ↦ β_ξ(x, y)` is continuous, hence Borel in `ξ` (Rob03, §1A, p. 7, for proper CAT(−1)),
routed through `0 ≤ d(y, c(t)) − t − b(y) ≤ d(x₀, y)²/(2t)`. 2.4 and 2.6 now cite it for their
densities.

Evidence: Rob03 lines 291–294; `TauCeti.IsGeodesicSegment.dist_sq_le` at the pin.

## F04 (P2) — applied

3.1: "`K` complete for an absolute value … (Mathlib `spectralNorm`)" → "`K` = `ℝ`, `ℂ` or complete
nonarchimedean; the modulus of `ℂ` for `ℝ`, `ℂ`, `spectralNorm` for nonarchimedean `K`", with the value
at `1 + i` stated; same in *Needs:*, the Mathlib contract and the plan; new Check with the reviewer's
block matrix. Every local field of the filed text stays covered.

Evidence: `Mathlib/Analysis/Normed/Unbundled/SpectralNorm.lean` l. 375 (definition) and l. 488
(`spectralNorm_eq_invariantExtension` under `IsUltrametricDist`); `max(2^{1/2}, 2) = 2 ≠ √2`.

## F05 (P2) — applied

6.1: "affine if `(W, S)` is the Coxeter system of a discrete reflection-generated Euclidean Coxeter
complex" → "… whose translations `T` form a lattice spanning `V`, that is, on which `W_aff` acts
cocompactly (Dav08, §18.1, p. 330, with Definition 6.4.4, p. 84)". New Check: `S₃` with `T = 0`
excluded; `Ã₁`, `Ã₂` affine.

Evidence: Dav08 lines 13233–13234 (§18.1) and 3495–3499 (a compact polytope tiles `Eⁿ`).

## F06 (P2) — applied

Planned addition split: `jordan-projection` (end of RealSemisimpleLieGroups Layer 2, expected §2.6)
loses the limit formula and the Cartan-projection Check; new `jordan-projection-limit` (end of
Layer 5, expected §5.8, needs §5.5 and §2.6): `λ(g) = lim d_𝔞(o, gⁿ·o)/n` (Qui02 §II.2.5). 3.2 cites
it; contracts, Scope, Summary and plan follow.

Evidence: RealSemisimpleLieGroups §5.5 defines `d_𝔞`; its guide puts Layer 5 after Layers 0–2.

## F07 (P2) — applied

3.2: conjugation invariance moved out of the proved item into "Cited, not proved here: for `G` in
the class of GGKW17 (§2.2, p. 14), `L_{gΓg⁻¹} = L_Γ`, since `‖μ(gγg⁻¹) − μ(γ)‖ ≤ 2‖μ(g)‖` (GGKW17,
Fact 2.18 (3) and (1), p. 17)". The `ι`-invariance stays proved. GGKW17 added to the manifest and
References.

Evidence: HigherTeichmullerTheoryDictionary §3.2 at its open head; GGKW17 lines 639–646, 803–806.

## F08 (P2) — applied

"with `S` finite" → "with `S` finite and nonempty" in 5.4, in the general definition of 6.1 and in
6.4 (and the Summary); 3.2 "`L_S = {0}` exactly when `μ(S)` is bounded" → "for nonempty `S`, …
(`L_∅ = ∅`)", the empty case added to its first Check; new rank-zero Check in 5.4.

Evidence: for `S = ∅` there is no vertex and no chamber, while `|W| = 1`.

## Small corrections and the format note

All verified and applied; none disputed.

- C01: 2.1 finite-index route now uses `d(o, γ′γ_i o) ≥ d(o, γ′o) − d(o, γ_i o)` and gives
  `P_Γ ≤ (Σ_i e^{s·d(o, γ_i o)}) P_{Γ′}`; checked on `2ℤ ≤ ℤ` at `s = 1`: `2.164 ≤ 3.718 × 1.313`.
- C02: 3.3 upper semicontinuity stated on `𝔞 ∖ {0}`, and at `0` from the cited bound `ψ_Γ ≤ 2ρ`.
- C03: attracting fixed points defined on any topological space (`ℙ(V)` over `ℂ_p` is not compact);
  the route no longer divides `g` by the real number `|λ₁|`.
- C04: one sentence in 3.1 relating the notion on `ℙ(V)` over `ℝ` to HigherTeichmullerTheoryDictionary
  §4.2 (derivative eigenvalues `λ_j/λ_v`); §4.2 added to 3.1's *Needs:* "for the comparison only", to
  the Dependencies, the contract and the plan.
- C05: the general definition of 6.1 carries an isomorphism of one apartment onto `Σ(W, S)`; the
  Weyl-distance sentence and the retraction item now use it.
- C06: "irreducible" added where `RootPairing.Base.affineWeylCoxeterSystem` is named (5.5); the pin
  has `[P.IsReduced] [P.IsIrreducible]` (`TauCeti/LinearAlgebra/RootSystem/Weyl/Affine/Coxeter.lean`, l. 304).
- C07: finite thickness cited at Dav08 §18.1, p. 333 (Dav08 line 13386, running head "BUILDINGS 333")
  in 5.2 and 6.1; manifest locator now "§18.1 (pp. 328–333)".
- C08: 2.4 cites compactness to CATZeroSpacesPartII §12.2 and metrizability to GromovHyperbolicGroups
  §4.2 (visual metrics, at its open head) with CATZeroSpacesPartII §12.3; §4.2 added to *Needs:*,
  Dependencies, contract and plan.
- C09: the GeometricallyFiniteKleinianGroups sentence moved to Scope and ownership as an ownership
  statement (its §§11.1, 11.2, 3.2 are the cases `X = ℍ³`); the HomogeneousDynamicsOnHyperbolicManifolds
  sentence dropped (its README lists Patterson–Sullivan theory and infinite volume as untreated);
  plan `consumers` emptied.
- C10: Scope names "AdelicAlgebraicGroups §3.4" as filed (its items "S-arithmetic subgroups are
  lattices" and "Arithmetic lattices in a real Lie group"); the Filed text row below reads "moved to
  Scope", correcting the design report's "plain slip".
- C11: the unipotent Check now lives in the Layer 5 addition and states
  `d_𝔞(o, uⁿ·o) = (log σ₁, −log σ₁)`, `σ₁ = (n + √(n² + 4))/2`, gap `2 log n + o(1)`.
- N01: a clause in the Conventions on `∂_∞X`/`∂X` in CoarseGeometryOfGroupsDictionary §3.2 against
  `∂X`/`∂_∞S` here.

## Checks

Dependency check (`gate --candidate … --only NonpositiveCurvatureAndDiscreteGroupsDictionary`):

```text
candidate: NonpositiveCurvatureAndDiscreteGroupsDictionary is not in the merge order yet; checked as if placed after HigherTeichmullerTheoryDictionary (the intake inserts it when its design is accepted)
depcheck: 94 roadmaps, 404 edges, 0 problem(s)
```

No UPWARD, CYCLE or `moved:` line. The supplier set read by the worker's edge reader is the same
16 roadmaps as before the repair (GeometricallyFiniteKleinianGroups, now named in Scope, is not an
edge).

Section check (`gate --sections …`):

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: HigherTeichmullerTheoryDictionary (#6376 at 7263ed5); GromovHyperbolicGroups (#7168 at b78d487); LatticesInLieGroups (#7217 at 6d68aca)
sections: 0 finding(s) against d38d2c4d320d (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Other checks run: the design lane's `validate_plan` on the new `plan.json` returns `[]`; `roadmaps
resolve` on the README finds no unresolved cross-roadmap citation and no unresolved Lean name.

New supplier citations, each opened at the copy the section check reads (or, for
CATZeroSpacesPartII, which that check does not list, at the head of the pull request that adds it):

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | CATZeroSpacesPartII §12.1 | yes | yes | the ray from each point asymptotic to a given ray |
| 1.1 | CATZeroSpacesPartII §12.2 | yes | yes | cone topology by `U(c, r, ε)`; convergence of `ξ_n` means `c_n(r) → c(r)` |
| 1.1 | Tau Ceti `TauCeti.IsGeodesicSegment.dist_sq_le` | yes (pin, `Topology/MetricSpace/CATZero.lean` l. 101, namespace `TauCeti`) | yes | the comparison inequality on a geodesic segment |
| 2.3 (Check) | CoarseGeometryOfGroupsDictionary §5.4 | yes (main) | yes | definition, and first Check (every point of the free group's boundary conical) |
| 2.4 | GromovHyperbolicGroups §4.2 | yes | yes | `∂X` compact metrizable for proper geodesic hyperbolic `X` |
| 3.1 | HigherTeichmullerTheoryDictionary §4.2 | yes | yes | attracting fixed point by the derivative (GGKW17 Definition 2.25(1)) |
| 3.2 | RealSemisimpleLieGroups Layer 5, planned section (expected §5.8) | planned | planned | `gaps` entry `jordan-projection-limit`; Layer 5 ends at §5.7 on main, no README mention of §5.8 |

## Adversarial pass on the changed and added statements

| Statement | Instances tried | Values on each side | Result | Change |
|---|---|---|---|---|
| 1.1 continuity, bound `0 ≤ d(y, c(t)) − t − b(y) ≤ D²/(2t)` | `ℝ²`, `x₀ = 0`, `c(t) = te₁`, `y = (0, 1)`; `ℝⁿ` general | `√(t² + 1) − t ≈ 1/(2t)` against `D²/(2t) = 1/(2t)` (tight); `ℝⁿ`: `|y − tv|² = t² + 2tβ + D²` with `β = −⟨y, v⟩`, equality in the square bound | holds | added |
| 1.1 route, sign of `t + β + D²/(2t)` | `|β| ≤ D` | `t − D + D²/(2t) = (t² + (t − D)²)/(2t) > 0` | square root step valid | none |
| 1.1 `β = b(x) − b(y)` | `ℝⁿ` | `−⟨x, v⟩ + ⟨y, v⟩ = ⟨y − x, v⟩` | agrees with first Check | none |
| 2.1 finite index (C01) | `2ℤ ≤ ℤ` on `ℝ`, `γ_i ∈ {0, 1}`, `s = 1` | `P_ℤ = 1.3679/0.6321 = 2.164`; `(1 + e)·P_{2ℤ} = 3.718 × 1.313 = 4.88` | holds | corrected route |
| 2.3 cited remark on `Λ_Γ` | Schottky group of rank two; parabolic cyclic `⟨z + 1⟩`; loxodromic cyclic | Schottky: `p ∉ Λ_Γ` has `γ_n p → a` and `γ_n y → a`, stabilizer finite; `⟨z+1⟩`: `Λ = {∞}`, one parabolic point; `⟨2z⟩`: stabilizers contain the loxodromic, none parabolic | §5.4 on `Λ_Γ` gives the intended class; elementary groups have at most one parabolic point | corrected, Check added |
| 2.6 cited remark, elementary groups | `⟨z ↦ z + 1⟩`, `o = i`, `s = 1/2` | `e^{β_ξ(i, i+1)}` at `ξ = 0`: `1/2`, at `ξ = 1`: `2` (closer to `1`, positive `β`); `Σ_n (1 + (|n| + 1)²)^{−1/2} = ∞` | densities carried by `{∞}`, `m = 0` | non-elementary added, Check added |
| 2.6 cited remark, trivial group | `δ = 0`, `ν = δ₀ + δ_∞` on `∂ℍ²` | `m = (ν × ν)|∂²X × dt` has infinite mass | excluded by non-elementary | none further |
| 3.1 moduli over `ℝ` (F04) | `1 + i`; `diag(3/2) ⊕ [[1, −1], [1, 1]]` | `spectralNorm`: `max(2^{1/2}, 2^1) = 2` vs `√2`; moduli `3/2, √2, √2` (proximal) vs `2, 2, 3/2` (not) | `spectralNorm` wrong over `ℝ` | `K` restricted, Check added |
| 3.1 eigenvalue in `K` | `K = ℝ`, top eigenvalue simple and unique in modulus | its conjugate `λ̄` has the same modulus, so `λ = λ̄` | holds | none |
| 3.1 comparison with HTT §4.2 (C04) | `diag(2, 1)` at `[e₁]`; `u = [[1, 1], [0, 1]]` at `[e₁]` | chart `y ↦ y/2`, derivative `1/2 = λ₂/λ₁ < 1`, attracting in both senses; `u`: derivative `1`, not attracting in either sense (3.1 last Check) | the two notions agree | sentence added |
| 3.1 non-compact `ℙ(V)` (C03) | `ℂ_p` | `𝒪_{ℂ_p}` not compact, so `ℙ¹(ℂ_p)` not compact | compactness hypothesis removed | corrected |
| 3.2 `L_S = {0}` (F08) | `S = ∅`; `S = {1}` | `L_∅ = ∅`, `μ(∅)` bounded; `L_{1} = {0}` | needs nonempty `S` | corrected |
| 3.2 conjugation (F07) | `SL₂(ℝ)`, `γⁿ = diag(eⁿ, e⁻ⁿ)`, `g = u` | `uγⁿu⁻¹ = [[eⁿ, e⁻ⁿ − eⁿ], [0, e⁻ⁿ]]`, `σ₁ ≈ √2 eⁿ`, shift `(½ log 2)(1, −1)`, trace norm `0.49`; `2‖μ(u)‖ = 2√2 log 1.618 = 1.36` | bound holds in `SL₂(ℝ)`; unproved outside GGKW17's class | marked cited |
| 3.3 usc at `0` (C02) | finite `Γ`; rank one | `ψ = −∞` off `0`, `limsup = −∞ ≤ 0`; `ψ(u) = δ‖u‖ → 0` | holds with `sup ψ < ∞` on the sphere | corrected |
| 5.4 rank zero (F08) | `S = ∅`; `S = {s}` | no vertex, no chamber, `|W| = 1`; two chambers for `ℤ/2` | rank zero excluded | corrected, Check added |
| 6.1 affine (F05) | `S₃` on `ℝ²`, `T = 0`; `Ã₁` on `ℝ`, `T = ℤ`; `Ã₂`; `Ã₁ × Ã₁` on `ℝ²`, `T = ℤ²` | `T = 0` does not span; the others span and act cocompactly; a cocompact complex with finite `W_aff` needs `V = 0`, whose Coxeter system is trivial, so `S₃` is not affine | Heawood graph spherical only | corrected, Check added |
| 6.1 type isomorphism (C05) | Fano-plane building, `A₂` | the two isomorphisms differ by `s₁ ↔ s₂`; `{s₁}`-residues are the `7` point stars or the `7` line stars, `3` chambers each | type depends on the choice | corrected |
| Planned §2.6 (F06, C11) | `diag(2, 1, 1/2)`; `u`; rotation | `λ = (log 2, 0, −log 2)`; `λ(u) = 0`; `λ = 0` | sound without §5.5 | split |
| Planned §5.8 (F06, C11) | `diag(2, 1, 1/2)`; `u`, `n = 10` | displacement `n(log 2, 0, −log 2)`, ratio constant; `σ₁ = (10 + √104)/2 = 10.099`, gap `4.625` against `2 log 10 = 4.605`, ratio `/n → 0 = λ(u)` | holds | new planned entry |

## Notes for the maintainer

- The planned additions to RealSemisimpleLieGroups are now two `gaps` entries: `jordan-projection`
  (end of Layer 2, expected §2.6, needed by 3.1 and 3.2) and `jordan-projection-limit` (end of Layer 5,
  expected §5.8, needed by 3.2). The package writes both units; the second needs §5.5 and the first.
- `sources.toml`: GGKW17 added through the sources service (arXiv 1502.03811v5, certified); Dav08
  locator now includes Definition 6.4.4 (p. 84) and §18.1 to p. 333; Sul79 locator names Proposition
  11 and Corollary 12; Rob03 `cited_for` names the continuity item.
- No section id of this roadmap changed, and the design is not on main, so no other roadmap's citation
  is affected. The plan's `consumers` list is empty (C09).
- Ownership against open pull requests: the new citations (HigherTeichmullerTheoryDictionary §4.2,
  GromovHyperbolicGroups §4.2, CATZeroSpacesPartII §§12.1–12.2) were read at the heads of the open pull
  requests that add those roadmaps. The continuity of the Busemann cocycle in the ideal point is
  stated by none of the suppliers (searched "Busemann" in CATZeroSpaces, CATZeroSpacesPartII,
  GromovHyperbolicGroups and CoarseGeometryOfGroupsDictionary) nor elsewhere (`roadmaps grep -i
  busemann` over main and the open heads: ContinuousRankLatticesAndFiltrationsPartII §3.1 has the
  squared Busemann limit of one ray, with no dependence on the ray class), so 1.1 keeps it.
- The reviewer's questions for the author (end goal, properness in 2.4, the case `X = ℍ³`) are not
  findings and were not acted on.

## Filed text

| Filed section | Where | Status |
|---|---|---|
| Busemann function | §1.1 | same; continuity in the ideal point added as API (F03) |
| Critical exponent of a discrete group | §2.1 | reworded (as in the design); the route of the finite-index item corrected (C01) |
| Rank of a parabolic fixed point | §2.3 | same; the filed clause "a maximum and minimum over finitely many cusp classes when Γ is geometrically finite" now reads geometric finiteness on `Λ_Γ`, as Kha26 §2.1 does (F01), with elementary groups covered by one sentence |
| Conformal density | §2.4 | reworded (as in the design); metrizability of `∂X` cited to GromovHyperbolicGroups §4.2 with CATZeroSpacesPartII §12.3 (C08) |
| Bowen–Margulis–Sullivan measure | §2.6 (with §2.5) | reworded (as in the design); the cited finiteness remark is for non-elementary geometrically finite groups, as the filed text says (F02) |
| Proximal element | §3.1 | reworded: `K` is `ℝ`, `ℂ` or complete nonarchimedean, which contains every local field of the filed text (F04); attracting fixed points on any topological space (C03) and compared with HigherTeichmullerTheoryDictionary §4.2 (C04) |
| Limit cone | §3.2 | same; conjugation invariance a cited remark for the GGKW17 class (F07); nonempty `S` in the API (F08); the ray item cites the Layer 5 addition (F06) |
| Growth indicator function | §3.3 | same; upper semicontinuity at `0` (C02) |
| Thickness of a chamber complex | §5.2 | same; Davis locator p. 333 (C07) |
| Euclidean Coxeter complex | §5.5 | same; "irreducible" where the Tau Ceti Coxeter system is named (C06) |
| Building | §6.1 | same: "affine" asks the translations to form a lattice spanning `V`, the filed "a lattice in the discrete case" (F05); `S` finite and nonempty (F08); the general definition carries the apartment isomorphism, as the filed "Its type is a Coxeter system together with an isomorphism" does (C05) |
| Davis realization of a building | §6.4 | same; `S` nonempty (F08) |
| Builds on: "AdelicAlgebraicGroups §3.4 (lattices in locally compact groups)" (with the IRS sections) | Scope and ownership | moved to Scope, named as filed (C10); the design report's "plain slip" was wrong: §3.4 states lattices |
| Builds on: RealSemisimpleLieGroups "Jordan projection planned after §2.4" | Exact supplier contracts, `gaps` | the Layer 2 addition stays (expected §2.6); its limit formula is a second planned addition at the end of Layer 5 (F06) |

## Beyond the filed text

Added in this round: the continuity item of 1.1 with its route; the Schottky Check of 2.3; the
elementary-group Check of 2.6; the complex-moduli Check and the comparison sentence with
HigherTeichmullerTheoryDictionary §4.2 in 3.1; the rank-zero Check of 5.4; the finite-reflection-group
Check of 6.1; the second planned addition to RealSemisimpleLieGroups (Layer 5); the source GGKW17 and
the locators Dav08 Definition 6.4.4 and Sul79 Proposition 11 and Corollary 12.

## Doubts about the filed text

None new.
