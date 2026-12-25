# Review of SieveMethodsAndPrimePatterns (pull request #8422 at 3406cbf)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 49 changed lines since `5006ff2`. The change adds §0.12, the packing and covering counts by a tile, with two Lean declarations. Both statements were proved again in Lean at the pins, the three Checks were recomputed, the Mathlib names were opened, and Mathlib, Tau Ceti and the roadmaps were searched for an existing statement: the section is true, general and stated nowhere else. Accepted with no findings, three small corrections (the value 1+√2 in a Check is the bound Σ‖b_j‖, not the radius of the parallelepiped; a norm bound that Mathlib states is derived instead of cited; the covering bound does not use the measurability of T) and two format notes, none blocking; one licence question is left for the human reviewers.

## C01 — In the second Check of §0.12 the value 1+√2 is the bound Σ_j‖b_j‖, not the radius of the parallelepiped

The Check (line 947) says the parallelepiped's "radius is 1+√2 for the Euclidean norm". A reader who takes "radius" as the smallest ball about 0 containing the tile gets another number: the tile spanned by (1,0) and (1,1) is {(t+u, u) : 0≤t,u<1}, whose points have norm below ‖(2,1)‖ = √5 ≈ 2.236, while 1+√2 ≈ 2.414. Suggested wording: "the bound ρ=Σ_j‖b_j‖ is 1+√2 for the Euclidean norm, above √5, the supremum of the norms of its points".

## C02 — The norm bound on the half-open parallelepiped is Mathlib's `ZSpan.norm_fract_le`, which the proof sketch derives instead of citing

The sketch of the lattice tiles (line 942) argues that Σ_j t_jb_j with every t_j∈[0,1) has norm at most Σ_j‖b_j‖. Mathlib at the pin states it: `ZSpan.norm_fract_le` (‖fract b m‖ ≤ Σ_i‖b i‖, `Mathlib/Algebra/Module/ZLattice/Basic.lean`), which `ZSpan.fract_eq_self` carries to the points of `ZSpan.fundamentalDomain`, as `ZSpan.fundamentalDomain_isBounded` does. Naming the two in the sketch and on the *Needs:* line (line 950) would send an implementer to the library.

## C03 — The covering bound holds for every T, so `hT : MeasurableSet T` in `measure_le_card_mul_of_tiling` is not used

The second declaration added to `Suggested.lean` carries the hypothesis that T is measurable, and the README states both bounds under it. The covering bound needs only that B lies in the union of the translates over s, and subadditivity of the outer measure: I proved the declaration at the pins with `hT` deleted (from `measure_mono`, `measure_biUnion_finset_le` and `measure_preimage_add`). The packing bound does need it. Either drop `hT` from the covering declaration and say in the README that the second bound needs no measurability, or keep the shared hypotheses for symmetry and say that in a clause.

## N01 — §0.12 could name the pinned Tau Ceti count by cells

Tau Ceti `TauCeti.abs_ncard_inter_mul_sub_measureReal_le` (`TauCeti/NumberTheory/GeometryOfNumbers/LatticePointCount.lean`) counts lattice points by the cells of a fundamental domain and proves the lattice case of both bounds, in cell form, in a private lemma. A sentence after the lattice tiles would tell an implementer where that argument exists and that the public theorem is another statement (lattices only, a frontier term in place of the ball conditions).

## N02 — Downstream consumers does not name the roadmap that uses §0.12

PressureLawsAndTaggedPacketsPartIV uses §0.12 in its 4.8(a) and lists it in its supplier contracts. One entry under Downstream consumers (from line 4031), like the GeometryOfNumbersAndQuadraticArithmetic entry for §0.11a, would record it.

## Verified sound

**Adversarial table**

| Statement | Instances | Values computed | Result |
|---|---|---|---|
| §0.12 packing bound; Lean `card_mul_measure_le_of_tiling` | ℤ⊂ℝ, T=[0,1), ρ=1, B=[0,N]; s=∅; T=[0,2) | (N−1)·1≤N; 0≤vol B; 4·2=8>7 without uniqueness | true; proved in scratch at the pins (`measure_biUnion_finset`, `measure_preimage_add`) |
| §0.12 covering bound; Lean `measure_le_card_mul_of_tiling` | B=[0,N]; B={1/2}, ρ=1; B=∅, s=∅ | N≤N+3; g∈{0,1}: 0≤2; 0≤0 | true; proved in scratch at the pins, also without `hT` (C03) |
| standing tile hypotheses | ρ<0; x_g=x_h with g≠h; T=∅ | closed ball empty, T=∅, no index for y=0; two indices for a point of x_g+T; no index | each contradicts the unique-index hypothesis, so #s counts distinct tiles |
| lattice tiles: vol(T)=covolume; parallelepiped, ρ=Σ‖b_j‖ | ℤ², basis (1,0),(1,1); ℤ⊂ℝ, b=1 | area \|det\|=1=covolume; sup of norms √5≤1+√2; [0,1), length 1, ρ=1 | true (`ZLattice.covolume_eq_measure_fundamentalDomain`, `ZSpan.isAddFundamentalDomain`, `ZSpan.norm_fract_le`) |
| Check 1 | N=2, 5 | ball in B: g=1..N−1, 1≤2 and 4≤5; within 1 of B: −1..N+1, 2≤5 and 5≤8; all N+1 integers: 3≤2, 6≤5 false | true as written |
| Check 2 | Euclidean norm | 1+√2≈2.414; farthest point of the closure √5≈2.236 | true for ρ; "radius" ambiguous (C01) |
| Check 3 | T=[0,2), ρ=2, B=[0,7] | y∈g+[0,2) iff g∈(y−2,y]: two integers; balls in B: g=2..5; 8≤7 false | true |
| consumer PressureLawsAndTaggedPacketsPartIV 4.8(a) | x_g=e(g), Lebesgue measure | its two bounds are §0.12's with vol(T)=e^v; its hypothesis "every x within ρ of e(g) lies in B" is the ball condition | §0.12 covers the use |

**Citations of the changed section**

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.12 | no roadmap (its *Needs:* names Mathlib only) | — | — | six Mathlib names, all at the pin |
| PressureLawsAndTaggedPacketsPartIV 4.8(a) (consumer, this pull request) | SieveMethodsAndPrimePatterns §0.12 | yes, at this head | yes: both bounds with x_g=e(g) | its supplier-contract entry agrees with §0.12 |

- Previous review (same head): no findings to repair; its small corrections C01, C02 and notes N01, N02 stand at this head and are repeated above. The seeded sample has no target inside the changed or affected text; §0.12 cites no source locator.
- The change: §0.12 follows §0.11a, the last numbered unit of Layer 0; two whole declarations at the end of `Suggested.lean`; no list line added; all six layers of the merge-base README keep id and title; no hidden characters, links or HTML comments in the added lines; nothing changed outside the three folders of the pull request.
- Dependency check: `depcheck: 125 roadmaps, 566 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 5006ff29e224`.
- Elaboration of `TauCetiRoadmap/SieveMethodsAndPrimePatterns/Suggested.lean`: 45 `declaration uses sorry` warnings, nothing else. The two new signatures match the README clause by clause (unique index as `∃! g, y - x g ∈ T`, outer measure of an arbitrary B, `ENNReal` values).
- Probe: `simp` makes no progress on the packing statement; each statement took about 20 lines to prove, so neither is padding.
- Library opened at the pin: Mathlib `measure_biUnion_finset` (MeasureTheory/Measure/Basic.lean), `measure_biUnion_finset_le` (MeasureTheory/OuterMeasure/Basic.lean), `Measure.IsAddLeftInvariant` (MeasureTheory/Group/Defs.lean), `ZLattice.covolume_eq_measure_fundamentalDomain` (Algebra/Module/ZLattice/Covolume.lean), `ZSpan.fundamentalDomain`, `ZSpan.isAddFundamentalDomain`, `ZSpan.norm_fract_le`, `ZSpan.fundamentalDomain_isBounded`, `ZSpan.exist_unique_vadd_mem_fundamentalDomain` (ZLattice/Basic.lean); Tau Ceti LatticePointCount.lean (private `ncard_cells_mul_measureReal_bounds`, public `abs_ncard_inter_mul_sub_measureReal_le`).
- Pull request's text: the description names §0.12 as a supplier addition at the end of its layer with its Lean statements at the end of the file, which the head bears out.
- Filed text: none found.

Overlap check: read AnalyticNumberTheoryPartI, PrimeDetectingSieves, ExplicitCharacterSumsAndSieves (none has a lattice-point or tile count; the first uses fundamental domains only for hyperbolic areas); nothing shared. A search of the roadmaps on main and at the open heads finds the tile counts only in this section and in its consumer PressureLawsAndTaggedPacketsPartIV 4.8(a), which cites it; owner: this roadmap (§0.12).

Source independence: changed passages only. 3 passages of §0.12 (the statement, the two proof sketches, the Lean docstrings) compared with 2 texts, the OpenAI collection's `lean/OAI/NumberTheory/RankCircuits/Analytic/Tiling.lean` at 25d68c0 and Tau Ceti's LatticePointCount.lean; none shared. Largest share MAYNARD-2015, 35 of 254 linked locators; the change adds none. Arrangement not compared: no layer added, removed or reordered.

Research link: Layer 3 is the Bombieri–Vinogradov theorem, Layer 4 Maynard's bounded gaps (Maynard 2015), Layer 5 Chen's theorem (Chen 1973) and joint spins (Friedlander–Iwaniec–Mazur–Rubin 2013; Koymans–Milovic 2021); §0.12 feeds the lattice-point counts of PressureLawsAndTaggedPacketsPartIV 4.8(a). Rests on the README's summary and references.

Scope: in scope by a maintainers' decision — decision 1 (“Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments”) meets the published-mathematics test for the added §0.12, whose bounds are card_upper and card_lower of the OpenAI collection's Analytic/Tiling.lean at 25d68c0; no refereed source I opened states them. Field: mathematics; no cited author is the pull request's author; headlines refereed (Maynard, Annals of Mathematics 181 (2015)).

## Not verifiable

- A refereed statement of the two bounds of §0.12: HENK-02 has none, and no textbook version was legally readable here.
- Settled, and cited by locator only (untouched text): FIMR-ERRATUM-2015, BGS-10, DFI-1997 and SCHNEIDER-11 (uncertified); CHEN-73-CN, HR-SIEVE, HR-1974, RICHERT-1969, KM-16RANK-published and KM-KERNEL-PUBLISHED (waived).

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- **Licence:** the two Lean statements of §0.12 (`TauCetiRoadmap/SieveMethodsAndPrimePatterns/Suggested.lean`) have the content and the tiling hypothesis of `card_upper` and `card_lower` in the OpenAI collection's `Analytic/Tiling.lean` at 25d68c0, under other names and binders. That collection's licence was not read.
