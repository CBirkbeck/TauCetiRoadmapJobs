# Review of SieveMethodsAndPrimePatterns (pull request #8422 at 3406cbf)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 49 changed lines since `5006ff2`. The change adds §0.12, packing and covering counts by a tile, with two Lean declarations. Both statements were proved in Lean at the pins, the three Checks were recomputed, the Mathlib names it cites were opened, and Mathlib, Tau Ceti and the roadmaps were searched for an existing statement of these counts: the section is true, general and stated nowhere else. Accepted with no findings, two small corrections (in a Check, the value 1+√2 is the bound Σ‖b_j‖ rather than the radius of the parallelepiped; a norm bound that Mathlib states is derived in the proof sketch instead of cited) and two format notes, none blocking; one licence question is left for the human reviewers.

## C01 — In the second Check of §0.12 the value 1+√2 is the bound Σ_j‖b_j‖, not the radius of the parallelepiped

The Check (line 947) says the parallelepiped's "radius is 1+√2 for the Euclidean norm". A reader who takes "radius" to mean the smallest ball about 0 that contains the tile gets the wrong number. The tile spanned by (1,0) and (1,1) is {(t+u, u) : 0≤t,u<1}. Its points have Euclidean norm below ‖(2,1)‖ = √5 ≈ 2.236, while 1+√2 ≈ 2.414. Suggested wording: "the bound ρ=Σ_j‖b_j‖ is 1+√2 for the Euclidean norm, above √5, the largest distance from 0 to a point of the closed parallelepiped". This would also show that the ball need not be tight.

## C02 — The norm bound on the half-open parallelepiped is Mathlib's `ZSpan.norm_fract_le`, but the proof sketch derives it instead of citing it

The proof sketch of the lattice tiles (line 942) proves that Σ_j t_jb_j with every t_j∈[0,1) has norm at most Σ_j‖b_j‖. At the pin Mathlib states this as `ZSpan.norm_fract_le` (‖fract b m‖ ≤ Σ_i‖b i‖). `ZSpan.fract_eq_self` turns that into the bound on `ZSpan.fundamentalDomain`, exactly as Mathlib's own `ZSpan.fundamentalDomain_isBounded` does. Naming these two in the sketch and on the *Needs:* line (line 950) would point an implementer to the library.

## N01 — §0.12 could name the pinned Tau Ceti count by cells

Tau Ceti `TauCeti.abs_ncard_inter_mul_sub_measureReal_le` (`TauCeti/NumberTheory/GeometryOfNumbers/LatticePointCount.lean`) counts lattice points by the cells of a fundamental domain. Its proof contains the lattice case of both bounds, in cell form, in a private lemma. One sentence after the lattice tiles would tell an implementer where that argument already exists. It would also say that the Tau Ceti theorem is a different statement (lattices only, and a frontier term where §0.12 has ball conditions).

## N02 — Downstream consumers does not name the roadmap that uses §0.12

PressureLawsAndTaggedPacketsPartIV uses §0.12 in its 4.8(a) and lists it in its supplier contracts. One entry under Downstream consumers (from line 4031) would record that, in the same way that the GeometryOfNumbersAndQuadraticArithmetic entry records §0.11a.

## Verified sound

**Adversarial table**

| Statement | Instances | Values computed | Result |
|---|---|---|---|
| §0.12 packing bound; Lean `card_mul_measure_le_of_tiling` | ℤ⊂ℝ, T=[0,1), ρ=1, B=[0,N]; s=∅; counting measure (vol T=∞); T=[0,2) | (N−1)·1≤N; 0≤vol B; ∞≤∞ since B⊇x_g+T; 4·2=8>7 without uniqueness | true; proved in Lean at the pins from `measure_biUnion_finset` and `measure_preimage_add` |
| §0.12 covering bound; Lean `measure_le_card_mul_of_tiling` | B=[0,N]; B={1/2}; B=∅, s=∅; counting measure | N≤N+3; 0≤2 (g=0,1); 0≤0; vol B≤#s·∞ | true; proved in Lean at the pins, needs no measurability of T |
| standing tile hypotheses | ρ<0; x not injective; T=∅ | closedBall(0,ρ)=∅ forces T=∅, no index exists; x_g=x_h, g≠h gives two indices | the tiling hypothesis excludes all three; #s counts distinct tiles |
| lattice tiles: vol(T)=covolume, parallelepiped with ρ=Σ‖b_j‖ | ℤ², basis (1,0),(1,1); dimension 0 | area \|det\|=1=covol(ℤ²); sup norm √5≤1+√2; E={0}: T={0}, ρ=0 | true (Mathlib `covolume_eq_measure_fundamentalDomain`, `exist_unique_vadd_mem_fundamentalDomain`) |
| Check 1 | N=2, 5 | ball condition: g=1..N−1 (1; 4); within 1: −1..N+1 (5; 8); all N+1 points: 3≤2, 6≤5 false | true as written |
| Check 2 | Euclidean norm | 1+√2≈2.414 vs farthest point √5≈2.236 | true for ρ; "radius" ambiguous (C01) |
| Check 3 | T=[0,2), ρ=2, B=[0,7] | y∈g+[0,2) for g∈(y−2,y]: 2 integers; balls in B: g=2..5; 8≤7 false | true |
| consumer PressureLawsAndTaggedPacketsPartIV 4.8(a) | e:G→E, Lebesgue measure, ρ≥1 | its hypotheses are an instance of §0.12's (Lebesgue measure is translation-invariant) | §0.12 covers the use |

**Citations of the changed section**

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.12 | no roadmap (its *Needs:* cites only Mathlib) | — | — | six Mathlib names, all present at the pin |
| PressureLawsAndTaggedPacketsPartIV 4.8(a) (consumer) | SieveMethodsAndPrimePatterns §0.12 | yes, at this head | yes: both bounds with x_g=e(g) | its supplier-contract entry restates §0.12 accurately |

- Previous findings: the previous review (of another pull request's head) had none, so nothing needed repair. Its two format notes concern untouched text.
- The change: §0.12 is inserted after §0.11a and before Layer 0's closing subsections, and two declarations are added at the end of `Suggested.lean`. All six layers of the merge-base README keep their ids and titles; no list line was added; the added lines contain no hidden characters, links or HTML.
- Dependency check: `depcheck: 108 roadmaps, 493 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 5006ff29e224`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/SieveMethodsAndPrimePatterns/Suggested.lean` gives 45 `declaration uses sorry` warnings (43 before the change, plus 2) and nothing else. The elaborated types of both new declarations match the README clause by clause.
- Probe: both statements were proved in about 25 lines each. `simp` makes no progress, and `exact?` finds no library lemma, so neither statement is padding.
- Library opened at the pin: Mathlib `measure_biUnion_finset` (MeasureTheory/Measure/Basic.lean:150), `measure_biUnion_finset_le` (MeasureTheory/OuterMeasure/Basic.lean:78), `Measure.IsAddLeftInvariant` (MeasureTheory/Group/Defs.lean:71), `ZLattice.covolume_eq_measure_fundamentalDomain` (Algebra/Module/ZLattice/Covolume.lean:84), and `ZSpan.fundamentalDomain`, `isAddFundamentalDomain`, `exist_unique_vadd_mem_fundamentalDomain`, `norm_fract_le`, `fract_eq_self` (ZLattice/Basic.lean:93, 352, 259, 213, 191). Tau Ceti: LatticePointCount.lean, read in full.
- Automatic checks: the worker's run passed every check. My own run of the full gate under this roadmap's name flags only PressureLawsAndTaggedPacketsPartIV's `metadata.toml`; that folder is part of this pull request, so this is not a change outside the folder. The bare `import Mathlib` note is about form.
- Filed text: none found.

Overlap check: read AnalyticNumberTheoryPartI, ProbabilisticAndMetricNumberTheory, PrimeDetectingSieves, ExplicitCharacterSumsAndSieves and GeometryOfNumbersAndQuadraticArithmetic (whose §4.4 packing and covering radii are different objects). None of them states a count by a tile. PressureLawsAndTaggedPackets (open) uses fundamental-domain disjointness only inside a proof route. Mathlib has only the asymptotic counts (`ZLattice.covolume.tendsto_card_div_pow` and its variants), and Tau Ceti has the lattice cell count of N01. Owner of the packing and covering counts: this roadmap (§0.12).

Source independence: changed passages only. 3 passages of §0.12 (the statement, the two proof sketches, the Lean docstrings) were compared with 1 source, the OpenAI collection's `lean/OAI/NumberTheory/RankCircuits/Analytic/Tiling.lean` at 25d68c0, which carries the two bounds (§0.12 cites no source); no wording is shared. The largest share of the README's source keys is KHAYUTIN-19, 45 of 361 mentions (MAYNARD-2015 has 43); the change adds no locator. The arrangement was not compared, since no layer is added, removed or reordered.

Research link: Layer 3 is the Bombieri–Vinogradov theorem, Layer 4 Maynard's bounded gaps (Maynard 2015), Layer 5 Chen's theorem (Chen 1973) and joint spins (Friedlander–Iwaniec–Mazur–Rubin 2013; Koymans–Milovic 2021). §0.12 feeds the lattice-point counts of PressureLawsAndTaggedPacketsPartIV 4.8(a). This rests on the README's summary and references and on the MAYNARD-2015 abstract.

Scope: in scope by a maintainers' decision — decision 1 (“Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments”) meets the published-mathematics test for the added §0.12, whose bounds are card_upper and card_lower of the OpenAI collection's Analytic/Tiling.lean at 25d68c0; no refereed source I opened states them. Field: mathematics; no cited author is the pull request's author; headlines refereed (Maynard, Annals of Mathematics 181 (2015)).

## Not verifiable

- A refereed statement of the two bounds of §0.12: HENK-02 has none, and the textbook versions (Lang's Algebraic Number Theory, Chapter VI §2, which Tau Ceti cites) are not legally readable here.
- DAVENPORT-51 and LANG-WEIL-54 (untouched text): they are cited by locator with no recorded copy, and were not requested again.
- Settled, and cited by locator only: FIMR-ERRATUM-2015, BGS-10, DFI-1997 and SCHNEIDER-11 (uncertified); CHEN-73-CN, HR-SIEVE, HR-1974, RICHERT-1969, KM-16RANK-published and KM-KERNEL-PUBLISHED (waived).

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- **Licence:** the two Lean statements of §0.12 (`TauCetiRoadmap/SieveMethodsAndPrimePatterns/Suggested.lean`) have the same content and the same tiling hypothesis as `card_upper` and `card_lower` in the OpenAI collection's `Analytic/Tiling.lean` at 25d68c0, under other names and binders. That collection's licence was not read.
