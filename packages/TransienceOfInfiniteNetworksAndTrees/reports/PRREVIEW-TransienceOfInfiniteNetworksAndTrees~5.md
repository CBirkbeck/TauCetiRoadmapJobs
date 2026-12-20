# Review of TransienceOfInfiniteNetworksAndTrees (pull request #6616 at 4a05177)

**Verdict:** accepted

**Summary.** Accepted: the one line changed since b95924e adds `core = true` to `metadata.toml`, which is right for a roadmap whose targets are theorems of probability (transience and recurrence of random walks on infinite networks and trees). The README and `Suggested.lean` are unchanged. No finding, no small correction and no format note; two points are left to the human reviewers, as before.

## Previous findings

- none to account for: the previous report, of b95924e, raised no finding, small correction or format note.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §§3.2, 3.3 (Lyons's theorem; the statements the core key classifies as probability), transient for `0 < λ < br T`, recurrent for `λ > br T` | binary tree, `br T = 2`, with `λ = 1` and `λ = 3`; the ray, `br T = 1`, with `λ = 1/2` | binary tree: level `n` has `2^n` edges of resistance `λ^n`, so `R(root ↔ ∞) = Σ_{n≥1} (λ/2)^n`: `1` at `λ = 1` (transient), `∞` at `λ = 3` (recurrent); ray: `Σ (1/2)^n = 1 < ∞`, transient | agrees with both statements on each side of `br T` | none |
| `metadata.toml`, `core = true` | the areas of the repository README's "Filing a roadmap" | topic `math.PR`; headline targets are Nash-Williams, T. Lyons's criterion and R. Lyons's theorem: probability, a core area; none of the excluded areas (no lattice model of statistical mechanics, no queueing) | key correct; written `core = true`, never `core = false` | none |

The diff changes no statement and no line of the README or of `Suggested.lean`; the rows for the untouched statements stand as in the previous review, of `b95924e`.

No changed section cites another roadmap, so the table of supplier citations has no row.

Overlap check: read BranchingNumberAndTreePercolation, ElectricalNetworksAndRandomWalks, PercolationOnGaltonWatsonTrees; nothing shared (the change moves no ownership).

Dependency check output: `depcheck: 53 roadmaps, 179 edges, 0 problem(s)` (no UPWARD, no CYCLE). Section check output: `sections: 0 finding(s)` (no CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED).

- Source locators checked against the text: 0 new; the diff adds and changes no locator.
- Library declarations opened: 0 new; no cited declaration changed.
- Cross-roadmap citations resolved: 0 new; the folders of the two suppliers differ from `b95924e` only by the same one-line key in their own `metadata.toml`, which comes from the merge of main.
- Elaboration: `Suggested.lean` elaborates at this head; the only warnings are the nine `sorry` declarations; the file is unchanged since `b95924e`.
- Automatic checks: all passed on this head; against the merge base with main the pull request changes nothing outside the roadmap's folder (the other files that differ from `b95924e` come from the merge of main).
- Pull request text read against the head: no sentence contradicted; it names the topic `math.PR` and describes no metadata beyond it, so the added key leaves nothing in it wrong.

Source independence: changed passages only: 0 passages of prose changed (the diff is one key of `metadata.toml`), compared with 0 sources, none shared; largest share LyonsPeres, all of the locators; the diff adds, removes and reorders no layer, so the arrangement stands as compared before: independent.

Research link: Layers 1–2 are the electrical criteria for transience of Nash-Williams (1959) and T. Lyons (1983), Layer 3 is R. Lyons's (1990) theorem that the branching number is critical for the biased walk, as presented in Lyons–Peres (2016), §§2.2, 2.5, 3.2; rests on the README's references and on the Lyons–Peres text read.

Scope: mainstream mathematics — probability; headline targets are (2.14), Theorem 2.11, Proposition 2.12 and Theorem 3.5 of Lyons–Peres, Cambridge University Press 2016 (copyright page read), from Nash-Williams, Proc. Cambridge Philos. Soc. 55 (1959), T. Lyons, Ann. Probab. 11 (1983), R. Lyons, Ann. Probab. 18 (1990) (venues read in the book's bibliography); no cited author is the pull request's author; one rung above the pinned finite networks.

## Not verifiable

- The "Prior formalization" survey: the outside repositories were not opened in this review.
- R. Lyons (1990), T. Lyons (1983), Nash-Williams (1959): cited only as origins through Lyons–Peres; not read (no locator depends on them).

## Source issues

- none

## For the human reviewers

- Licence: the README credits the first formalization of Thomson's bound of §1.5 to google-deepmind/formal-papers (PaperLib) and says its own definitions differ; the Lean was not compared with that repository here (`TauCetiRoadmap/TransienceOfInfiniteNetworksAndTrees/README.md`, "Prior formalization").
- Scope: every locator is to one book (Lyons–Peres, authors' corrected version on an author's page, © Cambridge University Press); the three original papers are cited without being read.
