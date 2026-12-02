# Review of WeilRepresentationsOnBanachSpacesOfData (pull request #3415 at ff95b0a)
Folder: `TauCetiRoadmap/ShortGRH/WeilRepresentationsOnBanachSpacesOfData/`
**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `14d8d67`, so this round reads the pull request's title and description against this head. The description agrees with the change to this folder, and nothing in the mathematics is in question. One sentence of the description, on the family index, is contradicted by the head's last commit (small correction C01). Accepted with no finding, one small correction and two format notes carried from the previous review; two facts are left to the human reviewers.

## C01 — The description says the family index keeps "the Poincaré series of a ramified source form"; at this head the index no longer has those words

A reader of the description expects the index to differ from the Summary of CompositeThetaLiftsAndShortForms and would look for a sentence that is not there. The bullet on that Summary ends: "The family index keeps the short form, "the Poincaré series of a ramified source form", in its paragraph on the upper bound (Theorems A and B)." At this head that paragraph (`TauCetiRoadmap/ShortGRH/README.md`, lines 134–136) reads "The chain identity says that the chain `Θ_ϑ` applied to the image of a ramified source form under the Poincaré map (the orthogonal projection of a Poincaré series to the forms of principal level)", and the words "Poincaré series of a ramified" occur nowhere in the index.

The sentence would be right as: "The family index, in its paragraph on the upper bound (Theorems A and B), follows the same correction: it names the image of a ramified source form under the Poincaré map, the orthogonal projection of a Poincaré series to the forms of principal level." The count "The family index follows in four places" stays true (the sentence on the chain identity, the entry of ThetaLiftChainsAndTheSeesawIdentity, and the title and the entry text of CrystallineRepresentationsAndKisinModules).

## N01 — The 8.8 heading says "over a Bessel group"; for even `s` the group `R` of 8.1 is what the literature calls a Fourier–Jacobi (Jacobi) group

Carried unchanged (line 2383). The heading is correct in the roadmap's own terms, since 8.1 defines `R` as the Bessel group, but the overview (line 61) says "Bessel or Fourier–Jacobi period" and the Layer 8 introduction (line 2126) "Bessel and Fourier–Jacobi groups". A heading "over a Bessel or Fourier–Jacobi group", or a clause in 8.1, would agree with both.

## N02 — Untouched text: 10.8 (b), line 3045, uses `m(a)` and `n(0, z)`, which are 5.1's `m(a, g₀)` and `n(c, b)` with an empty core and `c = 0`

Saying so once would help a reader coming from 5.1. Carried from the previous reviews; for a separate pull request.

## Previous findings

The previous review, of `14d8d67`, had no finding (no R-numbered point) and no small correction. Its other remarks:

- N01 — not repaired: the heading of 8.8 is unchanged. Written again as N01.
- N02 — not repaired (untouched text, for a separate pull request). Written again as N02.
- Its question on the family index (line 135, "the Poincaré series of a ramified source form") — settled in the files: the index now names the image under the Poincaré map. The description did not follow: C01.

## Verified sound

| Statement | Instances tried | Values computed (roadmap side / check side) | Result |
|---|---|---|---|
| 7.4 (c), lines 2025–2034 (the statement the description's rows "the seesaw for periods → the proportionality of periods" name; unchanged since `14d8d67`) | `J = {o}`, `c_o ≠ 0`; `J = {o}`, `c_o = 0`; `J = {1, 2}`, `c = (1, 0)` | `c_o ≠ 0`: `β = sum/c_o` exists, no content. `c_o = 0`: (i) gives sums `0` for matched `p`, conclusion sum `= β·0 = 0`. `(1, 0)`: second sum must be `0`, first fixes `β` | a proportionality with one undetermined `β`; not an equality of a period with an integral, as the description's bullet on DeterminantsOfThetaLiftChains 5.9 says |
| Description, "the seesaw for periods (7.4 (c)) → the proportionality of periods" and "the unfolding … 8.8" | every line of this README with "seesaw" | heading 7.4 "Edge families and the proportionality of periods"; heading 8.8 "One step of the unfolding over a Bessel group"; remaining "seesaw": the literature's identity (lines 86–87, 2003, 2039–2040), supplier names, [ShortProof] names | description agrees with the head |
| Description, bullet on the formal proof's names | lines 108–109 and 2037–2038 | Conventions: "occur only on that line and in the sentences that say what [ShortProof] calls an object"; one such sentence, 7.4, `New.Exchange.seesaw_periods` | description agrees with the head |
| Description, "The family index keeps the short form …" | `TauCetiRoadmap/ShortGRH/README.md` lines 131–137; search of the index for "Poincaré series of a ramified" | index: "the image of a ramified source form under the Poincaré map"; 0 occurrences of the quoted short form | contradicted: C01 |

The rows of the previous reviews for the untouched statements stand as in the previous review, of `14d8d67`.

- Changed passages in the folder since `14d8d67`: 0 lines (diff of the folder between the two commits is empty).
- The folder against main: 29 lines (16 insertions, 13 deletions), 2 headings retitled (7.4, 8.8) with ids and subjects kept, 10 layers kept, no Lean declaration added, removed or restated; one docstring bullet of `Suggested.lean` renamed. Each is stated in the description's table.
- The description's counts against the diff with main: 17 changed heading lines in the family, 2 of them the title of CrystallineRepresentationsAndKisinModules (README and Lean docstring), so "Fifteen section headings"; 5 `Suggested.lean` files in the diffstat; 4 places changed in the family index; five correcting bullets at the end of the first list. Every changed file lies in the family's folders or its index (16 files; none outside `TauCetiRoadmap/ShortGRH/`).
- Cross-roadmap citations resolved: no README or `Suggested.lean` under `TauCetiRoadmap/` keeps "seesaw for periods" or "seesaw unfolding".
- Library declarations opened: none; `Suggested.lean` declares no theorem and its docstring names each headline as not statable at the pins, so no one-tactic probe and no `#check` comparison applies.
- Dependency check: `depcheck: 25 roadmaps, 127 edges, 0 problem(s)`; no UPWARD or CYCLE line. The automatic checks all passed.
- Elaboration of `Suggested.lean` with `lake env lean`: exit 0, no output.

Overlap check: read SeesawForThetaChains, ThetaKernelsForUnitaryDualPairs, ThetaLiftsForDefiniteUnitaryGroups (open revision), ThetaLiftChainsAndTheSeesawIdentity, SiegelWeilAndRallisFormulasOnUnitaryGroups and DivisibilityOfThetaDerivatives as in the previous reviews; the folder is unchanged, so nothing shared. No open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only; 0 passages changed in the folder since `14d8d67`, so 0 passages compared with 0 sources; largest share [ShortProof], whose closing lines end the sections, unchanged; arrangement not compared (no layer added, removed or reordered).

Research link: 7.4 and 8.8–8.9 are the route's forms of Kudla's seesaw (1984) and of the unfolding of periods of theta lifts in Wang (2025, Theorem 4.5), Furusawa–Morimoto (2025, §3) and Rallis (1984); Layer 10 identifies the route's objects with the Weil representation of unitary pairs (Kudla 1994; Harris–Kudla–Sweet 1996). Rests on the README's Origin lines and References.

## Not verifiable

- The seeded targets (1.1, 3.1, 3.5, 3.8, 5.2, 5.5, 6.3, 6.6, 6.8, 6.14, 7.1, 7.2, 7.6, 8.5, 10.8) lie in text unchanged since `14d8d67`, so they are outside this re-review.
- Kudla (1984) and Wang (2025), Theorem 4.5 (Origin lines of 7.4 and 8.8): not read, as in the previous reviews (no legal copy; paywalled); the lines are unchanged.

## Source issues

- none

## For the human reviewers

- The family's route source is [ShortProof] (README, References), a Lean repository rather than a refereed publication. The family's scope was decided when it merged; this pull request does not change it.
- The description leaves to the reviewers whether to rename the folder ThetaLiftChainsAndTheSeesawIdentity; this README names that roadmap at line 10.
