# Review of AdicSpacesPartII (pull request #4629 at d6ad8f0)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder is unchanged since `38587d1`, whose review accepted it with no finding, so this round reads the pull request's title and description against this head. Every sentence of the description about AdicSpacesPartII agrees with the head except one, which is out of date: #6292 is now on `main`, and `main` conflicts with this README at the end of its References. No finding; one small correction and three format notes (carried over, the files being unchanged), none blocking; nothing is left for a human to decide.

## C01 — The description's sentence on #6292 describes an order that has since been decided, and the branch now conflicts with `main` in this README

The description says "#6292 also changes AdicSpacesPartII, and the two conflict only at the end of its References … the second to merge is rebased on the other and keeps both lines." #6292 was merged on 2026-12-16 (commit `7c87638` on `main`), after the merge base `05dde72` of this branch. It added to this roadmap on `main` the section R1.10 (the Lie algebra of an analytic group), two sentences of the guide to Layer R1 and the reference [Jantzen]; this head has none of them. A three-way merge of the README (base `05dde72`, this head, `main` at `cb36662`) takes R1.10 and the guide sentences cleanly and leaves exactly one conflict: the last line of References, [LOU17] here against [Jantzen] on `main`.

So this pull request is now the second: merge `main` into the branch, keeping both reference lines, and replace the sentence by, for example: "#6292, now on main, added R1.10 and [Jantzen] to AdicSpacesPartII; this branch merges main and keeps both [LOU17] and [Jantzen] at the end of References." The sentence "where `main` was last merged on 2026-12-16 (merge base `05dde72`)" then needs its date and base updated with it.

## N01 — Two comments of `Suggested.lean` still point at examples the file no longer has

Unchanged since the previous review: the section header of R0.16–R0.17 (lines 970–973) lists *etale-standing-class-control*, and the comment on R0.9 (line 363) says "the disc Checks of R0.16–R0.17 use this general inclusion", which are README Checks only.

## N02 — Scope and ownership names two declarations for R0.1b where three are meant

Unchanged: the sentence (README, lines 11073–11074) omits `Ideal.isNoetherianRing_adicCompletion`, the noetherian half of R0.1b (ii), which R0.1b's own *In Tau Ceti:* line (line 450) names.

## N03 — Two Tau Ceti names carry a `TauCeti.` prefix the pin does not have

Unchanged: README lines 385–386 and `Suggested.lean` lines 49–50 write `TauCeti.IsAdic.isTopologicallyNilpotent_iff_mem_radical` and `TauCeti.IsAdic.continuous_of_map_le_radical`; at the pin both are in the root namespace `IsAdic`.

## Previous findings

- none: the previous report (of `38587d1`) had no finding and no small correction. Its format notes N01–N03 are not repaired (the folder's files are byte-identical to `38587d1`) and are written again above.

## Verified sound

| statement | instances tried | values computed on each side | result |
|---|---|---|---|
| Description: "AdicSpacesPartII gains R0.23 (pseudoaffinoid algebras are Jacobson–Tate with excellent rings of definition, after LOU17), cited by D10.7, which its Downstream consumers record" | R0.23 at README line 8178; `A = ℚ_p⟨T⟩`; zero algebra; DiamondsAndVStacksPartII line 1079; README line 11048 | (ii) Jacobson–Tate, (iv) excellent ring of definition; `ℚ_p⟨T⟩`: `A₀ = ℤ_p⟨T⟩` quotient of `ℤ_p⟨X⟩`, excellent; zero algebra: `Max A = ∅`, (iii) vacuous; D10.7 *Needs:* cites R0.23; consumer line present | true |
| Description: "drops its 87 `example`s admitted with `sorry`" | `example` count at `05dde72` and at head | 96 at the base, 9 at head, all 9 proved; 96 − 9 = 87; 69 `sorry` warnings, all on theorems | true |
| Description: restatement of R0.1a–R0.1b dropped; *In Tau Ceti:* lines; *Needs:* and Scope cite the three names | lines 389, 450, 654–655, 11074; removed declarations | 5 removed: `IsAdicRing`, `ideal`, `ideal_spec`, `adicCompletion`, `isNoetherianRing_of_isAdicComplete`; all three named declarations on the lines cited | true |
| Description: "no layer is divided"; three supplier links on `main` paths; R0.22 in words | headings at base and head; lines 11304–11306; line 8134 | 0 headings removed, 1 added (R0.23); links are `../<Roadmap>/README.md`; R0.22's `Lean:` line has no backticked proposed name | true |
| Description: #6292 sentence | #6292's state; three-way merge of the README | merged 2026-12-16; `main` has R1.10 and [Jantzen], head has neither; one conflict hunk, last line of References | out of date: C01 |
| Description: section-checker counts at this head | the checker run on every roadmap and against `05dde72` | 10 CYCLE, 701 UNRESOLVED, 70 HELD, 1420 NO-NEEDS, 10 UNSECTIONED, 1800 SLUG; against the base in 91 READMEs: 1 new CYCLE (EllipticCurveModularity R29.3.2), 1 new NO-NEEDS (IntegralLattices 7A) | as the description says |

The rows of the previous review for the folder's statements stand as in the previous review, of `38587d1`: the diff since then changes no statement.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| (no section changed) DiamondsAndVStacksPartII D10.7 | AdicSpacesPartII R0.23 | README line 8178 at this head | yes | Jacobson–Tate, dense maximal-support points, excellent ring of definition; the one cross-roadmap citation the description's text on this folder names |

- Change since `38587d1`: 0 lines in the folder (`README.md` and `Suggested.lean` identical); the seeded sample falls in no changed passage, and no source locator was reread.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with 69 `sorry` warnings and no other message.
- Dependency check: `depcheck: 42 roadmaps, 149 edges, 0 problem(s)`; no UPWARD or CYCLE line. The automatic checks all passed on this head.
- The record: against the merge base `05dde72` no layer or heading is removed or retitled; R1.10 is absent only because `main` gained it after the merge base (C01), not because this pull request drops it.
- Overlaps: #2772 and #5417 also change this roadmap and merge cleanly with this head; no id cited here is dropped by an open pull request and none is dropped here; the four doubly added ids listed for this pull request lie in IgusaVarietiesAndTorsionConcentrationPartII and ReductiveGroups, not in this folder.
- Overlap check: read AdicSpacesPartIII, AdicEtaleGeometry, AdicSpacesPartIV, PerfectoidSpaces, DiamondsAndVStacks; nothing shared by the change (as in the previous review; R1.10, which `main` now has, is this roadmap's own section and is owned nowhere else among them).
- Description: read from the pull request's live body (62,045 characters) at head `d6ad8f0`; the two paragraphs that speak of AdicSpacesPartII and the opening two paragraphs were checked; the title names the pull request's main change and the description says that no layer of this roadmap is divided.

Source independence: changed passages only; 0 passages changed since `38587d1`, so none compared; largest share of the README's locators Huber96, not reread; contents not compared, the change adding, removing and reordering no layer.

Research link: R0.23 states Lourenço's 2017 results on pseudoaffinoid algebras (the pseudorigid spaces of Johansson–Newton), used by DiamondsAndVStacksPartII D10.7; the roadmap otherwise builds Huber's foundations of adic spaces (1994, 1996). Rests on the README's overview and its reference [LOU17].

## Not verifiable

- Huber96 (a book, not readable legally here): the locators of the sampled statements were not reread; those statements are untouched since the previous review.
- The description's counts "on the tree of the merge base" (9, 702, 70, 1423, 49, 1800) and "Thirty-nine layers" were not recomputed; the counts at this head and against `05dde72` were.

## Source issues

- none

## For the human reviewers

- none
