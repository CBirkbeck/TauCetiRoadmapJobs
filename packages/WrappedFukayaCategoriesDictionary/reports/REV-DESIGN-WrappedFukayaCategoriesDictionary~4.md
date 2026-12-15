<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/35114#issuecomment-7740362148 -->
Review (claude) of f129572

Verdict: accepted

**Source independence:** 20 passages compared with 12 sources (GPS20, GPS24a, GPS24b, Gui23, NS20, CKNS, HS26, Eli18, GiP17, Sei00, Sei01, Lyu15), none follows its source; closest: the definition of an inclusion in §3.2 (nine words), the exhaustion condition of §3.1 (eight) and "supported in an arbitrarily small neighbourhood of" in §7.1 (seven), each a condition that can be written one way; largest share GPS24a, 79 of 296 citations; contents compared with GPS24a (Sections 0–14): independent, since sectors with corners are Layer 3 here and Section 12 there, and the wrapped category is Layer 6 here and Section 2 there.

**Research link:** the layers state the vocabulary in which Ganatra–Pardon–Shende (2020, 2024) prove stop removal, the Künneth embedding, sectorial descent and `Perf W(T*M, Λ)^op ≃ Sh_Λ(M)^c`, and in which Nadler–Shende (2020) and Côté–Kuo–Nadler–Shende (2022) define microsheaves and perverse microsheaves; rests on the README's cited remarks and on those texts, which I read.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The design is accepted. The one finding and the three small corrections of the previous round are repaired, and the repaired passages (the cylindrization of §7.1, the stops of §4.1, the pushforward of §6.7 and the decorated posets of §6.8) agree with the sources at their locators and survive recomputation. The fifteen sampled sections were read against their sources and no stated result, Check or cited fact was found false. There are two small corrections and one format note, none blocking.

## C01 — Seidel's exact Morse fibrations are not restricted to compact bases.

§8.1 (and the statement and the hypothesis list of target 8.1 in the plan) defines an exact Morse fibration "over a compact oriented surface `S`". Sei01 §(2a) takes `S` a smooth manifold with boundary and §(2b) adds only "two-dimensional and oriented" (Sei01 lines 72 and 92); compactness is an extra assumption Seidel makes later for one construction (Sei01 line 186), and he then forms an exact Morse fibration over `S ∖ Σ` (Sei01 line 238), which the README's definition excludes. Drop "compact", or say that compactness of `S` is assumed where the relative invariants need it.

## C02 — `Sh_∅(M) = 0` holds for the empty subset of `T*M`, not for the empty subset of `S*M`.

§9.3 defines `Sh_Λ(M)` twice: for a conic `Λ ⊆ T*M`, and for `Λ ⊆ S*M` as `Sh` of `0_M ∪ ℝ_(>0) · Λ`. The second Check, "`Sh_∅(M) = 0`", is true in the first sense (`supp F = π(SS(F)) = ∅`) and false in the second, where `Sh_∅(M) = Sh_(0_M)(M)` is the category of the third Check (for `M = ℝ` it contains `k_ℝ`). The headline equivalence `Perf W(T*M, Λ)^op ≃ Sh_Λ(M)^c` uses the second sense, so a reader meets the ambiguity at the case `Λ = ∅`. Write "for the empty subset of `T*M`" in that Check and in the second Check of §10.1, and the Checks then say which convention they test.

## N01 — "Symplectic boundary" is GPS24a's name; GPS20 Definition 2.10 calls `F` the symplectic reduction.

In §3.1 the bold term is followed by the locator GPS20 Definition 2.10, which defines `F := (∂X)/C` and exactness of the boundary but not the name (GPS20 line 504); the name is in GPS24a §12.3, after Example 12.16 (GPS24a line 4761). Add that locator for the term.

## Repairs of the previous round

| previous remark | status | repaired passage |
|---|---|---|
| Finding on §7.1 (cylindrization) | repaired | "The **cylindrization** `L ×̃ K` is the image of `L × K` under an exact symplectic isotopy of `(X × Y, λ_X + λ_Y)` supported near infinity, in an arbitrarily small neighbourhood of the subset `(∂∞L × 𝔠_Y) ⊔ (𝔠_X × ∂∞K)`"; "If `λ_X|_L ≡ 0` and `λ_Y|_K ≡ 0`, that is, if both branes are conic … no perturbation is needed"; the instance is the fifth Check. Read against GPS24a §7.2 (lines 3017–3084), §8.3 (lines 3515–3518) and §1.2 (lines 326–328). Plan target 7.1 carries the same statement. |
| C01, Sylvan's stops | repaired | §4.1: "a stop in Sylvan's sense is a proper codimension-`0` embedding `σ : F × ℂ_(Re≤ε) → X` … and removing `σ(F × ℂ_(Re<0))` leaves a sector (GPS20 §2.8), so it gives a Liouville pair". GPS20 lines 940–948; Syl19 Definition 2.3 (lines 253–258) has `ℜ(z) ≥ −ρ`, Definition 2.5 (line 281) the narrow stop. |
| C02, (1.8) and (1.9) | repaired | §7.1: "`L ↦ L ×̃ T*_q[0, 1]`, for a sector `X` and an interior point `q`, of GPS24a (1.8), and `L ↦ L ×̃ iℝ` into `(X, 𝔣) × (ℂ, {±∞})`, for a stopped Liouville manifold, of GPS24a (1.9)". GPS24a lines 329–333. |
| C03, compatibility of the `X_p` | repaired | §6.8: "a projection `π_p` of a `Z`-invariant neighbourhood of `∂X_p` to `ℂ_(Re≥0)` … such that for `p ≤ p′` either `X_p` misses `∂X_(p′)` or `X_p = X_(p′)` and `π_p = π_(p′)`"; the same condition now stands in §6.7. GPS20 Convention 3.1 (lines 1297–1300) and §3.8 (lines 2362–2378). |
| Question on §10.3 | answered in the text | The third Check now derives `ω_p^(−1)(F) ≅ μ_p(F)[c]` from CKNS Corollary 5.11 for every `A_N` and the fact that an equivalence reflects isomorphism classes; see the table. |

The repaired patterns were looked for elsewhere: no other passage speaks of a compactly supported perturbation of a product; no other functoriality statement omits Convention 3.1 (§6.8's cited functors are those of GPS20 §3.8, which carries it); no other sentence calls an embedding a hypersurface.

## Adversarial table

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §1.1 skeleton; symplectization Check | `ℂⁿ`; `ℝ × Y` with `X₀ = [0, 1] × Y` | `φ_t(z) = e^(t/2) z`; at the minimum of `s` on `X₀` an outward `∂_s` would put `φ_(−t)(x) ∈ X₀` with smaller `s`; `(−5, y)` enters at `t = 5.5`, `s = 0.5` | true | none |
| §1.2 ideal boundary (sampled) | `{y = 1} ⊂ ℂ` | `Z = ½(x∂_x + ∂_y)` at `(x, 1)`; `λ` restricts to `−½ dx`, primitive `−x/2` | true; HS26 lines 468–476, GPS20 lines 355–362 | none |
| §1.3 `[Z, X_I] = (α − 1) X_I` | `I = y` on `ℂ` | `L_Z ι_(X_I) ω = α dI` gives `ι_([Z, X_I]) ω = (α − 1) dI`; `X_y = ∂_x`, `[Z, ∂_x] = −½ ∂_x` | true | none |
| §1.4 positive isotopies (sampled) | cosphere bundle of `ℝ`; `S¹ = ∂∞ℂ` | `λ = p dq` restricts to `dx` at `p = 1`, `−dx` at `p = −1`; `α(R_α) = 1` | true; GPS20 Definition 3.22 (line 1886) | none |
| §1.5 mostly Legendrian (sampled) | `n = 1`; two accumulating Legendrians; strata with the closure condition | a `0`-dimensional submanifold is discrete; the union of strata of dimension `< n` is closed because a limit of a stratum lies in it or in a smaller one; top strata are open in their union because `closure(S′) ∩ S = ∅` | true; GPS24a Definition 1.7, Example 1.9 (lines 354–393) | none |
| §2.1 Weinstein (sampled, headline) | `ℂⁿ`; `T*S¹` with `Z = ε sin θ ∂_θ + p(1 − ε cos θ)∂_p`; `φ = ǀzǀ⁴` | `δ ≤ 4/17`; `ι_Z(dp ∧ dθ) = p(1 − ε cos θ)dθ − ε sin θ dp = p dθ − ε d(p sin θ)`; `dφ(Z) = p²(1 − ε cos θ) + cε sin²θ`; indices `0` at `(0, 0)`, `1` at `(π, 0)`; `dφ(Z) = 2r⁴` against `δ r²/4`; a flow line from an index-`n` zero `q` to `p` puts `W^s(q)` in the closure of `W^s(p)`, excluded when the cocore of `q` is proper | true; HS26 lines 477–490, Eli18 (L1) line 59, GiP17 Definition 1.8, GPS24a lines 369–381 | none |
| §2.2 handles (sampled) | `Z = 2x∂_x − y∂_y`; (5.4); (5.5) with `k = n` | `λ = 2x dy + y dx`, `dλ = dx ∧ dy`, `dφ(Z) = 4x² + 2y²`; `−½ + 3/2 = 1`; `L_(n,n) = {y = 0}` is the stable subspace | true; GPS24a lines 2506–2533 | none |
| §3.1 sectors (sampled) | `ℂ_(Re≥0)`, `I = y`; `T*[0, 1]` at `q = 0`; `λ + dg` | `ω(∂_x, ∂_y) = 1`, `Z y = ½ y`, `X_y = ∂_x` inward here and `−∂_x` in GPS's sign; `ω(∂_q, −∂_p) = 1`, `d(−p)(−∂_p) = 1`, `Z(−p) = −p`; field `Z + ∂_x` near `0`; exactness: `λǀ_(∂X) = π*λ_F + dh` with `h` compactly supported iff `∫_C λ = 0` | true; GPS20 Definition 2.4, Lemma 2.5, Example 2.7, Remark 2.8, Definition 2.10 (lines 399–529) | N01 |
| §3.3 sectorial hypersurfaces (sampled) | `ℂ_(Re≥0)²` | `ω(∂_(y₁), ∂_(y₂)) = 0`, `Z y_j = ½ y_j`, `{y₁, y₂} = 0`; the proofs of Lemmas 12.1 and 12.4 use the lines `C_i` and the two conditions on `dI_i` only | true; GPS24a lines 4581–4617, 4739–4755 | none |
| §4.1 stops (repaired) | composition of inclusions; `(X, ∅) → (X, 𝔣)` | `(∂∞X)°` is open in `∂∞X″`, hence inside `(∂∞X′)°`, so `𝔣″ ∩ (∂∞X)° ⊆ 𝔣′ ∩ (∂∞X)° ⊆ 𝔣`; `𝔣 ⊆ ∅` fails | true | none |
| §4.3 product stop | `Y = ℂ`, `𝔤 = ∅`; `𝔤 = {±∞}` | `𝔣 × {0}`; `(𝔠_X × {±∞}) ∪ (𝔣 × ℝ)`, which is GPS24a (1.9) (line 331) | true | none |
| §5.1–5.2 gradings | `S²`; Klein bottle; `n` even in Sei00 Example 2.7 | `2c₁ = 4`; `det(Λ ⊗ ξ) = det Λ ⊗ ξ^(⊗n)`, so for even `n` the twist by `ξ` is lost; obstruction `2w₁(TQ) = 0` | true; Sei00 lines 185–233, 307–355; GPS24b Remark 5.2 (lines 1498–1535) | none |
| §6.2 Floer data (sampled) | — | Definition 2.9 (i)–(iv) and Definition 2.25 read: composable means mutually transverse with empty triple intersections; `π_X` holomorphic; GPS20 Definition 2.42 and Lemmas 2.43–2.44 are bounded geometry | as cited; GPS24a lines 1233–1250, 1618–1641; GPS20 lines 1164–1198 | none |
| §6.3 continuation | concatenation; `a ∈ HF(L₀, K)` | `c(L_t) : L₁ → L₀`, `a ∘ c : L₁ → K`; `c(L_t) ∘ c(L′_t) ∈ HF(L′₁, L₀)` | consistent with Conventions item 5 and §6.5 | none |
| §6.7 pushforward (repaired) | identity; stop removal | image equals `X′` with `π = π′`; a wrapping avoiding `𝔣` ends in `(∂∞X)° ∖ 𝔣`, disjoint from `𝔣′` | true; GPS20 Convention 3.1 | none |
| §6.8 open sectors (repaired) | one-element poset; `T*ℝ` | `P_(≤p) = {p}` finite; an open `X` has no boundary, so `X_p ⊆ X` meets no condition; the zero section consists of zeros of `Z` | true; GPS20 lines 2362–2424 | none |
| §7.1 cylindrization (sampled, repaired) | `L = {p = −sin q}`, `K = T*_0 S¹`; two conic fibres | restricted form `d(f_L(1 − φ_K) + f_K(1 − φ_L))`, compactly supported; `T(L × K) = ⟨∂_(q₁), ∂_(p₂)⟩` against `−∂_(p₁) + s∂_(p₂)`; rescaled points `((π/2, −1/s), (0, 1)) → 𝔠_X × ∂∞K`; `λǀ_L = 0` iff `Z ∈ (TL)^ω = TL` | true | none |
| §8.1 Lefschetz (sampled) | `z²`; `Σ z_j²` | roots `±√t → 0`; real sphere in `{Σ z_j² = 1}` | true; Sei01 lines 72–128, GiP17 lines 40–51, 95–106, 869–890, GPS24a footnote 5 | C01 |
| §8.2 `z³ − 3z` | paths `0 → ∓2` | `z³ − 3z + 2 = (z − 1)²(z + 2)`: `0, √3 → 1`; `z³ − 3z − 2 = (z + 1)²(z − 2)`: `0, −√3 → −1` | true | none |
| §9.1 sections with supports | `Z = {0}`, `{x ≤ 0}` on `ℝ` | `fib(k → k²) = k[−1]`; `fib(k → k) = 0`; `fib(0 → k) = k[−1]` | true | none |
| §9.2 microsupport (sampled) | `k_([0,∞))`, `k_((0,∞))` | `φ = x`: stalk `k`; `φ = −x`: `0`; for the open half-line `φ = −x` gives `k[−1]`, `φ = x` gives `0` | true; Gui23 Definition 1.2.1, properties (a)–(c), Example 1.2.3 (lines 486–523); GPS24b §4.3 and footnote 8 (lines 1031–1050) | none |
| §9.3 `Sh_Λ(M)` (sampled) | `Λ = ∅` in `T*M` and in `S*M` | `0`; local systems | true in the first sense | C02 |
| §9.4 inertia index (headline) | `φ = ∓x²/2`; Leray comparison; radical | `q = ab + bc − ca`: `(1, 1, 0)`, `(0, 1, 1)` eigenvalue `½`, third `−1`; `q = ab − bc − ca`: `(1, 1, −1)` eigenvalue `1`, others `−½`; `y = c e₁ = −c e₀ + c(e₀ + e₁)`, `z = c e₀`, `½σ(y, z) = −c²/2`; `x₂ − x₃ = c − b ∈ λ₁` | true; `lerayForm_mk` gives `½ B(y, z)` for `z ∈ L₀`, `y + z ∈ L₂` | none |
| §9.5 microstalks (headline) | `k_ℝ` at `(0, 0)`; `k_([0,∞))` at `(0, ξ)`; `k_N`; parity | `k[−1][1] = k = k[0]`; `τ = 0`, `d_p = 1`, shift `0`; `τ = c − n`, `d_p = c`, shift `0`; `τ_φ ≡ n + d_p + 0 + 0` | true | none |
| §10.2 Maslov data (sampled) | `C = D(ℤ)` | `Pic = ℤ × B(ℤ/2)`, `B²Pic = B²ℤ × B³(ℤ/2)` | true; NS20 lines 1801–1862, 2549–2595; CKNS lines 771–815 | none |
| §10.3 complex microstalks (sampled, repaired) | `n = 1`; `N = M`; `k_N[dim N]` | `Re(y dx) = y₁dx₁ − y₂dx₂`; `ω(A_M) = A`, shift `0 = ` codimension; `ω(k_N[dim N])[−n] = k[dim N + c − n] = k`; `ω(F) ≅ ω(A_N)` with `A = ω(F)[−c]` forces `F ≅ A_N` | true; CKNS lines 94–113, 164–196, 342–347, 1128–1133 | none |
| §10.4 perverse microsheaves (sampled) | `k₀` on `ℂ`; `k₀[1]`; a line in `ℂ²` | `d_p = 2`, `μ_p = k`, `ω = k[1]`, `[−1]` gives `k`; `k[1] ∉ C^(≥0)`; `k[1][1][−2] = k` | true; CKNS Definitions 1.4, 6.12, 6.15–6.16, footnote 6, Theorems 6.11, 6.13, 6.17 (lines 116–120, 1356–1447) | none |
| E2.10 unit | `core Fun(Δⁿ, −)` | limits and filtered colimits preserved; jointly conservative | true; NS20 Remark 6.1 (lines 1127–1160) | none |
| DGAInfinity §2.5 unit | `k + l = 1`; one object | degree `0`; Lyu15 §0.25 and (0.10) are the two-argument case (lines 526–555) | true | none |

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.1 | ContactGeometry §5.3 | yes, on main | yes: Legendrian submanifolds | |
| §4.1 | ContactGeometry §5.6 | yes, on main | yes: unit cosphere bundles and unit conormals | |
| §6.7 | DGAInfinity §2.3 | yes, on main | yes: `A∞` categories, `TauCeti.AInfinityFunctor`, strict functors | |
| §6.7 | DGAInfinity §7.3 | yes, on main | yes: quotients of cohomologically unital `A∞` categories by full subcategories | |
| §6.8 | DGAInfinity §§2.3, 7.3 | yes, on main | yes | as §6.7 |
| §7.1 | DGAInfinity §§2.3–2.4 | yes, on main | yes: functors, modules and bimodules | |
| §7.1 | DGAInfinity §2.5 | not on main: Layer 2 ends at §2.4 and no sentence of that README uses the id | stated in this README's contracts as the unit planned for the end of Layer 2 | planned addition |
| §2.5 unit | DGAInfinity Conventions item 8, §0.2, §2.3 | yes, on main | yes: the `A∞` convention; reduced and coaugmented tensor coalgebras and coderivations; `A∞` functors | |
| §10.1 | EnhancedDerivedSheaves E0.5, E2.10 | E0.5 yes; E2.10 not on main, Layer E2 ends at E2.9 | E0.5 yes: `Cat∞`; E2.10 stated in this README's contracts | planned addition |
| E2.10 unit | EnhancedDerivedSheaves E0.3, E0.5, E0.8, E2.7 | yes, on main | yes: cores and functor quasicategories; `Cat∞` and `Spaces`; compactness; sheaves of spaces and the hypercomplete subcategory | |
| §10.1 | GeneralizedCohomology §2.11 | yes, on main | yes: for a small stable `C` and a full stable subcategory `D`, the quotient `C/D` at maps with cofibre in `D` | |
| §10.3 | ContactGeometry §1.2 | yes, on main | yes: coorientations | |

The direction check:

    candidate: WrappedFukayaCategoriesDictionary is not in the merge order yet; checked as if placed after EmbeddedContactHomologyDictionary (the intake inserts it when its design is accepted)
    depcheck: 32 roadmaps, 125 edges, 0 problem(s)

No upward or cyclic edge. Every supplier is a roadmap on main.

## Verified sound

- Principles: no route-specific shortcut, no re-planned roadmap, no upward or cyclic supply, no computational algorithm, no machine path, pull-request number or source line number in the README, the plan or the manifest. The README holds no gap token and no contract wording. The two statements meant for suppliers are written as units for the ends of DGAInfinity Layer 2 and EnhancedDerivedSheaves Layer E2, with ids those layers have free, in the suppliers' generality, citing only locators the README gives.
- Sampled targets (15): 1.2, 1.4, 1.5, 2.1, 2.2, 3.1, 3.3, 6.2, 7.1, 8.1, 9.2, 9.3, 10.2, 10.3, 10.4, each read against its sources at the locators. Sound as cited: 1.2, 1.4, 1.5, 2.1, 2.2, 3.3, 6.2, 7.1, 9.2, 10.2, 10.3, 10.4. With a remark: 3.1 (N01), 8.1 (C01), 9.3 (C02). The author flagged no locator as unverified apart from KS90.
- Sections the previous round did not recompute (Layer 1, 4.2–4.3, 5.1–5.2, 6.3–6.4, 6.7, 8.2, 9.1, 9.4) were recomputed now; their rows are in the table.
- Library names opened at the pins: `LinearMap.BilinForm.lerayForm` and `lerayForm_mk` (`TauCeti/LinearAlgebra/BilinearForm/Lagrangian/Leray/Reduction.lean`: the value at `y ∈ L₁` is `½ B(y, z)` for `z ∈ L₀` with `y + z ∈ L₂`, which is the README's `Ty`); `sigPos`, `sigNeg` and `QuadraticForm.sigPos_add_sigNeg_add_radical` (`Mathlib/LinearAlgebra/QuadraticForm/Signature.lean`); `TauCeti.AInfinityCategory` and `TauCeti.AInfinityFunctor` (`TauCeti/CategoryTheory/AInfinity/Basic.lean`, `Functor/Basic.lean`); `TauCeti.tensorEnrichedCategory` (`TauCeti/CategoryTheory/Enriched/TensorProduct.lean`); `SSet.catInfty` (`TauCeti/AlgebraicTopology/Quasicategory/CatInfty.lean`); `TauCeti.TotallyRealLoop.maslovIndex`; `TauCeti.SmoothTwoForm.IsNondegenerate.IsLagrangianEmbedding`. The remaining backticked library names were located in the files the contracts name.
- Completeness: every layer has its dependencies and every section a needs line; every cited fact has a locator; no Check was found false or vacuous. The organisation is the roadmap's own. A design has no Lean file: nothing was elaborated (this lane does not elaborate) and no padding probe applies.
- Headline statements: the skeleton of a Weinstein manifold (§2.1), the inertia index as the signature of the Leray form (§9.4), integrality and the zero-section value of the microstalk (§9.5); recomputed in the table.
- Downstream use: GPS24b Theorem 1.1 (first line of "Downstream consumers"), 8 clauses: real-analytic `M` → Mathlib manifolds; subanalytic closed isotropic `Λ` → outside this roadmap, as its scope section says; `W(T*M, Λ)` → §6.5 for `M` closed, §6.8 otherwise; `Perf` → DGAInfinity §5.5; opposite category → DGAInfinity §2.3; `Sh_Λ(M)` → §9.3 (second sense, C02); compact objects → EnhancedDerivedSheaves E0.8; linking disks and microstalks → §§6.6, 9.5.
- Downstream use: GPS24a Theorem 1.5 (second line of "Downstream consumers"), 6 clauses: sectors and stopped manifolds → §§3.1, 4.1; product sector and product stop → §§3.4, 4.3; `W` → §6.5; functor with two entries → DGAInfinity §2.5 (the planned unit); object map `(L, K) ↦ L ×̃ K` → §7.1; full faithfulness → cited, the consumer's theorem.
- Downstream use: CKNS Theorem 6.13 (third line of "Downstream consumers"), 5 clauses: complex contact `V` of dimension `2n − 1` → §10.3; `μsh` with the canonical datum → §§10.2–10.3; complex analytic Lagrangian support → §10.4; the two subcategories → §10.4; t-structure and heart → EtaleDualityAndPerverseSheaves §2.1.
- Duplication by object: searched main and the open roadmaps for Liouville sectors and manifolds, Weinstein manifolds and handles, partially wrapped and wrapped Floer theory, Lefschetz thimbles, Maslov coverings and graded Lagrangians, microsupport and singular support of sheaves, microstalks, the Kashiwara–Schapira stack, sheaves of ∞-categories, functors with two entries and the inertia index of three Lagrangians. None is stated elsewhere: FukayaTheory takes grading lifts as input data and names wrapped categories as a separate theory; FourManifolds has topological Lefschetz fibrations only; the other matches are unrelated uses of the words. Ownership against the 34 listed open roadmaps was checked through the search of their heads.
- Overlap check: read ContactGeometry, CotangentLagrangian, FukayaTheory, DGFloer (on main), EmbeddedContactHomologyDictionary and GaugeQuiltFieldTheory (open); symplectization and Liouville collars → ContactGeometry §§4.1, 4.3, cited; Liouville domains and completions → DGFloer §6.2 and Tau Ceti, cited; compact branes and relative spin structures → FukayaTheory FK1.1, cited; nothing else shared.
- Source independence: 20 passages compared with 12 sources (GPS20, GPS24a, GPS24b, Gui23, NS20, CKNS, HS26, Eli18, GiP17, Sei00, Sei01, Lyu15), none follows its source; closest: the definition of an inclusion in §3.2 (nine words), the exhaustion condition of §3.1 (eight) and "supported in an arbitrarily small neighbourhood of" in §7.1 (seven), each a condition that can be written one way; largest share GPS24a, 79 of 296 citations; contents compared with GPS24a (Sections 0–14): independent, since sectors with corners are Layer 3 here and Section 12 there, and the wrapped category is Layer 6 here and Section 2 there.
- Research link: the layers state the vocabulary in which Ganatra–Pardon–Shende (2020, 2024) prove stop removal, the Künneth embedding, sectorial descent and `Perf W(T*M, Λ)^op ≃ Sh_Λ(M)^c`, and in which Nadler–Shende (2020) and Côté–Kuo–Nadler–Shende (2022) define microsheaves and perverse microsheaves; rests on the README's cited remarks and on those texts, which I read.

## Not verifiable

- KS90 is recorded as uncertified and was not read; its locators are taken through Gui23's restatements (Gui23 Definition 1.2.1, (1.4.3), Proposition 1.4.1 and §10.6).
- The published versions of GPS20, GPS24a, GPS24b, CKNS, GS26 and HS26 were not read; locators were checked in the arXiv versions the manifest records.
- Not opened this round: GS26 (cited only under "Downstream consumers"), and AS10 beyond its contents page (Section 3 is the section on wrapped Floer cohomology).
- Automatic checks set aside as false positives: the report that EnhancedDerivedSheaves has no E2.10 is correct and expected, since E2.10 is the unit this design plans to add.

## Source issues

- **Misprint** in CKNS at §5.2, the set-up before diagram (18), and the proof of Corollary 5.11: the source gives the submanifold complex codimension `n − ℓ` and models it by a subspace of complex dimension `ℓ`; it should be codimension `ℓ`, as Corollary 5.11 states; affects nothing.
- **Error** in Sei00 at Example 2.7: the source describes the two-fold covering by orientations of the tensor product of the Lagrangian subspace with a line; it should be of its determinant line tensored with that line, since in even dimension the tensor product forgets the line; affects nothing.
- **Misprint** in Eli18 at §1, condition (L1): the source prints a strict inequality between the derivative of the function along the field and the squared norm of the field; it should be non-strict, since both vanish at zeros; affects nothing.
- **Misprint** in NS20 at §6, the sentence defining the restriction maps of the presheaf: the source says a smaller open set restricts to a larger one; it should be from the larger to the smaller, as its own inclusion of kernels shows; affects nothing.
- **Misprint** in NS20 at Remark 6.1, the discrete-topology example: the source writes the morphism of sheaves of categories from the discrete version to the usual one; it should go the other way, being pullback along the identity map; affects nothing.
- **Error** in NS20 at §9.1, first paragraph: the source says every contact manifold embeds in a standard odd-dimensional contact space; it should be every co-orientable one, since the standard form pulls back to a defining form; affects nothing.
- **Error** in HS26 at §2.3, the paragraph after the definition of a Weinstein manifold: the source says the boundary of a Weinstein manifold is connected, with no condition on the dimension; it should be for dimension at least four, since the cotangent bundle of the circle has two boundary circles; affects nothing.

## For the human reviewers

- Scope: the roadmap proves no research theorem by design; its targets are definitions and elementary facts, and the Floer operations enter as hypotheses on data (README Summary and the opening of Layer 6). Whether such a dictionary is wanted is yours to decide.
- Scope: §3.3 widens GPS24a Definition 12.2 from linear defining functions to a common exponent `α`, and says so; only the case `α = 1` has a wrapped category. No refereed source states the wider definition.
- Not tested: KS90 is uncertified; the microsupport definition, Proposition 7.5.3 and the cocycle identity were checked only through Gui23's restatements.
- Licence: all fifteen read sources are arXiv copies recorded as open-repository; nothing is reused beyond locators.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "f1295725cb9c1c43d5f70b5a41788ad4c0388651", "job": "REV-DESIGN-WrappedFukayaCategoriesDictionary~4", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
