<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/34959#issuecomment-7731931681 -->
Red team round 2 pass a (claude) of a1fc57b

Verdict: accepted

**Source independence:** 9 passages compared with 4 sources (2.2 and 2.3 with Hut09 §§2.6–2.7; 2.3 and 3.2 with Hut02 Definitions 2.2–2.4 and Proposition 3.1; 7.1 with CGH0 §4.1; 5.2 with HutLN §3.8; the new text of 2.3 and 3.2 has no source counterpart), none shared beyond what a definition forces; largest share Hut09, 67 of 259 source mentions; contents compared with Hut09: independent (its §§2.1–2.8, 4.1–4.5 appear as 1.1, 1.2, 2.1, 1.3, 3.1, 2.2, 3.2, 3.3, 1.5, 3.4, 4.1, reordered over four layers; Layers 5–8 rest on other sources).

**Research link:** Per the README's summary and consumers and the sources read: the vocabulary of Colin–Ghiggini–Honda's equivalence of Heegaard Floer homology and ECH (CGH1–CGH3, 2012), of Cristofaro-Gardiner–Humilière–Seyfaddini's proof of the simplicity conjecture (CGHS, 2020), of Hutchings's ECH capacities (HutLN, 2013) and of Lee–Taubes's PFH (LT12, 2009).

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

Accepted; one small correction and three format notes, none blocking. Every line of
`packages/EmbeddedContactHomologyDictionary/README.md`, of `Suggested.lean` and of the supplier
addition `additions/neat-surface-intersection-numbers.md` was read. The round-1 remarks are all
repaired at this head (table below) and no repair introduced an error. No finding (P1, P2) was
found in the second full pass, so the numbering S01, … is empty.

## Round 1 remarks at this head

| round-1 remark | state | witness at this head |
| --- | --- | --- |
| pass a, F01 (P2): 2.3, 3.1, 3.2 use surfaces in `[−1, 1] × Y` with no owner cited | repaired | 2.3: "The product `[a, b] × Y` carries the smooth structure of SurfacesInFourManifolds §1.1 … The part `S_ε` … is a compact oriented neat surface (SurfacesInFourManifolds §1.2)", existence routed through its §6.1; 3.1: "the projection of an admissible representative of `Z` (2.3)"; 3.2: "`#(Ṡ ∩ Ṡ′)` is the intersection number of SurfacesInFourManifolds §5.4 of the neat surfaces `S_ε` and `S′_ε`" and "`c₁(N, τ)` is the relative normal Euler number of `S_ε` for that boundary section (SurfacesInFourManifolds §3.2 …)". The one statement no roadmap had (two neat surfaces with disjoint boundaries) is the supplier addition §5.4. `*Needs:*` of 2.3, 3.1, 3.2, the Dependencies of Layers 2 and 3, the Scope list and the contracts name the sections. Each cited section was opened (citation table). |
| pass a, C01: `ds ∧ λ + ω` presented as the symplectic form | repaired | Conventions: "carries the nondegenerate 2-form `ds ∧ λ + ω`, used here only pointwise … Since `d(ds ∧ λ + ω) = −ds ∧ dλ`, it is closed exactly when `dλ = 0`". Recomputed: `d(ds ∧ λ) = −ds ∧ dλ`, `dω = 0`. |
| pass a, C02 and pass b, C02: the simplicity conjecture located at CGHS 1.10–1.11 | repaired | Downstream consumers: "This is CGHS, Theorem 1.2, proved through the properties of PFH spectral invariants in its Theorems 1.10–1.11" (CGHS line 99). |
| pass a, C03: the two reasons of the bijection of 1.4 exchanged | repaired | 1.4: "It maps onto, because two fundamental cycles of a parametrized circle have the same class in `H₁(S¹)` …; it is one to one because `H₂(|α| ∪ |β|) = 0`." |
| pass a, C04: finiteness cited for all orbits from the primitive-orbit lemma | repaired | 1.2: "there are finitely many embedded orbits of action at most `L` (`…finite_setOf_closedOrbit_isPrimitive_and_period_le`), and so finitely many orbits of action at most `L`, iterates included"; the lemma at the pin assumes `CompactSpace M` and nondegeneracy of every closed orbit of period at most `T`, as the bullet now does. |
| pass a, N01: orientation of `[−1, 1] × Y` not stated | repaired | 2.3: "oriented by `ds` followed by the orientation of `Y` … the interval-first orientation of that roadmap's Conventions"; 3.2 Check: "`Q_τ(γ₁γ₂) = 0 + 0 + 2 · 1`. Orienting … with `Y` first, which differs by `(−1)³`, would give `−2`". Agrees with SurfacesInFourManifolds, Convention 5. |
| pass a, N02: flux depends only on `[ζ]` | repaired | 7.2: "replacing `ζ` by `ζ + ∂D` changes the integral by `∫_D (ω − h*ω)`, which is `0` because `h` preserves the area form". |
| pass a, N03: Hut02's presentation of the mapping torus | repaired | Conventions: "Hut02 (1) writes `Σ × ℝ / (x, t + 1) ∼ (φ(x), t)`; both are the same identification" (Hut02 line 25); `(x, 1) ∼ (φ x, 0)` is `[1, x] = [0, φ x]`. |
| pass b, C01: index inequality without "simple" | repaired | 4.1: "For simple `C`, the index inequality `ind(C) ≤ I(C) − 2δ(C)`" (Hut09 line 1091). |
| pass b, C03: the route of 1.1 used a finite-dimensional lemma | repaired | 1.1 route now goes through `characteristicVectorField_def`, `Module.Dual.reebVector_spec_of_exists` and `Module.Dual.isContact_iff_of_isRefl`; at the pin none of the three stands under `[FiniteDimensional …]` (`TauCeti/LinearAlgebra/BilinearForm/Contact.lean`, `TauCeti/Geometry/Contact/StableHamiltonian.lean`). See N01 for one word of the new route. |
| pass b, N01: `IsNondegenerateUpToPeriod` without its model | repaired | 1.2: "`TauCeti.IsNondegenerateUpToPeriod I φ d`". |

## C01 — The Conley–Zehnder values of 7.1 for the perturbed orbits hold only below the action bound of the perturbation

In 7.1 (lines 1249–1253) the values "`CZ(e^k) = 1` on positive tori and `−1` on negative tori"
are given for "the perturbed orbits `e` and `h`" with no restriction on `k`. For a fixed
nondegenerate perturbation `e` is elliptic with a small irrational angle `θ`, and the README's own
2.1 gives `CZ(e^k) = 2⌊kθ⌋ + 1`, which leaves `±1` once `k|θ| > 1`; a reader who combines 7.1 with
2.1 gets two different indices for a high iterate. The two locators cited say two different
things: CGH0, Proposition 4.1.2(3) gives these values for the multiples of action less than `L`,
the perturbation depending on `L` (CGH0 lines 676–685), and CGH0, Definition 4.3.1 adopts them
for all `k` as a convention of the Morse–Bott index (CGH0 lines 754–760). Say both: "for every
`L` the perturbation can be chosen so that the iterates of `e` and `h` of action below `L` have
these indices (Proposition 4.1.2(3)); the Morse–Bott ECH index uses them for all `k` as a
convention (Definition 4.3.1)".

## N01 — In the route of 1.1, the Reeb vector is given the property `ι σ_v = 0`, and the lemma cited gives less

Line 191: `Module.Dual.reebVector_spec_of_exists` concludes `dt(R) = 1` and `σ_v(R, w) = 0` for
`w ∈ Ker dt`, not `ι_R σ_v = 0`. The next sentence uses exactly the weaker property, so the
argument stands; "also has these two properties" would read "takes the value `1` under `dt` and is
`σ_v`-orthogonal to `Ker dt`".

## N02 — In the addition §5.4, the pointer "(3.3)" after the classes in `H₂(W, ∂F; ℤ)` leads to the class in `H₂(W, ∂W; ℤ)`

SurfacesInFourManifolds 3.3 defines the relative class of a neat surface in `H₂(W, ∂W; ℤ)`; the
invariance of §5.4 needs the finer group (in `D⁴`, `H₂(D⁴, S³) = 0` while `D · D′ = n`, the
unit's own Check). A clause such as "the image of `[F, ∂F]` under `f_*`, as in 6.1" in place of
"(3.3)" would say which class is meant.

## N03 — §5.4 is a statement about surfaces in four-manifolds placed in a layer its roadmap calls dimension-free

Convention 3 of SurfacesInFourManifolds and the opening of its 5.1 say Layer 5 holds for all
`k ≤ n` except the invariants of 5.3. The unit says "four-manifold" throughout, so nothing is
false; "(`k = 1`, `n = 3`)" in its first sentence would match the supplier's way of marking this.
At the port, the supplier's Layer 5 Dependencies (which names neither CharacteristicClasses nor
AlgebraicTopology 6.4) and its Downstream consumers take one line each for this unit.

## Cross-roadmap citations

All suppliers are on main. Sections changed by the repair come first.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.3 | SurfacesInFourManifolds §1.1 | yes | yes | products `Y × [a, b]` as regular bands, product collar, stacking; Convention 5: interval first, `∂ = −Y × {a} ⊔ Y × {b}` |
| 2.3 | SurfacesInFourManifolds §1.2 | yes | yes | `IsNeatEmbedding`: smooth embedding with `f⁻¹(∂W) = ∂S`, transverse to the boundary |
| 2.3 | SurfacesInFourManifolds §6.1 | yes | yes | Representability: every class of `H₂(W, L; ℤ)` with boundary `[L]` is the class of a surface bounded by `L`, for compact oriented `W`; `[−1 + ε, 1 − ε] × Y` with `Y` closed is such a `W` |
| 3.1 | CharacteristicClasses §2.2 (C2.2), §2.3 (C2.3) | yes | yes | Euler classes; transverse sections and signed zero counts; the surface now comes from 2.3 |
| 3.2 | SurfacesInFourManifolds §§3.1–3.2 | yes | yes | relative normal Euler number of a collared neat surface for a nowhere-zero boundary section, changing by `d` under a degree-`d` change of the section |
| 3.2 | SurfacesInFourManifolds §3.3 | yes | yes | Check "Hopf discs": the discs `{z₂ = 0}`, `{z₁ = 0}` meet with sign `+1` |
| 3.2 | SurfacesInFourManifolds §4.1 | yes | yes | push-off along a transverse section meets the surface at the zeros, with the zero signs |
| 3.2 | SurfacesInFourManifolds §5.4 | supplier addition of this package | yes | symmetry, dependence on the classes in `H₂(W, ∂F)`, `H₂(W, ∂G)`, invariance under a boundary-moving isotopy with disjoint boundaries |
| 3.2 | SurfacesInFourManifolds §6.3 | yes | yes | gluing pairs along boundary components; relative normal Euler numbers add |
| 3.2 | AlgebraicTopology §6.4 | yes | yes | Poincaré–Lefschetz duality, for `A · Γ` |
| addition §5.4 | SurfacesInFourManifolds §§1.1, 1.3, 2.2, 3.3, 5.1, 5.2 | yes | yes | collared neat embeddings exist by an isotopy fixed on the boundary (1.3); neat tubes (2.2); Thom-class route of 3.3; boundary-moving neat isotopy (5.1) and its extension to a diffeotopy that is a product on the collar (5.2, "Moving boundary") |
| addition §5.4 | CharacteristicClasses 2.4 | yes | yes | embedding Gysin map: Thom class extended through a tube |
| addition §5.4 | AlgebraicTopology 6.4 | yes | yes | the compact-triad form is among the forms 6.4 lists; the supplier's own 6.1 uses it the same way |
| Conventions, 1.1, 1.5 | ContactGeometry Layer 2, §4.1 | yes | yes | unchanged since round 1 |
| Conventions, 1.2 | SurfaceBundlesAndMappingClassGroupsOfSpheres §5.3 | yes | yes | unchanged |
| Conventions, 1.4, 5.3, 7.2 | DifferentialGeometry §§8.3–8.4 | yes (bold units) | yes | unchanged |
| 1.4, 5.3, 7.2 | AlgebraicTopology §2.1, §5.2, §6.4 | yes | yes | unchanged |
| 2.2 | GeometricTopology Conventions, §4.2 | yes | yes | unchanged |
| 1.5, 4.1 | HeegaardFloer §4.1, §4.6b, §4.6e | yes | yes | unchanged |
| 4.1, 5.1, 5.2, 6.1 | SymplecticFieldTheory §1.2, §1.3 | yes | yes | §1.3: end Stokes formula, positivity, exclusion of nonconstant closed components in the exact case |
| 5.3 | MorseNovikov §1.1 | yes | yes | unchanged |

The dependency check prints `depcheck: 30 roadmaps, 120 edges, 0 problem(s)`: no UPWARD, CYCLE
or `moved:` line. The package states no gap; its one planned supplier statement is the addition.

Ownership against open work: the roadmaps on main, the 32 open heads and the board packages were
searched for embedded contact homology, periodic Floer homology, the ECH index, orbit sets, stable
Hamiltonian structures and intersection numbers of neat surfaces. No other roadmap states them;
the pinned Tau Ceti has none of the README's targets (its stable Hamiltonian files stop at the
unoriented structure, the linearized return map and the energy density, which the README cites).

## The supplier addition

`additions.json` records one unit: SurfacesInFourManifolds, "Layer 5: isotopy", id `5.4`. On main
the layer's last unit is `### 5.3 Invariance`; no `5.4` occurs in the supplier's README, so the id
is the next free one, and the unit has the form of 5.3 (a `###` heading, `Prove:`, bold bullets,
`**Checks.**`, a `*Needs:*` line written as the supplier writes it). It carries no source line, no
record line and no gap. The supplier's `Suggested.lean` has no declaration for intersection
numbers, so no Lean file is owed.

The statement is the supplier's own generality (any compact oriented four-manifold), and it is not
on main: 3.3 has closed–closed, neat–closed, and neat–neat only in `D⁴`. Its truth and route were
checked: with `N` a closed tubular neighbourhood of `∂F` in `∂W` missing `∂G`, the Thom class of
`ν_F` lies in `H²(W, ∂W ∖ int N)`, dual to the image of `[F]` in `H₂(W, N) ≅ H₂(W, ∂F)`, and is
evaluated on the image of `[G]` under `H₂(W, ∂G) → H₂(W, ∂W ∖ int N)`; so `F · G` depends only on
the two classes. For the second bullet, the diffeotopy of 5.2 is the collar spread of an isotopy
of `∂W` supported near the trace of `∂F_t` composed with one that is the identity near `∂W`, hence
the identity near `∂G`; `F₁ · G = F₀ · Φ₁⁻¹(G)` and `Φ_t⁻¹(G)` keeps the class of `G` in
`H₂(W, ∂G)`. It sits in Layer 5 because the second bullet needs 5.1–5.2.

## The adversarial pass

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Lean `isStableHamiltonian_timeForm_fiberForm` (Layer 1; binders `E`, `H`, `I`, `M`, `IsManifold I ∞ M`, `T2Space`, `LocallyCompactSpace`, `φ`, `σ`, `hσ`, `hsymp`) | `M` a point; `M` empty; `σ = fσ₀` degenerate at one point | point: `Y_φ` a circle, `σ_v = 0`, `Ker dt = 0`, `R = T`; empty: vacuous; degenerate `σ`: excluded by `hsymp`, and the README Check shows the conclusion fails | true as typed; elaborated type equals README 1.1 | none |
| 1.1 route, `R = T` | `v = R − T` | `dt(v) = 0`, `σ_v(v, w) = 0` on `Ker dt`; for `u = cT + w`, `σ_v(v, u) = 0`, so `v ∈ Ker σ_v = ℝT`, and `dt(v) = 0` gives `v = 0` | holds with no finite dimension | N01 |
| addition §5.4, invariance | `D⁴`, `U`, push-off `U′`, `lk = n` | `D · D′ = n`; `H₂(D⁴, U′) ≅ ℤ`, one class with boundary `[U′]`; in `H₂(D⁴, S³) = 0` the classes would not determine `n` | statement needs `H₂(W, ∂F)`, as written | N02 |
| addition §5.4, moving boundary | one crossing of `U′` through `U` | `n ↦ n ± 1` | disjointness hypothesis needed, present | none |
| addition §5.4 Check, product orientation | `S³ × [r, 1]`, positive Hopf link | interval first is the orientation of the shell of `D⁴` (radial vector, then `S³` outward-normal-first): `+1`; `S³` first: `(−1)³`, `−1` | agrees with Convention 5 and with README 3.2 | none |
| 3.2 Check, `Q_τ(γ₁γ₂)` on `∂E(a, b)` | Hopf discs | `0 + 0 + 2 · 1 = 2 = 2m₁m₂` | agrees | none |
| 3.2 representative formula `c₁(N, τ) = w_τ(S) + Q_τ(Z)` | push-off of `S` along a section `τ`-constant on the ends | zeros `= #(S ∩ S′) = Q_τ + ℓ_τ(S, S′)`; blackboard push-off of a braid links it `w_τ` times, so `ℓ_τ(S, S′) = w_τ(S)`; plane at `γ₁`: `0 = 0 + 0`; shifted `τ′`: `c₁(N, τ′) = 2 − 1 = 1 = 0 + 1` | agrees with Hut02 (13), (16)–(17) | none |
| 3.2 Check, crossing components | sheets `{(t, u, 0, t c(t))}`, `{(t, 0, u′, 0)}` | `c ≡ 1`: meet only at `t = 0`; `c = t − 1`: also at `(1, 0, 0, 0)`, tangent vectors `(0;1,0,0)`, `(1;0,0,1)`, `(0;0,1,0)`, `(1;0,0,0)` independent; slices at `t = ε` pass on opposite sides of `K′` | count changes by `±1`; hypothesis needed | none |
| torsor convention | `τ′ = ρ⁻¹ ∘ τ` | `τ′ − τ = deg ρ = 1`; `CZ` drops `2k`, writhe drops `m(m − 1)` (Hut09 (2.4), (2.7), a clockwise full twist) | agrees | none |
| independence of `τ`, 3.3 | one unit, positive end, multiplicity `m` | `+m`, `+m²`, `−(m² + m)` | sum `0` | none |
| half twist, 2.2 | `θ = π` | over-strand `y = −r` at height `r/2`, direction `(r/4, 1)`; under `(−r/4, 1)`; cross product `r/2`; Jacobians `+1/4` and `−1` | right-handed, writhe `+1` | none |
| ellipsoid index, 3.3 | `∂E(1, √2)` | `2, 4, 6, 8, 10, 12` for `γ₁, γ₂, γ₁², γ₁γ₂, γ₂², γ₁³`; F1.4 sign gives `I(γ₁) = 0` | bijection onto `2ℕ` on these | none |
| fibre value, 3.3 and 5.3 | `S²`, `T²`, genus 2 with `d = 1`, `S¹ × Σ₂` on `S¹ × c` | `2 + 2d`, `2d`, `0`, `0` | agrees | none |
| twisted grading, 3.3 | rotation of `S²`, `ρ = γ₀` off the poles | `CZ = 1, −1`; `c_τ = Q_τ = 0`; `I = 1, −1`; difference `2 = 0 + 0 + 1 − (−1)` | agrees | none |
| closed classes, 3.4 | line in `ℂP²`, exceptional sphere | `3 + 1 = 4`, `1 − 1 = 0` | agrees | none |
| Fredholm index, 4.1 | plane at `γ₁`; change of `τ` at an end of multiplicity `q` | `−1 + 2 + 1 = 2`; `2q(τ − τ′) + 2q(τ′ − τ) = 0` | agrees | none |
| `I` of a union, 4.2 | plane at `γ₁` with `ℝ × γ₂` | `8 − 4 = 4 = 2 + 0 + 2 · 1` | agrees | none |
| 1.5, HS05 variant | `Je₁ = e₂ + εR`, `Je₂ = −e₁ + ε∂_s` | `J² = −1`; form `a² + b² + x² + y² + ε(ax − by)` | agrees | none |
| 1.5, CGH1 tameness | `c = b = 1`, `μ = 1/8` | `μ − b²/4c = −1/8`; `b²/4 + μ = 3/8` | agrees | none |
| 1.1, CGH1 interpolation | `ι_{∂_t} d(f_t dt + β_t)` | `−d_S f_t + ∂_t β_t`; `β − t d_S f`: `−2 d_S f` | agrees; CGH1 prints the other sign (Source issues) | none |
| 1.2 trace identity | `diag(2, ½)`, `diag(−2, −½)`, rotation `2π/5` | `−½`, `9/2`, `1.38` | agrees | none |
| 5.3 reference cycles | shear of `T²`, `f(y₀) = 0`, `f(y₁) = 1` | `φ(0, yᵢ) = (0, yᵢ)`; `[γ₁] − [γ₀] = ±(1, 0)`; `Γ = 2[γ₀] ± (1, 0)` not divisible by `2`; `tr = 2 ∓ ε f′ g″` | agrees | none |
| 5.3 monotone classes | `S²`; `T²` with `d[S¹ × pt]`; genus 2 | `A/(2 + 2d)`; `A/(2d)`; none | agrees | none |
| 6.2 cone | Mathlib cofiber with `F_k = ECC_{k+1}`, `G_k = ECC_{k−1}`; model `Uζ_k = ζ_{k−1}`; base-point map | degree `n`: `ECC_n ⊕ ECC_{n−1}`; homology `𝔽₂(ζ₀, 0)`; `U_{z′}a + ∂Ka = U_z a + K∂a` | agrees | none |
| 7.1 sign | `v = xv₁ + yv₂`; basis change; boundary shear | `ω(v, Pv) = a x² ω(v₁, v₂)`; `a′ = ca/f`; `a = −1/f` | agrees with CGH0 Definition 4.1.1 | none |
| 7.1 indices of `e^k` | `θ` small irrational, `k > 1/|θ|` | `2⌊kθ⌋ + 1 ≠ ±1` | values hold below the action bound only | C01 |
| 7.2 perturbed structure and flux | `R′ = R₀ + λX`; translation of `T²` | `λ² df(X) α₀ = 0`; `det(w, v)` mod `1` | agrees | none |
| 8.1 spectrum | `∂E(1, √2)` | `c₀, …, c₆ = 0, 1, √2, 2, 1 + √2, 2√2, 3`; `c_k < ∞` iff `c(ξ) ∈ im U^k` through the direct limit over `L` | agrees | none |
| 8.2 action | `Z ↦ Z + [S²]`; contact case | action `+A`, grading `+4`; `∫_Z dλ = A(α) − A(ρ)` | agrees | none |

Headline theorems and `Suggested.lean`. The README has four headlines. Mapping tori are stable
Hamiltonian is stated; the pinned Tau Ceti has no declaration combining `timeForm`, `fiberForm` and
`IsStableHamiltonian`, and the route passes through several pinned lemmas, so it is neither
duplicated nor padding. The ECH index, the ellipsoid and monotonicity are named in the module
docstring with what the pins lack; the declarations the docstring names
(`TauCeti.cylinderClutchingNumber`, `TauCeti.OrientedPDCode.writhe`,
`TauCeti.HomologicalOrientation.bijective_singularCapLinearMap_intFundamentalClass`,
`TauCeti.SmoothMappingTorus.evalFundamentalClass_mk_eulerClass_verticalOrientation`) exist at the
pin, and I found no carrier for the relative Chern number, braids with writhe, or `Q_τ`. The file
has no `set_option`, no `lemma`, no sorry'd data; its one name is the one backticked name of this
roadmap in the README. The recorded elaborated type was compared with README 1.1: nothing changed
since round 1 and no binder is lost.

## Verified sound

- Declarations read: 1 of 1. Targets read: the 23 sections 1.1–8.2, the Conventions, Downstream
  consumers, Scope and the contracts, every line; the addition unit, every line.
- Earlier remarks verified: 11 of 11 repaired.
- Library names: the names new in this round's text (`characteristicVectorField_def`,
  `Module.Dual.reebVector_spec_of_exists`, `Module.Dual.isContact_iff_of_isRefl`,
  `eq_characteristicVectorField_iff`, `isStableHamiltonian_of_isClosed`,
  `finite_setOf_closedOrbit_isPrimitive_and_period_le`, `IsNondegenerateUpToPeriod`,
  `finite_setOf_range_closedOrbit`) and 30 further names were opened at the pin in the files the
  contracts give; no backticked name of the README is missing at the pins.
- Checks tested: the 86 Check bullets of the README and the 2 of the addition; those with a
  computable value were recomputed (29 rows above). None is false or vacuous; the two of the
  addition are negative controls that can fail.
- Sibling citations checked: 22 rows above, 10 roadmaps, all on main.
- Locators opened this round, 34: Hut09 (2.1)–(2.13), Definitions 2.8–2.12, 2.14, 2.15,
  Theorem 4.15, contents §§2.1–2.8 and 4.1–4.5; Hut02 (1), (7), (11), Definitions 2.2–2.4,
  Lemma 2.5, §3.1, Proposition 3.1 with (13), (16), (17); HutLN §3.8 with (3.15); CGHS Theorem 1.2,
  Example 3.1; CGH0 §4.1 with (P1)–(P4), Definition 4.1.1, Proposition 4.1.2, Definition 4.3.1,
  Remark 4.3.2; CGH1 §2.2 with (2.2.1), §3.1 with (3.1.1). The other locators were verified by the
  two passes of round 1 and their sentences are unchanged.
- Policy: no pull-request number, process narrative, machine path, extraction line number,
  `gap:` token or "must provide" in the README, the Lean file or the addition; the pull request
  changes only the package folder.

Source independence: 9 passages compared with 4 sources (2.2 and 2.3 with Hut09 §§2.6–2.7; 2.3 and 3.2 with Hut02 Definitions 2.2–2.4 and Proposition 3.1; 7.1 with CGH0 §4.1; 5.2 with HutLN §3.8; the new text of 2.3 and 3.2 has no source counterpart), none shared beyond what a definition forces; largest share Hut09, 67 of 259 source mentions; contents compared with Hut09: independent (its §§2.1–2.8, 4.1–4.5 appear as 1.1, 1.2, 2.1, 1.3, 3.1, 2.2, 3.2, 3.3, 1.5, 3.4, 4.1, reordered over four layers; Layers 5–8 rest on other sources).

Research link: Per the README's summary and consumers and the sources read: the vocabulary of Colin–Ghiggini–Honda's equivalence of Heegaard Floer homology and ECH (CGH1–CGH3, 2012), of Cristofaro-Gardiner–Humilière–Seyfaddini's proof of the simplicity conjecture (CGHS, 2020), of Hutchings's ECH capacities (HutLN, 2013) and of Lee–Taubes's PFH (LT12, 2009).

## Not verifiable

- Whether `Suggested.lean` and the supplier with the addition elaborate at the pins: no Lean was
  run in this pass; the comparison used the recorded elaborated type.
- The locators not reopened this round (HS05, HS06, HT07, LT12, CGH2, CGH3, and those of Hut09,
  HutLN, CGHS, CGH0, CGH1 outside the list above): their sentences are unchanged since round 1,
  where both passes opened them.
- Whether the published versions of CGH0–CGH3 keep the arXiv numbering (the README says they may
  not).

## Source issues

- **Misprint** in HutLN at §3.8, definition of `K_η`, printed page 46: the source says the count is over pairs of an index-one current and a point of `Y`; it should be a point of the path `η`; affects nothing.
- **Misprint** in Hut09 at §2.8, after Definition 2.14, printed page 13: the source says the second class `Z′` lies in `H₁(Y, α, β)`; it should be `H₂(Y, α, β)`; affects nothing.
- **Error** in Hut02 at §2.1 with (7) and §3.1 with (11), printed pages 10 and 13: the source says trivialization changes enter as `τ − τ′` under the convention Hut09 (2.1) also states; it should be `τ′ − τ`; affects a stated result; corrected in print at Hut09, footnote 5.
- **Misprint** in CGH1 at §3.1, before (3.1.1), printed page 16: the source says the `t`-derivative of `β_t` equals minus the fibre differential of `f_t`; it should be plus, from the displayed formula for `dα`; affects nothing.
- **Misprint** in CGH0 at Remark 4.3.2, printed page 18: the source says the nondegenerate perturbations are taken in the limit `ε → 1`; it should be `ε → 0`, by (P4) of its §4.1; affects nothing.
- **Misprint** in CGHS at Example 3.1, printed page 22: the source says the symplectization of the contact manifold `Y` is `ℝ × Y_φ`; it should be `ℝ × Y`; affects nothing.

## For the human reviewers

- Scope: `Suggested.lean` states one theorem (README 1.1); the ECH index, ellipsoid and monotonicity headlines are declared not statable at the pins in its module docstring. All twelve sources are published articles read on arXiv.
- Licence: none; `sources.toml` records all twelve sources as open-repository, certified.
- Not tested: none; Hut09, the source with the largest share, was read for §§2 and 4.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "a1fc57bedab0fd19d5d06238e36c3d38c935f500", "job": "RT-EmbeddedContactHomologyDictionary~2a", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
