# Review of GaloisRepresentationsOfUnitaryEigenforms (pull request #3533 at 0773b4c)
Folder: `TauCetiRoadmap/ShortGRH/GaloisRepresentationsOfUnitaryEigenforms/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 903 changed lines since `c5393aa`. Accepted: every statement the change adds or alters was recomputed (the definition of `ℤ`-adically profinite rings and 5.1 (a), (b); 2.1 (f), (g); the Selmer groups, the odd Selmer group and the component of 9.2; the exact sequence of 9.3 and its clause on propagated conditions; 10.7 (a)–(g)), every section of another roadmap and every library declaration the change cites was opened, and no finding results. There is one format note, carried over, and one question for the author, neither blocking. Three facts are listed for the human reviewers, among them that section 10.8 no longer exists, its content standing in 5.1 as their decision asks.

## N01 — 8.4 reads `TauCeti.inertiaKummerCharacter` "for the local field `E_w` with algebraic closure `ℚ̄_p`", but the declaration takes values in `AlgebraicClosure K`

Carried over (8.4, lines 1627–1628). The declaration is `inertiaSubgroup K →* rootsOfUnity m (AlgebraicClosure K)` (`TauCeti/NumberTheory/LocalField/Tame/Character.lean`). A clause saying that the value is transported along an `E_w`-isomorphism `ℚ̄_p ≅ AlgebraicClosure E_w`, on which it does not depend (it is `σ(α)/α`), would tell an implementer what to formalise.

## Questions for the author

- Does the description state how this pull request is ordered against #4629 and #4656, whose heads conflict with this one in this README? The previous review asked for one sentence on #4629. Only the first part of the description was available to this review (it is cut off inside the paragraph on SecondMomentsOfPoincareSeries), and that part names neither; the rest could not be read.

## Previous findings

- none: the previous report (of `803f4cc`) had no finding (no R01).
- Its C01 (no stated order with #4629): not confirmed either way, since the description was readable only in part; asked above as a question.
- Its N01 — not repaired: "(`TauCeti.inertiaKummerCharacter`, for the local field `E_w` with algebraic closure `ℚ̄_p`)" (8.4, lines 1627–1628); written again above as N01.

## Verified sound

| Statement | Instances tried | Values computed, each side | Result | Change |
|---|---|---|---|---|
| 5.1, definition of `ℤ`-adically profinite | `ℤ`, `ℚ`, `ℤ_p`, finite `R`, `𝔽_p⟦t⟧`, characteristic `c` | `ℤ → Ẑ` not onto; `⋂Mℚ = ℚ`; `ℤ_p/M = ℤ/p^k`; `R/cR = R`; `𝔽_p⟦t⟧/p` infinite | each example as stated | none |
| 5.1, three equivalent descriptions | compact Hausdorff; product over `p` | `MR` open of finite index, cosets have the finite intersection property; `p` a unit in `R_q`, so `R/p^k = R_p/p^k`; f.g. `ℤ_p`-module complete | equivalent | none |
| 5.1 (a), ultrafilter criterion | principal `𝒰` at `N₀`; non-principal; infinite `R/MR`; `x_N ∈ c_{N!}` | principal: `x_{N₀}` is a limit, uniqueness iff `⋂MR = 0` (`ℤ` passes); distinct classes: level set a singleton, not in `𝒰`; `M ∣ N!` for `N ≥ M` | true both ways; principal case excluded correctly | none |
| 5.1 (b), retract and fixed ring | `S ⊆ R` with additive `r`; `r(x) = Σ σ^i(ex)` | `Mx ∈ S ⇒ Mx = M·r(x)`, so `MS = S ∩ MR`; `r(x) = x·Σσ^i(e) = x` on fixed `x` | true | none |
| 5.1 (b), solutions from the `R/N!·R` | finitely many unknowns | limit is a ring map commuting with `σ`, zero on `(N!·R)`-sequences; or nonempty finite sets in an inverse system | true | none |
| 2.1 (f), (g) | `n = 0`; trivial rep of rank `p` in characteristic `p`; characteristic `0` | radical `x`: `tr(xa) = 0` for all `a`, so `x = 0`; `tr(1) = p = 0` with `A = k`; `tr(xy) = Σ m_i tr(x_iy_i)`, `m_i` invertible | (f) every characteristic, (g) needs characteristic `0`; agrees with 10.1 (c) | none |
| 2.3, *In standard terms* | `n = 0`; `n ≥ 1` | `X_g` vanishes on rank-`0` traces, so `T = 0`; `X_1 − n`, `X_{gh} − X_{hg}`, degree-`(n+1)` identity vanish; supplier §1.2 asks `d ≥ 1` | derivation covers both cases | none |
| 9.2, induced structure | `f` injective, `ρ(I_A)` trivial on `Bⁿ` | trivial on `B′ⁿ` too; `Hom(I_A, B′ⁿ) → Hom(I_A, Bⁿ)` injective | Selmer group is the inverse image | none |
| 9.2, odd Selmer group | `c` on `M_e⁻`; `ℓ` odd; `ℓ = 2` | `cyc(c)^{−e}ε(c)^{e+1} = −1`; `H¹(⟨c⟩) = M/2M`: `0` for odd `ℓ`, nonzero at `2`; invariants are `x^c = −x`, natural action `(−1)^{e+1}` | identification for odd `ℓ` correct; at `2` the condition is not empty | none |
| 9.2, component | `Υ(c) = −1`, `l` odd; `l = 2`, `Υ = cyc`; `l = 2`, `ψ(g) − 1` a unit | cokernel `M^c/M^{G_ℚ}`: `0`; `M[2]/M[2] = 0`; `M[2]/0 ≠ 0`; kernel is `H¹_𝒞` | extension as stated; strict complex at the real place, not `U(0)` | none |
| 9.3, exact sequence | `a` a unit; `ρ` trivial, `n = 1`; `χ ≡ 1 mod ϖ`, not `mod ϖ²`, `a = ϖ` | all terms `0`; `Hom(G, O/a) = Hom(G, K/O)[a]`, kernel `0`; kernel `B[ϖ] ≅ k`, class `g ↦ (χ(g) − 1)/ϖ` | kernel `(aBⁿ)^G/a(Bⁿ)^G`, onto when `(Bⁿ/aBⁿ)^G = 0` | none |
| 9.3, propagated conditions are induced | `f₀ = a⁻¹`; torsion-free `H¹/L` | the two connecting maps agree, zero on the image of `H¹(D, V)`; `t₀ − at₁ ↦ au`, torsion modulo `L`, so in `L` | true; torsion-freeness is used | none |
| 10.1 (a)–(c) | against 2.1 (f), (g) | (a) = (f), (b) = (g); (c): rank `p`, `tr(1) = 0` | consistent | none |
| 10.2 (b) | semisimple in the new Conventions | both representations semisimple, equal traces, 2.1 (b) | route stands without 10.1 | none |
| 10.3 | cited sections after renumbering | supplier §3.1 (a), §3.4 (h), (i), §3.5 (d)–(f), §3.7 (g), (h) exist at the head and say what is used | resolved | none |
| 10.7 (a)–(c) | `ℒ_v^Z ⊇ B¹`; `L₀` vanishing on coboundaries | class zero on `I_A` with trivial action: cocycle zero; `ℒ̄_v ⊆` solutions of `L₀,v = ℒ_v^Z` | inclusions and the length formula hold | none |
| 10.7 (d) | snake lemma | middle map bijective; coboundaries: cokernel `(Bⁿ)^G/a(Bⁿ)^G` via `b ↦ ab`; `B¹` divisible | gives the sequence of 9.3 | none |
| 10.7 (e) | `ρ(γ) − 1` invertible | `y = (ρ(γ) − 1)⁻¹c(γ)`, `dy(γ) = c(γ)`; `dy(γ) = 0 ⇒ y = 0` | unique normalised cocycle | none |
| 10.7 (f) | extension `Z(gc) = z(g)`; `ℓ = 2` | `Z(gc·h) = z(g) − g·z(h)` on both sides; `Z(cgc) = −Z(g)`; `M[2]` fixed since the character is odd-valued; `cor` at `c` is `0` | isomorphism at every `ℓ`; `res∘cor⁻ = x − x^c` | none |
| 10.7 (g) | kernel of `Z ↦ [Z]` | coboundaries `dy`, `y ∈ M^c`, vanish on the subgroups acting trivially: `M^c/M^{G_ℚ}` | matches the extension of 9.2 | none |
| 8.4 (N01) | declaration at the pin | values in `rootsOfUnity m (AlgebraicClosure K)`; value `σ(α)/α` | README's reading correct up to the transport | N01 |

- Source locators checked against a text: 11 names of `[ShortProof]` at its cited commit (`New.IsProfiniteRing`, the six of `Lib/GaloisRep/Hilbert90/TameActions` that 5.1 adds, `New.selmerModule`, `New.Selmer.shaLocalSet`, `New.Selmer.shaOdd`, `New.Selmer.range_selmerModuleMapOfInjective`); each exists in the file named and states what the README says. The change adds no literature locator; of the seeded sample, 2.3, 5.1, 10.1, 10.2, 10.3 and 10.7 lie in changed text and are in the table.
- Library declarations opened at the pin (19): the three Kummer-character declarations; `TauCeti.isSemisimpleRing_of_nondegenerate_regularTraceForm`, `TauCeti.isSemisimpleRing_iff_nondegenerate_regularTraceForm` (`TauCeti/RingTheory/Semisimple/Trace/Form.lean`); `Representation.nonempty_equiv_of_character_eq_of_isSemisimpleRepresentation`; Mathlib `Representation.IsSemisimpleRepresentation` and its module form; `Filter.hyperfilter` and four lemmas; `nonempty_sections_of_finite_inverse_system`; `IsAdicComplete.of_bijective_iff`; `integralAdeles`, `isCompact_integralAdeles`; `TauCeti.ContCohomology.SelmerStructure`, `selmerGroup`, `mem_selmerGroup_iff`; `explicitLongExact_H1A`, `explicitLongExact_H1B`.
- Cross-roadmap citations resolved (38), on main or at this head for the family: SelmerIwasawaCohomology §§2.1, 2.2, 2.5, 2.7, 2.9, 2.13, 2.18, 2.21, 2.22, 2.22a; ProfiniteCohomology Conventions (four items), §§2.1, 5.3, 5.5, 6.2, 6.3; ArithmeticGaloisDuality §§R02.1.2, R02.1.3; EulerSystemsAndKolyvaginSystems §§0.4, 0.6; ClassFieldTheory §13.1; IntegralHeckeAndGaloisDeterminants §§0.2, 0.5, 1.2; PadicLocalLanglandsForGL2Qp §0.3; PotentialAutomorphyInfrastructurePartII §§3.4, 4.1; AutomorphicGaloisRepresentationsPartII AG2.0, AG2.6 (rank one); IdelicReciprocityCountsAndCyclotomicClassGroups §§1.2 (b), 1.3 (a), (b); AdelicUnitaryGroupsAndAlgebraicModularForms §2.4 (e); CrystallineRepresentationsAndKisinModules §§3.1, 3.4, 3.5, 3.7.
- Record against the merge base: 10 layers, none removed; Layer 9, 9.2 and 10.7 retitled under their numbers and 10.8 absent, each under a decision of the human reviewers; 10.1 (a)–(c) and 10.7 (a)–(d) keep their letters and subjects. No roadmap on main or in this pull request cites §10.8 or the former anchors.
- Automatic checks: all passed. Dependency check: `depcheck: 45 roadmaps, 202 edges, 0 problem(s)`, no UPWARD or CYCLE line; every roadmap the change newly cites is on main.
- Elaboration: `lake env lean` on `Suggested.lean` exits with no message; the file is unchanged and declares nothing (its docstring says why), so no `#check` comparison and no one-tactic probe apply.
- Overlap check: read BaseChangeAndGaloisRepresentationsForUnitaryGroups, CongruencesOfTwistedThetaLifts, SelmerIwasawaCohomology; nothing shared: Selmer data, Selmer complexes and simple conditions are cited from SelmerIwasawaCohomology, and 9.2 owns only the structures `(S, T, (A_v, ℒ_v))` at places of `Ω`, the odd Selmer group and the component. No cited id is dropped by an open pull request; #4629 and #4656 conflict with this head in this README.

Source independence: changed passages only; 7 passages compared with 3 texts (the docstrings of `[ShortProof]` for the profinite condition and the three modules of cocycles; SelmerIwasawaCohomology §§2.9, 2.22, 2.22a; EulerSystemsAndKolyvaginSystems §0.4), none shared; largest share `[ShortProof]`, most of the locators; arrangement not compared: no layer added, removed or reordered.

Research link: Layers 6–8 adapt Chenevier–Harris (2013), Labesse (2011) and Barnet-Lamb–Gee–Geraghty–Taylor (2014) to definite unitary groups; Layer 9 fixes Selmer groups in the sense of Mazur–Rubin and Nekovář's Selmer complexes for Ribet's method (README *Origin* lines and SelmerIwasawaCohomology §§2.9, 2.21; README and that roadmap).

## Not verifiable

- The description beyond the part quoted to this review: it is cut off inside the paragraph on SecondMomentsOfPoincareSeries, so whether it reports the removal of 10.8 and the retitled 9.2, 10.7 and Layer 9, or an order with #4629 and #4656, was not read.
- 10.7 (g), the signs of the local components `b_v` of a cocycle of the Selmer complex: SelmerIwasawaCohomology §2.21 fixes the fibre up to its sign convention, and the README states its own ("the sign for which `res_∞ z = d b_∞`"); the statement was checked for that convention only.
- 6.4, the weight `a_τ = −n_τ` of the Hecke character in the sense of AG2.0: the rank-one statement of AG2.6 was read, the convention of untouched 6.4 was not recomputed.

## Source issues

- none

## For the human reviewers

- Decisions applied: 9.2, 9.3 state Selmer groups of classes under their numbers, the component at `2` is `H¹` of the Selmer complex strict at the real place, and no duality is used; cocycles remain only in *Method* paragraphs, routes and 10.7.
- Decision applied: 5.1 defines `ℤ`-adically profinite rings by the finite quotients and proves the ultrafilter criterion as 5.1 (a). Section 10.8 of main is therefore absent at the head (README, end of Layer 10); nothing cites it.
- Scope, unchanged: the route is `[ShortProof]`, a machine-checked proof cited by source path, not a refereed publication; it was read at its cited commit for the 11 names the change touches, not for the arrangement.
