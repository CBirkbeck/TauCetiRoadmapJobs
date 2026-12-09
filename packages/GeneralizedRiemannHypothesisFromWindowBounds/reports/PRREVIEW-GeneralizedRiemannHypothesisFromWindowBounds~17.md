# Review of GeneralizedRiemannHypothesisFromWindowBounds (pull request #4811 at efa4dca)
Folder: `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/GeneralizedRiemannHypothesisFromWindowBounds/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 6 changed lines since `7d85c93`. The three sentences in 6.22 and 6.23 that cited `gap:dirichlet-zero-count-error` now cite ExplicitZetaBounds §5.3. That section states the explicit zero count for primitive characters of conductor `k > 1`, given *BennettMartinOBryantRechnitzerRecord*, and ExplicitPrimeCounting §§6.1, 6.3 and 6.5 at this head take their counts from it. Each sentence still agrees with the Layer 6 introduction, with the *Needs:* lines of 6.22 and 6.23, with their Checks and with the supplier contracts. Accepted, with no findings and no format notes. One small correction, not blocking: the description leaves out that this README conflicts with #3027, which moves 6.22 and 6.23 to another roadmap with the gap token still in them. The scope and licence questions about the text on `main` remain for the human reviewers.

## C01 — The description leaves out that this README conflicts with #3027, which moves the three changed sentences to another roadmap with the old gap token still in them

The notes for review name textual conflicts only in EllipticCurves. A reader merging the two pull requests is not told that the edit here has to be made again elsewhere. At #3027's head this README has no Layer 6. Sections 6.22 and 6.23 there are ConsequencesOfTheRiemannHypothesisForDirichletLFunctions §§3.2 and 3.3, and those still cite `gap:dirichlet-zero-count-error` at the three places changed here (that roadmap's README at #3027, lines 1410, 1437 and 1503). This head has no `gap:dirichlet-zero-count-error` left in ExplicitPrimeCounting, so after both merge the moved text would cite a gap that nobody declares. The general rule "whichever merges second is rebased on the other" holds, but here the rebase is not only textual. A sentence for the notes would do: "In GeneralizedRiemannHypothesisFromWindowBounds the three replacements of `gap:dirichlet-zero-count-error` in §§6.22–6.23 conflict with #3027, which moves those sections to ConsequencesOfTheRiemannHypothesisForDirichletLFunctions §§3.2–3.3; whichever merges second makes the same replacements there."

## Previous findings

- The previous review of this folder (of #3027's head, `f0da4ff`) raised no finding, no small correction and no format note. There is nothing to re-check.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 6.22, §6.1 bullet (changed): the route sums counts over all characters mod `q`; §5.3 for nonprincipal ones, Rosser for the principal | `q = 3`, `T = 15`: `χ₋₃` (conductor 3) and the principal character | §5.3: `ℓ = log(51/2π) = 2.0939 > 1.567`, main term `4.8756`, error `2.2350`, so `N ∈ [2.64, 7.11]`; actual 4 (`±8.0397`, `±11.2492`) | split is correct | none |
| Same, the principal character through §5.3 (negative control) | conductor 1, `T = 15` | `ℓ = log(17/2π) = 0.9953 ≤ 1.567` would give no zero; `ζ` has `1/2 ± 14.1347i`. Rosser: `N(15) = 1`, `M(15) = 0.5651`, `0.4349 ≤ 2.4003` | Rosser needed, as stated | none |
| 6.22, §6.3 bullet (changed): §5.3 for the nonprincipal characters | a character of conductor 1; ExplicitPrimeCounting §6.3 at this head | conductor 1 means induced by `1`, so principal: nonprincipal means `k > 1`, inside §5.3. §6.3's hypotheses list "the Dirichlet zero count (ExplicitZetaBounds §5.3)" | consistent | none |
| 6.23 Route (changed): "§6.5 takes it from ExplicitZetaBounds §5.3" | ExplicitPrimeCounting §6.5 at this head; the threshold `q > 20 000` | §6.5's *Needs:* ends with §5.3; Bach–Sorenson's route names §5.3 with the record. Minimum of `(φ(q) log q)²` on `(2·10⁴, 2·10⁵)` is `1.84·10⁹` at `q = 20 790` (`φ = 4320 ≥ 4156`) | true | none |
| Layer 6 introduction, *the Dirichlet zero counts* (affected, untouched) | ExplicitZetaBounds §5.3 on `main` | §5.3: primitive `χ`, conductor `q > 1`, `T ≥ 5/7`, given the record; its own Check says `q = 1` is excluded | agrees | none |
| ExplicitZetaBounds supplier contract (affected, untouched) | its §0.2 and §5.3 bullet | names the passage to imprimitive characters and §5.3 with the record, for 6.22 and 6.23 | agrees with the three sentences | none |
| 6.20 (sampled, adjacent): `li 2 − P₄(2)` | `P₄(2) = 2 Σ_{k≤4} k!/log^{k+1} 2` | `li 2 = 1.0451638`, `P₄(2) = 371.03935`, difference `−369.99419` | matches `−369.9942…` | none |
| Headlines 5.2, 5.3 (unchanged) | strip form at the principal character mod 2; value form at `χ = 1`, `s = 1` | `L = (1 − 2^{−s}) ζ(s)`: zeros `2πik/log 2` on `Re s = 0`, outside the open strip. `ζ(1) = (γ − log 4π)/2 = −0.9769 ≠ 0`; `hχs` excludes it | true | none |

The rows for the untouched statements stand as in the earlier reviews of the text on `main`.

- Changed text: the three sentences, read against ExplicitPrimeCounting §§6.1, 6.3 and 6.5 at this head, ExplicitZetaBounds §5.3 on `main` and ConsequencesOfTheRiemannHypothesisForDirichletLFunctions §§3.2–3.3 at #3027. ExplicitPrimeCounting at this head has no `gap:dirichlet-zero-count-error`. Its `gap:explicit-zero-count-error` is still declared, so the untouched mentions of it here (Layer 6 introduction, 6.18) stay accurate.
- Record check: no layer, heading, item or Lean declaration was removed or renumbered (7 layers at the merge base and at this head).
- Seeded sample: all fifteen targets (0.5, 2.1, 2.2, 5.2, 6.3, 6.4, 6.8, 6.12, 6.13, 6.15, 6.17, 6.19, 6.20, 6.24, 6.26) lie outside the changed and affected passages. 6.20's constant was recomputed above. The README flags no locator as unverified.
- Automatic checks: all passed. Dependency check: `depcheck: 48 roadmaps, 187 edges, 0 problem(s)`, with no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` gives 11 `sorry` warnings only (lines 102, 162, 180, 190, 197, 207, 216, 227, 238, 253, 270). The file is unchanged since `7d85c93`.
- Files changed outside the folder: every one lies in a folder this pull request owns. The family index files are unchanged.
- Pull request's text: "Four further roadmaps described some of these gaps as open; those sentences now say what the consumer takes from which section" describes this folder's change. No supplier is added or dropped here: ExplicitZetaBounds and ExplicitPrimeCounting were suppliers already. "Every cited roadmap is on `main`" holds for this folder.
- Overlap check: read ConsequencesOfTheRiemannHypothesisForDirichletLFunctions (#3027), ExplicitPrimeCounting (`main` and this head) and RiemannHypothesisStatementsAndConsequences. The shared object is the explicit zero count for primitive Dirichlet L-functions, owned by ExplicitZetaBounds §5.3 (ExplicitPrimeCounting's scope says so) and cited here. The discharged statements 6.22 and 6.23 are the ones #3027 moves to ConsequencesOfTheRiemannHypothesisForDirichletLFunctions §§3.2–3.3 (C01). No open pull request drops an id this README cites.
- Downstream-use check: not run, as this is a review of a change.

Source independence: changed passages only. 3 passages compared; they cite only roadmap sections and no external source, so nothing could be shared. Largest share: FormalProof, about 42 of 66 locators (earlier reviews). No layer was added, removed or reordered, so the arrangement was not compared.

Research link: The headlines are the Riemann hypothesis and GRH for Dirichlet L-functions, announced as proved and formalised in Lean by Alpöge (2026) (README Summary; Announcement lines 9–13). Layer 6, including the changed 6.22–6.23, removes GRH hypotheses from the explicit theorems of Ramaré–Rumely (1996), Bennett–Martin–O'Bryant–Rechnitzer (2018) and Lamzouri–Li–Soundararajan (2015) (README; ExplicitPrimeCounting §§6.1–6.5).

## Not verifiable

- Bennett–Martin–O'Bryant–Rechnitzer's zero count (ExplicitZetaBounds §5.3, Theorem 1.1): not re-read, since the change cites the section and not the paper. Its statement was taken from ExplicitZetaBounds as it is on `main`.
- FormalProof, Kaczorowski–Pintz (1986, 1987) and the other sources of the untouched text: not read this round, since the change adds no locator into them (see the earlier reviews).

## Source issues

- none

## For the human reviewers

- Scope (unchanged by this pull request): the headline is the Riemann hypothesis. It rests on ThetaChainsAndFrobeniusPrimeSums §10.11 and on an unrefereed announcement (Announcement lines 9–13). No refereed source states it.
- Licence (unchanged): the README cites about 42 file and declaration locators of an external Lean formalisation (FormalProof), whose repository states no licence.
- Merge order: this pull request and #3027 conflict in this README; #3027's head moves Layer 6, which holds the three changed sentences, to ConsequencesOfTheRiemannHypothesisForDirichletLFunctions (C01).
