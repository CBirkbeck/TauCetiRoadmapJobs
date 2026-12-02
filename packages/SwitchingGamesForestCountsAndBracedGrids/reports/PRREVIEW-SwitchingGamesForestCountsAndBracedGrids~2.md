# Review of SwitchingGamesForestCountsAndBracedGrids (pull request #3461 at d4e2fbc)

**Verdict:** accepted

**Summary.** Accepted. The one finding of the previous review is repaired: the partition form of the Nash-Williams–Tutte theorem in 3.1 and in the Scope section is now restricted to a nonempty vertex set, and it agrees with the Checks of 3.1. Both format notes were taken up, and the repair introduced nothing wrong; one format note (two lines left over the wrap width) remains, not blocking. Edmonds' 1965 paper is still unread, which with three scope facts and a licence fact is left to the human reviewers.

## N01 — Two lines the repair lengthened are no longer wrapped

README lines 384 (112 characters) and 529 (122 characters) now run past the 100-character wrap the rest of the file keeps; rewrapping the two paragraphs would restore it.

## Previous findings

- R01 — repaired: 3.1 now reads "For nonempty `V`, by the Nash-Williams–Tutte theorem the condition says that for every partition of `V` into `q` parts …"; Scope reads "a graph on a nonempty vertex set has `k` edge-disjoint spanning trees if and only if …".
- N01 — repaired: 3.2 now cites "Bérczi-Kovács and Frank, Theorem 7.2 (A), p. 16".
- N02 — repaired: the section comment of `Suggested.lean` reads "Layer 1: one edge more than `k` forests", the README heading.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 3.1 partition sentence, as changed ("For nonempty `V` …") | one vertex; two vertices, one edge; disconnected; `K₄`; `C₅`; empty `V` | one vertex: `q=1`, `0 ≥ 0`, trees exist. One edge: `q=2`, `1 < 2`, none. `K₄`: cuts `3 ≥ 2`, `5 ≥ 4`, `6 ≥ 6`, trees exist. `C₅`: `q=5`, `5 < 8`, none. Empty `V` now excluded | holds | none |
| 3.1 "Cut wins exactly when some partition has fewer", under the same prefix | same instances against the Checks of 3.1 | one vertex: no partition fewer, Short wins. One edge: fewer, Cut wins. Empty `V` (Cut wins, no partition fewer) is outside the sentence | agrees with the Checks | none |
| Scope: tree-packing parenthesis, as changed | `k = 0`, `1`, `2` on one vertex, one edge, disconnected graph, `K₄` | `k=0`: both true. `k=1`: connected ⇔ every partition has `≥ q−1` crossing edges (disconnected: `0 < q−1`). `k=2`: as the first row | holds | none |
| 3.1 `shortWins_connected_iff` (cited by the changed text; statement unchanged) | empty `V`, one vertex | empty: false/false; one vertex: true/true | holds | none |
| 3.2 locator, as changed | Bérczi-Kovács and Frank, Theorem 7.2 (A) | part (A) at BercziKovacsFrank lines 715–717, p. 16; only (B) on p. 17 | locator right | none |

The rows for the untouched statements stand as in the previous review, of `8d40f79`.

- The change: 8 lines (4 insertions, 4 deletions) in two files; no Lean statement, no layer, no supplier and no locator other than that of 3.2 changed; nothing outside the roadmap folder.
- Source locators checked against the text: 1 changed (Theorem 7.2 (A), p. 16), against the lines the previous review recorded.
- Seeded sample: of the eight sampled targets only 3.1 and 3.2 fall in the changed passages; both checked above.
- Dependency check: `depcheck: 35 roadmaps, 260 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates with seven `sorry` warnings and nothing else; the only change in it is a section comment, so the 14 elaborated signatures are unchanged.
- The automatic checks all passed on this head.
- The pull request's title and description were read against this head: nothing in them is contradicted by the change, and the change (two qualifying phrases, a page number, a comment title) needs no statement there.

Overlap check: read MatroidOptimization, TuttePolynomialAndArrangements, MatchingTheory, InfiniteGamesAndDeterminacy, OmegaAutomataAndParityGames, WeisfeilerLemanAndFractionalIsomorphism; nothing shared (MatroidOptimization owns union, packing and covering and TuttePolynomialAndArrangements the cycle matroid, both cited and not restated; InfiniteGamesAndDeterminacy excludes finite games). The list of closest roadmaps is the same as at the previous review, and no open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only; 3 passages compared with 1 source (BercziKovacsFrank), none shared; largest share Edmonds 1965, 6 of 13 locators, text and contents not readable; no layer added, removed or reordered, so the arrangement was not compared again (previous result: independent of BercziKovacsFrank).

Research link: Layers 2–3 state Lehman's 1964 solution of Shannon's game in Edmonds' 1965 matroid form; Layer 1 is the `(k, 1)`-forest-sparse count that Bérczi-Kovács and Frank (2026) tie to Laman's 1970 theorem; Layer 4 is Bolker–Crapo 1977 as in Power 2020. Rests on the README and both sources read.

## Not verifiable

- Edmonds, *Lehman's switching game and a theorem of Tutte and Nash-Williams* (1965): Theorems 1–5, §2.3 and their pages, cited in 2.1, 2.2, 3.2 and Scope. The journal's own archive is on a host the sources service does not classify; the text was not read. The statements of 2.1 and 2.2 were checked by computation in the previous review.
- The Prior formalization paragraph (LeanPool, atlas-lean, `math-proof/lemma`, cslib-frontier: files, declaration names, commits, licence): the external repositories were not opened.

## Source issues

- none

## For the human reviewers

- **Not tested.** Edmonds 1965 has the largest share of the locators (6 of 13) and was not read: wording and arrangement of Layer 2 were not compared with it. The host is the journal's own archive at NIST.
- **Scope.** The Nash-Williams–Tutte tree-packing and covering theorems have no owner in Tau Ceti: this roadmap, MatroidOptimization and GraphConnectivityAndFlows each exclude them, and README lines 529–534 point to an external Lean library instead.
- **Scope.** The statement of 1.1 is located in a 2025–26 arXiv survey (a definition and equation (1.5), there for `0 ≤ l < k`); the README proves it by its own route. Layer 4 (braced grids) uses no other layer.
- **Licence.** README lines 543–558 name four external Lean repositories with commits. Whether any declaration of `Suggested.lean` is adapted from them was not checked; the README says none of its statements is among theirs.
