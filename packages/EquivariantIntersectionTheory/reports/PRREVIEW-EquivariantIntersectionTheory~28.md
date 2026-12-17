# Review of EquivariantIntersectionTheory (pull request #6706 at 9dacfd1)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 168 changed lines since `2eed295`. Accepted: no finding, no small correction and no format note. The previous finding is repaired: §1.5 and the lines that went with it are no longer in the folder, so ProjectiveModelsAndPeriodBoundsOnShimuraVarieties §9.1 stays the only owner of Kempf's descent lemma. The 25 Tau Ceti declarations on the five new `*In Tau Ceti:*` lines of Layer 0 elaborate at the pin with statements that cover the README's, the new list of downstream consumers matches the seven roadmaps on main that cite this one, and `Suggested.lean` correctly states nothing. Nothing is left for a human to decide.

## Previous findings

- R01 (two owners of Kempf's descent lemma): repaired, by the second of the two offered repairs. The README has no §1.5 and no mention of Alper, Drezet–Narasimhan or SchemeAndStackFoundations §§1.17 and 1.23; the consumers sentence reads "ProjectiveModelsAndPeriodBoundsOnShimuraVarieties, §1.1", which is what that roadmap's Dependencies and supplier contract cite on main; the description says where §1.5 goes.
- C01 (the docstring's clause on the quotient `X/G`): settled, the clause left with §1.5.
- C02 (the record line of 0.5): repaired. The line ends "and `TauCeti.homogeneousUnitDegrees_awayGrading_depressedDiscr` (the degrees `m (m − 1) ℤ`, under the same hypotheses)".
- N01 (Checks of §1.5): settled, the section is not in this part.
- N02 (the docstring's opening): repaired. It now reads "It states none: Tau Ceti proves those of Layer 0 … and those of Layers 1–3 are not statable at the pins."

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 0.1 record line (7 names) | `k[t]`; `k[t, t⁻¹]`; `#check` at pin | `k[t]`: group `0`, `A(d) ≅ A(e)` iff `d = e`; `k[t, t⁻¹]`: group `ℤ`, `t^{e−d}` maps `𝒜(n+d)` onto `𝒜(n+e)`; library: `d − e ∈ H ↔ ∃ φ` | agree | none |
| 0.1, `eq_map_mulLeft_of_isUnit_mem` | pin signature | `ℳ n = map (mulLeft u) (𝒜 (n − c))` under `GradedAlgebra 𝒜`, `Decomposition ℳ`, `GradedSMul 𝒜 ℳ` | README's formula | none |
| 0.2 record line (3 names) | zero ring; `k[ε]/(ε²)`; `k × k` | zero ring: `0 = C 0 · T n`, `0` a unit; `1 + εt` unit, excluded by `NoZeroDivisors`; `k × k` graded with `(1,0)`, `(0,1)` in degrees `0, 1`: no homogeneous unit, spectrum disconnected | parentheticals exact | none |
| 0.3 record line (4 names) | `k[t]`, `f = t` | `isInternal_awayGrading : IsInternal (awayGrading 𝒜 hf)`; `awayGradingZeroEquiv : Away 𝒜 f ≃+* awayGrading 𝒜 hf 0`; `t⁻¹` in degree `−1` | README's names and maps | none |
| 0.4 record line (3 names) | `f = x`, weight `2`; `f = x²`; `f = xy`, weights `2, 3`; zero ring | `2ℤ`; `x²` not prime, group `ℤ`; closure of `{2, 3}` is `ℤ`; `⊥` statement carries `Nontrivial R` | cover the three statements | none |
| 0.5 record line (8 names) | `m = 2, 3`; char `2`, `3` | `−4X₀`, weight `2 = 2·1`; `−4X₀³ − 27X₁²`, weights `3·2 = 2·3 = 6`; char `2`: `2 = 0` excluded; char `3`, `m = 3`: `m` not a unit, excluded | hypotheses match the Checks | none |
| 0.5, `homogeneousUnitDegrees_awayGrading_depressedDiscr` | `ℚ[a₂]_{a₂}`; `m = 3` | units `c a₂ⁿ` of degree `2n`: `2ℤ = m(m−1)ℤ`; `m = 3`: `zmultiples 6` | proves 0.5's last sentence | none |
| Downstream consumers | 7 citing roadmaps on main | AbelianSchemes… §§1.1, 1.4; GroupSchemesOverABase 1.1, 1.3; Motivic… §§2.1–2.3, 3.3; ProjectiveModels… contract §1.1; StableReductionPartII §§1.4, 2.1, 2.2, 2.4; VFC PartII §§2.1–2.2; VFC names the owner | every entry matches | none |
| Docstring, Layers 1–3 not statable | pin searched by object | `CategoryTheory.Over.actionQuotient` and `Chow.ChowGroup` present; no linearised sheaves, no quasi-coherent modules on a stack, no Chern classes or Gysin maps on `ChowGroup`, no `M_{1,1}` | reasons true at the pin | none |
| `Suggested.lean`, 15 declarations removed | merge-base file against pin | each removed theorem has a proved Tau Ceti form at least as general (`CommSemiring`, any `AddCommGroup` of degrees, domain with `2 ≠ 0`) | removal follows the record rule | none |
| Overview, sentence on Lean dropped | head file | the file declares nothing, so "also stated, unproved, in Lean" would be false | deletion correct | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.3 | AlgebraicVectorBundles L2A | yes, on main | yes | citation unchanged by this pull request; that README maps L2A to its Layer 4 and to Tau Ceti's graded-algebra files |

- Downstream use: this is a review of a change; the statements the roadmap exists for (`Pic [X/G] ≅ Pic^G(X)`, `Pic M_{1,1} ≅ ℤ/12`) lie in untouched Layers 1–3 and were not re-derived.
- Source locators checked against the text: 0. The changed passages cite no source; of the seeded sample, 0.1, 0.3 and 0.4 fall in the change and carry no locator, and the other twelve targets lie in untouched text.
- Library declarations opened at the pin: 27, all elaborated with `#check` (the 25 on the record lines, `CategoryTheory.Over.actionQuotient`, `TauCeti.AlgebraicGeometry.Chow.ChowGroup`).
- Cross-roadmap citations resolved: the seven roadmaps on main that cite this one, each read at its citing lines; SchemeAndStackFoundations §§1.13, 1.21, 1.22, 4.15, 5.1, 5.3–5.6 by heading; AlgebraicVectorBundles L2A.
- Dependency check, verbatim: `depcheck: 39 roadmaps, 145 edges, 0 problem(s)`.
- Automatic checks at this head: all pass. Elaboration of `Suggested.lean`: no error, no warning (it declares nothing). One-tactic probe: nothing to probe.
- Record check against the merge base: the headings of the two READMEs are identical; no layer or item is removed; 0.2–0.4 rename or drop Lean names in prose and keep every statement.
- Pull request text: the sentences on this roadmap (no new section, record lines, consumers list, `Suggested.lean` stating no theorem, §1.5 left to the other part) all hold at this head. No file outside the pull request's own folders changes.

Overlap check: read VirtualFundamentalClassPartII, VirtualFundamentalClass, MotivicStructuresInModuliOfCurves, WeightedBlowUps, SchemeAndStackFoundations, and ProjectiveModelsAndPeriodBoundsOnShimuraVarieties; nothing shared. The integral Edidin–Graham groups are owned here, as VirtualFundamentalClass says; Kempf's descent for finite quotients is owned by ProjectiveModelsAndPeriodBoundsOnShimuraVarieties §9.1 alone at this head. The other open pull request that changes this folder conflicts with this one in both files; the description states that whichever merges second is rebased on the first.

Source independence: changed passages only. 7 passages compared (the five record lines, the consumers sentence, the module docstring) with 0 sources: none of them cites or paraphrases a source. Largest share: Edidin–Graham 1998, 9 of about 29 source mentions in the layers. The arrangement was not compared, since no layer is added, removed or reordered.

Research link: Layers 2–3 build the equivariant Chow groups of Edidin–Graham 1998, which Arsie–Vistoli 2004 and Edidin–Hu use for stacks of hyperelliptic curves, and recover `Pic M_{1,1} = ℤ/12` (Mumford 1965; Fulton–Olsson 2010). This rests on the README and its sources.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
