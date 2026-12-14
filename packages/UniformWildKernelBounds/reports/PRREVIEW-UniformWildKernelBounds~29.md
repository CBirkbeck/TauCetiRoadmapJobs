# Review of UniformWildKernelBounds (pull request #3292 at 8c8e887)
Folder: `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/UniformWildKernelBounds/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 100 changed lines since `6f33103`. The change is confined to 3.15 and two supplier-contract entries: the new paragraph *Classes of Selmer cocycles*, the class form (c₀ᶜˡ) of the first count with its two checks, the class forms of (K1′) and (K1), and the move of the auxiliary place `v₀` into the ramification set of the Taylor–Wiles levels. Each was recomputed: the substitution turning (GW), (LC), (UC) into their class forms, both checks of (GWᶜˡ), the failing instance at `ℓ = 3` (sides `81` and `27`, and `81` on both sides once `17` is in the ramification set), the identity `Sel1 ⊓ B¹ = Bd1`, the supplier sections on main, and the cited [FormalProof] declarations. Accepted, with no finding, two small corrections and no format note; nothing is left for a human to decide.

## C01 — The definition of `SelZ` does not say whether its cocycles vanish on the inertia at `v₀`, now that the levels ramify there

The paragraph *Normalized points and Selmer groups* (line 1056) describes `Γ_N` as "the quotient of `G_L` with ramification allowed at a Taylor–Wiles set" and asks the cocycles to be "zero on the tame inertia outside the `w_j`". That text is unchanged, and it was unambiguous while `Γ_N` was unramified at `v₀`. With `Γ_N = G_{L⁺,S_N}` and `v₀ ∈ S_N`, a reader of that sentence would take the inertia at `v₀` to be included, since the `χ̄_i` are unramified at `v₀`. The frame of the route does not include it: its `S_t` is "the other places of `S`", and `v₀ ∉ S`. Neither does [FormalProof], where `SelZ` asks for vanishing on `Iu u` for `u ∈ St` only and `HidaSetting` has `v0 ∉ St`. The route also needs no condition at `v₀`: its outline bounds the invariants at `v₀` by (N4), and the new sentence on why `v₀` is in the ramification set shows that a condition `L_0` smaller than the unramified classes is the case to avoid.

The smallest change is a clause in that sentence: the group is the quotient with ramification allowed at `S`, at `v₀` and at the Taylor–Wiles places, and the cocycles vanish on the tame inertia at the places of `S`, with no condition at `v₀`.

## C02 — The needs line of 3.15 does not list ProfiniteCohomology, which the new clause uses

The statement of (c₀ᶜˡ) and the paragraph *Classes of Selmer cocycles* rest on ProfiniteCohomology Conventions (*Cohomology objects*) and §2.1 (*Cocycle counts from class counts*). The supplier contracts now list both for 3.15, but the `*Needs:*` line of 3.15 (line 1335) does not name ProfiniteCohomology, so an implementer who reads the dependencies of 3.15 from that line misses it. The description says "The dependency lists cite … the ProfiniteCohomology Conventions and §2.1", which holds for the contracts only. Adding "ProfiniteCohomology Conventions, §2.1" to that line would make both true.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| (GW) ⇔ (GWᶜˡ) | general `M`, substitution of §2.1 | both sides of (GW) carry `#M·#M′·(#M)^{#W}/#H⁰(Γ_N, M′)`; quotient is (GWᶜˡ) as printed | holds |
| (LC) ⇔ (LCᶜˡ) | `D = G_{ℚ_ℓ}`, `M = 𝔽_ℓ` | class form `#H¹ = ℓ·1·ℓ = ℓ²`; cocycle form `#Z¹ = ℓ^{1+1}·1 = ℓ²`, and `#H¹·#M/#H⁰ = ℓ²·ℓ/ℓ = ℓ²` | agree |
| (UC) ⇔ (UCᶜˡ) | `J_u` acting trivially | coboundaries vanish on `J_u`; `#𝓛·#H⁰ = #L·#M`, so `#𝓛 = #M` iff `#L = #H⁰` | holds |
| Check 1 of (GWᶜˡ) | `M = 𝔽_ℓ`, `Γ = G_{ℚ,{ℓ,∞}}` | left `ℓ·ℓ·ℓ = ℓ³`; right `ℓ·1·ℓ² = ℓ³`; `ℓ` not an `ℓ`-th power in `ℚ_ℓ` | equality, as stated |
| Check 2 of (GWᶜˡ) | `M = μ_ℓ` | left `ℓ·1·1 = ℓ`; right `1·1·ℓ² = ℓ²`; quotient `ℓ = #H⁰(Γ, 𝔽_ℓ)` | strict, as stated |
| Checks against R02.5.1 | both of the above | `ℓ/1 = (ℓ/1)(ℓ²/ℓ)(1/ℓ)`; `ℓ/1 = (1/ℓ)(ℓ²/1)(1/1)` | Greenberg–Wiles holds |
| Failure without `v₀` | `ℓ = 3`, `G_{ℚ,{3,∞}}`, `D_0 = G_{ℚ_17}`, `L_0 = 0` | `17 ≡ −1 mod 9` is a cube, so `H¹_L` has order 3; left `3·9·3 = 81`; right `3·1·9 = 27` | fails, as stated |
| Same with `17` ramified | `G_{ℚ,{3,17,∞}}` | `H¹(Γ, μ_3) = ⟨3, 17⟩`; `17` a cube in `ℚ_3`, so `#H¹_{L*} = 3`; right `3·3·9 = 81`; left `81` | both 81 |
| `Sel1 ⊓ B¹ = Bd1` | `Y ∈ 𝔞`, `ρ¹(g^c) = ᵗρ¹(g)⁻¹` | symmetry of `dY` iff `ᵗρ⁻¹(Y + ᵗY)ᵗρ = Y + ᵗY`; then `dY = d((Y − ᵗY)/2)`; `2` a unit | holds |
| `𝔞` stable under `ad ρ¹` | `Sel1`, `Sel2`, `TwZ` coefficients | `ε_iε_j = 0`, `ε_iε′_j = δ_{ij}η`: conjugation by `1 + Σε_jκ_j` keeps each block pattern | holds |
| Condition at `v ∣ ℓ` on classes | `z ↦ z + dA` | `Y_v ↦ Y_v + A ∈ 𝔞`; the set is a subgroup of `Z¹(G_v, 𝔞)` containing `B¹` | holds |
| (K1′), (K1) class forms | `Bd1 ≤ Sel1` finite | `#Sel1 = #Sel1ᶜˡ·#Bd1`, so `#Sel1 ≤ #Bd1·c` iff `#Sel1ᶜˡ ≤ c` | equivalent |
| Ramification set | §4.2a on main | there `S = S_l ∪ S_t ∪ {v₀}`, `S_N = S ∪ {v_{N,j}}`; here `S ∌ v₀`, `S_N = S ∪ {v₀} ∪ {v_{N,j}}` | same set |
| Record | merge base vs head | 8 layers both sides; headings 0/0; Lean declarations 0/0 | kept |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.15 *Classes of Selmer cocycles*, (c₀ᶜˡ) | ProfiniteCohomology Conventions, *Cohomology objects* | yes, on main | yes | discrete and non-discrete coefficients both covered |
| 3.15 *Classes*, (c₀ᶜˡ), route | ProfiniteCohomology §2.1, *Cocycle counts from class counts* | yes | yes | `#W = #π(W)·#(W ⊓ B¹)`, every topological module |
| 3.15 *Classes* | ArithmeticGaloisDuality Conventions, *Cohomology* | yes | yes | comparison with inhomogeneous cochains |
| 3.15 route | ArithmeticGaloisDuality R02.5.1, *The Greenberg–Wiles formula* and *Cocycle form* | yes | yes | ordinary `H⁰` at real places; arbitrary `L_v` at finitely many places |
| 3.15 route | ArithmeticGaloisDuality R02.4.2, R02.4.4 | yes | yes | *The local terms*; *Finiteness, cohomological dimension and the Euler characteristic* |
| 3.15 route | ClassFieldTheory Layers 5, 7 | yes | yes | local duality; local Artin map |
| 3.15 setting, route | HeckeIdealsAndTaylorWilesRelations §4.2a | yes | yes | its `S` contains `v₀` |
| contracts | ProfiniteCohomology Conventions (*Counting*) | yes | yes | counts are for classes |
| 3.15 (c) limit group, route, *Needs* | ReducibilityIdealsAndUltrafilterPatching §§6.11, 6.13 | yes, on main | yes | §6.13(1) limit group for any profinite `Ph`, (2) "`(ft)^n` kills `M_N`", (3) (fib); §6.11(1), (2): `N = 0` gives `Z = 0` when `dim B/Z ≥ 1 + D₀` |
| 3.15 *Points*, route, *Needs* | IntegralHeckeAndGaloisDeterminants §§1.1, 1.3, 1.4 | yes, on main | yes | §1.1 Cayley–Hamilton ideal and quotient; §1.3 generalized matrix algebra over a henselian local ring; §1.4 reducibility ideals from off-diagonal pairings |
| 3.15 route (Taylor–Wiles places), *Needs* | Chebotarev Layer 10 | yes, on main (completed roadmap) | yes | every Frobenius class has infinitely many primes, over every number field; density `#C/#G` |

- [FormalProof] declarations opened (7): `UpperTheory.V.Pa.SelZ` (condition `∃ Y ∈ V`; `SelP`, `SelM`, `Sel1`, `Sel2` all defined through it), `UpperTheory.V.Pa.TwZ` (no local condition), `UpperTheory.V.Pa.PL`, `UpperTheory.V.Pa.coboundary_first_subset_selmer_first` (`Bd1 ⊆ Sel1`), `UpperTheory.V.W.HidaSetting.S` (contains `v0`), `HidaSetting.Lev` (`S ⊆ S′`), and the frame's `D0` (decomposition group at `v0`); all at the files the README names.
- Cross-roadmap citations resolved: 11, across 7 roadmaps, all on main.
- Seeded sample: none of the fifteen targets lies in changed or affected text.
- Dependency check: `depcheck: 29 roadmaps, 150 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean`, no messages; the file is unchanged and declares nothing, so there is nothing to `#check` or probe.
- Automatic checks: all passed. Files outside the folder: none changed.
- Other open pull requests that change this folder: two, both merge cleanly with this head.
- Description read against the head: each sentence holds, except the scope of "dependency lists" (C02).

Overlap check: read HeckeIdealsAndTaylorWilesRelations, ReducibilityIdealsAndUltrafilterPatching, BernoulliBoundsForClassGroupEigenspaces; nothing shared. The class-level Selmer groups of 3.15 occur in no other roadmap; the Greenberg–Wiles formula and its cocycle form stay with ArithmeticGaloisDuality R02.5.1, cited.

Source independence: changed passages only; 6 passages compared with 1 source ([FormalProof], Lean declarations, no prose), none shared. Largest share of the locators: [FormalProof], file-and-declaration locators throughout. No layer is added, removed or reordered, so the arrangement was not compared.

Research link: the window theorem (7.4–7.6) bounds étale wild kernels of abelian fields uniformly and feeds the family's route to the Riemann hypothesis for Dirichlet L-functions ([FormalProof]); 3.15 is Taylor–Wiles patching at reducible points in the line of Skinner–Wiles (1999), counted by the Greenberg–Wiles formula. Rests on the README's Summary and References.

## Previous findings

- The previous review of this folder read another revision of it and raised no finding. Its small correction concerned that revision's description and does not apply here; the layer citations it mentions are in text this change does not touch, and they resolve.

## Not verifiable

- The proofs of (c₀) in [FormalProof] (`b1abs`) were not read through; the README says its route is not given in full, and the change only restates its hypotheses and conclusion.

## Source issues

- none

## For the human reviewers

- none
