# Review of SieveMethodsAndPrimePatterns (pull request #8422 at 9924448)
**Verdict:** accepted

**Summary.** An incremental re-review of the 22 lines changed in §0.12 since `3406cbf`. The three small corrections of the previous review are repaired, and correctly: the Check on the basis (1,0),(1,1) now calls 1+√2 the bound Σ_j‖b_j‖ and gives the supremum √5 beside it, the norm bound cites Mathlib's `ZSpan.norm_fract_le` and `ZSpan.fract_eq_self`, and the covering bound is stated, in the README and in Lean, without the measurability of T (proved again at the pins in that form). The title and description agree with this head. Accepted with no findings and no small corrections; two format notes carried from the previous review, neither blocking; one licence question stays with the human reviewers.

## N01 — §0.12 could name the pinned Tau Ceti count by cells

Tau Ceti `TauCeti.abs_ncard_inter_mul_sub_measureReal_le` (`TauCeti/NumberTheory/GeometryOfNumbers/LatticePointCount.lean`) counts lattice points by the cells of a fundamental domain. A sentence after the lattice tiles would tell an implementer where that argument exists and that the public theorem is another statement (lattices only, a frontier term in place of the ball conditions).

## N02 — Downstream consumers does not name the roadmap that uses §0.12

PressureLawsAndTaggedPacketsPartIV uses §0.12 in its 4.8(a). One entry under Downstream consumers, like the GeometryOfNumbersAndQuadraticArithmetic entry for §0.11a (line 4037), would record it.

## Previous findings

The previous report had no finding (R); its small corrections and format notes are accounted for here.

- C01 — repaired: "the bound ρ=Σ_j‖b_j‖ is 1+√2 for the Euclidean norm, above √5, the supremum of the norms of its points" (line 947).
- C02 — repaired: the sketch cites "Mathlib `ZSpan.norm_fract_le`, carried to the parallelepiped by `ZSpan.fract_eq_self`" (line 942), and the *Needs:* line names both.
- C03 — repaired: `hT` is gone from `measure_le_card_mul_of_tiling`; the README's second bound reads "T measurable or not" and the first "when T is measurable" (lines 935–936).
- N01 — not repaired: no sentence names the Tau Ceti count; written again above.
- N02 — not repaired: Downstream consumers has no entry for §0.12; written again above.

## Verified sound

**Adversarial table** (statements the diff changes)

| Statement | Instances | Values computed | Result |
|---|---|---|---|
| §0.12 covering bound without measurability; Lean `measure_le_card_mul_of_tiling` | ℤ⊂ℝ, T=[0,1), ρ=1, B=[0,N]; B={1/2}; B=∅, s=∅; T non-measurable | N≤N+3; indices {0,1}: 0≤2; 0≤0; proof uses only monotonicity, finite subadditivity and translation invariance of the outer measure | true; proved in scratch at the pins from the head's signature (`measure_mono`, `measure_biUnion_finset_le`, `measure_preimage_add`), no error |
| §0.12 packing bound, now "when T is measurable"; Lean `card_mul_measure_le_of_tiling` (unchanged) | T=[0,1), B=[0,N], N=2, 5; T=[0,2) | 1≤2, 4≤5; 4·2=8>7 without uniqueness | true; README clause and Lean hypothesis `hT` agree |
| Check 2: ρ=Σ‖b_j‖=1+√2 above √5 | tile {(t+u,u): 0≤t,u<1} | ‖(1,0)‖+‖(1,1)‖=1+1.4142=2.4142; sup ‖(t+u,u)‖=‖(2,1)‖=√5≈2.2361, not attained | true: 2.2361<2.4142 |
| Lattice-tile norm bound by `ZSpan.norm_fract_le` and `ZSpan.fract_eq_self` | ℤ⊂ℝ, b=1; the ℤ² basis above | [0,1): norms <1≤1; norms <√5≤1+√2 | true: `fract_eq_self` gives fract b x = x on the fundamental domain, `norm_fract_le` gives ‖fract b m‖≤Σ‖b i‖ (needs a solid norm on the scalars; ℝ has it), as in `ZSpan.fundamentalDomain_isBounded` |
| standing sentence: "T⊆E a set", vol(A) outer measure | T=∅; ρ<0 | no index for y=0 in either case | each contradicts the unique-index hypothesis; the sentence no longer assumes measurability, and each bound states its own |
| consumer PressureLawsAndTaggedPacketsPartIV 4.8(a) and its contract entry | x_g=e(g), T measurable | its two bounds are §0.12's; its contract assumes a measurable T for both | still covered: the head's covering bound assumes less |

The rows for the untouched statements stand as in the previous review, of `3406cbf`.

**Citations of the changed section**

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.12 | no roadmap (its *Needs:* names Mathlib only) | — | — | eight Mathlib names, all at the pin |

- Library opened at the pin: Mathlib `ZSpan.fract_eq_self`, `ZSpan.norm_fract_le`, `ZSpan.fundamentalDomain_isBounded` (`Mathlib/Algebra/Module/ZLattice/Basic.lean`); `measure_preimage_add`, `measure_biUnion_finset_le`, `measure_mono` through the scratch proof.
- Dependency check: `depcheck: 128 roadmaps, 603 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 5006ff29e224 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `TauCetiRoadmap/SieveMethodsAndPrimePatterns/Suggested.lean`: 45 `declaration uses sorry` warnings, nothing else. The changed signature matches the README clause (no measurability, `∃! g, y - x g ∈ T`, outer measure of an arbitrary B).
- The automatic checks: every check passed at this head; none set aside.
- The seeded sample has no target inside the changed text; §0.12 cites no source locator. No layer, heading or declaration is added or removed since `3406cbf`; no fingerprint of the folder changes against the base; nothing changed outside the three folders of the pull request.
- Pull request's text: the title names the roadmap the pull request adds; the description names SieveMethodsAndPrimePatterns §0.12 as a supplier addition at the end of its layer with its Lean statements at the end of the file, and says nothing else changes in the folder; the head bears each out (49 added lines, one heading, two declarations, against the base).
- Overlaps: the other open pull request that changes this roadmap merges cleanly with this one; no cited id dropped, no id added twice.
- Filed text: none found.

Overlap check: read AnalyticNumberTheoryPartI, PrimeDetectingSieves, ExplicitCharacterSumsAndSieves; nothing shared (as in the previous review; the change adds no object).

Source independence: changed passages only. 4 changed passages of §0.12 (the standing sentence, the two proof sketches, the second Check, the covering docstring) compared with 2 texts, Mathlib's `ZLattice/Basic.lean` and Tau Ceti's `LatticePointCount.lean`; none shared. Largest share MAYNARD-2015, 35 of 254 linked locators; the change adds none. Arrangement not compared: no layer added, removed or reordered.

Research link: Layer 3 is the Bombieri–Vinogradov theorem, Layer 4 Maynard's bounded gaps (Maynard 2015), Layer 5 Chen's theorem (Chen 1973) and joint spins (Friedlander–Iwaniec–Mazur–Rubin 2013; Koymans–Milovic 2021); §0.12 feeds the lattice-point counts of PressureLawsAndTaggedPacketsPartIV 4.8(a). Rests on the README's summary and references.

Scope: in scope by a maintainers' decision — decision 1 (“Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments”) meets the published-mathematics test for the added §0.12, whose bounds are card_upper and card_lower of the OpenAI collection's Analytic/Tiling.lean at 25d68c0; no refereed source I opened states them. Field: mathematics; no cited author is the pull request's author; headlines refereed (Maynard, Annals of Mathematics 181 (2015)).

## Not verifiable

- A refereed statement of the two bounds of §0.12: none was legally readable here (as in the previous review).

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- **Licence:** the two Lean statements of §0.12 (`TauCetiRoadmap/SieveMethodsAndPrimePatterns/Suggested.lean`) have the content and the tiling hypothesis of `card_upper` and `card_lower` in the OpenAI collection's `Analytic/Tiling.lean` at 25d68c0, under other names and binders. That collection's licence was not read.
