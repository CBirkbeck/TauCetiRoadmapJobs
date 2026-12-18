# Review of SkorokhodSpace (pull request #6683 at 09cbac8)

**Verdict:** accepted

**Summary.** An incremental re-review of the 63 lines changed since `fc68a67`: the previous review had no finding, and this head changes no statement. The author's only change is the printed page of Ethier–Kurtz, Chapter 3, Corollary 3.2, from 108 to 110, in the route of 2.9 and in the reference list; the rest is the generated `STATUS.md` and `PROGRESS.md` brought in by merging `main`. No finding, no small correction, one format note carried over (the import header, untouched text). Ethier–Kurtz remains unreadable legally, so the new page number, like the other locators of 2.8–2.10 and 3.5, is left to the human reviewers.

## N01 — Untouched text: `TauCetiRoadmap/SkorokhodSpace/Suggested.lean`, lines 1–5, imports all of Mathlib and four other roadmaps' `Suggested.lean` modules

The header is as on `main`; the house rule is Mathlib modules and individual `TauCeti.*` modules only. For a separate pull request.

## Previous findings

The previous report had no finding (R), no small correction and no question; its one format note is accounted for here.

- N01 — not repaired (untouched text, form only): written again as N01 above.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 2.9 route, the step citing EK Corollary 3.2 (weak convergence transfers to a Borel subspace `S'` carrying all the laws) | `S = [0,1]`, `S' = (0,1]`: `P_n = δ_{1−1/n}`, `P = δ_1`; and `P_n = δ_{1/n}`, `P = δ_0`; general closed `F` | First: converges in `S` and in `S'`. Second: `P(S') = 0`, hypothesis fails, and no limit in `S'`. General: `limsup P_n(F ∩ S') = limsup P_n(F) ≤ P(F) = P(F ∩ S')` | step sound as cited; the hypothesis "carrying all the laws" is needed and stated | none |

The rows for the untouched statements stand as in the previous review, of `fc68a67`.

No changed section cites another roadmap as a supplier (the two changed lines are a page number in a proof route and in the reference list), so there is no citation table for this change.

- Source locators checked against the text: 0 (the one changed locator is Ethier–Kurtz, not readable).
- Library declarations opened at the pin: 0 new; no Lean statement or library citation changed.
- Cross-roadmap citations resolved: none changed. MarkovProcesses, in this pull request, does not cite Corollary 3.2 with a page, so the two occurrences in this README (line 764 and the reference entry, line 1697) are the only ones and now agree.
- Elaboration: `Suggested.lean` elaborates at this head, `sorry` the only warning (60); the file is byte-identical to the one read at `fc68a67`.
- Dependency check: `depcheck: 43 roadmaps, 145 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Changes outside the pull request's four folders, against `main`: none. In this folder the change against `main` is `README.md` and `Suggested.lean` only; the `STATUS.md` and `PROGRESS.md` changes since `fc68a67` are `main`'s own generated text.
- Record: no layer or unit added, removed, renumbered or retitled by this change.
- Overlap check: read SpectrallyPositiveLevyProcesses, LevyProcesses, LevyItoDecomposition, ContinuumRandomTrees, StableSupremumLadder, StableLevyTrees; nothing shared; the other open pull request touching this folder merges cleanly.
- Pull request text: title and description read against this head; the paragraph on SkorokhodSpace (new §§2.8–2.10 and 3.5 with signatures, existing sections keeping numbers and statements) is still accurate; nothing to correct.

Source independence: changed passages only; 0 passages compared with 1 source (Ethier–Kurtz not readable; the change is a page number, no wording); largest share EK, the one changed locator; contents not compared (no layer added, removed or reordered).

Research link: 2.8–2.10 and 3.5 are the tightness and continuity criteria of Ethier and Kurtz (1986), Chapter 3, used there and in MarkovProcesses for convergence of Markov processes through generators and martingale problems; rests on the README's citations and scope section, not on the source text.

Scope: mainstream mathematics — probability (weak convergence on path space). Headlines are in Billingsley (Wiley, 1999), Ethier–Kurtz (Wiley, 1986), Aldous (Ann. Probab. 6, 1978), Skorokhod (Theory Probab. Appl. 1–2, 1956–57); venues as the bibliographic records give them, the book texts not opened. No cited work is the pull request author's. Rests on Mathlib's `IsCadlag`, tightness and Prokhorov.

## Not verifiable

- Ethier–Kurtz, Chapter 3, Corollary 3.2: the page changed from 108 to 110 could not be checked, no legal copy of the book being readable; the same holds for all other locators of 2.8–2.10 and 3.5, as in the previous reviews.
- The seeded sample: none of its targets lies in the change (the changed route line belongs to 2.9, whose statement is untouched and whose source is the unreadable one).

Automatic checks set aside as false positives: the TeX-syntax hits in the first Check of 2.8 (`e^{−λu}`) and in the definition of `d_U` in 3.5 both lie inside code spans that continue over a line break.

## Source issues

- none

## For the human reviewers

- **Not tested.** Ethier–Kurtz (Wiley, 1986) is paywalled; every locator of 2.8–2.10 and 3.5 points to it, including the page of Corollary 3.2 changed here (108 to 110), and neither their numbers nor the wording of those sections was compared with the book.
- **Scope/arrangement.** The units added by this pull request pair with the book's sections in order: 2.8 ↔ §8 (Theorem 8.6), 2.9 ↔ §9 (Theorem 9.1, Corollary 9.3), 2.10 ↔ §9 (Theorem 9.4), 3.5 ↔ §10; each route says "EK's proof". The existing layers are unchanged.
