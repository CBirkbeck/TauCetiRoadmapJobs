# Review of ExtractionOfGaussianFlagsPartII (pull request #9329 at 52c3d51)
**Verdict:** accepted

**Summary.** Possibly out of scope: the fourth headline, 4.27 with `MidpointPseudometric` (the only Lean theorem), is the roadmap's own; no refereed source or formal development states it. Accepted: no finding, no small correction and no format note. This round read the pull request's title and description against the head, the folder being unchanged since the last review: every sentence of the description's prose and of its summary block agrees with the README and the Lean file, and the one small correction of the previous review (the count of suppliers with no pull request) is repaired. The human reviewers decide the scope of 4.27 and whether the pull request may wait on five suppliers that exist only as board texts.

## Previous findings

- (the previous report, at this same head, has no finding R01, R02, …; its one small correction follows)
- C01 — repaired: "ExtractionOfGaussianFlags and GlobalAndLocalRegisters are open pull requests that add those roadmaps and merge before this one … The other five suppliers, HyperfiniteLengthCategories and its Parts II, III, IV and VI, are neither on main nor in an open pull request".

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 4.27 (headline; the description's "(1 + 4n)·r" and "needs only the midpoint and triangle inequalities") | n = 1, t = 0; general t < n; common seed on ℝ, S = I = {1, …, 10} | route bound (4t + 3)r: 3r ≤ 5r at n = 1; t ≤ n − 1 gives 4n − 1 ≤ 4n + 1, with r ≥ 0 forced; common seed 10 > 5 | description agrees with README 4.27 and the elaborated theorem | none |
| description, dependencies paragraph | the six suppliers against main and the open pull requests | ExtractionOfGaussianFlags: #9330 (open, new roadmap); GlobalAndLocalRegisters: #9167 (open); HyperfiniteLengthCategories and Parts II, III, IV, VI: 0 on main, 0 open; 2 + 5 = 6 named + 1 | true at this head | none |
| description, summary block | each clause against the README Summary, 3.11, 4.15, 5.26, 4.27 and the Downstream consumers | three properties (Writes, Gossip, Carries) and factor Q_0 as in 5.26(c); PartIV first half, PartVI second; PartIII uses Gossip (4.15(c)) and 1.2(d) | agrees; end goal and chain named first in "Why Tau Ceti wants it" | none |

The rows for the statements of the folder stand as in the previous review, of `52c3d51`: no statement changed.

- Pull request text: title and 6 prose paragraphs of the description and the 3 paragraphs of its summary block read against the head, sentence by sentence; 0 contradicted, 0 changes left unstated (the pull request adds one new roadmap folder of three files, 872 lines, 2 Lean declarations, nothing outside the folder; the description says so).
- Cross-roadmap citations re-resolved: ExtractionOfGaussianFlags at its present open head 33b19a5 (one README line changed since 3e066a8) still has §2.3(a)–(d), §2.4, §2.5(a)–(b), §2.7(c)–(f) and the constants and facts (C2), (C4) of its Conventions; GlobalAndLocalRegisters §4.11 at e7d3cee; ExtractionOfGaussianFlagsPartIV cites §§3.11(b), 4.15(c)–(d) and 5.26(c) here, all present. No changed section cites another roadmap, so this round owes no table of supplier citations; the table of the previous review stands.
- Library: `MidpointPseudometric` occurs in neither pinned library (Mathlib, Tau Ceti) and in no other roadmap, on main or open.
- Automatic checks: every check passed at this head. The dependency check prints `depcheck: 163 roadmaps, 876 edges, 0 problem(s)`, with no UPWARD, CYCLE or moved line; the section check prints `sections: 0 finding(s) against 2959c83e5c5b`, reading GlobalAndLocalRegisters at its open head; no supplier gap; no change outside the folder; `core = true` with topic math.CO.
- Elaboration: `lake env lean` on `Suggested.lean` gives one warning (`sorry`, line 92) and no error; the two elaborated types agree with README 4.27 binder for binder.
- Filed text: no passage changed since the previous review, which compared 26 sections (board issue 42164); departures: none.
- Fingerprints: no unit of the folder changes fingerprint (a new roadmap).

Overlap check: read ExtractionOfGaussianFlags, ExtractionOfGaussianFlagsPartIV and GlobalAndLocalRegisters again at their present heads, SamplingFromExpandingNetsPartII and SamplingFromExpandingNets as in the previous review (the list of open roadmaps by vocabulary; the other two lists are empty); nothing shared. ExtractionOfGaussianFlags owns bands, arrows, stacks, equipment and the statements of Writes and Carries and names this roadmap as the place of their proofs; ExtractionOfGaussianFlagsPartIV cites Gossip here and does not define it; GlobalAndLocalRegisters owns depth completeness.

Source independence: changed passages only: none changed, so no passage was compared in this round; the previous review's result stands (31 passages compared with 2 sources, none shared; largest share OAI26lib, 54 of 69 locators; contents compared with the file lists of XTR/DAG and XTR/Transport: independent).

Research link: Layers 3–5 prove the three properties (exact prefix sums, midpoint iteration, carrying of flags) from which the collection derives the first half of its extraction theorem for Gaussian flags (OpenAI 2026, OAI26TSF Theorem 13.5, p. 350), used there toward finiteness of Tate–Shafarevich groups; rests on the README Summary and on OAI26TSF §13, which I read.

Scope: POSSIBLY OUT OF SCOPE — field: mathematics (lattice and order theory in hyperfinite length categories). Headlines 3.11, 4.15(c)–(d) and 5.26(c) are declarations of the OpenAI collection (openai/math at 25d68c0: Equipped.writes, Vertical.gossip, Equipped.carries; OAI26TSF an unrefereed preprint), covered by maintainers' decision 1. The fourth headline, 4.27 with `MidpointPseudometric`, is the roadmap's own ("written here"): neither development states it and I found no refereed source, so published and personal mathematics fail there, and no decision covers it. No cited author matches the pull request's author.

## Not verifiable

- HyperfiniteLengthCategories and its Parts II, III, IV and VI have no content pull request; their sections were read as board designs in the previous review and were not reopened in this round.
- The description's sentence that VerticalFluxReductionPartIII uses the extraction theorem repeats the README's Summary; no README of that Part is on main or in an open pull request to compare it with.

## Source issues

- none

## For the human reviewers

- **Scope.** 4.27 and `MidpointPseudometric.exists_seeds_consensus` (README lines 404–424; the only theorem of `Suggested.lean`) are the roadmap's own, by the status line "written here"; no refereed source or formal development states them; decision 1 covers the other three headlines.
- **Merge order.** HyperfiniteLengthCategories and its Parts II, III, IV and VI, suppliers of every layer, exist only as board designs. This pull request cannot merge before they and #9330 reach main; the description's generated depends-on block still reads "ExtractionOfGaussianFlags (no pull request yet)".
