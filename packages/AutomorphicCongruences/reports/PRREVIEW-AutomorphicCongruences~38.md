# Review of AutomorphicCongruences (pull request #4629 at 2722446)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `279a23c`, and this round reads the pull request's title and description against the head. The entry for this roadmap now matches the folder's change clause by clause (eight citation items retargeted to AutomorphicGaloisRepresentationsPartII §§AG2.5.4 and AG2.6.3 and SerreModularityByCompatibleSystems §S6.3, the named layer citations kept), and the sentence about a deleted anchor line, which the previous review asked to drop, is gone. There are no findings; one small correction and one format note, both in untouched text and neither blocking. Nothing is left for a human to decide.

## C01 — Untouched text: the supplier contract names a Mathlib commit that is not the pinned one

The contract from Mathlib opens "The dependency pin is Mathlib `f6090c7095e1e56b3464c1daba5f24631f1290d2`" (line 2233). The manifest at this head pins Mathlib at `9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52` (the Tau Ceti commit named six lines below, `f98bd9c`, does equal the manifest's). A reader who checks the eighteen declarations of that paragraph at the commit the README names is checking another Mathlib. All eighteen names are declared at `9a422c5`, so only the hash needs replacing. `main` has the same sentence; this pull request did not introduce it.

## N01 — §3.5's text names PadicLocalLanglandsForGL2Qp §5.9, its *Needs:* line does not

Carried from the previous review, unchanged: the hypothesis paragraph of §3.5 (line 1212) takes the projective envelope and its removal from `Hom` from PadicLocalLanglandsForGL2Qp §§5.8–5.9; the *Needs:* line (line 1224) lists §§5.5 and 5.8 only. Add §5.9 there, or say that the removal from `Hom` is used in §3.7 only.

## Deferred findings

- D01 — stands

## Previous findings

The previous review, of `279a23c`, had no findings (no R-numbered remark); its two small corrections and its format note are accounted for here.

- C01 — not repaired: deferred (D01); the nineteen contracts with their `gap:` slugs stand at lines 2277–2353, the same as on `main`.
- C02 — repaired: the entry for this roadmap no longer has the sentence "The line before §2.15 that kept an old heading id … is deleted"; it ends with the list of citations that stay layer citations.
- N01 — not repaired: line 1224 still lists PadicLocalLanglandsForGL2Qp §§5.5 and 5.8 only; written again as N01 above.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §3.2 (hypotheses and *Needs:*): a classical point of the Serre weight exists, by SerreModularityByCompatibleSystems §S6.3 | `p` odd as §3.2 assumes; `p = 3`; `p = 2` | §S6.3: `ρ̄` odd, absolutely irreducible gives a newform of weight `k(ρ̄)`, level `N(ρ̄)`; bounds `2 ≤ k ≤ p²−1`, so `k ≤ 8` at `p = 3`; `p = 2` (`k ≤ 4`) not used | FW Assumption 2.1 (odd, absolutely irreducible) covers §S6.3's hypotheses; a single section is meant | none |
| §§1.8, 2.6 *Needs:*: AutomorphicGaloisRepresentationsPartII §AG2.5.4 and §AG2.6.3 by title | headings at this head, which is `main`'s text of that roadmap | §AG2.5.4 "Unramifiedness and the good-prime polynomial"; §AG2.6.3 "Polarized admissibility at the coefficient prime"; both titles equal the parentheses in lines 509 and 714 | resolved | none |
| Contract from Mathlib and from Tau Ceti: the named pins | manifest at this head | Mathlib `9a422c5` against README `f6090c7`: differ; Tau Ceti `f98bd9c` against README `f98bd9c`: equal; 18 of 18 Mathlib names declared at `9a422c5` | hash out of date, names sound | C01 |
| Record (layers and items) | merge base `72435ad` against head | 9 layers both sides; 0 headings removed or added; 0 Lean declarations; folder diff 8 insertions, 8 deletions, all citation items | kept | none |

The diff since `279a23c` changes no statement; the rows of the previous reviews for untouched statements stand as in the previous review, of `279a23c`.

No section changed since `279a23c`. The citations the pull request's change to this folder touches, resolved again at this head:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.8 | AutomorphicGaloisRepresentationsPartII §AG2.5.4 | yes ("AG2.5.4 Unramifiedness and the good-prime polynomial") | yes | also in Layer 1's Dependencies and the contract |
| §1.8, §2.6 | AutomorphicGaloisRepresentationsPartII §AG2.6.3 | yes ("AG2.6.3 Polarized admissibility at the coefficient prime") | yes | Dependencies of Layers 1 and 2 and the contract keep Layer AG2.6, as the description says |
| §3.2 | SerreModularityByCompatibleSystems §S6.3 | yes ("S6.3 Serre's modularity conjecture, strong form"), in this pull request's own division of Layer S6 | yes: newform of weight `k(ρ̄)` and level `N(ρ̄)` for odd absolutely irreducible `ρ̄` | statement read in full |
| §3.3, Layer 3 Dependencies, contract | SerreModularityByCompatibleSystems Layer S6 | yes | yes | kept as layer citations, as the description says |

- Pull request text: title, opening paragraph and the entry for this roadmap read against the head and the folder's diff against `main`. Each clause of the entry was matched to a line: §AG2.5.4 at lines 509, 572, 2285; §AG2.6.3 at 509, 714; §S6.3 at 1144, 1154, 2218, 2357; the kept layer citations at 479, 509, 572, 714, 1099, 1172, 1387, 2215, 2285, 2357. No sentence is contradicted and no change of the folder is unstated. "No layer is divided" agrees with 0 headings added.
- Source locators checked against the text: 0 this round; no passage changed, so none of the fifteen seeded targets falls in a changed passage, and the README flags no locator as unverified.
- Library declarations checked at the pin: the 18 Mathlib names of the contract's first paragraph (all declared at `9a422c5`); the Tau Ceti commit in the README equals the manifest's.
- Cross-roadmap citations resolved: 4 sections in 2 roadmaps (the table above). The tool that lists citations found nowhere lists none for this README.
- Automatic checks: all pass on this head; the notes are the bare `import Mathlib` and the nineteen inherited gaps (D01). Dependency check: `depcheck: 32 roadmaps, 153 edges, 0 problem(s)`, no UPWARD or CYCLE line. `lake env lean` on `Suggested.lean` exits 0 with no message; the file declares nothing, so there is no signature to compare and no one-tactic probe to run.
- Overlap: one other open pull request changes this roadmap and merges cleanly with this one; no cited id is dropped by an open pull request; this pull request drops no id of this roadmap. The id that two open pull requests both add to ReductiveGroups is not cited by this README (0 mentions of ReductiveGroups).
- Overlap check: read ModularIwasawaMainConjectures, ModularIwasawaMainConjecturesPartII, BeilinsonFlach; shared objects are the SU and FW divisibilities and Nakamura's zeta morphism (owner: this roadmap, §§1.11, 2.21, 3.7–3.9) and the general Beilinson–Flach classes (owner: BeilinsonFlach; §§2.15–2.16 here are the CM specialization). Nothing changed since the previous review.

Source independence: changed passages only; the folder has no changed passage since `279a23c`, so 0 passages compared with 0 sources, none shared; largest share FW, 44 of 178 linked locators (as counted at `0c812c7`); contents not compared, since no layer is added, removed or reordered.

Research link: Layers 1–3 carry the Eisenstein-congruence divisibilities of Skinner–Urban (2014), Castella–Liu–Wan (2021) and Fouquet–Wan (2021) towards the Iwasawa main conjectures for GL₂; Layers 5–7 those of Wan (2015) and Burungale–Castella–Skinner (2024). Rests on the README and the previous review's reading of FW p. 24.

## Not verifiable

- The description is quoted to this review up to a cut; the entry for this roadmap and the opening paragraph lie before it, and what follows the cut was not read.
- NSW (5.3.9) Remark 3 and Nakamura's Theorem 4.7, listed by the previous review, were not read this round either; no changed passage rests on them.

## Source issues

- none

## For the human reviewers

- none
