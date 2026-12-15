<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/35114#issuecomment-7737421019 -->
Review (claude) of 8f080f3

Verdict: needs_changes

**Source independence:** 12 passages compared with 7 sources (GPS20, GPS24a, GiP17, NS20, Gui23, CKNS, HS26), none follows its source; closest: the exhaustion condition of §3.1 against GPS20 Remark 2.8 (a run of eight words, a condition that can be written one way) and the nine-word definition of an inclusion in §3.2; largest share GPS24a, 75 of 288 locators; contents compared with GPS24a (Sections 1–14): independent.

**Research link:** the layers state the vocabulary in which Ganatra–Pardon–Shende (2020, 2024) prove stop removal, the Künneth embedding, sectorial descent and `Perf W(T*M, Λ)^op ≃ Sh_Λ(M)^c`, and in which Nadler–Shende (2020) and Côté–Kuo–Nadler–Shende (2022) define microsheaves and perverse microsheaves; rests on the README's cited remarks and on those texts, which I read.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P1) The cylindrization of §7.1 is not a compactly supported perturbation, and compactly supported primitives do not make `L × K` cylindrical at infinity.

   §7.1 defines the object map of the Künneth functor by two sentences: "Its **cylindrization** `L ×̃ K` is a compactly supported perturbation that is cylindrical, unique up to contractible choice", and "If the primitives of `λ_X|_L` and `λ_Y|_K` have compact support, no perturbation is needed outside a compact set." An implementer who states the Künneth functor from this text has an object map that does not exist, and the statement of target 7.1 in the plan repeats the first sentence.

   Instance: `X = Y = T*S¹` with `λ = p dq`, `L = {p = −sin q}`, the graph of `d(cos q)`, and `K` the cotangent fibre over `q = 0`. `L` is a compact exact brane with primitive `cos q`, of compact support because `L` is compact; `K` is conic with `λ|_K = 0`. At the points `((π/2, −1), (0, s))` of `L × K` the tangent space is spanned by `∂_(q₁)` and `∂_(p₂)`, and `Z_X + Z_Y = −∂_(p₁) + s ∂_(p₂)` is not tangent to it, for every `s`. These points leave every compact set as `s → ∞`. So `L × K` is not cylindrical outside any compact set although both primitives have compact support, and no compactly supported perturbation of it is cylindrical. This is what the fourth Check of the same section says ("a cylindrical but non-conic factor makes `L × K` non-cylindrical over (compact part of `L`) × (end of `K`)"), so the section contradicts itself.

   The source says neither sentence. GPS24a §7.2 (GPS24a lines 3020–3024 and 3043–3052) defines the cylindrization under the assumption that both primitives have compact support, which Lemma 7.2 arranges by an isotopy; the condition under which no perturbation is needed is `λ_X|_L ≡ 0` and `λ_Y|_K ≡ 0`, that is, both factors conic everywhere (GPS24a lines 326–328 and 3039–3042); and the cylindrization is the image of `L × K` under an exact symplectic isotopy supported in an arbitrarily small neighbourhood of `(∂∞L × 𝔠_Y) ⊔ (𝔠_X × ∂∞K)`, a set at infinity, well defined up to contractible choice (GPS24a lines 3515–3518).

   The smallest change, in §7.1 and in the statement of target 7.1 of the plan: "For branes whose primitives have compact support, which every brane has after an isotopy (§6.1), the **cylindrization** `L ×̃ K` is the image of `L × K` under an exact symplectic isotopy of `X × Y` supported in an arbitrarily small neighbourhood of `(∂∞L × 𝔠_Y) ⊔ (𝔠_X × ∂∞K)` at infinity; it is cylindrical and well defined up to contractible choice (GPS24a §7.2, §8.3). If `λ_X|_L ≡ 0` and `λ_Y|_K ≡ 0`, that is, if both branes are conic, `L × K` is already cylindrical and no perturbation is needed (GPS24a §1.2, after Theorem 1.5)." Tested on the instance: `∂∞L = ∅`, and the points `((π/2, −1), (0, s))`, rescaled by the backward Liouville flow, converge to `(zero section) × ∂∞K = 𝔠_X × ∂∞K`, so the non-cylindrical locus lies in the region where the isotopy is supported; and `L` is not conic, so the second sentence no longer applies to it. The third and fourth Checks stay as they are and now agree with the text.

**Summary.** All four findings and six small corrections of the previous round are repaired, and the repaired and added passages (the new §6.8 on open sectors in particular) hold up against the sources and under recomputation. One point needs a change: §7.1 describes the cylindrization of a product Lagrangian as a compactly supported perturbation and says that compactly supported primitives make a perturbation unnecessary at infinity; both sentences are false, the section's own fourth Check refutes them, and GPS24a §7.2 says something else. There are three small corrections and no format note, none blocking.

## C01 — A stop in Sylvan's sense is an embedding of `F × ℂ_(Re≤ε)`, not a Liouville hypersurface.

§4.1 says "Sylvan's stops (Syl19 Definitions 2.3, 2.5; GPS20 Definition 2.33) are Liouville hypersurfaces." GPS20 Definition 2.33 (GPS20 lines 940–943) defines a stop as a proper codimension-zero embedding `σ : F × ℂ_(Re≤ε) → X` with `σ*λ_X = λ_F + λ_ℂ + df`; the Liouville hypersurface is the fibre it determines at infinity. Write "determine Liouville hypersurfaces", or "give Liouville pairs (§2.3)".

## C02 — The stabilization `L ↦ L ×̃ iℝ` is GPS24a (1.9); (1.8) is the product with a cotangent fibre of `T*[0, 1]`.

§7.1 and the API line of target 7.1 cite "the stabilization `L ↦ L ×̃ iℝ` of GPS24a (1.8)–(1.9)". GPS24a lines 329–333: (1.8) is `W(X) ↪ W(X × T*[0, 1])` for sectors, sending `L` to `L ×̃ [fibre]`, and (1.9) is the functor for stopped Liouville manifolds sending `L` to `L ×̃ iℝ`. Cite (1.9) for `iℝ`, or name both functors with their objects.

## C03 — The decorated posets of §6.8 leave out the compatibility of the sectors `X_p` with each other.

§6.8 asks for sectors `X_p ⊆ X` "increasing in `p`". GPS20 §3.8 (GPS20 lines 2366–2371) also records a projection `π_p` near `∂X_p` and asks that the inclusions `X_p ⊆ X_(p′)` and `X_p ⊆ X` be inclusions in the sense of its Convention 3.1 (either `X_p` misses `∂X_(p′)`, or the two sectors and their projections agree; GPS24a lines 1744–1746 restate it). The Floer data "for `X_(p₀)`" of a chain are holomorphic for `π_(p₀)` only, so without the clause a brane of a smaller sector may touch the region where nothing is controlled. Add the clause to the definition; nothing else in the section changes.

## Questions for the author

- §10.3, third Check: the identity `ω_p^(−1)(F) ≅ μ_p(F)[c]` is derived from the one object `k_N[dim_ℂ N]`. Is it meant for every `F` in the stalk, and if so which statement gives it (both sides are equivalences from the stalk to `C`, which a single object pins only up to tensoring with an invertible object)? I could not settle this from CKNS §5.2.
- The question of the previous round on §5.2 (which of the two universal choices of CKNS Remark 3.6 the identification with relative spin structures uses) is still open; the repair report says so.

## Repairs of the previous round

| finding | status | repaired passage |
|---|---|---|
| F01, open sectors | repaired | §6.8: "The **wrapped category of the stopped open sector** is `W(X, 𝔣) := W_(P_X)`"; §3.1 writes out the exhaustion condition; §3.3 and the first consumer's line cite §6.8. Checked against GPS20 §3.8 and Lemma 3.42 (GPS20 lines 2362–2424), Proposition 3.43 (line 2425), GPS24a Remark 2.33 (lines 1777–1780) and §12.3 (lines 4752–4755). |
| F02, Lefschetz models | repaired | §8.1: "for a Stein Lefschetz fibration `π : V → D²` (GiP17 Definition 1.4 …) the Weinstein domain of the smoothed total space is deformation equivalent to the handle model … (GiP17 Proposition 6.2 and the paragraph after it)", with "GiP17 compares only Stein Lefschetz fibrations with the handle model". GiP17 lines 40–51, 869–878. |
| F03, symplectization Check | repaired | §1.1: "No nonempty compact `X₀ ⊂ ℝ × Y` is a Liouville domain for it … It is the outward condition that fails, not the entering one". |
| F04, handle sentence | repaired | §2.2 opens "Let `p` be a zero of the Liouville field `Z` of a Liouville cobordism of dimension `2n`. If some function `φ` defined near `p`, Morse at `p` of index `k`, has `Z` as a gradient-like field there"; compared with GPS24a lines 2506–2508, no run of more than four shared words. |
| C01 | repaired | §6.2: "(GPS24a Definition 2.9)". |
| C02 | repaired | §6.2: "GPS20 Definition 2.42, with Lemmas 2.43–2.44". |
| C03 | repaired | §6.6: "at either handle, the Lagrangian through its zero that is transverse to `Λ` and on which the function has a critical point of index `0`"; GPS24a lines 2572–2579. |
| C04 | repaired | §10.2: independence cited to "NS20 §9.1, after Remark 9.3"; Corollary 4.25 stated for contractible `U` and equal `C`-gradings; CKNS lines 811–813, NS20 lines 1837–1840. |
| C05 | repaired | E2.10 unit: hypercompleteness as hypothesis, the route through `core Fun(Δⁿ, −)`, "*Needs:* E0.3, E0.5, E0.8, E2.7". |
| C06 | repaired | §5.3: "of a co-oriented contact manifold `U`", with the reason and the `ℝ² × ℝP¹` Check; §10.2 takes co-oriented `U`; NS20 lines 1816–1822. |

The repaired patterns were looked for elsewhere: no other sentence compares Lefschetz models; no other definition of the roadmap uses an object outside its domain (§7.1's Check and Layer 7's Examples now use `T*[0, 1]`); no other passage follows a source sentence clause by clause (see Source independence).

## Adversarial table

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §2.1 Weinstein manifolds (sampled; headline) | `ℂⁿ`, `φ = ǀzǀ²`; `T*S¹` with `Z = ε sin θ ∂_θ + p(1 − ε cos θ)∂_p` | `dφ(Z) = r²`, `ǀZǀ² = r²/4`, `ǀdφǀ² = 4r²`, `δ ≤ 4/17`; divergence `ε cos θ + 1 − ε cos θ = 1`; linearization at `(0, 0)`: `(ε, 1 − ε)`, index `0`; at `(π, 0)`: `(−ε, 1 + ε)`, index `1`; `dφ(Z) = cε sin²θ + p²(1 − ε cos θ) ≥ 0`; unstable manifold of `(π, 0)` is `{θ = π}`, closed | true; HS26 lines 476–490, GiP17 Definition 1.8, GPS24a lines 369–372 | none |
| §2.2 handles (repaired) | `Z = 2x∂_x − y∂_y` on `ℝ²` | `ι_Z(dx ∧ dy) = 2x dy + y dx`, `dλ = dx ∧ dy`, `d(x² − y²)(Z) = 4x² + 2y²`; stable manifold has `λ = 0` because `φ_t*λ = e^t λ` and `dφ_t v → 0` | true | none |
| §3.1 open sector (repaired) | `T*ℝ`; interior of a sector | compact `C ⊆ ℝ × {±1}` lies over `[−k, k]`; GPS20 line 485 states the interior case | true | none |
| §3.2 inclusions (sampled) | `ι`, `ι′` composed; `T*Q₀ ↪ T*Q₁` | `(ι′ι)*λ″ = λ + d(f + f′ ∘ ι)`, support of `f′ ∘ ι` is `ι⁻¹(supp f′)`, compact by properness; `f = 0`; library fields `mapsTo_interior`, `eventually_mpullback_eq` opened | true; GPS20 lines 432–435, 470–474 | none |
| §3.4 products (sampled) | `X = ℂ_(Re≥0)`, `I = y + g`, `Y = ℂ` | `Z(I ∘ pr₁) − ½ I ∘ pr₁ = Z_X g − ½ g`, nonzero somewhere since a compactly supported `g ≠ 0` is not homogeneous; GPS24a lines 4758–4760 | true | none |
| §4.1 stops (sampled) | identity `(X, 𝔣) → (X, 𝔣′)`; `(X, ∅) → (X, 𝔣)` | condition `𝔣′ ⊆ 𝔣`; `𝔣 ⊆ ∅` fails; GPS24a line 1744; Corollary 3.9 (lines 2084–2089) gives the three equivalences | true; one loose sentence | C01 |
| §5.3 polarizations (sampled, repaired) | `S²`; `ℝ² × ℝP¹` | `2c₁ = 4 ≠ 0`; `g(θ + π) = −g(θ)` impossible for `g` of constant sign; a contact embedding `f` has `f*α ≠ 0` with kernel `ξ_U`; `IsRealPolarization` has the field `isInvolutive` | true; GPS24b lines 1482–1490, NS20 lines 1806–1822 | none |
| §6.1 branes (sampled) | fibre of `T*Q`; `ℝ ⊂ (ℂ, {±1})`; two ends with different constants | `λ(v) = ω(Z, v) = 0` on a conic Lagrangian; Lemma 7.2 shifts the primitive by `a` on each end separately (GPS24a lines 3025–3035) | true | none |
| §6.2 Floer data (sampled, repaired) | — | Definition 2.25 read: branes, composable tuples, `CF` free on `L ∩ K`, strip-like ends on `S_(k,1)`, `π_X` holomorphic (GPS24a lines 1618–1641) | as cited | none |
| §6.5 `W(X, 𝔣)` (sampled) | compact branes; `O(L, K)` for `K` more wrapped | wrapping category trivial up to isomorphism, `HW = HF`; `O(L, K) = 0`; GPS20 Definitions 3.34–3.36 at lines 2172–2199, 3.10 and 3.17 at 1531, 1640 | true | none |
| §6.6 linking disks (sampled, repaired) | `n = 1`, stop `1 ∈ S¹`; `(ℂ, {±1})` | `S_p = {e^(±iε)}`; the arc slides to `iℝ` inside `S¹ ∖ {±1}` | true | none |
| §6.8 open sectors (new) | `T*ℝ`, fibre and zero section; one-element poset; directions | fibre over `q` lies in `T*[−k, k]` for `ǀqǀ < k`; `Z = 0` on the non-compact zero section, so it lies in no sector; `P_(≤p) = {p}`; `C_P ⊂ HF⁰(L_(p′), L_p) = H O_P(p′, p)`, nonzero since `p′ > p`, agreeing with §6.3 and §6.5 | true; one clause missing | C03 |
| §7.1 cylindrization (sampled) | `L = {p = −sin q} ⊂ T*S¹`, `K = T*_0 S¹` | at `((π/2, −1), (0, s))`: `T(L × K) = ⟨∂_(q₁), ∂_(p₂)⟩`, `Z = −∂_(p₁) + s∂_(p₂)` not tangent, for all `s`; primitives `cos q` and `0`, both of compact support | definition and one sentence false | R01 |
| §7.1 third Check | fibres of `T*[0, 1]` | `Z = p₁∂_(p₁) + p₂∂_(p₂)` tangent to `{q = (q₁, q₂)}` | true | none |
| §8.1 Lefschetz fibrations (sampled, repaired) | `z²` over the path `1 → 0`; `Σ z_j²` | roots `±√t → 0`; real sphere in `{Σ z_j² = 1}` | true; GiP17 as above | none |
| §8.2 `z³ − 3z` | real paths from `0` to `∓2` | `t → −2`: roots `0, √3 → 1`, `−√3 → −2`; `t → 2`: `0, −√3 → −1` | true | none |
| §9.3 `Sh_Λ(M)` (sampled) | `Λ = ∅`; `Λ = 0_M`; `k_([0,∞))` | `supp F = π(SS F) = ∅`; Gui23 Example 1.2.3 (i) (line 507); `(0, 1) ∈ SS` since `(RΓ_({x ≥ 0}) k_([0,∞)))_0 = k` | true | none |
| §9.4 inertia index (headline) | `φ = −x²/2` | `q = ab + bc − ca`; `(1, 1, 0) ↦ ½(1, 1, 0)`, `(0, 1, 1) ↦ ½(0, 1, 1)`, trace `0`, third eigenvalue `−1`; `τ = +1` | true | none |
| §9.5 microstalks (sampled; headline) | `k_ℝ` at `(0, 0)` with `±x²/2`; `k_([0,∞))` at `(0, ξ)`; `k_N`, codimension `c` | `k[−1][1] = k` and `k[0] = k`; Gui23 Proposition 1.4.1 gives `k ≃ k[−1][½(1 + 1)]`; `τ = 0`, `d_p = 1`, shift `0`; `τ = c − n`, `d_p = c`, shift `0`, and Gui23's shift `0 + ½n + ½(c − n) = ½c` agrees with its Example 1.4.5 | true | none |
| §10.1 the stack (sampled) | `Ω = ∅`; `M = pt`; `Pr^L` stalks; `Ω″ ⊆ Ω′` | `Sh/Sh = 0`; `Sh/0`; `RΓ_Z F = 0` for all closed `Z ∌ x` forces `F_y = 0` for `y ≠ x`; `Hom(k_ℝ, k_ℝ) = k` against `∏_x k`; kernels grow as `Ω` shrinks | true; NS20 lines 1105–1159 | none |
| §10.3 complex contact (sampled) | `n = 1`; `Sp` | `Re(y dx) = y₁dx₁ − y₂dx₂`; `π₀ = π₁ = π₂ = 0`; `ω⁻¹(k_N[dim N]) = k[dim N + c] = k[dim X]` | true; CKNS lines 105–113, 164–185, 342–347, 1320–1328, 1384–1389 | question |
| E2.10 unit (repaired) | point; levelwise argument | sheaves are `Cat∞`, stalk is the value; sheafification and filtered colimits are levelwise on complete Segal objects and commute with finite limits; homotopy sheaves on a space are detected at points | true | none |
| DGAInfinity §2.5 unit | `k + l = 1`; dg functor out of the tensor product | degree `0`; `G(f ⊗ id) G(id ⊗ g) = G(f ⊗ g) = ± G(id ⊗ g) G(f ⊗ id)` | true | none |

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §6.8 | DGAInfinity §2.3 | yes, on main | yes: `A∞` categories and functors | |
| §6.8 | DGAInfinity §7.3 | yes, on main | yes: `A∞` quotients | as §6.5 |
| §7.1 | DGAInfinity §§2.3–2.4 | yes, on main | yes | |
| §7.1 | DGAInfinity §2.5 | not on main: Layer 2 ends at §2.4, and the id occurs nowhere in that README as a section | stated in this README's contracts as the unit to be added at the end of Layer 2 | planned addition |
| §2.5 unit | DGAInfinity Conventions item 8, §0.2, §2.3 | yes, on main | yes: tensor coalgebras and coderivations; `A∞` functors | |
| §10.1 | EnhancedDerivedSheaves E0.5, Layer E2 | yes, on main | yes | |
| §10.1 | EnhancedDerivedSheaves E2.10 | not on main: Layer E2 ends at E2.9 | stated in this README's contracts as the unit to be added | planned addition |
| E2.10 unit | EnhancedDerivedSheaves E0.3 | yes, on main | yes: cores (`SSet.core`), functor quasicategories | |
| E2.10 unit | EnhancedDerivedSheaves E0.5 | yes, on main | yes: `Cat∞`, `Spaces` | |
| E2.10 unit | EnhancedDerivedSheaves E0.8 | yes, on main | yes: `κ`-compact objects | |
| E2.10 unit | EnhancedDerivedSheaves E2.7 | yes, on main | yes: sheaves of spaces, the hypercomplete subcategory | hypercompleteness is a hypothesis of the unit |
| §8.1 | DGFloer §6.2; ContactGeometry §5.3; CotangentLagrangian §2.2 | yes, on main (the last two under `TauCetiRoadmap/SymplecticGeometry/`) | yes | unchanged |
| §§5.3, 10.2 | ContactGeometry §5.1, Layers 4–5; AlgebraicTopology §8.8 | yes, on main | yes by headings | unchanged |
| Downstream consumers | DGAInfinity §5.5; EnhancedDerivedSheaves E0.8 | yes, on main | yes | |

The direction check:

    candidate: WrappedFukayaCategoriesDictionary is not in the merge order yet; checked as if placed after EmbeddedContactHomologyDictionary (the intake inserts it when its design is accepted)
    depcheck: 32 roadmaps, 125 edges, 0 problem(s)

No upward or cyclic edge; every supplier is a roadmap on main.

## Verified sound

- Principles: no route-specific shortcut, no re-planned roadmap, no upward or cyclic supply, no computational algorithm, no machine path in the README, the plan or the manifest. The README holds no gap token and no contract wording; the two statements meant for suppliers are placed at the ends of DGAInfinity Layer 2 (§2.5 after §2.4) and EnhancedDerivedSheaves Layer E2 (E2.10 after E2.9), both on main, and neither id is used in those READMEs.
- Sampled targets (15): 2.1, 3.2, 3.4, 4.1, 5.3, 6.1, 6.2, 6.5, 6.6, 7.1, 8.1, 9.3, 9.5, 10.1, 10.3, each read against its sources at the locators. Sound as cited: 2.1, 3.2, 3.4, 5.3, 6.1, 6.2, 6.5, 6.6, 8.1, 9.3, 9.5, 10.1, 10.3. With remarks: 7.1 (R01, C02), 4.1 (C01). The author flagged no locator as unverified apart from KS90.
- Library names: every backticked library declaration of the README resolves at the pins in the file the contracts name. Opened this round: `TauCeti.IsLiouvilleCompletion` (extends `IsLiouvilleDomain`; `∀ x, ∃ t, flowOf Z t x ∈ W`), `TauCeti.IsExactLiouvilleEmbedding` with `isExactLiouvilleEmbedding_id` and `.comp` (`TauCeti/Geometry/Symplectic/Liouville/Embedding.lean`), `TauCeti.SmoothTwoForm.IsNondegenerate.IsRealPolarization` (Lagrangian, smooth of constant rank, involutive), `ModelWithCorners.boundary`, `sigPos` and `sigNeg` (declared before any namespace in `Mathlib/LinearAlgebra/QuadraticForm/Signature.lean`), `TauCeti.SymplecticForm.IsLagrangian`, `TauCeti.TotallyRealLoop.maslovIndex`.
- Completeness: every layer has its dependencies and every section a needs line; every cited fact has a locator. The organisation is the roadmap's own and the order of Layers 3–7 and 9–10 is forced by their needs lines. A design has no Lean file: nothing was elaborated (this lane does not elaborate) and no padding probe applies.
- Headline statements: the skeleton of a Weinstein manifold (§2.1), the inertia index as the signature of the Leray form (§9.4), integrality and the zero-section value of the microstalk (§9.5); recomputed in the table.
- Downstream use: GPS24b Theorem 1.1 (first line of "Downstream consumers"), 8 clauses: real-analytic `M` → Mathlib manifolds; subanalytic closed isotropic `Λ` → declared outside the roadmap, settled in an earlier round; `W(T*M, Λ)` → §6.5 for `M` closed, §6.8 otherwise; `Perf` → DGAInfinity §5.5; opposite → DGAInfinity §2.3; `Sh_Λ(M)` → §9.3; compact objects → EnhancedDerivedSheaves E0.8; linking disks and microstalks → §§6.6, 9.5.
- Downstream use: GPS24a Theorem 1.5 (second line of "Downstream consumers"), 6 clauses: sectors `X`, `Y` → §3.1; product sector and product stop → §§3.4, 4.3; `W` → §6.5; functor with two entries → DGAInfinity §2.5 (the planned unit); object map `(L, K) ↦ L ×̃ K` → §7.1, misdefined (R01); full faithfulness → cited, the consumer's theorem.
- Downstream use: CKNS Theorem 6.13, 5 clauses: complex contact `V` of dimension `2n − 1` → §10.3; `μsh` with the canonical datum → §§10.2–10.3; complex analytic Lagrangian support → §10.4; the two subcategories → §10.4; t-structure and heart → EtaleDualityAndPerverseSheaves §2.1.
- Duplication by object: searched main and the open roadmaps for Liouville sectors, wrapped Fukaya categories, open Liouville sectors, sheaf microsupport, the Kashiwara–Schapira stack, functors with two entries and Maslov data; none of these is stated elsewhere. FukayaTheory's scope names wrapped categories as a separate theory. Ownership against the 34 listed open roadmaps was checked through the search of their heads.
- Overlap check: read ContactGeometry, CotangentLagrangian, FukayaTheory, DGFloer (on main), EmbeddedContactHomologyDictionary and GaugeQuiltFieldTheory (open); symplectization and Liouville collars → ContactGeometry §§4.1, 4.3, cited; Liouville domains and completions → DGFloer §6.2 and Tau Ceti, cited; compact branes → FukayaTheory, cited; nothing else shared.
- Source independence: 12 passages compared with 7 sources (GPS20, GPS24a, GiP17, NS20, Gui23, CKNS, HS26), none follows its source; closest: the exhaustion condition of §3.1 against GPS20 Remark 2.8 (a run of eight words, a condition that can be written one way) and the nine-word definition of an inclusion in §3.2; largest share GPS24a, 75 of 288 locators; contents compared with GPS24a (Sections 1–14): independent.
- Research link: the layers state the vocabulary in which Ganatra–Pardon–Shende (2020, 2024) prove stop removal, the Künneth embedding, sectorial descent and `Perf W(T*M, Λ)^op ≃ Sh_Λ(M)^c`, and in which Nadler–Shende (2020) and Côté–Kuo–Nadler–Shende (2022) define microsheaves and perverse microsheaves; rests on the README's cited remarks and on those texts, which I read.

## Not verifiable

- KS90 is recorded as uncertified and was not read; its four locators are taken through Gui23's restatements (Gui23 lines 486, 965, 1003, and §10.6).
- The published versions of GPS20, GPS24a, GPS24b, CKNS, GS26 and HS26 were not read; locators were checked in the arXiv versions the manifest records, and the manifest says so.
- Not opened this round: GS26, Sei00, Sei01, Syl19, AS10, Lyu15, Eli18, and the supplier sections marked "by headings". For the layers not in the sample and not touched by the repairs (1, 4.2–4.3, 5.1–5.2, 6.3–6.4, 6.7, 8.2, 9.1–9.2, 9.4, 10.2, 10.4) I recomputed the Checks while reading and otherwise rely on the computed rows of the previous round's table.
- Automatic checks set aside as false positives: the report that EnhancedDerivedSheaves has no E2.10 is correct and expected, since E2.10 is the unit this design plans to add.

## Source issues

- **Misprint** in NS20 at §6, the sentence defining the restriction maps of the presheaf: the source says a smaller open set restricts to a larger one; it should be from the larger to the smaller, as its own inclusion of kernels shows; affects nothing.
- **Misprint** in NS20 at Remark 6.1, the discrete-topology example: the source writes the morphism of sheaves of categories from the discrete version to the usual one; it should go the other way, being pullback along the identity map; affects nothing.
- **Error** in NS20 at §9.1, first paragraph: the source says every contact manifold embeds in a standard odd-dimensional contact space; it should be every co-orientable one, since the standard form pulls back to a defining form; affects nothing.
- **Error** in HS26 at §2.3, the paragraph after the definition of a Weinstein manifold: the source says the boundary of a Weinstein manifold is connected, with no condition on the dimension; it should be for dimension at least four, since the cotangent bundle of the circle has two boundary circles; affects nothing.

## For the human reviewers

- Scope: the roadmap proves no research theorem by design; its targets are definitions and elementary facts, and the Floer operations enter as hypotheses on data (README Summary and the opening of Layer 6). Whether such a dictionary is wanted is yours to decide.
- Not tested: KS90 is uncertified; the microsupport definition, Proposition 7.5.3 and the cocycle identity were checked only through Gui23's restatements.
- Licence: all fifteen read sources are arXiv copies recorded as open-repository; nothing is reused beyond locators.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "8f080f334c74806ad07d1c94f3e04bd373ebdaa3", "job": "REV-DESIGN-WrappedFukayaCategoriesDictionary~3", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
