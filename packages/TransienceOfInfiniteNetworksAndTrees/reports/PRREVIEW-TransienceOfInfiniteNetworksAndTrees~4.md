# Review of TransienceOfInfiniteNetworksAndTrees (pull request #6616 at b95924e)

**Verdict:** accepted

**Summary.** Accepted: the six lines changed since 73d313f (README only) correct one supplier contract, which now gives the escape-probability theorem of ElectricalNetworksAndRandomWalks §3.1 its full name, with the `Network` namespace it is declared in; the name, its hypotheses and its statement were checked against that roadmap on main and agree. No finding, no small correction and no format note; two points are left to the human reviewers, as before.

## Previous findings

- none to account for: the previous report, of 73d313f, raised no finding, small correction or format note.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| contract of ElectricalNetworksAndRandomWalks §3.1 (changed name), `P_a(τ_z < τ_a⁺) = 1/(c(a) R(a ↔ z))` | single edge `a — z` of conductance `c`; path `b — a — z`, unit conductances | edge: probability `1`, `c(a)=c`, `R=1/c`, right side `1`; path: probability `1/2`, `c(a)=2`, `R=1`, right side `1/2` | true; supplier's binders are `N.graph.Connected`, `a ≠ z`, `Fintype V`, as the contract says | none |
| the changed name | supplier's `Suggested.lean` on main | `theorem escapeProb_eq` stands inside `namespace Network` inside `namespace TauCetiRoadmap.ElectricalNetworksAndRandomWalks`; old name without `Network` is declared nowhere | new name is the declared one | none |

The diff changes no statement of a target and no line of `Suggested.lean`; the rows for the untouched statements stand as in the previous review, of `73d313f`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Exact supplier contracts (changed entry; used by §2.1, whose `*Needs:*` is unchanged) | ElectricalNetworksAndRandomWalks §3.1 | yes, on main (`### 3.1 Escape probability`, `Network.escapeProb_eq`) | yes: connected finite network, `a ≠ z`; §2.1 applies it to the wired network `G_S^W`, finite and connected | the supplier's folder is identical at this head and on main |

Overlap check: read BranchingNumberAndTreePercolation, ElectricalNetworksAndRandomWalks, PercolationOnGaltonWatsonTrees; nothing shared (the change moves no ownership; the escape probability stays with ElectricalNetworksAndRandomWalks, cited).

Dependency check output: `depcheck: 45 roadmaps, 150 edges, 0 problem(s)` (no UPWARD, no CYCLE).

- Source locators checked against the text: 0 new; the diff adds and changes no locator, and the changed entry cites none.
- Library and roadmap declarations opened: 1 (`TauCetiRoadmap.ElectricalNetworksAndRandomWalks.Network.escapeProb_eq` in `TauCetiRoadmap/ElectricalNetworksAndRandomWalks/Suggested.lean` on main).
- Cross-roadmap citations resolved: 1 row above.
- Elaboration: `Suggested.lean` elaborates at this head; the only warnings are the nine `sorry` declarations; the file is unchanged since `73d313f`.
- Automatic checks: all passed on this head; against the merge base with main the pull request changes nothing outside the roadmap's folder (the other files that differ from `73d313f` come from the merge of main).
- Pull request text read against the head: no sentence contradicted; it names ElectricalNetworksAndRandomWalks §3.1 by section, not by declaration, so the correction leaves nothing in it unstated.

Source independence: changed passages only: 1 passage compared (the reworded contract entry, which differs from the earlier head only in the declaration's name) with 1 source, none shared; largest share LyonsPeres, all of the locators; the diff adds, removes and reorders no layer, so the arrangement stands as compared before: independent.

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
