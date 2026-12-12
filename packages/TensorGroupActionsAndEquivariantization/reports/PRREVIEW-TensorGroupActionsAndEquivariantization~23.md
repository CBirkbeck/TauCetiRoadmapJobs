# Review of TensorGroupActionsAndEquivariantization (pull request #5360 at d2ae376)

**Verdict:** accepted

**Summary.** An incremental re-review of the 54 lines changed since `b841787`. The three small corrections and the format note of the previous review are repaired: the Hopf suppliers of 1.1a are named in the Summary, on its needs line and in the supplier contracts, each cited section was reopened on main and states what is used; the Conventions now put 0.1 and the abelian and tensor constructions of 1.1 over an arbitrary field, which was recomputed on three instances; the description now describes the change against main. No finding: accepted, with one small correction, not blocking. One licence question is left for a human, as before.

## C01 — The rewritten Conventions no longer say which field 1.2, 1.3 and 0.2–0.4 are over

A reader of 1.2 ("For fusion C with |G| invertible", line 332) can no longer read the field off the Conventions. The earlier sentence put every general construction over an algebraically closed field of arbitrary characteristic. The new one (lines 37–43) speaks of 0.1 and 1.1 (arbitrary field), of the finite-category and FP-dimension conclusions of 1.1 (the suppliers' hypotheses) and of "fusion and inverse-construction results in Layers 2–3" (algebraically closed, characteristic zero). The fusion statement of 1.2 is in Layer 1, holds in any characteristic prime to |G|, and needs End(X)=k for simple X: its central extension by k× and the classification by representations on which k× acts by scalars use it. The crossed product of 1.3 with its FP-dimension formula is in the same position.

One clause repairs it, for example after "over an arbitrary field k": "The other sections of Layers 0–1 are over an algebraically closed field of arbitrary characteristic, as their finite-tensor suppliers are."

## Previous findings

- The previous report (of `b841787`) had no finding; its three small corrections and its format note are accounted for here.
- C01 (title and description against main) — repaired: the description opens "Revises TensorGroupActionsAndEquivariantization on main; no section is removed or renumbered", lists §§1.1a, 1.1b, the additions to 3.2 and Layer 4, and the three new suppliers.
- C02 (suppliers of 1.1a unnamed) — repaired: the needs line reads "HopfologicalAlgebra §§2.1, 3.1 … QuantumGroups §8.5 … HopfBraidingAndDoubles §§0.1, 1.1, 2.1–2.2", and a `### From HopfologicalAlgebra, QuantumGroups and HopfBraidingAndDoubles` entry stands in the supplier contracts.
- C03 (1.1a and 1.1b over any field against the Conventions) — repaired: "The action constructions of §0.1 and the abelian and tensor constructions of §1.1 are over an arbitrary field k." The rewrite leaves 1.2, 1.3 and 0.2–0.4 without a stated field (C01 above).
- N01 (wording) — repaired: "and 1#g"; the capitals are gone; the heading reads "the smash algebra"; "**Checks.**" replaces "**Controls.**"; the needs line reads "[EGNO] §4.15 gives the action formalism; the explicit comparison is proved here from these suppliers."

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Conventions: abelian and tensor constructions of 1.1 over an arbitrary field | C=Vec over 𝔽₂, G=C₂; C=Vec over ℚ, G=C₃ | C^G=Rep_𝔽₂(C₂): abelian, tensor, U exact and faithful, I(k)=k[C₂] with both adjunctions, not semisimple (2 not invertible); Rep_ℚ(C₃) semisimple (3 invertible) | true | none |
| Conventions: "Full faithfulness of the Rep_k(G) embedding requires End_C(1)=k" | k=ℝ, C=Vec_ℂ as ℝ-linear category, C₂ acting by conjugation | End_C(1)=ℂ≠ℝ; C^G≃Vec_ℝ by descent; trivial and sign characters both go to a line, Hom between images is ℝ, Hom_G(triv, sign)=0 | hypothesis needed, as stated | none |
| Conventions: field of the other Layer 0–1 sections | 1.2 with fusion C, simple X | extension by k× and scalar cocycle need End(X)=k; no sentence of the Conventions covers Layer 1 fusion | unstated | C01 |
| 1.1a: pivot `u v^-1`, twist `v^-1` as supplied | supplier text | HopfBraidingAndDoubles §2.1: "g=u v⁻¹ is grouplike and implements S²"; §2.2: twist is the action of v⁻¹ | agrees | none |
| 1.1a Check: C₂ by inversion on k[C₃] | generators c, g | (1#g)(c#1)=c⁻¹#g≠c#g; dimension 6; relations of S₃ | true | none |

The rows of the previous review for the untouched statements stand as in the previous review, of `b841787`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1a | HopfologicalAlgebra §2.1 | yes, on main | yes | tensor of all H-modules needing only a bialgebra; internal Hom action through S⁻¹ for the dual |
| 1.1a | HopfologicalAlgebra §3.1 | yes, on main | yes | smash product, universal property, compatible modules |
| 1.1a | QuantumGroups §8.5 | yes, on main | yes | "Tensor, dual and explicit Clebsch–Gordan theory"; the finite Hopf-module category |
| 1.1a | HopfBraidingAndDoubles §0.1 | yes, on main | yes | tensor and rigid comparisons, antipode-dependent rigidity kept apart |
| 1.1a | HopfBraidingAndDoubles §1.1 | yes, on main | yes | R-matrix as a unit of H⊗H, braiding τ∘R on all left modules, no finiteness |
| 1.1a | HopfBraidingAndDoubles §2.1 | yes, on main | yes | Drinfeld element, grouplike pivot g=u v⁻¹ |
| 1.1a | HopfBraidingAndDoubles §2.2 | yes, on main | yes | balanced twist by v⁻¹; ribbon on Rep_fd(H) |
| 1.1 (Conventions) | FiniteTensorAndExactModuleCategories | yes, on main | yes | its Conventions: algebraically closed field, arbitrary characteristic, as the new sentence says |
| 1.1 (Conventions) | SheafTheoreticSmithTheory §7.3 | yes, on main | yes | a discrete group acting coherently on an additive category: no field hypothesis, so an arbitrary field is covered |

- Source locators checked against the text: none new; the change adds no locator (the [EGNO] §4.15 reference on the needs line of 1.1a stands as checked before). Of the seeded sample, 0.1, 1.1 and 1.1a lie in the change; 1.1b's text is unchanged.
- Cross-roadmap citations resolved: 9 rows above, each on main. None of the three Hopf suppliers cites this roadmap.
- Library declarations opened: none (the change names none). `Suggested.lean` is unchanged and declares nothing: no one-tactic probe, no signature comparison.
- Record: no layer or heading removed or retitled against the merge base; one heading retitled within this pull request's own addition (1.1a) and one supplier-contract heading added; nothing changed outside the folder.
- Elaboration of `TauCetiRoadmap/TensorGroupActionsAndEquivariantization/Suggested.lean`: exit 0, no error, no warning. Automatic checks: all passed.
- Dependency check: `depcheck: 35 roadmaps, 151 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Pull request text: title and description read against the head; each sentence about the folder holds, and the open revision of VertexOperatorAlgebrasAndTensorCategories is named as a dependency.
- Overlap check: read ConcreteFusionCategories, BraidedFusionAndModularData, FusionExtensionsAndBrauerPicard; nothing shared (as in the previous review; the change touches no ownership). The other open pull request touching this folder merges cleanly with this one.

Source independence: changed passages only; 3 passages compared with 1 source ([EGNO] §4.15 and Definition 4.15.1), none shared; largest share [EGNO], 13 of 33 bracketed citations; arrangement not compared, the change adds, removes and reorders no layer.

Research link: Layers 1–3 are the equivariantization and de-equivariantization theorems of Drinfeld–Gelaki–Nikshych–Ostrik (2010) and Etingof–Gelaki–Nikshych–Ostrik (2015); 0.3 and Layer 4 are the local-module description of vertex operator algebra extensions of Kirillov–Ostrik (2002) and Huang–Kirillov–Lepowsky (2014). Rests on the README's references and on [EGNO], [DGNO], [HKL] as read.

## Not verifiable

- The reference entry's statements about declarations of the external Lean repository: not reopened (unchanged).
- The description's statements about a hosted build and an independent review: not checkable from the head.

Automatic checks set aside as false positives: none.

## Source issues

- none

## For the human reviewers

- Licence: the reference entry of the README lists the unpublished Lean repository `jcguu95/Lean_VOA` (Apache 2.0, file headers crediting Fedor K. Popov) as a proof source, naming six files and five declarations; README says no code is adapted.
