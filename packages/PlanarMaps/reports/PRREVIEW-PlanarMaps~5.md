# Review of PlanarMaps (pull request #7229 at d4a067d)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 4 changed lines since `992c940`. The change repoints the "compared, not used" citation from KhovanovHomology 1.6 to LinkDiagrams 1.6; at this head LinkDiagrams §1.6 owns the disc/band models and states what the bullet describes, Foams §2.4 is as before, nothing in this roadmap uses either, and the dependency check, the section check and the elaboration are clean. Accepted, with two small corrections and four format notes, none blocking; five of the six are on untouched text and are carried over unchanged from the previous review. Nothing is left for a human to decide.

## C01 — Line 82, rewritten by this change, still names PlanarTopology and SurfaceTopology, which the project has dropped

A reader who follows these names finds no roadmap on main: neither folder exists there, and the project does not accept either one. The change rewrote line 82 ("The relations with PlanarTopology and SurfaceTopology, with GeometricTopology and with Foams and LinkDiagrams") and kept them. The same two names stand in the untouched bullet of Scope and ownership (lines 1877 and 1884), and line 1884 says what "SurfaceTopology Layer 2 can cite", which plans another roadmap's content.

The mathematics there is right, and so is the ownership of `CombinatorialMap` and `toPermutationTriple` in 1.1. Only the names need to change. Possible wording:
- line 82: "The relations with the topology of surfaces, with GeometricTopology and with Foams and LinkDiagrams";
- line 1877: open the bullet as "**The topology of maps.**";
- line 1884: "A presentation of surfaces by generalized maps converts to and from this carrier and cites 1.1 for it."

## C02 — Untouched text: README 1.3, lines 302–309 — invariance is proved for `relabel` but never for `transport e`, which every class-level statement uses

1.3 proves that relabelling preserves `V`, `E`, `F`, degrees, connectedness and genus. The closures of 2.3 and 2.5 and the isomorphism of 3.6 reach `Fin (2n)` or `Fin (4n)` through `transport e`, and no item says that `transport e` preserves anything, so an implementer reading a statement on a class has no target to point at.

One clause in the first bullet of 1.3 would cover it: "relabelling, and likewise `transport e` with the bijections of cells that `e` induces, preserves `V`, `E`, `F`, degrees, connectedness, genus, planarity, bipartiteness and (1.6) distances".

## N01 — Untouched text: `Suggested.lean` line 4 imports another roadmap's module

The import is `TauCetiRoadmap.BienaymeGaltonWatsonTrees.Suggested`. The form rule allows only Mathlib and `TauCeti.*` modules; however, nothing in Layers 2–4 can be stated without that roadmap's `PlaneTree`.

## N02 — Untouched text: README 1.2, lines 270–293 — Tau Ceti lemma names appear without their namespace

`eulerChar_smul`, `isConnected_smul_iff`, `eulerChar_le_two_mul_card_monodromyOrbits` and `eulerChar_one` are `TauCeti.PermutationTriple.…` lemmas, as the *Needs:* line below them writes. The full name at first mention would let a search find them.

## N03 — Untouched text: README 2.2, line 560 — the successor rule is on p. 8 of Mz17, not p. 7

§2.3 begins on p. 7 and the rule is on p. 8 (Mz17 line 440, after the printed foot "7" at line 409). "pp. 7–8" would be right.

## N04 — Untouched text: `Suggested.lean` is still much larger than its headlines need

The file has 1761 lines. The fine specifications of 3.5 and 4.7 and the loop-written `blossomPairs` are where a later change of convention costs most, and the README already gives them in prose.

## Verified sound

Earlier remarks at this head. The previous review raised no finding; the folder is unchanged since the head it read (only KhovanovHomology and LinkDiagrams changed), and none of its remarks is repaired:
- C01 (names of dropped roadmaps): not repaired; line 82 still reads "The relations with PlanarTopology and SurfaceTopology, with GeometricTopology and with Foams and LinkDiagrams" (C01 above).
- C02 (`transport`): not repaired; 1.3 still reads "relabelling is an action of `Perm D` preserving `V`, `E`, `F`, degrees, connectedness and genus" (C02 above).
- N01–N04: not repaired, in untouched text (N01–N04 above).

| Statement | Instances tried | Values computed | Result |
| --- | --- | --- | --- |
| Line 82: each relation "stated once, in Scope and ownership" | Scope and ownership bullets | GeometricTopology at 1857, PlanarTopology/SurfaceTopology at 1877, Foams/LinkDiagrams at 1889: one bullet each | true; C01 for the names |
| Line 1889: LinkDiagrams 1.6 is the disc/band model whose boundary cycles are the faces, built on Tau Ceti triples | LinkDiagrams §1.6 at this head (unchanged by the latest repair); its trefoil Check | `V,E,F = 3,6,5`, `3 − 6 + 5 = 2`; contracted `1,4,5`, `1 − 4 + 5 = 2`; interleaved pair: `F = 5 − 2g ≤ 3` | agrees |
| Line 1889: Foams 2.4, componentwise Euler test of rotation systems | theta graph `τ = (a A)(b B)(c C)`, two rotations | `ρ = (a b c)(A C B)`: `ρ∘τ = (a C)(b A)(c B)`, `2 − 3 + 3 = 2`; `ρ = (a b c)(A B C)`: one 6-cycle, `2 − 3 + 1 = 0` | agrees; same face convention as `φ = σ ∘ α` |
| Line 1889: "nothing here uses or restates them" | README and `Suggested.lean` searched for Foams, LinkDiagrams, disc/band | Only lines 82 and 1889–1892 mention them; no *Needs:* or Lean use; dependency check 0 problems | true |
| Maps are permutation triples (1.1, cited by the changed bullet's comparison) | figure eight `σ = (0 1 2 3)`, `α = (0 1)(2 3)` | `φ = σ∘α = (0 2)(1)(3)`; `V,E,F = 1,2,3`; `χ = 2` | agrees |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Scope and ownership, line 1889 | LinkDiagrams §1.6 | yes, at this head | not used: compared only | disc/band models, boundary cycles the faces, on `TauCeti.PDCode.toPermutationTriple` |
| Scope and ownership, line 1889 | Foams §2.4 | yes, at this head | not used: compared only | componentwise `V_C − E_C + F_C = 2` on cycles of ρ, τ, ρ∘τ |
| Layer 3 (3.6), untouched but its supplier changed | GeometricTopology §4.14 | yes, at this head | yes, as at the merge base | GeometricTopology is unchanged since the previous review's head |

- The diff against the merge base changes 2 lines of the README and adds or removes no heading, layer, item, Check, section tag or Lean declaration; all 4 layer ids of `992c940` keep their titles. The folder is identical to the head the previous review read.
- Cross-roadmap citations resolved at this head: 3 (table above). Since the previous review's head only KhovanovHomology and LinkDiagrams changed; LinkDiagrams §1.6 keeps its statement, *Needs:* line and Check.
- Dependency check: `depcheck: 52 roadmaps, 178 edges, 0 problem(s)`; no upward or cyclic line.
- Section check: `sections: 0 finding(s) against 992c940595bd (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `Suggested.lean`, which the change leaves alone: exit 0, 68 `sorry` warnings and nothing else; no `set_option`.
- Files changed outside the folder are only the nine roadmap folders this pull request names as its own.
- The description's sentence "The citations of the moved units are repointed to LinkDiagrams in … and PlanarMaps" holds at this head; no supplier of PlanarMaps is added or dropped, and the title describes the change.
- No target of the seeded sample lies in or depends on the changed text, so none was re-read; the downstream-use check was not repeated because no statement changed.

Overlap check: read LinkDiagrams (this pull request), SurfaceTopology (open), and UniformInfinitePlanarTriangulation, BienaymeGaltonWatsonTrees and CondensationInRandomTrees (main). Disc/band models of PD codes belong to LinkDiagrams and are built on Tau Ceti's `PDCode` triples, not on `CombinatorialMap`: nothing shared. Plane trees belong to BienaymeGaltonWatsonTrees and are cited here; UniformInfinitePlanarTriangulation consumes 1.1–1.6; SurfaceTopology is a roadmap the project has dropped.

Source independence: changed passages only. 2 passages compared; they cite no source and describe Foams §2.4 and LinkDiagrams §1.6 in words of their own. No layer was added, removed or reordered, so the arrangement was not compared.

Research link: Layers 2 and 4 are the tree codings and their laws on which the scaling limits of random maps are proved (Le Gall–Miermont 2011; Marckert–Miermont 2007; Janson–Stefánsson 2015; Marzouk 2018). 3.5 and 4.6 are the peeling step of Curien's notes. This rests on the README's Downstream consumers and on LGM §§6–7.

Scope: mainstream mathematics — the change adds no section, target or source. Headlines: LGM (Clay Math. Proc. 15, 2012), MM, JS (Ann. Probab. 35, 2007; 43, 2015), CS (Probab. Theory Related Fields 128, 2004), K (Electron. J. Combin. 14, 2007); venues from the texts, CS's from citing references, K's from the manifest.

## Not verifiable

- Nothing for the change: the two changed lines cite no source. Since no sampled target lies in the changed or affected text, the sample's locators were not re-read.

Automatic checks set aside as false positives: four lemma names in code font (`eulerChar_smul`, `isConnected_smul_iff`, `eulerChar_le_two_mul_card_monodromyOrbits`, `eulerChar_one`) were reported as this roadmap's own declarations missing from the Lean file; they are Tau Ceti library lemmas, and their missing namespace is N02.

## Source issues

- none

## For the human reviewers

- none
