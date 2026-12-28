# Review of IntegralLattices (pull request #7831 at cf6e843)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `3f88161`. The only change is a rewording of Layer 0's Dependencies paragraph. On main, the goals tooling read its range "0A–0G" as references to §0A and §0G, which resolve to nothing. The new paragraph says that Layer 0 needs nothing, and it describes the same set of Tau Ceti rows. I checked the change against the README at the merge base and against the Layer 0 text and the rows of §*From Tau Ceti* it describes. I also opened the two native declarations behind those rows at the pin and confirmed that the `editorial` classification of the fingerprint record is right. Accepted: no findings, no small corrections, no format notes, and nothing for a human to decide beyond the final approval.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Layer 0 Dependencies (changed): Layer 0 has no milestones and needs nothing | merge-base vs head; Layer 0 prose (README lines 262–274); goals record | base: held for §0A, §0G (unresolved); head: section check 0 findings, no id cited; Layer 0 states no target in either | true, editorial | none |
| 0C index formula `det L' = [L : L']²·det L` (row the paragraph points to) | L′ = 2ℤ ⊂ L = ℤ, form xy | det L′ = 4; [L : L′]² · det L = 2² · 1 = 4; pin lemma needs equal forms and L′ ≤ L | agrees | none |
| 0F unimodular splitting (row the paragraph points to) | S unimodular vs S = 2ℤ ⊂ ℤ, form xy | pin needs restriction bijective; for 2ℤ: form 4xy nondegenerate, S^⊥ = 0, S ⊕ S^⊥ = 2ℤ, index 2 ≠ 1 | hypothesis needed and stated | none |
| Layer 0 example: ⟨1⟩⊕⟨−1⟩ ≇ U, both ⊕⟨1⟩ ≅ I_{2,1} | basis a = e+g, b = f−g, c = e−f+g of U⊕⟨1⟩ | both det −1, signature (1,1); U even, ⟨1⟩⊕⟨−1⟩ has norm 1; Gram(a,b,c) = diag(1,1,−1), change det −1 | true | none |
| Headline: Nikulin 1.12.4 embedding criterion | t = (8,0), l = (9,1) | 2·8 = 16 > 10, so criterion fails; A₁⁸ has l = 8 > rank 2 of complement, so no embedding; E₈ ⊂ E₈⊕U does embed, consistent with "every" | consistent | none |
| Headline: indefinite unimodular classification | even (9,1); odd (2,1) | U^{1} ⊕ E₈^{8/8} = U⊕E₈, 9−1 = 8 ≡ 0 mod 8; odd: ⟨1⟩²⊕⟨−1⟩ | consistent | none |
| Headline: adelic genus example 4x²+2xy+6y² | even positive binary, det 23 | Gram [[4,1],[1,6]] det 23; genus: [[2,1],[1,12]], [[4,±1],[±1,6]]: 3 proper classes, 2 classes | matches "two classes, three proper" | none |

- README at the merge base compared with the head layer by layer: all 11 layers kept; no heading, item, Lean declaration or section tag removed, retitled or added. The one changed paragraph is Layer 0's Dependencies (README line 283). `metadata.toml` carries `topic = "math.NT"` and `core = true`.
- Automatic checks: every one passed at this head. Dependency check run again: `depcheck: 179 roadmaps, 1068 edges, 0 problem(s)`, with no UPWARD or CYCLE line. Section check run again: `sections: 0 finding(s) against 3f881611a266 (CYCLE, UNRESOLVED and HELD block)`. The goals diagnostics on main hold Layer 0 for unresolved §0A and §0G, read from the old range; the new paragraph cites no id.
- Elaboration: `lake env lean` on `TauCetiRoadmap/IntegralLattices/Suggested.lean` exits 0. Its 15 warnings are all "declaration uses `sorry`". The pull request does not change the file.
- Fingerprint record: `IntegralLattices.Layer0` is classified editorial (79193d8c5253 → c8b18a86f65b), and that is right. Layer 0 states no target before or after the change, and the rows it describes (labels 0A–0G) are the same set.
- Library declarations opened at the pin: `TauCeti.IntegralLattice.determinant_eq_mul_relIndex_sq` (`TauCeti/LinearAlgebra/IntegralLattice/Index.lean`) and `TauCeti.IntegralLattice.orthogonalSplittingIsometry` (`TauCeti/LinearAlgebra/IntegralLattice/Orthogonal/Isometry.lean`).
- Cross-roadmap citations: the changed paragraph cites no other roadmap, so no supplier-citation table is owed. No id is dropped. The roadmaps that cite the labels 0A–0G (K3Surfaces, StableHomotopyKTheory, ArithmeticStatisticsPartI, VertexOperatorAlgebrasAndTensorCategories) are unaffected, since the rows and labels stay. Pull requests #4629 and #6810 also change this folder: #4629's head keeps this paragraph as main has it, and no conflict in this folder was reported. The 8 Lean names the citation tool could not find are all declared in `Suggested.lean`, so they are not defects.
- Downstream use: the change touches no headline statement and no clause of one. The later prerequisite rows that cite Layer 0 labels (3E's "L 0D", 4B and N0's "L 0D", B-layer uses of 0A) still resolve to the unchanged rows of §*From Tau Ceti*.
- Seeded sample (B1–B8): Layer B is untouched by the change and not affected by it, so under the rule for a review of a change it was not re-verified. Filed text: none found.

Overlap check: read OrthogonalTamagawaAndLatticeMass, ThetaSeries and OrthogonalSpinGroups (Completed). The change adds no object. The shared objects keep their owners as before: the mass formula and Eichler's theorem belong to OrthogonalTamagawaAndLatticeMass; theta series belong to ThetaSeries, which consumes 6D; orthogonal and spin groups and the spinor norm belong to OrthogonalSpinGroups.

Source independence: changed passages only. 1 changed passage compared; it cites no source and shares no wording with any. Largest share of locators: O'Meara (about 38 of about 85 locators found by a pattern count). No layer is added, removed or reordered, so the arrangement was not compared.

Research link: the README rests on Nikulin (1979) for the existence and primitive-embedding criteria (Layer 5). K3Surfaces cites those criteria (IntegralLattices 5F–5G, 5J, 6A) for K3 lattice theory, and OrthogonalTamagawaAndLatticeMass builds the Conway–Sloane (1988) mass formula on Layers 4 and 7. The line rests on the README's motivation and on K3Surfaces' supplier table.

Scope: mainstream mathematics — the change adds no section, target or source, so it passes without more. The headline targets rest on Nikulin, Izv. Akad. Nauk SSSR 43 (1979), translated in Math. USSR-Izv. 14 (1980); O'Meara, Springer Grundlehren 117 (1963); Milnor–Husemoller, Springer Ergebnisse 73 (1973); and Conway–Sloane, Springer (1999). The venues are as the References give them; they were not checked again for this change.

## Filed text

Filed text: none found.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
