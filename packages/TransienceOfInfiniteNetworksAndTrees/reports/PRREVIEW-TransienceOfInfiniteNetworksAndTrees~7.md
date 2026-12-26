# Review of TransienceOfInfiniteNetworksAndTrees (pull request #9245 at 71235ae)

**Verdict:** accepted

**Summary.** An incremental re-review of the 3 lines changed since `4dfbc6a`: accepted. The one change is the docstring of `IsLocallyFiniteNetwork.summable` in `Suggested.lean`, which now says that the statement is a sanity check of the hypothesis of Layers 1 and 2 and not a target; that repairs the small correction of the previous review, and the docstring agrees with §1.1 of the README. No finding, no small correction and no format note. Three points are left to the human reviewers, as before.

## Previous findings

- C01 — repaired: the docstring reads "1.1, sanity check of the hypothesis of Layers 1 and 2 (not a target): a locally finite network has finite weights"; the statement and its proof are unchanged.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| `IsLocallyFiniteNetwork.summable` (docstring changed) | support of `c(x, ·)` equal to `{y₁, y₂}`; the star of §1.4 with `c(a, k) = 2^(−k)` | finite support: `∑' y, c(x, y) = c(x, y₁) + c(x, y₂)`, summable; star: support infinite, sum `1`, so summable but not locally finite | one direction only, as stated; the converse is not claimed | none |
| hypothesis `hN : ∀ x, Summable (N.cond x)` that the docstring refers to | the seven targets of Layers 1 and 2 | carried by all seven (`tendsto_wiredResistance`, `inv_resistanceToInfty`, `tsum_inv_le_resistanceToInfty`, `resistanceToInfty_le_flowEnergyToInfty`, `exists_currentToInfty`, `tsum_pow_walk_apply_singleton`, `exists_flowEnergyToInfty_lt_top`); the lemma's conclusion at each `x` is exactly `hN x` | "the hypothesis of Layers 1 and 2" is accurate | none |

The rows for the statements the change does not touch stand as in the previous review, of `4dfbc6a`.

No changed section cites another roadmap; the table of supplier citations of the previous review (§2.1 and §3.2, both resolved on main) stands.

Overlap check: read BranchingNumberAndTreePercolation, ElectricalNetworksAndRandomWalks, PercolationOnGaltonWatsonTrees, CoverTimeBoundsByEffectiveResistance; nothing shared (as in the previous review; the change adds no object; the other open pull request that touches this folder merges cleanly with this head).

Dependency check output: `depcheck: 169 roadmaps, 951 edges, 0 problem(s)` (no UPWARD, no CYCLE). Section check output: `sections: 0 finding(s) against 6aa40bfc4cd5 (CYCLE, UNRESOLVED and HELD block)`.

Filed text: none found.

- Source locators checked against the text: none in the changed passage (it cites no source); the 14 of the previous review stand.
- Library declarations opened at the pin: 1, `summable_of_hasFiniteSupport`, the additive form of `multipliable_of_hasFiniteMulSupport` in `Mathlib/Topology/Algebra/InfiniteSum/Basic.lean`, the file the README names.
- README against the Lean: §1.1 says the section has no target and that the lemma is "proved in `Suggested.lean`"; the new docstring says the same.
- Fingerprint changes: 17 units, 13 strengthened and 4 editorial, no problem with the record; the docstring change alters none of the classifications read in the previous review.
- Elaboration: `Suggested.lean` elaborates; the only warnings are the nine `sorry` declarations, the same nine as before.
- Automatic checks: all passed on this head; nothing changes outside the folder except the pull request's own fingerprint record.
- Pull request text read against the head: no sentence contradicted; "one lemma, that they have finite weights, gives them" still describes the lemma; `metadata.toml` has `core = true`.

Source independence: changed passages only: 1 passage compared (the new docstring, two lines of the roadmap's own commentary, citing no source), none shared; largest share LyonsPeres, all of the locators; the diff adds, removes and reorders no layer, so the arrangement was not compared again.

Research link: Layers 1–2 are the electrical criteria for transience of Nash-Williams (1959) and T. Lyons (1983), now in the generality of Lyons–Peres (2016), (2.6) and Exercise 2.82; Layer 3 is R. Lyons's (1990) theorem on the branching number; rests on the README's references and on the Lyons–Peres text read.

Scope: mainstream mathematics — probability; headline targets are (2.14) with Exercise 2.82, Theorem 2.11, Proposition 2.12 and Theorem 3.5 of Lyons–Peres, Cambridge University Press 2016 (series page and text read in the authors' corrected version); the change adds no section, target or source; no cited author is the pull request's author.

## Not verifiable

- The description's account of the Tau Ceti main branch (definitions with `finsum`, §§1.2–1.4 proved for locally finite networks): the pinned Tau Ceti has no declaration of the resistance to infinity, so it could not be checked at the pin.
- The "Prior formalization" survey: the outside repositories were not opened.
- R. Lyons (1990), T. Lyons (1983), Nash-Williams (1959): cited only as origins through Lyons–Peres; not read.

## Source issues

- none

## For the human reviewers

- Record: the folder's generated `STATUS.md` lists §§1.2 and 1.3 as done in the library for locally finite networks; this pull request records both as strengthened, so they reopen for the finite-weight statements.
- Licence: the README credits the first formalization of Thomson's bound of §1.5 to google-deepmind/formal-papers (PaperLib) and says its own definitions differ; the Lean was not compared with that repository (`TauCetiRoadmap/TransienceOfInfiniteNetworksAndTrees/README.md`, "Prior formalization").
- Scope: every locator is to one book (Lyons–Peres, authors' corrected version on an author's page, © Cambridge University Press); the three original papers are cited without being read.
