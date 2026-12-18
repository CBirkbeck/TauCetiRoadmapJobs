# Review of WellQuasiOrdersAndKruskal (pull request #7134 at 78f175a)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 6 changed lines since `5cf9e1b`. Accepted: no finding. The change removes one parenthesis from the "Not treated here" list of "Scope and ownership" (the remark on SimplyTypedLambdaCalculus); it alters no statement, route, citation or Lean declaration, the sentence that remains is true, and `Suggested.lean` still elaborates with `sorry` as its only warning. There are two small corrections, both about untouched text and neither blocking, and no format note; the two cited sources remain unreadable through an accepted channel, which is left to the human reviewers as before.

## C01 — Untouched text: `README.md`, Checks of 3.2: the relation on infinitely many variables is not a strict order as written

The Check is meant to show that Theorem 3.2 fails without `Finite α`, so its relation has to satisfy the theorem's other hypotheses, among them `IsStrictOrder`. "placing `var (k + 1)` below `var k`" (line 265) read literally is the set of pairs `(var (k+1), var k)`: it contains `(var 2, var 1)` and `(var 1, var 0)` but not `(var 2, var 0)`, so it is not transitive. The same holds for the constants `c k` in the next sentence. Placing `var j` below `var k` for all `j > k` (and `c j` below `c k`) is a strict order with the same infinite descent; the Check of 3.4 already words it so. This is the previous review's remark, in text this pull request does not touch; it is for a separate pull request.

## C02 — Untouched text: `README.md`, 1.1 and 1.2: the pinned Tau Ceti has these two definitions and the items do not name them

A reader cannot tell from the README that the first layer's two definitions exist in the library at the pin. `TauCeti.PlaneTree` (`TauCeti/Combinatorics/Tree/Plane/Basic.lean`) is the inductive type of 1.1 with the same single constructor, and `TauCeti.PlaneTree.Embeds` (`TauCeti/Combinatorics/Tree/HomeomorphicEmbedding.lean`) has the two rules of 1.2, the second through `List.SublistForall₂`, exactly as stated. A line `` *In Tau Ceti:* `TauCeti.PlaneTree` `` after the statement of 1.1, and one naming `TauCeti.PlaneTree.Embeds` after 1.2, would record it; the statements stay. Kruskal's theorem itself (2.1) is not in the library at the pin. For a separate pull request.

## Verified sound

Previous review's remarks at this head: C01 (Check of 3.2) not repaired, in untouched text ("placing `var (k + 1)` below `var k`", line 265): carried as C01 above. N01 (the scope section's "SimplyTypedLambdaCalculus, an open roadmap, not on main") repaired: the list now reads "the strong normalisation of the simply typed lambda calculus; every procedure that decides an order or completes a rewrite system."

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Changed sentence: strong normalisation of the simply typed lambda calculus is "not treated here" | search of README and `Suggested.lean` for lambda terms, typing, reducibility | 1 occurrence of "lambda" in the folder's README (this sentence); 0 in `Suggested.lean`; no target, Needs line or supplier mentions it | true | none |
| 2.1 Kruskal's theorem (cited by the scope section the change edits), trees-to-labels direction | leaves `node a []`, `node b []` under both constructors of `Embeds` | first rule needs `t ∈ []`: impossible; second rule gives `r a b` and `SublistForall₂ [] []`: holds; so leaf embeds leaf iff `r a b` | route step holds | none |
| 3.2 Check, finitely many variables (C01) | relation `{(var (k+1), var k)}`; relation `{(var j, var k) : j > k}` | first: (2,1), (1,0) present, (2,0) absent, not transitive; second: irreflexive, transitive, descent `var 0, var 1, …` | Check worded with a non-strict-order | C01 |
| 1.1, 1.2 against the pinned Tau Ceti (C02) | constructors of `TauCeti.PlaneTree`, `TauCeti.PlaneTree.Embeds` beside the roadmap's | 1 constructor `node : α → List _ → _` each side; 2 rules each side, same premises (`t ∈ ts`; `r a b` and `SublistForall₂`) | same objects; 2.1 absent at the pin | C02 |

- Merge base against head, layer by layer: 4 layers on each side, 0 removed, 0 retitled, 0 headings changed; the diff is one hunk at lines 546–553, 2 insertions and 4 deletions.
- Source locators checked against the text: 0; the change adds or alters none, and no sampled target lies in the changed passage.
- Library declarations opened at the pin: 2 (`TauCeti.PlaneTree`, `TauCeti.PlaneTree.Embeds`, files as in C02); `wellQuasiOrdered_embeds_iff` occurs nowhere in the pinned Tau Ceti and is declared in this roadmap's `Suggested.lean`, as the README says.
- Cross-roadmap citations in the changed passage: 0 after the change (the one removed named a roadmap that is neither on main nor among the open pull requests' folders). No table of supplier citations is due: the changed section cites no other roadmap.
- Dependency check: `depcheck: 44 roadmaps, 150 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed at this head. Elaboration of `Suggested.lean`: eight `declaration uses sorry` warnings, nothing else.
- Pull-request text against the head: the row for this roadmap ("the parenthesis naming SimplyTypedLambdaCalculus is removed from 'Not treated here'") is what the diff does; "no Lean file changes" holds for this folder. The other changed folders are the pull request's own nine roadmaps; nothing else changes outside the folder.
- The other open pull request that changes this roadmap (the one marking core roadmaps) merges cleanly with this head.

Overlap check: read MarkovBranchingTrees (the only roadmap on the three closest-roadmap lists), and BienaymeGaltonWatsonTrees and RungeKuttaOrderTheoryAndBSeries, which cite this roadmap's 1.1; nothing shared. Labelled plane trees with homeomorphic embedding stay owned here, and the change touches no id those roadmaps cite.

Source independence: changed passages only: 1 passage compared with 0 sources, since neither source text could be read and the changed passage is a list of excluded topics with no source locator; largest share Gallier (1991), 20 of 33 locators; contents not compared (no layer added, removed or reordered).

Research link: The headline targets are Kruskal's tree theorem (Kruskal 1960; proof of Nash-Williams 1963), Dershowitz's termination theorems for simplification orders (Dershowitz 1982, 1987) and the recursive and lexicographic path orders (Dershowitz 1982; Kamin and Lévy 1980), surveyed by Gallier (1991) with proof-theoretic ordinals; rests on the README's references.

Scope: mainstream mathematics — the change adds no section, target or source. Headline targets are carried by Gallier, Annals of Pure and Applied Logic 53 (1991), 199–260, and Dershowitz, Journal of Symbolic Computation 3 (1987), both Elsevier, venues verified from Crossref's records; neither author is the pull request's author; the pinned Tau Ceti already has the plane trees and their embedding.

## Not verifiable

- The 33 locators into Gallier (1991) and Dershowitz (1987), including those of all twelve sampled targets: both texts are recorded as uncertified (journal copies paywalled, the authors' copies not accepted as author pages). None lies in the changed passage.
- The comparison of wording and arrangement with the two sources, for the same reason.

## Source issues

- none

## For the human reviewers

- **Not tested.** Gallier (1991) carries 20 of the README's 33 locators; neither its text nor its table of contents could be read, so wording and arrangement were not compared with it or with Dershowitz (1987). The change adds no locator.
- **Licence.** The References section cites both sources from copies on the authors' university pages, which the sources service did not classify as author pages (untouched text).
