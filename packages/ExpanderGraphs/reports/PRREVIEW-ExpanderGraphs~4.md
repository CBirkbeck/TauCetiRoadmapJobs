# Review of ExpanderGraphs (pull request #3311 at a3c83ad)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 598 changed lines since `366a40c`. Changes are needed, for one reason that comes before the mathematics: `main` gained a roadmap `TauCetiRoadmap/ExpanderGraphs/` after this branch was cut, so this pull request now adds a second, different text under the same folder and the two cannot both merge (one finding, P1). As the rules for a second copy prescribe, the statements of this text were not reviewed further; the report lists what `main` has that this text lacks and what this text has that `main` lacks and is worth keeping. No small corrections or format notes are raised this round; the choice between revising `main`'s roadmap and moving the material elsewhere is the author's, and two licence questions are left to the human reviewers.

## R01 (P1) — The folder `TauCetiRoadmap/ExpanderGraphs/` already holds a different roadmap on `main`, so this text is a second copy and cannot merge

The branch was cut at `366a40c`, when the folder did not exist. Since then `main` has received an expander-graphs roadmap in the same folder (commit `35d32ecb`, README of 958 lines, nine layers). This branch contains no merge of `main`: its `README.md` and `Suggested.lean` are independent files, and a trial merge with `main` stops on add/add conflicts in both. The title "Add roadmap: Expander Graphs" therefore no longer describes something that can happen: a roadmap on `main` is a record whose layers keep their ids and subjects, and it is revised, never replaced.

What `main` defines that this text lacks (all of it): Layer 1, expansion constants and expander families (1.1 the isoperimetric constant, 1.2 expander families, 1.3 the weighted dictionary); Layer 2, the Cheeger inequality and the diameter (2.1–2.3); Layer 3, Ramanujan families (3.1–3.2); Layer 4, the regular tree (4.1–4.3); Layer 5, coverings and switching (5.1–5.2); Layer 6, prime cycles and the Euler product (6.1–6.3); Layer 7, the Lubotzky–Phillips–Sarnak graphs (7.1–7.3); Layer 8, groups and expanders (8.1–8.3); Layer 9, spectra of random graphs (9.1); and the 26 statements of its `Suggested.lean`. This text also reuses the ids Layer 1, 2, 3 and 1.1–3.2 for other subjects (multidigraphs, the three expansion notions, random regular graphs), which a revision may not do.

What this text has that `main` lacks and is worth carrying over. `main`'s roadmap is about edge expansion of finite *simple* graphs and names multigraphs only as `ℕ`-valued matrices; it has no vertex expansion, no directed multigraphs, and it lists random regular graphs in the configuration model under "Beyond this roadmap" as work for a later roadmap. So the following is new: (a) vertex expansion with general parameters `(K, A)` and its relations to spectral expansion in both directions (Layer 2.1 and the first two bullets of 2.4 here); (b) the edge-versus-spectral relation with the self-loop hypothesis (2.4, last-but-one bullet); (c) Layer 3.1, random left-regular bipartite multigraphs are vertex expanders with probability at least 2/3, with its explicit finite sample space; (d) Layer 3.2, the pairing model (`pairingGraph`, `allPairings`, `goodPairings`) and `random_regular_graphs_expand`, which is exactly the starting point `main`'s text asks a successor to build. Before carrying over, three objects have owners to cite rather than restate: the expander mixing lemma for simple regular graphs is SpectralGraphBounds 4.1 (on `main`); regular multigraphs with loops, given by rotation maps, with their spectral parameter `λ`, are Layer 1 of ExpanderConstructions (an open pull request); Tanner's vertex-expansion bound from the spectrum is in ExpanderWalksAndCodes (an open pull request). `main`'s DirectedMatrixTreeAndBEST also has a notion of multidigraph to compare with `MultiDiGraph`.

The smallest repair is one of two, and which is the author's decision. Either merge `main` into the branch and make this a revision: `README.md` is `main`'s text, every layer and section id of `main` kept with its subject, and the new material added under new ids (for instance a Layer 10 for vertex expansion of regular multigraphs and a Layer 11 for random regular graphs), with its Lean statements appended to `main`'s `Suggested.lean` under names that do not clash; the title and description then say "revises" and list the layers added. Or close this pull request in favour of `main`'s roadmap and bring items (a)–(d) as a new roadmap under another folder name (in the style "ExpanderGraphs, Part II", whose introduction says where the base roadmap stops and which cites its sections). Repairing the statements of the present copy before that choice would be wasted work, so nothing else is asked for now.

## Verified sound

Under the second-copy rule the remaining steps (the seeded source sample, the padding probe, the comparison of wording) were not carried out. The rows below are the computations made while confirming the copy and judging what is worth carrying over.

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| The folder is a second copy of a roadmap on `main` | merge base `366a40c`; `main` at `5131b48`; head `a3c83ad` | folder absent at the merge base; present on `main` since `35d32ecb` (958-line README); 0 merge commits on the branch; trial merge: add/add conflict in `README.md` and `Suggested.lean`; diff of the two READMEs 1087 lines changed | confirmed: a copy, not a revision |
| Layer ids, `main` against head | `main`: Layers 1–9; head: Layers 1–3 | Layer 1: expansion constants vs multidigraph foundations; Layer 2: Cheeger and diameter vs expansion notions; Layer 3: Ramanujan families vs random regular graphs | 3 of 3 shared ids change subject; 6 layers absent |
| 3.2 sample space: `allPairings N D` nonempty iff `N·D` even | `(N, D) = (0, 3), (1, 1), (1, 2), (2, 1)` | `(0,3)`: empty type, identity is vacuously fixed-point-free, `0` even; `(1,1)`: one half-edge, no such involution, `1` odd; `(1,2)` and `(2,1)`: the swap, `2` even | both sides agree in the four cases |
| 3.1 `bipartite_vertex_expanders_exist` at the boundary | `n = 1, r = 2` | `K = 1/(16e³) < 1`, so every nonempty `s` has `K < #s`; `s = ∅` gives `0 ≤ 0`; all 1 graphs good, ratio `1 ≥ 2/3` | holds, vacuously at this size |
| 3.2 Target in README against `random_regular_graphs_expand` | README line 160 against the Lean signature | both: `D ≥ 3`, `∃ α > 0`, `∃ N₀`, all `N ≥ N₀` with `N·D` even, expander `(αN, D − 101/100)`, probability `≥ 1/2` | same quantifiers and constants |

- Source locators checked against the text: 0 (steps skipped under the second-copy rule).
- Library declarations opened at the pin: 0.
- Cross-roadmap citations resolved: this README cites no other roadmap. Read for ownership: `main`'s ExpanderGraphs (Summary, Scope and ownership, Downstream consumers, Beyond this roadmap), and by search over the open heads and `main` the scope lines of ExpanderConstructions, ExpanderWalksAndCodes, ExpanderCodes, DirectedMatrixTreeAndBEST.
- Automatic checks: the targeted build of `Suggested.lean` was not among the checks reported as failing; the one reported failure is of form (TeX delimiters `$…$` in the README, lines 17, 21, 77, 154–160), not raised while the text is a copy.
- Changes outside the folder: none.
- Overlap check: read ExpanderGraphs on `main`, ExpanderConstructions, ExpanderWalksAndCodes, ExpanderCodes, DirectedMatrixTreeAndBEST; the folder and the name ExpanderGraphs: owner `main`'s roadmap; the expander mixing lemma for simple regular graphs: SpectralGraphBounds 4.1; regular multigraphs with loops and their `λ`: ExpanderConstructions; vertex expansion with parameters `(K, A)` and the pairing model of random regular graphs: no owner found.

Source independence: not compared (second copy: the steps after the duplication audit were skipped); 0 passages compared with 0 sources; largest share reference [2], 12 of 15 locators; contents of [2] not compared.

Research link: Layers 2 and 3 state the expansion notions, their relations and the random-regular existence theorem of S. Vadhan's *Pseudorandomness*, Chapter 4 (reference [2]: Definitions 4.1, 4.5, 4.13, Theorems 4.2, 4.6, 4.9, 4.14, Lemma 4.15). Rests on the README's references only; the source was not opened.

## Not verifiable

- References [2] (lecture notes, Chapter 4) and [3] (a PDF in reference [1]'s repository): not opened this round, because the review stops at the second copy; none of their locators was checked.
- Ownership against open pull requests was checked through the roadmap search over the open heads and `main`, not against every sibling checkout.

## Source issues

- none

## For the human reviewers

- Licence: the README says it uses the repository of reference [1] (`sjh227/LeanExpanderGraph`) as its reference, and `Suggested.lean` appears adapted from it (`Ω`, `allM`, `allGraphs`, `allGraphsH`); that repository's licence was not read.
- Licence: reference [3] is an unpublished PDF inside that repository; reference [2] is a lecture-notes chapter on its author's page. Neither was opened.
- Scope: which of the two repairs of R01 is taken (a revision of `main`'s roadmap, or a separate Part II) is the author's choice, but it changes what the humans approve.
- Not tested: reference [2], the source with the largest share of the locators (12 of 15), was not read; wording and arrangement were not compared with it.
