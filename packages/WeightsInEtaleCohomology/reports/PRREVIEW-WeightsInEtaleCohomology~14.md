# Review of WeightsInEtaleCohomology (pull request #4629 at 5ec944d)

**Verdict:** accepted

**Summary.** An incremental re-review, with the pull request's title and description read against this head: accepted, with no finding and no small correction. The folder has not changed since `ff00df2`; against `main` it still differs only by the three Hasse citations of EllipticCurves §3.4, which resolve at this head, and the description's sentences that bear on this folder agree with it. One format note on untouched text is carried over. Nothing is left for a human to decide.

## N01 — Untouched text: Layer 2's Dependencies line still cites all of EllipticCurves Layer 3, although the only use is the Hasse bound now cited as §3.4

In the Dependencies of Layer 2 (`README.md`, line 296) the last item is still "EllipticCurves Layer 3", while §2.3, the scope paragraph and the supplier contracts cite §3.4. The layer citation is valid, and the pull request deliberately keeps bare layer citations. Naming §3.4 there as well would show that Layer 2 needs only the Hasse bound and not, for instance, the supersingular invariants of §3.6. This could be done in a later pull request.

## Previous findings

- none: the previous report (at `ff00df2`) had no finding and no small correction. Its format note N01 is on untouched text and is written again above.

## Verified sound

| Statement | Instances tried | Values on each side | Result |
| --- | --- | --- | --- |
| §2.3, line 268 (the folder's change against `main`): at `g = 1`, `|a_v| ≤ 2√q_v`, agreeing with EllipticCurves §3.4 | `y² = x³ + x + 1` over `𝔽₇` | squares `{0,1,2,4}`; `x = 0, 2` give two points each, others none; 5 points with infinity; `a = 8 − 5 = 3`; §3.4: `9 ≤ 28`; `3 ≤ 2√7 ≈ 5.29` | Agree: `a² ≤ 4q ⇔ |a| ≤ 2√q` |
| same | `y² = x³ + x` over `𝔽₃` | `x = 0` one point, `x = 1` none, `x = 2` two; 4 points with infinity; `a = 0`; `0 ≤ 12` | Agree |

The diff since `ff00df2` is empty and changes no statement. The rows of the previous reviews for the untouched statements stand as in the previous review, of `ff00df2`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §2.3 (line 268) | EllipticCurves §3.4 | yes, at this head (`#### 3.4 The Hasse bound`) | yes: `a_q² ≤ 4q` for `a_q = q + 1 − #E(𝔽_q)`, with the real bound following | id and statement as at `ff00df2` |
| Scope and ownership (line 812) | EllipticCurves §3.4 | yes | yes: the Hasse theorem, not proved again here | as above |
| Supplier contracts (line 834) | EllipticCurves §3.4 | yes | yes: the existing Hasse bound | as above |

- The change since `ff00df2`: 0 lines in the folder. Against the merge base `b25317f`: 6 lines of `README.md` (3 insertions, 3 deletions), the three citations above; 0 headings, 0 layers and 0 Lean declarations removed, added or retitled. `metadata.toml` has `topic = "math.NT"` and `core = true`.
- Source locators: none added or changed, and the README flags none as unverified; none of the fifteen sampled targets lies in a changed passage.
- Cross-roadmap citations resolved: 3 (the table above), in EllipticCurves' README at this head, where Layer 3 has the six sections 3.1–3.6.
- The pull request's title and description against this head: "Citations elsewhere of a single section's title or object name that section; the rest stay layer citations" describes this folder's change (three citations named §3.4, the Dependencies line kept as a layer citation); "EllipticCurves: 3 → 6" matches §§3.1–3.6; "changes 91 READMEs and 15 `Suggested.lean` files and adds the classification file" matches the diff against `main` (91, 15 and the one record file, nothing else). The description removes or renumbers nothing in this folder and names no supplier change for it, and the head has none. No sentence about this folder is contradicted. The description has no summary block.
- Changes outside the folder: all lie in the roadmap folders that belong to the pull request, and in its fingerprint-change record.
- Dependency check with the merge order: `depcheck: 169 roadmaps, 1185 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. Section check: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `TauCetiRoadmap/WeightsInEtaleCohomology/Suggested.lean`: one warning, `declaration uses sorry` at line 55. The automatic checks all passed.
- Filed text: none found.

Overlap check: read AutomorphicGaloisRepresentations, LefschetzPencilsAndVanishingCycles, AutomorphicGaloisRepresentationsPartII; nothing shared. The first two consume this roadmap's R34.3, R34.5 or R34.6 exports or supply nearby cycles to it, as in the previous review; the scored list of roadmaps naming the same results is empty; the other open pull request that changes this README merges cleanly with this one. The change moves no ownership.

Source independence: changed passages only. The diff since `ff00df2` is empty, so 0 passages were compared with 0 sources; no source locator was changed. Largest share of locators: WII, 13 of 68. The arrangement was not compared again, since no layer was added, removed or reordered.

Research link: Layer 6 states the Ramanujan bound for newforms (Deligne 1968/69, 1974, 1980) and Saito's local–global compatibility for Hilbert eigenforms (Saito 2006). Layers 1–2 are the good-reduction weights used by Lawrence–Venkatesh (2020) and FaltingsFinitenessAndIsogenyTheorems. This rests on the README's summary and references.

Scope: mainstream mathematics — Deligne, Publ. Math. IHÉS 43 (1974) and 52 (1980); Deligne, Séminaire Bourbaki exp. 355 (Springer, 1971); Saito, Compositio Math. 145 (2009). Venues read on the Numdam item pages and the arXiv journal reference; no cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The kinds that the pull request's fingerprint-change record gives to this folder's sections: the fingerprint report for this head could not be made (the head conflicts with the branch it merges into, so there is no merge to check), so the kinds were not compared and are not guessed here.
- The description's counts of fingerprint changes (2469 sections in 86 roadmaps, 2421 editorial) concern the whole pull request and were not recomputed; the record file has 48 entries marked strengthened, as the description says.
- The journal reference of Lawrence–Venkatesh (Inventiones Mathematicae 221, 2020): its arXiv page shows none; it carries no headline target, so nothing rests on it.

## Source issues

- none

## For the human reviewers

- none
