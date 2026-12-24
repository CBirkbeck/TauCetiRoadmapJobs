# Review of MetricPoincareInequalities (pull request #8467 at a830624)
**Verdict:** accepted

**Summary.** Possibly out of scope: two Summary headlines (2.6(b), 3.9(c)) have no refereed source, only special forms in the OpenAI collection; a maintainer has ruled the pull request in scope. Accepted: this incremental re-review of the 13 lines changed since 5a4b1f1 found no finding. The three small corrections of the previous review are repaired, the repairs introduce nothing wrong, and the title and description agree with this head. There are no small corrections and no format notes; nothing is left for a human beyond the final approval.

## Previous findings

The previous review had no finding (R); its three small corrections are accounted for here.

- C01 — repaired: Scope and ownership now names "a dense criterion for Hadamard spaces … in ContinuousRankLatticesAndFiltrationsPartII §1.2" and says the completion step of 3.10 "is the case in which the dense subset is the image of X".
- C02 — repaired: the description's dependency paragraph now lists the four suppliers "all on main", the three end goals, the four consumers, and the roadmaps named for comparison, with "none of these is a prerequisite".
- C03 — repaired: T1 now reads "complete from Mathlib, Tau Ceti, the cited sections of other roadmaps and the sections of this roadmap that its *Needs:* line cites".

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| Scope sentence: completion step of 3.10 as a case of the dense criterion | D = image of X in X̂; X = ℚ, X̂ = ℝ, x = 0, y = 2, m = 1, z = 3 | CN: left (z − m)² = 4, right (9 + 1)/2 − 4/4 = 4; image dense, canonical map preserves distances, so CN on D is CN on X | holds | none |
| Dense criterion as restated (complete space required) | X = D = ℚ² (not complete) | every pair has a CN point, space not geodesic, so not CAT(0); the restatement keeps "complete" | restatement exact | none |
| 3.10 completion paragraph (cited by the new sentence) | k, n → ∞ in the bound | right side → ((d/2)² + (d/2)²)/2 − d²/4 = 0; same expression as the route of the cited §1.2 | holds | none |
| Status T1 as redefined | each T1 section's route against its *Needs:* line | 1.2 route uses 1.1, 1.3, both listed; 1.3 lists 1.1 only; 4.12 lists 3.10 (T2), hence "relative to 3.10"; no section id used in a route is missing from the 11 lines | consistent | none |
| Check of 1.3 on ℚ and ℝ (reworded) | Needs of 1.3 against 1.2 | 1.3 needs 1.1 only; 1.2 needs 1.3; the Check is marked as a remark using nothing of 1.2 | no cycle | none |
| Description against the head | roadmaps the README names (14) | 4 suppliers on main; 3 end goals; 4 consumers; OptimalTransport, ExpanderGraphs, HarmonicMapsDictionary, ContinuousRankLatticesAndFiltrationsPartII not prerequisites; none unlisted | text agrees | none |

The rows for the untouched statements stand as in the previous review, of `5a4b1f1`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.3 | MarkovChainMixing §2.4 | yes, main | yes | comparison of spectral gaps, named for comparison |
| 1.3 | CATZeroSpaces §6.1 | yes, main | yes | L² product of CAT(0) pseudometric spaces |
| Scope and ownership | ContinuousRankLatticesAndFiltrationsPartII §1.2 | yes, at its open head | yes | dense criterion, as restated; named for comparison, not a need |

- Source locators checked: none added or changed by the diff; the 31 of the previous review stand.
- Library declarations opened at the pins: none added by the diff; `UniformSpace.Completion` is the only one the new sentence leans on, through 3.10.
- Cross-roadmap citations resolved: 3 (table above); ContinuousRankLatticesAndFiltrationsPartII is earlier in the merge order and is named in Scope and ownership only, on no *Needs:* line.
- Automatic checks, rerun: dependency check `depcheck: 116 roadmaps, 519 edges, 0 problem(s)`, no UPWARD, CYCLE or moved line; section check `sections: 0 finding(s) against 61c175fedf8b`; no change outside the folder; no supplier gap; no fingerprint change; `core = true` with topic math.MG.
- Elaboration: `lake env lean` on Suggested.lean gives the 9 `sorry` warnings and nothing else; the file is unchanged since 5a4b1f1.
- Filed text: one changed passage in each of 3 places compared (Conventions, 1.3, Scope and ownership); departures: none. The new Scope entry is an addition beyond the filed text and is true.
- Overlap check: read ExpanderConstructions, ComparisonOfMarkovChains, MarkovChainMixing and ContinuousRankLatticesAndFiltrationsPartII; nothing shared except the dense criterion for Hadamard spaces, whose owner is ContinuousRankLatticesAndFiltrationsPartII §1.2, now named in Scope and ownership.

Source independence: changed passages only; 3 passages compared with ContinuousRankLatticesAndFiltrationsPartII §1.2 and the 5 sources, none shared; largest share MN14, 30 of 50 mentions of a source key; no layer added, removed or reordered, so the contents were not compared again: independent as before.
Research link: 3.10, 4.11 and 4.12 are the spectral calculus, product bounds and zig-zag iteration that Mendel and Naor (2014; 2013) use for super-expanders; 1.1(c) identifies the constants of Kondo–Toyoda and the Poincaré modulus Naor–Silberman (2011) use for random groups. Rests on the README and on MN14 §1, NS §4.
Scope: POSSIBLY OUT OF SCOPE — published mathematics: two of the Summary's four headlines, random midpoint rounds (2.6(b)) and the lazy-walk bound 16 (3.9(c)), are derived in the README and stated in no refereed source; the OpenAI collection has only flag-valued special forms with other constants, so decision 1 does not clearly cover them. A maintainer has since decided that this pull request is in scope. Field: metric geometry. Other headlines: MN14 (Publ. Math. IHÉS 119, 2014), MNB (Anal. Geom. Metr. Spaces 1), NS (Compositio Math. 147, 2011), venues read on the arXiv records.

## Not verifiable

- The description's sentence on how the text was produced (one independent review round and two red-team rounds before the port): a statement about process, not checked against the head.

## Source issues

- none

## For the human reviewers

- Scope: the README cites no refereed source for 2.6(b) or 3.9(c)(i)–(ii), two of the Summary's four headlines; OpenAI's EllipticRank/SAM files state flag-valued special forms with other constants. A maintainer has already decided that the pull request is in scope; recorded here as the fact stands.
