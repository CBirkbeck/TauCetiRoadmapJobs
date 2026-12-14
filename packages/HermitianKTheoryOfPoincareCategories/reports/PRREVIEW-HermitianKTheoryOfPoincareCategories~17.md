# Review of HermitianKTheoryOfPoincareCategories (pull request #5314 at 28c861e)

**Verdict:** accepted

**Summary.** An incremental re-review of the 4 lines changed since `d8eca89`, together with a check of the pull request's title and description against this head: accepted, with no finding, no small correction and no format note. The two added passages (the *In Tau Ceti* line of §0.1 and the paragraph on the discrete coefficient carrier under *From Mathlib and Tau Ceti*) repair the previous review's one small correction; every declaration they name exists at the pinned Tau Ceti with the statement the README attributes to it. The title and the description's sentences on this roadmap agree with the head. Nothing is left for a human to decide.

## Previous findings

- The previous report (at `d8eca89`) had no finding (no R item); its one small correction is accounted for here.
- C01 of the previous report — repaired: §0.1 now ends with an *In Tau Ceti* line naming the carrier, its laws and the declarations for (i)–(iii) and two Checks, and *From Mathlib and Tau Ceti* says the discrete coefficient carrier is Tau Ceti's and keeps the dual and opposite-ring transport as targets.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| §0.1 *In Tau Ceti* line, (ii): `R(ε)` is `TauCeti.Antistructure.toModuleWithInvolution` | the pin's involution against the README's `J(x) = ε⁻¹x̄`; its second action | pin: `J x = ε⁻¹·σ(x)`, `s ⋆ x = x·σ(s)`; README: `J(x) = ε⁻¹x̄`, `(r⊗s)x = r x s̄`. `J²(x) = ε⁻¹·σ(σ x)·σ(ε⁻¹) = ε⁻¹εxε⁻¹ε = x` | Same object; the wrong `J = ε·σ` is excluded by the pin's body |
| §0.1 line, (i) and (iii) | `R(1)` over commutative `R` with identity involution; `R(−1)`; `2 = 0`; zero module over `R ≠ 0` | `toModuleWithInvolution_ofRingInvo_id`: `R(1) = trivial R R`; `toModuleWithInvolution_neg`: `R(−ε) = −R(ε)`; `2 = 0` gives `−J = J`; `R → End(0) = 0` not injective under `[Nontrivial R]` | Agree with the README's Checks 1–3 and 6 |
| Contracts paragraph: bijectivity of `s ↦ (s ⋆ −)` into `End_R(M)` becomes, after composing with `J`, bijectivity of `R → Hom_R(M₁,M₂)` | general `M`; `M = R(1)` | `J∘(s ⋆ −)(m) = J(J(s·Jm)) = s·J(m)`, the image of `s` under `1 ↦ J`; `φ ↦ J∘φ` is a bijection `End_R(M₁) → Hom_R(M₁,M₂)` since `J(rφm) = r ⋆ Jφm`. `R(1)`: `s ↦ s·x`, bijective onto `End_R(R)` | True |
| Contracts paragraph: the dual over `R^op`, its bidual identification and the opposite-ring transport are not in the pinned library | search of the pinned Tau Ceti and Mathlib for the carrier | `ModuleWithInvolution` occurs in one file only, `TauCeti/Algebra/Module/Involution.lean`; that file has no dual, bidual or opposite-ring transport declaration | True |

The rows of the previous reviews for the untouched statements stand as in the previous review, of `d8eca89`.

The changed passages add no cross-roadmap citation (the *Needs:* line of §0.1, citing GeometryOfNumbersAndQuadraticArithmetic §6.8a, is untouched and stands as in the previous reviews), so no supplier-citation table is owed.

- Library declarations opened at the pin: all 17 names of the *In Tau Ceti* line, plus the `InvolutiveNeg` instance, elaborated with `#check @` against the built module `TauCeti.Algebra.Module.Involution` (exit 0); bodies of `ModuleWithInvolution`, `secondAction`, `IsInvertible`, `trivial`, `isInvertible_trivial`, `toModuleWithInvolution`, `neg_eq_self_of_two_eq_zero`, `not_isInvertible_of_subsingleton` read in `TauCeti/Algebra/Module/Involution.lean`, and `Antistructure` in `TauCeti/RingTheory/Antistructure.lean`. Hypotheses match the README: (i) under `[Module.Invertible R M]` over a commutative semiring, the zero-module Check under `[Nontrivial R]`, the `𝔽₂` Check under `2 = 0`.
- Source locators: none falls in a changed passage; none of the 15 seeded targets lies in the changed lines, so none was re-read.
- Pull request text: the title's 19 is the description's 17 citations plus the two declarations ChromaticHomotopyTheory states itself. The sentences on this roadmap agree with the head: the *From GeometricTopology* subsection is gone and GeometricTopology is named only in Scope and ownership; no gap token remains; the pins named are `9a422c5` and `f98bd9c`, those of the manifest; §0.1 gains the *In Tau Ceti* line and the contracts gain the comparison paragraph; the two docstring sentences of `Suggested.lean` changed as described, no declaration changed. Against `main` the folder differs by 32 lines, one heading removed, no layer changed.
- Automatic checks: all passed on this head. Dependency check: `depcheck: 29 roadmaps, 123 edges, 0 problem(s)`, no UPWARD or CYCLE line. `lake env lean` on `Suggested.lean`: exit 0, no warning. The file declares nothing, so no signature comparison and no one-tactic probe applies.
- Nothing is changed outside the pull request's own ten folders (the diff against the merge base is empty there). Overlaps: of the two other open pull requests that change this pull request's folders, one merges cleanly and the other conflicts in GeneralAlgebraicKTheoryPartII only; no cited id dropped, none defined only by an open revision, none added twice.

Overlap check: read GeometryOfNumbersAndQuadraticArithmetic, GeometryOfNumbersAndQuadraticArithmeticPartII and KTheoryFiniteLocalFields as in the previous reviews; shared objects: the invertible module with involution, owner Tau Ceti at the pin with GeometryOfNumbersAndQuadraticArithmetic §6.8a for the derived coefficient line, consumed and now named here (§0.1); the finite `𝔽₂` Arf algebra, owner Tau Ceti, cited here; `W^q(𝔽₂) ≃ ℤ/2` is owned here (§7.9).

Source independence: changed passages only; the two added passages name library declarations and compare the library's definition with §0.1, with no prose from a source, so 0 passages compared with 0 sources (the wording was compared with the docstrings of the pinned file: the README's sentences are its own); largest share paper-iii, 95 of the README's named source references; no layer is added, removed or reordered, so the arrangement was not compared.

Research link: Layers 4, 7 and 8 state the main theorems of Calmès, Dotto, Harpaz, Hebestreit, Land, Moi, Nardin, Nikolaus and Steimle, *Hermitian K-theory for stable ∞-categories III* (2026): Ranicki's short-complex comparison, the classical GW fibre sequence, the genuine-to-symmetric ranges. §7.9's Arf isomorphism enters their Corollary 2.3.10. Rests on the README summary and paper-iii.

## Not verifiable

- The description as quoted for this review is cut inside its notes for review; what follows the cut was not read.
- Paper IV (the multiplicative L-to-Tate comparison of §§7.10–7.11) is not in the sources cache; no changed passage touches it.

## Source issues

- none

## For the human reviewers

- none
