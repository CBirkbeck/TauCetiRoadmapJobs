# Review of GradedCentresAndHQFTComparison (pull request #6725 at 7906e4f)
**Verdict:** accepted

**Summary.** The incremental update is accepted: the 25 changed lines restate how §0.2 uses the generalized dual construction of OcneanuRigidity §1.9 and pin the pivotal pairing names against Mathlib's exact pairings, and both are mathematically correct. There are no findings; two small corrections and no format notes, none blocking. The earlier limitations on source and diagram verification remain for human review.

## C01 — The Conventions send the reader to OcneanuRigidity §1.9 for a transport between duals that §1.9 does not state as a target

In the Conventions (line 68) the new sentence reads "Transport to the chosen native duals using the pairing comparisons of OcneanuRigidity §1.9." An implementer who opens §1.9 for a map from the pivotal dual V* to the chosen `Xᘁ` or `ᘁX` finds the dictionary of left/right names and the statement that the lifted pairings are identified by forgetting; an isomorphism between two duals of one object appears there only in a Check ("pairing-preserving isomorphisms"). That isomorphism is Mathlib's: `CategoryTheory.rightDualIso` and `CategoryTheory.leftDualIso` in `Mathlib/CategoryTheory/Monoidal/Rigid/Basic.lean`, each built from two exact pairings on the same object.

The sentence would be exact as, for instance, "Transport to the chosen native duals by Mathlib's `rightDualIso` and `leftDualIso`; OcneanuRigidity §1.9 fixes which pairing is which."

## C02 — The supplier section this roadmap relies on lists `Functor.mapExactPairing` as a Mathlib declaration; at the pins it is Tau Ceti's

The *Needs:* line of OcneanuRigidity §1.9, as this pull request writes it, ends "Mathlib left and right exact pairings, `CategoryTheory.Functor.mapExactPairing` and monoidal coherence". At the pinned libraries that declaration is in `TauCeti/CategoryTheory/Monoidal/Rigid/Functor.lean`; the pinned Mathlib has no declaration of that name. Nothing stated changes; the name belongs with the Tau Ceti items earlier on the same line. This roadmap's own README does not name the declaration.

## Previous findings

- none: the previous report, of ccec213, raised no finding, small correction or format note.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Conventions: (b_V,v_V) is Mathlib's right pairing, (b̃_V,ṽ_V) its left, opposite to the source | `ExactPairing X Y`: coevaluation 1→X⊗Y, evaluation Y⊗X→1; X=V,Y=V* and X=V*,Y=V | First gives 1→V⊗V*, V*⊗V→1 = (b,v), so V*=Vᘁ; second gives 1→V*⊗V, V⊗V*→1 = (b̃,ṽ), so V*=ᘁV. [GC] §2.3 calls ∨X⊗X→1 the left dual. | True; swapped labels fail to typecheck. | New sentence verified. |
| Conventions: d_V=v_V b̃_V | Vec over ℚ, V=ℚ² | b̃:1→V*⊗V, v:V*⊗V→1 compose; value 2 = dim V. | Typed and consistent with the labels above. | Untouched formula, recomputed against new sentence. |
| §0.2 inherited duals, as specialization of supplier §1.9 (source = D, target = C) | G trivial, C=C_e=finite-support C₃-graded ℂ-spaces, X=(δ_g,χ), χ(g)=ω=e^(2πi/3) | R-mate of σ⁻¹ has scalar ω⁻¹; on R⊗X: ω⁻¹·ω=1. With σ instead: ω·ω=ω²=−½−(√3/2)i≠1. L: inverse mate ω, half-braiding ω⁻¹, X⊗L scalar 1. | Evaluation is central only for the stated directions. | Supplier's mate directions agree with §0.2's use. |
| §0.2 "D is rigid, and the underlying object has the dual being lifted in C" | Finite-support ℤ-graded ℚ-spaces, D=C₀=Vec, X=δ₁ | Vec is rigid; δ₁ has dual δ₋₁ in C, none in C₀. Half-braiding against Vec is the canonical interchange; mate = interchange; evaluation scalar 1·1=1. | Dual must be taken in the ambient category, as written; lifted dual lies in degree −1. | Hypotheses match supplier (rigid source, objectwise dual in target). |
| §0.2 "C rigid and D stable under both dualities gives rigidity of the relative centre" | Identity inclusion D=C | Supplier: target rigid ⇒ Z(F) rigid; pinned `Center.hasRightDual` asks only `[HasRightDual X.1]`, `Center.rigidCategory` asks `[RigidCategory C]`. | Objectwise and whole-category forms agree with the pinned ordinary centre. | Wording verified. |
| Supplier contract: "§0.1 supplies the rigid source, and the rigid ambient category supplies both underlying duals" | Conventions' grading axioms at g=e; C=Vec_ℤ | Duality C_g→C_(g⁻¹) at g=e maps C_e to C_e; C_e full, so pairings lie in C_e: rigid. δ₁ᘁ=ᘁδ₁=δ₋₁ in C. | True; no finiteness of G used. | New paragraph verified. |
| `relativeCentreHom_comp` (statement unchanged; docstring of the module changed) | C=Vec over ℚ, A=B=E=ℚ, σ=ρ=τ=1, f=2, g=3 | Hypotheses 2=2, 3=3; conclusion 6·1=1·6. | Holds; elaborated type keeps `[Category C] [MonoidalCategory C]`. | None. |

The rows for untouched statements stand as in the previous review, of ccec213.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.2 | OcneanuRigidity §§1.1–1.2, 1.9 | §§1.1–1.2 on main; §1.9 added by this pull request at the end of Layer 1 | yes | §1.9 now states objectwise left and right duals for a monoidal functor with rigid source, pairings preserved by forgetting; §0.2 uses exactly that at the inclusion D→C. |
| 0.2 | TensorMoritaAndCentres §3.1 | main | yes | Ordinary finite centres; unchanged use. |
| 0.2 | PivotalSpherical §§2.1, 3.1–3.4 | main | yes | Scalar traces, composition pairing, dual bases, split simple families, field case; unchanged use. |

- Sources: 2 locators read for the changed passages: [GC] §2.3 (printed pp. 4–5; GC lines 188–213) for the left/right names, and §4.2 (printed p. 12; GC lines 632–636) for the rigid-inclusion statement. Both support the text. The seeded sample falls in changed text only at §0.2.
- Libraries at the pin: `ExactPairing`, `HasRightDual`, `HasLeftDual`, `rightDualIso`, `leftDualIso` in `Mathlib/CategoryTheory/Monoidal/Rigid/Basic.lean`; `Functor.RelativeCenter.forget` with its `Faithful` and `Monoidal` instances in `TauCeti/CategoryTheory/Monoidal/Center/Relative/Basic.lean`; `centerEquiv` in `.../Relative/Functoriality.lean`; `Center.hasRightDual`, `Center.rigidCategory` in `TauCeti/CategoryTheory/Monoidal/Center/Rigid.lean`; `Functor.mapExactPairing` in `TauCeti/CategoryTheory/Monoidal/Rigid/Functor.lean`.
- Cross-roadmap citations: 3 rows resolved for §0.2; the Conventions' citation of §1.9 resolves (C01). BraidedFusionAndModularData §5.2 at its open head still cites OcneanuRigidity §1.9.
- Automatic checks: every check of the worker passed (targeted build, dependency, section and supplier-gap checks). Dependency and section checks rerun, output below. Elaboration of `Suggested.lean`: one warning, the `sorry` of `relativeCentreHom_comp`. Nothing was set aside.
- Change audit: 25 changed lines in the folder (README 21, Lean module docstring 4); no section, target, source, layer or Lean statement added, removed or renumbered. Against the base, the pull request changes only this folder and OcneanuRigidity. `metadata.toml` keeps `core = true`. No fingerprint change.
- Pull request text: title and description read against this head; the description states the generalized §1.9, the retained consumer citations and the pairing-name comparison in the Conventions. No sentence contradicted.
- Filed text: none found.

```text
depcheck: 162 roadmaps, 885 edges, 0 problem(s)
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ReshetikhinTuraevSurgeryInvariants (#6675 at 25ff4f0); ModularFunctorsAndAnomalyReconstruction (#6794 at bf06185); TuraevViroStateSum (#6681 at a90209d); CrossedModuleHomotopyStateSums (#6715 at 4982587); TuraevViroCentreComparison (#6718 at 930351e)
sections: 0 finding(s) against fb53e3105924 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Overlap check: read OcneanuRigidity and BraidedFusionAndModularData for the changed ownership: OcneanuRigidity §1.9 owns the inherited duals of the relative centre, and §0.2 here and BraidedFusionAndModularData §5.2 cite it. The scope checks of TuraevViroCentreComparison, CrossedModuleHomotopyStateSums, ReshetikhinTuraevSurgeryInvariants, TuraevViroStateSum, ModularFunctorsAndAnomalyReconstruction, DiagrammaticCoherence, FusionExtensionsAndBrauerPicard and TensorGroupActionsAndEquivariantization stand from the earlier reviews; the change touches none of their objects.

Source independence: changed passages only: 5 passages compared with 1 source, [GC] §§2.3 and 4.2 (the overview sentence, the Conventions sentence, the inherited-duals paragraph of §0.2, the supplier-contract paragraph, the Lean module docstring); none shared, no reused material. Largest share remains [III], 16 of 44 citation groups. No layer was added, removed or reordered; the earlier comparison of contents stands: independent.

Research link: Turaev–Virelizier (2013, 2020) construct graded centres and use them to identify state-sum and surgery graph HQFTs; [GC] Theorem 5.1 and [III] Theorems 1.1–1.2. Sözer–Virelizier (2023), §8.8 and Theorem 9.5, place the pointed-group theory in crossed-module HQFTs. These connections are explicit in the sources.

Scope: mainstream mathematics — algebra/topology; verified article and author publication records: [GC], JPAA 217 (2013); [I–III], IJM 23/25/31 (2012/2014/2020); [Mü], JPAA 180 (2003); [SV], Advances in Mathematics 428 (2023); [TV], Birkhäuser (2017); [HQFT], EMS (2010).

## Filed text

Filed text: none found.

## Not verifiable

- Carried: [UC] Proposition 3.5 and Theorems 7.1/7.9 could not be read through the sources service; these untouched passages were not reopened.
- Carried: [HQFT] Chapter VII and [TV] Theorem 5.4, §15.7, Theorems 16.1–16.2, §17.4 and Lemma 17.2 remain book locators that were not read.
- Carried: the graphical details of [GC], [II] and [III] (including the diagram of formula (18)) were not verified visually; this review read the text of [GC] §§2.3 and 4.2 only.

## Source issues

- none

## For the human reviewers

- [UC] and the [TV]/[HQFT] book passages could not be read through the authorized service. Their independent locator and proof verification remains outstanding.
- The diagram images in [GC], [II] and [III] were not visually verified; the tensorator and colored-move checks exceed the algebraic types and small controls computed in the reviews.
