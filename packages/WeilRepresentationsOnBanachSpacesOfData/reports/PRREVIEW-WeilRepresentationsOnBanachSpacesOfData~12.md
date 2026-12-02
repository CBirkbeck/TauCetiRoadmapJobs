# Review of WeilRepresentationsOnBanachSpacesOfData (pull request #3415 at 14d8d67)
Folder: `TauCetiRoadmap/ShortGRH/WeilRepresentationsOnBanachSpacesOfData/`
**Verdict:** accepted

**Summary.** An incremental re-review of the 6 lines changed since `cd6473b`, together with a reading of the pull request's title and description against this head. The two changed passages (the Conventions sentence on where the formal proof's names occur, and the sentence of 7.4 that now gives the declaration) repair the previous small correction and are both true: the name occurs in the formal proof where the README says, and no other name of the formal proof stands outside a section's closing line. The description agrees with the change to this folder. Accepted with no finding and no small correction; two format notes carried from the previous review, one question on the family index, and two facts left to the human reviewers.

## N01 — The 8.8 heading says "over a Bessel group"; for even `s` the group `R` of 8.1 is what the literature calls a Fourier–Jacobi (Jacobi) group

Carried unchanged (line 2383). The heading is correct in the roadmap's own terms, since 8.1 defines `R` as the Bessel group, but the overview (line 61) says "Bessel or Fourier–Jacobi period" and the Layer 8 introduction (line 2126) "Bessel and Fourier–Jacobi groups". A heading "over a Bessel or Fourier–Jacobi group", or a clause in 8.1, would agree with both.

## N02 — Untouched text: 10.8 (b), line 3045, uses `m(a)` and `n(0, z)`, which are 5.1's `m(a, g₀)` and `n(c, b)` with an empty core and `c = 0`

Saying so once would help a reader coming from 5.1. Carried from the previous reviews; for a separate pull request.

## Questions for the author

- The description says that the Summary of CompositeThetaLiftsAndShortForms was corrected because the chain of lifts is applied to the image of a ramified source form under the Poincaré map, not to "the Poincaré series" of the form. The family index, in a sentence this pull request rewrites (`TauCetiRoadmap/ShortGRH/README.md`, line 135), still says "the chain `Θ_ϑ` applied to the Poincaré series of a ramified source form". Should it follow the same correction? I did not decide this: the index introduces "A Poincaré series carries them to forms on …" two lines earlier, in its own summary terms, and the sentence belongs to the reviews of those two roadmaps.

## Previous findings

The previous review, of `cd6473b`, had no finding (no R-numbered point). Its other remarks:

- C01 — repaired: line 108 now reads "occur only on that line and in the sentences that say what [ShortProof] calls an object", and 7.4 gives "(`New.Exchange.seesaw_periods`)" after the sentence. No new problem: see the table.
- N01 — not repaired: the heading of 8.8 is unchanged. Written again as N01.
- N02 — not repaired (untouched text, for a separate pull request). Written again as N02.

## Verified sound

| Statement | Instances tried | Values computed (roadmap side / check side) | Result |
|---|---|---|---|
| Conventions, lines 108–109: the formal proof's names occur only on closing lines and in sentences saying what it calls an object | every line of the README with a `New.`, `Lib/` or `Old.` name outside a block opening "[ShortProof], `" | one line outside the closing blocks: 2038, `New.Exchange.seesaw_periods`, in the sentence "[ShortProof] calls (c) …" | the sentence is true of this head |
| 7.4, lines 2037–2038: "[ShortProof] calls (c) the seesaw of periods (`New.Exchange.seesaw_periods`)" | the formal proof at the commit the References give (`72fead1`), `src/Lib/Weil/Seesaw.lean` | file title ends "the seesaw of periods" (line 5); `Exchange.seesaw_periods` declared at line 653 in namespace `New`; same name on the closing line of 7.4 (line 2050) | attribution and name supported |
| 7.4 (c) (cited by the changed sentence; statement unchanged) | `J = ∅`; `J = {1}`, `c₁ = 0`; `J = {1, 2}`, `c = (1, 2)`; conclusion against the formal statement | `∅`: vacuous. `c₁ = 0`: hypothesis gives sums `0`, conclusion `0 = β·0`. `(1, 2)`: sums in `ℂ·(1, 2)`. Formal docstring (lines 643–652): one `β`, sum `= β * c o` for every `o` | a proportionality with one undetermined `β`, as README states |

The rows of the previous review for the untouched statements stand as in the previous review, of `cd6473b`.

- Changed passages read: 2 (the Conventions sentence; the sentence of 7.4), each against the whole README and the formal proof.
- Source locators checked against the text: 1 ([ShortProof], `src/Lib/Weil/Seesaw.lean`, lines 5, 32–35, 620, 643–653).
- The README as a record: the change since `cd6473b` touches no heading, id, statement or `*Needs:*` line; against the merge base, 10 layers kept, two headings retitled (7.4, 8.8) with ids and subjects unchanged; no Lean declaration added, removed or restated.
- Cross-roadmap citations resolved: the family's citations of this roadmap's 7.4 and 8.8 at this head (DeterminantsOfThetaLiftChains lines 926, 1022, 1393; ThetaLiftChainsAndTheSeesawIdentity line 1908) use the present names; no README or `Suggested.lean` under `TauCetiRoadmap/` keeps "seesaw for periods" or "seesaw unfolding".
- The title and description against this head: the two table rows naming this roadmap agree with the diff against main (7.4 (c) and its heading, the overview (5), the layer guide, the Layer 7 and 8 introductions, the 8.8 heading, one docstring bullet); the bullet on the formal proof's names agrees with lines 108–109 and 2037–2038; "Fifteen section headings" (17 changed heading lines in the family, two of them the title of CrystallineRepresentationsAndKisinModules in its README and its Lean docstring); "five `Suggested.lean` files" (5 in the diffstat); "The family index follows in four places" (4 passages); every changed file lies in the family's folders or its index. No sentence contradicted, no change to this folder left unstated.
- Library declarations opened: none; `Suggested.lean` declares no theorem and its docstring names each headline as not statable at the pins, so no one-tactic probe and no `#check` comparison applies.
- Dependency check: `depcheck: 42 roadmaps, 349 edges, 0 problem(s)`; no UPWARD or CYCLE line. The automatic checks all passed.
- Elaboration of `Suggested.lean` with `lake env lean`: exit 0, no output.

Overlap check: read SeesawForThetaChains, ThetaKernelsForUnitaryDualPairs, ThetaLiftsForDefiniteUnitaryGroups (open revision), ThetaLiftChainsAndTheSeesawIdentity, SiegelWeilAndRallisFormulasOnUnitaryGroups and DivisibilityOfThetaDerivatives as in the previous review; the 6 changed lines introduce no object, so nothing shared. No open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only; 2 passages compared with 1 source ([ShortProof], `src/Lib/Weil/Seesaw.lean`), none shared beyond the three-word name the sentence attributes to it; largest share [ShortProof], whose closing lines end the sections, unchanged by the diff; arrangement not compared (no layer added, removed or reordered).

Research link: 7.4 and 8.8–8.9 are the route's forms of Kudla's seesaw (1984) and of the unfolding of periods of theta lifts in Wang (2025, Theorem 4.5), Furusawa–Morimoto (2025, §3) and Rallis (1984); Layer 10 identifies the route's objects with the Weil representation of unitary pairs (Kudla 1994; Harris–Kudla–Sweet 1996). Rests on the README's Origin lines and References.

## Not verifiable

- The seeded targets (1.4, 2.3, 4.2, 4.4, 5.3, 5.6, 5.7, 6.10, 6.13, 7.1, 7.3, 7.6, 8.9, 10.5, 10.6) lie in text the change since `cd6473b` neither touches nor affects, so they are outside this re-review.
- Kudla (1984) and Wang (2025), Theorem 4.5 (Origin lines of 7.4 and 8.8): not read, as in the previous review (no legal copy; paywalled); the lines are unchanged.

## Source issues

- none

## For the human reviewers

- The family's route source is [ShortProof] (README, References, line 3140), a Lean repository rather than a refereed publication. The family's scope was decided when it merged; this pull request does not change it.
- The description leaves to the reviewers whether to rename the folder ThetaLiftChainsAndTheSeesawIdentity; this README names that roadmap at line 10.
