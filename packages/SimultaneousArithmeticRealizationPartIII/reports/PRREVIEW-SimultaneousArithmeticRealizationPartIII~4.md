# Review of SimultaneousArithmeticRealizationPartIII (pull request #8995 at 0f121ac)
**Verdict:** accepted

**Summary.** Accepted: the folder is unchanged since the last review, which accepted it, and no finding remains. This round read the pull request's title and description against the head; every sentence checked holds except one, which the description's own closing lists now contradict. There is one small correction, to that sentence, and no format note. The deferred finding stands for SimultaneousArithmeticRealization, which still has no text in the repository; whether the pull request waits for it is for a human to decide.

## Deferred findings

- D01 — stands

## C01 — The description says the lists below do not yet name #9034; both now do

The description reads "The open pull requests that must merge first are in the merge order below, together with #9034 (ActivationOfProjectedProducts), which the lists below do not yet name." The two lists that close the description have been written again since that sentence was added: the task list of suppliers still open now opens with "#9034 ActivationOfProjectedProducts", and the merge-order chain has "#9034 (ActivationOfProjectedProducts)" between #8496 and #8262. A reader is told to look for something missing that is there.

Text that would be right: "The open pull requests that must merge first are in the merge order below."

## Previous findings

- C01 — repaired, then overtaken: the sentence asked for was added ("together with #9034 (ActivationOfProjectedProducts), which the lists below do not yet name"); the lists now name #9034, so it is out of date (C01 of this report).

The previous report has no finding (R0n) to account for.

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
| --- | --- | --- | --- | --- |
| Description: "35 citations, for 1.2–1.4, 2.7, 2.9, 2.10, 2.12 and 3.15, on the *Needs:* lines" (ActivationOfProjectedProducts) | the *Needs:* lines of 1.2 and 1.3 at this head, recounted; the other six as counted in the review of the same head | 1.2: §§1.2 and 2.4 = 2; 1.3: §§1.1, 1.2, 3.6, 3.7, 3.8, 4.9, 4.10, 4.11, 5.13 = 9; total 2+9+7+1+2+6+4+4 = 35 | agrees | none |
| Description: "28 citations, for 2.7–2.11 and 3.13–3.16" (SimultaneousArithmeticRealization), in Dependencies paragraphs and on no *Needs:* line | section ids after each occurrence of the name in the two Dependencies paragraphs; *Needs:* lines searched for the name | Layer 2: 5 (§3.12 four times, §2.7 once); Layer 3: 4 + 6 + 6 + 7 = 23; total 28; *Needs:* lines citing it: 0 | agrees | none |
| Description: SimultaneousArithmeticRealization "is not on main, has no open pull request and is not in the merge order"; Part V "planned" | main, the open heads, the merge order, for the base name and Part V | base: main 0, open 0, order 0; Part V: main 0, open 0, order 0; Part IV: open 1, order 1; TateShafarevichFiniteness: main 1 | agrees | none |
| Description: "#9034 … which the lists below do not yet name" | the two closing lists | suppliers still open: 7 entries, #9034 first; merge-order chain: #9034 present after #8496 | sentence false at this state of the description | C01 |
| Summary block: pile "within 1/(4N) of its height and rate" against 3.16 | README Summary and 3.16(a) | Summary: height ≤ h + 1/(4N), rate ≥ e − 1/(4N); 3.16(a): ht ≤ A.h, e ≥ A.e − 1/(4N) | block agrees with the README (the bound of (a) is the sharper one) | none |
| Summary block: "Galois only where tags enter; the world rules and prism statement are hypotheses, removed at the end" | Conventions, "The field and the hypotheses" | Galois enters 2.7(c)–(e), 2.8(d),(f), 2.9(b), 2.11, 2.12(c)–(d), 2.20; Layers 0, 1 over every number field; 2.11(d), 3.16(c) stated without WAPI and PrismAPI | agrees | none |
| Description: "`Suggested.lean` states nothing … its module docstring names the carriers each lacks"; "the Lean imports none of them" | the file at this head | 0 declarations; three docstring bullets, each naming the missing carriers by roadmap and section; one import, a Mathlib module | agrees | none |

The rows of the earlier reviews for the untouched statements (the 15 sampled sections, the three headlines, 3.17, the *Needs:* lines of the eight sections) stand as in the previous review, of 0f121ac: the folder has not changed.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.2 | ActivationOfProjectedProducts §1.2 | yes, at its open head | yes | (b) a legal declaration has ht(pad_k) = 0; reopened this round as the one citation the description's count was rechecked on |
| 1.2 | ActivationOfProjectedProducts §2.4 | yes, at its open head | yes | (h) renaming of contexts; reopened this round |

No section changed in this round; the full table of the 98 *Needs:* items of the eight sections last changed is in the previous review of this same head.

- Source locators checked against the text: none this round; no line of the folder changed.
- Library declarations opened at the pins: none this round; the file's one import, `Mathlib.Basic.Real.Basic`, exists at the pin.
- Cross-roadmap citations resolved: the two reopened above at the open head of ActivationOfProjectedProducts (ecc04ee); the presence on main, at open heads and in the merge order of the twelve roadmaps the description names.
- Automatic checks, rerun on this head. Dependency check: "depcheck: 137 roadmaps, 677 edges, 0 problem(s)", with no UPWARD, CYCLE or moved line. Section check: "sections: 0 finding(s)", reading seven suppliers at their open heads. No change outside the folder. No unit of the folder changes fingerprint against the base.
- Elaboration: `lake env lean` on Suggested.lean exits 0 with no message. The file declares nothing, so there is no `#check @name` and no one-tactic probe to run.
- Filed text: no section compared this round (0 changed lines); departures: none.
- Overlap check: read SimultaneousArithmeticRealizationPartII, ActivationOfProjectedProductsPartII, SimultaneousArithmeticRealizationPartIV, ActivationOfProjectedProducts and PressureLawsAndTaggedPacketsPartIV; the other two lists are empty; nothing shared. Metadata: math.NT, `core = true`.
- Title and description: title "SimultaneousArithmeticRealizationPartIII: roadmap" fits a pull request that adds the folder (803 insertions, 0 deletions, nothing outside it); 14 sentences of the prose and the summary block checked against the head, one out of date (C01).

Source independence: changed passages only: 0 changed lines, so no passage compared this round. Largest share OAI26lib, 112 of 142 locators, as before; the arrangement was not compared again, the change adding, removing and reordering no layer.

Research link: 1.3(b)(iv) and 1.4 are the height clause of Theorem 8.40(2) and the paragraph "Realization" (pp. 196–197) of OpenAI (2026), *Finiteness of Tate–Shafarevich groups*. 2.11 and 3.16 are steps of its Theorem 9.27 (p. 260). Both enter that collection's formal proofs for Ш, ranks and zeros of elliptic L-functions. This rests on the README Summary and on OAI26TSF, read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance and fit. The three headlines are `Good.mint` (LEX/Cash.lean), `dye` (ANG/DyeTheorem.lean) and `initial` (ANG/Mask/Initial.lean) of openai/math at 25d68c0, all read. Field: number theory. No source author (OpenAI) matches the pull request's author.

## Not verifiable

- The sections of SimultaneousArithmeticRealization have no text in the repository, so its 28 citations in the Dependencies paragraphs cannot be read against anything (D01).

## Source issues

- none

## For the human reviewers

- Sequencing: Layers 2–3 rest on SimultaneousArithmeticRealization (28 citations), which is not on main, not an open pull request and not in the merge order. No check holds this pull request for it. Whether it waits is yours to decide.
- Licence: the filed text records openai/math as Apache-2.0. The README restates the library's statements in prose and Suggested.lean declares nothing, so no code is reused.
