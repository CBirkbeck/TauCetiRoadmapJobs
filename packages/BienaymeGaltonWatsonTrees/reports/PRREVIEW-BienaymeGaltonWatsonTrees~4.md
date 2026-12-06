# Review of BienaymeGaltonWatsonTrees (pull request #3833 at 6385140)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 44 changed lines since `e253f6a`. Accepted: the change rewords three sentences about WellQuasiOrdersAndKruskal, names the equivalence of 1.2 in prose, removes one sentence of the prior-work section and joins four code spans; no statement, layer or Lean declaration changes, each reworded sentence is true at this head (WellQuasiOrdersAndKruskal is on `main`, and `Suggested.lean` does not import it), and the description agrees with the diff. No finding; one small correction and one format note, neither blocking. One point is left to the human reviewers: whether `Suggested.lean` may import other roadmaps' modules.

## C01 — "The equivalence of 1.2" in "How to read the build" does not say which of the two equivalences of 1.2 is meant

Section 1.2 states two equivalences: `PlaneTree ≃ OrderedTree`, which `Suggested.lean` declares as `PlaneTree.exists_equiv_orderedTree`, and `PlaneTree ≃ PlaneTree Unit`, which it does not. The new sentence (README line 61), "The equivalence of 1.2 is given only in the README, because `Suggested.lean` does not import WellQuasiOrdersAndKruskal", read for the first of the two, is contradicted by the Lean file; a reader who has not yet reached 1.2 cannot tell. Saying "The equivalence of 1.2 with the labelled plane trees `PlaneTree Unit`" settles it. (The same phrase at line 134 and in "Scope and ownership" stands next to the name WellQuasiOrdersAndKruskal 1.1 and is clear there.)

## N01 — Untouched text: `TauCetiRoadmap/BienaymeGaltonWatsonTrees/Suggested.lean`, lines 4–5, imports two other roadmaps' modules

The file imports `TauCetiRoadmap.PopulationDynamics.Suggested` and `TauCetiRoadmap.RungeKuttaOrderTheoryAndBSeries.Suggested`; the house rule allows `import Mathlib` and individual `TauCeti.*` modules only. The description says this is left as it is. It is in text this pull request does not change, and was accepted with the roadmap; it is noted for the human reviewers below.

## Previous findings

- The previous review (of the pull request that added the roadmap) had no finding. Its format note on sentences that describe the state of the repository is repaired: "which is not on `main`" no longer occurs (How to read the build, 1.2, the supplier contract of WellQuasiOrdersAndKruskal now read "`Suggested.lean` does not import WellQuasiOrdersAndKruskal"), and "Each declaration name of `Suggested.lean` was searched for …" is removed. Its note on `PlaneTree.exists_equiv_planeTreeUnit` in code font is repaired: the name now occurs only inside the Lean block of 1.2. Its note on the two imports is not addressed, as the description says: N01 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 1.2, `e : PlaneTree ≃ PlaneTree Unit`, `e (node ts) = node () (ts.map e)`, size preserved | `leaf`; `node [leaf, node [leaf]]` and its mirror | `e leaf = node () []`, size 1 = 1; images `node () [node () [], node () [node () []]]` and its mirror, distinct, size 4 = 4 | true; carrier and constructor as in WellQuasiOrdersAndKruskal 1.1 on `main` | none |
| "`Suggested.lean` does not import WellQuasiOrdersAndKruskal"; "its `Suggested.lean` does not name the size function" | import lines of this file; declarations of the supplier's file | imports: Mathlib, two `TauCeti.*`, PopulationDynamics, RungeKuttaOrderTheoryAndBSeries; supplier declares `PlaneTree`, `PlaneTree.Embeds`, no size | both sentences true | none |
| 2.3 (reflowed), `semilength (e t) + 1 = |t|`, `(e t).toList = t.dyckSteps` | `t = node [leaf, leaf]`; `t = leaf` | steps `U D U D`, semilength 2, `2 + 1 = 3 = |t|`; empty word, `0 + 1 = 1` | true | none |
| 3.1 (reflowed), `P(truncate h T = t) = ∏_{|u| < h} ν{k_u(t)}` | `t = node [leaf, leaf]`, `h = 1`, `h = 2` | `h = 1`: `ν{2}` both sides; `h = 2`: `ν{2} ν{0}²` both sides | true; AD (10), p. 6 read | none |
| 4.7 (reflowed), tilt identity for words | `n = 1, m = 1`; `n = 2, m = 1` | `a b w(1)` = `a¹ b¹ w(1)`; `2 · a w(0) · a b w(1)` = `a² b · 2 w(0) w(1)` | true; J (10.9), p. 33 read | none |
| 5.1 (reflowed), `P(truncate h T* = t) = Z_h(t) m^(−h) P(truncate h T = t)` and the spine form | `t = node [leaf, leaf]`, `h = 1` | left `ν*{2} = 2ν{2}/m`, right `2 · m⁻¹ · ν{2}`; spine through one child: `½ · 2ν{2}/m = m⁻¹ ν{2}` | true; AD Lemma 2.11, p. 11 and J (5.11), p. 16 read | none |

- Source locators checked against the text: 5 (AD (10), p. 6, AD line 260; AD Lemma 2.11, p. 11, AD line 554; AD Lemma 3.2, p. 15, AD line 824; J (5.11), p. 16, J line 722; J (10.9), p. 33, J line 1481); hypotheses (finite positive mean; height of `t` equal to that of `v`) as the README states them.
- Library and supplier declarations opened: `TauCetiRoadmap/WellQuasiOrdersAndKruskal/Suggested.lean` (`PlaneTree`, `PlaneTree.Embeds`; no size function); `TauCetiRoadmap/BienaymeGaltonWatsonTrees/Suggested.lean` (`PlaneTree.exists_equiv_orderedTree`, import lines).
- Cross-roadmap citations resolved on `main`: WellQuasiOrdersAndKruskal Conventions (size, the counts `1, 1, 2, 5, 14, 42`) and 1.1; RungeKuttaOrderTheoryAndBSeries 2.1 (unchanged text).
- Record: the README at the merge base and the head have the same five layers and headings; no item removed; no Lean declaration added, removed or restated.
- Elaboration: `Suggested.lean` elaborates, exit code 0, 48 warnings, all `sorry`; no `set_option`.
- Dependency check: `depcheck: 50 roadmaps, 238 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Pull request's text: each sentence of the description compared with the diff (three reworded sentences, one removed sentence, the name in prose, four joined code spans, only the README changed); none contradicted.
- Automatic checks: two reported, both about form; one is N01, the other set aside (below).

Overlap check: read KestenStigumAndCriticalBranching, BranchingProcessesAndRandomGraphs, PopulationDynamics. Size-biased process of generation sizes: KestenStigumAndCriticalBranching 2.3 (it constructs no tree; excluded here). Hitting-time theorem and total progeny: BranchingProcessesAndRandomGraphs 1.1, 1.2 (cited). Galton–Watson process: PopulationDynamics Layer 1 (cited). Labelled plane trees: WellQuasiOrdersAndKruskal 1.1 (cited, bridged in 1.2). Nothing shared.

Source independence: changed passages only: 5 passages compared with 2 sources (AD, J), none shared (the passages are formulas and the roadmap's own sentences about imports); largest share J, as in the full review; the arrangement was not compared, since the diff adds, removes or reorders no layer.

Research link: the headline targets are Kesten's theorem (Kesten 1986), the local limit of size-conditioned critical trees (Janson 2012, Theorem 7.1; Abraham–Delmas 2015) and Janson's fringe identity (2013); the codings feed scaling limits (Le Gall 2005). Rests on the README's purpose and sources; AD and J read.

## Not verifiable

- LP, (12.2), p. 415, cited beside the reflowed formula of 5.1: the book was not read this round; the formula is supported by AD and J at their locators.
- The claims of "Prior work" about the library random-trees-lean: the repository was not read; the change only removes a sentence there.
- Reading AD and J through the sources service created the manifest `packages/BienaymeGaltonWatsonTrees/sources.toml` with the entries AD and J; a first request for J with a wrong arXiv number was corrected, and the entry now records arXiv:1112.0510v1.

Automatic checks set aside as false positives: the scanner of the roadmap's own names flagged ten declarations of the external library random-trees-lean (prefix `BGW.`) in the "Prior work" table, which the README presents as that library's names, not as declarations of `Suggested.lean`.

## Source issues

- none

## For the human reviewers

- Imports: `TauCetiRoadmap/BienaymeGaltonWatsonTrees/Suggested.lean`, lines 4–5, imports two other roadmaps' `Suggested` modules, against the house rule; unchanged by this pull request (N01).
- WellQuasiOrdersAndKruskal is now on `main`; the equivalence of 1.2 with its `PlaneTree Unit` stays README-only (its `Suggested.lean` declares no size function). Whether to import it, as for the two roadmaps above, is a project decision.
