# Review of AdicCoefficientsAndComparisons (pull request #4629 at ff00df2)

**Verdict:** accepted

**Summary.** An incremental re-review of the one line changed in the folder since `7bbc75a`: `metadata.toml` gains `core = true`, which arrives with the merge of `main` and is right for an algebraic-geometry roadmap. Accepted: no finding and no small correction; `README.md` and `Suggested.lean` are unchanged, and the title and description still agree with this head. Three format notes carried from the previous review remain, none blocking. Nothing is left for a human to decide.

## N01 — L3.5 (line 1505) still names only `L2/scheme-support-extension` as the home of `Rf_!` "for adic coefficients"

The adic `Rf_!` is `SchemeSupport.extendAdic` of L2.11, which the section's *Needs:* line cites. The sentence would read "with `Rf_!` the direct image with proper support of `L2/scheme-support-extension` and, for unbounded and adic coefficients, its extension of `L2/coefficient-and-unbounded-extension`".

## N02 — L2.7's *Target names:* line (line 1161) still lists `cartierBoundary_strictRefinement`

`Suggested.lean` no longer declares it, so the name points at nothing; the line would keep `cartierBoundary_initial` alone, the *In Tau Ceti:* line above it naming the library's declaration.

## N03 — Untouched text: Layer L6's *Needs:* lines and one sentence of L2.11 keep the older citation forms

Layer L6 keeps slug and slash-list citations (`DiamondsAndVStacks:D6/etale-site-comparison`, `§§F.0.1/0.8/F.2.1/F.3`, lines 1807 and 1873), and line 1317 keeps `§§E1.4/E3.2/E4`. Each names its section unambiguously; the form the other layers use would be easier to search.

## Previous findings

The previous review (of `7bbc75a`) had no finding and no small correction. Its remarks, at this head:

- N01 — not repaired: line 1505, "with `Rf_!` the direct image with proper support of `L2/scheme-support-extension`". Written again as N01.
- N02 — not repaired: line 1161 still lists `cartierBoundary_strictRefinement`. Written again as N02.
- N03 — not repaired (untouched text). Written again as N03.

## Verified sound

**Adversarial table.** The diff changes no statement; the rows are for the classification the changed line makes and for the statement of `Suggested.lean` that the folder's unchanged headline rests on.

| Statement | Instances tried | Values computed | Result |
| --- | --- | --- | --- |
| `metadata.toml`: `topic = "math.AG"`, `core = true` | The repository README's rule on core areas; the file on `main` and at the merge base | The roadmap builds adic étale coefficients and scheme-to-v-sheaf comparisons: geometry, a core area. `main` and the merge base both have the same two lines; no `core = false` | Correct; the line is `main`'s, not the pull request's own change |
| `fpStrictCofiltered`, existence clause, with `IsCompactification` (no density) | `Y = ∅`, `X = Spec k`; `f = 𝟙 X` | `Y = ∅`: `C = X`, `j` the empty open immersion (quasi-compact), `q = 𝟙` proper and finitely presented, `j ≫ q = f`. Identity: `C = X`, `j = q = 𝟙`. Both satisfy the clause | True on both; unchanged since the previous review |

The rows for the other statements stand as in the previous review, of `7bbc75a`.

- The folder since `7bbc75a`: 1 line, in `metadata.toml`; `README.md` and `Suggested.lean` identical. No section, target or source added; no changed section, so no table of supplier citations is due. Against the merge base the folder's change is `README.md` and `Suggested.lean` only (159 insertions, 155 deletions), as before.
- The pull request's text against this head: its entry for this roadmap (L0–L5 → 6, 5, 11, 5, 2, 3; `SchemeSupport.adic` in L2.11; L2.10 citing EtaleCohomologyFoundations §0.8; `cartierBoundary_strictRefinement` dropped) describes an unchanged README and Lean file. Recounted: 91 READMEs and 15 `Suggested.lean` files changed against `main`, and 48 sections recorded as strengthened, as the description says. The `core` key is not a change of the pull request and needs no mention.
- Changes outside the folder against `main`: every path under `TauCetiRoadmap/` lies in a folder the pull request owns; the only other path is the pull request's fingerprint-change record.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AdicCoefficientsAndComparisons/Suggested.lean` gives two `declaration uses sorry` warnings (lines 51 and 76) and nothing else.
- Automatic checks: the worker's run at this head passed every check (one note on the bare `import Mathlib`, not a remark). Dependency check, run again: `depcheck: 108 roadmaps, 495 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. Section check, run again: `sections: 0 finding(s)` against the merge base.
- Source locators: none in changed passages; the seeded sample (§§2.1–2.9) lies in untouched text that the earlier reviews read.
- Filed text: none found.

Downstream use: not run (incremental re-review; no headline statement changed).

Overlap check: read EtaleCohomologyFoundations, DiamondSixOperations and ClassicalAdicEtaleCohomology (as in the previous reviews; nothing in the README changed). Shared object: `Rf_!` for separated finite-type maps of qcqs schemes; owner EtaleCohomologyFoundations §0.8, which L2.10 cites; L2.11 owns the left-completed and regular-adic extensions. No other open pull request changes this folder at this head. The ids this pull request and others both add to ReductiveGroups (§3A.8) and SchemeAndStackFoundations (§§0.32–0.34) are not cited by this roadmap; the second to merge renumbers its addition and its citations.

Source independence: changed passages only; the one changed line is metadata, so 0 passages compared with 0 sources. Largest share [ECD], 42 of 81 bracketed locators, as counted before. Arrangement not compared: no layer is added, removed or reordered.

Research link: Layers L0–L4 and L6 plan Scholze's adic coefficients and his comparison of schemes with v-sheaves (Scholze 2017, [ECD] §§26–27, Propositions 27.1–27.7); L2's compactification refinements are those the README attributes to Zavyalov (2025) and Boxer–Pilloni (2026). Rests on the README's summary and references and on [ECD] read at §27.

Scope: mainstream mathematics — arithmetic geometry. Headlines: Scholze, Étale cohomology of diamonds (arXiv:1709.07343v4, whose arXiv page says "to appear in Astérisque", read this round), with Bhatt–Scholze, Astérisque 369 (2015), Scholze–Weinstein, Annals of Mathematics Studies (2020) and de Jong, Publ. Math. IHÉS 83 (1996), venues as the README gives them. No source is the pull request author's.

## Filed text

Filed text: none found.

## Not verifiable

- The fingerprint changes: the worker's fingerprint report could not be made, so the kinds the pull request's record gives (for this roadmap, 44 sections as editorial) were not checked.
- Page numbers of [ECD]: the README cites arXiv v4; the text read in the earlier rounds is v3. Not checked again; nothing changed.
- The venues of [BS], [SW] and [dJ] were not opened at their publishers this round; the scope line is written again as the previous report has it.

## Source issues

- none

## For the human reviewers

- none
