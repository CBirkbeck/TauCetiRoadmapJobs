# Review of DeformationAndDerivedPatchingAlgebra (pull request #5289 at 39804a1)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `4afc439` (0 lines), so this round reads the pull request's title and description against the head. Accepted with no finding: the title's count of 55 and what the description says of this folder (§1.17, the two §3.2 lines, the three list lines) agree with the files. One small correction to the description (it leaves out this roadmap's §5.4 where the consumer's §9.6 cites it) and one format note carried from the previous review; nothing is left for the human reviewers.

## C01 — The description's sentence on ModularityAndLanglandsExtensionsPartII §9.6 names this roadmap's §§5.2–5.3 only and gives the passage to the limit to §9.6, while the head gives it to this roadmap's §5.4

A reader of the description would conclude that §5.4 of this roadmap is not relied on for the closed `formal-torus-patching` declaration. The description says "the finite decorated choice of DeformationAndDerivedPatchingAlgebra §§5.2–5.3 applies to the enlarged data, and §9.6 proves that the actions pass to the limit". At this head, §9.6 of `TauCetiRoadmap/ModularityAndLanglandsExtensionsPartII/README.md` (lines 489–491) reads "the finite decorated choice of DeformationAndDerivedPatchingAlgebra §§5.2–5.3 keeps them, and §5.4 there carries them to `P_∞`, `H_{D,∞}` and `H_{G,∞}`"; its *Needs:* line cites §§5.2–5.4, and its supplier contracts list §5.4 (the limit presentation and its actions).

Text that would be right: "…so the finite decorated choice of DeformationAndDerivedPatchingAlgebra §§5.2–5.3 keeps them, and its §5.4 carries the actions to the limit".

## N01 — Untouched text: §2.5's *Needs:* line (README line 433) says the SchemeAndStackFoundations §§4.3–4.4 contracts are "above"

They stand below it, in the SchemeAndStackFoundations entry of "Exact supplier contracts". "Below" would be accurate. The line is the same on `main`, so this can go in a separate pull request.

## Questions for the author

- HilbertModularVarietiesAndShimuraCurvesPartII on `main` (its README, lines 303, 467 and 1124) still declares `gap:power-series-cancellation` against this roadmap. Is §1.17 meant to answer it in a later change? Not settled here because the pull request does not edit that roadmap.

## Previous findings

- The previous review, of `4afc439`, had no finding (no R01) and no small correction.
- N01 of that review ("contracts above" in §2.5) — not repaired, untouched text: N01 above.
- Its question to the author is carried.

## Verified sound

The diff since `4afc439` changes no statement; the rows are for the statements of this folder that the description names.

| Statement | Instances tried | Computed left side | Computed right side | Result |
|---|---|---|---|---|
| §1.17 power-invariance, same number of variables on both sides | `A=k[[Z]]`, `S=k`, one variable against two; `n=1` on both | `A[[X]]=k[[Z,X]]≅k[[Y_1,Y_2]]=S[[Y_1,Y_2]]`, yet `dim A=1`, `dim S=0` | with `n=1` on both: `k[[Z,X]]` has dimension 2, `k[[Y]]` dimension 1, no isomorphism | hypothesis "same `n`" needed and stated; agrees with the first Check |
| §1.17 unique coefficient field `{x : x^q=x}`, `k=F_4` | `S=F_4[[U]]`; `x=cU^n+…` with `n≥1`; coefficientwise Frobenius | `x^4` has order `4n≠n`, so solutions are constants: exactly 4 | `Σc_I U^I↦Σc_I²U^I` is additive and multiplicative in characteristic 2, fixes `F_2[[U]]`, moves `ω∈F_4` | ring automorphism not `k`-linear; untwisting needs relations over `F_p`, as stated |
| §3.2 regular-local bound, now `TauCeti.IsRegularLocalRing.globalDimension_eq_ringKrullDim` | field; `k[[x]]`; `k[x]/(x²)` | field: gl.dim 0 = dim 0; `k[[x]]`: `pd k=1` = dim 1 | `k[x]/(x²)`: `pd k=∞`, dim 0; not regular, excluded | equality holds on regular local rings only; declaration is in namespace `TauCeti.IsRegularLocalRing` |
| §5.2 finiteness of decorated classes (cited by the consumer's §9.6) | `T=F_3[z]/z²`, `d=1`, `X=T` | `K=|T|^d=9`; `End_T(X)=T` has 9 elements | bound `K^K=9^9`; the non-Noetherian source of the fourth Check has infinitely many actions | bound holds; Noetherian source needed, as the Check shows |

Rows for untouched statements stand as in the previous review, of `4afc439`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.2 (changed against `main`, unchanged since `4afc439`) | PurityOfBranchLocus §0.3 | yes, through that README's table of former section numbers (the §0.3 row: global dimension, finite free and minimal resolutions) | yes: the regular-local global dimension and `isRegularLocalRing_tfae` | the declaration named is at the pin |

- Folder since the previous head: 0 lines. Against `main`: 20 insertions and 2 deletions in `README.md` (§1.17, the §3.2 sentence, the PurityOfBranchLocus contract entry, one consumer line, one Tau Ceti contract paragraph, one reference); no layer and no Lean declaration removed or changed.
- Title and description against this head: 35 + 2 + 4 + 6 + 4 + 1 + 2 + 1 = 55, the title's number; the table of new units has 35 units in 12 suppliers, with the row "DeformationAndDerivedPatchingAlgebra | §1.17 | LocalGaloisDeformationRingsPartII" (that roadmap's Layer 6 Dependencies cite §1.17); the pull request changes 24 README files and 6 `Suggested.lean` files, each named in the description, and nothing outside `TauCetiRoadmap/`.
- The two §3.2 lines compared with the heads of #5277 and #3027: identical in both; #5277 ends its References with two further entries after Christensen–Iyengar, as the description says. #3027 does not touch §1.17 or the References.
- Library declarations opened at the pin: 4 (`TauCeti.IsRegularLocalRing.globalDimension_eq_ringKrullDim` in `TauCeti/RingTheory/RegularLocalRing/ProjectiveDimension.lean`; `TauCeti.residueFieldSection` and `TauCeti.eq_residueFieldSection` in `TauCeti/RingTheory/LocalRing/CoefficientField.lean`; Mathlib `Algebra.FormallyEtale.of_isSeparable` in `Mathlib/RingTheory/Etale/Field.lean`). `IsRegularLocalRing.globalDimension_le` occurs in neither pinned library, as the description says.
- Cross-roadmap citations resolved: 1 of this folder, plus the consumer citations of §1.17 (LocalGaloisDeformationRingsPartII) and of §§5.2–5.4 (ModularityAndLanglandsExtensionsPartII).
- Dependency check: `depcheck: 29 roadmaps, 125 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: every check of this folder passed. Elaboration of `Suggested.lean`: 18 `sorry` warnings and nothing else. No declaration changed, so the one-tactic probe has nothing new to test; none of the 15 seeded targets lies in a changed passage, and the README flags no locator as unverified.

Overlap check: read DirectSummandsAndBigCohenMacaulay, DeformationAndDerivedPatchingAlgebraPartII and LocalGaloisDeformationRings; nothing shared with a changed passage (none changed this round). #5277 and #3027 also change this README; the description states the order for #5277, and the lines #3027 shares are identical.

Source independence: changed passages only; no line of the folder changed, so 0 passages compared, and the comparison of the earlier reviews stands (2 passages with the Stacks project, none shared); arrangement not compared, since no layer is added, removed or reordered.

Research link: §1.17 serves LocalGaloisDeformationRingsPartII §6.3, the special fibres of tame-type deformation rings of Breuil–Herzig–Hu–Morra–Schraen (2023, Corollary 4.2.6). The roadmap is the commutative algebra of patching (Khare–Wintenberger 2009; Calegari–Geraghty 2018). Rests on the README's summary and References and the consumer's README.

## Not verifiable

- The description beyond the point where its quoted text is cut (inside the table of declarations that are not closed) was not read; it is outside this check.

## Source issues

- none

## For the human reviewers

- none
