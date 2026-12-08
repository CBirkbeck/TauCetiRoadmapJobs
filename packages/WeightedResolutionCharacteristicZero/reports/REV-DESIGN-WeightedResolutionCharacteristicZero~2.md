<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/27585#issuecomment-7512939703 -->
Review (claude) of cea2e02

Verdict: needs_changes

**Source independence:** 12 passages compared with 4 sources (the routes of 1.3, 1.6, 3.2, 3.4, 5.1, 6.3, 6.4, 6.5 and the statements of 1.1, 2.2, 6.1, 6.2 beside their locators), none shared beyond formulas, theorem hypotheses, the cited five-term example of the order and one phrase of seven words on bounded denominators; largest share abramovich-temkin-wlodarczyk2024, 53 of about 115 locators; contents compared with abramovich-temkin-wlodarczyk2024: independent (Layer 0 is extracted from its §5.1, Layer 2 on admissibility, its §5.2, precedes Layer 3, its §§5.1 and 5.3, and Layer 6 gathers its §§1.2, 6.3 and 8; the Dependencies lines force the order 0 → 6).

**Research link:** the headline targets are the main theorems of Abramovich–Temkin–Włodarczyk 2024 (Theorems 1.2.2, 1.2.5, 6.3.1, 8.1.1), found independently by McQuillan 2020, and the base of Quek 2022 and Abramovich–Quek 2024 on logarithmic resolution; README summary and the sources read.

1. **F01** (P2) In 2.4 the restriction to `H′_c` is called the weak transform "with exponent `m`", but by the definition of 2.3 its exponent is `m/(cc′)`

   An implementer who states the hypersurface item of 2.4 with the term 2.3 defines obtains a false statement, and the induction of 5.1 rests on this item. Section 2.3 (line 510) defines: `I′` is the weak transform of `I` with exponent `ℓ` when `I·𝒪_{Y′_c} = E_c^{ℓc}·I′` on the blow-up of `J̄^{1/c}`, so the exponent counts powers of the reduced centre and the power of the exceptional divisor is `ℓc`. The hypersurface item of 2.4 (lines 556–558) says that for `K·𝒪_{Y′_c} = E_c^m·K′` the restriction `K′|_{H′_c}` is "the weak transform of `K|_H` with exponent `m`", where `H′_c` is the blow-up of `J̄_H^{1/(cc′)}`. With 2.3's definition that asserts `K|_H·𝒪_{H′_c} = (E_c|_{H′_c})^{m·cc′}·K′|_{H′_c}`, whereas restriction gives the power `m`.

   The cusp with `c = 1` separates the two: `x₁ = y`, weights `(3, 2)`, `H = 𝔸¹_x`, `J̄_H = (x)`, `c′ = 2`, `H′ = [Spec k[v]/μ₂]` with `x = v²`; for `K = C(I, 2) = (y², x²y, x³)` one has `m = a₁!·w₁ = 6`, `K|_H = (x³)` and `K|_H·𝒪_{H′} = (v⁶) = E^6·(1)`. In the sense of 2.3 this is the weak transform with exponent `3 = m/(cc′)`; the weak transform with exponent `6` does not exist, since `J̄_H^6 = (x⁶)` is not `(x³)`-admissible. The value `3` is also what 5.1 needs: the centre of `I[2] = (x³)` is `J_H^{(a₁−1)!} = J̄_H^3`.

   The smallest change: replace "is the weak transform of `K|_H` with exponent `m`" by "satisfies `K|_H·𝒪_{H′_c} = (E_c|_{H′_c})^m·K′|_{H′_c}`, that is, it is the weak transform of `K|_H` with exponent `m/(cc′)` in the sense of 2.3". In the use made by 5.1, `m = a₁!w₁c` and `m/(cc′) = b₂·w₂/c′` is the integer `ℓ_H` of the centre `J_H^{(a₁−1)!}` (on the cusp, `3·2/2 = 3`). The plan's statement of 2.4 ("restrictions of weak transforms to `H′_c` are weak transforms on `H`") needs no change.

2. **F02** (P2) The coarse-space statement of 6.5 is not covered by what it cites: the coarse space is an algebraic space, and the ambient scheme need not be separated

   The third item of 6.5 (lines 1048–1051) and the last sentence of the Summary say that the coarse space of `𝒴_n` "has abelian quotient singularities". Two clauses of that statement have no provider.

   First, 6.5 defines the notion for "a scheme `M` of finite type over `k`" (line 1034), but the coarse space is taken from SchemeAndStackFoundations §1.23, `keel_mori`, which gives `π : X → M` with `M` an algebraic space ("`IsCategoricalModuliSpace π` for `π : X → M` to an algebraic space", and `keel_mori` in the same paragraph). The README shows that the coarse space is a scheme only for one step ("for one step the coarse space is the classical weighted blow-up", WeightedBlowUps §6.3); for `n ≥ 2` nothing does, so the predicate is applied to an object outside its domain.

   Second, the Conventions (lines 66–68) let a smooth `k`-scheme be "not necessarily separated", and `𝒴_n → Y` is proper, so `𝒴_n` is separated only when `Y` is; but the contract the item cites, `gap:ssf-dm-local-structure`, is for "a separated Deligne–Mumford stack". For `Y` the plane with a doubled origin and `I` the ideal of a cusp at one of the origins, `𝒴_n` is not separated and the contract does not apply. The source states the result for a variety (abramovich-temkin-wlodarczyk2024, Remark 1.2.4, line 146, and §8.2, lines 1011–1012).

   The smallest change: define an abelian quotient singularity for an algebraic space of finite type over `k` (an étale neighbourhood is an étale morphism from a scheme; SchemeAndStackFoundations §§1.3–1.8), and add "separated" to the hypothesis `𝒴 = Y` of the third item, as in the source. Then `𝒴_n` and `X_n` are separated, of finite type, with finite inertia, the contract gives `[V/G_x]` with `V` smooth and `G_x ⊆ 𝔾_m^n` finite abelian étale locally on `M`, and `V/G_x → M` is the required étale neighbourhood, for every `n`. Alternatively keep schemes and add as a target that the coarse space of `Bl_{I_•}𝒳` is `Proj` of the direct image algebra on the coarse space of `𝒳`, hence a scheme projective over `Y`; and drop "separated" from the contract if the non-separated case is wanted (finite inertia is what the local structure uses). The plan's definition under 6.5 ("a point of a `k`-scheme of finite type") follows the choice.

3. **F03** (P2) In 6.2, "for one, equivalently every, étale `U → 𝒴` from a scheme" is false unless `U` is surjective

   The definitions of "generically reduced" and "of constant codimension `c`" (lines 939–942) assert that the condition on `X_U` for one étale `U → 𝒴` is equivalent to the condition for every such `U`. For `U = ∅`, or `U = 𝒴 ∖ X`, the scheme `X_U` is empty and both conditions hold for every `X` and every `c`. Read with "for one", every pair is generically reduced of every codimension, and the second item of 6.2 fails on `X = V(x²) ⊂ 𝔸²`, the README's own negative control. The smallest change: "for one, equivalently every, étale surjective `U → 𝒴` from a scheme (an étale atlas)". With it `V(x²)` is not generically reduced, as the Check says.

**Summary.** All ten remarks of the first round are repaired, and the new route of the homogeneity theorem (1.5) is correct at non-closed points. Three findings remain, each a one-clause repair: the hypersurface item of 2.4 names an exponent that contradicts the definition 2.3 now gives (a side effect of the round-one wording repair); the coarse-space statement of 6.5 applies a notion defined for schemes to a coarse space that the cited theorem produces only as an algebraic space, and cites a contract for separated stacks while the ambient scheme may be non-separated; and the definitions of 6.2 assert an equivalence "for one, equivalently every, étale `U`" that fails for a non-surjective `U`. There are four small corrections and three format notes, none blocking.

## C01 — Kollár's Lemma 41 gives a smooth ambient scheme, not an affine space

In the item on smooth morphisms of 6.4 (lines 1011–1013) the route says an embedding of `X` "lifts to a smooth morphism of ambient affine spaces whose pullback is `X′`". Lemma 41 produces `A_Y`, an open piece of a hypersurface `(Σ Φ_I z^I = 0) ⊂ A_X × 𝔸^{d+1}`, smooth over `A_X` near `y` (kollar2007 lines 1296–1318). The independence item compares embeddings into affine spaces only, so one more step is needed to pass from `X′ ⊂ A_Y` to an embedding of `X′` in an affine space: `A_Y` is a smooth hypersurface in an open subset of `𝔸^{m+d+1}`, so re-embedding (6.3) and restriction to an open subset (6.2) give it. Say "a smooth morphism `A′ → 𝔸^m` from a smooth hypersurface `A′` in an open subset of `𝔸^{m+d+1}`", and add 6.3 to the route.

## C02 — A smooth `X′ → X` over a pure-dimensional `X` need not be pure-dimensional

The last item of 6.4 (line 1021) and the Summary state `F_ner(X′) = F_ner(X) ×_X X′` "for every smooth `X′ → X`", but `F_ner` is defined for reduced pure-dimensional stacks. For `X = Spec k` and `X′ = Spec k ⊔ 𝔸¹` the left side is not defined. Either restrict to pure-dimensional `X′`, or define `F_ner` for stacks every connected component of which is pure-dimensional (the construction is local).

## C03 — The functoriality items of 6.1 and 6.2 do not say what `F₁` and `F` are when `X′` is empty

In the third items of 6.1 and 6.2, `X′ = X ×_𝒴 𝒴′` is empty when `f(𝒴′)` misses `X` (the open immersion of `𝒴 ∖ X`), while `F₁` and `F` are defined for `X` nonempty. One clause settles it: for `X′ = ∅` the sequence `F(X′, 𝒴′)` is empty, in agreement with `f⁻¹J(X, 𝒴) = 0`.

## C04 — The independence item of 6.4 cites 6.2 for a property 6.2 states under hypotheses the item does not repeat

The item (lines 1005–1010) is for "a nonempty affine scheme `X` of finite type over `k`" and uses "`F` commutes with isomorphisms (6.2)"; the functoriality item of 6.2 is "under the same hypotheses" (generically reduced, constant codimension). Either say that `X` is reduced and pure-dimensional here, as in the sentence that opens the list (then every embedding has constant codimension), or cite the third item of 6.1, which gives compatibility with surjective smooth morphisms without those hypotheses.

## N01 — In the route of 1.5, "the conclusions hold … near `p̃`" for all `j` at once uses that `G(I, a)` is generated in degrees at most `a` (1.4); a clause would say so.

## N02 — The plan's definition under 6.5 and the `needs` of `gap:ssf-dm-local-structure` should be brought in line with whichever repair of R02 is chosen.

## N03 — In the Summary, "over a scheme the stabilisers are abelian" follows a sentence about non-embedded resolution, while 6.5 proves it for a scheme as ambient space `𝒴 = Y`; "when the ambient space is a scheme" would match.

## Repairs of the first round

- **F01 (route of 1.5 at non-closed points): repaired.** The route now reads "let `Ỹ ⊆ U × U` be the locus where `x₁ ⊗ 1 = 1 ⊗ x′₁`, `x_i ⊗ 1 = 1 ⊗ x_i` for `2 ≤ i ≤ r` and `y_j ⊗ 1 = 1 ⊗ y_j` for `r < j ≤ n_p`: the fibre product of the two étale morphisms", with `p̃` the diagonal point of `Spec(κ(p) ⊗_{K₀} κ(p))`. I rechecked each step: both coordinate maps are étale at `p` (the differentials are bases by the split conormal sequence), both send `p` to the prime `(X₁, …, X_r)` of `𝔸^{n_p}`, the induced automorphism fixes `K₀ = k(y)` and so maps the unique `K₀`-coefficient field to itself (`TauCeti.eq_residueFieldSection` in `TauCeti/RingTheory/LocalRing/CoefficientField.lean` is that uniqueness), and it is the identity there because `κ(p̃) = κ(p)`. The new Check (generic point of `V(x)`, `x′₁ = x(1 + y)`) is correct.
- **C01: repaired.** "Stacks, Tag 06A6, for `k → 𝒪_{Y,p} → κ(p)`"; Tag 06A6 is Algebra, Lemma 138.10, the split exact conormal sequence for `B → C` surjective and `A → C` formally smooth (stacks-project line 17355). The manifest and the References carry the entry.
- **C02: repaired.** 2.2: "for `k ≥ 2`, with `H = V(x₁)` …"; 2.4: "For `k = 1`, `J̄ = (x₁)` is a Cartier centre … and `H′_c` is empty"; 3.4's route treats the centre of length one apart.
- **C03: repaired.** 6.4: "two closed embeddings … in which `X` is nowhere dense, as 6.1–6.2 require".
- **C04: repaired.** 1.3: "with `D(I)` taken in this item to be the ideal generated by `I` and the `∂f/∂x_i`, `f ∈ I`, `i ≤ r` (no derivation of the coefficients)"; the converse route (Vandermonde in `λ ∈ k`) is Kollár's (kollar2007 lines 2628–2634) and uses only `ℚ ⊆ k`.
- **C05: repaired.** Conventions: "their Theorem 1.2.5 (3) prints the same factorials in `b_l = a_l·∏_{i<l} b_i!`" (abramovich-temkin-wlodarczyk2024 lines 162–164).
- **C06: repaired.** 5.1: "(2.4, derivatives with `j = a₁`: `𝒪 = D^{a₁}(I)·𝒪_{U′_c} ⊆ D^{a₁}(I′_c)` … so `ord_{p′}(I′_c) ≤ a₁` by 1.2)".
- **N01–N03: applied** (`X′ → X` in 6.4; the locator "after Remark 1.2.4, before Theorem 1.2.5"; "the *weak transform* of `I` with exponent `ℓ`" in 2.3). The last one creates R01 below.

## Adversarial table

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 0.1, Conventions: order | chain of the Conventions; `(a, s)` against `(a)`; `(0)` against `()` | `(1,2,1) < (1,2)` (prefix larger); `(a, s) < (a)`; `(0) < ()` | holds |
| 0.2 recursion and well-ordering | `(5, 15/2)`, `(4, 4, 4)`, tail of a general sequence | `b = (5, 180)`; `b = (4, 24, 24·23!)`; tail `t = (a₁−1)!·(a₂, …)` has `b`-sequence `(b₂, …)`; order type `Σ_{a∈ω}(Γ_{n−1} + 1)` | holds |
| 1.1 coefficient field | generic point of `V(x)` in `𝔸²`; `c` algebraic over `K₀` with minimal polynomial `P` | `𝒪̂ = k(y)[[x]]`; `∂c = −P^∂(c)/P′(c)`, zero for `∂₁..∂_r`, in `K` for the others | holds |
| 1.2 order, non-closed point | `(x²y)` at the generic point of `V(x)`; `(xy + y³)`, `H = V(x)`; `(xy)` | `D = (x²y, xy, x²)`, orders `2 → 1`; `D_H(I|_H) = (y²) ⊊ (y) = D(I)|_H`; `D((xy)) = (x, y)` | holds |
| 1.3 criterion | `B·D(I) ⊆ I ⇒ B^jD^j(I) ⊆ I`; `x ↦ x + b` with `b = −x` | `B^jD^j(I) ⊆ B·D(I) + B^{j−1}D^{j−1}(I)`; `x ↦ 0` is no automorphism, so "every automorphism of the form" is the right quantifier | holds |
| 1.3 Checks | cusp; `(x)`, `a = 1` | `D(I) = (y, x²)`, `x ∉ D(I)`; `MC·D(I) = (y², x²y, x⁴) ∌ y² − x³`; `MC = (x) ∌ y` | holds |
| 1.4 `G_j` as products of weight `≥ j` | lowering weight by one | `D^i(I) ⊆ D^{i+1}(I)` for `i < a − 1`, and a factor `D^{a−1}(I)` may be dropped, so weight `≥ j` reduces to weight `= j` | consistent with "generated by" |
| 1.4 Checks | cusp; `(x⁴, y³)`, `a = 3`; `x⁵ + x³y³ + y^k` | `G₂ = (y², x²y, x³)`; `x⁷y` of weight `6`, not divisible by `x⁸, x⁹, x¹², x¹⁰y`; rates on `H`: `k/5, (k−1)/4, (k−2)/3, 3/2, 2`, orders `180` (`k ≥ 8`), `168` (`k = 7`) | holds |
| 1.5 route (repaired) | generic point of `V(x)`, `x′₁ = x(1 + y)`; closed point | surface `{x = x̃(1 + ỹ), y = ỹ}`, projections open immersions on `1 + y ≠ 0`; `φ*x − φ′*x = x̃ỹ ∈ (x̃)`; for `r = n_p` no `y_j`, `K₀ = k` | holds |
| 1.6 | cusp; `I[2]_p = 0` | `C₁ = (x²)`, `C₂ = (x³)`, `C̃₁² = (x⁴) ⊆ (x³)`; `C_{a!} = 0 ⇒ C_j = 0 ⇒ Î = (x₁^a)` | holds |
| 2.2 derivative, coefficient, exchange | `J = (x², y³)`; `m ≤ a₁`; `J = (x₁)`, `m = 2`; `y + x²` | `J^{1/2}`: `1 ≥ 1`, `J^{2/3}`: `3/4 < 1`; `(a₁−i)/a₁ ≥ (m−i)/m ⟺ a₁ ≥ m`; `x₂²` has value `0`; weighted degrees `6, 7, 8 ≥ 6` | holds |
| 2.3 | cusp, `ℓ = 6, 7`; `(x^a)`, `ℓ ≤ a` | `u⁶(y′² − 1)`, `u⁶(1 − x′³)`; `u ∤ y′² − 1`; `(x^{a−ℓ})` | holds |
| 2.4 derivatives, coefficient ideals | cusp, `x`-chart | `D(I)·𝒪 = u³(y′, u) ⊆ u³·(1)`; `C·𝒪 = u⁶·(1)` | holds |
| 2.4 hypersurface, exponent | cusp, `c = 1`, `K = C(I, 2)` | `m = 6`, `c′ = 2`, `K|_H·𝒪_{H′} = (v⁶)`: exponent `3`, not `6`; `(x⁶)` not `(x³)`-admissible | fails as worded (R01) |
| 3.2 | choice of `t_i`; cusp with `y + x²`, `y + x` | `x′₁ ≡ (c₁ − Σc_it_i)x₁ + Σc_ix̃_i`: `t = 0` if `c₁ ≠ 0`, else `t_i = 1` for some `c_i ≠ 0`; `(x³)`, `b₂ = 3`; `(x²)`, wrong `(2, 2)` | holds |
| 3.4 | `(x₁³x₂³)`; cusp `(y², x²)`; `J` of length one against `J′` of length two | `(6, 6) > (5, 15/2)`; `(2, 2) < (2, 3)`; `I[2] = 0`, `(a₁, …) < (a₁)` | holds |
| 3.5 | `(x³)`, `m = 2, 3`; `(x)`, `m = 2`; `V(x, y²)`; `V(x², xy)`; isolated point | `(x³)`, `(x⁶)`: `1!·(3)`, `2!·(3)`; `C = 𝒪`; `(1, 2) > (1, 1)`; `(2, 2) > (1)` with either maximal contact; `(1, 1)`, `c = 2` | holds |
| 5.1 chain | `C′_c|_{H′}` zero or not; cusp | weak transform of the nonzero `I[2]` is nonzero; `inv_p(C) = (a₁!, inv_p(I[2]))`; power of `E` on `H′_c`: `a₂(a₁−1)!w₂c = a₁!w₁c` | holds |
| 5.1 Checks | `x⁵ + x³y³ + y^k`; `x² − y₁y₂y₃` | `v¹⁵(x′⁵ + x′³ + v^{2k−15})`, rates `(2k−15)/3 ≤ k − 8 ⟺ k ≥ 9`, `b₂ = 2(2k−15)`, `inv = (3, 2k−15)`; `k = 7`: `v³⁵(x′⁵ + vx′³ + 1)` smooth; `b = (2, 3, 6, 720)`, `inv = (2, 3, 3, 3) > (2, 2, 2)` | holds |
| 5.2, 5.3 | cusp; `(x^a)`; `x²yz + yz⁴` | two steps; one identity step; rates `5/4, 4/3, 1, 1`, `b₂ = 24`, `(4, 4, 4)`; `z⁴·y₃(x₃² + z)` | holds |
| 6.1 | cusp; `V(x²)`; `I₁ ⊆ I_{X₁}` | `X₁` smooth, `(1)`; Rees algebra `𝒪_X ⊕ x𝒪_X ⊕ 0`, `X₁ = ∅`; `E^ℓI₁ ⊆ I_{X₁}`, `E` regular on `X₁` | holds |
| 6.2 birational without hypotheses | `V(x²y) ⊂ 𝔸²` | centre the origin, `inv = (3, 3)`; `X₁ = V(x′²) ⊔ V(y′)`; next centre a component, stop; isomorphism off the origin | holds |
| 6.2 definitions | `U = ∅`; `X = V(x²)` | `X_U = ∅` satisfies both conditions | "for one" fails (R03) |
| 6.2 Checks | plane and cuspidal curve; node | `(1) > (1, 2, 3)`, first centre a component; `(2, 2)`, two lines | holds |
| 6.3 | cusp in `𝔸³`; weights | `(1, 2, 3)`, weights `∝ (1, 1/2, 1/3) = (6, 3, 2)`, `gcd(3, 2) = 1` | holds |
| 6.4 | `X = pt`, `X′ = pt ⊔ 𝔸¹`; Lemma 41 | `X′` not pure-dimensional; `A_Y ⊂ A_X × 𝔸^{d+1}` a hypersurface | C02, C01 |
| 6.5 | weights `(1, 2)`, `(3, 2)`; `[𝔸²/S₃]`; doubled origin; `n ≥ 2` | `μ₂` by `(−1, −1)`: `A₁`; `μ₃` by `(−1, 2) ≡ (2, 2)`: `1/3(1, 1)`; `S₃` survives; `𝒴_n` not separated; coarse space an algebraic space | stabiliser items hold; coarse item R02 |

## Verified sound

- **Sampled targets** (all fifteen) and their locators, read at the texts. Abramovich–Temkin–Włodarczyk: Definition 1.2.1, Theorems 1.2.2, 1.2.5, Corollary 1.2.3, Remarks 1.2.4, 1.3.1, Definition 4.1.1, §4.2, Theorem 4.3.1, Proposition 4.4.1, Corollary 4.4.2, Definition 5.1.1, Theorem 5.1.3, Remark 5.1.4, §5.2.1, Definition 5.2.2, Remark 5.2.3, Lemmas 5.2.6–5.2.10, Theorem 5.3.1, Remark 5.3.2, Corollary 5.3.3, Theorems 6.1.1, 6.2.1, 6.3.1, the proof of Theorems 1.2.2 and 1.2.5 and the paragraph after it, §§7.1–7.2, §8.1, Theorem 8.1.1, Remark 8.1.2, §§8.2–8.3 (abramovich-temkin-wlodarczyk2024 lines 94–168, 583–656, 663–935, 938–1021). Quek: Lemma 1.3, Remark 3.5, Proposition 4.8, Corollary 4.11, Lemmas 4.7, 4.13, 6.1, 6.7, Theorem 6.5, Corollaries 6.6, 6.8, Theorem 7.2, Lemma 7.4, Corollary 7.5, §7.5. Kollár: Proposition 37, Lemmas 39, 41, 74, Theorems 76, 92, Notation 93, Proposition 94, (51.2), (53), Definition 98, Proposition 99, Claim 99.9, Aside 99.10. Stacks, Tag 06A6. Each supports the statement as written, with the differences the README itself records (closed points in Kollár and in Theorem 4.3.1; the factorials).
- **Library declarations opened at the pins.** `TauCeti.AlgebraicGeometry.isRegularLocalRing_stalk_of_smooth` (`TauCeti/AlgebraicGeometry/Morphisms/Smooth/Regular.lean`), `AlgebraicGeometry.Smooth.exists_etale_affineSpace` (`…/Smooth/EtaleCoordinates.lean`), `TauCeti.formallySmooth_of_perfectField` (`TauCeti/RingTheory/Smooth/Field.lean`), `TauCeti.residueFieldSection`, `TauCeti.eq_residueFieldSection` and `TauCeti.exists_surjective_mvPowerSeries_of_span_eq_maximalIdeal` (`TauCeti/RingTheory/LocalRing/CoefficientField.lean`), `AdicCompletion.faithfullyFlat_of_isLocalRing` (`TauCeti/RingTheory/AdicCompletion/Flat.lean`), `TauCeti.exists_coordinates` (`TauCeti/RingTheory/LocalRing/Coordinates.lean`, with a formally étale residue field); Mathlib `Ideal.iInf_pow_eq_bot_of_isLocalRing` (`Mathlib/RingTheory/Filtration.lean`), `upperSemicontinuous_iff_isClosed_preimage` (`Mathlib/Topology/Semicontinuity/Basic.lean`), `MvPowerSeries.pderiv` (`Mathlib/RingTheory/MvPowerSeries/Derivative.lean`), `IsRegularLocalRing`, `Set.IsWF`. Neither library has algebraic stacks, coefficient ideals or weighted blow-ups.
- **Cross-roadmap citations resolved.** WeightedBlowUps (accepted design, in the merge order) §§1.5, 4.4, 4.5, 4.7, 6.3, 6.5 read in full and the other cited sections by heading; ResolutionOfSingularitiesCharacteristicZero §§1.1, 1.2, 1.10, 2.1, 2.15, 4.1, 5.1 and the coefficient ideal of its worked examples; SchemeAndStackFoundations §§1.19–1.23 (§1.20 names `Stacks.points` and `.atlasOpenSurjective`; §1.23 has `keel_mori`, `finite_quotient_coarse`, `tame_local_structure`); StackPointsAndResidualGerbes §§0.1–0.5, 1.3; VirtualFundamentalClass §0.2. All exist where cited.
- **Gaps.** The three slugs agree between the plan and the README, each names a supplier and a section, and none asks for what exists: WeightedBlowUps §4.4 defines strict transforms over a scheme only and §4.7 has none; no roadmap states birational or generically representable morphisms of stacks; `tame_local_structure` does not identify the group with the stabiliser. R02 concerns the fit of the third with 6.5, not the gap itself.
- **Dependency check.** Output: `candidate: WeightedResolutionCharacteristicZero is not in the merge order yet; checked as if placed after WeightedBlowUps (the intake inserts it when its design is accepted)`; `depcheck: 45 roadmaps, 157 edges, 0 problem(s)`. No UPWARD or CYCLE line.
- **Duplication.** Order, derivative ideal and tangent ideal are cited from ResolutionOfSingularitiesCharacteristicZero; weighted blow-ups, centres and admissibility from WeightedBlowUps. A search of the open roadmap heads and main for maximal contact, coefficient ideals, unique admissibility, weighted resolution and abelian quotient singularities found no other owner (the hits in AlgebraicFoliations are McQuillan's work on foliations). `WeightedBlowUpsPartII` is described as proposed, not as an owner.
- Overlap check: read VirtualFundamentalClassPartII, ResolutionOfSingularitiesCharacteristicZero, StackPointsAndResidualGerbes; nothing shared (order and derivative ideals: ResolutionOfSingularitiesCharacteristicZero, cited; closed substacks and ideals: StackPointsAndResidualGerbes, cited).
- Downstream use: unique admissibility (Summary; 3.4), 6 clauses: smooth `k`-scheme → Conventions, Mathlib `AlgebraicGeometry.Smooth`; centre at `p` → WeightedBlowUps §6.5, 2.1; `J ≤ v(I)` → WeightedBlowUps §§5.1, 6.5; invariant of a centre → 2.1; `inv_I(p)` → 3.1–3.2; locus, semicontinuity, finiteness → 3.3–3.4.
- Downstream use: the invariant drops and principalization (Summary; 5.1, 5.3), 7 clauses: smooth Deligne–Mumford stack of finite type → SchemeAndStackFoundations §§1.19–1.20; nowhere zero coherent ideal → StackPointsAndResidualGerbes §0.4; `J(I)` → 4.2; blow-up of the reduction and `E` → WeightedBlowUps §§4.7, 6.5; `I·𝒪 = E^ℓ·I′` → 2.3; drop → 5.1 with 2.4 (R01 on the wording of one item) and 0.2; smooth functoriality → 5.2, WeightedBlowUps §5.4.
- Downstream use: weighted resolution (Summary; 6.2, 6.4, 6.5), 9 clauses: DM pair → 6.1; generically reduced, constant codimension → 6.2 (R03); strict transform → gap wbu-stack-strict-transform; finiteness → 0.2, 6.1; smooth output → 3.5; proper → WeightedBlowUps §4.7; birational → gap ssf-birational-stack-morphisms; abelian stabilisers → 6.5, WeightedBlowUps §1.5; coarse space with abelian quotient singularities → no provider for "the coarse space is a scheme" nor for non-separated `Y` (R02).
- Elaboration: not available (this lane does not elaborate; a design has no Lean file).
- Source independence: 12 passages compared with 4 sources (the routes of 1.3, 1.6, 3.2, 3.4, 5.1, 6.3, 6.4, 6.5 and the statements of 1.1, 2.2, 6.1, 6.2 beside their locators), none shared beyond formulas, theorem hypotheses, the cited five-term example of the order and one phrase of seven words on bounded denominators; largest share abramovich-temkin-wlodarczyk2024, 53 of about 115 locators; contents compared with abramovich-temkin-wlodarczyk2024: independent (Layer 0 is extracted from its §5.1, Layer 2 on admissibility, its §5.2, precedes Layer 3, its §§5.1 and 5.3, and Layer 6 gathers its §§1.2, 6.3 and 8; the Dependencies lines force the order 0 → 6).
- Research link: the headline targets are the main theorems of Abramovich–Temkin–Włodarczyk 2024 (Theorems 1.2.2, 1.2.5, 6.3.1, 8.1.1), found independently by McQuillan 2020, and the base of Quek 2022 and Abramovich–Quek 2024 on logarithmic resolution; README summary and the sources read.

## Not verifiable

- Kollár's book (Theorems 3.67, 3.92, Proposition 3.99): not in the cache; the correspondence with the lecture notes rests on the manifest's note.
- Włodarczyk 2023 (uncertified) and the journal version of McQuillan 2020: named only.
- Bergh 2017 and Bergh–Rydh 2019: named in the scope only; not reopened this round.
- Whether the coarse space of an iterated weighted blow-up of a scheme is a scheme (the alternative repair of R02): I did not prove it.
- Automatic checks set aside as false positives: the report that WeightedBlowUps is on main or in no open pull request (it is an accepted design in the merge order); the report that `Stacks.points.atlasOpenSurjective` occurs nowhere (SchemeAndStackFoundations §1.20 names it).

## Source issues

- **Misprint** in abramovich-temkin-wlodarczyk2024 at Definition 5.1.1 (2), printed p. 1574: the source says the denominator of `a_i` is the product of the `b_j!`; it should be the product of the `(b_j − 1)!`, as its concatenation formula and §7.1 use; affects a stated result.
- **Misprint** in abramovich-temkin-wlodarczyk2024 at Theorem 1.2.5 (3), printed p. 1560: the source says `b_l = a_l ∏ b_i!`; it should be `a_l ∏ (b_i − 1)!`, the integers of §5.1; affects a stated result.
- **Misprint** in abramovich-temkin-wlodarczyk2024 at Theorem 1.2.2 (3), printed p. 1559: the source says the last fibre product is taken with `Y₁`; it should be with `Y′`; affects nothing.
- **Misprint** in abramovich-temkin-wlodarczyk2024 at Theorem 6.3.1 (2)(b), printed p. 1581: the source says the pulled back ideal is the preimage of `I′`; it should be the preimage of `I`; affects nothing.

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "claude", "head": "cea2e02753b21f45b697d59889d9bb4b4b0b9261", "job": "REV-DESIGN-WeightedResolutionCharacteristicZero~2", "model": "fable", "worker": "chris-x29"} -->
