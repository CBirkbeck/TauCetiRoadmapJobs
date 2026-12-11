# Review of AlgebraicTopology (pull request #5314 at 963e02f)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 513 changed lines since `8671a3a`. The earlier finding is repaired: `Suggested.lean` now elaborates with the 22 `sorry` warnings and nothing else. The seven new units (§§5.9, 5.10, 8.17–8.21), with the rewritten cone-approximation route of §8.21, were recomputed on degenerate and separating instances and are true as stated, with every cited declaration present at the pin. Accepted, with one small correction about untouched text and no format note; nothing is left for a human to decide.

## C01 — Untouched text: README §5.5 and §8.8 name three Tau Ceti declarations that do not exist at the pin

These lines are not part of this change; the fix belongs in a separate pull request. The homological Serre paragraph of §5.5 (lines 1599 and 1603) names `TauCeti.singularChainFiltration` and `TauCeti.filteredSpaceAbutmentIso`, and §8.8 (line 3622) names `TauCeti.fundamentalGroupFunctor_map_bijective_cellularClassifyingSpace`. None of the three is declared at the pinned Tau Ceti (the first occurs only inside longer names such as `exists_mem_range_singularChainFiltration_arrow`), so a reader who searches for them finds nothing.

The nearest declarations at the pin are `TauCeti.chainFiltration` applied to the singular chain functor, `chainFiltrationAbutmentIso` in `TauCeti/AlgebraicTopology/Singular/FilteredSpace/ChainFunctor.lean`, and `fundamentalGroupFunctor_map_bijective_of_cwComplex` in `TauCeti/AlgebraicTopology/ClassifyingSpace/MapsToAspherical.lean`. Name the ones that are meant.

## Verified sound

Earlier findings, at this head:

- R01 (deprecated `continuous_subtype_val` in `properStrongDeformationRetract_of_inverse`): repaired. Lines 489, 492 and 496 now read `continuous_subtypeVal`; elaboration exits 0 with 22 `sorry` warnings and no other output; the statement is otherwise unchanged.
- C01 (§8.21 relied on a relative simplicial approximation form nobody states): repaired. The route now builds the subdivision D itself, "Shrink E towards c by the factor 1/2 … triangulate the collar t ≤ 1/2 by coning", from the absolute approximation theorem and `IsSimplicialApproximation.apply_mem_support`; §8.2 left the needs line. Checked below.
- C02 (description on simplicial-space material): repaired; the row now says "its only simplicial-space material is §5.10's skeletal spectral sequence of a thick realization, which says nothing about diagonals".
- C03 (three undeclared names in §§5.5, 8.8): not repaired; untouched text, C01 above.
- N01 (§5.10's letters): repaired; "the letters p and q are exchanged relative to §5.0's `E^r_(p,q)`".

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 5.9 cycles of E(r)⊗E(s) (seeded) | general r, s; r = 2, s = 1 | ∂(e′⊗f) = (−1)^i p^s e′⊗f′, ∂(e⊗f′) = p^r e′⊗f′; kernel ⟨z⟩; ∂(e⊗f) = p^d z; H = ℤ/p^d | true | none |
| 5.9 existence of x, y (seeded) | X = M(p²), d = 1 | im β₁ is p-torsion of ℤ/p² = ⟨pu⟩; u not in it, p^(r−d)u = pu is | true | none |
| 5.9 Check 3 | M(p)∨S² | w×v ≠ 0 in ℤ_p⊗ℤ/p = ℤ/p; τ kills cross products | true | none |
| 5.10 d¹ = Σ(−1)^i(d_i)_* | semi-simplicial point; interval | sums 0, 1, 0, 1 for q = 1..4; E² = k at (0,0); interval: [b] − [a] | true | none |
| 5.10 unsigned control | point, k = ℤ | q = 1: ×2, so E²₍₀,₀₎ = ℤ/2 ≠ H₀ = ℤ | Check correct | none |
| 5.10 bigrading sentence | §5.0 against §5.10 | §5.0: filtration degree first as p; §5.10: first as q; sentence says exchanged | consistent | none |
| 8.17 D_Γ(M) | n = 1, sign M and trivial M | coker(t−1) = ℤ/(−2) = ℤ/2 = M_Γ; trivial: ℤ = ℤ | true | none |
| 8.17 finite-cover formula | Γ′ = mℤ ⊂ ℤ, trivial M | ⟨q*α,[T′]⟩ = ⟨α,q_*[T′]⟩ = m⟨α,[T]⟩; π = id | true | none |
| 8.18 local Whitehead, Check 2 | Y = S¹∨S² ∪_(2−t) e³ | ε(2−t) = 1 so H₂(Y) = H₃(Y) = 0; H₂(Ỹ) = ℤ[t^±]/(2−t) = ℤ[1/2]; Ext(ℤ[1/2],ℤ) ≠ 0 | true | none |
| 8.18 π₁ hypothesis | P° → point | P° acyclic, π₁ of order 120 | Check correct | none |
| 8.19 sections mod homotopy | circle, monodromy u; Δ[0] | change u⁻¹c − c, quotient A/(u−1)A; sign ℤ gives ℤ/2, untwisted ℤ; Δ[0]: one section, Hⁿ = 0 | true | none |
| 8.20 Kan filling, m ≥ n+2 | m = n+2; m > n+2 | face of dim ≤ n omits ≥ 2 vertices, one ≠ k; (n+1)-faces through k proper; d_i d_k = d_k d_(i′) makes chosen faces agree | true | none |
| 8.20 π_i | i = n; i > n; BG; ∂Δ[2] | i = n: class members share n-faces, so relation lifts; i > n: all ≤ n faces degenerate; P₀BG = Δ[0]; P₀∂Δ[2] = ∂Δ[2] | true | none |
| 8.21 criterion, cone route (changed) | σ a vertex; σ an edge; k = −1 | vertex: collar part a segment, coned to two edges; edge: quadrilateral, boundary pre-triangulated; all vertices over σ go into f(σ), a face | D → X simplicial, extends f | none |
| 8.21 `apply_mem_support` use | w interior to σ ⊂ S | support of \|f\|(w) is f(σ), all coordinates positive; lemma gives φ(w) ∈ support | matches the pin's statement | none |
| 8.21 join connectivity | S⁰*S⁰; S^a*S^b; K void | terms need p ≥ a+2, q ≥ b+2, so n ≥ a+b+4; 4-cycle 0- not 1-connected; S^(a+b+1); void: bound b | true | none |
| 8.21 π₁ step | a = −1, b = 0 | stretch u, l₁..l_s, u′ → u, l_s, u′ → K-path via faces {k_i,k_(i+1),l_s}; cones K*{w}, {u}*L contractible | true | none |
| 8.5 `properStrongDeformationRetract_of_inverse` (seeded, Lean line changed) | A = X; A = ∅ ≠ X | A = X: r = id, constant homotopy proper; A = ∅: no g : C(X,∅), vacuous | true; name change only | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.9 | AlgebraicTopology §5.1 | yes | yes: Künneth sequence over a PID, cross product | — |
| 5.10 | AlgebraicTopology §§4.5, 5.0, 5.1 | yes | yes: pair-quotient comparison, homological regrading, collapse | — |
| 8.17 | AlgebraicTopology §§5.3, 6.2–6.5 | yes | yes: transfer degree, cap and projection formula, twisted duality | — |
| 8.18 | AlgebraicTopology §§4.5, 4.7, 4.10, 6.1, 8.5 | yes | yes: `homologicalWhitehead`, relative universal coefficients | — |
| 8.19 | AlgebraicTopology §§4.7, 4.9, 6.1, 8.2 | yes | yes: realization CW structure, product realization, simplicial groups Kan | — |
| 8.20 | AlgebraicTopology §§4.7, 8.2 | yes | yes: realization-unit theorem | — |
| 8.21 | AlgebraicTopology §8.3 | yes | yes: `hurewicz_bijective` | no other roadmap cited |

- Downstream use (contracts read on main): ArithmeticKTheoryPartII `pontryagin-bockstein-cap` → §5.9 (no finite generation needed); AutomorphicPadicLFunctionsPartII `torus-cap-projection` → §8.17's three bullets; EtaleHomotopyTypes `simplicial-local-whitehead`, `local-coefficient-representability`, `simplicial-postnikov` → §§8.18, 8.19, 8.20; InverseGaloisAndArithmeticFundamentalGroupsPartII §§3.2, 3.4 → §5.10, §2.6 → §8.21.
- Source locators: 2 read at the text for the seeded §8.5 (hatcher line 15109, Theorem 4.5, printed p. 346; ftw1973 line 134, Theorem 1.6). The seeded §5.9 cites no source and is derived in its route. The other 13 seeded targets are untouched and unaffected.
- Library: 38 declarations of the new units located at the pinned Tau Ceti by file and name, among them `IsSimplicialApproximation.apply_mem_support` and `eventually_exists_isSimplicialApproximation` (finite K, any L), read in full; `continuous_subtypeVal` and its deprecated alias read in Mathlib `Topology/Constructions.lean`.
- Record: 0 headings removed, 7 added; no old README line changed (0 deletions in the README); the three deletions are the Lean rename.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0, 22 `sorry` warnings, nothing else. The worker's automatic checks all passed.
- Dependency check: `depcheck: 28 roadmaps, 132 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing changed outside the ten folders the pull request names.
- Overlap check: read ClassifyingSpaces, CharacteristicClasses, GeneralizedCohomology; nothing shared. The two other open pull requests that touch this folder merge cleanly with it, and the description states the order.

Source independence: changed passages only; 5 passages compared with 3 sources, none shared (§8.20 with may1967 Definition 8.1 and Proposition 8.2, §8.21 with hatcher line 2487, §5.9 with hatcher §3.E, §8.5 with hatcher Theorem 4.5 and ftw1973 Theorem 1.6); largest share hatcher, 103 of about 139 numbered locators by a pattern count; arrangement not compared, the diff adds no layer.

Research link: §5.10 and §8.21 serve the homological-stability argument for Hurwitz spaces (Ellenberg–Venkatesh–Westerland 2016), §5.9 the product step for symplectic K-theory (Feng–Galatius–Venkatesh), §§8.18–8.20 pro-simplicial étale homotopy (Isaksen 2001); this rests on the README's downstream-consumer lines and the consumers' READMEs.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
