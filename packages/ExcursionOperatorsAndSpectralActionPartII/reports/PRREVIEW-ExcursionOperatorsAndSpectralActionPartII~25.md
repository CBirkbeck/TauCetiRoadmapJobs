# Review of ExcursionOperatorsAndSpectralActionPartII (pull request #4856 at 8a7eb93)

**Verdict:** accepted

**Summary.** An incremental re-review of the 50 lines changed since `07d4593`, and a check of the pull request's title and description against this head. The change repairs the previous small correction: §2.4(a) keeps its statement and names the pinned Tau Ceti theorem that proves it, and `Suggested.lean` no longer restates that theorem; the statement, the pinned theorem and the description's sentences about this roadmap agree. Accepted: no finding, no small correction, one format note carried over (not blocking); nothing is left for a human to decide.

## N01 — Sources are still cited by line numbers of a private text extraction

64 lines of the README carry "H26 line N", "HKW22 line N", "FS24 line N", "FU25 line N" or "KAL18 line N" beside the published locators, two of them in the changed paragraph of §2.4 ("FU25 line 719 and line 852", "H26 line 393"). A reader with the papers cannot find these. Keep the theorem, section and printed page, and drop the line numbers.

## Deferred findings

- D01 — stands

## Previous findings

- The report on `07d4593` had no finding (R).
- C01 (small correction) — repaired: §2.4 now has the line "*In Tau Ceti:* `TauCeti.weightPushforward_sum_abs_sub_uniform_le`." after the statement of (a), which is kept whole; `Suggested.lean` states no theorem and its docstring says why.
- N01 (format note) — not repaired: 64 lines carry "line N" locators; written again as N01 above.

## Verified sound

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.4 *Needs:* (for (b)) | BunGAndNewtonStrata §§1.46 and 1.48 | yes, two headings | yes: the relative invariant of stably conjugate elements; the weight fibres over a basic class | supplier README unchanged since `07d4593` |
| §2.4 *Needs:* (for (b)) | EndoscopicTransferAndUnitaryTraceComparison §1.3 | yes | yes: rational, geometric and stable conjugacy of semisimple elements | unchanged since `07d4593` |
| §2.4 *Needs:* (for (b)) | EndoscopicTransferAndUnitaryTraceComparison §1.14 | yes | yes: rational classes inside a stable class | unchanged since `07d4593` |
| §2.4 *Needs:* and route of (b) | EndoscopicTransferAndUnitaryTraceComparison §2.18 | yes | yes: finitely many `G(F)`-classes of maximal tori, `F` local of characteristic 0 | unchanged since `07d4593` |

| Statement | Instances tried | Values on each side | Result | Change |
|---|---|---|---|---|
| §2.4(a) against `TauCeti.weightPushforward_sum_abs_sub_uniform_le` (the changed passage) | elaborated type of the pinned theorem, clause by clause; `sl₂`, `A = ℤ/2`, `m = 1, 3` | binders: `K` alg. closed char 0, Killing `L`, Cartan `H`, base `b`, finite `A`, `φ` surjective from the root lattice, weight `(2m) • 2ρ`, bound `C / m`: all as §2.4(a). Masses `(2m+1)/(4m+1)`, `2m/(4m+1)`: error 1/5, 1/13 ≤ `(1/4)/m` | same statement; proved at the pin (axioms: the three standard ones) | none |
| §2.4(a), dependence of `C` on `φ` | `sl₂`, `A = ℤ/3`, `m = 1, 2, 3` | masses (1/5, 2/5, 2/5), (1/3, 1/3, 1/3), (5/13, 4/13, 4/13); errors 4/15, 0, 4/39; `C = 1/3` suffices (error ≤ (4/3)/(4m+1)), `C = 1/4` fails at `m = 1` | consistent: `C` depends on `φ`, as the README and the pinned docstring say | none |
| §2.4 Check, `m = 0` (untouched; cited by the changed text) | `sl₂`, `A = ℤ/2`, `m = 0` | module of dimension 1, masses (1, 0), error 1; Lean's `C / 0 = 0`; the pinned theorem asks `1 ≤ m` | hypothesis present on both sides | none |
| Description: "§2.4(a) keeps its statement and names `TauCeti.weightPushforward_sum_abs_sub_uniform_le`, which proves it, and `Suggested.lean` states no theorem" | README §2.4 at the head; the Lean file; the pin | statement kept, *In Tau Ceti:* line present; namespace body empty; theorem proved in `TauCeti/Algebra/Lie/HighestWeight/Weyl/Equidistribution.lean` | true | none |
| Title and description: "187" declarations closed; "51 README files and fifteen Lean files" | 140 + 47; files changed against main at this head | 187; 51 `README.md`, 15 `Suggested.lean`; nothing outside `TauCetiRoadmap/` | true | none |
| Description: #4629 and this README "both rewrite the Layer 0 and Layer 4 dependency lines"; "The second to merge is rebased on the other" | trial merge of this head with the head of #4629 (`7bbc75a`) | 2 conflict hunks in this README, under Dependencies of Layer 0 and of Layer 4; #4629 does not touch this folder's `Suggested.lean` | true, order stated | none |
| Description: `gap:kazhdan-cuspidal-decomposition` and `gap:irreducible-character-independence` stay declared | labels at the head | 11 distinct labels in the README, both among them | true | none |

The rows for the other statements stand as in the previous review, of `07d4593`.

- The change since `07d4593`: the first paragraph of §2.4 (the proposed name leaves the sentence; one *In Tau Ceti:* line is added) and `Suggested.lean` (three Tau Ceti imports, the theorem and its `open` lines removed; docstring rewritten). No heading, layer or source added or removed; against main, 0 headings removed or added and 1 Lean declaration removed, the one the pin proves.
- Library declarations opened at the pin (Tau Ceti `f98bd9c`, Mathlib `9a422c5`): `TauCeti.weightPushforward_sum_abs_sub_uniform_le` (`TauCeti/Algebra/Lie/HighestWeight/Weyl/Equidistribution.lean`), elaborated with `#check` and `#print axioms`; the names of the *Needs:* line of §2.4 (`TauCeti.formalCharacter`, `TauCeti.IsHighestWeightVector`, `TauCeti.twoWeylVector`, `TauCeti.formalCharacter_mul_weylDenominator_eq_weylNumerator`, Mathlib `AddChar.complexBasis`, `AddChar.wInner_cWeight_eq_boole`) all exist.
- Cross-roadmap citations resolved: 5 headings (the table above). Source locators checked: 0 new; the sampled target §2.4 falls in the changed passage, whose locators (FU25 Lemma 3.1.2, Proposition 3.3.1; H26 Lemma 2.6) are unchanged from the text the earlier reviews read.
- The README names no declaration of `Suggested.lean` any more, and the Lean file declares none: README and Lean agree. No padding probe applies (no theorem is stated).
- Automatic checks: all passed (one note about form, the bare `import Mathlib`, not raised). Dependency check: `depcheck: 42 roadmaps, 145 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean` with `lake env lean`: no error and no warning; no `set_option`, no sorry'd data.

Overlap check: read HeckeStacksAndLocalShtukas, IgusaVarietiesAndTorsionConcentration, EndoscopicTransferAndUnitaryTraceComparison and LanglandsParametersAndPacketsDictionary (the list by results and headings is empty); nothing shared. No id this README cites is dropped by an open pull request, and none is defined only by an open revision; the conflict with #4629 in this README is stated in the description with its order, and #5417 merges without conflict.

Source independence: changed passages only; 2 passages compared (the rewritten opening of §2.4 and the new docstring paragraph) with 2 sources (FU25, H26), none shared: the first differs from the text of `07d4593` only by a removed name, the second cites no source; largest share H26, as in the previous reviews; no layer added, removed or reordered, so the contents were not compared.

Research link: The roadmap plans Hansen's theorem (H26, Forum of Mathematics, Pi, 2026) that the Fargues–Scholze image of the spectral Bernstein centre is very stable, with the inner-form map τ_G; it uses the character formula of Hansen–Kaletha–Weinstein (HKW22), Fu's weight equidistribution (FU25) and Fargues–Scholze (FS24). Rests on the README's summary and H26 §1.1.

Scope: mainstream mathematics — representations of p-adic groups; headline targets in Hansen, Forum of Mathematics, Pi 14 (2026), e10, with Hansen–Kaletha–Weinstein, Forum of Mathematics, Pi 10 (2022), e13; venues read from the articles' first pages; Fu's arXiv preprint supports one lemma; no source author is the pull request's author.

## Not verifiable

- The description's counts of units and citations for the whole pull request (106 new units, 140 citations, 107 and 33, 47 closed by the consumer) were not recounted; only their sum against the title, the file counts and the sentences about this roadmap were read against the head.
- The description's sentences about the other fifty folders were not read against their files: each folder has a review of its own. One lead for those reviews: a trial merge with #4629 also conflicts in the `Suggested.lean` of AutomorphicFormsOnReductiveGroups and of IgusaVarietiesAndTorsionConcentrationPartII, while the description's paragraph on #4629 speaks of READMEs only.

## Source issues

- none

## For the human reviewers

- none
