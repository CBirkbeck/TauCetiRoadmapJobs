# Review of CFSGBasicProperties (pull request #4856 at 8a7eb93)

**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines since `07d4593`: the folder is byte for byte as the previous review read it, and this round read the pull request's title and description against this head. What they say of this roadmap is right: it is a revision of a roadmap on `main` that adds §8.5 with its reference entry and replaces one declaration name in §4.2, and the description says each of these; its count of 51 README files and fifteen Lean files agrees with the head. Accepted: no finding, no small correction, two format notes on untouched text carried over; nothing is left for a human to decide.

## N01 — Untouched text: the References lack Bourbaki, *Lie Groups and Lie Algebras*, which §1.2 cites at lines 325 and 341

Would you add an entry, in a separate pull request if you prefer?

## N02 — Untouched text: ChevalleyGroups is cited in two styles

"Layers 2–5" in the *Needs:* lines of §§2.1 and 5.1 and the Layer 2 dependencies (lines 418, 512, 776), "C2–C5" in the build table (line 126), Scope and ownership (line 1590) and the supplier contracts (line 1736). Both resolve and `main` has the same mixture; one style would save a reader the lookup.

## Previous findings

The previous report (of `07d4593`) had no finding and no small correction; it had two format notes.

- N01 (previous) — not repaired: no Bourbaki entry in the References; untouched text, repeated above as N01.
- N02 (previous) — not repaired: "Layers 2–5" and "C2–C5" both still used for ChevalleyGroups; untouched text, repeated above as N02.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §8.5, which the description cites: the average of `det(t − γ)` over `Co0` is `t²⁴ + t¹⁶ + t¹² + t⁸ + 1` | signs `(−1)^j` at `j = 0, 8, 12, 16, 24`; duality `j ↔ 24 − j`; `t = 0` | all five signs `+1`; exponent set `{0, 8, 12, 16, 24}` is stable under `j ↦ 24 − j`; constant term `1` = mean of `det(−γ) = det γ` | consistent with the determinant-one clause and with `⋀^j ≅ ⋀^{24−j}` | none |
| §8.5 first Check: for `{±1}` the average is `((t − 1)²⁴ + (t + 1)²⁴)/2` with `t²²` coefficient 276 | binomial expansion | `t²²` coefficient of each summand is `C(24, 2) = 276`, mean 276; `t²³` coefficients `∓24` cancel | Check true; it separates `{±1}` (276) from `Co0` (0) | none |
| §4.2, coset-table bullet: `[G : L] = k` when the named cosets are distinct, citing `TauCeti.CosetTable.index_eq_iff_injective` | the name the description says the pin declares, and the name it says the pin lacks | `index_eq_iff_injective` declared in `TauCeti/GroupTheory/Coset/Table.lean`; `index_eq_of_check` occurs nowhere in the pinned Tau Ceti | description's sentence true at the pin | none |
| The description's "51 README files and fifteen Lean files" | files changed between the merge base `5cf9e1b` and this head | 51 `README.md`, 15 `Suggested.lean`, nothing outside `TauCetiRoadmap/` | agrees | none |
| The description's "140 gap declarations become ordinary citations: 107 … and 33 …" and "47 declarations closed by statements of the consumer" against the title's 187 | sums | `107 + 33 = 140`; `140 + 47 = 187` | internally consistent | none |

The diff since `07d4593` changes no statement; the rows for untouched statements stand as in the previous review, of `07d4593`.

No section of the README changed since `07d4593`, so no changed section cites another roadmap and the table `| section | cites | found | states what is used? | note |` has no row.

- Folder change since `07d4593`: 0 lines. From the merge base `5cf9e1b` to this head the folder differs in the README alone, 27 lines added and 2 removed (the declaration name in §4.2 twice, §8.5 with its Checks, its reference entry); 13 layers, none lacking or retitled; 0 Lean declarations changed.
- Pull request text against this head: the sentence on `conway-group-average-charpoly` ("CFSGBasicProperties' new §8.5 (the conjugacy classes of `Co0` and its average characteristic polynomial, CT19a formula (1))") matches the heading and locator of §8.5; the paragraph on this roadmap names §8.5, its reference entry and the §4.2 name in the bullet and the *Needs:* line, and says the statement of §4.2 is unchanged, which the three hunks confirm; the list of new units has `CFSGBasicProperties: §8.5`; the shared-folders line names the two other open pull requests that change this roadmap. The description's "No existing statement of a supplier is moved or renumbered" holds for this folder.
- Library declarations opened at the pin (4): `TauCeti.CosetTable.index_eq_iff_injective` (`TauCeti/GroupTheory/Coset/Table.lean`), `TauCeti.ClassData` (`TauCeti/RepresentationTheory/CharacterTable/Dixon/ClassData/Basic.lean`), `LinearMap.trace_exteriorPower_map` (`TauCeti/LinearAlgebra/ExteriorPower/Trace.lean`), `FDRep.average_char_eq_finrank_invariants` (`Mathlib/RepresentationTheory/Character.lean`).
- Cross-roadmap citations resolved (1 consumer): LevelOneAutomorphicFormsForClassicalGroups at this head cites "CFSGBasicProperties §8.5" in its §8 *Needs:* line, its scope list and its supplier contract; the id exists here with that subject.
- Elaboration of `Suggested.lean`: 10 `sorry` warnings (lines 35, 74, 78, 82, 90, 100, 105, 111, 119, 124), nothing else.
- Automatic checks: all passed in the worker's run; the note on the bare `import Mathlib` is form only and raises nothing. Dependency check output: `depcheck: 42 roadmaps, 138 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Overlap report: no id dropped, none that only an open revision defines, no second adder of §8.5 (the four shared new ids it lists are in other suppliers' folders); the two other open pull requests that change this roadmap (#5417, and #7216 on the Ree fixed-point cells of §5.1) merge cleanly with this one and touch none of its three hunks' sections (§§4.2, 8.5, References).

Overlap check: read CFSGStatement, SporadicOrders, FiniteTwoTransitiveGroups; nothing shared (as in the previous review; the README did not change).

Source independence: changed passages only: 0 passages compared with 0 sources (the folder did not change since `07d4593`); largest share in the changed passages: none, 0 locators changed; contents not compared, since no layer is added, removed or reordered.

Research link: §8.5 is formula (1) of Chenevier–Taïbi (2019), the source of the `O(Leech)`-invariant alternating forms of degrees 8, 12, 16, 24 behind their weight-13 Siegel cusp forms; the roadmap itself formalizes the concrete half of CFSG, with Höhn–Seysen (2025) and Breuer–Magaard–Wilson (2024) for the Monster. Rests on the README's References and the source, p. 1.

Scope: mainstream mathematics — the revision adds one unit, §8.5 (finite group theory), stated as formula (1) of Chenevier–Taïbi, L'Enseignement Mathématique 68 (2022), 61–98 (venue from the EMS Press listing found by search; text read in arXiv:1907.08781v1); the authors are not the pull request's author; LevelOneAutomorphicFormsForClassicalGroups §8 consumes it.

## Not verifiable

- The seeded sample lies in text unchanged since `07d4593` and was not reread in this incremental round.
- The title's and description's "187" closed declarations, "29 consumer roadmaps" and "106 new units in 27 supplier roadmaps" were not recounted by the description's own rule, which the text does not give; a count of distinct gap labels that a README has at the merge base and lacks at this head gives 183 labels in 28 READMEs, a different quantity (a label can be declared on more than one supplier). None of them is in this folder, which has no gap label at the merge base or at the head.
- The description's paragraphs on the other folders were not checked: each folder has a review of its own.

## Source issues

- none

## For the human reviewers

- none
