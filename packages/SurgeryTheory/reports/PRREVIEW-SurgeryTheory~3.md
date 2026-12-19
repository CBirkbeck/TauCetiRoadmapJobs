# Review of SurgeryTheory (pull request #7227 at 7826c00)
**Verdict:** needs changes

**Summary.** Changes are needed for two findings; the four findings of the previous review are repaired. First, §3.4 takes `π₄^s = π₅^s = 0` and `π₆^s = ℤ/2` from a Check of StringOrientation §2.3, which no target there proves, so the computation of `π₄(G/PL)` and `π₅(G/PL)`, and with it §§11.1–11.2, rests on an input nobody citable owns. Second, the route of §3.2 that makes `G/PL` a loop space one-point compactifies germs of PL homeomorphisms, which is not defined. There are three small corrections and one format note, none blocking. Two matters are left to a human: how this roadmap should relate to HomotopySpheres, and the fact that Wall's book could not be read.

## R01 (P2) — §3.4 takes the fourth, fifth and sixth stable stems from a Check of StringOrientation §2.3, and no citable target proves them

An implementer of §3.4 needs `π₄^s = 0` to get `π₄(G/O) ≅ 24ℤ`, and `π₅^s = 0` to get `π₅(G/O) = 0`, hence `π₅(G/PL) = 0`. §11.1 ("For `i ≤ 5`, §3.4 gives the groups") and the 5-connectedness of §11.2 rest on these. §3.4 (lines 521–523) cites them as "StringOrientation §2.3, the last three in its Checks", and the supplier contract (lines 1683–1684) says "its Checks record" them.

I read StringOrientation §2.3 on main. Its targets are `π_i MString ≅ π_i S` for `i ≤ 6`, `π₃S ≅ ℤ/24` with J onto and kernel `24ℤ`, and `π_(n+3)(Sⁿ) ≅ ℤ/24` for `n ≥ 5`. The values `π₄ = π₅ = 0` and `π₆ = ℤ/2` occur only in one Check, as a test "on both sides of the unit"; a Check is not a target, and nobody implementing StringOrientation proves it. On main the three stems are proved only in HomotopySpheres §§9.2–9.3, which this head no longer cites. ArithmeticKTheory §7.5 proves only `π₄(S) ⊗ ℤ[1/2] = 0` and says the 2-primary part is outside it.

The smallest repair: make the three values a target with a source locator. Either state them in this roadmap, in §3.4 or in a new section at the end of Layer 3 (only `π₄^s = π₅^s = 0` are used later; `π₆^s` enters only `π₆(G/O)`), or add them as a new section of the roadmap that proves the first two stems, StableHomotopyKTheory (its §7.1), and cite that section. Then change the *Needs:* line of §3.4 and the StringOrientation contract accordingly.

## R02 (P2) — The route of §3.2 for "`G/PL` is a loop space" one-point compactifies germs, which have no compactification

§2.1 defines `PL(n)` as "the simplicial group of germs at 0 of PL homeomorphisms of `(ℝⁿ, 0)`". §3.2 (lines 428–431) then takes `|PL_n|`, "the realization of the simplicial group `PL(n)` of §2.1", and says "One-point compactification `|PL_n| → F(n)` sends product to smash product strictly". A germ at the zero section has no value near infinity, so it does not act on `(ℝⁿ)⁺`. (A 0-simplex has a canonical conical representative, since a PL map is conical near a point, but a k-simplex, a germ along `Δᵏ × 0` of a PL homeomorphism of `Δᵏ × ℝⁿ` over `Δᵏ`, is not fibrewise conical and has no canonical extension.) The strict monoidal functor on which the whole route rests is therefore not defined, and the route is the README's own ("not taken from Wall or Boardman–Vogt").

The smallest repair: run the route with the simplicial group of PL homeomorphisms of `ℝⁿ` fixing the origin (k-simplices: PL homeomorphisms of `Δᵏ × ℝⁿ` over `Δᵏ` preserving the zero section), whose one-point compactification is defined and strictly multiplicative, and add one sentence that restriction to germs induces an equivalence of classifying spaces with `BPL(n)` of §2.1, by the Kuiper–Lashof theorem stated there.

## C01 — In §7.4 the map called "left multiplication by g" is right multiplication under the README's conventions

Lines 862–863 and 874. With left modules of row vectors and matrices acting by `x ↦ xA` (Conventions), the class `[g]^r` is that of the scalar matrix `gI`, which acts by `x ↦ xg`. Left multiplication by g is not `ℤ[π]`-linear on a left module when π is not abelian (on `ℤ[S₃]`, `g(hx) ≠ h(gx)` for `g = (12)`, `h = (123)`). By §7.2's definition `A = gI` is an isometry from `gψḡ` to ψ, not from ψ to `gψḡ`. The conclusion is unaffected: `[gψḡ] = [ψ]` and `gψḡ = w(g) gψg⁻¹`. Would read "the scalar matrix `gI`, acting by `x ↦ xg`", in both places.

## C02 — `metadata.toml` lacks the line `core = true`

The file holds only `topic = "math.GT"`. The repository README asks a roadmap in topology to carry `core = true` after its topic, and GeometricTopology, CerfTheory and FourManifolds on main carry it. Without the key, workers that choose core roadmaps pass this one over.

## C03 — §1.5 still gives no source locator for the Alexander trick or for the PL Poincaré conjecture

The previous review asked for one. This head writes out a route for the Alexander trick (lines 230–234), which I checked: at `|x| = t`, `t·h(x/t) = x` because h fixes `∂D^m`, and at `t = 1` the map is h. But the section, alone in Layer 1, still cites no source. Would add the locators its statements rest on.

## N01 — Two layer-level Dependencies paragraphs cite whole layers of WhiteheadTorsionAndSCobordism where the sections cite parts

"WhiteheadTorsionAndSCobordism Layers 1, 2, 3 and 5" (line 255) and "Layers 2 and 3" (line 636), while the *Needs:* lines use §§1.1–1.3, 2.1–2.2, 3.1–3.3 and 5.1–5.5 only. Would list those sections.

## Questions for the author

- §1.4, second Check (line 223): does Wall, p. 236, say that the s-cobordism theorem fails for s-cobordisms of `T³` and of `T⁴`, or of `T³` or `T⁴`? Siebenmann's argument, as I remember it, shows failure in one of the two dimensions without saying which. I could not read Wall's book.

## Verified sound

| statement | instances tried | values computed (README side / check) | result | change |
|---|---|---|---|---|
| §1.1 general position | `p = q = 1, m = 2` in `T²`; `2p < m` | bound `p + q − m = 0`, intersection number 1; singular set dimension `2p − m < 0` | holds; local flatness cited to GeometricTopology §2.1, read | none |
| §1.2 regular neighbourhoods | circle in 3-manifold; Mazur manifold; a point | solid torus or Klein bottle by `w₁`; contractible, `π₁(∂) ≠ 1`, not a ball; ball | holds | none |
| §1.4 PL s-cobordism | product; `π = ℤ^r`; `dim W = 6` | `τ = 0`; `Wh(ℤ^r) = 0` gives the h-cobordism theorem; bound `dim W ≥ 6` stated | holds; `T³`/`T⁴` Check not verifiable | question |
| §1.5 Alexander trick, PL Poincaré | `|x| = t`; `t = 1`; `m = 6` | `t·h(x/t) = x`; `h₁ = h`; `S⁶` minus two balls: simply connected h-cobordism, `Wh(1) = 0` | holds; no locator | C03 |
| §2.3 PL transversality | constant map; `S¹ → S¹` of degree d | empty preimage; at least `|d|` points, signed count d | holds | none |
| §2.5 immersions, kink | `S¹ ⊂ ℝ²`; q even; q odd | index `1 > m − 2 = 0`, turning number ℤ against `π₁(O) = ℤ/2`; `±2`; `e = −e` so `χ_N = 0` | holds (previous R01 repaired) | none |
| §3.2 loop-space route | germ of a homeomorphism of `Δ¹ × ℝⁿ` | no value at infinity; only 0-simplices have a conical representative | map undefined | R02 |
| §3.4 `π_i(G/O)`, `i ≤ 6` | exact sequence with `π_i(O) = ℤ/2, ℤ/2, 0, ℤ, 0, 0, 0` | 0, ℤ/2, 0, `24ℤ`, 0, ℤ/2, given `π₄^s = π₅^s = 0`, `π₆^s = ℤ/2` | values right; stems unowned | R01 |
| §5.3 compatibilities | `X = Sᵐ`, Y a point; pinch; covering | `[S⁰, G/CAT]_* = 0`; addition on `π_m`; `p*ν_X = ν_X̃` | holds | none |
| §7.1 twisted involution | `π = ℤ`, `w(t) = −1`; products | `star t = −t⁻¹`, `star(−t⁻¹) = −w(t⁻¹)t = t`; `w(gh)(gh)⁻¹ = w(h)h⁻¹·w(g)g⁻¹` | holds; Lean instance has no `sorry` (previous R04 repaired) | none |
| §7.4 conjugation | `A = gI`; `S₃` | `x ↦ xg` linear, `gψḡ = w(g)gψg⁻¹`; left multiplication not linear | result holds, wording wrong | C01 |
| §7.6 `L_n(ℤ)` (Lean) | `ε = ±1`, `X = h` | even unimodular forms modulo hyperbolics: signature/8; Arf; GeometryOfNumbersAndQuadraticArithmetic §6.8 gives ℤ, 0, ℤ/2, 0 | holds | none |
| §8.1 `μ(xa)` | `a = 2`; `a = −g`; `S₃`, `a = (12) + (123)`; k odd | `C(2,2)χ_N = 2 = μ(2x)`; `q(−g) = w(g)χ_N`, `C(−1,2) = 1`; term `(12)(123) = ḡh`; `χ_N = 0` | holds (previous R02 repaired) | none |
| §8.2 even obstruction | `T² → S²`; `k = 2`; `k ≥ 3` | hyperbolic rank 2, Arf 1; defined, not sufficient; Whitney trick needs `k ≥ 3` | holds | none |
| Headline §8.4 (Wall) | `n = 4, 5`; identity; trivial covering | sufficiency only for `n ≥ 5`; `σ = 0`; `τ = id` | holds | none |
| §8.5 four-dimensional formula | `ℂP² # 8(−ℂP²) → ℂP²`, class `(3, 1, …, 1)` | `9 − 8 = 1`; `p₁(ν_M) = 21 = p₁(f*21H)`; `(−7 − 1)/8 = −1 = −(21 + 3)/24` | holds | none |
| Headline §9.1 realization | `x = 0`; `E₈` on `S⁷`; `m = 5, 6` | `X × I`; boundary a homotopy 7-sphere, PL standard since `7 ≥ 6`; `k ≥ 3` in both parities | holds | none |
| Headline §9.2 π-π | `Dⁿ`, `n ≥ 6`; closed `S⁸` | hypotheses hold; `E₈` map has obstruction 1 | holds | none |
| §10.1 structure sets | `Sⁿ`, `n ≥ 6` | one point by §1.5 | holds | none |
| Headline §10.3 exact sequence | `X = Sⁿ`, `n ≥ 6`; identity covering | `π_(n+1)(G/PL) → L_(n+1)` onto, `π_n → L_n` with trivial kernel; `τ = p* = id` | holds | none |
| §10.4 homomorphism | `π_n`; `ℍP²` | suspension structure; `L₂ = (7p₂ − p₁²)/45` is not additive in `p₁` | holds | none |
| Headline §11.1 `π_i(G/PL)` | `i = 1, …, 8`; generator of `π₄` | 0, ℤ/2, 0, ℤ, 0, ℤ/2, 0, ℤ; `p₁ = −2c₂ = −2` so `c | 2`, `σ₁ = ∓c`, Rokhlin gives c even, image `2ℤ`; rank-3 bundles have `p₁ = −4c₂` | holds given §3.4 | R01 |
| Headline §11.2 Postnikov | `ℂP²`, `S⁴`, `S²` | `H⁵(K(ℤ/2,2); ℤ) = ℤ/4`, primitives 0 and 2 (Kirby–Taylor read); `[ℂP², G/PL] = ℤ`; ℤ; ℤ/2 | holds given `π₅(G/PL) = 0` | R01 |
| Headline §12.1 Shaneson (Lean) | `π = 1`; signs | ℤ, ℤ, ℤ/2, ℤ/2; degree `2k − 1` has sign `(−1)^(k−1) = −ε`, degree `2k` sign ε, as in the Lean | holds | none |
| Headline §12.3 `L_n(ℤ[ℤ^r])` (Lean) | `r = 0`; `r = 1`, `k = 0`; `r = 2`, `n = 0` | ℤ; even: `A = {1}` gives 0 mod 4, ℤ; odd: `A = ∅` gives ℤ; `ℤ ⊕ ℤ/2`; `Int` remainder is nonnegative | holds | none |
| Headline §13.2 `S_PL(Tⁿ × Dᵏ)` | `(n, k) = (5, 0), (3, 2)`, `k ≥ 4`; covering `p_P` | `(ℤ/2)^10`; `(ℤ/2)³`; 0; cokernel only where `|A| + k + 1 = 4`; `(p_P)_*[T^(A′)] = Σ P_(A,A′)[T^A]` | holds | none |
| Headline §13.3 covering theorem (Lean) | `m = 2`, `k = 0`; `k = 3`; `P = diag(2ⁿ, 1, …, 1)` | minors of `2I` of size 3 are `8 ≡ 0`; size-0 minor is 1; kills `x_A` iff `1 ∈ A`; `hstd` fixes the PL structure | holds | none |
| §1.1 (previous R03) | GeometricTopology §2.1 on main | its bullet on the PL criterion by codimension states codimension at least three and the trefoil cone | cited, not restated | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | GeometricTopology §§1.6, 2.1, 11.3 | yes | yes | §2.1 read: PL criterion by codimension |
| 1.2 | GeometricTopology §11.3 | yes | yes | heading resolved |
| 1.3 | WhiteheadTorsionAndSCobordism §§2.1, 5.1, 5.2 | yes, at its open head | yes | headings resolved there |
| 1.3 | CerfTheory §3.2a; AlgebraicTopology §4.3 | yes | yes | headings: ordered handle decompositions; cellular chains with local coefficients |
| 1.4 | WhiteheadTorsionAndSCobordism §§1.1–1.3, 2.1–2.2, 3.1–3.3, 5.3–5.5 | yes, at its open head | yes | all twelve headings present |
| 1.5 | AlgebraicTopology §§1.4, 8.3, 8.5; WhiteheadTorsionAndSCobordism §1.2 | yes | yes | van Kampen, Hurewicz, Whitehead; the trivial group |
| 2.1 | GeometricTopology §§1.6, 11.3; TopologicalKTheory §T1.6a; AlgebraicTopology §§4.7, 8.8 | yes | yes | T1.6a read: stable real Grassmannian classification |
| 2.2 | TangentialBordism §5.1 | yes | yes | normal classifier |
| 2.3 | TangentialBordism §2.1 | yes | yes | relative differential topology |
| 2.4 | TangentialBordism §§5.1–5.5; AlgebraicTopology §6.3; StringOrientation §2.3 (Check only) | yes | yes | §2.3 read: `Ω^fr_n ≅ π_n S` is a target |
| 2.5 | GeometricTopology §1.5; TangentialBordism §2.1 | yes | yes | tubular neighbourhoods |
| 3.1 | TopologicalKTheory §§T1.6a, T7.1 | yes | yes | T7.1 is item 1 of T7; read: `ΩBO ≃ O`, `π_i(O)` |
| 3.1 | GeneralizedCohomology §2.5 | yes | yes | read: `colim_k π_(n+k)(S^k)` |
| 3.1 | StableHomotopyKTheory §7.1 | yes | yes | read: `π₁S = ℤ/2` by η, `π₂S = ℤ/2` by `η²` |
| 3.1 | StringOrientation §2.3 | yes | yes | read: J on `π₃SO` onto with kernel `24ℤ` |
| 3.1 | TangentialBordism §4.3; AlgebraicTopology §§4.8, 8.8 | yes | yes | Thom and Wu classes |
| 3.2 | GeneralizedCohomology §2.8; AlgebraicTopology §§4.4, 4.5, 4.8 | yes | yes | read: Γ-spaces, group completion |
| 3.3 | GeometricTopology §§3.4, 11.3; CerfTheory §5.3; TopologicalKTheory §T1.6a; CharacteristicClasses §3.3; AlgebraicTopology §8.9 | yes | yes | headings resolved |
| 3.4 | TopologicalKTheory §T7.1; StableHomotopyKTheory §7.1 | yes | yes | read |
| 3.4 | StringOrientation §2.3 | yes | no, for `π₄^s`, `π₅^s`, `π₆^s` | only in a Check (R01) |
| 4.1 | AlgebraicTopology §§2.6, 4.3, 6.1–6.4, 8.18; WhiteheadTorsionAndSCobordism §§2.1–2.2, 3.1–3.2 | yes | yes | headings resolved |
| 4.2 | GeometricTopology §11.3; WhiteheadTorsionAndSCobordism §§3.1–3.2; AlgebraicTopology §6.4 | yes | yes | |
| 4.3 | AlgebraicTopology §§6.4, 8.3 | yes | yes | |
| 4.4 | AlgebraicTopology §§8.4, 8.18; WhiteheadTorsionAndSCobordism §2.2 | yes | yes | |
| 5.3 | WhiteheadTorsionAndSCobordism §5.4 | yes | yes | the s-cobordism theorem |
| 6.1 | GeometricTopology §1.3 | yes | yes | gluing and handle attachment |
| 6.2 | AlgebraicTopology §§8.4, 8.18 | yes | yes | |
| 7.1 | WhiteheadTorsionAndSCobordism §§1.1, 5.5 | yes | yes | read: involution of `Wh(π)` in §1.1 and Conventions 3 |
| 7.3 | HermitianKTheoryOfPoincareCategories §4.5a | yes | yes | odd genuine groups and formations |
| 7.4 | GeneralAlgebraicKTheory §10.12a | yes | yes | Laurent invariance of `K₀` |
| 7.5 | HermitianKTheoryOfPoincareCategories §§1.6, 3.1, 4.4, 4.5, 4.5a, 4.6, 4.12 | yes | yes | all seven units present |
| 7.6 | GeometryOfNumbersAndQuadraticArithmetic §6.8 | yes | yes | read: `wallFormGroupSignature`, `wallFormGroupArf`, `wallFormationGroup_eq_zero` |
| 8.5 | IndexTheory §7.2; CharacteristicClasses §3.3; AlgebraicTopology §6.4 | yes | yes | |
| 9.2, 10.1 | WhiteheadTorsionAndSCobordism §5.4 | yes | yes | |
| 10.3 | WhiteheadTorsionAndSCobordism §§2.1–2.2, 3.1 | yes | yes | the transfer formula is this roadmap's own |
| 11.1 | IndexTheory §7.5 | yes | yes | Rokhlin's theorem |
| 11.1 | GeneralizedCohomology §§4.5, 5.0 | yes | yes | read: `p₁(Rξ) = −2c₂(Cξ)`; Hopf line with `⟨c₂, [S⁴]⟩ = +1` |
| 11.1 | TopologicalKTheory §T7.1; CharacteristicClasses §7.5 | yes | yes | read: `p₁(su(F)) = c₁² − 4c₂` |
| 11.2 | AlgebraicTopology §§8.8c, 8.9, 8.20 | yes | yes | |
| 12.1 | WhiteheadTorsionAndSCobordism §1.3; GeneralAlgebraicKTheory §§10.5, 10.12a | yes | yes | |
| 12.1 (prose) | HermitianKTheoryOfPoincareCategories §7.3 | yes | yes | read: splitting natural in `Q^gs → Q^s` |
| 12.2 | WhiteheadTorsionAndSCobordism §3.2 | yes | yes | product formula |
| 12.3 | WhiteheadTorsionAndSCobordism §1.3; GeneralAlgebraicKTheory §10.12a | yes | yes | |
| 13.1 | GeometricTopology §1.6; IndexTheory §7.5; AlgebraicTopology §§4.5, 5.4 | yes | yes | |
| 13.2, 13.3 | AlgebraicTopology §§5.4, 5.3 | yes | yes | torus homology; finite covers and transfer |

Previous findings: R01 (kink parity) repaired in §2.5 and the third Check of §8.1; R02 (`μ(xa)`) repaired, the term is now `w(g) g⁻¹ h`; R03 repaired, §1.1 cites GeometricTopology §2.1; R04 repaired, no definition or instance contains `sorry`. Previous C01, C02, C04–C08 and N01–N04 repaired; C03 partly (above).

Downstream use: the `2ⁿ`-fold covering theorem (§13.3 and `exists_finitePLCover_two_pow_plHomeomorph_torus`; consumed by TopologicalManifolds), 7 clauses: `n ≥ 5` → hypothesis; standard PL torus → §13.1, `hstd` with `TauCeti.IsPLMap`; closed PL manifold M → Mathlib `ChartedSpace`, `CompactSpace`, `T2Space`, `TauCeti.PLGroupoid`; homotopy equivalence → Mathlib `ContinuousMap.HomotopyEquiv`; PL covering of degree `2ⁿ` → Mathlib `IsCoveringMap`, `TauCeti.IsPLMap`; PL homeomorphism → Mathlib `Homeomorph`, `TauCeti.IsPLMap` both ways; homotopy with `p₂ ∘ e` → Mathlib `ContinuousMap.Homotopic`.

Downstream use: the surgery exact sequence for a compact CAT manifold of dimension `n ≥ 5` (§10.3; consumed by TopologicalManifolds), 8 clauses: X and CAT → Conventions, GeometricTopology §1.6; `π₁X` → Mathlib `FundamentalGroup`; `w₁X` → AlgebraicTopology §6.3; `L^s_(n+1)`, `L^s_n` → §§7.1–7.3; `S^s_CAT(X, ∂X)` → §10.1; `[X/∂X, G/CAT]` → §§3.2, 5.3; η and θ → §§5.3, 8.4; the action → §§9.1, 10.3.

Downstream use: `π_i(G/PL) ≅ L_i(ℤ)` for `i ≠ 4` and the factor two in degree four (§11.1; needed by FourManifolds and TopologicalManifolds), 6 clauses: `G/PL` → §3.2; θ on `π_i` → §§5.3, 8.4; `L_i(ℤ)` → §7.6 with GeometryOfNumbersAndQuadraticArithmetic §6.8; surjectivity and injectivity for `i ≥ 6` → §§9.1, 10.3, 1.5; the groups for `i ≤ 5` → §3.4, whose inputs `π₄^s = π₅^s = 0` have no provider (R01); degree four → §8.5, IndexTheory §7.5, GeneralizedCohomology §§4.5, 5.0.

- Source locators checked against the text: 6. Kirby–Taylor §2 (arXiv v1): display (6), Lemma 7, `H⁵(K(ℤ/2,2); ℤ) = ℤ/4` with primitives 0 and 2, the factor two through Rokhlin, the normal map from `ℂP² # 8(−ℂP²)`. Haefliger–Poenaru: the classification theorem (for `dim X > dim V`).
- Library declarations opened at the pins: Tau Ceti `IsPLMap`, `IsPLMapAt` (`TauCeti/Geometry/Manifold/PLGroupoid/Map.lean`), `AlgebraicK1.mk`, `AlgebraicK1.lift`, `AlgebraicK1.ofUnits` (`TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Stable.lean`), `SphereSurgery` (`TauCeti/Topology/Surgery/Basic.lean`).
- Cross-roadmap citations resolved: every cited id in 13 roadmaps, 12 on main and WhiteheadTorsionAndSCobordism at its open head; the text of 16 sections read this round.
- Dependency check output: `depcheck: 52 roadmaps, 186 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: 30 lines, all UNRESOLVED for WhiteheadTorsionAndSCobordism (set aside below); no CYCLE, HELD, NO-NEEDS or UNSECTIONED line.
- Elaboration: `lake env lean` exits 0 with eight `sorry` warnings, one per theorem, and nothing else. The elaborated types of the eight theorems were compared with the README statements; no hypothesis is lost.
- One-tactic probes (`simp`, `infer_instance`, `exact ⟨AddEquiv.refl _⟩`, `rfl`) fail on all eight theorems, so none is padding.
- Nothing changes outside the folder. No process words or pull-request numbers remain in the README or the Lean file.

Overlap check: read TopologicalManifolds (open), WhiteheadTorsionAndSCobordism (open), HomotopySpheres (main), FourManifolds (main), GeometricTopology §2.1 (main) and GeometryOfNumbersAndQuadraticArithmetic §6.8 (main). Shared objects and owners: the microbundle carrier, `BPL`, `BG`, `G/PL` — this roadmap (TopologicalManifolds cites §§2.1, 3.1, 3.2); the Whitehead group and the smooth s-cobordism theorem — WhiteheadTorsionAndSCobordism (cited); the Wall groups of ℤ — GeometryOfNumbersAndQuadraticArithmetic §6.8 (cited); PL local flatness — GeometricTopology §2.1 (cited); the stems in degrees four to six, simply connected surgery and stable J — also stated by HomotopySpheres on main, which this roadmap does not cite (R01 and the human reviewers' section).

Source independence: 5 passages compared with 2 sources (4 with Kirby–Taylor, 1 with Haefliger–Poenaru), none shared beyond standard terms; largest share Wall1999, 68 of about 98 locators; its text and table of contents could not be read, so the contents were compared with the Wall section numbers the README itself cites: independent (Layer 4 ↔ §2 precedes Layer 6 ↔ §1; Layers 1–3, 5, 7 and 11 have no Wall chapter; the order obstruction, realization, exact sequence, computations is forced by the *Needs:* lines of §§9.1, 10.3, 12.3 and 13.1–13.2).

Research link: Layers 11–13 give the classification of PL homotopy tori (Hsiang–Shaneson 1970; Wall 1999, §15A) that Kirby–Siebenmann's handle straightening uses (1977, Essay V); the decorated L-groups, Shaneson's splitting and the five-type of `G/PL` are the inputs of four-dimensional surgery (Kirby–Taylor 2001, §2, read). Rests on the README and on Kirby–Taylor.

Scope: mainstream mathematics — Wall, Surgery on compact manifolds, AMS Math. Surveys Monogr. 69 (1999), and Ranicki, Algebraic and geometric surgery, Oxford (2002), carry the headline targets (venues from their DOI registrations); Kirby–Taylor, Ann. Math. Stud. 149 (2001), read on arXiv; Shaneson's Annals paper not opened; no cited work is the pull request author's.

## Not verifiable

- Wall, *Surgery on compact manifolds* (AMS 1999): the publisher's page refuses access and no legal copy was found. Affected in the sample: 1.4 (p. 236), 2.5 (p. 11), 5.3 (Lemma 10.6, pp. 113–114), 8.2 (Theorem 5.6), 8.4 (Theorem 3.2), 10.1, 10.3 (Theorems 10.5, 10.8), 10.4 (Proposition 10.7), 12.3 (Theorem 13A.8), 13.2 (Lemma 15A.1, Theorem 15A.2, and the misprint the README reports on p. 233); also the attribution of the correction term of §8.1 to a footnote.
- Rourke–Sanderson, *Introduction to piecewise-linear topology* (Springer): paywalled. Affected: 1.1, 1.2, 1.4.
- Williamson (Ann. of Math. 83) and Rourke–Sanderson, *Block bundles I*: not readable from a legal place. Affected: 2.3.
- Hirsch, *Immersions of manifolds*: not attempted beyond the publisher. Affected: 2.5 (the Haefliger–Poenaru half was read).
- Ranicki, *Algebraic and geometric surgery* and *Algebraic L-theory and topological manifolds*: paywalled. Affected: 7.1 (Example 1.4), 8.2 (Theorem 11.74).
- Kervaire, *Le théorème de Barden–Mazur–Stallings*: resolves only to a paywalled page. Affected: 1.4.

Automatic checks set aside as false positives: the section check reports all thirty citations of WhiteheadTorsionAndSCobordism as naming no roadmap, because that roadmap is not on main; it is a new roadmap in an open pull request this one declares it depends on, and every cited section exists at its head. Five definitions were listed as having lost the involution hypothesis; they are matrix helpers that do not use it.

## Source issues

- **Error** in KirbyTaylor2001 at §2, p. 8 (arXiv v1): the source says seven copies of the Hopf bundle pull back to the normal bundle of `ℂP² # 8(−ℂP²)` along the degree-one map of class (3, 1, …, 1); it should be 21 copies, since `p₁(ν_M) = −3·sign M = 21` and the pullback of `kH` has `p₁ = k`; affects nothing.

## For the human reviewers

- HomotopySpheres on main proves the stems in degrees four to six (§§9.2–9.3) and states simply connected surgery and stable J; the review tooling forbids citing it. This head cites none of it and has no owner for those stems (R01). Should it cite, or restate?
- Not tested: Wall's book, which carries 68 of about 98 locators, could not be read legally, so wording and arrangement were not checked against its text.
