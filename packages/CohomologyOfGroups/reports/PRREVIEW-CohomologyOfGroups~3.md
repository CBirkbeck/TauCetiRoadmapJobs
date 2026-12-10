# Review of CohomologyOfGroups (pull request #5313 at cf484cd)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 50 changed lines since `8671a3a`. The change replaces the two declared supplier gaps of 5.1 (naturality of the two-column Künneth sequence) and 8.4 (minimality of the `r`-period) with citations of SpectralSequencesAndConvergencePartII §4.5 and K3BlochGroups §5.9, which this pull request adds; both sections exist, state what 5.1 and 8.4 use under hypotheses that cover the use, and pass the computed checks below. Accepted with no finding and two small corrections, neither blocking (the gap that stays from `main`, and the scope section), with nothing left for a human to decide.

## C01 — Untouched text: the homological edge maps and five-term sequence of Layer 6 are still requested from DerivedModuleAlgebra as a declared gap

This is in the README's supplier contracts, under "From TauCetiRoadmap.DerivedModuleAlgebra" (line 2704). It is used in 6.3 (line 1386), 6.4 (line 1406), 6.7 (line 1541) and the Layer 6 Dependencies (line 1650). The edge maps `H_n(Tot C) → E²_{n,0}`, `E²_{0,n} → H_n(Tot C)` and the sequence `H₂(Tot C) → E²_{2,0} → E²_{0,1} → H₁(Tot C) → E²_{1,0} → 0` for a first-quadrant homological double complex are stated nowhere. DerivedModuleAlgebra §S.1 gives the edge morphisms and the five-term sequence only in cohomological indexing, and its "Homological form" paragraph stops at the second page and convergence. SpectralSequencesAndConvergence §3.6 and SpectralSequencesAndConvergencePartII §1.3(a′) are also cohomological and first-quadrant only. Reindexing a homological first-quadrant complex lands in the third quadrant, so neither applies directly.

The text is on `main` and this change does not touch it, so this remark does not block. The same repair as for the two gaps this pull request closes would work. State the statement in DerivedModuleAlgebra as a new section at the end of Layer 1, the layer that holds §S.1. Derive it from §S.1's homological form by the argument §S.1 gives in cohomological indexing: no `d_r` with `r ≥ 2` leaves `E_{n,0}` or enters `E_{0,n}`. Then cite that section from 6.3, 6.4 and 6.7 instead of the token. This can be done here or in a separate pull request.

## C02 — The scope paragraph on K3BlochGroups does not name §5.9, which now carries the comparison of periods that 8.4 relies on

The change updates the scope paragraph on SpectralSequencesAndConvergencePartII to name §4.5 (lines 2257–2260). It does not update the matching paragraph on K3BlochGroups (lines 2311–2321). That paragraph still lists only what §5.2 owns and says that 8.4 "compares the period with §5.2's". After this change the comparison goes through K3BlochGroups §5.9. The 8.4 text (lines 2068–2070, 2082) and the supplier contracts (lines 2835–2842) say so, but the scope section does not. A reader who looks only at the scope section to see what is owned elsewhere will not find §5.9. One clause would fix it, for example "…and Swan's theorem on `r`-periods, and §5.9 that this period is the least `d ≥ 2` with `H_{d−1}(G, ℤ_(r))` cyclic of order `|G|_r`".

## Verified sound

| Statement | Instances tried | Computed left side | Computed right side | Result | Change |
| --- | --- | --- | --- | --- | --- |
| 5.1 naturality, through SSACPartII §4.5 | `k = ℤ`, `(ℤ/4, ℤ) → (ℤ/2, ℤ)` by reduction, `H = ℤ/2`, `n = 3` | upper: tensor `ℤ/2 ⊕ ℤ/4`, Tor `Tor₁(ℤ/4, ℤ/2) = ℤ/2`, middle order 16 | lower: tensor `(ℤ/2)²`, Tor `ℤ/2`, middle `(ℤ/2)³`, order 8; Tor map `ℤ/4[2] = {0,2} → ℤ/2[2]` is `0` | Morphism of sequences well defined; orders exact on both rows | — |
| SSACPartII §4.5 Check, "middle map not determined by the outer ones" | `K = (ℤ →2 ℤ)` in degrees −1, 0; `K′ = ℤ/2[1]`; `L = ℤ/2`; `n = −1` | `H(f) = 0` (`H^{−1}K = 0`, `H^0K′ = 0`); upper row `0 → 0 → ℤ/2 → ℤ/2 → 0` | lower row `0 → ℤ/2 → ℤ/2 → 0 → 0`; lift by identity in degree −1 gives middle map identity of `ℤ/2` | Check true; it excludes a natural splitting | — |
| Contract item §4.5 against §4.5 | Hypotheses: `Tor_{≥2} = 0`, bounded-above `K, K′, L, L′`, chain maps | 5.1 needs `k` of global dimension ≤ 1, ℕ-indexed chains read in degrees ≤ 0 | §4.5: any commutative `R` with `Tor_{≥2} = 0`, all four complexes bounded above, no flatness | Covers the use, including the flat-`N` exchange route | — |
| K3BlochGroups §5.9 (8.4's comparison), cyclic, odd `r` | `S₃`, `r = 3`, `d = 2,…,8` | `d₃ = 2·|S₃/A₃| = 4`; property iff `4 ∣ d` | `H₁ = 0`, `H₃ = ℤ/3`, `H₅ = 0`, `H₇ = ℤ/3` (3-parts of `ℤ/2, ℤ/6, ℤ/2, ℤ/6`) | Agree; least `d = 4` | — |
| §5.9, cyclic, nontrivial `E` | `C₇ ⋊ C₃` (action `x ↦ x²`), `r = 7` | `e = 3`, `d₇ = 6` | `2¹ = 2`, `2² = 4 ≢ 1`, `2³ = 8 ≡ 1 mod 7`: `H₁, H₃` have 7-part `0`, `H₅ = ℤ/7` | Agree | — |
| §5.9, cyclic Sylow at `r = 2` | `S₃`, `r = 2`; dicyclic group of order 12 | `e = 1` (`Aut(C_{2^m})` a 2-group), `d₂ = 2` | `H₁(S₃) = ℤ/2`, 2-parts of `H₃, H₅` are `ℤ/2`; `Dic₃^{ab} = ℤ/4 = |G|₂` | Agree | — |
| §5.9, generalised quaternion | `G = Q₈`, `r = 2` | `d₂ = 4` | `H₁ = (ℤ/2)²` not cyclic, `H₂ = 0`, `H₃ = ℤ/8`; `H₅ = (ℤ/2)²`, `H₇ = ℤ/8` | Agree; property iff `4 ∣ d` | — |
| 8.4 against §5.9 | `G = ℤ/6`, `p = 3`; `G = ℤ/2`, `p = 3` | 8.4: cyclic, so 3-period `2`; for `p ∤ |G|` the least `d` would be `1` | §5.9: `N = C = G`, `d₃ = 2`, `H₁(ℤ/6, ℤ_(3)) = ℤ/3`; §5.9 assumes `r ∣ |G|` | Agree; hypotheses aligned with 8.4's Check | — |
| Contract item §5.9, S₃ witness | `S₃`, `r = 3`, `d = 4, 8` | contract: `H₁ = 0`, `H₃ = H₇ = ℤ/3` | integral `H₃ = H₇ = ℤ/6` (dual of `H⁴ = H⁸ = ℤ/6`) | True | — |
| 6.7 homological five-term sequence (C01) | `G = S₃`, `N = A₃` | `H₂(S₃) = 0 → H₂(C₂) = 0 → H₁(A₃)_{C₂} = ℤ/3/(2·ℤ/3) = 0` | `→ H₁(S₃) = ℤ/2 ≅ H₁(C₂) = ℤ/2 → 0` | Exact; the requested statement holds on the instance | — |
| 5.3 (cites 5.1; seeded sample) | HS53 Ch. II §1, p. 118; Loh19 Outlook 3.2.26, p. 138 | README: normalized representatives; "mentions … under a finiteness assumption" | HS53 line 368–370 defines normalized cochains on printed p. 118; Loh19 line 5985 on p. 138 | Locators correct | — |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 5.1 | SpectralSequencesAndConvergencePartII §4.3 | yes, main | yes: two-column sequence, edge map the cross product, abutment `Tot(K ⊗ L)` for flat `K` | citation unchanged |
| 5.1 | SpectralSequencesAndConvergencePartII §4.5 | yes, added by this pull request | yes: morphism of two-column sequences for chain maps of bounded-above complexes when `Tor_{≥2} = 0` | covers `k` of global dimension ≤ 1 |
| 5.1 | InductionRestrictionPartII RS.6.8 | yes, main | yes: degree-two Künneth comparison (`multiplier_prod_abelian`) | for the comparison bullet only |
| 8.4 | K3BlochGroups §5.2 | yes, main | yes: `finiteGroup_homologyDuality`, `finiteGroup_period_fromSylow` | |
| 8.4 | K3BlochGroups §5.9 | yes, added by this pull request | yes: least `d ≥ 2` with `H_{d−1}(G, ℤ_(r))` cyclic of order `|G|_r` is `d_r`; the others are its multiples | same hypotheses as 8.4's Swan clause |
| Layer 5 Dependencies | SpectralSequencesAndConvergencePartII §§4.3, 4.5 | yes | yes | |
| Layer 8 Dependencies | K3BlochGroups §§5.2, 5.9 | yes | yes | |
| Scope and ownership | SpectralSequencesAndConvergencePartII §4.5 | yes | yes | |
| Exact supplier contracts | SpectralSequencesAndConvergencePartII §4.5 | yes | yes, restates §4.5 with its hypotheses | |
| Exact supplier contracts | K3BlochGroups §5.9 | yes | yes, restates §5.9 with its hypotheses | |

- Earlier findings: the previous review of this folder, of the pull request that added it, raised none. Merge base against head: 8 layers kept with their titles, 0 headings or Lean declarations changed. The two removed lines are the two contract bullets now replaced by citations. No supplier was added or dropped.
- Source locators checked against the text: 11. Loh19: Thm. 3.2.22, p. 135; Cor. 3.2.23 and its proof, p. 136; Example 3.2.25, pp. 137–138; Outlook 3.2.26, p. 138 (lines 5854–5990). Hutchinson13: the `ℓ`-period, Thm. 3.1 and Cor. 3.3, all p. 12 (lines 494–520). MilneCFT: Ch. II Prop. 3.4 and Remark 3.5, p. 81 (lines 3787–3817). HS53: Ch. II §1, p. 118 (lines 352–379).
- Library declarations opened at the pins: Mathlib `Sylow.conj_eq_normalizer_conj_of_mem` (`Mathlib/GroupTheory/Sylow.lean`), whose commutative Sylow hypothesis fits §5.9's use. Tau Ceti `HomologicalComplex.homologyKunnethShortComplexMap` (`TauCeti/Algebra/Homology/Monoidal/Homology/Kunneth/Sequence/Basic.lean`).
- Cross-roadmap citations resolved: 10 rows above, on `main` (`8671a3a`) or at this head. No open pull request drops an id this README cites, and none changes this roadmap.
- Automatic checks: the worker's checks all passed. A rerun at this head gives the same, except as set aside below. The only note is the inherited gap of C01.
- Dependency check: `depcheck: 30 roadmaps, 150 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/CohomologyOfGroups/Suggested.lean` gives 14 `sorry` warnings and nothing else. The file is unchanged since the merge base, so the one-tactic probe and the downstream-use check, which this change cannot affect, were not run again.
- Ownership: the naturality of the two-column Künneth sequence is owned by SpectralSequencesAndConvergencePartII §4.5, and the minimality of the `r`-period by K3BlochGroups §5.9. A search of `main` and the open heads found no other roadmap stating either. HomologicalStabilityOfGeneralLinearGroups uses a natural Künneth sequence for products of groups without owning one.

Overlap check: read FinitenessAndDualityOfGroups, SpectralSequencesAndConvergencePartII, ProfiniteCohomology and ArithmeticGaloisDuality. The two objects the change hands out are owned by SpectralSequencesAndConvergencePartII (§4.5) and K3BlochGroups (§5.9), both earlier and both on `main`. FinitenessAndDualityOfGroups is a consumer, and its "Swan's theorem" is the rank theorem for projective modules, not the period theorem. Nothing else is shared.

Source independence: changed passages only; 5 passages compared with 2 sources (Loh19 Thm. 3.2.22, lines 5854–5866; Hutchinson13 p. 12, lines 494–504), at most 3 consecutive words shared ("but not naturally", "the 2-period is", forced by the mathematics). Largest share HS53, 32 of 101 source mentions. The diff adds, removes or reorders no layer, so the arrangement was not compared again.

Research link: Layer 6 is the Hochschild–Serre theory of group extensions (HS53, 1953). Layer 8's periods are Swan's (1960), which Hutchinson (2013, Thm. 3.1, p. 12) uses to compute the 2-primary homology of `SL₂(𝔽_q)` for his Bloch–Wigner complex. Based on the README overview and Hutchinson13 §3.

## Not verifiable

- Brown82 and CE56 (settled as uncertified) and SwanPPeriod60 (settled as waived): no changed passage relies on them alone. Swan's theorem in 8.4 was checked through Hutchinson13 Thm. 3.1, which restates it.
- Seeded-sample targets 2.2, 3.1, 3.2, 3.4–3.6, 4.1, 4.3, 4.4, 5.4, 6.4, 6.5, 6.7 and 6.9 lie outside the changed and affected text and were not re-read. 5.4's locator is Brown82 Ch. V, which is uncertified.

Automatic checks set aside as false positives: a rerun of the checks that was not told the pull request's other folders reported the consumer edits in RefinedTraceMethodsPartII and SymplecticReidemeisterTorsionModSquares as changes outside the folder. Both folders belong to this pull request and have reviews of their own.

## Source issues

- **Misprint** in Hutchinson13 at the proof of Cor. 3.3, p. 12: the proof gives the degrees of the nonzero 2-primary homology as `k ≡ 3` modulo 3; it should be modulo 4, as the statement of Cor. 3.3 says; affects nothing.
- **Misprint** in Loh19 at Example 3.2.25, p. 138: the closing display writes integral coefficients on the left and the `n`-th power of `𝔽_p` on the right; it should be `H_n(ℤ/p × ℤ/p; 𝔽_p) ≅ 𝔽_p^{n+1}`, the sum over `j = 0, …, n`; affects nothing (the README's Check of 5.1 states `n + 1`).

## For the human reviewers

- none
