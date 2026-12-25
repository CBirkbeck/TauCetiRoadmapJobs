# Review of PlanarMaps (pull request #7944 at 717f7e5)
**Verdict:** accepted

**Summary.** An incremental re-review of the 118 lines changed since `43e69c7`: the Lean file no longer imports another roadmap's file and restates nine BienaymeGaltonWatsonTrees definitions on Tau Ceti's plane trees, locally finite trees and offspring mean; 1.2 writes four Tau Ceti lemmas by their full names; the Summary and Scope and ownership no longer name two roadmaps the project does not plan. Each restated definition was compared with its original and with the pinned Tau Ceti and has the same meaning; no statement changes, the file elaborates, and the 36 fingerprint changes are rightly recorded as editorial. Accepted, with one small correction (on text this pull request does not touch) and one format note, none blocking; nothing is left for a human to decide beyond the final approval.

## C01 — Untouched text: fourteen `*Needs:*` and Dependencies lines of `README.md` list sections of another roadmap after a bare name, so the tools read some of them as this roadmap's own

For example the `*Needs:*` line of 4.2 (line 1483) reads "BienaymeGaltonWatsonTrees 1.3 (…), 3.1 (`bgwLaw`), 3.4 (`bgwLaw_singleton`), 4.1 (…), 4.2": PlanarMaps has sections 3.1, 3.4, 4.1 and 4.2 of its own, and the content repository's reader takes an id with no sign after a bare opener for the roadmap's own, so the edges to BienaymeGaltonWatsonTrees 3.1–4.2 are lost and edges inside PlanarMaps appear in their place. The same form stands at lines 338, 500, 595, 632, 981, 995, 1118, 1355, 1523, 1644, 1680, 1868 and 1869 (BienaymeGaltonWatsonTrees, PopulationDynamics and BelyiMaps lists). The text on `main` has all fourteen and this pull request changes none of these lines, so the repair is for a separate pull request: write each list with a sign, as in "BienaymeGaltonWatsonTrees §§1.3, 3.1, 3.4, 4.1 and 4.2" and "PopulationDynamics §§1.1 and 1.4".

## N01 — The layer's Dependencies and the list of consumers still do not mention section 1.8

`### Dependencies` of Layer 1 (line 593) says which section uses which up to 1.7, and `## Downstream consumers` names no user of 1.8. A sentence at the end of each ("1.8 uses 1.1 and 1.2"; NoPatchRuleByDiagonalizationPartII uses 1.8) would let a reader of those lists find the section.

## Deferred findings

- D01 — stands

## Previous findings

- C01 — not repaired: deferred (D01)
- C02 — repaired: the summary block now ends "Later parts build on it, and PlanarMaps receives a section from it."
- N01 — not repaired: Layer 1's Dependencies end at "1.7 uses 1.2 and 1.3"; written again as N01.
- N02 — repaired: the header imports three Tau Ceti modules and no roadmap file; 1.2 writes `TauCeti.PermutationTriple.eulerChar_smul` and the three other names in full.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| `PlaneTree` (Tau Ceti's with unit labels) against BienaymeGaltonWatsonTrees 1.1 | t = root with children (a vertex with one leaf child, a leaf) | `vertices`: [], [1], [1,1], [2] on both; `size`: 1 + (2 + 1) = 4 against length of degrees 4 | same | none |
| `PlaneTree.degrees` (child counts along `vertices`) against the recursive list of 2.1 there | same t; the leaf | here [2,1,0,0], there 2 :: ([1,0] ++ [0]) = [2,1,0,0]; leaf [0] both | same | none |
| `PlaneTree.heights` (lengths of `vertices`) against 2.2 there | same t | here [0,1,2,1]; there 0 :: ([0,1] ++ [0]).map (+1) = [0,1,2,1] | same | none |
| `PlaneTree.contourAddresses` against 2.3 there | same t | [], [1], [1,1], [1], [], [2], []: 7 = 2·3 + 1 entries; recursion word for word the supplier's, with the label ignored | same | none |
| `degreeAt` of Tau Ceti against 1.1 there | addresses [0], [3], [1,1] of t | 0, 0, 0 on both (first letter 0 or out of range gives 0; children from 1) | same | none |
| `prune`, `LocallyFiniteTree` of Tau Ceti against 1.3 there | definitions read at the pin; value of `(prune d).1` | both: `d u` on addresses of `d`, 0 elsewhere; Tau Ceti decides `IsAddress` by an instance, the supplier classically | same function | none |
| `Measure.offspringMean` of Tau Ceti against PopulationDynamics 1.1 | bodies | both `∫⁻ k, (k : ℝ≥0∞) ∂ν`; holds by `rfl` | same | none |
| `weight`, `partitionFunction`, `simplyGeneratedLaw`, `sizeConditionedLaw`, `bgwLaw`, `toLocallyFinite` | bodies against 4.1, 4.2, 3.1, 1.3 there | identical text; `Z_n = 0` or `∞` gives the zero measure in both | same | none |
| 4.2 `jsOffspringLaw_spec`, mean clause | elaborated type | `(jsOffspringLaw q).offspringMean = 1 ↔ Z² · ∑ (k+1) w(k+2) Zᵏ = 1`, as before with the Tau Ceti mean | unchanged statement | none |
| 4.2 `map_boltzmannLaw` | elaborated type | conditioning set `T ≠ toLocallyFinite (leaf ())`: the one-vertex tree, as `PlaneTree.leaf` before | unchanged statement | none |
| 2.6 `jsWhite`, `jsChain` | leaf; the patterns | `jsChain [] = leaf ()`; patterns ignore the unit label | unchanged | none |
| 1.2 Check, trivial triple of degree 2 | `TauCeti.PermutationTriple.eulerChar_one` at the pin | `2 * n` at n = 2 is 4 | as stated | none |

The rows of the previous review for untouched statements stand as in that review, of `43e69c7`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | BelyiMaps 0.2 | on main, `#### 0.2 Relabeling and isomorphism classes` | yes | action of a relabelling; `isConnected_smul_iff` at the pin |
| 1.2 | BelyiMaps 0.4 | on main, `#### 0.4 Connectedness and automorphisms` | yes | `IsConnected` |
| 1.2 | BelyiMaps 0.6 | on main, `#### 0.6 Euler characteristic and genus` | yes | the eight Euler-characteristic names of the `*Needs:*` line |

- Scope of the change: no section, target or source added; a repair of the previous review's N02 and of the two other points the description lists.
- Library declarations opened at the pin: `TauCeti.PlaneTree` with `leaf`, `size` (`TauCeti/Combinatorics/Tree/Plane/Basic.lean`), `vertices`, `degreeAt` (`TauCeti/Combinatorics/Tree/Plane/Address.lean`), `TauCeti.LocallyFiniteTree`, `IsAddress`, `prune` (`TauCeti/Combinatorics/Tree/LocallyFinite.lean`), `MeasureTheory.Measure.offspringMean` (`TauCeti/Probability/GaltonWatson/Kernel.lean`), and `eulerChar_smul`, `isConnected_smul_iff`, `eulerChar_le_two_mul_card_monodromyOrbits`, `eulerChar_one` of `TauCeti.PermutationTriple`: 12, all present as cited. No `MeasurableSpace` instance on `TauCeti.PlaneTree` exists at the pin, so the file's `⊤` instance meets no other.
- Supplier originals read on main: `TauCetiRoadmap/BienaymeGaltonWatsonTrees/Suggested.lean` (the nine definitions and `PlaneTree`, `vertices`, `degreeAt`, `size`, `prune`), `TauCetiRoadmap/PopulationDynamics/Suggested.lean` (`offspringMean`).
- Elaboration of `Suggested.lean`: no error, `sorry` the only warning. A probe importing it confirmed by `decide` the values of `vertices`, `degrees`, `heights` and `contourAddresses` above, the value of `prune` by `simp`, and the mean by `rfl`.
- Dependency check: `depcheck: 138 roadmaps, 680 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against be860fc9a9fe (CYCLE, UNRESOLVED and HELD block)`. No file changes outside the two folders and the record file.
- Fingerprint changes: 36 units, all recorded `editorial`; read against `main`: own text changes only in 1.2 (the same four lemmas, written in full), elsewhere only the opening wording and the Lean context, with definitions of the same meaning. No unit requires more. Record against the merge base: no layer or item removed.
- The pull request's text: the description states the three changes outside 1.8, the 36 editorial fingerprints and the relation to the open refactoring pull request #7229; compared with that head, `Suggested.lean` differs only by the 1.8 block and `README.md` by 1.8, the Summary line and the Foams bullet, and the two heads conflict in `README.md` only, as the description says.
- Filed text: none found.

Source independence: changed passages only; 4 passages (the Trees convention, the Tau Ceti and BienaymeGaltonWatsonTrees contracts, the bullet on the topology of maps) compared with 1 source (LGM, its section on plane trees), none shared; the change adds no locator; contents not compared, the change adds, removes and reorders no layer.
Research link: Tutte's census and the Cori–Vauquelin–Schaeffer and Bouttier–Di Francesco–Guitter bijections of Layers 2–3 are the inputs of the scaling limits of random maps (Le Gall–Miermont 2011; Marckert–Miermont 2005); rests on the README's Summary and Downstream consumers.
Scope: mainstream mathematics — the change adds no headline; 1.8 formalises maps with dangling half-edges, the blossoming maps of Albenque–Poulalhon (read as arXiv:1305.1312v3, journal venue not verified from the text), and derives its statements from 1.1–1.2; the headline sources are those of the text on `main`, not re-verified.

Overlap check: read UniformInfinitePlanarTriangulation, BienaymeGaltonWatsonTrees and BrownianSnake on main; BienaymeGaltonWatsonTrees owns plane trees, their weights and the BGW law, which this roadmap cites by section and restates in Lean under its own namespace only to state its theorems; nothing else shared.

## Filed text

Filed text: none found.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
