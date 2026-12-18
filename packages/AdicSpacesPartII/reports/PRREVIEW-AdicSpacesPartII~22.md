# Review of AdicSpacesPartII (pull request #4629 at 7bbc75a)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder is unchanged since `d6ad8f0`, whose review accepted it, so this round reads the pull request's title and description against this head. The one small correction of that review is repaired: the description now says that #6292 is on `main`, what it added to this roadmap, and that merging `main` conflicts only at the last line of References, and each of these was recomputed and holds. No finding and no small correction; three format notes carried over from the unchanged files, none blocking; nothing is left for a human to decide.

## N01 — Two comments of `Suggested.lean` still point at examples the file no longer has

Unchanged: the section header of R0.16–R0.17 (line 973) lists *etale-standing-class-control*, and the comment on R0.9 (line 363) says "the disc Checks of R0.16–R0.17 use this general inclusion", which are README Checks only.

## N02 — Scope and ownership names two declarations for R0.1b where three are meant

Unchanged: the sentence (README, lines 11073–11074) omits `Ideal.isNoetherianRing_adicCompletion`, the noetherian half of R0.1b (ii), which R0.1b's own *In Tau Ceti:* line names.

## N03 — Two Tau Ceti names carry a `TauCeti.` prefix the pin does not have

Unchanged: README lines 385–386 and `Suggested.lean` lines 49–50 write `TauCeti.IsAdic.isTopologicallyNilpotent_iff_mem_radical` and `TauCeti.IsAdic.continuous_of_map_le_radical`; at the pin both are in the root namespace `IsAdic`.

## Previous findings

- C01 (small correction; the previous report had no finding) — repaired: "#6292, which is on `main` but not in this branch's merge base `05dde72`, adds to AdicSpacesPartII the section R1.10 … Merging `main` into this branch takes them all without conflict except that last line".
- N01–N03 (format notes) — not repaired: the folder's files are byte-identical to `d6ad8f0`; written again above.

## Verified sound

| statement | instances tried | values computed on each side | result |
|---|---|---|---|
| Description: #6292 on `main`, not in merge base `05dde72`; adds R1.10, lines of overview, Layer R1, Scope, contracts, [Jantzen]; merge conflicts only at last References line | merge base; `main`'s diff of the README since the base; three-way merge of README and `Suggested.lean` | merge base `05dde72`; 8 hunks on `main` (overview, R1 guide, R1.10, scope, contracts, References); README 1 conflict ([LOU17] against [Jantzen]); `Suggested.lean` 0 | true |
| Description: "`main` was last merged on 2026-12-16" | merge commits of the branch | last merge of `main` `70f8b4d`, 16 Dec 2026 | true |
| Description: checker counts at this head, and new lines against `05dde72` | the section checker (identical to the base's copy) on every roadmap and against the base | head: 10 CYCLE, 702 UNRESOLVED, 70 HELD, 1420 NO-NEEDS, 10 UNSECTIONED, 1800 SLUG; new in 91 READMEs: 1 CYCLE (EllipticCurveModularity R29.3.2), 1 UNRESOLVED (DiamondsAndVStacksPartII D9.7 → AdicSpacesPartIV §R4.10), 1 NO-NEEDS (IntegralLattices 7A) | true |
| Description: "AdicSpacesPartII gains R0.23 …, cited by D10.7, which its Downstream consumers record" | README lines 8178 and 11048; DiamondsAndVStacksPartII line 1079; second Check of R0.23 | R0.23 present; D10.7 *Needs:* cites R0.23; consumer line present; `O⟦t⟧⟨u⟩/(tu − π)[1/t]` mod `π`: `tu = 0`, `t` a unit, so `u = 0` and the quotient is `k((t))` | true |
| Description: "no layer is divided"; `Suggested.lean` drops 87 admitted `example`s and the restatement of R0.1a–R0.1b | headings and declarations against the base; `example` count; elaboration | 0 headings removed, 1 added (R0.23); 5 declarations removed (`IsAdicRing`, `ideal`, `ideal_spec`, `adicCompletion`, `isNoetherianRing_of_isAdicComplete`); 9 `example`s at head, 69 `sorry` warnings, all on theorems | true |

The rows of the previous reviews for the folder's statements stand as in the previous review, of `d6ad8f0`: the diff since then changes no statement.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| (no section changed) DiamondsAndVStacksPartII D10.7 | AdicSpacesPartII R0.23 | README line 8178 at this head | yes | Jacobson–Tate, dense maximal-support points, excellent ring of definition; the cross-roadmap citation the description's text on this folder names |

- Change since `d6ad8f0`: 0 lines in the folder; the seeded sample falls in no changed passage, and no source locator was reread.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with 69 `sorry` warnings and no other message.
- Dependency check: `depcheck: 42 roadmaps, 136 edges, 0 problem(s)`; no UPWARD or CYCLE line. The automatic checks all passed on this head.
- The record: against the merge base `05dde72` no layer or heading is removed or retitled; R1.10 is absent only because `main` gained it after the merge base, which the description now states.
- Overlaps: #2772 and #5417 also change this roadmap and merge cleanly with this head; no id cited here is dropped by an open pull request and none is dropped here; the four doubly added ids listed for this pull request lie in IgusaVarietiesAndTorsionConcentrationPartII and ReductiveGroups, not in this folder.
- Overlap check: read AdicSpacesPartIII, AdicEtaleGeometry, AdicSpacesPartIV, PerfectoidSpaces, DiamondsAndVStacks; nothing shared by the change (as in the previous review).
- Description: read from the pull request's live body (64,956 characters) at head `7bbc75a`: the two opening paragraphs, the paragraph on AdicSpacesPartII and the sentences on it in the paragraph on DiamondsAndVStacksPartII. The title names the pull request's main change, and the description says that no layer of this roadmap is divided.

Source independence: changed passages only; 0 passages changed since `d6ad8f0`, so none compared; largest share of the README's locators Huber96, not reread; contents not compared, the change adding, removing and reordering no layer.

Research link: R0.23 states Lourenço's 2017 results on pseudoaffinoid algebras (the pseudorigid spaces of Johansson–Newton), used by DiamondsAndVStacksPartII D10.7; the roadmap otherwise builds Huber's foundations of adic spaces (1994, 1996). Rests on the README's overview and its reference [LOU17].

Scope: mainstream mathematics — arithmetic geometry; headline targets are Huber's: Math. Z. 217 (1994) 513–551 and Aspects of Mathematics E30, Vieweg 1996, with Huber, Math. Z. 212 (1993); venues as the README's references give them with their GDZ and Springer addresses, not reopened this round. No cited author is the pull request's author.

## Not verifiable

- Huber96 (a book, not readable legally here): the locators of the sampled statements were not reread; those statements are untouched since the previous review.
- The description's counts "on the tree of the merge base" (9, 702, 70, 1423, 49, 1800) and "Thirty-nine layers" were not recomputed; the counts at this head and against `05dde72` were.
- The previous report carried no `Scope:` line; the one above was written from the README's reference list, and the only preprint carrying an added section, [LOU17] for R0.23, is an arXiv text whose journal status was not looked up.

## Source issues

- none

## For the human reviewers

- none
