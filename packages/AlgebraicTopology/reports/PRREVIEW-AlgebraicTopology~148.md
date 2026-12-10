# Review of AlgebraicTopology (pull request #5314 at 1b86216)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 496 changed lines since `8671a3a`. The seven new units (§§5.9, 5.10, 8.17–8.21), the index lines and the downstream-consumer lines were checked statement by statement on degenerate and separating instances (the Künneth Tor term of a Bockstein, the skeletal spectral sequence of a thick realization, flat-torus duality with its finite-cover formula, Whitehead with local coefficients, twisted Eilenberg–MacLane fibrations, Moore's Postnikov sections, the connectivity of joins). All of them are true as stated and carry every hypothesis they need; every Check holds, and every cited declaration exists at the pin. Changes are needed for one finding outside the mathematics: in lines this change does not touch, `Suggested.lean` uses a Mathlib name that is deprecated at the pin three times, so it does not build with `sorry` as its only warning, and renaming the three uses fixes it. The three small corrections (one about the description, one about untouched text) and the one format note do not block, and nothing is left for a human to decide.

## R01 (P2) — `Suggested.lean` does not build with `sorry` as its only warning: `properStrongDeformationRetract_of_inverse` uses a deprecated Mathlib name three times

A roadmap's Lean file must elaborate at the pins with `sorry` as its only warning. These warnings also come before a breakage: a deprecated alias is deleted at a later Mathlib release, and then this declaration, the acceptance test for the rectification theorem of §8.5, stops compiling. The statement of the theorem (lines 489, 492 and 496) builds the inclusion `A → X` as a bundled map with `continuous_subtype_val`. At the pinned Mathlib, `Topology/Constructions.lean` declares that name as an alias of `continuous_subtypeVal`, deprecated since 2026-11-10. Elaborating the file at this head exits 0 but prints three deprecation warnings, at 489:54, 492:22 and 496:24, besides the 22 `sorry` warnings. These lines are not part of this change, and main has the same file at the same pin. A build that is not clean blocks wherever it lies, however.

The smallest repair is to write `continuous_subtypeVal` for `continuous_subtype_val` at the three places. A copy of the file with only that change elaborates with exit 0 and the 22 `sorry` warnings, nothing else, and the statement is unchanged.

## C01 — §8.21's route needs a relative simplicial approximation theorem that §8.2 names but never states

An implementer of §8.21 is referred to §8.2 for this theorem, but §8.2 does not state it, so nobody is asked to prove the form §8.21 uses. §8.2 mentions relative simplicial approximation once, as a step in the route to its realization-unit theorem ("owned here, including subcomplexes and homotopies fixed there", line 3195), and states no version of it. The form §8.21 writes out (line 4904) is about abstract simplicial complexes: a finite C with subcomplex S, a map |C| → |X| that is simplicial on |S|, and a subdivision of C that keeps S, carrying a simplicial extension. That form appears nowhere as a statement. At the pin, Tau Ceti has only the absolute version, `AbstractSimplicialComplex.eventually_exists_isSimplicialApproximation`. The theorem itself is the classical relative simplicial approximation theorem and is true, so no stated result is affected.

The smallest repair stays inside the new unit: add the form as a third bullet of §8.21's statement ("Relative simplicial approximation. For a finite complex C with a subcomplex S …"), and keep §8.2 cited for the realization-unit route.

## C02 — The description says AlgebraicTopology has no simplicial-space material, but this pull request adds §5.10

In the table of declarations not closed, the row for EtaleHomotopyTypes `multisimplicial-diagonal` says that "AlgebraicTopology has no bisimplicial or simplicial-space material". At this head, §5.10 is about semi-simplicial spaces and their thick realization. Suggested wording: "AlgebraicTopology has no bisimplicial material; its only simplicial-space material is §5.10's skeletal spectral sequence of a thick realization, which says nothing about diagonals."

## C03 — Untouched text: README §5.5 and §8.8 name three Tau Ceti declarations that do not exist at the pin

These lines are not part of this change; the fix belongs in a separate pull request. The homological Serre paragraph of §5.5 (lines 1599 and 1603) names `TauCeti.singularChainFiltration` and `TauCeti.filteredSpaceAbutmentIso`. §8.8 (line 3621) names `TauCeti.fundamentalGroupFunctor_map_bijective_cellularClassifyingSpace`. None of the three is declared at the pinned Tau Ceti, so a reader who searches for them finds nothing.

The nearest declarations at the pin are these: the filtration `TauCeti.chainFiltration` applied to the singular chain functor, as in the type of `TauCeti.exists_mem_range_singularChainFiltration_arrow`; `chainFiltrationAbutmentIso` in `TauCeti/AlgebraicTopology/Singular/FilteredSpace/ChainFunctor.lean`; and `fundamentalGroupFunctor_map_bijective_of_cwComplex` in `TauCeti/AlgebraicTopology/ClassifyingSpace/MapsToAspherical.lean`. Name the ones that are meant.

## N01 — §5.10 swaps the letters of §5.0's bigrading

§5.10 writes `E¹_(q,p)` with q the filtration degree. §5.0 and §5.5 write `E¹_(p,q)` with p the filtration degree, and §5.10 invokes §5.0's homological regrading. One clause saying that the letters are exchanged relative to §5.0 would keep a reader from applying §5.0's bidegree formulas to the wrong index.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 5.9, existence of x, y | X = M(p²), r = 2, d = 1 | im β₁ = ker(p) on ℤ/p² = pℤ/p²; p^(r−d)u = pu lies in it, u does not | true | none |
| 5.9, τ(β_d(x×y)) generates Tor₁(⟨u⟩,⟨v⟩) | E(r)⊗E(s) for r = s = 1 and for r = 2, s = 1 | cycles ⟨p^(r−d)e′⊗f ± p^(s−d)e⊗f′⟩, ∂(e⊗f) = p^d z, so H = ℤ/p^d = Tor₁(ℤ/p^r,ℤ/p^s) | true | none |
| 5.9, independence of x, y | X = M(p)∨S², w = [S²] | β₁(ρ(w)×y) = ±w×v ≠ 0 in ℤ_p⊗ℤ/p = ℤ/p; τ kills it | true; Check 3 correct | none |
| 5.9, Checks 1–2 | M(p)×M(p), M(p²)×M(p) | H₃ = Tor₁(ℤ/p,ℤ/p) = ℤ/p; Tor₁(ℤ/p²,ℤ/p) = ℤ/p; tensor parts in degree 3 vanish | true | none |
| 5.10, E¹ ≅ H_p(X_q;k) | q = 0; T1 and non-T1 X_q | q = 0: ‖X‖₀ = X₀, ‖X‖₋₁ = ∅; X_q×(Δ^q,∂Δ^q) is a closed cofibration pair for any X_q | true | none |
| 5.10, d¹ = Σ(−1)^i(d_i)_* | semi-simplicial point; interval | d¹ is 0 for q = 1, 1 for q = 2, 0 for q = 3; E² = k at (0,0). Interval: d¹e = [b]−[a] | true | none |
| 5.10, unsigned control | point, k = ℤ | unsigned d¹: E¹₁ → E¹₀ is ×2, so E²₍₀,₀₎ = ℤ/2 ≠ H₀ | Check correct | none |
| 5.10, convergence | T1 X_q; X_q = ∅ for q > N | open-cell points closed; preimage of y ∈ ‖X‖_(q−1) closed in X_q×∂Δ^q, so skeleta T1; compact sets lie in a skeleton | true | none |
| 8.17, D_Γ(M) iso (seeded) | n = 0; n = 1 with sign M | n = 0: D = id. n = 1: H¹(S¹;L) = coker(−2) = ℤ/2 = M_Γ; constant system gives ℤ | true | none |
| 8.17, Θ_Γ (seeded) | Γ = ℤ, sign M | crossed homs a = f(t) mod −2m: H¹ = ℤ/2 = M_Γ | true | none |
| 8.17, finite-cover formula (seeded) | Γ′ = 2ℤ ⊂ ℤ; trivial and sign M | trivial: res(id)(2) = 2, factor 2. Sign: f(t²) = a − a = 0, and 2·1 = 0 in ℤ/2 | true | none |
| 8.17, orientation Check | opposite orientation on T_Γ′ | deg q = −m, factor −m | Check correct | none |
| 8.18, Whitehead with local coefficients | Check 2's Y = S¹∨S² ∪_(2−t) e³ | H₂(Ỹ) = ℤ[t^±]/(2−t) = ℤ[1/2], H₃(Ỹ) = 0; H₂(Y) = H₃(Y) = 0 since ε(2−t) = 1 | true | none |
| 8.18, detection by L_ℤ | same Y and S¹ → Y | H³(Y;L_ℤ) = H³(Ỹ;ℤ) = Ext(ℤ[1/2],ℤ) ≠ 0; on S¹: H³(ℝ;ℤ) = 0 | true | none |
| 8.18, π₁ hypothesis needed | P° → point | P° acyclic, π₁ = binary icosahedral, order 120 | Check correct | none |
| 8.19, sections ↔ cocycles (seeded) | K = Δ[0]; K = Δ[1]/∂Δ[1], n = 1 | Δ[0]: one section, Hⁿ = 0. Circle: s₀e and s₁e give φ(e)−φ(e) = 0, so every a ∈ A is a cocycle | true | none |
| 8.19, homotopy classes = Hⁿ (seeded) | circle, monodromy u | δψ(e) = u⁻¹c − c, as §6.1's δ⁰; A/(u−1)A; sign ℤ: ℤ/2, untwisted: ℤ | true | none |
| 8.20, P_nK Kan | horn Λ[m,k] with m ≥ n+2 | a face of dimension ≤ n misses ≥ 2 vertices, so it lies in the horn; inductive filling over faces not containing k checked | true | none |
| 8.20, π_i iso for i ≤ n, zero for i > n | BG, Γ(A[2]), ∂Δ[2] | BG: P₀ = Δ[0], P_n = BG for n ≥ 1. Γ₀ = Γ₁ = 0, so P₁ = Δ[0], P₂ = K, π₂ = A. P₀∂Δ[2] = ∂Δ[2] ≅ S¹ | true; Checks correct | none |
| 8.20, mk_eq_mk_iff as described | Mathlib RelStruct, i = 0 | δ₀ = p, δ₁ = p′, other faces constant (`MulStruct.lean`) | description correct | none |
| 8.20, P₁ model | nerve of Π₁\|K\| | consecutive edges compose via 2-faces; π_(≥2) = 0; π₁ = loop classes; π₀ = path components | true | none |
| 8.21, join connectivity | S⁰*S⁰; S^a*S^b; K void | 4-cycle ≅ S¹ is 0-connected, not 1; S^(a+b+1) is exactly (a+b)-connected; void: bound b | true; Checks correct | none |
| 8.21, homological step | C⊗D with p+q = n | nonzero terms need p ≥ a+2 and q ≥ b+2, so n ≥ a+b+4; H̃ vanishes through a+b+2 | true | none |
| 8.21, simplicial criterion | k = −1; k = 0 | k = −1 ⇔ X has a vertex; k = 0 ⇔ edge paths join vertices | true | C01 (owner of the relative form) |
| 8.5, proper rectification (`properStrongDeformationRetract_of_inverse`, R01) | A = X; A = ∅; X = [0,1], A = {0} | A = X: r = id, constant homotopy, proper as I compact. A = ∅, X ≠ ∅: no g, vacuous. {0}: r ≡ 0, H(t,x) = (1−t)x | true; deprecated name only | R01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.9 | AlgebraicTopology §5.1 | yes | yes: Künneth sequence over a PID, AW/EZ, cross product with unitor | — |
| 5.10 | AlgebraicTopology §§4.5, 5.0, 5.1 | yes | yes: pair-quotient comparison for closed NDR pairs; homological regrading; collapse | — |
| 8.17 | AlgebraicTopology §§5.3, 6.2–6.5 | yes | yes: twisted Poincaré–Lefschetz H^k(M;L) ≃ H_(m−k)(M,∂M;L⊗or), transfer degree | — |
| 8.18 | AlgebraicTopology §§4.5, 4.7, 4.10, 6.1, 8.5 | yes | yes: local contraction of CW complexes, local-coefficient invariance, relative UCT, `homologicalWhitehead` | — |
| 8.19 | AlgebraicTopology §§4.7, 4.9, 6.1, 8.2 | yes | yes: first-vertex coboundary, cellular-to-singular comparison, simplicial groups Kan | — |
| 8.20 | AlgebraicTopology §§4.7, 8.2 | yes | yes: realization-unit theorem | — |
| 8.21 | AlgebraicTopology §§8.2, 8.3 | yes | Hurewicz yes; the relative simplicial approximation form only named | C01 |

- Downstream use (the contracts each new unit answers, read on main): ArithmeticKTheoryPartII gap `pontryagin-bockstein-cap`, used in its §8.2 → §5.9, more general (no finite generation). AutomorphicPadicLFunctionsPartII `torus-cap-projection`, used in its §§2.2, 2.3, 6.3, 7.2 → §8.17's three bullets. EtaleHomotopyTypes `simplicial-local-whitehead`, `local-coefficient-representability` (its §0.5) and `simplicial-postnikov` (its §§0.2, 1.8, 2.1, 3.9b, 6.1, 6.5) → §§8.18, 8.19, 8.20 clause by clause. InverseGaloisAndArithmeticFundamentalGroupsPartII §§3.2, 3.4 → §5.10's finite case; its §2.6 → §8.21. All consumer section lists in the added lines are correct.
- Library: 56 declarations resolved with `#check` at the pinned Tau Ceti and Mathlib (54 in one file; `ContinuousMap.IsWeakHomotopyEquivalence.homotopyEquiv` in `TauCeti/AlgebraicTopology/Homotopy/Whitehead.lean`; `AbstractSimplicialComplex` read in Mathlib's `AlgebraicTopology/SimplicialComplex/Basic.lean`, where every singleton is a face, so the void complex lives on an empty vertex type). Hypotheses read: `twistedHomology₀IsoCoinvariants` needs path connectedness, `cohomologyIsoGroupCohomology` a contractible total space, `exists_subset_range_ι_of_isCompact` injective T1 stages, and `orderedSimplicialChainComplex` sorted faces. Each is met where used.
- Placement: §5.9 and §5.10 follow §5.8, the last unit of Layer 5; §§8.17–8.21 follow §8.16, the last unit of Layer 8. The ids are free on main (`5.10` occurs only inside `5.5.10`). No old line changed (496 insertions, 0 deletions). No record line and no gap wording in the added text.
- Record: no layer, heading or item of the README at `8671a3a` is removed or retitled.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0, with 22 `sorry` warnings and three deprecation warnings (R01); the copy with the three names replaced exits 0 with the 22 `sorry` warnings alone; no declaration changed, and nothing changed outside the ten folders the pull request names.
- Dependency check: `depcheck: 28 roadmaps, 132 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Seeded sample: 2 of the 15 targets fall in the change (8.17, 8.19). Neither cites a source locator, and both are derived in their routes from cited sections. The other 13 are untouched and unaffected.
- Overlap check: read ClassifyingSpaces, CharacteristicClasses and GeneralizedCohomology (main and open heads), plus StableHomotopyKTheory, Orbifolds, FinitenessAndDualityOfGroups, SchemeKTheoryOperations and the 30 sibling heads. Nothing is shared. Orbifolds §4.9's diagonal-nerve spectral sequence is a different object. InfinityCategoryFoundations (open) names Moore's Postnikov sections only inside a planned Part with no folder; the owner is AlgebraicTopology, which is on main.

Source independence: changed passages only. 5 passages compared with 3 sources, none shared: §8.20 against may1967 §8 (Def. 8.1, Prop. 8.2), §8.19 against may1967 §23, §8.18 against hatcher §3.H pp. 333–334, §5.9 against hatcher §3.E p. 303, and §5.10 against hatcher-ssat §1.1. The added text cites no source locator. Largest share of the README's locators: hatcher, about 100 by a pattern count. Arrangement not compared, since the diff adds no layer.

Research link: §5.10 and §8.21 supply the homological-stability argument for Hurwitz spaces of Ellenberg–Venkatesh–Westerland (2016), §5.9 the integral product step of Feng–Galatius–Venkatesh on symplectic K-theory, and §§8.18–8.20 Isaksen's pro-simplicial étale homotopy (2001). This rests on the README's downstream-consumer lines and the consumers' READMEs.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
