# Review of GeneralizedRiemannHypothesisFromWindowBounds (pull request #4811 at ac43bb3)
Folder: `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/GeneralizedRiemannHypothesisFromWindowBounds/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 6 changed lines since `7d85c93`. The three sentences of 6.22 and 6.23 that cited `gap:dirichlet-zero-count-error` now cite ExplicitZetaBounds §5.3; they were read against that section on `main` and against ExplicitPrimeCounting §§6.1, 6.3 and 6.5 as this head has them (that README changed since the last review: its §6.1 shapes and Bach–Sorenson's bound in §6.5 now name *BennettMartinOBryantRechnitzerRecord*, which 6.22 and 6.23 here already carry through "the Dirichlet zero counts"). Accepted: no finding and no format note; one small correction, carried over from the previous review and not blocking, on the description's silence about the conflict with #3027 in this README. The scope and licence questions about the text on `main` remain for the human reviewers.

## C01 — The description does not say that this README conflicts with #3027, which moves the three changed sentences to another roadmap with the old gap token still in them

The notes for review name #3027 only for GeometryOfNumbersAndQuadraticArithmetic, so a reader who merges the two pull requests is not told that the edit made here has to be made again elsewhere. At #3027's head this README has no Layer 6: sections 6.22 and 6.23 are ConsequencesOfTheRiemannHypothesisForDirichletLFunctions §§3.2 and 3.3 there, and those still cite `gap:dirichlet-zero-count-error` at the three places changed here (that README at #3027's head, lines 1410, 1437 and 1503). ExplicitPrimeCounting at this head declares no such gap, so after both merge the moved text would cite a gap nobody declares; the rebase is not only textual. A sentence for the notes would do: "In GeneralizedRiemannHypothesisFromWindowBounds the three replacements of `gap:dirichlet-zero-count-error` in §§6.22–6.23 conflict with #3027, which moves those sections to ConsequencesOfTheRiemannHypothesisForDirichletLFunctions §§3.2–3.3; whichever merges second makes the same replacements there."

## Previous findings

- The previous review (at `efa4dca`) raised no finding. Its one small correction, C01 on the description, is not repaired: the description still names #3027 only for GeometryOfNumbersAndQuadraticArithmetic ("In GeometryOfNumbersAndQuadraticArithmetic the change conflicts with #3027, the other open revision of that README"). It is carried as C01 above. The folder's text has not changed since that head.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 6.22, §6.1 bullet (changed): the route sums counts over all characters mod `q`; §5.3 for the nonprincipal ones, Rosser for the principal | `q = 3`, `T = 15`, `χ₋₃` (odd, conductor 3) | §5.3: `ℓ = log(51/2π) = 2.09395 > 1.567`; main term `4.87561`; error `2.23500`; `N ∈ [2.641, 7.111]`; actual 4 | split correct | none |
| Same, principal character through §5.3 (negative control) | conductor 1, `T = 15` | `ℓ = log(17/2π) = 0.99534 ≤ 1.567` would give 0 zeros; `ζ` has 2. Rosser: `M(15) = 0.56506`, bound `2.40033`, `N(15) = 1` fits | Rosser needed, as stated | none |
| 6.22, §6.3 bullet (changed): "ExplicitZetaBounds §5.3 for the nonprincipal characters" | ExplicitPrimeCounting §6.3 at this head | its hypotheses list "the Dirichlet zero count (ExplicitZetaBounds §5.3)"; nonprincipal ⇒ primitive conductor `k > 1`, inside §5.3's range | consistent | none |
| 6.23 Route (changed): "§6.5 takes it from ExplicitZetaBounds §5.3" (sampled target) | ExplicitPrimeCounting §6.5 at this head; `q ∈ (2·10⁴, 2·10⁵)` | §6.5 *Needs:* "ExplicitZetaBounds §5.3 and §0.4b"; min `(φ(q) log q)² = 1.8447·10⁹` at `q = 20 790`, `φ = 4320 ≥ 4156` | true | none |
| 6.23, cyclotomic bound from the headline | `q = 1, 2, 3`; `q > 3` | `7.5² = 56.25` (primes 2, 3 serve); `(4 log 3 + 10)² = 207.200` (7, 2 serve); `2.5 − 2 log 2 = 1.114 > 0` gives the inequality | true | none |
| 6.23 hypotheses against §6.5 as changed at this head | Bach–Sorenson's bound in §6.5 | §6.5 now assumes *BennettMartinOBryantRechnitzerRecord*; 6.23 states it "given the same", which includes that record | agrees | none |
| 6.22 Route constants (affected, untouched) | McCurley, Kadiri, §6.3 clause, region | `1 − 1/(9.645908801 log 2) = 0.85043`; `1 − 1/(6.50 log 3) = 0.85996`; `40/(√10⁵ log² 10⁵) = 9.543·10⁻⁴`; `1000/32π = 9.947 > e^{2/R} = 1.2304` | match | none |
| Layer 6 introduction, *the Dirichlet zero counts* (affected, untouched) | ExplicitZetaBounds §5.3 on `main` | §5.3: primitive `χ`, conductor `q > 1`, `T ≥ 5/7`, given the record; its Check excludes `q = 1` | agrees with the three sentences | none |
| Headlines 5.1–5.3 (unchanged, cited by the changed routes) | principal character mod 2 | `L = (1 − 2^{−s}) ζ(s)`: extra zeros `2πik/log 2` on `Re s = 0`, outside the open strip | consistent | none |

- Changed text: three sentences, each read against ExplicitPrimeCounting §§6.1, 6.3, 6.5 at this head and ExplicitZetaBounds §5.3 (identical on `main` and at this head). This README has no `gap:dirichlet-zero-count-error` left; its two mentions of `gap:explicit-zero-count-error` (Layer 6 introduction, 6.18) remain accurate, since ExplicitPrimeCounting at this head still declares that gap.
- Record check: 7 layers at the merge base and at this head; no heading, item or Lean declaration removed, renumbered or retitled.
- Seeded sample: 6.23 lies in the changed text and is in the table. The other fourteen targets (1.1, 1.2, 1.3, 2.5, 3.1, 4.1, 6.8, 6.9, 6.11, 6.13, 6.14, 6.27, 6.28, 6.29) lie outside the changed and affected passages. The README flags no locator as unverified.
- Cross-roadmap citations resolved in the changed text: 4 (ExplicitZetaBounds §§0.2, 5.2, 5.3; ExplicitPrimeCounting §6.5), all found where cited.
- Automatic checks: all passed. Dependency check output: `depcheck: 48 roadmaps, 187 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` gives 11 `sorry` warnings and nothing else (lines 102, 162, 180, 190, 197, 207, 216, 227, 238, 253, 270); no `set_option`; the file is unchanged since `7d85c93`.
- Files changed outside the folder: every one lies in a roadmap folder the pull request owns; the family's index files are unchanged; nothing outside `TauCetiRoadmap/` is changed.
- Pull request's text: "Four further roadmaps described some of these gaps as open; those sentences now say what the consumer takes from which section" describes this folder's change; no supplier added or dropped here; "Every cited roadmap is on `main`" holds for this folder.
- Overlap check: read ConsequencesOfTheRiemannHypothesisForDirichletLFunctions (#3027), ExplicitPrimeCounting (`main` and this head), RiemannHypothesisStatementsAndConsequences; the shared object is the explicit zero count for primitive Dirichlet L-functions, owned by ExplicitZetaBounds §5.3 and cited here; 6.22 and 6.23 are the statements #3027 moves to ConsequencesOfTheRiemannHypothesisForDirichletLFunctions §§3.2–3.3 (C01). No open pull request drops an id this README cites.
- Downstream-use check: not run (a review of a change).

Source independence: changed passages only; 3 passages compared, which cite roadmap sections and no external source, so nothing could be shared; largest share FormalProof, about 42 of 66 locators (earlier reviews); no layer added, removed or reordered, so the arrangement was not compared.

Research link: The headlines are the Riemann hypothesis and GRH for Dirichlet L-functions, announced as proved by Alpöge (2026) (README Summary; Announcement). Layer 6, with the changed 6.22–6.23, removes GRH hypotheses from explicit theorems of Ramaré–Rumely (1996), Bennett–Martin–O'Bryant–Rechnitzer (2018) and Lamzouri–Li–Soundararajan (2015) (README; ExplicitPrimeCounting §§6.1–6.5).

## Not verifiable

- Bennett–Martin–O'Bryant–Rechnitzer, Theorem 1.1 (behind ExplicitZetaBounds §5.3): not re-read; the change cites the roadmap section, whose statement was taken as it is on `main`.
- FormalProof, Kaczorowski–Pintz and the other sources of the untouched text: not read this round; the change adds no locator into them.

## Source issues

- none

## For the human reviewers

- Scope (unchanged by this pull request): the headline is the Riemann hypothesis; it rests on ThetaChainsAndFrobeniusPrimeSums §10.11 and an unrefereed announcement (source Announcement). No refereed source states it.
- Licence (unchanged): the README cites about 42 file and declaration locators of an external Lean formalisation (FormalProof) whose repository states no licence.
- Merge order: this pull request and #3027 conflict in this README; #3027's head moves Layer 6, with the three changed sentences, to ConsequencesOfTheRiemannHypothesisForDirichletLFunctions (C01).
