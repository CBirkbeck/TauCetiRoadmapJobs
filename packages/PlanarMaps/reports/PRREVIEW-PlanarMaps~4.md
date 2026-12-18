# Review of PlanarMaps (pull request #7229 at 16a3d48)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 4 changed lines since `992c940`. The change repoints the "compared, not used" citation from KhovanovHomology 1.6 to LinkDiagrams 1.6, which at this head is the former section word for word (KhovanovHomology no longer has a Layer 1), so the repointing is correct and needed; nothing in this roadmap uses the cited section, and the dependency check and the elaboration are clean. Accepted, with two small corrections and four format notes, none blocking; five of the six are on untouched text, carried over from the review that accepted the roadmap. Nothing is left for a human to decide.

## C01 — Line 82, rewritten by this change, still names PlanarTopology and SurfaceTopology, which the project has dropped

A reader who follows these names finds no roadmap on main. Both exist only in an open pull request, and the project does not accept either one. The change rewrote line 82 ("The relations with PlanarTopology and SurfaceTopology, with GeometricTopology and with Foams and LinkDiagrams") and kept them. The same two names stand in the untouched bullet of Scope and ownership (lines 1877 and 1884). Line 1884 also says what "SurfaceTopology Layer 2 can cite", which plans another roadmap's content.

The mathematics there is right, and so is the ownership of `CombinatorialMap` and `toPermutationTriple` in 1.1. Only the names need to change. Possible wording:
- line 82: "The relations with the topology of surfaces, with GeometricTopology and with Foams and LinkDiagrams";
- line 1877: open the bullet as "**The topology of maps.**";
- line 1884: "A presentation of surfaces by generalized maps converts to and from this carrier and cites 1.1 for it."

## C02 — Untouched text: README 1.3, lines 302–309 — invariance is proved for `relabel` but never for `transport e`, which every class-level statement uses

1.3 proves that relabelling preserves `V`, `E`, `F`, degrees, connectedness and genus. The closures of 2.3 and 2.5 and the isomorphism of 3.6 reach `Fin (2n)` or `Fin (4n)` through `transport e` (lines 585, 621, 764 and 1235), and no item says that `transport e` preserves anything. An implementer reading `closureMap_tree_dist` on a class therefore has no target to point at.

One clause in the first bullet of 1.3 would cover it: "relabelling, and likewise `transport e` with the bijections of cells that `e` induces, preserves `V`, `E`, `F`, degrees, connectedness, genus, planarity, bipartiteness and (1.6) distances".

## N01 — Untouched text: `Suggested.lean` line 4 imports another roadmap's module

The import is `TauCetiRoadmap.BienaymeGaltonWatsonTrees.Suggested`. The form rule allows only Mathlib and `TauCeti.*` modules. However, nothing in Layers 2–4 can be stated without that roadmap's `PlaneTree`.

## N02 — Untouched text: README 1.2, lines 270–293 — Tau Ceti lemma names appear without their namespace

`eulerChar_smul`, `isConnected_smul_iff`, `eulerChar_le_two_mul_card_monodromyOrbits` and `eulerChar_one` are `TauCeti.PermutationTriple.…` lemmas, as the *Needs:* line below them writes. Using the full name at first mention would let a search find them.

## N03 — Untouched text: README 2.2, line 560 — the successor rule is on p. 8 of Mz17, not p. 7

§2.3 begins on p. 7, and the rule `j = min{k > i : …}` is on p. 8 (Mz17 line 440, below the printed foot "7" at line 409). "pp. 7–8", as line 752 writes, would be right.

## N04 — Untouched text: `Suggested.lean` is still much larger than its headlines need

The file has 1761 lines. The fine specifications of 3.5 and 4.7 and the loop-written `blossomPairs` are where a later change of convention costs most, and the README already gives them in prose.

## Verified sound

Earlier remarks at this head. The review that accepted the roadmap raised no finding. None of its remarks is repaired:
- C01 (names of dropped roadmaps): not repaired; line 82, which this change rewrote, keeps them (C01 above).
- C02 (`transport`): not repaired; 1.3 still reads "relabelling is an action of `Perm D` preserving `V`, `E`, `F`, degrees, connectedness and genus" (C02 above).
- N01–N04: not repaired, in untouched text (N01–N04 above).

| Statement | Instances tried | Values computed | Result |
| --- | --- | --- | --- |
| Line 82: each relation "stated once, in Scope and ownership" | Scope and ownership bullets | GeometricTopology at 1857, PlanarTopology/SurfaceTopology at 1877, Foams/LinkDiagrams at 1889: one bullet each | true; C01 for the names |
| Line 1889: LinkDiagrams 1.6 is the disc/band model built on Tau Ceti triples | LinkDiagrams §1.6 at head against KhovanovHomology §1.6 at `992c940`; trefoil Check | Text identical except "Layer 8" → "Layer 2"; trefoil `V,E,F = 3,6,5`, `χ = 2`; contracted `1,4,5`, `χ = 2`; interleaved pair gives `F = 5 − 2g ≤ 3` | agrees |
| Line 1889: Foams 2.4, componentwise Euler test of rotation systems | theta graph `τ = (a A)(b B)(c C)`, two rotations | `ρ = (a b c)(A C B)`: `ρ∘τ = (a C)(b A)(c B)`, `2 − 3 + 3 = 2`; `ρ = (a b c)(A B C)`: one face, `2 − 3 + 1 = 0`; same face convention as `φ = σ ∘ α` here | agrees; statement unchanged |
| Line 1889: "nothing here uses or restates them" | README and `Suggested.lean` searched for Foams, LinkDiagrams, PDCode, webs, disc/band | Only line 1889–1890 mentions them; no *Needs:* or Lean use; dependency check 0 problems | true |
| Maps are permutation triples | figure eight `σ = (0 1 2 3)`, `α = (0 1)(2 3)` | `φ = σ∘α = (0 2)(1)(3)`; `V,E,F = 1,2,3`; `χ = 2` | agrees |
| Tutte's formula | brute force over all `σ` on `Fin (2n)`, `n = 1, 2, 3`; general form with `n₂ = 3` | rooted planar: `2, 9, 54`; formula `2, 9, 54`; `2·6!/(5!·3!)·3³ = 54` | agrees |
| Krikun's formula | `(m,p) = (3,0),(4,0),(5,0),(2,0),(2,1),(1,1),(1,2)` | `1, 2, 5, 1, 3, 1, 4` (triangle; Catalan for `p = 0`) | agrees |
| Boltzmann maps (quadrangulations) | `q₂ = 1/12`, so `w₂ = 1/4` | `Z = 1 + Z²/4` gives `Z = 2`; `p₀ = 1/2`, `p₂ = w₂ Z = 1/2`; mean `1` | agrees |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Scope and ownership, line 1889 | LinkDiagrams §1.6 | yes, at this head | not used: compared only | identical to the former KhovanovHomology §1.6, which this head no longer has |
| Scope and ownership, line 1889 | Foams §2.4 | yes, at this head | not used: compared only | statement unchanged; only its *Needs:* line was repointed |
| Layer 3 (3.6), untouched but its supplier changed | GeometricTopology §4.14 | yes, at this head | yes, as at the merge base | the change touches only GeometricTopology's consumers list |

- The diff was read against the merge base. It changes 2 lines of the README and adds or removes no heading, layer, item, Check, section tag or Lean declaration. All 4 layer ids of `992c940` keep their titles.
- Library declarations opened at the pins: `TauCeti.PDCode.nonempty_spanningTreeContraction` and `TauCeti.PDCode.isPlanar_iff_isNoncrossingMatching` (`KnotTheory/PDCode/ChordDiagram.lean`), `TauCeti.PDCode.toPermutationTriple` (`KnotTheory/PDCode/Planar.lean`), `TauCeti.PermutationTriple.eulerChar_smul`, `eulerChar_one` and `eulerChar_le_two_mul_card_monodromyOrbits` (`Combinatorics/PermutationTriple/EulerCharacteristic.lean`), and `isConnected_smul_iff` (`…/Basic.lean`).
- Dependency check: `depcheck: 45 roadmaps, 150 edges, 0 problem(s)`; no upward or cyclic line.
- Elaboration of `Suggested.lean`, which the change leaves alone: 68 `sorry` warnings and nothing else. It has no `set_option` and no sorried data.
- Files changed outside the folder are only the nine roadmap folders this pull request names.
- The description's sentence "The citations of the moved sections are repointed in … and PlanarMaps" holds. No supplier of PlanarMaps is added or dropped.
- No target of the seeded sample lies in or depends on the changed text, so none was re-read this round. The downstream-use check was not repeated because no statement changed.

Overlap check: read LinkDiagrams (this pull request), SurfaceTopology and LocalWeakConvergenceOfGraphs (open), and UniformInfinitePlanarTriangulation, BienaymeGaltonWatsonTrees and GeometricTopology (main). Disc/band models of PD codes belong to LinkDiagrams and are built on Tau Ceti's `PDCode` triples, not on `CombinatorialMap`, so nothing is shared. Plane trees belong to BienaymeGaltonWatsonTrees and §4.14 to GeometricTopology, and both are cited here. UniformInfinitePlanarTriangulation consumes 1.1–1.6. SurfaceTopology still declares `CombinatorialMap` without a citation, but the project has dropped that roadmap. Nothing is shared with LocalWeakConvergenceOfGraphs.

Source independence: changed passages only. 2 passages were compared; they cite no source and describe Foams §2.4 and LinkDiagrams §1.6 in words of their own. No layer was added, removed or reordered, so the arrangement was not compared.

Research link: Layers 2 and 4 are the tree codings and their laws on which the scaling limits of random maps are proved (Le Gall–Miermont 2011; Marckert–Miermont 2007; Janson–Stefánsson 2015; Marzouk 2018). 3.5 and 4.6 are the peeling step of Curien's notes. This rests on the README's Downstream consumers and on LGM §§6–7.

Scope: mainstream mathematics — the change adds no section, target or source. Headlines: LGM (Clay Math. Proc. 15, 2012), MM, JS (Ann. Probab. 35, 2007; 43, 2015), CS (Probab. Theory Related Fields 128, 2004), K (Electron. J. Combin. 14, 2007); venues from the texts, CS's from citing references, K's from the manifest.

## Not verifiable

- Nothing for the change: the two changed lines cite no source. Since no sampled target lies in the changed or affected text, the sample's locators were not re-read.

Automatic checks set aside as false positives: four lemma names in code font (`eulerChar_smul`, `isConnected_smul_iff`, `eulerChar_le_two_mul_card_monodromyOrbits`, `eulerChar_one`) were reported as this roadmap's own declarations missing from the Lean file. They are Tau Ceti library lemmas, each found at the pin; their missing namespace is N02.

## Source issues

- none

## For the human reviewers

- none
