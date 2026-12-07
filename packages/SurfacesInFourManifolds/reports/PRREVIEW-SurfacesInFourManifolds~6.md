# Review of SurfacesInFourManifolds (pull request #3781 at 7c45ff4)

**Verdict:** needs changes

**Summary.** All seven findings of the previous review are repaired, and two new ones remain, each a one-line change. The converse in 3.1 ("`e = 0` implies that the normal bundle is trivial") is false for a disconnected surface, and the Morse-position theorem of `Suggested.lean` is stated for an ambient `Y` with no manifold, Hausdorff or countability hypothesis, which the README assumes and the library declarations of its route require. There are three small corrections and one format note, none blocking. For the human reviewers: Hirsch, which carries most of the locators, could not be read.

## R01 (P2) — In 3.1, "`e = 0` implies that the normal bundle is trivial" fails for a disconnected surface

A reader takes the sentence "Conversely, for oriented `Σ`, `e = 0` implies that the normal bundle is trivial (2.4)" (3.1, *Framed surfaces*, line 576) as a criterion for framing a surface, and Convention 2 says surfaces are not assumed connected. `e` is additive over disjoint unions (3.1, *Naturality*), so it can vanish while no component has a trivial normal bundle. In `ℂP² # (−ℂP²)` take a line in each summand, away from the connected-sum region: the two spheres are disjoint, with `e = +1` and `e = −1`, so `e(Σ) = 0`, and both normal bundles have nonzero Euler class. The criterion of 2.4 is the vanishing of `e(ν_f) ∈ H²(Σ; ℤ) ≅ ℤ^{π₀(Σ)}`, that is, of `e` on every component; 3.2 and the null-homologous statement of 3.3 already say "on each component".

The smallest change: "for oriented `Σ`, `e = 0` on every component implies that the normal bundle is trivial".

## R02 (P2) — The Morse-position theorem in `Suggested.lean` drops the manifold hypotheses on `Y` that the README states

The acceptance test asks an implementer for more than the roadmap plans. In the section that states `exists_neatIsotopy_isMorseOn_height` (lines 183–187), `Y` has only `[TopologicalSpace Y] [ChartedSpace H' Y]`: no `IsManifold J ∞ Y`, no `T2Space Y`, no `SecondCountableTopology Y`. The README's 7.1 takes `Y` "a boundaryless manifold", and Convention 1 makes ambient manifolds Hausdorff and second countable. The other dimension-free theorem of the file, `NeatIsotopy.exists_diffeotopy`, carries all three for `W`.

The hypotheses are needed by the route. Without `IsManifold J ∞ Y` the band `Prod.snd ⁻¹' Icc 0 1` is only a charted space: `TauCeti.isManifold_scalarRegularBand` and `TauCeti.boundary_scalarRegularBand` (TauCeti/Geometry/Manifold/RegularValue/Scalar/Sublevel.lean) both take `[IsManifold I m M]`, so neither the smooth structure of the ambient nor its boundary is available. Tau Ceti's isotopy extension, on which Layer 5 rests, takes `[IsManifold J ∞ N] [T2Space N] [SigmaCompactSpace N]` (TauCeti/Geometry/Manifold/SmoothIsotopy/Extension.lean), and GeometricTopology 1.3.1's Morse functions on triads are for compact Hausdorff manifolds, while a compact `S` embedded in a non-Hausdorff `Y × [0, 1]` need not be Hausdorff.

The smallest change: add `[IsManifold J ∞ Y] [T2Space Y] [SecondCountableTopology Y]` to that `variable` block. The statement elaborates unchanged with them.

## C01 — The Check "Interior points of the boundary" of 1.2 uses a map that is not a smooth embedding in the sense 1.2 defines

The Check (line 305) says the inclusion of `[0, 1]` into `[0, 2]` "is a smooth embedding and does not satisfy the boundary condition", to separate the two conditions of `IsNeatEmbedding`. For `Manifold.IsSmoothEmbedding (𝓡∂ 1) (𝓡∂ 1)` the first condition fails too. Mathlib's normal form (`ImmersionAtProp`, Mathlib/Geometry/Manifold/Immersion.lean) uses a linear equivalence with no translation. A chart of `[0, 1]` at its boundary point `1` sends it to `0`, the only boundary point of `EuclideanHalfSpace 1`, so the chart of `[0, 2]` at `1` would have to send an interior point to `0`, a boundary point of the half-line. This is special to `k = 0`.

An example in which only the boundary condition fails: the inclusion of the closed disc of radius `1` into the closed disc of radius `2`. At `x = (1, 0)` take the source chart `p ↦ (1 − |p|, arg p + 1)` and the target chart `p ↦ (1 − |p| + arg p + 1, arg p + 1)`; the inclusion reads as the linear map `(u₀, u₁) ↦ (u₀ + u₁, u₁)`, and `x` goes to the interior point `(1, 1)`.

## C02 — The Check "Higher dimension" of 7.1 labels the two-sphere with `k = 2`

"The standard `2`-sphere in `S⁴ × [0, 1]` (`k = 2`, `n = 4`)" (line 1185). By Convention 3 the submanifold has dimension `k + 1`, so a two-sphere is `k = 1`; `n = 4` is right. The values `c₀ = c₂ = 1`, `χ = 2` are right. Write `k = 1`.

## C03 — The module docstring's list of unstated headlines omits three that the summary names

The docstring of `Suggested.lean` lists the normal Euler number, the torsor classification, the relative Euler number and gluing as not statable. The summary also gives as headlines the neat tube theorem (existence as a product along the collar, uniqueness rel boundary), the parallel-copies statement, and the description of every neat surface in `D⁴` as a capped link cobordism; none is stated and none is named. The pinned Tau Ceti has no smooth collar of a manifold with boundary (the only collars at the pin are those of knot cobordisms), which the neat tube needs; the capping statement needs the gluing of 6.3. Name each with the carrier it lacks.

## N01 — Rolfsen is still cited by topic

"Rolfsen, *Knots and Links*, linking numbers" (3.3, line 685, and the References) has no chapter or section. Add them, as was done for Hirsch.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| 1.2 `IsNeatEmbedding`, transversality (Lean) | normal form `ψ∘f∘φ⁻¹ = L(u, 0)`, `L` linear; `k = 0` | `y₀∘L(u,0) = c·u₀` (vanishes on `u₀ = 0`), `c > 0` from interior points; `k = 0`: `c·u₀` directly | true, also without `IsManifold` | none |
| 1.2 Check *Tangency* | `t ↦ (t²(1−t)², t)`; neatened `+ εt(1−t)` | derivative of `x₀`: `0, 0` at ends; neatened `ε` at `0`, `−ε` at `1` | true | none |
| 1.2 Check *Interior points* | `[0,1] ⊂ [0,2]` at `1`; disc `1` in disc `2` | chart value forced to `0 ∈ ∂H¹` at an interior point; disc: `(1,0) ↦ (1,1)`, `L = (u₀+u₁, u₁)` | interval is not a Mathlib embedding | C01 |
| 1.2 neatening (Lean) | `f(t) = (t²(1−t)², t)`; flow time `εsρ(s/δ)` | hypotheses hold; `F(0,·) = f`; `x₀∘f_ε = x₀∘f + εs·c + O(εs²)`, `c > 0`; time `0` on `∂S` | true, previous R02 repaired | none |
| 1.3 Checks | `L × [0,1]`; disc `(r cos θ, r sin θ, a(1−r), 0)` | `f(c_S(x,t)) = (x, t/2) = c_W(x,t)`, `ε = 1`; `‖·‖² = r² + a²(1−r)² < 1` for `r < 1`, third coordinate `≠ 0` on the radial collar | true | none |
| 2.1 boundary comparison | boundary point `x` | `dim T∂W/T∂S = n − k = (n+1) − (k+1)`; injective by transversality | isomorphism | none |
| 2.2 neat tubes, relative uniqueness | tubes agreeing over `N ⊃ C` | `g = τ₀⁻¹τ₁ = id` on `E|_N`; `g_t(v) = g(tv)/t = v` there | isotopy fixed near `C` | none |
| 2.3 normal orientation | `S × {0} ⊂ S × ℝ²`; reverse `S`, `W`, both; boundary | `(e₁, e₂)` positive; one reversal flips, both keep; `(ν, ∂S, N)` on both sides | true | none |
| 2.4 torsor and criterion | `S² × pt`; disc; `T²`, `g = e^{i(aα+bβ)}`; `ℂP^{m−1} ⊂ ℂP^m` | positive classes: `1`, `1`, `ℤ²`; `k + 1 = 2m − 2`; `e(O(1))` generator ⇒ none | true for positive framings, previous R07 repaired | none |
| 3.1 normal Euler number | Δ, antidiagonal, line, conic, `ℝP² ⊂ S⁴` | `(A+B)² = 2`, `(A−B)² = −2`, `1`, `4`, `±2` (`χ = 1`) | true | none |
| 3.1 converse `e = 0 ⇒ ν` trivial | two lines in `ℂP² # (−ℂP²)` | `e = 1 + (−1) = 0`; Euler classes `(1, −1) ≠ 0` | false for disconnected `Σ` | R01 |
| 3.2 relative Euler number, linking formula | flat disc, framing `n`; Hopf annulus; degree `d = −1, 2` | `e = n = lk(U, Uⁿ)`; Seifert `0+0+2·1 = 2`, surface framing `−1 − 1 = −2`; `z̄`, index `−1`; `z²` splits into `2` zeros of sign `+` | true, previous C05 repaired | none |
| 3.3 classes, intersections, self-intersection | Hopf discs; `ℂP²` degree `d`; null-homologous `Σ₁ ⊔ Σ₂` | sign `+1 = lk`; `e = d²`; `aᵢ·aᵢ = −aᵢ·aⱼ = 0` | true | none |
| 3.3 null-homologous ⇒ framed tube (Lean) | `S = ∅`; disconnected `S`; non-compact `W` | empty tube; each `e(Σᵢ) = ⟨uᵢ, [Σ]⟩ = 0`; Thom class in `H²(W, W ∖ Σ)` needs no compactness | true, previous R01 repaired | none |
| 4.1 push-offs | zero `x` of `s` | frame `(e₁, e₂, e₁ + ds e₁, e₂ + ds e₂)` ⇒ sign `= sign det ds` | agrees with Conventions 6, 8 | none |
| 4.2 parallel copies | `S² × pt`: same signs, opposite signs; `j` pairs | classes `2A`, `0`; `χ = 2jχ(Σ)`; tori `χ = 0` | true | none |
| 5.1 `NeatIsotopy` | rotation of the flat disc | boundary circle moves ⇒ not constant near `∂S` | excluded, as intended | none |
| 5.2 isotopy extension (Lean) | `t = 0`, `t = 1`; `x` near `∂S` | `σ(0) = 0 ⇒ Φ(0, f x) = f x`; `σ(1) = 1 ⇒ Φ(1, f x) = g x`; both sides `f x` near `∂S` | true with the trace, previous C02 repaired | none |
| 5.3 invariants | unknotted `S²` vs spun trefoil in `S⁴` | both `e = 0`, null-homologous; `π₁ = ℤ` vs trefoil group | not complete, as the Check says | none |
| 6.1 representability | `(D⁴, U)`; closed case | `H₂(D⁴, U) ≅ H₁(U) = ℤ`, flat disc; closed case is CharacteristicClasses C2.4a with `m = c = 2` | true, previous R04 repaired | none |
| 6.2 comparisons | `L × [0,1]` interval first; trefoil | `∂ = −L ⊔ L` (KhovanovHomology), reversed `L ⊔ −L` (GeometricTopology 6.5); slice genus `1` | true | none |
| Convention 5, 1.1 orientation | `Y = S³`, `Y = L`; `D⁴` shell | interval first `= (−1)ⁿ ·` (`Y` first); `−Y` at `a`, `+Y` at `b`; shell frame `(∂_r, S³)` | true, previous R06 repaired | none |
| 6.3 gluing | doubles of `(D⁴, D)`, `(D³, D²)`, `(D⁵, D³)` | `χ = 1+1−0 = 2`; `1+1−0 = 2`; `1+1−2 = 0` | true | none |
| 6.4 Check | flat disc and `{x₀ = 0}` | intersection `{x₀ = x₂ = x₃ = 0}`, an arc with ends on the sphere | true | none |
| 7.1 Morse position (Lean) | `Y` without `IsManifold`; non-collared neat `f` | band not a manifold by any pinned theorem; `h∘f` regular near `∂S` so no collar is needed | hypotheses on `Y` missing | R02 |
| 7.1 Euler count and Checks | torus movie; product; `S²` in `S⁴ × I` | `1 − 2 + 1 = 0`; `χ(S) = χ(S₀)`; `c₀ = c₂ = 1`, `χ = 2`, with `k + 1 = 2` | true; label `k = 2` wrong | C02 |
| 7.2 capped cobordisms | flat disc minus a small ball; `q ∉ Σ` | `Φ₁(q) = 0 ⇒ 0 ∉ Φ₁(Σ)`; one minimum, `χ = 1` | true | none |

- Previous review, finding by finding: R01 repaired (the `sorry`'d definition and its four theorems are gone; the null-homologous headline is stated with `FramedSurface`); R02 repaired (jointly smooth family `F` in place of `SmoothIsotopy`); R03 repaired (KnottedSurfaceMovies appears only as a consumer); R04 repaired (6.1 cites CharacteristicClasses C2.4a, declaration removed); R05 repaired (1.1 and 2.1 cite the band, sublevel and normal-bundle declarations); R06 repaired (Convention 5, interval first); R07 repaired ("positive" in the summary and Checks). C01–C06 and N01–N04 applied, except that Rolfsen is still cited by topic (N01 here).
- Downstream use: KnottedSurfaceMovies' Morse position in `M × [0, 1]`, 6 clauses: ambient band → 1.1 and `TauCeti.scalarRegularBandChartedSpace` (manifold hypotheses on `Y`: R02); neat → 1.2 `IsNeatEmbedding`; isotopy rel boundary → 5.1 `NeatIsotopy`; Morse in the interior → `TauCeti.IsMorseOn`; distinct critical values → 7.1; orientation → Convention 5.
- Downstream use: SkeinLasagnaModules' "every `α ∈ H₂(W, L)` with `∂α = [L]` is the class of a surface bounded by `L`", 6 clauses: `W` → Convention 1; `L` → `TauCeti.SmoothLinkEmbedding`; `H₂(W, L)` and `∂` → `TopPair.singularHomology`, `TopPair.singularHomologyδ`; surface bounded by `L` → 6.1; relative class → 3.3; existence → 6.1 route.
- Downstream use: FourDimensionalTorusSurgery's "framings of a torus with trivial normal bundle are an `H¹(T²; ℤ)`-torsor and exist iff `e = 0`", 5 clauses: embedding → `TauCeti.SmoothEmbedding`; framing → 2.4, `FramedSurface`; torsor → 2.4 with AlgebraicTopology 8.10; `e` → 3.1; criterion → 2.4 (connected `T²`, so R01 does not touch it).
- Source locators checked against the text: 1 of 12 (Gompf–Stipsicz, Proposition 1.2.3, printed p. 8, read in the publisher's preview of GSM 20: closed oriented smooth four-manifold, every class of `H₂` represented by an embedded surface). Massey's value `±2` for `ℝP²` confirmed only through a restatement in a cached 2024 Geometry & Topology article citing Massey 1969.
- Library declarations opened at the pins: Mathlib `ImmersionAtProp`, `IsImmersionAtOfComplement` (Geometry/Manifold/Immersion.lean); Tau Ceti `scalarRegularBandChartedSpace`, `isManifold_scalarRegularBand`, `boundary_scalarRegularBand` (Geometry/Manifold/RegularValue/Scalar/Sublevel.lean), `SmoothIsotopy.exists_diffeotopy_apply_eq` (Geometry/Manifold/SmoothIsotopy/Extension.lean), `IsMorseOn` (Geometry/Manifold/Morse/Basic.lean). All 58 `TauCeti.*` and `TopPair.*` names of the README occur at the pin. No pinned declaration relates `TauCeti.Manifold.Orientation` to `TauCeti.HomologicalOrientation`, as the docstring says.
- Cross-roadmap citations resolved: none unresolved on main or at the open heads; opened KhovanovHomology 7.1–7.6, GeometricTopology 1.1, 1.2, 1.3, 1.3.1, 1.5, 1.7, 2.1, 3.3, 4.1, 4.3, 6.1 and CharacteristicClasses `exists_isSmoothEmbedding_mapFundamentalClass_eq` on main; the three consumers cite sections that exist here.
- Automatic checks: `depcheck: 50 roadmaps, 247 edges, 0 problem(s)`. `lake env lean` on `Suggested.lean` exits 0 with five `sorry` warnings and nothing else. No change outside the folder.
- One-tactic probe (`rfl`, `simp`, `infer_instance`, `exact?`) on a scratch copy: none of the five theorems closes. `#check @` of the nine declarations compared with the README: they agree except for the missing hypotheses on `Y` (R02); the scratch statement with `[IsManifold J ∞ Y] [T2Space Y] [SecondCountableTopology Y]` added elaborates.
- Overlap check: read KnottedSurfaceMovies, FourDimensionalTorusSurgery, SkeinLasagnaModules (open), GeometricTopology, KhovanovHomology, TangentialBordism (main); closed representability is owned by CharacteristicClasses C2.4a and cited; nothing else shared.
- Source independence: 1 passage compared with 1 source (Gompf–Stipsicz, Proposition 1.2.3 and its proof against 6.1), none shared; largest share Hirsch 1976, 9 of 12 locators; Hirsch's text and contents not readable, so wording and arrangement were not tested against it. The layer order is the one the dependency lines of "How to read the build" force.
- Research link: the README's targets are prerequisites of the SkeinLasagnaModules, FourDimensionalTorusSurgery and KnottedSurfaceMovies roadmaps; it cites Massey 1969 (Whitney's conjecture on normal Euler numbers) and Gompf–Stipsicz 1999, Proposition 1.2.3. Rests on the README and the Gompf–Stipsicz preview.

## Not verifiable

- Hirsch, *Differential Topology* (1976), all nine locators (Chapter 1 §4; Chapter 4 §6, Theorems 5.3, 6.3, 6.5; Chapter 6 Theorem 1.2; Chapter 8 Theorem 1.3 and §2): recorded as paywalled and cited by locator alone; no text to check the theorem numbers against.
- Rolfsen, *Knots and Links*: no legal copy found.
- Massey, *Proof of a conjecture of Whitney*, §2, Theorem: the article's host is not one the sources service reads; only the value `±2` was confirmed, through a restatement.

Automatic checks set aside as false positives: the rule against `letI` in a theorem's signature flags the Morse-position statement, where the band's charted-space structure depends on the hypotheses `hn`, `h₀`, `h₁` and so cannot be an instance binder; an instance binder there would quantify over arbitrary structures and change the statement.

## Source issues

- none

## For the human reviewers

- Not tested: Hirsch 1976 carries 9 of the README's 12 source locators (README References) and could not be read, nor its contents page; wording and arrangement were not compared with it.
