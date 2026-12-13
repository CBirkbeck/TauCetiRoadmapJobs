# Review of EulerSystemsAndKolyvaginSystems (pull request #5442 at 8d1b967)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review in which the folder has not changed since `0668b63`, so this round reads the pull request's title and description, as they stand now, against the head. What they say of this roadmap is accurate: the one change against `main` is the last sentence of §8.41's *Needs:* paragraph set as a paragraph of its own, word for word, and BeilinsonFlach on `main` needs §§8.40–8.41 here while §8.41 needs nothing from it. No finding and no format note; one small correction, on a change in another folder of the pull request that the shared description leaves unstated. Nothing is left for a human to decide.

## C01 — The description does not say that the pull request gives `LogCalabiYauPairs` a `Suggested.lean` and changes the supplier lists of its §5.3

A reader of the description expects, outside the five folders its opening paragraph names, section moves and narrowed needs only, and for `LogCalabiYauPairs` one rewritten citation in §5.3. The head does more there. It adds the file `TauCetiRoadmap/LogCalabiYauPairs/Suggested.lean` (53 lines, one theorem, `cycle_classes_independent_and_saturation_index_sq_dvd`), whose statement leaves the fenced Lean block of the README, the README now saying that the lattice conclusions of §8.3 "are stated in `Suggested.lean`". It also drops SchemeAndStackFoundations §4.9 from the Dependencies of Layer 5 and from §5.3's uses in the supplier contracts, and names `projectiveSpace_cohomology` (§2.6) and `projectiveLine_characterisation` (§3.2) there for §5.3. The description's only sentence on that folder is the bullet "`LogCalabiYauPairs` §5.3: "§§4.0 and 6.4 of the same roadmap" is written out as …".

This concerns the shared description, not this roadmap's files. A sentence that would be right, added among the changes that are not about cycles and named in the opening paragraph's list of exceptions: "In `LogCalabiYauPairs`, the Lean statement of the lattice conclusions of §8.3 moves, unchanged, from a code block of the README to a new `Suggested.lean`; the Dependencies of Layer 5 and the SchemeAndStackFoundations contracts no longer cite §4.9 for §5.3 and name the declarations of §§2.6 and 3.2 that §5.3 uses."

## Previous findings

The previous review (of `0668b63`) had no finding, small correction or format note, so there was nothing to repair.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §8.41 identity `χ(T,Δ⁺) = rank T^(c=−1) − rank T⁻` and its Check (the statement the moved sentence follows) | rank 4, `rank T^(c=−1) = 2`; `rank T⁺ = 3, 2, 4` | `rank T⁻ = 1, 2, 0`; `χ = 2−1 = 1`, `2−2 = 0`, `2−0 = 2` | the Check's 1 and 0 agree; the Euler-characteristic step is at `klz17` line 3861 | none |
| §8.41 divisibility under (H.0)–(H.5), `κ₁ ≠ 0` | image `Λ/(X)`; image `Λ/(ϖ,X)` | `Λ/(X)`: height one, divisor `(X)`; `Λ/(ϖ,X)`: height two, divisor 0 | hypotheses as in Theorem 12.3.4 (`klz17` line 3837) and Corollary 12.3.5 (line 3865) | none |
| Description, §8.41 bullet: "BeilinsonFlach §6.1 needs §8.41, not the reverse" | BeilinsonFlach on `main`; §8.41's *Needs:* at the head | BeilinsonFlach cites §§8.40–8.41 at README lines 489, 496, 519 (a *Needs:* line), 667, 742; §8.41's *Needs:* names 0 BeilinsonFlach sections | true | none |
| Description, opening paragraph, as it bears on this folder: no statement, hypothesis, locator or Check changes | folder diff against the merge base and against `0668b63` | 3 insertions, 1 deletion, all in §8.41's closing paragraph, wording identical; 0 lines since `0668b63`; `Suggested.lean` untouched | true | none |
| Description's counts | folders changed; groups listed; folders excepted; changes "not about cycles" | 9 folders in the diff, "nine roadmaps"; 11 groups in the bullets, "eleven"; 5 excepted folders, "those five"; 4 further changes, "Four" | consistent | none |
| Description on `LogCalabiYauPairs` | diff of that folder against the merge base | README 46 changed lines, a new 53-line `Suggested.lean` with 1 theorem; description: one bullet on §5.3's citation | unstated change | C01 |

The rows for all other statements stand as in the previous review, of `0668b63`: the folder is unchanged since.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 8.41 | SelmerIwasawaCohomology §2.22a | yes, on `main` | yes: simple local conditions and classical Selmer structures | citation untouched by the change |
| 8.41 | SelmerIwasawaCohomology §2.23a | yes | yes: `H²` of Selmer complexes of simple structures, change of conditions | untouched |
| 8.41 | SelmerIwasawaCohomology §2A.8 | yes | yes: base change of simple conditions | untouched |
| 8.41 | SelmerIwasawaCohomology §3.12 | yes | yes: Iwasawa duality with the involution and local errors | untouched |
| 8.41 | ArithmeticGaloisDuality §R02.4.4 | yes | yes: the section covers the Euler characteristic | untouched |
| 8.41 | PadicMeasuresIwasawaAlgebras §4.6 | yes | yes: characteristic ideals | untouched |

- Source locators checked against the text: 1 (KLZ17 Theorem 12.3.4, the Euler-characteristic step and Corollary 12.3.5; `klz17` lines 3837–3865). None of the fifteen seeded targets lies in a changed passage, and the folder has no change since `0668b63`.
- Cross-roadmap citations resolved on `main`: the 6 section headings of the table and BeilinsonFlach's five citations of §§8.40–8.41.
- Title and description, read from the live pull request at this head (same text as the quoted one): the title, the opening paragraph as it bears on this folder and the §8.41 bullet agree with the folder's change (no heading, layer or Lean declaration removed, no supplier added or dropped). The generated merge-order block was not reviewed.
- Record: 9 layers at the merge base and at this head, none removed, retitled or added; 0 Lean declarations changed.
- Overlaps: the 6 other open pull requests that change this roadmap merge cleanly with this one; no cited id is dropped by an open pull request and this one drops none.
- Dependency check: `depcheck: 36 roadmaps, 152 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Automatic checks at this head: all pass. `Suggested.lean` elaborates with two warnings, both `declaration uses sorry` (lines 102 and 120); the file is unchanged, so no binder comparison changed.
- The pull request's other changes all lie in the eight folders it names as its own; nothing changes outside them.

Overlap check: read SelmerIwasawaCohomology, HeegnerPointEulerSystems, EulerSystemsCyclotomicMainConjecture, ModularIwasawaMainConjecturesPartII; nothing shared that the change touches (as in the review of `0668b63`, the folder being unchanged). The Greenberg-condition Kolyvagin bound of KLZ17 §12.3 is owned by §8.41 here and consumed by BeilinsonFlach Layer 6.

Source independence: changed passages only; 1 passage (the moved sentence, the roadmap's own and unchanged in wording) compared with 1 source (KLZ17 §12.3), none shared; largest share Rubin, *Euler Systems* (not re-counted; the change adds no locator); contents not compared, since no layer is added, removed or reordered.

Research link: §8.41 is the Kolyvagin-system bound for Greenberg local conditions of Kings–Loeffler–Zerbes (2017, §12.3), built on Mazur–Rubin (2004, §5.3); BeilinsonFlach Layer 6 applies it to the Rankin–Selberg Iwasawa divisibilities of KLZ17 §11. Rests on the README's §8.41 and Downstream consumers and on the KLZ17 text.

## Not verifiable

- The description's counts of cycle groups (142 on `main`, 131 with the change) come from the repository's reader of needs, which this review did not run; for this folder, the one edge at issue (§8.41 and BeilinsonFlach Layer 6) was checked by reading both READMEs.
- The description's sentences on the seven other folders were not checked against those folders, beyond the comparison of C01; each has a review of its own.

## Source issues

- none

## For the human reviewers

- none
