# Review of AlgebraicTopology (pull request #4172 at 1218a13)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 77 changed lines since `f141f54`. I checked the new §4.11, the reduced §4.8, the edited sentences in §4.4, the Layer 4 opening and its dependencies, §6.0, §8.11/8.11b and the dependency table against the merge base. I also checked them against each other, against the roadmaps on main that cite this material, and against Hatcher's Appendix. Moving the three raw-to-convenient comparisons and the transported adjunction out of §4.8 into §4.11 is sound: no statement or Check is lost, §4.8 now needs nothing else from Layer 4, and §4.11's Checks are true. There are no findings. There are three small corrections, all about pointers that were not carried along with the moved material, and one format note. Nothing is left for a human to decide.

## C01 — §4.8's *Needs:* paragraph still ends with a consumer note, and the change adds §4.11 to it

Suppose a *Needs:* paragraph's section citations are read as needs. That is the reading under which the change moved §6.0's pointer to §6.1 out of its *Needs:* paragraph. Then this sentence makes §4.8 need §§4.4, 4.5 and 4.11, and each of those needs §4.8. So the §4.4 ↔ §4.8 cycle the change sets out to break comes back, now through §4.11 as well. The paragraph (line 1175) ends "No other item of this layer is an input; §§4.4, 4.5 and 4.11 consume it." Meanwhile §4.4's *Needs:* (line 629) and §4.11's (line 1271) each list §4.8. The list also leaves out §4.9, which needs §4.8 by its own *Needs:* line (line 1180).

The smallest repair is the one the change made in §6.0: end the *Needs:* paragraph after "No other item of this layer is an input". Then either put "§§4.4, 4.5, 4.9 and 4.11 consume it" in a paragraph of its own, or drop it, since the Layer 4 opening already says which sections consume §4.8.

## C02 — The downstream-consumers entry for DGFloer and RiemannianGeometry still credits §4.4 with the comparison that §4.11 now owns

A consumer who follows this map lands in §4.4, which no longer owns that comparison. The entry (lines 4506–4510) says these roadmaps consume "§4.4's … Kelley comparison of the compact reduced suspension with the convenient suspension". In the edited §4.4 (lines 673–675), §4.4 owns only the comparison of the raw quotient with its kification, and "§4.11 owns the comparison of these kified raw quotients with the pointed convenient smash and suspension". The entry would read: "… and its Kelley comparison of the compact reduced suspension, with §4.11's comparison of that kified quotient with the convenient suspension."

## C03 — Two roadmaps on main still cite AlgebraicTopology Stage 4 item 8 for the comparisons that moved to §4.11

The pointer that closes §4.8's third bullet still sends a reader on to §4.11, so nothing breaks. But these consumers' stated needs miss §4.11, and one of them names §4.8 as the owner of an object §4.8 no longer contains. On main:
- DGFloerPartII cites Stage 4 item 8 for "the comparisons … with their convenient counterparts" of the three raw quotients, in four places:
  - in 1.0's list of what it consumes (lines 142–145);
  - in 1.2, for "Stage 4 item 8's comparison of that `k`-ified quotient with the convenient suspension" (lines 264–265);
  - in its table of objects left to named roadmaps, owner column (line 1512);
  - in its supplier contract (lines 1836–1837).
- HomotopySpheres 3A.4 transports "along the based ordinary-to-convenient comparisons of AlgebraicTopology Stage 4 item 8" (line 651).

No roadmap, on main or at any open head, cites §4.11 yet. In eighteen other READMEs the change updates citations so they follow moved material to its new number. These five would follow the same way, to "AlgebraicTopology §4.11". Alternatively, the author could keep them and rely on §4.8's pointer.

## N01 — §4.11 states its three comparisons without a locator

The locators that stood beside this text in §4.8 stayed behind. Hatcher, Appendix, Proposition A.15 (p.531: a product of a compactly generated Hausdorff space with a locally compact space is compactly generated) and Proposition A.17 (p.532: the product of a quotient map with a locally compact space is a quotient map) are the two facts the CW comparison rests on.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
| --- | --- | --- | --- |
| §4.11: compact based smash ≅ convenient smash | X=Y=S⁰ pointed at p; X=* | raw (S⁰×S⁰)/(S⁰∨S⁰): 4 points mod a 3-point wedge = S⁰; convenient k(S⁰×S⁰)/(S⁰∨S⁰) = S⁰. X=*: both * | holds |
| §4.11: compact reduced suspension ≅ convenient suspension | X=S⁰; X=* | raw (S⁰×I)/(S⁰×∂I∪{p}×I) = I/∂I ≅ S¹; convenient S⁰∧(I/∂I) = S¹; X=*: both * | holds |
| §4.11: CW reduced suspension ≅ convenient suspension | X = countable wedge of circles (CW, not locally compact) | X×I compactly generated (Hatcher A.15); X×I→X×(I/∂I) quotient (A.17); both are X×I mod X×∂I∪{x₀}×I | holds; uses CW (compactly generated Hausdorff) hypothesis |
| §4.11: transported adjunction | X=S⁰, Y=S¹ | [ΣS⁰,S¹]_* = π₁(S¹) = ℤ; [S⁰,ΩS¹]_* = π₀(ΩS¹) = ℤ; identity ↦ loop t↦[−p,t] of winding +1 | holds |
| §4.11 Check 1 (moved from §4.8) | the loop t↦exp(2πit) from p=(1,0); reflection t↦1−t | winding +1 versus −1; matches §4.4's +1 for t↦t on (I,∂I) | true |
| §4.11 Check 2 (moved from §4.8) | *, S⁰, S¹ | *∧S¹=*, S⁰∧S¹=S¹; Σ*=*, ΣS⁰=S¹, ΣS¹=S²; H̃₂ = 0, 0, ℤ; unreduced S(*) = I | true |
| §4.8: the pointed adjunction uses only Mathlib and Tau Ceti | ΣS⁰ in CompactlyGenerated | k(S⁰×I)=S⁰×I, quotient taken in TopCat (§4.8: colimits computed there) = I/∂I; no §4.4 carrier needed; the exp(2πit) Checks moved out | consistent |
| §4.8 *Needs:* consumer note (C01) | read as needs | §4.8→{4.4, 4.5, 4.11}; §4.4, §4.5, §4.11 each need §4.8; §4.9 needs §4.8 but is not listed | 2-cycles under that reading |
| §4.4 ownership sentence (changed) | against §4.11 *Needs:* | §4.4: Z≅kZ for 3 raw quotients; §4.11: kZ≅convenient object, consuming §4.4's counit comparisons | consistent |
| Layer 4 opening and Dependencies (changed) | section order | 4.8 → 4.4, 4.5; 4.5, 4.7, 4.8 → 4.9; 4.4, 4.8 → 4.11; merge base had §4.8 citing §4.4 back | acyclic in the *Needs:* lines apart from C01 |
| §8.11 *Needs:*, 8.11b two sentences, dependency row 8.11b | 8.11b suspension and EM-loop route | Kelley (§4.4) then §4.11 then §4.8's adjunction; §8.11 lists 4.11; row lists 4.11; 8.11a "4.8 only" uses no comparison | consistent |
| §6.0 pointer moved to prose | §6.1 *Needs:* lists 6.0 | old: 6.0's *Needs:* paragraph named 6.1, so 6.0↔6.1; new: prose; §6.1 does build direct local-system cochains | holds |
| Downstream consumers entry (C02) | against edited §4.4 | entry: §4.4 owns the comparison with the convenient suspension; §4.4 lines 673–675: §4.11 owns it | stale, C02 |
| Headline theorems of `Suggested.lean` | 33 declarations; EM loop comparison (8.11b) named in docstring as not statable | file unchanged; docstring cites neither §4.8 nor §4.11; 22 `sorry` warnings, no other message | unaffected |

- The seeded sample: none of the fifteen sampled targets (2.4, 2.6, 3.1, 3.2, 4.3, 4.5, 5.0, 5.1, 5.3, 5.7, 7.1, 8.7, 8.9, 8.13, 8.14) lies in changed or affected text. §4.5 and 8.13 are only named in unchanged clauses, so none was re-verified. The README flags no locator as unverified.
- Source locators read: hatcher Chapter 0 pp.10–12 (smash and reduced suspension, lines 609–616 and 710–711) and Appendix Propositions A.14–A.17, pp.530–532 (A.15 at line 23063 on p.531, A.17 at line 23128 on p.532), for the wording comparison and N01.
- Library declarations opened at the pins: `GeneratedByTopCat.adj` (Mathlib/Topology/Convenient/Category.lean:297), `TopologicalSpace.generatedBy_eq_coinduced` (Convenient/GeneratedBy.lean:55), `Topology.ContinuousMapGeneratedBy.curryEquiv` (Convenient/HomSpace.lean:96), `CompactlyGenerated` and `CompactlyGenerated.compactlyGeneratedToTop` (Topology/Category/CompactlyGenerated.lean:33, 78), `TopologicalSpace.compactlyGenerated` and `eq_compactlyGenerated` (Compactness/CompactlyGeneratedSpace.lean:68, 95), `TauCeti.instDeltaGeneratedSpaceCWComplex` (TauCeti/Topology/CWComplex/Classical/DeltaGenerated.lean:61); all present.
- Cross-roadmap citations resolved on main (43f3412): DGFloerPartII 142–145, 264–265, 1512, 1836–1837; HomotopySpheres 613, 651; GeneralizedCohomology 97, 283, 348, 633–637; CharacteristicClasses 432, 1064; DGFloer 816, 841; RiemannianGeometry 1152. No roadmap, on main or at an open head, cites §4.11.
- Other open pull requests changing this roadmap: #4355 and #4396 carry this change plus three *Needs:* edits (8.8c, 8.8d, 8.15). #4186 and #4189 are identical to this head. #2772 touches none of the changed passages. All of them merge with this one.
- Overlap check: read ClassifyingSpaces, CharacteristicClasses and StableHomotopyKTheory (on main and at the open heads); nothing shared with the changed passages. CharacteristicClasses consumes the raw/Kelley comparison, owner AlgebraicTopology. One pre-existing point outside the change: the convenient pointed smash, which §4.8 builds and §4.11 cites, is also called "Own here" by GeneralizedCohomology G2.5 (line 634), which elsewhere (line 348) cites §4.8 for it. The owner is AlgebraicTopology §4.8, the earlier roadmap.
- Automatic checks: the worker's checks all passed. I reran the gate: every check was zero except the list of files outside this folder, and all 41 of those belong to the pull request's own folders. The diff outside those folders is empty. Dependency check: "depcheck: 51 roadmaps, 258 edges, 0 problem(s)".
- Elaboration: `lake env lean` on `TauCetiRoadmap/AlgebraicTopology/Suggested.lean` exits 0 with 22 `sorry` warnings and no other message. Every `TauCeti.*` import has its object file. `Suggested.lean` is unchanged by the pull request.
- Downstream use: not run (review of a change); the changed passages state no headline.

Source independence: changed passages only; 7 passages compared with 1 source: §4.11's statement and its two Checks, §4.8's new bullet sentence and *Needs:* sentence, the Layer 4 opening, §4.4's ownership sentence, the 8.11b sentences. The source was hatcher, Chapter 0 pp.10–12 and Appendix pp.530–532. No wording is shared beyond the forced formula X×I/(X×∂I∪{x₀}×I). Largest share hatcher, 81 Hatcher locators by count, several times any other source. Contents not compared: no layer was added, removed or reordered.

Research link: Layer 7's bundle formula χ(E)=χ(B)·χ(F) without a finite CW model of E is the multiplicativity question of Klein–Malkiewich–Ramzi (2022). §8.13's codimension-one and two representatives are Thom (1954). The suspension, smash and EM-loop interfaces, §4.11's comparisons included, feed DGFloerPartII, HomotopySpheres and GeneralizedCohomology. This rests on the README's Summary, §§7.2 and 8.13 and Downstream consumers.

## Not verifiable

- none

Automatic checks set aside as false positives: the search for backticked names that resolve to no declaration or citation reports that `Singular.BrouwerFixedPoint` (supplier contracts, untouched) names nothing, but it names the Tau Ceti module `TauCeti/AlgebraicTopology/Singular/BrouwerFixedPoint.lean`, not a declaration, so a reader loses nothing. The check that a pull request edits no file outside its roadmap folder, when I ran it without the list of this pull request's own folders, counted the 41 other roadmap folders this pull request adds or revises as edits outside this folder; each of them is the pull request's own and has a review of its own.

## Source issues

- none

## For the human reviewers

- none
