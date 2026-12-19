# Review of ReductiveGroups (pull request #7144 at 397e5be)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 77 changed lines since `f08197e`. I checked the added §7.6 (four statements, route, three Checks) and its three list lines against Milne and Conrad–Feng at their locators, the pinned Tau Ceti and Mathlib declarations, §§7.2–7.3 and Layer 7C of this roadmap, and ArithmeticLocallySymmetricSpaces ALS.4.5's use of it; every statement holds as written, including the characteristic-2 and characteristic-3 controls. Accepted, with no findings, one small correction (the route's rank-one `SL₂` map and root groups are Layer 7C's, which the *Needs* line does not list) and one format note, neither blocking. Nothing is left for a human to decide.

## C01 — The route of items 1–2 takes the rank-one `SL₂` map and the root groups from inside Milne's proof, while in this roadmap they are Layer 7C's

An implementer who follows the *Needs* line of §7.6 (line 3418) is sent to §7.2 for everything about the rank-one subgroups, but §7.2 states only the subgroups `G_α` and their coroots. The route (lines 3396–3400) uses more: root groups `U_α ≅ 𝔾_a` with `Lie(U_α) = 𝔤_α`, and a central isogeny `v_α` from `SL₂` onto the derived group of `G_α` carrying the two unitriangular subgroups isomorphically onto `U_{±α}`, with `α^∨ = v_α ∘ (t ↦ diag(t, t⁻¹))`. Milne's proof of Theorem 21.11(b), (c), (e) on pp. 428–430 does give these (I read it; it treats the upper unitriangular subgroup, the lower one being the same argument with the opposite cocharacter). In this roadmap they are owned by Layer 7C's opening construction ("the simply connected SL₂ map … central isogeny", root groups with "their parameterizations by Ga, their torus weights and their tangent maps"), and §7.5's *Needs* line already cites "Layer 7C (the rank-one root maps and the elements `n_α`)" for the same objects.

Layer 7C's root-map construction rests on Layers 2–5 and §§7.1–7.2 only, so the citation creates no cycle. Adding "Layer 7C's rank-one root maps and root groups" to §7.6's *Needs* line, and "and Layer 7C's rank-one root maps" to the sentence added to the Layer 7 Dependencies (line 3498), would point to the owner.

## N01 — The sentence added to the supplier contracts (line 750) says "a Hopf algebra over a commutative ring"; the three declarations take a commutative Hopf algebra (`[CommRing H] [HopfAlgebra R H]`), so "a commutative Hopf algebra over a commutative ring" would match the pin.

## Previous findings

The previous report, at `b92ddeb`, had no finding, two small corrections and one format note.

- Its C01 (three open pull requests each adding a ReductiveGroups §7.5, the description naming one): repaired. The centralizer section is now §7.5 of this roadmap on `main`; this head adds the new section as "### 7.6 Root spaces of the Lie algebra and the Lie algebras of standard parabolics", and the description says "§7.6 …, after §7.5 (centralizers of semisimple elements)". No other open pull request adds a §7.6.
- Its C02 (Layer 7C missing from the *Needs* line): not repaired; the line still reads "§7.2's root datum and the positive system of a Borel subgroup; §7.3's cocharacter description …". It is C01 above.
- Its N01 ("a Hopf algebra over a commutative ring"): not repaired; N01 above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §7.6.1 `𝔤 = 𝔱 ⊕ ⊕ 𝔤_α`, `dim 𝔤_α = 1`, `X_*(T) ⊗ k ≅ 𝔱`, `dχ(dy(1)) = ⟨χ, y⟩` | `GL₂`; `SL₂` char 2; `𝔾_m` | `SL₂` char 2: `𝔱 = k·diag(1,1)`, `3 = 1 + 1 + 1`; `d(e₁)(diag(1,−1)) = 1 = ⟨e₁, α^∨⟩`; `𝔾_m`: `Φ = ∅`, `𝔤 = 𝔱` | holds in every characteristic | none |
| §7.6.2 `[𝔤_α, 𝔤_{−α}] = k·dα^∨(1)`, `dα(dα^∨(1)) = 2` | `GL₂`; `SL₂` char 2; `PGL₂` char 2 | `SL₂` char 2: bracket `diag(1,−1) = 1 = dα^∨(1)`, nonzero; `dα(1) = 0 = 2`; `PGL₂` char 2: both sides `0` | holds; "a line" would fail for `PGL₂` | none |
| §7.6.3 `Φ(M,T) = Φ_J`, `Lie(U) = ⊕_{Φ⁺∖Φ_J} 𝔤_α`, `Lie(P) = Lie(M) ⊕ Lie(U)` | `P = B`; `P = G`; `GL₃` types (1,2), (2,1) | `B`: `J = ∅`, `Lie(U) = ⊕_{Φ⁺}`; `G`: `J = Δ`, `U = 1`; (2,1): `λ = diag(t,t,1)`, `Lie(U) = kE₁₃ ⊕ kE₂₃` | agrees with Milne Cor. 21.92 | none |
| §7.6.4 char 0: `[𝔤,𝔤] = 𝔱' ⊕ ⊕ 𝔤_α` semisimple; `𝔱 = 𝔱' ⊕ 𝔠`; `𝔠` the centre | `GL₃`; `PGL₂`; `𝔾_m`; `SL₃` char 3 (control) | `GL₃`: Cartan det `3`, `dim 𝔱' = 2`, `𝔠 = k·1`; `PGL₂`: `𝔠 = 0`; `𝔾_m`: `[𝔤,𝔤] = 0`, `𝔠 = 𝔱`; `SL₃` char 3: `1 ∈ 𝔱' ∩ 𝔠` | holds; characteristic zero needed | none |
| Route of 3: `J = {β ∈ Δ : ⟨β, λ⟩ = 0}`; positive root has pairing `0` iff in `ℤJ` | `GL₃`, `λ = diag(t,1,1)` | `⟨e₁−e₂, λ⟩ = 1`, `⟨e₂−e₃, λ⟩ = 0`, `⟨e₁−e₃, λ⟩ = 1`; pairings on `Δ` all `≥ 0` so sums vanish termwise | correct | none |
| Route of 3: `λ` central in `M ⊇ T` forces `λ ∈ X_*(T)` | `GL₂`, `B`, `T` diagonal | `u T u⁻¹ = T` for `u ∈ U(k)` only if `u = 1`; `λ = diag(t,1)` lies in `T` | uses Conrad–Feng 12.3.1 correctly | none |
| Route of 4: trivial radical gives `LieAlgebra.IsSemisimple` | Mathlib at the pin | class `LieAlgebra.IsSemisimple` in `Semisimple/Defs.lean`; `LieSubalgebra.IsCartanSubalgebra` in `CartanSubalgebra.lean` | both exist | none |
| Check 1 (`GL₂`, char 0 and 2) | as stated | `dα(diag(a,b)) = a − b`, so `dα(diag(1,−1)) = 2`, `𝔠 = k·1`; char 2: `1 = diag(1,−1) ∈ sl₂ ∩ k·1` | true | none |
| Check 2 (`PGL₂`) | char 2, char 0 | `d(t ↦ diag(t²,1))(1) = diag(2,0)`: `0` in char 2; `≡ diag(1,−1)` mod scalars in char 0 | true | none |
| Check 3 (`GL₃`, type (1,2)) | as stated | `Φ⁺ ∖ Φ_J = {e₁−e₂, e₁−e₃}`; `Lie(U) = kE₁₂ ⊕ kE₁₃` | true | none |
| Line 750: pinned Lie algebras of dynamic subgroups | `Dynamic/Tangent/Weights.lean` at the pin | namespace `BialgHom`; binders `[CommRing R] [CommRing H] [HopfAlgebra R H]`, cotangent space finite and projective; ranges `0 ≤ n`, `0 < n`, `n = 0` | true; N01 on "commutative" | none |
| Line 3498: Layer 7 Dependencies sentence | §7.6 *Needs* | §§7.2–7.3, Layers 2 and 4, the three pinned theorems: all on the *Needs* line | true; C01 would add 7C | none |
| Line 7675: ALS.4.5 consumes §§6.2, 7.2, 7.3, 7.6 and 10B | ALS.4.5 *Needs* at this head | "ReductiveGroups §§6.2, 7.2, 7.3, 7.6 and 10B" | true | none |
| Description: the paragraph on §7.6 | head's §7.6 and the diff | section id, title, place after §7.5, four statements, three list lines: each present | true | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §7.6 | no other roadmap; ReductiveGroups §7.2 (root datum, positive system of `B`) | yes | yes (Milne 21.11, 21.32) | own section |
| §7.6 | ReductiveGroups §7.3 (`P = P_G(λ)`, `U(k)` simply transitive on Levi subgroups, one Levi through `T`) | yes | yes (Conrad–Feng 12.3.1, Example H.1.2) | own section |
| §7.6 | ReductiveGroups Layers 2 and 4 (adjoint representation, differentials, torus weights) | yes | yes | own layers |
| §7.6 | Tau Ceti `BialgHom.lieSubalgebra_{parabolic,unipotent,levi}DefiningHopfIdeal_toSubmodule` | yes, `Dynamic/Tangent/Weights.lean` | yes | no field hypothesis |
| §7.6 | Mathlib `LieAlgebra.IsSemisimple`, `LieSubalgebra.IsCartanSubalgebra` | yes | yes | |
| §7.6 (route of 1–2) | `v_α` and root groups, by Milne's proof | Layer 7C, not cited | — | C01 |

- Source locators checked against the text: Milne Theorem 21.11 and its proof (printed p. 428–430; milne lines 17661–17714), Corollary 21.92 (p. 455; line 18748); Conrad–Feng Proposition 12.3.1 (conrad-feng line 5345). Of the seeded sample only §7.6 lies in changed text; it was checked in full. Milne's Theorem 21.11, p. 428, is the locator §7.2 already gives.
- Library declarations opened at the pins: the three Tau Ceti theorems and their `variable` lines in `TauCeti/Algebra/AlgebraicGroup/Dynamic/Tangent/Weights.lean`; Mathlib's `LieAlgebra.IsSemisimple` and `LieSubalgebra.IsCartanSubalgebra`. One-dimensionality of root spaces is in the pinned Tau Ceti only for `PGL` (`ProjectiveGeneralLinear/Adjoint/RootSpace.lean`), so §7.6.1 duplicates nothing.
- Record: no heading or layer of the README at `f08197e` is removed or retitled; one heading is added; the three old list lines only grow at their ends; `Suggested.lean` is unchanged.
- Downstream use: ALS.4.5 steps 1–2, 6 clauses: root lines → §7.6.1; `[e_i, f_i] = h_i` with `h_i = dα_i^∨(1)` → §7.6.2; `[𝔤_E, 𝔤_E]` semisimple with splitting Cartan `𝔱'` → §7.6.4; `𝔤_E = [𝔤_E, 𝔤_E] ⊕ 𝔠` → §7.6.4; `Lie(M_E) = 𝔤_J`, `𝔫_E = 𝔲_J` → §7.6.3; Weyl group and length → §7.2.
- Dependency check: `depcheck: 51 roadmaps, 182 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against f08197e432f6`. No change outside the three roadmap folders of the pull request.
- Elaboration of `TauCetiRoadmap/ReductiveGroups/Suggested.lean` with `lake env lean`: exit 0, ten `sorry` warnings and nothing else. The worker's automatic checks all passed.

Overlap check: read GroupSchemesOverABase, ChevalleyGroups, FiniteReductiveGroups, CohomologyOfGroupSchemesAndCurrentAlgebras; nothing shared with §7.6. A search of the open heads and of `main` for the root-space decomposition of `Lie(G)`, the bracket `[𝔤_α, 𝔤_{−α}]` and `Lie(U)` of a parabolic finds them stated only here and cited by ALS.4.5; RepresentationTheory/LieHighestWeight cites Mathlib's `finrank_rootSpace_eq_one` for abstract Killing Lie algebras, a different object. The heads of #3027, #4629 and #6682 conflict with this one in this README; the description states the rule (whichever merges second is rebased onto the first).

Source independence: changed passages only; 8 passages compared with 2 sources and the pinned Tau Ceti docstrings (items 1–4, the routes of 2 and 3, Check 3, line 750), none shared beyond phrases the mathematics forces (at most 6 consecutive words, milne line 17694); largest share milne; contents not compared, since no layer is added, removed or reordered.

Research link: §7.6 supplies the Lie-algebra input of ArithmeticLocallySymmetricSpaces ALS.4.5, Kostant's theorem (Kostant 1961) on `𝔫`-cohomology, which Harder–Raghuram (2015) use for Eisenstein cohomology of `GL_N`. This rests on the README's downstream-consumer sentence and on ALS.4.5's statement and references at this head.

Scope: mainstream mathematics — the added §7.6 is textbook structure theory: J. S. Milne, *Algebraic Groups*, Cambridge Studies in Advanced Mathematics 170, Cambridge University Press 2017, Theorem 21.11, Corollary 21.92 (venue read from the copy's front matter); no cited work is the pull request author's.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
