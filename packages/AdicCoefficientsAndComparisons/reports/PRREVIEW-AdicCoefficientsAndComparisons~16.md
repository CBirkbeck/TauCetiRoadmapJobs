# Review of AdicCoefficientsAndComparisons (pull request #4629 at 5ec944d)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `ff00df2` (0 lines), so this round read the pull request's title and description against this head. Accepted: no finding. Everything the description says of this roadmap holds at this head; one small correction, the description's totals for the fingerprint record are each one short of what the record file now holds. Three format notes carried from the previous review remain, none blocking. Nothing is left for a human to decide.

## C01 — The description's counts of fingerprint changes are one short of the record file

The description says "The change alters the fingerprint of 2468 sections in 86 roadmaps … 2420 editorial and 48 strengthened". At this head `goals/fingerprint-changes/section-remaining-layers.toml` has 48 `[[section]]` entries, all strengthened, and 85 `[[roadmap]]` entries, all editorial, whose `sections` counts add up to 2421: 2469 sections in 86 roadmaps. The difference is EffectiveClassNumbers, whose entry went from `sections = 9` to `sections = 10` in the last commit. The sentence would read "2469 sections in 86 roadmaps … 2421 editorial and 48 strengthened". This roadmap's own entry (44 sections, editorial) is unchanged.

## N01 — L3.5 (line 1505) still names only `L2/scheme-support-extension` as the home of `Rf_!` "for adic coefficients"

The adic `Rf_!` is `SchemeSupport.extendAdic` of L2.11, which the section's *Needs:* line cites. The sentence would read "with `Rf_!` the direct image with proper support of `L2/scheme-support-extension` and, for unbounded and adic coefficients, its extension of `L2/coefficient-and-unbounded-extension`".

## N02 — L2.7's *Target names:* line (line 1161) still lists `cartierBoundary_strictRefinement`

`Suggested.lean` no longer declares it, so the name points at nothing; the line would keep `cartierBoundary_initial` alone, the *In Tau Ceti:* line above it naming the library's declaration.

## N03 — Untouched text: Layer L6's *Needs:* lines and one sentence of L2.11 keep the older citation forms

Layer L6 keeps slug and slash-list citations (`DiamondsAndVStacks:D6/etale-site-comparison`, `§§F.0.1/0.8/F.2.1/F.3`, lines 1807 and 1873), and line 1317 keeps `§§E1.4/E3.2/E4`. Each names its section unambiguously; the form the other layers use would be easier to search.

## Previous findings

The previous review (of `ff00df2`) had no finding and no small correction. Its remarks, at this head:

- N01 — not repaired: line 1505, "with `Rf_!` the direct image with proper support of `L2/scheme-support-extension`". Written again as N01.
- N02 — not repaired: line 1161 still lists `cartierBoundary_strictRefinement`. Written again as N02.
- N03 — not repaired (untouched text). Written again as N03.

## Verified sound

**Adversarial table.** The diff changes no statement; the row is for the statement the description's entry for this roadmap cites.

| Statement | Instances tried | Values computed | Result |
| --- | --- | --- | --- |
| L2.7 strict refinement with Cartier boundary, which the description says `TauCeti.Compactification.exists_strict_cartierBoundary` proves (so `Suggested.lean` drops `cartierBoundary_strictRefinement`) | The pinned declaration (`AlgebraicGeometry/Compactification/CartierBoundary.lean`); `f` proper with `Ȳ = Y` | Pin: for `C : Compactification f` with `C.Xbar` locally noetherian, `∃ D, g : D ⟶ C` strict with Cartier boundary. `Ȳ = Y`: boundary empty, ideal is the unit ideal, blow-up is `Ȳ`, `g = 𝟙` | The pin covers L2.7's noetherian case; description true; the README keeps the statement and names the declaration |

The rows for the other statements stand as in the previous review, of `ff00df2`.

- The folder since `ff00df2`: 0 lines; `README.md`, `Suggested.lean` and `metadata.toml` (`topic = "math.AG"`, `core = true`) identical. No section, target or source added; no changed section, so no table of supplier citations is due.
- The description's entry for this roadmap against this head: numbered sections counted in the README, L0 6, L1 5, L2 11, L3 5, L4 2, L5 3 (L6, 6,816 characters, keeps its four unnumbered blocks and is under the description's 8,000-character threshold); `SchemeSupport.adic` stands in L2.11 (line 1319); L2.10 opens by citing EtaleCohomologyFoundations §0.8 (line 1222); `Suggested.lean` declares `IsCompactification`, `IsStrictRefinement`, `fpStrictCofiltered` and `vectorBundleExtension_strictRefinement` only, and its docstring names the pinned theorem. No layer removed or retitled against the merge base.
- The description's other sentence on this roadmap (PadicDifferentialEquationsAndRigidCohomology cites EtaleCohomologyFoundations §G.2 for Nagata "in place of AdicCoefficientsAndComparisons Layer L2, which does not state it"): Layer L2 says the Nagata contract is fixed in the supplier contracts, which give it to EtaleCohomologyFoundations (lines 48 and 954); true.
- Recounted against `main`: 91 READMEs and 15 `Suggested.lean` files changed, as the description says; the only path outside `TauCetiRoadmap/` is the pull request's fingerprint-change record. The record's totals: C01.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AdicCoefficientsAndComparisons/Suggested.lean` gives two `declaration uses sorry` warnings (lines 51 and 76) and nothing else.
- Automatic checks: the worker's run at this head passed every check (one note on the bare `import Mathlib`, not a remark). Dependency check, run again: `depcheck: 170 roadmaps, 1025 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. Section check, run again: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`.
- Source locators: none in changed passages; the seeded sample (§§2.1–2.9) lies in untouched text that the earlier reviews read.
- Filed text: none found.

Downstream use: not run (incremental re-review; no headline statement changed).

Overlap check: read EtaleCohomologyFoundations, DiamondSixOperations and ClassicalAdicEtaleCohomology (as in the previous reviews; nothing in the README changed). Shared object: `Rf_!` for separated finite-type maps of qcqs schemes; owner EtaleCohomologyFoundations §0.8, which L2.10 cites; L2.11 owns the left-completed and regular-adic extensions. One other open pull request touches this folder and its head merges cleanly with this one. The ids this pull request and others both add to AdicSpacesPartII (R0.23), ReductiveGroups (3A.8) and SchemeAndStackFoundations (§§0.32–0.34) are not cited by this roadmap; the second to merge renumbers its addition and its citations, as the description says.

Source independence: changed passages only; the folder has no changed passage, so 0 passages compared with 0 sources. Largest share [ECD], 42 of 81 bracketed locators, as counted before. Arrangement not compared: no layer is added, removed or reordered.

Research link: Layers L0–L4 and L6 plan Scholze's adic coefficients and his comparison of schemes with v-sheaves (Scholze 2017, [ECD] §§26–27, Propositions 27.1–27.7); L2's compactification refinements are those the README attributes to Zavyalov (2025) and Boxer–Pilloni (2026). Rests on the README's summary and references and on [ECD] read at §27.

Scope: mainstream mathematics — arithmetic geometry. Headlines: Scholze, Étale cohomology of diamonds (arXiv:1709.07343v4, whose arXiv page says "to appear in Astérisque", read in an earlier round), with Bhatt–Scholze, Astérisque 369 (2015), Scholze–Weinstein, Annals of Mathematics Studies (2020) and de Jong, Publ. Math. IHÉS 83 (1996), venues as the README gives them. No source is the pull request author's.

## Filed text

Filed text: none found.

## Not verifiable

- The fingerprint changes: the worker's fingerprint report could not be made, so the kinds the pull request's record gives (for this roadmap, 44 sections as editorial) were not checked; C01 concerns only the totals the description states.
- Page numbers of [ECD]: the README cites arXiv v4; the text read in the earlier rounds is v3. Not checked again; nothing changed.
- The venues of [BS], [SW] and [dJ] were not opened at their publishers this round; the scope line is written again as the previous report has it.
- The description is quoted to this review up to a cut; what follows the cut was not read.

## Source issues

- none

## For the human reviewers

- none
