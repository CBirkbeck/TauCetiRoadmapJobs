# Review of EllipticCohomology (pull request #6292 at c7f9a4f)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 5 changed lines since `c50442c`. The change is one sentence added to the Downstream consumers paragraph. It was checked three ways: against ModularCurvesPartII §18.2 at this head, against Layer 1's definition of Δ and its weight law, and numerically. At two points of the upper half-plane, the discriminant of the curve of ℤτ+ℤ, read in the frame dz, equals (2π)¹²η²⁴. The sentence is true, the edge it records runs downward in the merge order, and the three other open pull requests that change this README merge with it without conflict. The folder is accepted with no finding, no small correction and no format note; the previous review of this folder had none either, and nothing is left for a human to decide.

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Added sentence: the function of Δ in the frame dz is (2π)¹²·Δ(τ) | τ=i and τ=0.31+1.17i; g₂, g₃ by lattice sums over \|m\|,\|n\|≤250; Δ(W_L)=−16(4a₄³+27a₆²), a₄=−g₂/4, a₆=−g₃/4 | τ=i: 6.75903·10⁶ vs (2π)¹²η²⁴=6.75906·10⁶; τ=0.31+1.17i: −866861+2284395i vs −866855+2284403i | holds (ratio 1−5·10⁻⁶; error falls as 1/N², 8.7·10⁻⁵ at N=60) | none |
| Same, the frame: dx/(2y) on W_L pulls back to dz | Tau Ceti `PeriodPair.weierstrassCurve` is y²=x³−(g₂/4)x−g₃/4 with point (℘,℘′/2) | dx/(2y)=℘′dz/℘′=dz; `weierstrassCurve_Δ_periodPair` states Δ=(2π)¹²·`discriminant τ` | holds at the pin | none |
| Wrong-frame variant (2πi dz, the Tate frame du/u) | τ=i; weight law Δ(E,λω)=λ⁻¹²Δ(E,ω) | coefficient 1.785361·10⁻³ vs η(i)²⁴=1.785370·10⁻³; differs from frame dz by (2π)¹²≈3.79·10⁹; (2πi)¹²=(2π)¹², no sign | sentence names its frame; agrees with Layer 1 Check "Δ begins q−24q²" | none |
| Layer 1's Δ glues as Δ(W)·ω_W^⊗12 | C=(u,r,s,t); Layer 1 laws φ_C*ω_W=u⁻¹ω_(C•W), Δ(C•W)=u⁻¹²Δ(W) | factor u⁻¹²·u¹²=1; the reading Δ(W)·ω_W^⊗(−12) picks up u⁻²⁴ and does not glue | the section §18.2 uses is Layer 1's | none |
| q-expansion that both roadmaps use | q∏(1−qⁿ)²⁴ to q⁵ | 1, −24, 252, −1472, 4830 | agrees with Layer 1's Check and §18.2's first Check | none |
| Ownership of Δ∈H⁰(ω¹²) over ℤ | object search on `main` and open heads; ModularCurves on `main`; ModularCurvesPartII Scope | one definition (this README, Layer 1); ModularCurvesPartII Scope: "The section Δ_𝒴 itself is the Δ of EllipticCohomology Layer 1" | one owner | none |
| E4.U seeded sample (untouched text): 4κ̄_ell=ν²κ and the change κ̄_S↦5κ̄_S | ℤ/8, generator g; CDvN Proposition 5.9, Lemma 5.7, Corollary 5.11 | 4·5g=20g=4g; 4ȳ=4g iff ȳ∈{g,3g,5g,7g}; mod-τ vanishings (21,1),(21,2),(20,2),(20,3) as in the proof of Proposition 5.9 | holds; locators as cited | none |
| Merge with the other open heads changing this README | three-way merges of this head's README with those of #4629, #5314, #5417 | 0 conflict hunks each; none touches Downstream consumers; at #4629 Δ lies in Layer 1's §1.2 | "Layer 1" stays a valid citation | none |
| Description: "The discriminant section is taken from EllipticCohomology Layer 1, whose Downstream consumers paragraph gains a sentence." | diff against the merge base | 4 insertions, 1 deletion, all in that paragraph; no heading, layer or declaration changed | true | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Downstream consumers (added sentence) | ModularCurvesPartII §18.2 | yes, at this head | yes: item 2 computes (2π)¹²Δ(τ) in frame dz^⊗12; item 3 builds Θ¹², Θ²⁴ over ℤ from Δ_𝒴 | ModularCurvesPartII is 79th in the merge order, this roadmap 6th |
| ModularCurvesPartII §18.2 *Needs:* (the edge the sentence records) | EllipticCohomology Layer 1 | yes | yes: the moduli comparison with M_(1,1), Δ∈H⁰(ω¹²) with weight and base-change laws, the q-expansion q−24q² | downward; this README cites ModularCurvesPartII nowhere else |

- Downstream use: ModularCurvesPartII §18.2 item 2, 5 clauses: moduli of elliptic curves over ℤ ≃ M_(1,1) → this README, Layer 1 first unit; Δ∈H⁰(ω¹²) with its weight law → Layer 1; lattice model W_L with dx/(2y)↦dz → ModularCurvesPartII §§1.1, 1.4 and Tau Ceti `PeriodPair.weierstrassCurve`; Δ(W_L)=(2π)¹²Δ(τ) → Tau Ceti `UpperHalfPlane.weierstrassCurve_Δ_periodPair`; Δ(τ)=η²⁴ → Mathlib `ModularForm.discriminant`.
- Source locators read against the text: 5 for the seeded sample (CDvN Propositions 5.4 and 5.9, Lemma 5.7, Notation 5.10, Corollary 5.11; `cdvn-dss` lines 1792, 1825, 1836–1859, 1860, 1868), each where the README says and supporting the use made; BHKRY (arXiv:1702.07812v3) Remark 5.1.3 and Proposition 5.1.4, pp. 71–72, for the frame dz of (2πiη²)¹².
- Library declarations opened at the pins: Tau Ceti `UpperHalfPlane.weierstrassCurve_Δ_periodPair` (TauCeti/Analysis/SpecialFunctions/Elliptic/Uniformization.lean:247) and `PeriodPair.weierstrassCurve` (same file, line 192); Mathlib `ModularForm.discriminant` (Mathlib/NumberTheory/ModularForms/Discriminant.lean:48).
- Cross-roadmap citations resolved: ModularCurvesPartII §18.2, its needs line, its contract subsection for this roadmap and its Scope, at this head; ModularCurves on `main` (no Δ section of ω^⊗12); the scopes of BordismFormalGroups, StringOrientation and GeneralAlgebraicKTheoryPartII on `main`.
- Record: against the merge base, 0 layers, headings or items removed or retitled; `Suggested.lean` is byte-identical; the folder at the live head of the pull request is identical to this head.
- Automatic checks: all passed (the only note concerns the bare Mathlib import, which is form). Elaboration of `TauCetiRoadmap/EllipticCohomology/Suggested.lean`: two `sorry` warnings (lines 52 and 63) and nothing else; the file has no section variables, and the four elaborated signatures match the README's statements.
- Dependency check: `depcheck: 27 roadmaps, 113 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Files changed outside the folder: only the 33 other folders the pull request owns and the ShortGRH index; nothing else.

Overlap check: read BordismFormalGroups, StringOrientation, GeneralAlgebraicKTheoryPartII and, for the new edge, ModularCurvesPartII. The elliptic realization, O^top and tmf/Tmf/TMF, MString, σ, and the lifts of Δ⁸, Δ³ and Δ²⁴ are owned here, as the scopes of all three defer. Δ∈H⁰(ω¹²) is owned here (Layer 1). Its value in the frame dz and the theta sections are owned by ModularCurvesPartII §18.2. This roadmap's analytic comparison runs through Tate q-expansions, without complex uniformization, and is consistent with that value.

Source independence: changed passages only: 1 passage (the added sentence) compared with 1 source (BHKRY Remark 5.1.3 and Proposition 5.1.4), no run of more than three shared words; largest share Carrick–Davies–van Nigtevecht, 27 mentions in the README; contents not compared (no layer added, removed or reordered).

Research link: Layer 1 is Deligne's computation of integral modular forms; E2–E3 the Goerss–Hopkins–Miller sheaf O^top (Goerss 2009; Lurie 2018); E4 the Carrick–Davies–van Nigtevecht descent computation (2024); E5 the Ando–Hopkins–Rezk orientation (2010). Through ModularCurvesPartII, Δ feeds BHKRY's (2017) Borcherds-product divisor computation. Rests on the README and the texts read.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
