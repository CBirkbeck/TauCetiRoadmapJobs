# Review of ScalarCurvatureAndHyperbolicVolume (pull request #7237 at c29732c)
**Verdict:** needs changes

**Summary.** Changes are needed for four findings, all P2. The main one is mathematical: the gluing theorem with cusps (§§8.5, 8.8) and its summary headline take pared acylindricity in the embedded-annulus sense of CharacteristicSubmanifoldsOfThreeManifolds §1.5. Under that sense, a pair of pants times an interval qualifies, and its double is Seifert fibred, so the hyperbolicity claim fails. The other three findings:
- Three `*Needs:*` lines cite another roadmap's sections in a form that the repository's tools read as this roadmap's own, which creates a cycle 4.2 → 8.4 → 4.3 → 4.2.
- Two headline statements that can be stated at the pins are missing from `Suggested.lean`.
- The Check of §5.3 misclassifies flat manifolds.

There are five small corrections and two format notes. Nothing is left for a human to decide.

## R01 (P2) — Conventions 10 takes pared acylindricity in the embedded-annulus sense, under which §8.5 and the gluing theorem of §8.8 are false

As written, §8.5's claim that `AB`, `AA` and `BB` carry complete hyperbolic metrics of finite volume fails for an admissible pair. So does the gluing inequality of §8.8 and the summary headline built on it. PositivityOfUniversalPairings (its Conventions 6) imports this definition from Conventions 10 (README lines 127–134).

CharacteristicSubmanifoldsOfThreeManifolds defines "acylindrical relative to `S`" through incompressible *embedded* annuli (its Conventions), and its §1.5 uses that definition. GeometrizationAndItsConsequences §5.3 is what §8.5 cites for atoroidality and non-Seifert-fibredness of `AA` and `BB`, and what §8.8 cites for the totally geodesic boundary metrics. It assumes Thurston's map-based condition instead. Its Check "Map-based acylindricity is needed" names `P₀ × [0, 1]` (with `P₀` a pair of pants and `P = ∂P₀ × [0, 1]`) as a pair that passes the embedded wording but whose double along `∂_h` is `P₀ × S¹`.

Take `A = B = P₀ × [0, 1]` and `S = P₀ ⊔ P₀`. Every component of `S` has `χ = −1`, every component of `Â` meets `∂_h`, and `P ≠ ∅`, so §8.5's hypotheses hold. Yet `AB = AA = BB = P₀ × S¹` is Seifert fibred and carries no hyperbolic metric. Read literally ("parallel into `S`"), the embedded wording fails in a different way: the push-off of any annulus of `P` violates it, so no pair with a transverse cusp would qualify. Either way, it is not the condition §8.5 needs.

Smallest repair:
- In Conventions 10, require Thurston's condition as GeometrizationAndItsConsequences §5.3 states it: every `π₁`-injective map `(S¹ × [0, 1], S¹ × {0, 1}) → (Â, ∂_h Â)` is homotopic rel boundary into `∂Â`. Cite §5.3 there beside CharacteristicSubmanifoldsOfThreeManifolds §1.5.
- Add `P₀ × [0, 1]` to the Checks of §8.5 as a negative control.
- §7.5 (`P = ∅`, closed `S`) rests on GeometrizationAndItsConsequences §§5.1–5.2 and needs no change.

## R02 (P2) — Three `*Needs:*` lines list a second section of another roadmap with a bare `§`, which the tools read as a section of this roadmap

These lines are:
- §3.2: "RicciFlow §§2.1–2.4 (…), §3.2 (Shi's estimates)", line 397.
- §4.2: "GeometricTopology §7.2 (…), §8.4 (Seifert fibred spaces)", line 483.
- §6.1: "GeometricTopology §8.1 (…), §8.2 (prime decomposition)", line 711.

This roadmap has its own §§3.2, 8.1, 8.2 and 8.4, so the tools read the bare ids as internal edges:
- §3.2 cites itself.
- §4.2 gains an edge to §8.4. Since §8.4 needs §4.3 and §4.3 needs §4.2, this closes a cycle.
- §6.1 gains edges to §§8.1 and 8.2.

The supplier edges to RicciFlow §3.2 and GeometricTopology §§8.1, 8.2 and 8.4 are dropped without warning, which is consistent with the dependency check passing. Rewrite them as "RicciFlow §§2.1–2.4 and 3.2", "GeometricTopology §§7.2 and 8.4" and "GeometricTopology §§8.1 and 8.2". The glosses can follow in parentheses.

## R03 (P2) — Two statements the summary lists among its headline results can be stated at the pins but are absent from `Suggested.lean`

1. **The Yamabe invariant.** The summary says "the Yamabe invariant of `M` is `−6 vol(M)^(2/3)`" (§6.2). The file states only the upper bound `Y(M, [g]) ≤ −6 (v₃ ‖M‖)^(2/3)`. For hyperbolic `M`, getting the equality from that bound needs proportionality and the attainment by the hyperbolic conformal class, and neither is stated.
2. **The Ricci form of Besson–Courtois–Gallot.** The summary says "`Ric(g) ≥ −(n − 1) g` forces `vol(M, g) ≥ |deg f| vol(N)`". The file states only `M = N`, `f = id`.

Both elaborate when added to a copy of the file, using its own definitions:
- `IsGreatest (Set.range yamabeConstant) (−6 * TauCeti.hypVolume h ^ (2/3))` for `h : TauCeti.IsHyperbolic`.
- `|d| * TauCeti.hypVolume h ≤ totalVolume g`, given `oM.mapFundamentalClass hn f = d • oN.fundamentalClass hn` and the Ricci bound. Tau Ceti's `HomologicalOrientation` supplies the degree.

Add the two theorems. If the author does not regard them as headlines, the alternative is to take them out of the summary's headline list.

## R04 (P2) — The Check "Positive scalar curvature" of §5.3 says every `M` with `R_min(g) ≥ 0` is a connected sum of spherical space forms and copies of `S² × S¹`; flat `T³` is not

The parenthetical (line 617) asserts a classification that is false at `R_min = 0`. A flat metric on `T³` has `R_min = 0`, and `T³` is aspherical, so it is no such connected sum. §6.1's own Check on `T³` records exactly this. The conclusion `‖M‖ = 0` still holds there, because `π₁` is amenable. Either write "If `R_min(g) > 0`", which is where SingularRicciFlows §7.2 item 1 applies, or add "or `M` is flat (§6.1)".

## C01 — The pull-request description derives Miao's theorem and Besson–Courtois–Gallot from Perelman's inequality

The description says "From it the roadmap derives … Miao's positive mass theorem with corners, the Yamabe invariant of hyperbolic three-manifolds, and the Besson–Courtois–Gallot volume entropy theorem." Neither §2.2 nor Layer 9 uses Layer 5. A correct version would be: "…; the roadmap also proves Miao's positive mass theorem with corners and the Besson–Courtois–Gallot theorem, which do not use it."

## C02 — The module docstring's list of statements that cannot be stated misses the drilling bound and gives an inexact reason for volume entropy

The drilling bound of §8.9 is a headline, but the docstring's reason for Layers 7–8 (doubles and gluings) does not apply to it. What it lacks at the pins:
- `TauCeti.hypVolume` requires `CompactSpace`, so there is no hyperbolic volume of `M ∖ γ`.
- There is no carrier for an embedded tube of radius `R` about a geodesic link.

For volume entropy, the docstring says the pins do not provide "the universal cover with its lifted metric". Tau Ceti has `Bundle.RiemannianMetric.pullback` along immersions (`Geometry/Manifold/Riemannian/Pullback/Basic.lean`). What is missing is a smooth universal covering manifold. Say so in both places.

## C03 — None of the twelve declarations of `Suggested.lean` is named in the README

A reader cannot match a prose statement to its formal one. Name each declaration where its statement is made:
- Conventions 4–5 for `v₃` and `V_R`.
- §5.3, §5.4, §6.1 and §6.2.
- §9.4 for `hypVolume_le_totalVolume_of_ricci_ge`.

## C04 — The `*Needs:*` line of §4.1 cites AlgebraicTopology without a section

The line reads "AlgebraicTopology (relative singular homology and fundamental classes)" (line 464), with no section, so no edge to it can be recorded. The providers are AlgebraicTopology Layer 2 (relative singular chains and homology) and AlgebraicTopology §6.3 (homological orientation and fundamental classes, including the relative class). Cite "AlgebraicTopology Layer 2 and AlgebraicTopology §6.3".

## C05 — The summary states two results with fewer hypotheses than the layers

- The convex-core headline omits "with nonempty interior" (§§7.4, 8.4). For a cocompact Fuchsian group the convex core is a surface, and "its truncated double" means nothing.
- The guts bound omits that `Σ` is two-sided with no sphere, disc, annulus or torus components (§§7.3, 8.1).

Add these hypotheses, as the summary's own rule (same hypotheses as the layers) asks.

## N01 — Five supplier headings carry pull-request numbers

The headings at lines 1421–1446 read like "From TauCetiRoadmap.MinimalSurfacesInThreeManifolds (pull request 7158)". Drop the numbers; the description already lists the dependencies.

## N02 — Several citations lack a locator or a References entry

These would take a locator:
- Leeb, Proposition 2.3, in §1.4.
- Greene–Wu, §2, Proposition 2.2, in §1.1.
- Bucher et al., Theorem 3, and Gromov, §3.5, in §4.3.
- Soma, Anderson, Manning and Bourguignon.

"Kuessner" in §4.3 names no work at all. Kazdan–Warner, Shi, Lackenby, Adams, Katok and Gilbarg–Trudinger have no entry in References.

## Questions for the author

- §4.3's first item lets `M₁, …, M_k` have boundary components that are not tori. The source it cites, Bucher et al. Theorem 3, assumes that every boundary component of every piece has amenable fundamental group. Is the general form intended, and if so with which source? Or should the item assume torus boundary, as every use in the roadmap does? I found no statement of the general form in the sources I could read.

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| 1.1 fairness, volume | `h = 2g` on flat `T³`; `g′ = (1+ε)²g` | 2-fair needs `δ ≥ 2`, `(1+ε)`-fair iff `ε ≥ 1`; volume ratio `(1+ε)³ = δ^(3/2)` | Checks true | none (Simon not readable) |
| 1.2 conformal change, corners | unit sphere, `f = f(r)`; balls glued | `H′ = 2e^(−f)(1+f′) = e^(−f)(H+2∂_νf)`; `2−2 = 0`, `−4 < 0`, `4 > 0` | holds | none |
| 1.3 drilling model | tube radius `R` | `coth R + tanh R = 2 coth 2R`; horocusp volume = area/(2κ); identity both sides `= sinh²R / cosh 2R` | holds; matches AST Thm 10.1 proof | none |
| 1.4 closing cusps | `Ψ′ = 1 − (ε/2) log(z/z₀)` | `Ψ′ = 0` at `z₀e^(2/ε)`; `Ψ|Ψ″| ≤ ε/2`; curvatures `−Ψ′², ΨΨ″−Ψ′² ∈ [−1−ε, 0]`; ratio `2(e^(3/ε)+1/z₀−1) ≤ 2(e^(3/ε)+1)` | holds; Leeb Prop 2.3 matches | N02 |
| 2.1 Miao mollification | outward-normal conversion | Miao (32) jump `H(Σ,g₋)−H(Σ,g₊) = H(Σ,M₋)+H(Σ,M₊)`; `C²` metrics, equal off `Σ×(−δ/2,δ/2)` | matches Prop 3.1 | none |
| 2.2 PMT with corners | unit-ball fill-in; smooth `G` | exterior has `H = n−1`, mass 0; strict jump forces `m > 0`; (35) `Δu + c_n R₋u = 0` | matches Thm 1, Cor 1.1, Lemma 4.1 | none |
| 2.3 conformal correction | regions `|t| < δ/2`, `δ/2 ≤ |t| < δ`, outside | `R(g_δ) − R_δ ≥ 0, ≥ −6, ≥ −6`, so `R(u⁴g_δ) ≥ (−6+λ_δ)u⁻⁴` | holds | none |
| 4.1 relative simplicial volume | `S³`, `S²×S¹`, `S³/Γ` | degree-2 self-maps give 0; `0/|Γ| = 0`; Frigerio Ch. 7.1 has the relative case | holds | none |
| 4.3 gluing | `D(S¹×D²)`; hyperbolic filling | `S¹×S²`, `0 = 2·0`; kernels `⟨meridian⟩` vs trivial, so incompatible; BBFIPP Thm 3 same | holds | question Q1 |
| 5.3 Perelman | hyperbolic `g`; `t⁻¹g_t` near curvature `−1/4` | `V_R = vol = v₃‖M‖`; `vol ≥ 8t^(3/2)Σ`, `−R_min/6 ≥ (4t)⁻¹`, so `V_R ≥ Σ vol(H_i)` | holds | none |
| Check of 5.3 | flat `T³`, `R_min = 0` | `V_R = 0 = v₃‖T³‖`; `T³` aspherical, not a sum of space forms and `S²×S¹` | parenthetical false | R04 |
| 5.4 `R ≥ −6` | flow `(1+4t)g` | `R = −6/(1+4t)`; `F = vol`; `dF/dt = −(1+4t)^(−3/2)∫(R + 6/(1+4t))` | holds | none |
| 5.5 corners | smooth corner; geodesic-boundary double | `H₊ + H₋ = 0`; route 2.3 → 5.3 uses no flow; CFW 5.15 text matches the description | holds | none |
| 6.2 Yamabe | hyperbolic `M`, `u = 1` | `Q = −6 vol/vol^(1/3) = −6 vol^(2/3)`; `Y = R`, `(−R/6)^(3/2) ≥ v₃‖M‖` | holds; equality not in Lean | R03 |
| 7.2 cutting | fibre; parallel copies | `Y = S×I`, `DY = S×S¹`, `‖·‖ = 0`; MS3M §7.4 gives the three alternatives used | holds | none |
| 7.3 guts | `vol(M) < V₈`; fibre | `χ(guts) ≤ −1` gives `−V₈χ ≥ V₈ > vol`, so guts empty; AST Def 2.1, Cor 2.2 match | holds | none |
| 7.5 closed gluing | `S` totally geodesic, `vol A ≠ vol B` | `2vol(AB) = vol(AA)+vol(BB)` but `vol(AA) ≠ vol(BB)`: CFW Thm 5.1 alternative fails, README form holds | correction verified | none |
| 8.2 finite-volume AST | rescale by `1+ε` | `R`: `−6(1+ε)/(1+ε) = −6`; vol ×`(1+ε)^(3/2)`; `½v₃‖D(Z∖∖DΣ)‖ = v₃‖D(N∖∖Σ),∂‖` | holds; AST Thm 9.1 | none |
| 8.4 cusped convex cores | `C = N′` finite volume; slab barriers | `½v₃·2‖N̄′,∂‖ = vol N′`; `H = Ψκ_E − 2Ψ′n_z`, `n_z ≤ 0`, `κ_E ≥ 0` | holds | none |
| 8.5–8.8 gluing with cusps | `A = B = P₀×[0,1]`, `P = ∂P₀×[0,1]` | hypotheses as written hold; `AA = P₀×S¹`, Seifert fibred, not hyperbolic | fails | R01 |
| 8.8 strictness route | totally geodesic `S`; `η` bookkeeping | `2vol(AA) ≤ 4vol(A) − 2η`, `η > 0` unless `R ≡ −6/(1+4s)`; then 5.5's argument applies | holds | none |
| 8.9 drilling | `R → ∞` | `coth³(2R) → 1`, `tanh R tanh 2R → 1` | holds | none |
| 9.1 entropy | flat torus; `c²g`; `ℍⁿ` | `h = 0`; `h(c²g) = h/c`; `h(g₀) = n−1` | holds | none (Manning not readable) |
| 9.2 barycentre | Busemann convexity | strictly convex along geodesics not ending at `θ`; atom `< ½` mass needed | plausible | none (BCG 1996 not readable) |
| 9.4 BCG | `M = N`, `f = id`; `n = 2` | Lean Ricci trace `κ(n−1)` with `κ = −1` matches `hRic`; Katok equality for all hyperbolic | holds; degree form absent | R03 |
| `Needs` of 3.2, 4.2, 6.1 | bare `§` read as own | 3.2 cites itself; 4.2→8.4→4.3→4.2 cycle; 6.1→8.1, 8.2 | false edges | R02 |
| Lean `yamabeConstant`, `v₃` | Hölder; numerics | `Q ≥ R_min vol^(2/3)` bounded below; `3Л(π/3) = 1.0149`, `8Л(π/4) = 3.6639` | infimum genuine; values right | none |

- **Source locators checked against the text: about 52.**
  - AST: 22, including Thms 3.1, 6.1, 7.1, 8.1, 8.2, 9.1, 10.1; Prop 4.1–4.2; Def 2.1; Cor 2.2, 11.2; Conj 12.3.
  - Miao: 11.
  - CFW: 10, including §4.1, Thms 5.1, 5.5, 5.23; Rem 5.2; Lemma 5.4; Sublemma 5.12; Lemma 5.15; (5.3.2).
  - Leeb, BBFIPP, Gromov (§§0.2, 3.1, 3.5), Frigerio (Ch. 3, 7.1) and Greene–Wu (§2).
- **Library declarations opened at the pin:**
  - `TauCeti.HyperbolicMetric`, `TauCeti.IsHyperbolic` (`Riemannian/Hyperbolic.lean`); `TauCeti.hypVolume` (`Hyperbolic/Volume.lean`); `TauCeti.IsMostowRigid` (`Hyperbolic/Mostow.lean`); `TauCeti.IsFiniteVolumeHyperbolic` (`Hyperbolic/FiniteVolume.lean`).
  - `TauCeti.HomologicalOrientation`; `simplicialVolume` (`LocalHomology/SimplicialVolume.lean`).
  - `TauCeti.riemannianTotalVolume`; `TauCeti.Yamabe.yamabeQuotient`.
  - `ricciTensor`, `scalarCurvature`, `IsConstantCurvatureTensor` (`CovariantDerivative/Curvature/`); `Bundle.RiemannianMetric.pullback`.
- **Cross-roadmap citations resolved:** 75. They are on main (RicciFlow, Poincare3D, SingularRicciFlows, RiemannianGeometry, GeometricTopology, Yamabe, PositiveMass, PositiveScalarCurvature, PDE, AmenableGroups, GraphManifolds, DifferentialGeometry, AlgebraicTopology) or at the heads of the open roadmaps (MinimalSurfacesInThreeManifolds, CharacteristicSubmanifoldsOfThreeManifolds, GeometrizationAndItsConsequences, GeometricallyFiniteKleinianGroups, GeometricTopologyPartII, PositivityOfUniversalPairings); see the table below.
- **Elaboration:** `lake env lean` on `Suggested.lean` gives six `sorry` warnings and nothing else. The one-tactic probe (`rfl`, `simp`, `infer_instance`, `positivity`) closes none of the six theorems.
- **Signatures:** I compared the 12 elaborated types with the README statements. The only binder absent from a type is `[T2Space M]` on `totalVolume`, which `riemannianTotalVolume` does not use.
- **Dependency check:** `depcheck: 45 roadmaps, 154 edges, 0 problem(s)`. That is the full output, with no UPWARD, CYCLE or moved line. The edges lost under R02 do not show in it.
- **Downstream use (1):** Calegari–Freedman–Walker Theorem 5.23's volume input `vol(AB) ≥ min(vol(AA), vol(BB))` with its equality case (consumed by PositivityOfUniversalPairings), 8 clauses:
  - finite-type `S` with `χ < 0` → Conventions 10;
  - pared pairs → Conventions 10 → CharacteristicSubmanifoldsOfThreeManifolds §1.5 (gap: R01);
  - hyperbolicity → §8.5 and GeometrizationAndItsConsequences §§4.2, 5.3 (closed case: §7.5);
  - volumes → GeometricTopology §§7.2–7.3;
  - least-area `S` → §8.6 and MinimalSurfacesInThreeManifolds §9.3;
  - inequality → §§8.2, 4.4;
  - strictness → §§8.7–8.8;
  - equality ↔ isometric boundary metrics → GeometrizationAndItsConsequences §§5.2–5.3.
- **Downstream use (2):** Perelman's inequality `V_R(g) ≥ v₃‖M‖`, 5 clauses:
  - closed oriented 3-manifold → Mathlib `IsManifold (𝓡 3) ∞` and `TauCeti.HomologicalOrientation`;
  - metric → `ContMDiffRiemannianMetric`;
  - `V_R` → `perelmanVolume`;
  - `‖M‖` → `HomologicalOrientation.simplicialVolume`;
  - `v₃` → `regularIdealTetrahedronVolume`.
  - The proof draws on §§4.1–4.4, 5.1–5.2, Poincare3D §§1.3, 6.2, 7.2, 12.1, SingularRicciFlows §7.2 and GeometrizationAndItsConsequences §3.2.
- **Downstream use (3):** Agol–Storm–Thurston Theorem 7.1, 5 clauses:
  - compact `X` with boundary → MinimalSurfacesInThreeManifolds Conventions;
  - `R ≥ −6` → `scalarCurvature`;
  - minimal boundary → MinimalSurfacesInThreeManifolds §1.1 and `TauCeti.boundaryMeanCurvature`;
  - `DX` and `‖DX‖` → §1.3 with `simplicialVolume`;
  - equality → §5.5.
  - It cannot be stated in Lean: there is no manifold double in Tau Ceti at the pin (searched).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | RicciFlow §3.2 | yes | yes, global Shi bounds | |
| 1.1 | Poincare3D §2.2 | yes | yes, localized Shi | |
| 1.1 | RiemannianGeometry R4 | yes | yes, Rauch/conjugate points | |
| 1.2 | MinimalSurfacesInThreeManifolds §1.1 | yes (#7158 head) | yes | |
| 1.2, 2.1 | RiemannianGeometry R5a.5 | yes | yes, normal graphs | |
| 1.2, 2.3 | Yamabe §0.1 | yes | yes, conformal laws | |
| 1.3 | GeometricTopology §§7.1, 7.3.1 | yes | yes | |
| 1.4 | MinimalSurfacesInThreeManifolds §9.1 | yes | yes, `g_Ψ` curvatures | |
| 1.4 | GeometricTopology §§7.3, 7.3.1 | yes | yes | |
| 2.2 | PositiveMass §§0.1, 0.4, 1.4, 8.1 | yes | yes | |
| 2.3 | RiemannianGeometry R5c | yes | yes, principal eigenfunction | |
| 2.3 | PDE §5.4 | yes | yes, De Giorgi–Nash–Moser | |
| 3.1 | RicciFlow §2.4 | yes | yes, DeTurck gauge | |
| 3.1 | DifferentialGeometry Layer 3 | yes | yes, time-dependent flows | |
| 3.2 | RicciFlow §§2.1–2.4, 3.2 | yes | yes | form, R02 |
| 3.2 | Poincare3D §2.2 | yes | yes | |
| 3.4, 5.1, 6.1 | RicciFlow §4.2 | yes | yes, scalar maximum principle | |
| 4.1 | AlgebraicTopology (no id) | Layer 2, §6.3 | yes | C04 |
| 4.2 | GeometricTopology §§7.2, 8.4 | yes | yes | form, R02 |
| 4.2 | AmenableGroups §1.4 | yes | yes | |
| 4.3 | GraphManifolds Layer 4 | yes | yes | |
| 4.3 Check | GeometricTopologyPartII §4.5 | yes (#3784 head) | yes, filling lowers volume | |
| 4.4 | GeometricTopology §§7.2, 7.3 | yes | yes, relative measure route | |
| 4.5 | GeometrizationAndItsConsequences §3.4 | yes (#7213 head) | yes | |
| 4.5 | GeometricTopology §8.2 | yes | yes | |
| 5.1 | RicciFlow §§1.2, 4.1 | yes | yes | |
| 5.2, 5.3 | Poincare3D §§1.3, 6.2, 7.2, 12.1 | yes | yes | |
| 5.3, 6.1 | SingularRicciFlows §7.2 | yes | yes, items 1 and 4 | |
| 5.3 | GeometrizationAndItsConsequences §3.2 | yes | yes, `H_i`, graph complement | |
| 5.4, 5.5, 7.3, 7.5, 9.4 | GeometricTopology §7.2 | yes | yes | |
| 5.5 | PositiveScalarCurvature §2.1 | yes | closed case; local form proved here | |
| 6.1 | PositiveScalarCurvature §3.3 | yes | yes | |
| 6.1 | GeometricTopology §§8.1, 8.2 | yes | yes | form, R02 |
| 6.1 Check | PositiveMass §3.1 | yes | yes | |
| 6.2 | Yamabe §§3.1, 9.1, 9.2, 10.3 | yes | yes | |
| 7.2 | MinimalSurfacesInThreeManifolds §7.4 | yes | yes, three alternatives | |
| 7.2, 7.5, 8.1, 8.4 | CharacteristicSubmanifoldsOfThreeManifolds §3.1 | yes (#7202 head) | yes | |
| 7.3 | CharacteristicSubmanifoldsOfThreeManifolds §§1.5, 6.4 | yes | yes | |
| 7.3, 8.8 | GeometrizationAndItsConsequences §5.3 | yes | needs map-based acylindricity | R01 |
| 7.4, 8.4 | MinimalSurfacesInThreeManifolds §1.2 | yes | yes, barrier principle | |
| 7.4 | GeometricTopology §8.1 | yes | yes, Dehn's lemma | |
| 7.4 | GeometricallyFiniteKleinianGroups §§3.1, 3.2 | yes (#7236 head) | yes | |
| 7.5 | GeometrizationAndItsConsequences §§3.5, 5.1, 5.2 | yes | yes | |
| 7.5 | MinimalSurfacesInThreeManifolds §8.2 | yes | yes | |
| 8.1 | CharacteristicSubmanifoldsOfThreeManifolds §1.2 | yes | yes | |
| 8.1, 8.5, 8.8 | GeometricTopology §7.3 | yes | yes, Mostow–Prasad | |
| 8.2 | MinimalSurfacesInThreeManifolds §9.3 | yes | yes | |
| 8.4, 8.6 | MinimalSurfacesInThreeManifolds §8.5 | yes | yes, curvature bound | |
| 8.4 | GeometricallyFiniteKleinianGroups §§3.1–3.3, 4.2, 4.3 | yes | yes | |
| 8.5 | CharacteristicSubmanifoldsOfThreeManifolds §1.5 | yes | weaker wording | R01 |
| 8.5 | GeometrizationAndItsConsequences §§4.2, 5.3 | yes | needs map-based form | R01 |
| 8.6 | MinimalSurfacesInThreeManifolds §§6.1, 7.5, 8.3, 9.1, 9.3, 9.4 | yes | yes | |
| 8.6 | GeometricTopology §7.3.1 | yes | yes | |
| 9.1 | RiemannianGeometry R4 | yes | yes, Bishop–Gromov | |
| 9.1, 9.2 | GeometricTopology §7.1 | yes | yes | |
| 9.3 | DifferentialGeometry Layer 10 | yes | yes, degree | |

**Overlap check.** I read the scope of GeometrizationAndItsConsequences, MinimalSurfacesInThreeManifolds, TamenessAndTheCoveringTheorem, HyperbolizationOfHakenManifolds, CharacteristicSubmanifoldsOfThreeManifolds, SingularRicciFlows, RicciFlow, MinimalSurfaces (in RiemannianGeometry), GeometricTopology, GeometricTopologyPartII and PositivityOfUniversalPairings. The shared objects each have a single owner:
- modified cusp metrics `g_Ψ`: MinimalSurfacesInThreeManifolds §9.1, cited; this roadmap owns only the flat-collar warping and the closed double;
- pared hyperbolization and totally geodesic boundary: GeometrizationAndItsConsequences §§5.2–5.3, cited;
- relative measure proportionality: GeometricTopology §7.3, cited; the `ℓ¹` comparison is this roadmap's;
- Calegari–Freedman–Walker Lemma 5.4 and Theorem 5.23: PositivityOfUniversalPairings.

Nothing is owned twice, and no `Suggested.lean` name collides with a readable roadmap's.

Source independence: 16 passages compared with 7 sources (AST, Miao, CFW, Leeb, BBFIPP, Gromov, Greene–Wu). None is shared beyond forced formulas and the 14-word alternative of CFW Thm 5.1, which §7.5 quotes in order to correct it. The largest share is AST, about 28 of about 90 locators. Contents compared with AST: independent. Layers 2, 3, 5, 7 and 8 draw on AST §§4, 6, 3, 7–8 and 8–10 in an order the `*Needs:*` lines force (5.5 needs 2.3 and 3.4; 7.1 needs 5.5; Layer 8 needs 7.2), and Layers 1, 4, 6 and 9 have no AST counterpart.

Research link: Layers 5–8 are Perelman's volume inequality and the Agol–Storm–Thurston volume bounds (AST, 2007). Their cusped gluing form is the volume term of Calegari–Freedman–Walker's hyperbolic complexity in the positivity of the universal pairing (CFW, 2010, Thm 5.23). This rests on the README and on AST and CFW as read.

Scope: mainstream mathematics — headline targets stated in Agol–Storm–Thurston, J. Amer. Math. Soc. 20 (2007) (venue read in CFW's bibliography); Calegari–Freedman–Walker, J. Amer. Math. Soc. 23 (2010); Miao, Adv. Theor. Math. Phys. 6 (2002) (read on the source); Besson–Courtois–Gallot, GAFA 5 (1995). No cited work is the author's.

## Not verifiable

- Simon, Comm. Anal. Geom. 10 (2002): Definition 1.1, Remarks 1, 2 and 4, Theorems 1.1, 2.3, 3.1, 4.2, 4.3 and 5.2, Lemmas 2.4, 5.1 and 6.1 (sampled §1.1 and Layer 3). The publisher page refused access (HTTP 403) and there is no arXiv copy; AST §6 confirms that Theorem 5.2 and Lemma 5.1 exist.
- Manning, Ann. of Math. 110 (1979), for §9.1: paywalled.
- Besson–Courtois–Gallot, Ergodic Theory Dynam. Systems 16 (1996), for §9.2: the Cambridge page is paywalled. Their GAFA 5 (1995) paper is paywalled too.
- Miyamoto, Topology 33 (1994), for §7.3: Elsevier, paywalled.
- Calegari–Freedman–Walker's journal venue: not opened at the publisher (arXiv v3 read).

Automatic checks set aside as false positives: the process-word scanner flagged "so far" in §7.2 (line 773), but there it describes the isotopies made at earlier steps of the induction, not the state of the work.

## Source issues

- **Error** in CFW at Theorem 5.1, p. 28 (and Theorem 5.5, p. 32; arXiv v3): the source says either strict inequality holds or all three volumes agree with `S` totally geodesic; it should be that equality `2vol(AB) = vol(AA) + vol(BB)` holds exactly when `S` is totally geodesic, since `vol(AA) = vol(BB)` needs `vol(A) = vol(B)`; affects a stated result.
- **Gap** in CFW at Lemma 5.15, p. 39: the source says a non-hyperbolic flow cannot become hyperbolic in finite time and invokes analyticity for `Ric₀ ≠ 0` almost everywhere; it should prove both steps; affects the proof.
- **Gap** in CFW at §5.3, proof of Theorem 5.5, p. 39: the source applies Perelman's surgery monotonicity, normalized to `inf R = −6`, on the noncompact finite-volume `AA`; it should restrict to closed manifolds or justify the extension; affects the proof.
- **Gap** in AST at the proof of Theorem 8.2, p. 13 (arXiv v2): the source says the limit minimal surface is isotopic to `S′` without argument; it should prove the isotopy; affects the proof.
- **Misprint** in AST at the proof of Theorem 9.1, p. 14: the source writes `Vol(Z_i∖∖D(Σ)) ≥ ‖D(N∖∖Σ)‖`; it should carry the factor `V₃`; affects nothing.
- **Misprint** in AST at Conjecture 12.3, p. 17: the source writes `Vol(M, g) ≥ ½‖DM‖`; it should read `½V₃‖DM‖`; affects nothing.

## For the human reviewers

- none
