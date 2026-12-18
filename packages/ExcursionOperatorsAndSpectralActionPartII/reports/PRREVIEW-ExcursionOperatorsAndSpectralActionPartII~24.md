# Review of ExcursionOperatorsAndSpectralActionPartII (pull request #4856 at 07d4593)

**Verdict:** accepted

**Summary.** An incremental re-review of the 48 lines changed since `05a3627`: all of them are in the generated `STATUS.md` and `PROGRESS.md`, which arrive with the merge of main; the README and `Suggested.lean` are unchanged, and the previous small correction on the description (eight shared READMEs, now nine) is repaired. Accepted: no finding, one small correction (the pinned Tau Ceti now proves the one theorem `Suggested.lean` states with `sorry`) and one format note carried over, neither blocking; nothing is left for a human to decide.

## C01 — The pinned Tau Ceti proves the one theorem that `Suggested.lean` states with `sorry`

An implementer who takes `Suggested.lean` as the list of what is still to prove is sent to a theorem that is done, and §2.4(a) of the README does not say that the library has it. At the pin (`f98bd9c`), `TauCeti.weightPushforward_sum_abs_sub_uniform_le` in `TauCeti/Algebra/Lie/HighestWeight/Weyl/Equidistribution.lean` is a proved theorem whose binders, hypotheses and conclusion agree term for term with `weightPushforward_sum_abs_sub_uniform_le` of `TauCetiRoadmap/ExcursionOperatorsAndSpectralActionPartII/Suggested.lean` (line 51): the same base `b`, surjection `φ` from the root lattice onto a finite `A`, highest weight `(2 * m) • twoWeylVector`, and bound `C / m`.

The smallest change: §2.4(a) keeps its statement and gains the line `` *In Tau Ceti:* `TauCeti.weightPushforward_sum_abs_sub_uniform_le`. `` after it; `Suggested.lean` drops the restatement, and its module docstring says that §2.4(a) is realised at the pin and that the remaining headline theorems are not statable, as it already lists them. The README item is not removed.

## N01 — Sources are still cited by line numbers of a private text extraction

64 lines of the README carry "H26 line N", "HKW22 line N", "FS24 line N", "FU25 line N" or "KAL18 line N" beside the published locators. A reader with the papers cannot find these. Keep the theorem, section and printed page, and drop the line numbers.

## Deferred findings

- D01 — stands

## Previous findings

- The report on `05a3627` had no finding (R).
- C01 (small correction) — repaired: the description now reads "#4629 changes nine of these READMEs and conflicts with this one in three of them", with PadicHodgeTheory among the other six; a trial merge at this head confirms it.
- N01 (format note) — not repaired: 64 lines carry "line N" locators; written again as N01 above.

## Verified sound

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| (no section changed) §§2.4, 3.1, 5.1 *Needs:*, Layer 2, 3 and 5 Dependencies, supplier contract | EndoscopicTransferAndUnitaryTraceComparison §2.18 | yes, heading at this head | yes | supplier README unchanged since `05a3627` |
| §3.2 route and *Needs:*, Layer 3 Dependencies, supplier contract | EndoscopicTransferAndUnitaryTraceComparison §2.22 | yes, heading at this head | yes | supplier README unchanged since `05a3627` |
| Conventions, §§0.1, 0.3, 3.2, Layer 0 and 3 Dependencies | EndoscopicTransferAndUnitaryTraceComparison §§2.19–2.21 | yes, three headings | yes | supplier README unchanged since `05a3627` |
| §§1.2, 4.1 *Needs:*, Layer 1 and 4 Dependencies, Scope and ownership | SmoothRepresentationsOfLocalGroups §SR.3a.1 | yes | yes | that README gained SR.5.4 from main and renumbers SR.5.4–SR.5.5 only; SR.3a.1 untouched |
| §2.4 *Needs:*, Layer 2 Dependencies (cited by the changed status text) | BunGAndNewtonStrata §§1.46, 1.48 | yes, two headings | yes | README unchanged since `05a3627` |

| Statement | Instances tried | Values on each side | Result | Change |
|---|---|---|---|---|
| §2.4(b) as the changed status text cites it: the kernel of `N_Γ → (N/Q)_Γ` is finite for an elliptic action, killed by (number of roots)! | `SL₂`, `PGL₂`, `GL₂`, elliptic torus, `Γ = ℤ/2` | `SL₂`: `ℤ/2 → 0`, kernel `ℤ/2` (two rational classes), `2! = 2` kills it; `PGL₂`: `ℤ/2 → ℤ/2`, kernel 0; `GL₂`: `ℤ → ℤ`, kernel 0, `N_Γ` infinite | consistent with §2.3's `H_g` and with the README's count of classes | none |
| `weightPushforward_sum_abs_sub_uniform_le` (§2.4(a); C01) | `sl₂`, `A = ℤ/2`, `m = 1, 2`; statement against the pinned theorem | `m = 1`: weights `kα`, `|k| ≤ 2`, masses 3/5, 2/5, distance 1/5; `m = 2`: 5/9, 4/9, distance 1/9; both ≤ `(1/2)/m`; pinned statement identical | true, and proved at the pin | C01 |
| Description: #4629 "changes nine of these READMEs and conflicts with this one in three of them" | READMEs both change; trial merge of the two heads; trial merge of #4629 with main | 9 shared; conflicts in AutomorphicFormsOnReductiveGroups, this README, IgusaVarietiesAndTorsionConcentrationPartII; PadicHodgeTheory conflicts with main already, same hunk | true | none |
| Description: in this README "both rewrite the Layer 0 and Layer 4 dependency lines" | conflict hunks of the trial merge | 2 hunks, under Dependencies of Layer 0 and of Layer 4 (AG2.6 against §§AG2.6.12–AG2.6.13) | true | none |
| Description: `gap:kazhdan-cuspidal-decomposition` stays declared with a sentence; `gap:irreducible-character-independence` kept | labels at the head; merge-order positions | 3 and 8 occurrences; 11 labels in all; positions 220 and 329 | true | none |
| Description: "51 README files and fourteen Lean files" | files changed against main at `07d4593` and at the pull request's present head `8d7ec26` | `07d4593`: 51 + 13; `8d7ec26`: 51 + 14 (it adds BorelRegulators' Lean file and changes nothing in this folder) | true of the present head | none |

The rows for the other statements stand as in the previous review, of `05a3627`.

- The change since `05a3627`: `STATUS.md` (41 lines) and `PROGRESS.md` (7 lines), both generated and identical to main's; README and `Suggested.lean` unchanged. Against main the folder differs by 25 replaced README lines: no heading, layer or Lean declaration removed or added.
- Nothing outside `TauCetiRoadmap/` changes against main: 64 files in the 51 folders the pull request names.
- Cross-roadmap citations resolved: 11 headings (EndoscopicTransferAndUnitaryTraceComparison §§2.18–2.22, SmoothRepresentationsOfLocalGroups §SR.3a.1, BunGAndNewtonStrata §§1.46–1.49, SmoothRepresentationsOfLocalGroupsPartII §3.2).
- Library declarations opened: 1 (`TauCeti.weightPushforward_sum_abs_sub_uniform_le`, `TauCeti/Algebra/Lie/HighestWeight/Weyl/Equidistribution.lean`). Source locators checked: 0 new (the seeded sample falls in no changed passage); venues of H26, HKW22 and FU25 read from their first pages.
- Automatic checks: all passed. Dependency check: `depcheck: 41 roadmaps, 143 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration with `lake env lean`: one warning, `declaration uses 'sorry'` at line 51; no `set_option`; the one elaborated signature keeps all its binders.

Overlap check: read HeckeStacksAndLocalShtukas, IgusaVarietiesAndTorsionConcentration, EndoscopicTransferAndUnitaryTraceComparison and LanglandsParametersAndPacketsDictionary (the list by results and headings is empty); nothing shared. No id this README cites is dropped by an open pull request, and none is defined only by an open revision; the conflict with #4629 in this README is stated in the description with its order, and #5417 merges without conflict.

Source independence: changed passages only; 0 passages compared (the changed lines are generated status text with no source locator); largest share H26, as in the previous reviews; no layer added, removed or reordered, so the contents were not compared.

Research link: The roadmap plans Hansen's theorem (H26, Forum of Mathematics, Pi, 2026) that the Fargues–Scholze image of the spectral Bernstein centre is very stable, with the inner-form map τ_G; it uses the character formula of Hansen–Kaletha–Weinstein (HKW22), Fu's weight equidistribution (FU25) and Fargues–Scholze (FS24). Rests on the README's summary and H26 §1.1.

Scope: mainstream mathematics — representations of p-adic groups; headline targets in Hansen, Forum of Mathematics, Pi 14 (2026), e10, with Hansen–Kaletha–Weinstein, Forum of Mathematics, Pi 10 (2022), e13; venues read from the articles' first pages; Fu's arXiv preprint supports one lemma; no source author is the pull request's author.

## Not verifiable

- The description's counts for the whole pull request (183 declarations, 136 citations, 47 closed by the consumer, 106 new units) were not recounted this round; only the sentences about this roadmap and the file counts were read against the head.
- The description's sentences about the other fifty folders were not read against their files: each folder has a review of its own.

## Source issues

- none

## For the human reviewers

- none
