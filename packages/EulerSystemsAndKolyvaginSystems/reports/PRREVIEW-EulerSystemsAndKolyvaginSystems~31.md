# Review of EulerSystemsAndKolyvaginSystems (pull request #5442 at 0668b63)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review in which the folder has not changed since `ca148cb`, so this round reads the pull request's title and description against the head. For this roadmap they are accurate: the one change against `main` is the last sentence of §8.41's *Needs:* paragraph set as a paragraph of its own, word for word, and BeilinsonFlach on `main` does need §§8.40–8.41 here while §8.41 needs nothing from it. No finding, no small correction and no format note; nothing is left for a human to decide.

## Previous findings

The previous review (of `ca148cb`) had no finding, small correction or format note, so there was nothing to repair.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §8.41 identity `χ(T,Δ⁺) = rank T^(c=−1) − rank T⁻` and its Check (the statement the moved sentence follows) | rank 4, `rank T^(c=−1) = 2`; `rank T⁺ = 3, 2, 4` | `rank T⁻ = 1, 2, 0`; `χ = 2−1 = 1`, `2−2 = 0`, `2−0 = 2` | the Check's 1 and 0 agree with the formula at `klz17` line 3862 (printed p. 65) | none |
| §8.41 divisibility `char ker(H̃² → H²(ℚ_p,𝐓⁺)) ∣ Ind(κ)` | image `Λ/(X)`; image `Λ/(ϖ,X)` | `Λ/(X)`: height one, divisor `(X)`; `Λ/(ϖ,X)`: height two, divisor 0 | hypotheses (H.0)–(H.5) and `κ₁ ≠ 0` as in Theorem 12.3.4, `klz17` lines 3837–3841 | none |
| Description, §8.41 bullet: "BeilinsonFlach §6.1 needs §8.41, not the reverse" | BeilinsonFlach on `main`; §8.41's *Needs:* at the head | BeilinsonFlach cites §§8.40–8.41 in three *Needs:* passages; §8.41's *Needs:* names 0 BeilinsonFlach sections; the sentence stands alone at README line 5779 | true | none |
| Description: "no statement, hypothesis, source locator or Check changes" (this folder) | folder diff against the merge base `eb02585` and against `ca148cb` | 3 insertions, 1 deletion, all in §8.41's closing paragraph, wording identical; 0 lines since `ca148cb`; 224 headings; `Suggested.lean` untouched | true | none |

The rows for all other statements stand as in the previous review, of `ca148cb`: the folder is unchanged since.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 8.41 | SelmerIwasawaCohomology §2.22a | yes, on `main` | yes: simple local conditions and classical Selmer structures | citation untouched by the change |
| 8.41 | SelmerIwasawaCohomology §2.23a | yes | yes: `H²` of Selmer complexes of simple structures, change of conditions | untouched |
| 8.41 | SelmerIwasawaCohomology §2A.8 | yes | yes: base change of simple conditions | untouched |
| 8.41 | SelmerIwasawaCohomology §3.12 | yes | yes: Iwasawa duality with the involution and local errors | untouched |
| 8.41 | ArithmeticGaloisDuality §R02.4.4 | yes | yes: the section's subject includes the Euler characteristic | untouched |
| 8.41 | PadicMeasuresIwasawaAlgebras §4.6 | yes | yes: characteristic ideals | untouched |

- Source locators checked against the text: 1 (KLZ17 Theorem 12.3.4, the Euler-characteristic display and Corollary 12.3.5, printed pp. 64–65; `klz17` lines 3837–3872). None of the fifteen seeded targets lies in a changed passage, and the folder has no change since `ca148cb`.
- Cross-roadmap citations resolved on `main`: the 6 section headings of the table, and BeilinsonFlach's citations of §§8.40–8.41.
- Title and description against this head: the title, the opening paragraph as it bears on this folder, and the §8.41 bullet agree with the folder's change (a consumer note leaving a *Needs:* paragraph; no heading, layer or Lean declaration removed, no supplier added or dropped). The eight commits since `ca148cb` touch other folders only; the sentences describing those folders are left to the reviews of those folders. The generated merge-order block was not reviewed.
- Record: 9 layers at the merge base and at this head, none removed, retitled or added; 0 Lean declarations changed.
- Overlaps: the 8 other open pull requests that change this roadmap merge cleanly with this one; no cited id is dropped by an open pull request and this one drops none.
- Dependency check: `depcheck: 35 roadmaps, 152 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Automatic checks at this head: all pass. `Suggested.lean` elaborates with two warnings, both `declaration uses sorry` (lines 102 and 120); the file is unchanged, so no binder comparison changed.
- The pull request's other changes all lie in the eight folders it names as its own; nothing changes outside them.

Overlap check: read SelmerIwasawaCohomology, HeegnerPointEulerSystems, EulerSystemsCyclotomicMainConjecture, ModularIwasawaMainConjecturesPartII; nothing shared that the change touches (as in the review of `ca148cb`, the folder being unchanged). The Greenberg-condition Kolyvagin bound of KLZ17 §12.3 is owned by §8.41 here and consumed by BeilinsonFlach Layer 6.

Source independence: changed passages only; 1 passage (the moved sentence, the roadmap's own and unchanged in wording) compared with 1 source (KLZ17 §12.3), none shared; largest share Rubin, *Euler Systems* (not re-counted; the change adds no locator); contents not compared, since no layer is added, removed or reordered.

Research link: §8.41 is the Kolyvagin-system bound for Greenberg local conditions of Kings–Loeffler–Zerbes (2017, §12.3), built on Mazur–Rubin (2004, §5.3); BeilinsonFlach Layer 6 applies it to the Rankin–Selberg Iwasawa divisibilities of KLZ17 §11. Rests on the README's §8.41 and Downstream consumers and on the KLZ17 text.

## Not verifiable

- The description's counts of cycle groups (142 on `main`, 131 with the change, eleven removed) come from the repository's reader of needs, which this review did not run; for this folder, the one edge at issue (§8.41 and BeilinsonFlach Layer 6) was checked by reading both READMEs.

## Source issues

- none

## For the human reviewers

- none
