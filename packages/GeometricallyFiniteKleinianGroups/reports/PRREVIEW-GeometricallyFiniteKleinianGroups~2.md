# Review of GeometricallyFiniteKleinianGroups (pull request #7236 at 1f504e6)
**Verdict:** needs changes

**Summary.** Changes are needed. Ten of the eleven earlier findings are repaired; the locators are repaired in part. A full read finds two false statements that the earlier review missed: the first combination theorem of §8.1, also stated in `Suggested.lean`, fails for two involutions that swap the two discs (P1), and the compact core of §6.2 is not compact when horoballs are removed at rank-one cusps. Maskit's planarity theorem lacks a torsion-free hypothesis, §10.4 states as its own a result that PlanarQuasiconformalMaps, now on main, owns, and one statable headline is missing from the Lean file. There are four small corrections and one format note; nothing about scope is left for a human, but the most-cited book could not be read.

## R01 (P1) — The first combination theorem of §8.1 is false as stated: two involutions that swap the discs satisfy every hypothesis and generate a non-discrete group

An implementer is asked to prove `first_combination`, and it has a counterexample.

Take `C = ℝ̂`, `B₁` the upper and `B₂` the lower half-plane, `a(z) = 1/z` and `b = r a r⁻¹` with `r = (cos φ, sin φ; −sin φ, cos φ)`, `φ/π` irrational. Let `Γ₁ = ⟨a⟩`, `Γ₂ = ⟨b⟩`, both of order 2, so `H = Γ₁ ∩ Γ₂ = 1`.
- `a` and `b` preserve `ℝ̂` and swap the half-planes (`r` preserves each), so `aB₂ = B₁` is disjoint from `B₂` and `bB₁ = B₂` is disjoint from `B₁`: both precise-invariance hypotheses hold.
- `Ω(Γ₁) = Ω(Γ₂) = Ĉ`, so `C` meets `Ω(Γ₁) ∩ Ω(Γ₂)`.
- `r a r⁻¹ = (sin 2φ, cos 2φ; cos 2φ, −sin 2φ)` and `ab = (cos 2φ, −sin 2φ; sin 2φ, cos 2φ)`, with `tr² = 4cos² 2φ ∈ [0, 4)`: an elliptic element of infinite order. So `⟨Γ₁, Γ₂⟩` is not discrete, and the map from `Γ₁ * Γ₂` is not injective on a discrete image.

The same data refute the Lean statement (lines 289–301 of `Suggested.lean`) with `Γ 0 = ⟨a⟩`, `Γ 1 = ⟨b⟩`. The route's sentence "keeps a neighbourhood of it disjoint from its image" (line 1067) fails here, because `Γ₁`-translates of `B₂` cover all of `B₁`. The missing hypothesis is that the pair is proper: some point of `B₁` lies in no `Γ₁`-translate of `B₂`, or some point of `B₂` lies in no `Γ₂`-translate of `B₁`. Repair: add it (for the discreteness clause in the form the route needs, an open set of such points) to §8.1 and to `first_combination`. The second Check of §8.1 then has to show that the added hypothesis fails too, or argue without the theorem.

## R02 (P2) — In §6.2 the complement of the horoball images is not compact when there is a rank-one cusp

The first bullet (lines 912–916) removes "their open images", the images of precisely invariant horoballs, and calls the rest "a compact 3-manifold `M̄₀`". A horoball `{t > h}` lies in `ℍ³`; its closure in `ℍ³ ∪ Ω(Γ)` does not meet `Ω(Γ)`. So `M̄₀` contains all of `Ω(Γ)/Γ`, which is closed in `M̄(Γ)`.

Witness: the section's own second Check, `Γ = ⟨z ↦ z + 2, z ↦ z/(2z + 1)⟩`. There `Ω/Γ` is two thrice-punctured spheres, a closed non-compact subset of `M̄₀`. The horospherical annulus `{t = h}/⟨z ↦ z + 2⟩` is `S¹ × ℝ`, not a compact annulus joining two punctures. The bullet's own description of `∂M̄₀` ("minus finitely many punctured discs") contradicts the set it defines.

Repair: at a rank-one point `ξ = ∞` with `Λ ∖ {∞}` in the strip `|Im z| < R` (§4.2), remove the region `{(z, t) : t ≥ 0, (Im z)² + t² > ρ²}` of `ℍ³ ∪ Ω(Γ)` for some `ρ > R`, in place of the horoball. Its boundary modulo `z ↦ z + 1` is a compact annulus joining the two punctured discs `{|Im z| > ρ}`. Rank-two cusps keep their horoballs.

## R03 (P2) — The boundary-values item of §10.4 is owned by PlanarQuasiconformalMaps §7.2 on main

Two roadmaps would prove the same theorem. §10.4 (lines 1375–1380) asks to prove that a `K`-quasiconformal self-map of the half-plane has `M(K)`-quasisymmetric boundary values with `M(K) → 1`, and the scope section claims "boundary values of quasiconformal maps" for Layer 10 (line 1674). PlanarQuasiconformalMaps, on main, states this in its §7.2 ("Boundary values", `exists_isQuasisymmetric_boundary_values`), and its scope section says it owns it and that this roadmap's §10.4 uses it.

Repair: replace the item by a citation of PlanarQuasiconformalMaps §7.2, on the *Needs:* line and in the supplier contracts, and drop it from the ownership list. The same roadmap's §6.1 (circles are removable for quasiconformal maps) is the provider for "quasiconformal off a circle, hence quasiconformal", which §§10.1 and 10.4 use with no citation (lines 1292–1293 and 1416–1417); cite it there.

## R04 (P2) — A statable headline is missing from `Suggested.lean`: a closed surface subgroup of a cocompact group is quasi-Fuchsian exactly when it is geometrically finite

The overview (lines 47–49) and §10.3 state the equivalence. The file states only that a quasi-Fuchsian subgroup is quasiconvex (`IsQuasiFuchsian.isQuasiconvex`), and the module docstring does not list the equivalence as unstated. With the import `TauCeti.GroupTheory.SurfaceGroup.Basic` this elaborates at the pins:

```lean
theorem probe_surface (hΓ : Γ.IsCofiniteKleinian)
    (hpar : ∀ g ∈ Γ, ¬ ProjectiveSpecialLinearGroup.IsParabolic g)
    (H : Subgroup Γ) (g : ℕ) (hg : 2 ≤ g)
    (e : Nonempty (H ≃* TauCeti.SurfaceGroup.Orientable g 0)) :
    IsGeometricallyFinite (H.map Γ.subtype) ↔ IsQuasiFuchsian (H.map Γ.subtype) := by
  sorry
```

Repair: state it.

## R05 (P2) — Maskit's planarity theorem in §8.2 is stated for every finitely generated Kleinian group, and fails for groups with torsion

Lines 1120–1123 call `Δ → Δ/Γ_Δ` a "regular covering" determined by simple loops "each lifting to a closed curve". For `Γ = ⟨z ↦ e^{2πi/3} z⟩`, `Δ = Ĉ` and `Δ → Δ/Γ` is `z ↦ z³`: branched, of degree 3, onto a sphere with trivial fundamental group. No family of loops gives it. With torsion the theorem needs powers of the loops and branched coverings. Its only use here, in Maskit's characterization, is for torsion-free groups. Repair: add "torsion-free" to the statement.

## R06 (P2) — Books are still cited by a description of a chapter, and fourteen sections cite no source

This is the earlier finding on locators, repaired in part. The papers that could be read now carry theorem and page numbers, and they are right (see below). What remains:
- Books without a chapter, section or page number: "Beardon, the section on classification of elements; Marden" (lines 215–216), and the same form at lines 291–292, 394–395, 427–428, 629, 730–731, 909–910, 961, 967–968, 1058, 1281 and 1376–1377.
- Papers by year alone: Jørgensen 1976, Ahlfors 1964 and 1966, Bers 1960 and 1967, Marden 1974, Maskit 1965, 1967 and 1970, Sullivan 1984 and 1985, Beardon 1968, Stratmann–Velani 1995, Earle–Kra–Krushkal 1994, Tukia–Väisälä 1984.
- No source at all: §§1.2, 1.4, 2.1, 2.2, 3.2, 3.3, 3.4, 4.4, 5.2, 5.4, 6.1, 9.1, 10.3 and the almost-geodesics item of §10.4 (which is proved here and needs none).

Repair: the number of the chapter, section, theorem or page in the edition cited, for each.

## C01 — `metadata.toml` lacks `core = true`

The roadmap is geometry and topology (`topic = "math.GT"`), which is core; KleinianGroups and TeichmullerGeometry carry the key. Add the line `core = true` after the topic.

## C02 — The module docstring gives a reason that does not apply to the qualitative local-to-global criterion

Lines 46–47 of `Suggested.lean` say that the criterion of §§9.3 and 10.4 lacks "a topology on `Hom(Γ, PSL(2, ℂ))`". Neither statement mentions that topology: both are about one homomorphism `ρ` and an equivariant map `F`. Give the carrier it does lack (quasi-geodesics of `ℍ²` and the equivariant map), or state it.

## C03 — §10.2 uses `Teich(S)` and the marking, which its *Needs:* line omits

The statement maps to `Teich(S) × Teich(S̄)`, and the line (1335) lists only TeichmullerGeometry §7.4. Marked Teichmüller space is TeichmullerGeometry Layer 1; the supplier contract (line 1828) names it with no section. Add the section to both.

## C04 — Two of the listed consumers cite nothing from this roadmap at their open heads

"Downstream consumers" says CATZeroCubeComplexes takes §§5.2 and 10.3 (line 1634) and PositivityOfUniversalPairings takes §1.4 (line 1641). Neither README mentions this roadmap. For CATZeroCubeComplexes the claim also cannot become true as things stand: RelativelyHyperbolicGroupsAndDehnFilling, a supplier here, needs CATZeroCubeComplexes §8.3, so that edge would close a cycle. Drop the two names, or say what is planned.

## N01 — The Dependencies paragraph of Layer 5 names "RelativelyHyperbolicGroupsAndDehnFilling Layers 2–4 and 6" (line 880); no section of Layer 5 uses its Layer 6, which only the consumer note at line 1633 mentions.

## Questions for the author

- §8.1: for nontrivial `H`, does Maskit's statement need more than properness (I recall that `H` is geometrically finite and that the discs satisfy a condition at the parabolic fixed points of `H` on `C`)? The book is paywalled, so I could not compare.
- §9.2: does Earle–Kra–Krushkal's proof use the Douady–Earle extension on component stabilizers, as the route says (lines 1194–1196)? The components of `Ω(Γ)` need not be discs. I could not read the paper.
- Three earlier questions stand, since the texts stay unread: which statement of §9.3 Sullivan 1985 supports; whether Beardon 1968 proves the strict inequality `δ > k/2` of §11.6; whether Douady–Earle's §9 is where `K(M) → 1` is proved.

## Previous findings

- R01 (cycle with GeometricConvergenceOfHyperbolicManifolds): repaired. The three citations are gone; the Conventions state the topology (lines 124–128) and line 1712 calls that roadmap "a consumer".
- R02 (Patterson's normalisation): repaired. Line 1478: "the weighted series at the base point, the same for every `x`".
- R03 (§5.1, item 6): repaired. Line 740: "`Γ` is finite, or its action on `ℍ³` is convex cocompact in the sense of…".
- R04 (overview): repaired. Lines 34 and 55 carry "non-elementary".
- R05 (parabolic displacement): repaired. Lines 269–270: "tends to `0` along every geodesic ray … constant and positive on each horosphere".
- R06 (Check of §8.1): repaired as raised (lines 1085–1094); see R01 above for the theorem it leans on.
- R07 (constants in §10.4): repaired. The almost-geodesics item (lines 1389–1402) is a target here, and line 1846 no longer overstates the supplier.
- R08 (two supplier sections): repaired. GeometricTopology §2.2 at lines 1113, 1142 and 1819; `QF(S)` in "the quotient of `Hom(π₁S, PSL(2, ℂ))` (§9.3) by conjugation" (line 1316).
- R09 (`sorry` in `traceSq`): repaired; the body is a proof (lines 71–82).
- R10 (two missing headlines): repaired. `IsGeometricallyFinite.isFinitelyPresented` and `criticalExponent_eq_dimH_conical`.
- R11 (locators): partly; R06 above.
- C01–C08 and N01–N04: all addressed. `IsEllipticElt` is gone, the items of §10.4 are named, the docstring lists the unstated headlines, and the file imports no roadmap module.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 action, cross ratio | `diag(i, −i)`; `0, 1, i, 1 + i` | `z ↦ −z`; `(1+i)(1−i)/1 = 2`, real | holds | none |
| 1.2 closed ball | `(n, 1)`; `diag(2, ½)` | `n² + 1 → ∞` though `t = 1`; `t ↦ 4t`, `z ↦ 4z` | holds | none |
| 1.4 trace identity | `diag(2, ½)`, `diag(i, −i)`, `1`, `z + 1` | `25/4 + 9/4 = 17/2 = 4·17/8`; `0 + 4 = 4`; `4 + 0 = 4`; `cosh d = 1 + 1/(2t²)` | holds | none |
| 1.5 Jørgensen (headline) | `(1 1; 0 1)`, `(1 0; 1 1)`; translations by `ℤ[i]` | `0 + \|3 − 2\| = 1`; sum `0`, fixes `∞`, excluded by the orbit hypotheses | holds | none |
| 2.2 convergence | `2ⁿz`; `z + n`; `SL(2, ℤ[½])` | `a = 0, b = ∞`; `a = b = ∞`; `(1 2⁻ⁿ; 0 1) → 1` | holds | none |
| 2.3 elementary | `ℤ[i]`; `⟨2z, 1/z⟩`; `A₅`; lattice rotations | `\|Λ\| = 1`, `ℤ²`; `\|Λ\| = 2`; `∅`; orders `1, 2, 3, 4, 6` | holds | none |
| 2.4 limit sets | two components `Δ, Δ′`; `[Γ̄(2), Γ̄(2)]` | `Ĉ ∖ Δ′ = Δ̄` connected, so `Δ′` simply connected; normal, infinite index, `Λ = ℝ̂` | holds | none |
| 3.3 cusp horoballs | `PSL(2, ℤ[i])`; `z ↦ z + b` at height `t` | image diameter `1/\|c\|² ≤ 1`; `cosh d = 1 + \|b\|²/(2t²)`, so `H_ξ` is a horoball | holds | none |
| 3.4 Dirichlet domain | `⟨2z⟩` at `(0, 1)` | bisectors `\|w\|² + t² = 2` and `½` | holds | none |
| 4.1 conical points | Kapovich–Liu p. 2 and footnote 2; `⟨z + 1⟩` | definition and non-proper-ray form match; `∞` not conical | holds | none |
| 4.3 equivalences | Kapovich–Liu Thms 1.1, 1.4; `⟨z + 1⟩` | items (1)–(4) are KL (2), (3), (1), (4); `K = ∅` covers `Λ ∖ {∞} = ∅` | holds | none |
| 5.1 six conditions | finite `Γ`; `\|Λ\| = 1`; `n ↦ (n, 1)` | all six hold; all six fail; `cosh d = 1 + n²/2 = cosh(2 arsinh(n/2))` | holds | none |
| 5.2 GF ⟺ quasiconvex (headline) | `H = 1`, `H = Γ`, fibre group | both sides true; true; false | holds | none |
| 5.3 relative hyperbolicity | Groves–Manning Def. 3.1; horosphere at depth `n log 2` | edges when `0 < d ≤ 2ᵏ`; metric scaled by `2⁻ⁿ` | holds | none |
| 6.2 Marden | `⟨z + 2, z/(2z + 1)⟩` | `Ω/Γ`, two thrice-punctured spheres, closed in the complement of the horoballs | false | R02 |
| 7.2 Bers | Schottky rank `g`; Fuchsian genus `g` | `4π(g − 1)`, equality; `8π(g − 1) ≤ 4π(2g − 1)` | holds | none |
| 7.3 Ahlfors | area bounds | `4π(N − 1)/(π/21) = 84(N − 1)` | holds | none |
| 7.4 measure (headline) | `PSL(2, ℤ)`; elementary | `ℝ̂` null; finite set null | holds | none |
| 8.1 first combination (headline) | `a = 1/z`, `b = r a r⁻¹` | `ab = (cos 2φ, −sin 2φ; sin 2φ, cos 2φ)`, `tr² = 4cos² 2φ < 4` | false | R01 |
| 8.2 Schottky (headlines) | rank 0, rank 1 `⟨4z⟩`; `Γ̄(2)` | `D = Ĉ`, `Γ = 1`; circles `1, 4`; parabolics, not Schottky | holds | none |
| 8.2 planarity | `⟨e^{2πi/3} z⟩` | `z ↦ z³`, degree 3, branched; `π₁ = 1` | false with torsion | R05 |
| 9.1 deformation | `μ = k z/z̄` on `⟨2z⟩` | `f = z\|z\|^a` has `μ = a/(2 + a) = k` for `a = 2k/(1 − k)` | holds | none |
| 9.2 λ-lemma, families | Mañé–Sad–Sullivan p. 193; `2^{1+t}` | statement matches; `\|t\|/\|2 + t\| ≤ \|t\|` | holds | none |
| 9.3 stability | `⟨2z⟩`; constant `F` | loxodromy open; fails `(L, c)` iff `R > Lc` | holds | none |
| 10.1 quasi-Fuchsian | first kind; second kind | `K = 1`; Cantor set | holds | none |
| 10.3 surface subgroups | Lean probe | equivalence elaborates at the pins | headline absent | R04 |
| 10.4 almost geodesics | spacing `R/2` | Gromov product `≤ ½(2εR + 3ε) ≤ εR + 2ε` | holds | none |
| 10.4 boundary values | PlanarQuasiconformalMaps §7.2 | same statement, `M(K) → 1`, owned there | two owners | R03 |
| 11.1 critical exponent | `⟨z + 1⟩`; `ℤ[i]`; ball | `n^{−2s}`, `δ = ½`; `δ = 1`; volume `π(sinh 2r − 2r)` | holds | none |
| 11.2 Patterson | Sullivan (6), Thm 1; `t^s δ_∞` | normalised at one point; `exp(−sβ_∞) = (t_x/t_y)^s` | holds | none |
| 11.3 Sullivan (headline) | Sullivan Thms 7, 8 | dimension `δ`, `0 < H^δ < ∞`, uniqueness, divergence | holds | none |
| 11.4 Bishop–Jones (headline) | their Thm 1.1; `⟨z + 1⟩` | "non-elementary, discrete"; `Λ_c = ∅`, `δ = ½` | holds | none |
| 11.5 Bowen (headline) | Bowen Thm 2, p. 12 | dimension `> 1` unless Fuchsian-conjugate | holds | none |
| 11.6 cusps (headline: Beardon) | rank `k`; `⟨z + 1⟩`; finite covolume | exponent `2δ − k > 0`; `δ = k/2`, excluded; `δ = 2 = k_max` | holds | none |
| Lean definitions | constant `γ_n`; finite `Γ` | `γy` constant in `y` is impossible, so not conical; `criticalExponent = 0` | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | TeichmullerGeometry §§5.2, 7.4 | main | yes | `Teich(S)` is its Layer 1, uncited (C03) |
| 9.1 | TeichmullerGeometry §7.4 | main | yes | quasiconformal maps, the measurable Riemann mapping theorem |
| 9.2 | TeichmullerGeometry §§5.2, 7.4 | main | yes | §5.2: Douady–Earle extension and its conformal naturality; §7.4: Beltrami equation |
| 10.1 | TeichmullerGeometry §§5.2, 7.4 | main | yes | only the conformal naturality of §5.2 is used |
| 10.2 | TeichmullerGeometry §7.4 | main | yes | |
| 10.4 | TeichmullerGeometry §§5.2, 7.4 | main | yes | §5.2 gives the extension, not the estimate, which §10.4 proves |
| 1.2 | CoarseGeometryOfGroupsDictionary §3.2 | main | yes | |
| 1.2, 3.1 | GromovHyperbolicGroups §§2.4, 4.3, 4.5 | open head | yes | `∂ℍⁿ⁺¹ ≃ₜ OnePoint (EuclideanSpace ℝ (Fin n))` |
| 1.2, 2.1, 2.2 | KleinianGroups §§0.2, 0.4, 1.1 | main | yes | |
| 1.3, 4.1 | CoarseGeometryOfGroupsDictionary §5.2 | main | yes | |
| 1.4 | GeometricTopology §7.1 | main | yes | |
| 2.1, 2.2 | CoarseGeometryOfGroupsDictionary §5.1 | main | yes | restated definitions agree with its Lean file |
| 2.1, 3.2, 4.4 | FuchsianOrbifoldsPartII §§0.1, 0.2, 0.3 | main | yes | §0.3: finite-sided convex polygon |
| 2.1, 3.1, 5.1 | HigherTeichmullerTheoryDictionary §§5.1, 5.2 | open head | yes | |
| 3.1 | CATZeroSpaces §3.3; CATZeroSpacesPartII §6.5 | main; open head | yes | |
| 3.2, 3.3, 4.3, 4.4, 5.3 | GeometricTopology §§7.1, 7.3 | main | yes | "the Margulis lemma for `ℍⁿ`" |
| 3.4 | KleinianGroups §2.1 | main | yes | |
| 4.2 | CoarseGeometryOfGroupsDictionary §5.3 | main | yes | |
| 4.4 | KleinianGroups §1.3 | main | yes | |
| 5.1, 5.2 | CoarseGeometryOfGroupsDictionary §§1.2, 1.4, 4.2 | main | yes | |
| 5.1 | GromovHyperbolicGroups §§1.2, 1.3, 3.2, 4.3 | open head | yes | |
| 5.2, 10.3 | GromovHyperbolicGroups §§4.5, 7.3, 8.1–8.4 | open head | yes | |
| 5.3, 5.4 | CoarseGeometryOfGroupsDictionary §§5.4, 6.2 | main | yes | |
| 5.3 | RelativelyHyperbolicGroupsAndDehnFilling §§2.1, 3.1, 3.2, 3.4, 4.2 | open head | yes | Yaman for finitely generated `G`, at least three points |
| 5.3 | GromovHyperbolicGroups §4.3; GeometricTopologyPartII §1.4 | open heads | yes | |
| 7.1, 7.3 | FuchsianOrbifolds §§4.5, 4a.1, Layer 4; ModularForms §10B | main | yes | |
| 8.2 | GeometricTopology §§2.2, 8.1; FreeGroupsAndLimitGroups §4.11 | main | yes | |
| 9.3, 10.4 | GromovHyperbolicGroups §§3.4, 4.3 | open head | yes | existence form; the quantitative form is proved in §10.4 |
| 10.4 | none, for boundary values | PlanarQuasiconformalMaps §7.2 on main | — | owned there (R03) |
| 11.1 | HomogeneousDynamicsOnHyperbolicManifolds §2.7 | open head | yes | |
| 11.5 | GeometricMeasureTheory §2.1 | main | yes | |

Every heading in the table was resolved again at this round; the statements were read again for RelativelyHyperbolicGroupsAndDehnFilling, GromovHyperbolicGroups §§3.4, 4.3 and 4.5, HomogeneousDynamicsOnHyperbolicManifolds §2.7, FuchsianOrbifoldsPartII §0.3, GeometricTopology §7.3 and PlanarQuasiconformalMaps; the others rest on the reading of the previous round.

- Downstream use: geometrically finite equals quasiconvex in cocompact `Γ` (§5.2, for CubulatedHyperbolicGroupsAreVirtuallySpecial), 6 clauses: cocompact → Tau Ceti `Subgroup.IsCofiniteKleinian` and no `IsParabolic` (§4.4); `H` finitely generated → Mathlib `Subgroup.FG`; `P` → Mathlib `Group.Generators`; geometrically finite → §4.3; quasiconvex → CoarseGeometryOfGroupsDictionary §4.2; the equivalence → `isGeometricallyFinite_iff_isQuasiconvex`.
- Downstream use: local-to-global criteria (§10.4, for SurfaceSubgroupsOfHyperbolicThreeManifolds), 8 clauses: surface group → Tau Ceti `TauCeti.SurfaceGroup.Orientable`; Fuchsian `G` → FuchsianOrbifolds; `F : ℍ² → ℍ³` → Mathlib `UpperHalfPlane`, Tau Ceti `UpperHalfSpace`; quasi-geodesics → CoarseGeometryOfGroupsDictionary §1.3; scale `R` → GromovHyperbolicGroups §3.4; almost geodesics, Tukia–Väisälä, Douady–Earle estimate → §10.4; boundary values → PlanarQuasiconformalMaps §7.2 (R03); `K`-quasi-Fuchsian → §10.1.
- Downstream use: relative hyperbolicity of finite-covolume groups with Bowditch boundary `Ĉ` (§5.3, for VirtualPropertiesOfThreeManifoldGroups), 5 clauses: finite covolume → `Subgroup.IsCofiniteKleinian`; maximal parabolic subgroups → §§3.3, 4.4; relatively hyperbolic pair → RelativelyHyperbolicGroupsAndDehnFilling §2.1; Bowditch boundary → its §3.4; the homeomorphism → §5.3. Not statable; the docstring says so.
- Source locators checked against the text: 14 in 6 sources. Kapovich–Liu p. 2, footnote 2, Theorems 1.1 and 1.4; Sullivan 1979 formula (6), Theorems 1, 7, 8, Corollaries 2 and 4, Proposition 3, with their pages; Bowen Theorem 2, p. 12; Bishop–Jones Theorem 1.1; Mañé–Sad–Sullivan p. 193 and §II; Groves–Manning Definition 3.1 and §1.1.
- Library declarations opened at the pins: `Subgroup.IsCofiniteKleinian` (it carries discreteness), `TauCeti.IsJordanCurve`, `TauCeti.SurfaceGroup.Orientable`, Mathlib `Group.Generators`; the Dictionary's `IsQuasiconvex`, `distinctTriples` and `limitSet` compared with the restatements, identical.
- Cross-roadmap citations resolved: 31 rows in 17 roadmaps (11 on main, 6 at open heads).
- Elaboration of `Suggested.lean`: 27 `sorry` warnings and nothing else; none on a definition. Elaborated signatures compared with the README: no binder lost.
- One-tactic probe on a copy (`rfl`, `simp`, `infer_instance`, unfolding the definitions and `simp`): no declaration closes.
- Dependency check: `depcheck: 52 roadmaps, 184 edges, 0 problem(s)`. It does not see suppliers that are open pull requests outside the merge order, so the six open suppliers were checked by hand: none cites this roadmap on a *Needs:* line. Section check: 27 lines, all `UNRESOLVED … no roadmap has that name`, for GromovHyperbolicGroups (17), RelativelyHyperbolicGroupsAndDehnFilling (5), HigherTeichmullerTheoryDictionary (3), HomogeneousDynamicsOnHyperbolicManifolds (1) and GeometricTopologyPartII (1); no CYCLE, HELD, NO-NEEDS or UNSECTIONED line.

Overlap check: read SurfaceSubgroupsOfHyperbolicThreeManifolds, HyperbolizationOfHakenManifolds, GeometricConvergenceOfHyperbolicManifolds, GromovHyperbolicGroups, TamenessAndTheCoveringTheorem (open), CoarseGeometryOfGroupsDictionary, TeichmullerGeometry, KleinianGroups and PlanarQuasiconformalMaps (main). Shared objects: quasisymmetric boundary values, owner PlanarQuasiconformalMaps §7.2 (R03); the thin part and Jørgensen–Chuckrow, owner GeometricConvergenceOfHyperbolicManifolds, no longer cited here; the limit set and quasiconvexity, owner CoarseGeometryOfGroupsDictionary, restated in Lean with the owner named. Holomorphic motions and quasicircles are excluded by PlanarQuasiconformalMaps and owned here.

Source independence: 10 passages compared with 6 sources (Kapovich–Liu at §§4.1–4.3, Sullivan at §§11.1–11.3, Bowen at §11.5, Bishop–Jones at §11.4, Mañé–Sad–Sullivan at §9.2, Groves–Manning at §5.3), none shared beyond what the mathematics forces; largest share Marden 2016, about 7 of roughly 60 locators; contents not compared, since Marden's text and contents could not be read.

Research link: Layers 5 and 10 supply the quasiconvexity and the local-to-global criteria for quasi-Fuchsian surface subgroups used by Kahn–Markovic (Ann. of Math. 2012) toward Agol's virtual Haken theorem. Layer 11 is the Patterson–Sullivan theory of Sullivan (Publ. IHÉS 1979), Bishop–Jones (Acta 1997) and Stratmann–Velani (1995). This rests on the README's consumers section and on Sullivan 1979, Theorems 1 and 7.

Scope: mainstream mathematics — Kleinian groups: Sullivan and Bowen, Publ. Math. IHÉS 50 (1979), verified on Numdam; Beardon–Maskit, Acta Math. 132 (1974), by DOI; Kapovich–Liu, Ann. Acad. Sci. Fenn. Math. 44 (2019), read on arXiv; Marden, Cambridge UP (2016), as cited; no source by the pull request's author.

## Not verifiable

- Sampled §§1.1, 1.2, 1.4, 2.2, 2.3, 2.4, 3.3, 7.4, 8.1, 9.3 and 10.1 cite paywalled books or papers, or no source; their statements were computed (table above), their locators not read.
- §11.6: Beardon 1968, Sullivan 1984 and Stratmann–Velani 1995 are paywalled.
- Marden 2016, Matsuzaki–Taniguchi, Beardon 1983, Maskit 1988, Kapovich 2001, Kra, Shimura, Nicholls, Lehto–Virtanen: paywalled books, no legal copy.
- Ahlfors 1964 and 1966, Bers 1960 and 1967, Beardon–Maskit, Sullivan 1985, Douady–Earle, Bers–Royden, Dal'bo–Otal–Peigné, Marden 1974, Maskit 1965, 1967 and 1970, Jørgensen 1976, Earle–Kra–Krushkal, Tukia–Väisälä: not readable from a legal place.

Automatic checks set aside as false positives: the 27 unresolved citations of the section check, each of a roadmap that is still an open pull request (named in the description's list of suppliers) and so absent from the tree the check reads; every cited section was opened at its open head and exists.

## Source issues

- none

## For the human reviewers

- Not tested: Marden, *Hyperbolic Manifolds* (Cambridge, 2016), the source with the largest share of locators, could not be read, so wording and arrangement were not checked against it.
- Locators into the other paywalled books and papers (listed under Not verifiable) were not checked against their texts.
