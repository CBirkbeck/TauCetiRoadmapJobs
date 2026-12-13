# Review of DeformationAndDerivedPatchingAlgebra (pull request #5289 at aa3a6a0)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `ad44e75` (0 lines), so this round reads the title and the description against this head. It is accepted with no finding: the title's 51 and the description's counts agree with the head, and what the description says of this folder (§1.17 and its consumer, §3.2 and the PurityOfBranchLocus entry) is true of the files. Two small corrections concern the description, one sentence that the heads of #3027 and #5277 have overtaken and one that credits §§5.2–5.4 with more than they state, and one format note on untouched text is carried; none blocks, and nothing is left for the human reviewers.

## C01 — The description's sentence on how §3.2 and the PurityOfBranchLocus entry meet #5277 and #3027 no longer describes their heads

The first bullet says "the two lines read word for word as in #5277, and #3027, which makes the same correction in other words, conflicts on them with whichever of the two merges first." A reader planning the merges is told of a conflict that is gone and not told of the one that exists. At its head `a4a420e`, #3027 has both lines byte for byte as this pull request has them (its commit `6306120` reworded them), and a trial merge of the two heads leaves this README without conflict. The agreement with #5277 (head `a873d03`) on the two lines still holds, but the two pull requests do conflict in this README: each appends to the end of the References, after the Christensen–Iyengar entry, this one the Hamann entry and #5277 the entries for Caraiani–Emerton–Gee–Geraghty–Paškūnas–Shin and Hu–Paškūnas.

A sentence that would be right: "the two lines read word for word as in #5277 and #3027; #5277 also appends to the end of this README's References, so whichever of the two merges second keeps all three new entries there."

## C02 — The description says §§5.2–5.4 carry the `Ĝ_m^γ[2]`-actions to the limit, which those sections do not state for decorations beyond their own

The bullet on ModularityAndLanglandsExtensionsPartII says its §9.6 keeps the actions "as decorations of the finite-level data, which DeformationAndDerivedPatchingAlgebra §§5.2–5.4 carry to the limit". A reader takes it that this roadmap states patching with an extra group action. It does not: the finite module patch datum of §5.2 (README line 1012) records a based matrix, its quotient, the action of `A`, the surjection `φ` and the augmentation, and the finiteness target of §5.2 and the limit of §5.4 are stated for those; a twist acts on the pseudodeformation ring by ring automorphisms and is not part of the `A`-action. The consumer's README is more careful: its §9.6 gives the reason the finite-choice argument still applies (finitely many values at each cutoff) and its Check says the simultaneous actions are proved in §§9.6–9.7.

The description would be accurate as: "…as further decorations of the finite-level data; they take finitely many values at each cutoff, so the finite-choice argument of DeformationAndDerivedPatchingAlgebra §§5.2–5.4 applies to the enlarged data, and §9.6 proves that the actions pass to the limit."

## N01 — Untouched text: §2.5's *Needs:* line (README line 433) says the SchemeAndStackFoundations §§4.3–4.4 contracts are "above"

They stand below it: the SchemeAndStackFoundations entry of "Exact supplier contracts" (line 1956) is where Sections 4.3–4.5 are listed. "Below" would be accurate. The line is the same on `main`, so this can go in a separate pull request.

## Questions for the author

- HilbertModularVarietiesAndShimuraCurvesPartII on `main` (its README, lines 467 and 1124) still declares `gap:power-series-cancellation` against this roadmap. Is §1.17 meant to answer it in a later change? Not settled here because the pull request does not edit that roadmap.

## Previous findings

- The previous review, of `ad44e75`, had no finding (no R01).
- N01 of that review ("contracts above" in §2.5) — not repaired, untouched text: N01 above, with its wording corrected (the contract entry does list Sections 4.3–4.5; only "above" is wrong).
- Its question to the author is carried.

## Verified sound

| Statement | Instances tried | Computed left side | Computed right side | Result |
|---|---|---|---|---|
| §1.17, first paragraph (cited by the description's table of new units) | `A=k[[Z]]`, `S=k`, `n=1` against `(1,2)` variables | `A[[X]]=k[[Z,X]]`; `S[[Y]]=k[[Y]]`, dimension 2 against 1 | `S[[Y₁,Y₂]]=k[[Y₁,Y₂]]≅A[[X]]` with `A≇S` | equal variable counts needed, stated; the Check agrees |
| §1.17, second paragraph: `{x : x^q=x}` is the coefficient field | `k=F₄`, `A=k[[U]]`, `x=c+m`, `m` in the maximal ideal | `x⁴=c⁴+m⁴=c+m⁴` | `x=c+m`, so `m(1−m³)=0`, `m=0` | the set is `F₄`, 4 elements, one per residue class |
| §1.17 as LocalGaloisDeformationRingsPartII §6.3 uses it | `A=R^{λ,τ}/ϖ`, `S=𝔽[[U]]/(U₁U₂,…)`, `2f` variables each side | `A`: complete Noetherian local, characteristic `p`, finite residue field | `J` generated by monomials, coefficients in `F_p` | both hypotheses of §1.17 met; `𝔽`-linear form applies |
| §3.2 and the contract entry, as the description quotes them | DVR, `M=k` (`e=0`); `k[[x,y]]`, `M=A/(x)` (`e=1`) | `pd M`: 1; 1 | `d−e`: 1; 1 | holds; name declared at the pin |
| §5.2 datum against the description's "carry to the limit" | `T=F₃[z]/z²`, `X=T`, a twist by `−1` on the coefficient ring | datum has 5 components; none a semilinear automorphism | consumer adds finitely-valued decorations itself | C02 |

Rows for untouched statements stand as in the previous review, of `ad44e75`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| (no section of this folder changed) | — | — | — | citations of this folder by the pull request's other folders, resolved at this head, follow |
| LocalGaloisDeformationRingsPartII §6.3 | DeformationAndDerivedPatchingAlgebra §1.17 | yes, README line 329 | yes: same number of variables, finite residue field, `F_p`-coefficient relations | row above |
| AlgebraicModuliForArithmeticGeometry §7.10.3 | DeformationAndDerivedPatchingAlgebra §§1.10, 2.5, 3.3 | yes, lines 194, 423, 564 | §1.10 residue extension with `m_R R'=m_R'`; §2.5 `r≤dim V`; §3.3 read by title and first paragraphs only | that folder has its own review |
| ModularityAndLanglandsExtensionsPartII §9.6 | DeformationAndDerivedPatchingAlgebra §§5.2–5.4 | yes, lines 1010–1058 | for the datum of §5.2; the extra decorations are the consumer's | C02 |

- Folder against the previous head: `git diff ad44e75 aa3a6a0` on the folder is empty. Against `main`: 20 insertions, 2 deletions, one heading added (§1.17), no layer or Lean declaration removed or changed.
- Description against this head: 35 + 2 + 4 + 5 + 4 + 1 = 51, the title's number; the table of new units has 12 rows and 35 units; the table of declarations not closed has 19; the diff against `main` has 24 README files and five `Suggested.lean` files, the five the description names; nothing changes outside `TauCetiRoadmap/`. The row "DeformationAndDerivedPatchingAlgebra | §1.17 | LocalGaloisDeformationRingsPartII" stands. The quoted description is cut; the part after the cut was read on the live pull request for what it says of this folder (§1.17 "Hamann" among the targets resting on a source; §§1.10, 2.5, 3.3 cited by AlgebraicModuliForArithmeticGeometry §7.10.3, and this README does not cite that roadmap back: true).
- Trial merges of this head with the open heads that change this README: #5277 (`a873d03`) conflicts in the last line of the References only; #3027 (`a4a420e`) and #5417 merge cleanly in this README; the two §3.2 lines are identical in all three.
- Library at the pins: `TauCeti.IsRegularLocalRing.globalDimension_eq_ringKrullDim` and `TauCeti.isRegularLocalRing_tfae` in `TauCeti/RingTheory/RegularLocalRing/ProjectiveDimension.lean`; `TauCeti.residueFieldSection` and `TauCeti.eq_residueFieldSection` in `TauCeti/RingTheory/LocalRing/CoefficientField.lean`; `Algebra.FormallyEtale.of_isSeparable` in `Mathlib/RingTheory/Etale/Field.lean`.
- Dependency check: `depcheck: 36 roadmaps, 152 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: every check of this folder passed. Elaboration of `Suggested.lean`: 18 `sorry` warnings and nothing else. No declaration changed, so the one-tactic probe has nothing new to test; none of the 15 seeded targets lies in a changed passage, and the README flags no locator as unverified.

Overlap check: read DirectSummandsAndBigCohenMacaulay, DeformationAndDerivedPatchingAlgebraPartII and LocalGaloisDeformationRings; nothing shared with a changed passage (none changed). #5277 adds §§4.8–4.9 and #3027 §3.12a to this roadmap, ids this pull request does not use.

Source independence: changed passages only; none changed since `ad44e75`, so 0 passages compared, and the comparison of the previous review stands (2 passages with the Stacks project, none shared); arrangement not compared, since no layer is added, removed or reordered.

Research link: §1.17 serves LocalGaloisDeformationRingsPartII §6.3, the special fibres of tame-type deformation rings of Breuil–Herzig–Hu–Morra–Schraen (2023, Corollary 4.2.6). The roadmap is the commutative algebra of patching (Khare–Wintenberger 2009; Calegari–Geraghty 2018). Rests on the README's summary and References and the consumer's README.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
