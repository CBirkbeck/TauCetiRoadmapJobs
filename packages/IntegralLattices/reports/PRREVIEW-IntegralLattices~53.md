# Review of IntegralLattices (pull request #7831 at be11d26)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `3f88161`. The only change in this folder is a rewording of Layer 0's Dependencies paragraph: the range "0A–0G", which the goals tooling read as citations of sections §0A and §0G that do not exist, is replaced by "a Layer 0 label", and the paragraph now opens by saying the layer needs nothing. I checked the new sentence against the Layer 0 text and the rows of §*From Tau Ceti* it describes, the README at the merge base, the fingerprint record, and reran the dependency check, the section check and the elaboration. The previous review had no finding to repair, and the folder is unchanged since the head it read. Accepted: no findings, no small corrections, no format notes, and nothing for a human to decide beyond the final approval.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Layer 0 Dependencies (changed): no milestones; every row of §*From Tau Ceti* with a Layer 0 label is consumed as stated | labels in the table's "Consumed by" column, base wording vs head | labels found: 0A ×4, 0B, 0C ×2, 0D, 0E, 0F, 0G; "labelled 0A–0G" and "with a Layer 0 label" pick the same 11 cells; Layer 0 states no target in either text | true, same content | none |
| 0C index formula `det L' = [L : L']²·det L` (a row the paragraph points to) | L′ = 2ℤ ⊂ L = ℤ, form xy | det L′ = 4; 2²·1 = 4; pin theorem assumes equal forms and L′ ≤ L | agrees | none |
| 0F unimodular splitting (a row the paragraph points to) | S = 2ℤ ⊂ ℤ, form xy (not unimodular) | S^⊥ = 0, S ⊕ S^⊥ = 2ℤ of index 2 ≠ 1; the hypothesis is needed and the row states it | consistent | none |
| Layer 0 example: `⟨1⟩⊕⟨−1⟩ ≇ U`, both `⊕⟨1⟩ ≅ I_{2,1}` | a = e+g, b = f−g, c = e−f+g in U⊕⟨1⟩ | a² = 1, b² = 1, c² = −2+1 = −1; a·b = 1−1 = 0, a·c = −1+1 = 0, b·c = 1−1 = 0; base-change det −1 | true | none |
| Headline: even indefinite unimodular classification | signature (9,1) | 9−1 = 8 ≡ 0 mod 8; U ⊕ E₈ has rank 10, det −1 | consistent | none |
| Headline: Nikulin 1.12.4 embedding criterion | E₈ into U⊕E₈ (rank 8 into rank 10) | 2·8 = 16 > 10: the sufficient criterion does not apply, and the embedding exists anyway; no contradiction with a sufficient condition | consistent | none |

- README at the merge base compared with the head: all 11 layers kept; no heading, item, section tag or Lean declaration removed, retitled or added; the one changed paragraph is Layer 0's Dependencies (README line 283). `metadata.toml` has `topic = "math.NT"` and `core = true`.
- Automatic checks: all passed at this head. Run again here: `depcheck: 179 roadmaps, 1068 edges, 0 problem(s)` (no UPWARD or CYCLE line); `sections: 0 finding(s) against 3f881611a266 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/IntegralLattices/Suggested.lean` exits 0 with 15 warnings, all "declaration uses `sorry`". The pull request does not change the file.
- Fingerprint record: `IntegralLattices.Layer0` is recorded editorial (79193d8c5253 → c8b18a86f65b), and that is right: the layer states no target before or after, and the set of rows the paragraph describes is the same.
- Library declaration opened at the pin: `TauCeti.IntegralLattice.determinant_eq_mul_relIndex_sq` in `TauCeti/LinearAlgebra/IntegralLattice/Index.lean` (hypotheses: equal forms, inclusion of carriers).
- Cross-roadmap citations: the changed paragraph cites no other roadmap, so no supplier-citation table is owed. No id is dropped; the overlap report lists none cited that an open pull request drops. The 8 Lean names the citation tool did not find in the pinned libraries are the roadmap's own, in untouched text. Nothing changes outside the folders the pull request names as its own.
- Pull request text: its line for this folder, "Layer 0 has no milestones and needs nothing", matches the head.
- Seeded sample (B1–B8): Layer B is untouched and unaffected by the change, so it was not verified again in this review of a change. Filed text: none found.

Overlap check: read OrthogonalTamagawaAndLatticeMass, ThetaSeries, OrthogonalSpinGroups; nothing shared by the change. Existing owners are unchanged: the mass formula with OrthogonalTamagawaAndLatticeMass, theta series with ThetaSeries, orthogonal and spin groups with OrthogonalSpinGroups.

Source independence: changed passages only; 1 passage compared, it cites no source and shares no wording with any; largest share of locators O'Meara (`omeara1963`, text uncertified); no layer added, removed or reordered, so the arrangement was not compared.

Research link: Nikulin (1979) existence and primitive-embedding criteria (Layer 5) are used by K3Surfaces for K3 lattice theory; OrthogonalTamagawaAndLatticeMass builds the Conway–Sloane (1988) mass formula on Layers 4 and 7. Rests on the README's motivation and supplier text.

Scope: mainstream mathematics — the change adds no section, target or source, so it passes without more. The headline targets rest on Nikulin, Izv. Akad. Nauk SSSR 43 (1979), translated in Math. USSR-Izv. 14 (1980); O'Meara, Springer Grundlehren 117 (1963); Milnor–Husemoller, Springer Ergebnisse 73 (1973); and Conway–Sloane, Springer (1999). The venues are as the References give them; they were not checked again for this change.

## Filed text

Filed text: none found.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
