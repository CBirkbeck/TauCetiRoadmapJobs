# Review of WellQuasiOrdersAndKruskal (pull request #7134 at 4279a1f)

**Verdict:** accepted

**Summary.** An incremental re-review of one changed line since `78f175a`. Accepted: no finding. The only change to the folder since the previous review is the line `core = true` in `metadata.toml`, which arrived with the merge of `main` and is the same line `main` has; against `main` the pull request still changes only the "Not treated here" list of "Scope and ownership", as reviewed before. There are two small corrections, both carried from the previous review, both about text this pull request does not touch and neither blocking, and no format note; the two cited sources remain unreadable through an accepted channel, which is left to the human reviewers as before.

## C01 — Untouched text: `README.md`, Checks of 3.2: the relation on infinitely many variables is not a strict order as written

The Check is meant to show that Theorem 3.2 fails without `Finite α`, so its relation has to satisfy the theorem's other hypotheses, among them `IsStrictOrder`. "placing `var (k + 1)` below `var k`" (line 265) read literally is the set of pairs `(var (k+1), var k)`: it contains `(var 2, var 1)` and `(var 1, var 0)` but not `(var 2, var 0)`, so it is not transitive. The same holds for the constants `c k` in the next sentence. Placing `var j` below `var k` for all `j > k` (and `c j` below `c k`) is a strict order with the same infinite descent; the Check of 3.4 already words it so. For a separate pull request.

## C02 — Untouched text: `README.md`, 1.1 and 1.2: the pinned Tau Ceti has these two definitions and the items do not name them

A reader cannot tell from the README that the first layer's two definitions exist in the library at the pin. `TauCeti.PlaneTree` (`TauCeti/Combinatorics/Tree/Plane/Basic.lean`) is the inductive type of 1.1 with the same single constructor, and `TauCeti.PlaneTree.Embeds` (`TauCeti/Combinatorics/Tree/HomeomorphicEmbedding.lean`) has the two rules of 1.2, the second through `List.SublistForall₂`, exactly as stated. A line `` *In Tau Ceti:* `TauCeti.PlaneTree` `` after the statement of 1.1, and one naming `TauCeti.PlaneTree.Embeds` after 1.2, would record it; the statements stay. Kruskal's theorem itself (2.1) is not in the library at the pin. For a separate pull request.

## Previous findings

- none — the previous report (of `78f175a`) had no finding. Its small corrections: C01 not repaired, line 265 still reads "placing `var (k + 1)` below `var k`" (carried as C01); C02 not repaired, the README has no `*In Tau Ceti:*` line (carried as C02). Both are in untouched text.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Changed line: `core = true` in `metadata.toml` | the file at this head beside `main`'s; the roadmap's subject against the core areas | head: `topic = "math.CO"`, `core = true`; `main`: the same 2 lines; diff of the folder's `metadata.toml` against `main`: 0 lines; subject is combinatorics and logic | true, and no change of this pull request | none |
| 2.1 Kruskal's tree theorem (headline of the roadmap the key classifies) | `α` empty; `α = ℕ` with `r` equality, on leaves `node k []` | empty: no trees, both sides hold vacuously; equality: `child` needs `t ∈ []`, impossible, `node` gives `r j k`, so leaves `0, 1, 2, …` are an antichain: both sides false | iff consistent on both instances | none |
| 3.2 Check, infinitely many variables (C01) | `{(var (k+1), var k)}`; `{(var j, var k) : j > k}` | first: (2,1), (1,0) present, (2,0) absent, not transitive; second: irreflexive, transitive, descent `var 0, var 1, …` | Check worded with a relation that is no strict order | C01 |
| 1.1, 1.2 against the pinned Tau Ceti (C02) | constructors of `TauCeti.PlaneTree.Embeds` beside the roadmap's | 2 rules each side: `t ∈ ts` with `Embeds r s t`; `r a b` with `List.SublistForall₂ (Embeds r) ss ts` | same object; 2.1 absent at the pin | C02 |

The rows of the previous review for untouched statements stand as in the previous review, of `78f175a`.

- Change since `78f175a` in the folder: 1 file, 1 insertion, 0 deletions (`metadata.toml`). `README.md` and `Suggested.lean`: 0 lines changed. Against `main` the folder's diff is the one hunk of the README reviewed before (2 insertions, 4 deletions).
- Source locators checked against the text: 0; the change adds or alters none and no sampled target lies in a changed passage.
- Library declarations opened at the pin: 2 (`TauCeti.PlaneTree`, `TauCeti.PlaneTree.Embeds`, files as in C02); `wellQuasiOrdered_embeds_iff` occurs nowhere in the pinned libraries and is declared in this roadmap's `Suggested.lean` (line 56), as the README's 2.1 says.
- Cross-roadmap citations in the changed passage: 0. No table of supplier citations is due: no changed section cites another roadmap.
- Dependency check: `depcheck: 55 roadmaps, 186 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 2c403a8d8899 (CYCLE, UNRESOLVED and HELD block)`.
- Automatic checks: all passed at this head. Elaboration of `Suggested.lean`: eight `declaration uses sorry` warnings, nothing else. No unit of this folder changes fingerprint, so the pull request's record file has no entry to read for it.
- Pull-request text against the head: the row for this roadmap ("the parenthesis naming SimplyTypedLambdaCalculus is removed from 'Not treated here'") is what the diff against `main` does; "No Lean file changes" holds. Outside this folder the pull request changes its nine other roadmaps and its fingerprint-change record, nothing else.
- No other open pull request changes this roadmap.

Overlap check: read MarkovBranchingTrees (the only roadmap on the three closest-roadmap lists), and BienaymeGaltonWatsonTrees and RungeKuttaOrderTheoryAndBSeries, which cite this roadmap; nothing shared. Labelled plane trees with homeomorphic embedding stay owned here, and the change touches no id those roadmaps cite.

Source independence: changed passages only: 1 passage compared with 0 sources, since the changed line is a metadata key with no prose and no locator, and neither source text could be read; largest share Gallier (1991), 20 of 33 locators; contents not compared (no layer added, removed or reordered).

Research link: The headline targets are Kruskal's tree theorem (Kruskal 1960; proof of Nash-Williams 1963), Dershowitz's termination theorems for simplification orders (Dershowitz 1982, 1987) and the recursive and lexicographic path orders (Dershowitz 1982; Kamin and Lévy 1980), surveyed by Gallier (1991) with proof-theoretic ordinals; rests on the README's references.

Scope: mainstream mathematics — the change adds no section, target or source. Headline targets are carried by Gallier, Annals of Pure and Applied Logic 53 (1991), 199–260, and Dershowitz, Journal of Symbolic Computation 3 (1987), both Elsevier, venues verified from Crossref's records; neither author is the pull request's author; the pinned Tau Ceti already has the plane trees and their embedding.

## Not verifiable

- The 33 locators into Gallier (1991) and Dershowitz (1987), including those of all twelve sampled targets: both texts are recorded as uncertified (journal copies paywalled, the authors' copies not accepted as author pages). None lies in a changed passage.
- The comparison of wording and arrangement with the two sources, for the same reason.

## Source issues

- none

## For the human reviewers

- **Not tested.** Gallier (1991) carries 20 of the README's 33 locators; neither its text nor its table of contents could be read, so wording and arrangement were not compared with it or with Dershowitz (1987). The change adds no locator.
- **Licence.** The References section cites both sources from copies on the authors' university pages, which the sources service did not classify as author pages (untouched text).
