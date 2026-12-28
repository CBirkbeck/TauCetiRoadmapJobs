# Review of EuclideanJordanAlgebras (pull request #4629 at 5ec944d)

**Verdict:** accepted

**Summary.** Incremental re-review of 0 changed lines since `ff00df2`: accepted, no finding. The folder is byte-identical to the head the previous review accepted, its two cross-roadmap citations still resolve at this head, and the file elaborates. This round read the pull request's title and description against the head: the entry for this roadmap is true, and it leaves two small changes of the folder unstated (one small correction). Four format notes are carried over, none blocking. For the human reviewers: Faraut–Korányi remains unread, and the ownership note on the compact Albert algebra stands.

## C01 — The description's entry for this roadmap leaves out two of the changes the pull request makes in the folder

The description says "Text is moved, not rewritten, except the *Needs:* paragraphs and what the entries below name", and the entry for EuclideanJordanAlgebras names three changes (rank one without simplicity, the Albert Jordan identity as Tau Ceti's instance, the name "Koecher's theorem"). Against `main` the folder changes in two further places that no entry and no general sentence covers: §1.1 gains an `*In Tau Ceti:*` line naming four declarations of `TauCeti/Algebra/Jordan/PowerAssoc.lean` (`npowRec_add`, `commute_mulLeft_npowRec`, `mul_mem_span_range_npowRec`, `mul_assoc_of_mem_span_range_npowRec`), and the contract for `TauCeti.Algebra.Jordan.Peirce` under "From Tau Ceti" names the decomposition `isInternal_peirceSpaces` where `main` has `peirceLinearEquiv`, a name the pinned Tau Ceti does not declare. A reader of the description alone would take the rest of the folder as untouched.

One sentence added to the entry would make it complete, for example: "§1.1 names the four pinned declarations on powers on an *In Tau Ceti:* line, and the contract for the Peirce module names `isInternal_peirceSpaces`, the declaration the pin has." (The replacement of "LieHighestWeight Layer 8" by "§8.5" in the summary and in §6.4 is covered by the description's general sentence on citations of a single section.)

## N01 — In §6.4 (lines 660 and 668), "that layer" and "Layer 8" still follow "LieHighestWeight §8.5"

"that section" would fit the antecedent, and line 668 and the heading "From LieHighestWeight Layer 8" of the supplier contracts (line 871) could name §8.5 too. Under that heading the Jordan identity is, correctly, a Tau Ceti instance; it would sit as well under "From Tau Ceti".

## N02 — Untouched text (README, Scope and ownership, line 806): the roadmap it delimits itself against is not named

"the roadmap on the mathematical foundations of quantum systems (its §1.6, §1.8, §2.1 and §2.3)" is QuantumFoundations, which has those four sections at this head; naming it lets a reader find it.

## N03 — In §1.1 (line 145), the Faraut–Korányi citation is by chapter only

§1.1 cites "Chapter II" with no result number.

## N04 — Untouched text (`Suggested.lean`, docstring of `spectralTrace`, line 123): "`0` when there is none" reads as "no primitive idempotent"

"and `0` when no such functional exists" would say what the definition does.

## Previous findings

- none: the previous report (of `ff00df2`) had no finding (no R01) and no small correction.
- Its N01–N04 — not repaired: the folder is unchanged; written again under the same numbers.

## Verified sound

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §6.4 (text and *Needs:*) | LieHighestWeight §8.5 | yes, at this head ("8.5 The formally real Albert supplier") | yes: carrier, coordinate product, `NonAssocCommRing`/`Module ℝ`, `IsCommJordan`, power associativity, trace and determinant cubic, characteristic identity | its folder is unchanged since `ff00df2` |
| §6.4 (*Needs:*) | CompactQuantumMetricSpaces §0.2 | yes ("0.2 Positive maps and states") | yes, as in the previous review | its folder is unchanged since `ff00df2` |

| Statement | Instances tried | Values computed (each side) | Result | Change |
| --- | --- | --- | --- | --- |
| §6.3 / `simple_rank_one` (the statement the description's entry cites): rank one implies `J ≅ ℝ`, no simplicity hypothesis | `ℝ`; `ℝ²`; zero algebra; `Spin_2` | `ℝ`: frame `{1}`, rank 1, identity is the isomorphism. `ℝ²`: frame `(1,0),(0,1)`, rank 2, excluded. Zero: empty frame, rank 0, excluded. `Spin_2`: `c = ½(e ± w)`, rank 2, excluded | holds; description's "without the simplicity hypothesis" matches README and the Lean binder list (`hr` only) | none |
| Description: "Tau Ceti's `IsCommJordan` instance, which LieHighestWeight §8.5 still lists among its targets" | the pin; LieHighestWeight §8.5 at this head | pin: `instance : IsCommJordan (CompactAlbertAlgebra R)` in `TauCeti/Algebra/AlbertAlgebra/Compact/Jordan.lean`. §8.5: "Give projection/extensionality, …, `IsCommJordan`, power associativity …" | both halves true | none |
| Description: "2421 editorial and 48 strengthened", "86 roadmaps", "91 READMEs and 15 `Suggested.lean` files" | the record file and the diff against `main` | record: 48 section entries, all strengthened; 85 roadmap entries, all editorial, their section counts summing to 2421; 86 distinct roadmaps. Diff: 91 `README.md`, 15 `Suggested.lean`, plus the record | counts agree | none |
| Description: §6.3 "(**strengthened**)" | the record's entry for this roadmap | one section entry, key `EuclideanJordanAlgebras.6.3`, and one roadmap-level entry of 73 sections | the description names what the record lists; the kinds themselves were not checked (below) | none |

The rows of the previous reviews for untouched statements stand as in the previous review, of `ff00df2`.

- Change since `ff00df2`: none in the folder; none in LieHighestWeight, CompactQuantumMetricSpaces, LieGroups, QuantumFoundations or the pins. Outside the folder the pull request changes only roadmap folders named as its own and its fingerprint-change record.
- Source locators checked: 1, again. Westerbaan–Westerbaan–van de Wetering, Proposition 36 (WWvdW2019 line 476): a unital order isomorphism between EJAs is a Jordan isomorphism. No passage changed, so the seeded sample falls in no changed text.
- Library declarations opened at the pin: the four of `TauCeti/Algebra/Jordan/PowerAssoc.lean` named in §1.1; `isInternal_peirceSpaces` in `TauCeti/Algebra/Jordan/Peirce.lean` (no `peirceLinearEquiv` exists at the pin); the `IsCommJordan` instance above.
- Cross-roadmap citations resolved: LieHighestWeight §8.5, CompactQuantumMetricSpaces §0.2, QuantumFoundations §§1.6, 1.8, 2.1, 2.3 (all present at this head).
- Dependency check: `depcheck: 163 roadmaps, 1084 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`.
- Automatic checks: all pass at this head (one note on the bare `import Mathlib`, not a remark). Elaboration: 30 warnings, all `declaration uses sorry`; no error.
- Pull request text: the title describes the pull request as a whole (no layer of this roadmap is divided; the folder appears under "Other changes of statement or route"). The entry's three sentences agree with the head; C01 names what it leaves out. One other open pull request changes this folder and merges cleanly with this one; this pull request drops no id of this roadmap. `metadata.toml` has `core = true`.
- Filed text: none found.

Overlap check: read RieszDistributionsAndFractionalIntegralsOnMatrixCones and ZonalPolynomialsOfMatrixArgument (open), GammaBetaAndLaplaceIntegralsOnMatrixCones and QuantumFoundations (`main`), as in the previous review; the third list is empty; nothing newly shared. The matrix-cone roadmaps take the Jordan structure theory from this roadmap, its owner; QuantumFoundations owns the JB-algebra forms, this roadmap the forms without a norm. Nothing changed since.

Source independence: changed passages only; no passage changed since `ff00df2`, so 0 passages compared. Largest share: Faraut–Korányi, 25 of 32 locators, not read. Contents not compared again: no layer added, removed or reordered.

Research link: The README's sources tie the roadmap to research. The sequential-product layer is van de Wetering (2020), Proposition 3.9 and Theorem 4.2, in finite dimension. Koecher's theorem of §4.3 is Westerbaan–Westerbaan–van de Wetering (2019), Proposition 36 (read). The faces of §3.5 are those Lourenço (2021) uses for error bounds on symmetric cones.

Scope: mainstream mathematics — Faraut–Korányi, Oxford University Press 1994 (publisher's page) carries the structure theory, symmetric cones, Koecher–Vinberg and classification; Westerbaan–Westerbaan–van de Wetering, EPTCS 287 (2019), read from the paper; van de Wetering, J. Pure Appl. Algebra 224 (2020), venue as the README gives it. No cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The fingerprint changes: no fingerprint report could be made for this head (it conflicts with the branch it merges into, so there is no merge to check). The kinds the pull request's record under `goals/fingerprint-changes/` gives for this roadmap's units were not checked.
- Faraut–Korányi, *Analysis on Symmetric Cones*: not read; no legal copy is on record. Its 25 locators lie in text unchanged since `ff00df2`.
- Foulis–Bennett and Gudder–Greechie (§7.1): paywalled; untouched text.
- The journal venue of van de Wetering (2020) was not confirmed on the publisher's page; the arXiv version is the one cited by number.
- The description is long; its sentences about other roadmap folders were not checked here beyond the counts in the table.

## Source issues

- none

## For the human reviewers

- **Not tested.** Faraut–Korányi carries 25 of the 32 locators, and no legal copy was found. This review compared no passage against it; nothing in the folder changed since the last review.
- **Ownership.** LieHighestWeight §8.5 plans the Albert-specific spectral decomposition, trace-one primitives and three-element frames. §6.4 here (lines 666–670) derives them as instances of Layers 1–2 and leaves those targets to LieHighestWeight.
