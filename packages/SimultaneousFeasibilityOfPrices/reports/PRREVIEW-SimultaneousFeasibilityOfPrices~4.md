# Review of SimultaneousFeasibilityOfPrices (pull request #8975 at 2c1a1af)
**Verdict:** accepted

**Summary.** Accepted, on an incremental re-review of 0 changed lines since a3ca37f: the folder is unchanged, and this round read the pull request's title and description against the head. There are no findings. There are two small corrections, neither blocking: the Validation paragraph of the description says that the diff touches nothing outside the roadmap folder although the pull request adds §1.5 to ConvexAnalysisAndDuality, and two sentences of the README describe the stitching of ActivationOfProjectedProducts 2.3(d) as that roadmap stated it before it had a text in the repository. One finding of an earlier round stays deferred to ConvexAnalysisAndDuality §1.5, and one licence question is left for a human, as before.

## C01 — The Validation paragraph of the description says that the diff has no path outside the roadmap folder, and it has two

A reader who checks the description against the list of changed files finds it contradicting itself. The Validation paragraph ends by saying that the diff outside the folder has 0 paths, while the paragraph "Supplier additions" above it, correctly, describes the new §1.5 of ConvexAnalysisAndDuality. The pull request changes `TauCetiRoadmap/ConvexAnalysisAndDuality/README.md` (57 added lines: §1.5 and the consumer entry) and `TauCetiRoadmap/ConvexAnalysisAndDuality/Suggested.lean` (18 added lines: the two statements of §1.5).

The text that would be right, for the last clause of that paragraph: "outside the roadmap's folder the diff changes only the supplier addition named above (two files of `TauCetiRoadmap/ConvexAnalysisAndDuality`)".

## C02 — 1.21 and Scope and ownership say that ActivationOfProjectedProducts 2.3(d) states stitching "for an exact second test"; at the head of its pull request it defines stitching for a second test at any ports

The two sentences describe a design that has since become a text, so a reader who opens that roadmap finds a different division from the one described. The opening of 1.21 (line 116) says that the planned roadmap "states stitching in its 2.3(d) for an exact second test" and continues "Here the second test may be any test at any ports"; Scope and ownership (line 664) repeats "states it for an exact second test". ActivationOfProjectedProducts is now an open pull request, and its 2.3(d) reads: for a test X on Ω at P and a test Y on Ω at P′, the tests stitched from X and Y are the least class with the same generators as in 1.21, containing 0 and closed under sums and smaller tests; its 2.3 says that the definition and its closure laws hold for tests on any type at any ports. Only its stitch inequality asks that Y be exact. So the definition there is the definition of 1.21, and the generality claimed as a difference is not one. What 1.21 has beyond it is clauses (d) and (f), which that section does not list among its closure laws; that sentence of 1.21 stays true.

The smallest change: in both places say that ActivationOfProjectedProducts 2.3(d) defines stitching for tests at any ports and states the stitch inequality for an exact second test, and drop "Here the second test may be any test at any ports" as a contrast. Since that roadmap now has a text and stands before this one in the merge order, 1.21 would also read well as a citation of ActivationOfProjectedProducts §2.3 for the definition and clauses (a)–(c) and (e), keeping (d) and (f) here under the id 1.21, which GlobalAndLocalRegistersPartIII cites; that is the author's choice, and the description's "(stated here in 1.21; …)" would follow it.

## Deferred findings

- D01 — stands

## Previous findings

The previous report, of a3ca37f, has no finding, small correction or format note of its own. Its account of the earlier rounds stands at this head:

- R01 — repaired: 1.21 opens "This section belongs in ActivationOfProjectedProducts Layer 2"; Scope and ownership says "these sections are stated here, all but 1.21 are owned here".
- C01 — not repaired: deferred (D01).
- C02 — repaired: the description reads "every other roadmap the README names is a consumer (…), or is named only for ownership, for a comparison, or because it uses the same words for other objects".
- N01 — repaired: ConvexAnalysisAndDuality's Downstream consumers has the entry saying that this roadmap uses the first headline of 1.5 in its 4.16 and 4.17(d)(i).

## Verified sound

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| 4.16, citing ConvexAnalysisAndDuality §1.5 first headline (the supplier text changed one sentence since a3ca37f) | s = {(−1, 0)}; s = {(−2, 1), (1, −2)}; ι empty | p = (0, 1): value 0, and −p₁ ≤ 0 for every p; p₂ ≥ 2p₁ ≥ 4p₂ forces p = 0; empty sum 0 ≠ 1 | holds; convexity and ι nonempty needed | none |
| ConvexAnalysisAndDuality §1.5, changed sentence: the second headline is the strict form of the first for compact sets | K the segment (2, −1) to (−1, 2), p = (a, 1 − a) | end values 3a − 1 and 2 − 3a; positive on K iff 1/3 < a < 2/3; a = 1/3 gives 0 at (2, −1) | true: closed orthant avoided, K compact, conclusion strict | none |
| 1.21 definition against ActivationOfProjectedProducts 2.3(d) at the head of its pull request | generators; closure; ports of Y; X = ex(a, id), Y = ex(b, id) on {0, 1} | both: (d + e, ℓ, f) from Can(X, (d, ℓ, f)) and ex(e, f) ≤ Y; 0; sums; smaller tests; Y at any ports; ex(a + b, id) stitched in both | same family; "exact second test" describes only its stitch inequality | C02 |
| Description, Validation: no path outside the folder | list of files the pull request changes | 5 files: 3 in the folder, 2 in ConvexAnalysisAndDuality (57 and 18 added lines) | false | C01 |

The rows for the untouched statements stand as in the previous review, of a3ca37f.

No section of this folder changed; the one supplier citation whose supplier text changed since a3ca37f:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 4.16 | ConvexAnalysisAndDuality §1.5 | yes, added by this pull request | yes: the first headline, a convex set avoiding the open negative orthant, ι finite nonempty | unchanged statement; one sentence of its third bullet reworded |

- The pull request's text against this head: title and 9 paragraphs of prose with the summary block read; 2 remarks (C01, and the parenthesis on 1.21 that C02 touches). Checked true: first of four parts (README Summary); the four first steps named; §1.5 with two Lean statements and a consumer entry, nothing else changed in that folder (the diff of that folder: one section, one consumer entry, two theorems); SimultaneousFeasibilityOfPricesPartII's pull request adds a §1.5 with the same two headlines (`exists_simplex_dotProduct_nonneg`, `exists_simplex_dotProduct_pos`, at 8606d43); ActivationOfProjectedProductsPartII's adds 1.5 Fourier–Motzkin elimination and 1.6 Cuts of a convex body by hyperplanes (at 493e61a); the two suppliers still open are PressureLawsAndTaggedPackets and PressureLawsAndTaggedPacketsPartIV.
- Outside the folder since a3ca37f: one sentence of ConvexAnalysisAndDuality §1.5 ("the second headline is the strict form of the first for compact sets"), true (second row of the table).
- Cross-roadmap statements resolved: ActivationOfProjectedProducts 2.3(d) and its Layer 2 (open pull request at ecc04ee; it does not cite this roadmap as a supplier, and names Parts II–IV of this family as consumers); ConvexAnalysisAndDuality §1.5 at this head and at the heads of the two other pull requests that add a §1.5.
- Automatic checks: every check passed at this head; rerun here, the dependency check gives "160 roadmaps, 850 edges, 0 problem(s)" and the section check "0 finding(s)", with the citations of PressureLawsAndTaggedPackets and PressureLawsAndTaggedPacketsPartIV read at the heads of the pull requests that add them.
- Elaboration: `Suggested.lean` elaborates with the two `sorry` warnings only (lines 86 and 104); no Lean line changed.
- `metadata.toml`: `topic = "math.NT"`, `core = true`.
- Fingerprints: none; the roadmap is new.
- Filed text: no section compared, the folder being unchanged; departures: none.

Overlap check: read SimultaneousFeasibilityOfPricesPartII, SimultaneousFeasibilityOfPricesPartIII, SimultaneousFeasibilityOfPricesPartIV, GlobalAndLocalRegisters and GlobalAndLocalRegistersPartIII as listed (the list on main is empty), and ActivationOfProjectedProducts for stitching. The two register roadmaps leave shapes, tokens, tables, the contract, Same blocks, tapes and stitching to this roadmap and own none of them. Stitching: owner ActivationOfProjectedProducts 2.3(d), stated also here in 1.21, which says where it belongs (C02). ConvexAnalysisAndDuality §1.5: added by this pull request and by two others; the second to merge renumbers its addition and its citations, or cites the section then on main (D01).

Source independence: changed passages only; the folder has none, and the one changed sentence outside it (ConvexAnalysisAndDuality §1.5) was compared with 1 source (OAI26lib, as its declarations are described in the README's locators), not shared; the largest share of locators is OAI26lib's, 65 of about 100, as before; no layer was added, removed or reordered, so the arrangement was not compared again.

Research link: the headlines are steps of the inventory theorem, the formal counterpart of OAI26TSF Theorem 9.9 (simultaneous feasibility, p. 238), which the manuscript uses on its route to the finiteness of Tate–Shafarevich groups. The discrepancy of 5.20 is modelled on the Ruzsa distance and its triangle inequality (Tao 2010, (12), (16)). This rests on the README and on OAI26TSF §§9.2–9.3.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published, personal and fit tests for OAI26lib (openai/math at 25d68c0, unrefereed), which carries the four headlines (Palette.of_books, Book.threat, Execution.delta, Shape.card_le); 1.1(f) generalises the last by elementary counting. Field: mathematics. No cited author or owner is the pull request's author.

## Not verifiable

- The description's sentence on how the package was made (one independent review round and two red-team rounds before the port) describes work outside the repository and was not checked.
- The pagination of the published Tao10 (Combin. Probab. Comput. 19, 2010) was not read, as before; the README cites arXiv v5.

## Source issues

- none

## For the human reviewers

- Licence: in `Suggested.lean`, `Shape` follows OAI26lib EllipticRank/Gems/Shape.lean `Shape` (openai/math at 25d68c0, Apache-2.0, no copyright line in the file). The name and the fields `cell`, `Sig`, `coord`, `coord_smul` are the same. `Shape.card_cell_le_of_injective` has the statement and binders (f, hf, c) of its `Shape.card_le`.
