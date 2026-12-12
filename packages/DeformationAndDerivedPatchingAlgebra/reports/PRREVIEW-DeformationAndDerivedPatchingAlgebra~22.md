# Review of DeformationAndDerivedPatchingAlgebra (pull request #5289 at cc53cfa)

**Verdict:** accepted

**Summary.** An incremental re-review of the 10 lines of §1.17 and the supplier contracts changed since `3d228f4`, and a check of the title and description against this head. It is accepted with no finding: the three small corrections on §1.17 are repaired (the semilocal case is now Hamann's, complete Noetherian for the Jacobson radical; the coefficient field rests on two Tau Ceti declarations that exist at the pin and apply with base `ZMod p`; the second Check gives `J=0` as its reason), the new route is correct, and the description's file count now matches the head. One small correction and one format note remain, both on text the pull request does not touch and neither blocking; one question to the author is carried. Nothing is left for the human reviewers.

## C01 — Untouched text: §3.2 (README line 535) and the PurityOfBranchLocus contract (line 1957) cite `IsRegularLocalRing.globalDimension_le`, which neither pinned library declares

A reader who searches for the name finds nothing. The pinned Tau Ceti has `globalDimension_eq_ringKrullDim` and `globalDimension_le_ringKrullDim` for a regular local ring in `TauCeti/RingTheory/RegularLocalRing/ProjectiveDimension.lean`; naming one of them would fix both lines. The text is the same on `main`, so this can go in a separate pull request.

## N01 — Untouched text: §2.5's *Needs:* line (README line 433) points at SchemeAndStackFoundations §§4.3–4.4 "contracts above", which "Exact supplier contracts" does not list

That section lists SchemeAndStackFoundations §0.17, §§2.18–2.21, SF.2 and SF.5 only, and it stands below §2.5. A contract entry for §§4.3–4.4, or "the SchemeAndStackFoundations §§4.3–4.4 comparisons of the preceding paragraph", would make the line accurate. The line is the same on `main`.

## Questions for the author

- HilbertModularVarietiesAndShimuraCurvesPartII on `main` (its README, lines 467 and 1124) still declares `gap:power-series-cancellation` against this roadmap: the local case of §1.17, a relative form fixing a shared coefficient ring, and a `W(𝔽)`-linear correction. Is §1.17 meant to answer it in a later change? Its second paragraph covers characteristic `p` only. Not settled here because the pull request does not edit that roadmap.

## Previous findings

- The previous review, of `3d228f4`, had no finding (no R01). Its small corrections and format note are accounted for here.
- C01 (semilocal case of §1.17) — repaired: "Let `A` be a local ring, Noetherian or not, or a complete Noetherian semilocal ring (complete for its Jacobson radical)"; the induction sentence now says "complete Noetherian semilocal" too.
- C02 (coefficient field already in Tau Ceti) — repaired: the route and the *Needs:* line name `TauCeti.residueFieldSection`, `TauCeti.eq_residueFieldSection` and Mathlib `Algebra.FormallyEtale.of_isSeparable`; a paragraph under "From Tau Ceti" lists them. §1.10 is no longer cited, and no longer needed.
- C03 (reason in the second Check) — repaired: "As `S=k[[U]]` has no relations (`J=0`), the untwisting of the second paragraph turns it into the identity."
- C04 (description: changed Lean file) — repaired by the head: the pull request now changes 24 README files and three `Suggested.lean` files, as the description counts them, and ModpRepresentationsOfGL2OverLocalFields' line reads `continuous_subtypeVal`.
- C05 (`IsRegularLocalRing.globalDimension_le`) — not repaired, untouched text: C01 above.
- N01 ("contracts above") — not repaired, untouched text: N01 above.
- No repair introduced a new problem.

## Verified sound

| Statement | Instances tried | Computed left side | Computed right side | Result |
|---|---|---|---|---|
| §1.17 ¶1, semilocal hypothesis as changed | `A=k×k`, `n=1` | `A[[X]]=k[[X]]×k[[X]]`; idempotents of `S[[Y]]` are constants, so `S=S_1×S_2`, `S_i[[Y]]≅k[[X]]` | local case on each factor: `S_i≅k`, `S≅A` | holds; within Hamann Thm 5 |
| §1.17 ¶1, induction sentence as changed | `A` complete Noetherian semilocal, radical `J` | `A[[X]]` Noetherian; maximal ideals `(m,X)`; radical `(J,X)` | `A[[X]]` is `(J,X)`-adically complete since `A` is `J`-complete | class is stable; induction valid |
| §1.17 ¶2 route: section over `ZMod p` | `R` local, `𝔪`-adically complete, `Algebra (ZMod p) R`, finite residue field | scratch statement: any `ZMod p`-algebra section `s` of reduction | `s = TauCeti.residueFieldSection (ZMod p) R` by `TauCeti.eq_residueFieldSection`, instances from `of_isSeparable` | elaborates, no error, no `sorry` |
| §1.17 ¶2 route: every coefficient field is that section | ring section `s: k→R`, char `p` | `s(1)=1`, so `s(n·1)=n·1`: `F_p`-linear | a `ZMod p`-algebra section; unique | holds |
| §1.17 ¶2 route: `{x : x^q=x}` is the image | `R=F_4[[U]]`, `q=4` | image `{0,1,ω,ω²}`, each with `x⁴=x`; `x∈(U)`, `x⁴=x` gives `x(1−x³)=0`, `x=0` | `(x−y)⁴=x⁴−y⁴`: two solutions in one class differ by a solution in `(U)`, so are equal | set has exactly `q` elements: the image |
| §1.17 ¶2 route, closure under differences at `p=2`, `q=2` | `R=F_2[[U]]` | `(x−y)²=x²−y²` | solutions `{0,1}` | holds |
| §1.17 ¶2, negative control for finiteness | `k=F_p(t)`, `R=k[[T]]` | `t↦t` and `t↦t+T` both lift reduction | `k/F_p` not algebraic: no uniqueness; README assumes `k` finite | hypothesis needed, stated |
| §1.17 Check 2 as changed | `k=F_4`, `φ`: Frobenius on coefficients of `k[[U]]` | `φ(ω·1)=ω²≠ω·φ(1)`: not `k`-linear | `J=0`, so `σ_α` with `α=Frob` is defined on `S`; `σ_α⁻¹∘φ=id` | true, reason now the right one |
| "From Tau Ceti" paragraph (line 1949) | declarations at the pin | `residueFieldSection` needs `[Algebra.FormallySmooth k (ResidueField R)]`, `[IsAdicComplete (maximalIdeal R) R]` | `eq_residueFieldSection` adds `[Algebra.FormallyUnramified k (ResidueField R)]` | as the paragraph says |

Rows for untouched statements stand as in the previous review, of `3d228f4`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.17 | no other roadmap (Tau Ceti and Mathlib declarations only, since the change) | — | — | the three declarations opened at the pin |
| Downstream consumers, line 1888 | LocalGaloisDeformationRingsPartII §6.3 | yes, its README line 574 at this head | yes: it cancels the formal variables by §1.17, `𝔽`-linearly, the relations being monomials | also in its Dependencies (line 588) |

- Source locators: none in the changed lines beyond Hamann's Theorems 4, 5 and 8 (pp. 155–156, 158), read by the previous review and unchanged; the narrowed hypothesis is the one of her Theorem 5. None of the 15 seeded targets lies in the changed passages; the README flags no locator as unverified.
- Library at the pins (Mathlib `9a422c5`, Tau Ceti `f98bd9c`): `TauCeti.residueFieldSection`, `TauCeti.residue_residueFieldSection`, `TauCeti.eq_residueFieldSection` in `TauCeti/RingTheory/LocalRing/CoefficientField.lean`; `Algebra.FormallyEtale.of_isSeparable` in `Mathlib/RingTheory/Etale/Field.lean`. The Tau Ceti file is also present at `2fd255d`, the revision the README's "From Tau Ceti" list is headed with.
- Cross-roadmap citations resolved: 1 (the consumer line); LocalGaloisDeformationRingsPartII cites §1.17 on 2 lines at this head.
- Record against the merge base: 18 insertions, 0 deletions in the folder; the 9 layers are kept with their titles; §1.17 stands at the end of Layer 1 with the next free id.
- Dependency check: `depcheck: 35 roadmaps, 152 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: every check of this folder passed. Elaboration of `Suggested.lean`, which the change does not touch: 18 `sorry` warnings and nothing else. No declaration is added or changed, so the one-tactic probe has nothing new to test.
- Pull request text against this head: title (36 = 32 + 2 + 2), "35 new units in 12 supplier roadmaps" (the table's rows sum to 35), the file count (24 README files and three Lean files), the row "DeformationAndDerivedPatchingAlgebra | §1.17 | LocalGaloisDeformationRingsPartII" and the note listing §1.17 (Hamann) agree with the head. The folder is also changed by another open pull request of the same author whose head conflicts in this README; the description's shared-folders list names it and the order rule.

Overlap check: read DirectSummandsAndBigCohenMacaulay, IntegralClosureOfIdealsAndReductionsPartII and DeformationAndDerivedPatchingAlgebraPartII; nothing shared with the changed passages. Cancellation of formal variables is owned here (§1.17); existence and uniqueness of coefficient fields belong to Tau Ceti and are now cited.

Source independence: 3 passages compared (changed passages only: the opening and induction sentences of §1.17, the route of its second paragraph, the second Check) with 1 source, Hamann75, none shared beyond the standard words "complete Noetherian semilocal"; the route follows no source text (it is built on the Tau Ceti declarations); largest share of the change's locators Hamann75, 3 of 3; arrangement not compared, since no layer is added, removed or reordered.

Research link: §1.17 serves LocalGaloisDeformationRingsPartII §6.3, the special fibres of tame-type deformation rings of Breuil–Herzig–Hu–Morra–Schraen (2023, Corollary 4.2.6). The roadmap is the commutative algebra of patching (Khare–Wintenberger 2009; Calegari–Geraghty 2018). Rests on the README's summary and References and the consumer's README.

## Not verifiable

- none

Automatic checks set aside as false positives: a hand run of the checks reports the pull request's other roadmap folders as changes outside this folder; they are the pull request's own folders, each with a review of its own.

## Source issues

- none

## For the human reviewers

- none
