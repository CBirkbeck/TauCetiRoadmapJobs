# Review of ArithmeticKTheory (pull request #4811 at a6f7a80)

**Verdict:** accepted

**Summary.** An incremental re-review of the four lines changed since `9025d40`, and of the pull request's title and description against this head. Accepted, with no finding: the new sentence of Layer 3's Dependencies names sections that exist and state what §3.5 takes from them, and the description's sentence on §3.5 is now right. Two small corrections (a supplier contract carried from `main`, and one section missing from the new sentence) and one carried format note do not block. Nothing is left for a human to decide.

## C01 — One supplier contract is still a request, not a citation: the homotopy-orbit spectral sequence asked of StableHomotopyKTheory Layer 7

Under "From TauCetiRoadmap.StableHomotopyKTheory" (README line 4774) the paragraph beginning "What StableHomotopyKTheory must provide" asks for the strongly convergent spectral sequence `H_p(C₂;π_q E) ⇒ π_(p+q)(E_hC₂)` of a connective spectrum with a coherent C₂-action, and §3.5's second *Needs:* line (line 1130) cites it as a "contract" of Layer 7. StableHomotopyKTheory Layer 7 at this head has filtered spectra and their spectral sequences (§§7.21–7.26) and the Atiyah–Hirzebruch spectral sequence (§7.27), but no homotopy-orbit statement, so the finite generation of the Grothendieck–Witt groups in §3.5 rests on a statement that no roadmap states. The text is as on `main`, and the description's list of gaps that stay declared does not mention it.

The repair is the one this pull request makes for the Witt signature: state the spectral sequence as a new section at the end of StableHomotopyKTheory Layer 7 (its route is the skeletal filtration of `EC₂₊ ∧_(C₂) E` through §§7.21–7.24), cite that section from §3.5 and the supplier paragraph, and drop the request. Alternatively, say in the description that this declaration stays.

## C02 — The new sentence of Layer 3's Dependencies omits GeometryOfNumbersAndQuadraticArithmetic §6.9, which the roadmap's other two lists name for the same contracts

The sentence added to the Dependencies of Layer 3 (lines 1224–1226) gives the sources of the Witt and hermitian contracts as "GeometryOfNumbersAndQuadraticArithmetic §§6.1a, 6.4.2, 6.8a, 6.10a and 6.12". Scope and ownership (line 4580) and the supplier paragraph (line 4913) say that "§§6.1a, 6.8a and 6.9" supply the carriers, the fibre sequence and the localization, and §3.5's L-tables are proved "by symmetric localization–dévissage" (line 1086), which is the subject of §6.9.1–6.9.3 there. A reader of the Dependencies would conclude that Layer 3 does not use §6.9. Either add "6.9" to the new sentence (and to the first *Needs:* line of §3.5), or, if §3.5 re-proves the localization on the supplier's carriers and does not use §6.9, drop §6.9 from the two later lists.

## N01 — Untouched text: a section label of another roadmap is set in code font

In "From TauCetiRoadmap.EtaleCohomologyFoundations" (line 4802), `VanishingCycles.etaleTateTwists` is the label of EtaleCohomologyFoundations F.0.3, not a declaration of a Lean file or of a pinned library; in code font a reader searches for a declaration and finds none. Plain text would do.

## Previous findings

- The review of `9025d40` had no finding (no R-numbered remark). Its C01 (the description on §3.5) is repaired: the description now says §3.5 "states instead the injectivity of `W^q(R) → W^s(R)`" and re-derives the Lagrangian step. Its C02 (Layer 3 Dependencies) is repaired by the changed lines, up to C02 above. Its N01 is not repaired and is repeated as N01.

## Verified sound

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Layer 3 Dependencies | GeometryOfNumbersAndQuadraticArithmetic §6.1a | yes, "Stable categories and spectra" | yes: `C2Spectrum`, coherent BC₂-diagrams | used for the coherent action |
| Layer 3 Dependencies | GeometryOfNumbersAndQuadraticArithmetic §6.4.2 | yes | yes: `ExactW0`, isometry classes modulo metabolic spaces | the Witt carrier of §3.5 |
| Layer 3 Dependencies | GeometryOfNumbersAndQuadraticArithmetic §6.8a | yes, "Derived duality and Poincaré spectra" | yes: symmetric, quadratic, genuine structures; GW and L spectra | |
| Layer 3 Dependencies | GeometryOfNumbersAndQuadraticArithmetic §6.10a | yes, "Integral L-theory inputs" | yes: integral L-groups with signature and Arf | |
| Layer 3 Dependencies | GeometryOfNumbersAndQuadraticArithmetic §6.12 | yes, added by this pull request | yes: 6.12.1, finite kernel and image of rank r₁ | statement unchanged since `9025d40` |
| Layer 3 Dependencies | HermitianKTheoryOfPoincareCategories §4.4 | yes | yes: low-degree L-groups, quadratic comparison, Witt groups | |
| Layer 3 Dependencies | HermitianKTheoryOfPoincareCategories §§7.1–7.5 | yes (7.5 a bold label) | yes: comparison ranges; 7.5 the Dedekind case, bijective for n ≥ 0 | |
| Layer 3 Dependencies | HermitianKTheoryOfPoincareCategories §§8.1–8.2 | yes | yes: the classical symmetric and quadratic fibre sequences | |

| Statement | Instance | Values computed (left side / right side) | Result |
| --- | --- | --- | --- |
| §6.12.1 as §3.5 and the changed Dependencies cite it | F=ℚ, S=∅ | `W^s(ℤ)=ℤ·⟨1⟩`, sig⟨1⟩=1, kernel 0, image ℤ / r₁=1 | holds |
| same | F=ℚ(√5), ε=(1+√5)/2 | sig⟨1⟩=(1,1), sig⟨ε⟩=(1,−1), determinant −2 ≠ 0, image rank 2 / r₁=2 | holds; agrees with the Check of §3.5 |
| same | F=ℚ(i) | r₁=0, target 0, kernel all of `W^s` / supplier: finite | consistent |
| Description on §3.5 | R=ℤ | §3.5's map `W^q(ℤ)=ℤ·E₈ → W^s(ℤ)=ℤ`, image 8ℤ, injective / description: `W^q(R) → W^s(R)` injective | agrees |
| New Dependencies sentence against §3.5's *Needs:* lines | section by section | lines 1106, 1127–1133: §§6.12, 6.4.2, 6.10a, 6.1a/6.8a; HKPC §§4.4, 7.1–7.5, 8.1–8.2 / new sentence: the same | match; §6.9 in neither (C02) |

Rows for the untouched statements stand as in the previous review, of `9025d40`.

- Folder diff since `9025d40`: 4 lines, all in the Dependencies of Layer 3; no statement, Check or Lean declaration changed. The fifteen seeded targets lie in unchanged text and were not re-read.
- Cross-roadmap citations resolved at this head: 8 (the table above); both suppliers are on `main` and earlier in the merge order.
- Suppliers changed since `9025d40`: GeometryOfNumbersAndQuadraticArithmetic (library names in Layers 2 and 4, none in §§6.1a–6.12) and StableHomotopyKTheory §4.27 (one library name); nothing this roadmap cites.
- The pull request's text: title and quoted description read against the folder's change (27 lines against the merge base, no heading, layer or Lean declaration removed). The sentences that bear on this folder (§6.12 among the new units; ArithmeticKTheory named as consumer of 6.12; §3.5's injection) agree with the head. The quoted description is cut; what follows the cut was not read.
- Dependency check: `depcheck: 34 roadmaps, 172 edges, 0 problem(s)`; no UPWARD, no CYCLE.
- Automatic checks: all passed; the only note is the bare `import Mathlib` (form, not raised). Elaboration of `TauCetiRoadmap/ArithmeticKTheory/Suggested.lean`: `declaration uses sorry` at lines 67, 73, 98, 115, nothing else. No declaration changed, so the `#check @name` comparison was not rerun.
- Overlaps: no id cited here is dropped or defined only by an open revision; the open pull requests that conflict with #4811 do so in other folders.
- Source locators checked: none new (the change adds none); library declarations opened: none.

Overlap check: read KTheoryFiniteLocalFields, CyclotomicClassGroupsAndStickelberger, ArithmeticKTheoryPartII (closest by vocabulary; the list by results is empty); nothing shared. The signature theorem's single owner is GeometryOfNumbersAndQuadraticArithmetic §6.12.1; this roadmap's §3.5 owns `W^q(R) → W^s(R)`.

Source independence: changed passages only; 1 passage (the new Dependencies sentence, a list of section numbers with no source wording) compared with 1 source (`hermitian`, Corollary 2.3.16), none shared; largest share of locators the K-book, as on `main`; arrangement not compared, since no layer is added, removed or reordered.

Research link: The changed text feeds §3.5's finite generation of L- and Grothendieck–Witt groups of number rings, after Calmès–Dotto–Harpaz–Hebestreit–Land–Moi–Nardin–Nikolaus–Steimle (2020), Corollaries 2.3.16–2.3.19, beside Quillen's finite generation and Borel's (1974) ranks of K-groups of rings of integers; README overview and `hermitian` pp. 47–48.

## Not verifiable

- The part of the description after the cut of the quoted text: not read.
- Milnor–Husemoller (1973), §4, Theorem 4.1, and Knebusch–Scharlau (1971), Lemma 1.4, which the proof of Corollary 2.3.16 cites: not in the cited sources and not read. The README cites Calmès et al., checked in the previous review.

## Source issues

- none

## For the human reviewers

- none
