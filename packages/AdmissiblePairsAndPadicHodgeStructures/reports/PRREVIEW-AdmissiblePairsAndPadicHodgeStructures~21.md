# Review of AdmissiblePairsAndPadicHodgeStructures (pull request #4629 at 70f8b4d)

**Verdict:** accepted

**Summary.** An incremental re-review of the 36 lines changed since `37ab830`: one README sentence, which repairs the previous small correction, and the generated `PROGRESS.md` and `STATUS.md`, which arrive with the merge of main and are identical to main's. The opening of "Exact supplier contracts" now says what the head contains: the de Rham criterion of the Conventions and the uniformization of §12.4 are hypotheses, and no gap is announced. There is no finding and no small correction; two format notes are carried and do not block; one fact is put to the human reviewers.

## N01 — Untouched text: sources are still cited by line numbers of a text extraction

"HKII line 2892, HKII line 2920" under §12.4 and "HKI line 1925" under §2.7 stand beside theorem and printed-page locators and can be deleted; 122 lines of the README carry such a reference. A reader holding the arXiv text cannot use them.

## N02 — ReductiveGroups 3A.8 is added by two open pull requests

#2450 adds a different 3A.8 at the end of the same layer; the second to merge renumbers its addition and its citations (here: §5.2, Layer 5's Dependencies, Scope and ownership, the contract for ReductiveGroups). The description already says so.

## Questions for the author

- Carried, §12.3 being unchanged: "every classical fibre of V=Λ[1/p] is the rational Tate module of the étale quotient … of an elliptic curve with good ordinary reduction" — does S contain the cusps? The conclusion needs one de Rham classical point only, so "every" could read "a". The README does not say whether S is the open or the compactified ordinary locus.

## Previous findings

The review of `37ab830` had no finding (no R-numbered point). Its other remarks:

- C01 (the contracts announce gaps "below") — repaired: the paragraph now ends "The arbitrary-field full-rank de Rham criterion of the Conventions and the basic uniformization of §12.4 are hypotheses of the statements that name them, not supplier contracts."
- N01 (extraction line numbers) — not repaired, untouched text: carried as N01.
- N02 (two adders of ReductiveGroups 3A.8) — unchanged: carried as N02.

## Verified sound

| Statement | Instances | Values on each side | Result |
| --- | --- | --- | --- |
| Changed sentence: the Conventions' de Rham criterion is a hypothesis of each statement that names it | X a point over L, T=`Q_p(1)`; T a character of non-integer Hodge–Tate weight; L finite over Q_p | `Q_p(1)`: E of rank 1, one filtration jump, lattice `T⊗B_dR+`, unique. Non-integer weight: E=0, premise fails. L finite: Liu–Zhu Theorem 3.9 gives it | Agrees: §§6.4, 11.3–11.6, 12.4, 12.5 each open "Assume the arbitrary-field full-rank de Rham criterion"; the PadicHodgeTheory contract repeats "a hypothesis, not a contract" |
| Changed sentence: basic uniformization is a hypothesis of §12.4 | `GL_2`, supersingular tube of a modular curve; Γ trivial versus Γ infinite discrete | Supersingular tube: components `Γ\M_{b,[mu]}/K_p` with Γ in the units of the definite quaternion algebra, discrete in `G_b(Q_p)`. Γ infinite: quotient ≠ product `M×Γ` | Agrees: §12.4 says "assume the precise basic uniformization" and its Acceptance excludes the product; no contract lists it as supplied |

Rows for untouched statements stand as in the previous review, of `37ab830`.

No section the change touches adds or alters a citation of another roadmap; the changed sentence cites only this README's Conventions and §12.4, both present (the Conventions paragraph defining the criterion; heading `### 12.4 Conditional basic Hodge-type application`). The citation table of the previous review stands; ReductiveGroups §3A.8 and §3.6 and PadicHodgeTheory §4.7 are still cited at the same places.

- Source locators checked against the text: 0 new; the changed sentence carries none. Seeded sample: no sampled target lies in a changed passage; 12.3 is untouched (question carried), the others stand as in earlier reviews.
- Changed files: `README.md` one line; `PROGRESS.md` and `STATUS.md` differ from the previous head only by main's generated text (the folder's difference from main is `README.md` and `Suggested.lean` alone: 70 insertions, 83 deletions).
- Gap wording: no `gap` token, "must provide" or "to be provided" in the README.
- Against the merge base: 13 layers kept, none retitled; `Suggested.lean` declares nothing and changes one docstring line.
- Automatic checks at this head: all passed. Dependency check: `depcheck: 38 roadmaps, 162 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AdmissiblePairsAndPadicHodgeStructures/Suggested.lean` exits 0 with no output; no declaration, so no one-tactic probe or `#check` comparison.
- Pull request text: the title and the full description (the live body, 55 thousand characters) read against this head; the paragraph "In AdmissiblePairsAndPadicHodgeStructures no layer is divided, and text is also rewritten" agrees with it, including "stated in the Conventions as that hypothesis" and "stays a hypothesis of §12.4".

Overlap check: read BunGAndNewtonStrata, HeckeStacksAndLocalShtukas, PadicHodgeTheoryPartII; nothing shared. The first two supply this roadmap; the "admissible pairs" of PadicHodgeTheoryPartII are `(b,μ)` pairs, a different object. The other open pull request changing this folder (#5417) merges cleanly.

Source independence: changed passages only; 1 passage (the closing sentence of the opening of "Exact supplier contracts") compared with 2 sources (HKII §10.1 and footnote 7, LiuZhu Theorem 3.9), none shared; largest share of locators HKII; the arrangement was not compared, since no layer is added, removed or reordered.

Research link: the roadmap plans Howe–Klevdal, Admissible pairs and p-adic Hodge structures I and II (2023): the two-lattice CM criterion and transcendence of the de Rham lattice (I), and the bi-analytic Ax–Lindemann theorem (II). Rests on the README's summary and its HKI and HKII citations.

## Not verifiable

- The description's tree-wide counts (48 unsectioned → 0, the unresolved and cycle counts) were not recomputed; no sentence about this folder depends on them.
- The pull request's head on GitHub was `69b73ca` when the description was read; this review reads `70f8b4d` only.

## Source issues

- **Gap** in HKII at the proof of Theorem 7.2.3, printed p. 42: the source says de Rhamness over a p-adic field containing Q_p-breve follows from Liu–Zhu's Theorem 3.9(iv) at one classical point; it should supply that rigidity over such fields, since Liu–Zhu assume a finite extension of Q_p; affects the proof.

## For the human reviewers

- Two results are conditional on inputs no roadmap or cited source proves: the type theorem §6.4 and its consumers (Layers 11–12) on the arbitrary-field de Rham criterion of the Conventions; §12.4 on basic Hodge-type uniformization, attributed by HKII footnote 7 to Daniels–van Hoften–Kim–Zhang.
