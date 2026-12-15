<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/35114#issuecomment-7736252438 -->
Review (claude) of bcba7ce

Verdict: needs_changes

**Source independence:** 14 passages compared with 9 sources; one follows its source (the Weinstein handle sentence of §2.2, GPS24a lines 2506–2508, R04), the others are independent (closest after it: the one-line definition of an inclusion of sectors in §3.2, nine words, fixed by the mathematics); largest share GPS24a, 70 of 269 locators; contents compared with GPS24a (Sections 1–14: results, foundations, cobordisms, linking disks, exact triangle, products, Künneth, generation, stopped inclusions, pushouts, sectorial hypersurfaces, descent): independent.

**Research link:** the layers state the vocabulary in which Ganatra–Pardon–Shende (2020, 2024) prove stop removal, the Künneth embedding, sectorial descent and `Perf W(T*M, Λ)^op ≃ Sh_Λ(M)^c`, and in which Nadler–Shende (2020) and Côté–Kuo–Nadler–Shende (2022) define microsheaves and perverse microsheaves; rests on the README's cited remarks and on those texts, which I read.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The wrapped category of an open Liouville sector is defined nowhere, so `W(T*M, Λ)` of the first consumer's theorem has no provider when `M` is not compact, and §3.3 uses the same undefined object.

   The first line of "Downstream consumers" states GPS24b Theorem 1.1 "for a real-analytic `M`" and says its roadmap consumes Layers 1–6 and 9–10. A reader who sets out to write that statement finds no `W(T*ℝⁿ, Λ)`: §6.5 defines `W(X, 𝔣)` for a stopped Liouville manifold or sector, the third Check of §1.1 shows that `T*ℝ` is not a Liouville manifold, and `T*ℝ` has no boundary and is not of finite type, so it is not a sector of §3.1 either. Instance: `M = ℝ`, `Λ = ∅`; the theorem's left side is `Perf W(T*ℝ)^op` and Layer 6 gives it no meaning. The source treats exactly this case separately: GPS24b §5.2 (GPS24b lines 1392–1423) says that `T*M` for a possibly non-compact `M` is an open Liouville sector, exhausted by the `T*M_p` for compact codimension-zero `M_p ⊆ M`, and defines `W(T*M, Λ)` as the localization at continuation elements of a directed category built from Lagrangians in the exhausting sectors (GPS20 §3.8; GPS24a Remark 2.33 for the stopped case). The design defines open Liouville sectors in §3.1 (from GPS20 Remark 2.8) and stops there. The same gap is inside the roadmap: §3.3 says that the wrapped category of a sector with corners "is defined as that of its smoothing, or of its interior", and the interior is an open sector (GPS24a §12.3 and Remark 2.33), so the second alternative refers to nothing in Layer 6.

   The smallest change: add to §6.5, or as a section after §6.7, the definition of `W(X, ∂∞X, 𝔣)` for a stopped open Liouville sector, in the roadmap's own words: branes are branes of the exhausting sectors, the directed category is formed over wrapped copies as in §6.5, and one localizes at the continuation elements of positive isotopies inside the exhausting sectors that avoid `𝔣` (GPS20 §3.8; GPS24a Remark 2.33; GPS24b §5.2), with the well-definedness cited. Two Checks pin it: for a Liouville sector `X` the category of its interior is quasi-equivalent to `W(X)` (cited, GPS24a §12.3), and for `M` closed `T*M` is its own exhaustion and the definition is §6.5's. Then let the consumer's line and §3.3 cite that section. Tested on the instance: `T*ℝ = ⋃ T*[−k, k]`, each `T*[−k, k]` a sector by the second Check of §3.1, so `W(T*ℝ)` is defined and contains the cotangent fibres.

2. **F02** (P2) GiP17 §6.2 compares the handle model with Stein Lefschetz fibrations, not with the exact Morse fibrations of the first model, so "the two models agree up to deformation" is not what the cited source proves.

   §8.1 gives two models: Seidel's exact Morse fibrations over a surface (Sei01 §§(2a)–(2b)) and the handle model, and then "Cited fact: the two models agree up to deformation (GiP17 §6.2, Definition 6.4)". An implementer of a consuming roadmap would take from this that a total space built from an exact Morse fibration may be replaced by handle attachment along its vanishing cycles on the authority of GiP17. GiP17 Proposition 6.2 (GiP17 lines 869–878) says: for a Stein Lefschetz fibration `π : V → D²` there is an abstract Weinstein Lefschetz fibration whose total space is deformation equivalent to the Weinstein domain of the smoothed `V`, with central fibre a regular fibre and vanishing cycles obtained by parallel transport. Its hypothesis is a holomorphic fibration with a `J`-convex function (GiP17 Definition 6.4, lines 905–920), over the disc. Seidel's fibrations are over any oriented surface with boundary, carry only a closed fibrewise-nondegenerate two-form with a primitive, and are holomorphic only near the critical points (Sei01 lines 92–103); GiP17 does not treat them. Definition 6.4 is the definition of the total space for a Stein Lefschetz fibration, not a comparison. GPS24a footnote 5 refers to GiP17 §6.2 only "for a comparison with other models".

   The smallest change, in §8.1 and in the statement of target 8.1 in the plan: "Cited fact: for a Stein Lefschetz fibration over the disc, the Weinstein domain of the total space is deformation equivalent to the handle model on a regular fibre and the vanishing cycles of a system of disjoint paths (GiP17 Proposition 6.2)." If the comparison with exact Morse fibrations is wanted as well, it needs its own locator.

3. **F03** (P2) In the fourth Check of §1.1 the sentence "a point with `s` below the minimum of `s` on a compact `X₀` never enters `X₀`" is false for the definition the section states; the symplectization fails to be a Liouville manifold for another reason.

   §1.1 defines a Liouville manifold by "every point of `X` enters `X₀` under its flow `φ_t`" and identifies this with `TauCeti.IsLiouvilleCompletion`, whose field reads `∀ x, ∃ t, flowOf Z t x ∈ W` with `t` of either sign (`TauCeti/Geometry/Symplectic/Liouville/Completion.lean`). For `Z = ∂_s` on `ℝ × Y`, take the compact set `X₀ = [0, 1] × Y`: the point `(−5, y)` has `s` below the minimum and enters `X₀` at time `t = 5.5`. So the reason given is false, and an implementer who writes this Check against the library predicate cannot prove the step. The conclusion is true, by the other half of the definition: a Liouville domain has its Liouville field pointing outward along the boundary, and at a point of a compact `X₀` where `s` is minimal, which is a boundary point, `∂_s` does not point out of `X₀`. (The sentence would be true if "enters" meant "under the backward flow", as in HS26 §2.3, where `W = U ⊔ ⋃_(t≥0) f_t(∂U)`; the section and the library do not say that.)

   The smallest change: replace the last sentence of the Check by "No compact `X₀ ⊂ ℝ × Y` is a Liouville domain for it: at a point of `X₀` where `s` is smallest, a boundary point, `Z = ∂_s` does not point outward." The matching test of target 1.1 in the plan follows. Tested on the instance: `[0, 1] × Y` has `∂_s` pointing inward along `{0} × Y`, so it is excluded by the outward condition and not by the entering condition.

4. **F04** (P2) The definition of a Weinstein `k`-handle in §2.2 follows the sentence of GPS24a §5.2 clause by clause.

   The opening sentence of §2.2 and the sentence that defines a Weinstein `k`-handle at GPS24a lines 2506–2508 have the same three clauses in the same order (germ of a Liouville cobordism at a zero of `Z`; `Z` gradient-like near it; for a function with a Morse critical point of index `k`), and share runs of 11, 7, 6 and 9 consecutive words, about 33 of the sentence's 40. The roadmap is published under the project's licence, and this sentence is the source's expression with a few words exchanged. The rest of the section (the standard model, cores and cocores, coupled handles) is in the roadmap's own words.

   The smallest change is to say it from the roadmap's own objects, for example: "Let `p` be a zero of the Liouville field `Z` of a `2n`-dimensional Liouville cobordism, and suppose that on a neighbourhood of `p` there is a function `φ`, Morse at `p` with index `k`, for which `Z` is gradient-like in the sense of §2.1. The germ of the cobordism at `p` is a **Weinstein `k`-handle**; necessarily `0 ≤ k ≤ n`, since the stable manifold of `p` is isotropic (GPS24a §5.2)."

**Summary.** All six findings, eight small corrections and two format notes of the previous round are repaired, and the repaired passages hold up under recomputation. Four new points need changes: the wrapped category of an open Liouville sector, which the first consumer's theorem and §3.3 both use, is defined nowhere; the comparison of the two Lefschetz models in §8.1 is cited to a source that proves it for Stein Lefschetz fibrations only; one Check of §1.1 argues from a sentence that is false for the definition the section states; and the definition of a Weinstein handle in §2.2 follows its source's sentence clause by clause. There are six small corrections and no format note, none blocking.

## C01 — The abstract Floer setup is GPS24a Definition 2.9, not Definitions 2.8 and 2.10.

§6.2 cites "GPS24a Definitions 2.8, 2.10" for the set of Lagrangians, composable tuples, the modules `CF` and the Floer data. In the arXiv version the manifest records (v4), that list is Definition 2.9 (GPS24a lines 1233–1262); Definition 2.8 is the directed category `O_P` of a map from a poset (line 1205), which §6.5 uses, and Definition 2.10 is the Donaldson–Fukaya pre-category (line 1311). Cite 2.9 in §6.2, in the locator of target 6.2 of the plan and in the manifest's locator list.

## C02 — GPS20 Definition 2.45 defines almost complex structures of contact type, not bounded geometry.

§6.2 says "bounded geometry in the sense of GPS20 Definitions 2.42 and 2.45". Definition 2.42 is bounded geometry (GPS20 line 1164); Definition 2.45 is the contact-type condition `dr = λ ∘ J` (line 1226). GPS24a itself cites "Definition 2.42 and Lemma 2.43", and Lemma 2.44 for families (GPS24a lines 1828–1830). Write "GPS20 Definition 2.42, with Lemmas 2.43–2.44", here, in the plan's variant of 6.2 and in the manifest.

## C03 — The handle description of the linking disk in §6.6 leaves out the condition that determines the Lagrangian.

"The Lagrangian through the index-`ℓ` zero of a cancelling pair of coupled `(ℓ, ℓ)` and `(ℓ + 1, ℓ + 1)` handles … transverse to `Λ`" does not single out a Lagrangian: many Lagrangians through the zero are transverse to `Λ`. GPS24a §5.3 (lines 2572–2579) takes, at either of the two handles and for any `0 ≤ ℓ < n`, the Lagrangian through the critical point that is transverse to `Λ` and on which the Morse function has a critical point of index zero. Add "on which the function has a critical point of index `0`" and "at either handle".

## C04 — CKNS Corollary 4.25 is not about independence of the embedding.

§10.2 cites "NS20 §9.1, after Remark 9.3; CKNS Corollary 4.25" for the independence of `μsh_(U;σ)` of the embedding and of the homotopy class of `σ`. The first locator states both (NS20 lines 1837–1846). Corollary 4.25 says that on a contractible contact manifold two Maslov data inducing the same grading give isomorphic sheaves, canonically up to non-canonical natural transformation (CKNS lines 811–813). Keep the NS20 locator for the sentence and, if the CKNS statement is wanted, state it as what it is.

## C05 — The unit planned for EnhancedDerivedSheaves gives no route for "stalks detect equivalences", and E2.7 does not state the input.

The unit under "From TauCetiRoadmap.EnhancedDerivedSheaves" calls itself the companion of E2.7 and has neither a source nor a needs line. E2.7 states sheaves of spaces and the hypercomplete localization; it does not state that on a paracompact space of finite covering dimension every sheaf of spaces is hypercomplete, which is what makes stalks detect equivalences there. The reduction from `Cat∞` to spaces is short (the simplex `Δⁿ` is compact in `Cat∞`, so the cores of `Fun(Δⁿ, −)` commute with the filtered colimits that compute stalks) and NS20 Remark 6.1 gives exactly this reason. When the unit is written, give it a needs line (E0.5, E2.7) and either the locator NS20 Remark 6.1, which this README already uses, or the hypercompleteness statement as part of the unit.

## C06 — NS20 Lemma 9.1 is stated for a co-oriented contact manifold.

§5.3 says that a stable normal polarization "of a contact manifold `U`" is equivalent to a stable polarization of the contact distribution and cites NS20 Lemma 9.1, whose second half begins with a co-oriented contact manifold `(V, η)` (NS20 lines 1820–1822). Say "co-oriented", or say in a clause why the statement does not need it.

## Questions for the author

- §5.2, second "Prove" item: for an oriented `L` and data induced by `b ∈ H²(X; ℤ/2)`, the lifts of the `ℤ/2`-component are said to be relative spin structures in the sense of FukayaTheory FK1.1. Which of the two universal choices of orientation data that CKNS Remark 3.6 mentions (CKNS lines 333–341) is meant, and does the identification with FK1.1 depend on it? I did not read GPS24b §5.3 closely enough on this point to decide.
- The manifest says that the numbering of GPS20, GPS24a and GPS24b was checked against the published versions. I could read only the arXiv versions; do the published GPS24a numbers of Definitions 2.8–2.10 agree with arXiv v4?

## Adversarial table

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §1.1 Liouville manifold, fourth Check | `ℝ × Y`, `X₀ = [0, 1] × Y`, point `(−5, y)` | `φ_(5.5)(−5, y) = (0.5, y) ∈ X₀`; at `{0} × Y` the field `∂_s` points inward | reason false, conclusion true | R03 |
| §1.1 `ℂⁿ`, `T*ℝ` | radial `Z`; zero section of `T*ℝ` | `φ_t(z) = e^(t/2) z`; zero section fixed pointwise and non-compact | true | none |
| §1.2 line `{y = 1}` in `ℂ` | `λ = ½(x dy − y dx)` | `λ` restricts to `−½ dx`; `Z = ½(x ∂_x + ∂_y)` at `(x, 1)` | true | none |
| §1.3 `[Z, X_I] = (α − 1) X_I` | `I = y` on `ℂ` | `X_y = ∂_x`, `[Z, ∂_x] = −½ ∂_x`; general: `ι_([Z, X_I]) ω = L_Z dI − dI` | true | none |
| §1.4 positivity | rotation of `iℝ` in `ℂ`; cosphere bundle of `ℝ` | contact form `½ dθ`; `dx` at `p = +1`, `−dx` at `p = −1` | true | none |
| §1.5 stratified ⇒ mostly Lagrangian (repaired) | axes in `ℂ`; two same-dimensional strata, one accumulating on the other | strata `{0}` (dim 0) and four rays; lower part `{0}` closed; a top stratum `S` misses the closure of the others, so it is open in their union; the accumulating pair violates the closure condition | true with the condition | none |
| §2.1 skeleton of a Weinstein manifold (headline) | flow line from `q′` to `q` | the closure of `W^s(q)` adds `W^s(q′)` only for `q′ → q`; if `q′` has index `n`, `W^u(q′)` contains a trajectory converging to `q ∉ W^u(q′)`, so it is not closed | true with the properness hypothesis | none |
| §2.1 Checks | `ℂⁿ`, `φ = ǀzǀ²`; `T*S¹` with `Z = ε sin θ ∂_θ + p(1 − ε cos θ)∂_p`; `φ = ǀzǀ⁴` | `dφ(Z) = r²`, `ǀZǀ² = r²/4`, `ǀdφǀ² = 4r²`, `δ ≤ 4/17`; `ι_Z(dp ∧ dθ) = p(1 − ε cos θ)dθ − ε sin θ dp = p dθ − ε d(p sin θ)`, `dφ(Z) = p²(1 − ε cos θ) + cε sin²θ`; `Z(r⁴) = 2r⁴ < δ r²/4` for small `r` | true | none |
| §2.2 standard handle and Check | `Z_k`; `Z = 2x∂_x − y∂_y` | `−½ + 3/2 = 1`; `λ = 2x dy + y dx`, `dλ = dx ∧ dy`, `d(x² − y²)(Z) = 4x² + 2y²` | true; wording | R04 |
| §3.1 sector (repaired) | `T*[0, 1]` at `q = 0`; half-plane with `λ + dg` | `ω(∂_q, −∂_p) = 1`, `d(−p)(−∂_p) = 1`, `Z(−p) = −p`; `X_g = ∂_x` near `0`, field `Z + ∂_x` inward at `x = 0` | true | none |
| §3.4 product (repaired) | straightened factors; half-plane with `I = y + g` | `Z(I ∘ pr₁) = (Z_X I) ∘ pr₁ = I ∘ pr₁`; `Z_X I − ½ I = Z_X g − ½ g ≠ 0` on the support | true; agrees with GPS24a Remark 12.13 | none |
| §4.1 stopped inclusions | identity `(X, 𝔣) → (X, 𝔣′)`; `(X, ∅) → (X, 𝔣)` | condition `𝔣′ ⊆ 𝔣`; second needs `𝔣 ⊆ ∅` | true; GPS24a line 262 | none |
| §4.2 relative skeleton | `ℂ`, `𝔣 = {e^(iθ₀)}`; `𝔣 = ∅` | closed ray; `𝔠_X`, compact; with `𝔣 ≠ ∅` the set contains a non-compact trajectory | true | none |
| §4.3 product stop | `𝔤 = ∅`, `Y = ℂ`; both empty | `(𝔣 × {0}) ∪ ∅ ∪ ∅`; `∅` | true; GPS24a (1.5) | none |
| §5.1 Maslov coverings | `N = 2`; `S²` | `2c₁ ≡ 0` mod 2; `2c₁ = 4`: zero mod 4, nonzero in `ℤ` | true; Sei00 Lemma 2.2 | none |
| §5.2 `ℤ`-graded, not orientable (repaired) | zero section of `T*K`, `K` a Klein bottle; even `n` | `det(Λ ⊗ ξ) = det Λ ⊗ ξ^(⊗n) = det Λ` for `n` even; `det TK ⊗ det T*K` trivial, `w₁(TK) + w₁(T*K) = 0`, `w₁(TK) ≠ 0` | true | none |
| §6.3 continuation elements | concatenation `L₀ ⇝ L₁ = L′₀ ⇝ L′₁` | `c(L_t) ∈ HF(L₁, L₀)`, `c(L′_t) ∈ HF(L′₁, L₁)`, composite in `HF(L′₁, L₀)` | true | none |
| §6.4 `HW` and stop removal | `𝔣 ⊆ 𝔣′` | wrappings avoiding `𝔣′` form a subcategory of those avoiding `𝔣`; map `HW_(𝔣′) → HW_𝔣` | true | none |
| §6.5 `W(X, 𝔣)` | `X = T*ℝ`, `𝔣 = ∅` | not a Liouville manifold (§1.1), no boundary: outside the domain of the definition | no definition | R01 |
| §8.1 comparison of models | Stein Lefschetz fibration over `D²`; exact Morse fibration over a surface | GiP17 Proposition 6.2 covers the first only | overclaim | R02 |
| §8.2 `z³ − 3z` | critical values; fibre over `0`; real paths | `f(1) = −2`, `f(−1) = 2`; `{0, ±√3}`; `z³ − 3z + 2 = (z − 1)²(z + 2)`, `z³ − 3z − 2 = (z + 1)²(z − 2)`; cycles `{0, √3}`, `{−√3, 0}` | true | none |
| §9.1 sections with support | `k_ℝ`, `{0}`; `{x ≤ 0}`; `k_((0,∞))` | `fib(k → k²) = k[−1]`; `fib(k → k) = 0`; `fib(0 → k) = k[−1]` | true | none |
| §9.2 microsupport | `k_([0,∞))` at `0` | `φ = x`: `k`; `φ = −x`: `fib(k → k) = 0`; so `ξ ≥ 0` | true | none |
| §9.4 inertia index (headline) | `φ = ∓x²/2`; `(ℝe₀, ℝe₁, ℝ(e₀ + e₁))` | `q = ab + bc − ca`: matrix with trace `0`, determinant `−2` before halving, eigenvalues `½, ½, −1`, `τ = +1`; `q = ab − bc − ca`: eigenvalues `1, −½, −½`, `τ = −1`; Leray: `e₁ = −e₀ + (e₀ + e₁)`, `T(c e₁) = c e₀`, `½σ(c e₁, c e₀) = −c²/2` | true | none |
| §9.4 alternation, radical, parity (repaired) | swap `λ₁ ↔ λ₂`; `(a, b, c) ↦ (b + c, a + c, a + b)`; `λ₁ = λ₃ ≠ λ₂`, all equal (`n = 1`) | `σ(x₂, x₁) + σ(x₁, x₃) + σ(x₃, x₂) = −q`; `x₂ − x₃ = c − b ∈ λ₁`, `x₃ − x₁ = a − c ∈ λ₂`, `x₁ − x₂ = b − a ∈ λ₃`; `τ = 0 ≡ 1 + 1`, `τ = 0 ≡ 1 + 3` | true | none |
| §9.5 microstalk (headline, repaired) | zero section, `φ = Σ x_i²/2`; `k_([0,∞))` at `(0, ξ)`; `k_N` of codimension `c` | `τ = −n`, `d_p = 0`, shift `0`; `τ = 0`, `d_p = 1`, shift `0`; `τ = c − n`, `d_p = c`, shift `0`; parity `τ_φ ≡ n + d_p + 0 + 0` | true | none |
| §10.2 Maslov data | `C = D(ℤ)` | `Pic = ℤ × B(ℤ/2)`, `B²Pic = B²ℤ × B³(ℤ/2)`; GPS24b (5.5)–(5.6) | true | C04 |
| §10.3 canonical datum (repaired) and normalization | `Sp`; `k_N[dim_ℂ N]` | `π₀ = π₁ = π₂ = 0`; `τ_(≤3)B(U/O) = B(τ_(≤2)(U/O))` as in CKNS Definition 3.5; `μ_p = k[dim N]`, `ω⁻¹ = k[dim N + c] = k[dim X]` | true | none |
| §10.4 perverse microsheaves | `k₀` on `ℂ`; line in `ℂ²` | `d_p = 2`, `ω⁻¹ = k[1]`, after `[−1]`: `k`; `ω⁻¹ = k[2]`, after `[−2]`: `k` | true | none |
| Planned unit: functors with two entries | `k + l = 1`; coderivation | degree `0`; `(b ⊗ 1 + 1 ⊗ b)² = b² ⊗ 1 + 1 ⊗ b² = 0`, the cross terms cancelling by the Koszul sign | true | none |
| Planned unit: `Cat∞`-valued sheaves | stalks | `Δⁿ` compact in `Cat∞`, so cores of `Fun(Δⁿ, −)` commute with filtered colimits; the statement reduces to sheaves of spaces | true given hypercompleteness | C05 |

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §6.5 | DGAInfinity §5.2 | yes, on main | yes: twisted objects of an `A∞` category with strict identities (Keller's form), cones | `O` is strictly unital (GPS24a Definition 2.8) |
| §6.5, §6.7 | DGAInfinity §§2.3, 7.3 | yes, on main | yes: `A∞` categories and functors; quotients of strictly and cohomologically unital categories by full subcategories | |
| §7.1 | DGAInfinity §§2.3–2.4 | yes, on main | yes | |
| §7.1, contracts | DGAInfinity §2.5 | not on main: Layer 2 ends at §2.4 and no text of DGAInfinity uses the id | stated in this README's contracts as the unit to be added; rests on Conventions item 8 and §0.2, both on main | planned addition |
| Downstream consumers | DGAInfinity §5.5 | yes, on main | yes: `Perf(C)` is the compact objects of `D(C)` | |
| Downstream consumers | EnhancedDerivedSheaves E0.8 | yes, on main | yes: `κ`-compact objects | |
| Conventions, §9.1 | EnhancedDerivedSheaves E1.3, E1.4 | yes, on main | yes: the enhanced derived category with its stability statement; enhanced pullback and pushforward | |
| §10.1 | EnhancedDerivedSheaves E0.5, E2.7 | yes, on main | yes: `Cat∞`; sheaves of spaces | |
| §10.1, contracts | EnhancedDerivedSheaves E2.10 | not on main: Layer E2 ends at E2.9 | stated in this README's contracts as the unit to be added | planned addition; C05 |
| §10.1 | GeneralizedCohomology §2.11 | yes, on main | yes: quotient of a small stable category by a full stable subcategory, universal property, mapping formula | |
| Conventions, §9.1 | TopologicalSheafCohomology §0.1; Hyperfunctions §0.1 | yes, on main | yes by their headings (constant-ring adapter; supported cohomology) | Hyperfunctions for comparison only |
| §9.5 | CotangentLagrangian §1.2 | yes, on main | yes: Liouville and canonical forms | |
| §§1.2–1.4, 2.2–2.3, 4.1, 5.3, 6.6, 8.1, 10.2–10.3 | ContactGeometry §§1.2, 2.2, 3.2, 4.1, 4.3, 5.1, 5.3, 5.4, 5.6, 6.4 | yes, on main | each section exists with the subject cited; §5.6 opened (unit cosphere bundles and conormals) | |
| §2.1 | HeegaardFloer §1.0a; MorseTheory §§1.2, 3.2; CerfTheory §3.1 | yes, on main | yes; CerfTheory §3.1 opened (gradient-like fields) | |
| §§6.1–6.3 | HeegaardFloer §§4.1, 5.1, 5.2 | yes, on main | yes: §5.1 opened, compact exact Lagrangians in a finite-type completion and the proper cylindrical exact-pair sector | |
| §§5.2, 6.2–6.3, 6.5, 8.2 | FukayaTheory FK1.1, FK2.1, FK2.1a, Layer 9 | yes, on main | yes by headings; its scope lists wrapped categories as a separate theory | |
| §6.2 | HamiltonianFloerOperations §2.2 | yes, on main | yes by heading | |
| §§2.2, 3.5; 5.1–5.2, 10.2 | GeometricTopology §1.3; CerfTheory §3.2; CharacteristicClasses §3.2; AlgebraicTopology §§8.8, 8.8c | yes, on main | yes by headings | |
| Conventions, §§1.1, 1.3, 3.1, 3.5, 8.1 | DGFloer §§6.0, 6.2, 6.3 | yes, on main | yes by headings | |
| §10.4 | EtaleDualityAndPerverseSheaves §2.1 | yes, on main | yes: the abstract heart | |
| Scope | RealAnalyticGeometry | yes, on main | named as a non-owner: its opening says subanalytic sets are not part of it | not a supplier |

The direction check:

    candidate: WrappedFukayaCategoriesDictionary is not in the merge order yet; checked as if placed after EmbeddedContactHomologyDictionary (the intake inserts it when its design is accepted)
    depcheck: 31 roadmaps, 124 edges, 0 problem(s)

No upward or cyclic edge; every supplier is a roadmap on main.

## Verified sound

- Repairs of the previous round, each checked in the text.
  - F01, repaired: §3.1 now asks for a field "tangent to `∂X` outside a compact set", says that over a compact set it "may be transverse to `∂X`, and it is then not complete", and has the half-plane with `λ + dg` as a Check.
  - F02, repaired: the first step of §3.4 is "straighten `X` and `Y`: … a defining function satisfies `Z I = I` on all of its domain", the cited fact is "for straightened factors", and the Check is relabelled; this is GPS24a Lemma 12.12 and Remark 12.13 (lines 4698–4737).
  - F03, repaired: the Check of §5.2 now reads "A `ℤ`-graded Lagrangian need not be orientable", with the obstruction `w₁(TL) + w₁(ξ|_L)`. The author's reading of Sei00 Example 2.7 through `det Λ ⊗ ξ_x` is right (see Source issues).
  - F04, repaired: §1.5 defines "stratified by isotropic submanifolds" with the condition that "the closure of each stratum meets the other strata only in strata of strictly smaller dimension", proves the claim and adds the negative control.
  - F05, repaired: alternation and parity are "Prove" items of §9.4 with proofs; the microstalk is "computed with `φ`", the independence is "Cited fact, not a target", and the Summary's third bullet claims only integrality and the zero-section value.
  - F06, repaired, with the remaining clause raised as R01: the consumer's line names DGAInfinity §5.5 and EnhancedDerivedSheaves E0.8, and the Scope says "Subanalytic geometry is outside this roadmap".
  - C01–C08, N01, N02: applied as the repair report says; I read each passage (§6.4 and §6.5 for C01, §3.2 for C02 with the field `mapsTo_interior` at the pin, §2.1 for C03, §8.2 for C04, the DGAInfinity unit for C05, §10.3 for C06 against CKNS Lemma 3.7, Definitions 3.5 and 3.8 and Corollary 1.3, §3.3 for C07, §6.5 for C08). No "planned addition" wording remains.
- Principles: no route-specific shortcut, no re-planned roadmap, no upward or cyclic supply, no computational algorithm. The research theorems are cited remarks. The README holds no gap token and no contract wording; the two statements meant for suppliers are placed at the ends of DGAInfinity Layer 2 and EnhancedDerivedSheaves Layer E2, both on main, with the next free ids (§2.5 after §2.4; E2.10 after E2.9), and neither id is used anywhere in those READMEs as a section of their own.
- Library names: all 36 declarations of the supplier contracts resolve at the pins in the files named. Opened in full: `TauCeti.IsLiouvilleCompletion` (the entering condition is `∃ t` of either sign; it extends `IsLiouvilleDomain`), `TauCeti.IsExactLiouvilleEmbedding` (six fields, among them `mapsTo_interior`), `QuadraticForm.sigPos_add_sigNeg_add_radical` (finite dimension over the ordered field; `sigPos`, `sigNeg` declared before the namespace opens), `TauCeti.TotallyRealLoop.maslovIndex` (degree of the loop of Maslov phases).
- Sampled targets (15): 1.1, 1.2, 1.4, 2.2, 3.4, 4.1, 4.2, 5.1, 6.2, 6.4, 8.1, 8.2, 9.4, 10.2, 10.3, each read against its sources. Sound as cited: 1.2, 1.4, 3.4, 4.1, 4.2, 5.1, 6.4, 8.2, 9.4, 10.3. With remarks: 1.1 (R03), 2.2 (R04), 6.2 (C01, C02), 8.1 (R02), 10.2 (C04). The author flagged no locator as unverified apart from KS90.
- Locators opened this round and found correct: HS26 §2.3 (lines 452–494) and Remark 1.4; GPS20 Examples 2.2–2.3, Lemma 2.21 and its proof, Remarks 2.8, 2.16, Definitions 2.14, 2.17, 2.33, 2.42, 3.22, 3.25, Lemmas 3.26–3.27, Propositions 3.19, 3.23; GPS24a §§1.1–1.3 with (1.2)–(1.3), (1.5), (1.8)–(1.9), footnotes 4–5, §2.1, Definitions 2.11, 2.15, 2.25, 2.31, 2.34, 2.36, 2.38, 2.41, Lemma 2.16, Lemma-Definition 2.28, (5.4)–(5.5), §5.3, Lemma 7.2, Definition 8.19, Proposition 8.20, Lemma 12.12, Remarks 12.13, 12.15, Definition 12.14, Example 12.16; GPS24b Theorem 1.1, §5.2, Remark 5.2 with (5.4)–(5.6); Sei00 §2b (b)–(c), Lemmas 2.2–2.3, Examples 2.7, 2.10; Sei01 §§(2a)–(2b), (5b), (6a); GiP17 Definitions 1.8–1.9, 6.3–6.4, Proposition 6.2; Syl19 Definitions 2.3, 2.5; AS10 §3; Gui23 (1.4.3), the opening of §10.5, the proof of Lemma 10.6.1; NS20 §6 and Remark 6.1, §9.1, Lemma 9.1, Definitions 9.2, 9.4, Remark 9.5, Definitions 10.16, 10.18, Theorem 10.17; CKNS Theorem 1.1, Corollaries 1.2–1.3, Definition 1.4, Lemma 3.7, Definitions 3.5, 3.8, Theorem 4.22, Definitions 4.23–4.24, Corollary 4.25, Definition 6.12, Theorem 6.13; Eli18 (L1); Lyu15 §§0.25, 2.6 and (0.10) by their headings.
- Completeness: every layer has its dependencies and every section a needs line; every theorem has a locator. The organisation is the roadmap's own (geometry at infinity, Weinstein structures, sectors, stops, gradings, the category, products, Lefschetz fibrations, then the sheaf strand), and the order is forced by the needs lines of Layers 3–7 and 9–10. A design has no Lean file: nothing was elaborated (this lane does not elaborate) and no padding probe applies.
- Headline statements: the skeleton of a Weinstein manifold (§2.1), the inertia index as the signature of the Leray form (§9.4), the integrality and zero-section value of the microstalk (§9.5); each recomputed in the table above.
- Downstream use: GPS24b Theorem 1.1 (from the first line of "Downstream consumers"), 8 clauses: real-analytic `M` → Mathlib manifolds; subanalytic closed isotropic `Λ` → declared outside the roadmap, no owner on main or in an open roadmap; `W(T*M, Λ)` → §6.5 for `M` closed, none otherwise (R01); `Perf` → DGAInfinity §5.5; opposite → DGAInfinity §2.3; `Sh_Λ(M)` → §9.3; compact objects → EnhancedDerivedSheaves E0.8; linking disks and microstalks → §§6.6, 9.5.
- Downstream use: GPS24a Theorem 1.20, 6 clauses: stops `𝔣 ⊆ 𝔤` → §4.1; `𝔤 ∖ 𝔣` mostly Legendrian → §1.5; pushforward → §6.7; quotient by a set of objects → DGAInfinity §7.3; linking disks → §6.6; the critical part → §1.5.
- Downstream use: CKNS Theorem 6.13, 5 clauses: complex contact `V` of dimension `2n − 1` → §10.3; `μsh` with the canonical datum → §§10.2–10.3; complex analytic Lagrangian support → §10.4; the two subcategories → §10.4; t-structure and heart → EtaleDualityAndPerverseSheaves §2.1.
- Duplication by object: searched main and the open roadmaps for microsupport, Liouville sectors, wrapped Fukaya categories, functors with two or several entries, sheaves of ∞-categories and subanalytic sets; none is stated elsewhere (LogicAndDefinabilityInNumberTheory has globally subanalytic sets of `ℝⁿ` only; RealAnalyticGeometry excludes subanalytic sets).
- Overlap check: read ContactGeometry, CotangentLagrangian, FukayaTheory, DGFloer (on main), EmbeddedContactHomologyDictionary and GaugeQuiltFieldTheory (open); symplectization and Liouville collars → ContactGeometry §§4.1, 4.3, cited; Liouville domains and completions → DGFloer §6.2 and Tau Ceti, cited; compact branes → FukayaTheory, cited, whose scope names wrapped categories as a separate theory; fourfold Maslov covers in GaugeQuiltFieldTheory are hypotheses on its own data; open book decompositions → this roadmap §2.3 (EmbeddedContactHomologyDictionary names them as belonging to a later roadmap and states none); nothing else shared.
- Source independence: 14 passages compared with 9 sources; one follows its source (the Weinstein handle sentence of §2.2, GPS24a lines 2506–2508, R04), the others are independent (closest after it: the one-line definition of an inclusion of sectors in §3.2, nine words, fixed by the mathematics); largest share GPS24a, 70 of 269 locators; contents compared with GPS24a (Sections 1–14: results, foundations, cobordisms, linking disks, exact triangle, products, Künneth, generation, stopped inclusions, pushouts, sectorial hypersurfaces, descent): independent.
- Research link: the layers state the vocabulary in which Ganatra–Pardon–Shende (2020, 2024) prove stop removal, the Künneth embedding, sectorial descent and `Perf W(T*M, Λ)^op ≃ Sh_Λ(M)^c`, and in which Nadler–Shende (2020) and Côté–Kuo–Nadler–Shende (2022) define microsheaves and perverse microsheaves; rests on the README's cited remarks and on those texts, which I read.

## Not verifiable

- KS90 is recorded as uncertified and was not read: Definition 5.1.2, Theorem 6.1.2, Proposition 7.5.3 and Theorem A.3.2 are taken through Gui23's restatements. Alternation and parity no longer depend on it (they are proved in §9.4).
- The published versions of GPS20, GPS24a, GPS24b, CKNS, GS26 and HS26 were not read; locators were checked in the arXiv versions the manifest records.
- GS26 §§1 and 8.3 and GPS24a §§8.1–8.3 with (8.12) were not opened this round; GPS24b §5.3 was read only for Remark 5.2.
- Supplier sections marked "by headings" in the table were resolved by heading, not read in full.
- Automatic checks set aside as false positives: the report that EnhancedDerivedSheaves has no E2.10 is correct and expected, since E2.10 is the unit this design plans to add; it is not a broken citation.

## Source issues

- **Error** in Sei00 at Example 2.7: the source says the two-fold Maslov covering of a line bundle is given by orientations of the Lagrangian tensored with the line; it should be its determinant tensored with the line, since for even dimension the tensor product ignores the line; affects nothing.
- **Error** in HS26 at §2.3, the paragraph after the definition of a Weinstein manifold: the source says the boundary of a Weinstein manifold is connected, with no condition on the dimension; it should be for dimension at least four, since the cotangent bundle of the circle has two boundary circles; affects nothing.
- **Misprint** in NS20 at §6, the definition of the presheaf: the source writes the kernel of the quotient as sheaves microsupported in the complement of the open set inside the base manifold; it should be the complement inside the cotangent bundle; affects nothing.
- **Misprint** in Eli18 at §1, condition (L1): the source says the derivative of the Lyapunov function along the Liouville field is strictly larger than a multiple of the squared norm of the field; it should be at least that multiple, since both vanish at zeros; affects nothing.

## For the human reviewers

- Scope: the roadmap proves no research theorem by design; its targets are definitions and elementary facts, and the Floer-theoretic operations enter as hypotheses on data (README Summary and the opening of Layer 6). Whether such a dictionary is wanted is yours to decide.
- Not tested: KS90 is uncertified; the microsupport definition, Proposition 7.5.3 and the cocycle identity were checked only through Gui23's restatements.
- Licence: all fifteen read sources are arXiv copies recorded as open-repository; one sentence of §2.2 follows GPS24a §5.2 closely (R04); nothing else reused beyond locators.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "bcba7ce740acabd0be83317fe35335faa8598157", "job": "REV-DESIGN-WrappedFukayaCategoriesDictionary~2", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
