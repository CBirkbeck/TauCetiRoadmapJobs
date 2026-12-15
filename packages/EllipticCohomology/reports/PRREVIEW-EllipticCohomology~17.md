# Review of EllipticCohomology (pull request #6292 at 08ac3b5)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 5 changed lines since `c50442c`. The change is one sentence added to the Downstream consumers paragraph, unchanged since the head the previous review read. It was checked again against ModularCurvesPartII §18.2 at this head, against Layer 1's definition of Δ with its weight law, and numerically: at three points of the upper half-plane the discriminant of the curve of ℤτ+ℤ, read in the frame dz, equals (2π)¹²η²⁴. The sentence is true, the edge it records runs downward in the merge order, and the three other open pull requests that change this README merge with it without conflict. The folder is accepted with no finding, no small correction and no format note; the previous review had none either, and nothing is left for a human to decide.

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Added sentence: the function of Δ in the frame dz is (2π)¹²·Δ(τ) | τ=i, 0.31+1.17i, −0.4+0.83i; g₂, g₃ by lattice sums over \|m\|,\|n\|≤300; Δ(W_L)=−16(4a₄³+27a₆²), a₄=−g₂/4, a₆=−g₃/4 | τ=i: 6759041 vs (2π)¹²η²⁴=6759065; 0.31+1.17i: −866860+2284397i vs −866855+2284403i; −0.4+0.83i: ratio 1+1.8·10⁻⁸+3.5·10⁻⁷i | holds (ratios within 4·10⁻⁶ of 1, the truncation error of the lattice sums) | none |
| Same, the frame: dx/(2y) on W_L pulls back to dz | Tau Ceti `PeriodPair.weierstrassCurve` has a₁=a₂=a₃=0, a₄=−g₂/4, a₆=−g₃/4, point (℘,℘′/2) | dx/(2y)=℘′dz/℘′=dz; `UpperHalfPlane.weierstrassCurve_Δ_periodPair` gives Δ=(2π)¹²·`discriminant τ` | holds at the pin | none |
| Wrong-frame variant (2πi dz, the Tate frame du/u) | weight law Δ(E,λω)=λ⁻¹²Δ(E,ω), λ=2πi | coefficient η²⁴ instead of (2π)¹²η²⁴; factor (2πi)¹²=(2π)¹²≈3.79·10⁹, no sign | the sentence names its frame; agrees with Layer 1's Check "Δ begins q−24q²" | none |
| Layer 1's Δ is a section of ω¹², glued as Δ(W)·ω_W^⊗12 | C=(u,0,0,0); Layer 1's Check Δ↦u⁻¹²Δ, ω_W↦u·ω | u⁻¹²·u¹²=1; with ω^⊗(−12) the factor is u⁻²⁴ | the section §18.2 uses is Layer 1's | none |
| q-expansion both roadmaps use | q∏(1−qⁿ)²⁴ to q⁵ | 1, −24, 252, −1472, 4830 | agrees with Layer 1's Check and with §18.2 item 2 | none |
| "builds from it the integral theta sections" | ModularCurvesPartII §18.2 item 3 | Θ¹²=1_(12[0])⊗π*Δ_𝒴, Θ²⁴=(Θ¹²)^⊗2, over ℤ, divisors 12[0] and 24[0] | as the sentence says | none |
| Ownership of Δ∈H⁰(ω¹²) over ℤ | object search on `main` and in this pull request's folders; ModularCurvesPartII Scope | one definition (this README, Layer 1); ModularCurvesPartII Scope: "The section `Δ_𝒴` itself is the Δ of EllipticCohomology Layer 1" | one owner | none |
| E4.U seeded sample (untouched text): 4κ̄_ell=ν²κ and the change κ̄_S↦5κ̄_S | ℤ/8 with generator g; CDvN Proposition 5.9, Lemma 5.7, Notation 5.10, Corollary 5.11, Proposition 5.4 | 4·5g=20g=4g; 4ȳ=4g iff ȳ∈{g,3g,5g,7g}; vanishings (21,1),(21,2),(20,2),(20,3) and the τ² isomorphism π_(20,4)→π_(20,2) as in the proof of Proposition 5.9 | holds; locators as cited | none |
| Merge with the other open heads changing this README | three-way merges of this README with those at the heads of the three pull requests | 0 conflicts each (their READMEs differ from the common base by 245, 314 and 0 lines); none touches the added sentence | "Layer 1" stays a valid citation | none |
| Description: "The discriminant section is taken from EllipticCohomology Layer 1, whose Downstream consumers paragraph gains a sentence." | diff against the merge base | 4 insertions, 1 deletion, all in that paragraph; no heading, layer or declaration changed | true | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Downstream consumers (added sentence) | ModularCurvesPartII §18.2 | yes, at this head | yes: item 2 computes (2π)¹²Δ(τ) in the frame dz^⊗12; item 3 builds Θ¹² and Θ²⁴ over ℤ from Δ_𝒴 | ModularCurvesPartII is 79th in the merge order, this roadmap 6th |
| ModularCurvesPartII §18.2 *Needs:* (the edge the sentence records) | EllipticCohomology Layer 1 | yes | yes: Δ∈H⁰(ω¹²) with c₄³−c₆²=1728Δ, weights and base-change laws, the expansion q−24q² | downward; this README cites ModularCurvesPartII nowhere else |

- Downstream use: ModularCurvesPartII §18.2 item 2, 5 clauses: moduli of elliptic curves over ℤ with its Weierstrass atlas → this README, Layer 1; Δ∈H⁰(ω¹²) with its weight law → Layer 1; lattice model W_L with dx/(2y)↦dz → ModularCurvesPartII §§1.1, 1.4 and Tau Ceti `PeriodPair.weierstrassCurve`; Δ(W_L)=(2π)¹²Δ(τ) → Tau Ceti `UpperHalfPlane.weierstrassCurve_Δ_periodPair`; Δ(τ)=η²⁴ → Mathlib `ModularForm.discriminant`.
- Source locators read against the text: 6 for the seeded sample (CDvN Propositions 5.4 and 5.9, Lemma 5.7, Notation 5.10, Corollary 5.11, and the proof of 5.9; `cdvn-dss` lines 1792, 1825, 1836–1859, 1860, 1868), each where the README says and supporting the use made.
- Library declarations opened at the pins: Tau Ceti `PeriodPair.weierstrassCurve` and `UpperHalfPlane.weierstrassCurve_Δ_periodPair` (TauCeti/Analysis/SpecialFunctions/Elliptic/Uniformization.lean); Mathlib `ModularForm.discriminant` (Mathlib/NumberTheory/ModularForms/Discriminant.lean).
- Cross-roadmap citations resolved: ModularCurvesPartII §18.2, its needs line, its contract subsection for this roadmap and its Scope, at this head; the mentions of this roadmap in BordismFormalGroups, StringOrientation and GeneralAlgebraicKTheoryPartII on `main`.
- Record: against the merge base, 0 layers, headings or items removed or retitled; `Suggested.lean` is unchanged; the folder at the live head of the pull request is identical to this head.
- Automatic checks: all passed (the only note concerns the bare Mathlib import, which is form). Elaboration of `TauCetiRoadmap/EllipticCohomology/Suggested.lean`: two `sorry` warnings (lines 52 and 63) and nothing else; the file has no section variables, and the four elaborated signatures match the README's statements.
- Dependency check: `depcheck: 29 roadmaps, 118 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Files changed outside the folder: only the other folders the pull request owns and the ShortGRH index; nothing else.

Overlap check: read BordismFormalGroups, StringOrientation, GeneralAlgebraicKTheoryPartII and, for the new edge, ModularCurvesPartII. The elliptic realization, the sheaf O^top with tmf/Tmf/TMF, MString and the orientation are owned here, and all three consume them from this roadmap. Δ∈H⁰(ω¹²) is owned here (Layer 1); its value in the frame dz and the theta sections are owned by ModularCurvesPartII §18.2. Nothing has two owners.

Source independence: changed passages only: 1 passage (the added sentence, which cites no source) compared with the wording of ModularCurvesPartII §18.2 and with the `cdvn-dss` passages read for the sample (1 source), nothing shared; largest share Carrick–Davies–van Nigtevecht, 27 mentions in the README; contents not compared (no layer added, removed or reordered).

Research link: Layer 1 is the integral ring of modular forms ℤ[c₄,c₆,Δ]/(c₄³−c₆²−1728Δ); E2–E3 the Goerss–Hopkins–Miller sheaf (Goerss 2009; Lurie 2018); E4 the Carrick–Davies–van Nigtevecht descent computation (2024); E5 the Ando–Hopkins–Rezk orientation. Rests on the README's references and the Carrick–Davies–van Nigtevecht text read.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
