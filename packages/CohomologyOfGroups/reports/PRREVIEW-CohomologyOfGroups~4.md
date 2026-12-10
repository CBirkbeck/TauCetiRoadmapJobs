# Review of CohomologyOfGroups (pull request #5313 at cf484cd)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 50 changed lines since `8671a3a`. The change turns the two declared supplier gaps of 5.1 (naturality of the two-column Künneth sequence) and 8.4 (minimality of the `r`-period) into citations of SpectralSequencesAndConvergencePartII §4.5 and K3BlochGroups §5.9, both added by this pull request; I read both sections, confirmed that each states what 5.1 and 8.4 use under hypotheses that cover the use, and computed instances on each side (table below). Accepted: no finding, two small corrections (the gap that stays from `main`, and a scope paragraph that does not name §5.9), no format note, and nothing left for a human to decide.

## C01 — Untouched text: Layer 6 still asks DerivedModuleAlgebra for the homological edge maps and five-term sequence as a declared gap

In the supplier contracts under "From TauCetiRoadmap.DerivedModuleAlgebra" (README line 2704), used in 6.3 (line 1386), 6.4 (line 1406), 6.7 (line 1541) and the Layer 6 Dependencies (line 1650), the edge morphisms `H_n(Tot C) → E²_{n,0}`, `E²_{0,n} → H_n(Tot C)` and the sequence `H₂(Tot C) → E²_{2,0} → E²_{0,1} → H₁(Tot C) → E²_{1,0} → 0` of a first-quadrant homological double complex are still requested rather than cited, so 6.3, 6.4 and 6.7 rest on a statement no roadmap makes. DerivedModuleAlgebra §S.1 states the edge morphisms and the five-term sequence in cohomological indexing only; its "Homological form" paragraph gives the second page, convergence and the abutment filtration.

The text is `main`'s and this change does not touch it, so it does not block. The repair is the one this pull request applies to the other two gaps: a new section at the end of DerivedModuleAlgebra Layer 1 (the layer of §S.1) stating the homological edge maps and five-term sequence, derived from §S.1's homological form and abutment filtration, cited from 6.3, 6.4 and 6.7 in place of the token. A separate pull request is fine.

## C02 — The scope paragraph on K3BlochGroups does not name §5.9, through which 8.4 now compares the periods

The change updates the scope paragraph on SpectralSequencesAndConvergencePartII to name its §4.5 (lines 2257–2260) but leaves the paragraph on K3BlochGroups (lines 2311–2321) as it was: it lists what §5.2 owns and says that 8.4 "compares the period with §5.2's". At this head the comparison is K3BlochGroups §5.9's, as 8.4 (lines 2068–2070, 2082) and the supplier contracts (lines 2835–2842) say; a reader who uses the scope section to see what is owned elsewhere does not learn that the minimality statement is. One clause repairs it, for example after "Swan's theorem on `r`-periods": "and its §5.9 that this period is the least `d ≥ 2` with `H_{d−1}(G, ℤ_(r))` cyclic of order `|G|_r`".

## Verified sound

| Statement | Instances tried | Computed on the README's side | Computed on the supplier's or source's side | Result | Change |
| --- | --- | --- | --- | --- | --- |
| 5.1, naturality through SSACPartII §4.5 | `k = ℤ`, `ℤ/2 × ℤ/2 → 1 × ℤ/2`, trivial `ℤ`, `n = 3` | upper row: tensor `H₃⊗H₀ ⊕ H₀⊗H₃ = (ℤ/2)²`, Tor `Tor₁(H₁,H₁) = ℤ/2`, middle `(ℤ/2)³` | lower row: tensor `H₀(1)⊗H₃ = ℤ/2`, Tor `0`, middle `ℤ/2`; vertical maps `(a,b) ↦ b`, onto, `ℤ/2 → 0` | morphism of exact rows; orders 8 and 2 | none |
| 5.1, same, `n = 2` | same groups | tensor `H₁⊗H₁ = ℤ/2`, Tor `0`, `H₂ = ℤ/2` (5.1's Check) | lower: `H₁(1)⊗H₁ = 0`, `H₂(ℤ/2) = 0`; all vertical maps `0` | squares commute | none |
| SSACPartII §4.5, hypotheses against 5.1's use | 5.1: `k` of global dimension ≤ 1; `C(G;M)`, `C(H;N)` ℕ-indexed, read in degrees ≤ 0; one of `M`, `N` flat | needs `Tor_{≥2} = 0`, bounded above, chain maps induced by compatible pairs | §4.5: any commutative `R` with `Tor_{≥2}^R = 0`, four bounded-above complexes, arbitrary chain maps, no flatness | covers the use, mixed flat cases included | none |
| SSACPartII §4.5 Check (middle map not determined by outer ones) | `K = (ℤ →2 ℤ)` in degrees −1, 0; `K′ = ℤ/2[1]`; `L = ℤ/2`; `n = −1` | `H^{−1}(K) = 0`, `H^0(K′) = 0`, so `H(f) = 0`; rows `0→0→ℤ/2→ℤ/2→0`, `0→ℤ/2→ℤ/2→0→0` | lift of `f` to `ℤ →2 ℤ` in degrees −2, −1 is the identity in degree −1; mod 2 it is `id` on `H^{−1} = ℤ/2` | Check true; both squares commute | none |
| 8.4 against K3BlochGroups §5.9, cyclic, odd `r` | `A₅`, `r = 5` and `r = 3` | 8.4: least `d > 0` with `Ĥ^d(A₅,ℤ)(r)` cyclic of order `r`: `Ĥ²` dual to `H₁ = 0`, `Ĥ³` to `H₂ = ℤ/2`, `Ĥ⁴` to `H₃ = ℤ/120`; so `4` | §5.9: `N(P)/C(P) = D₁₀/C₅`, resp. `S₃/C₃`, of order 2; `d_r = 4` | agree | none |
| same | `S₃`, `r = 3`, `d = 2..8` | `H₁,H₃,H₅,H₇` 3-parts `0, ℤ/3, 0, ℤ/3` | `e = |S₃/A₃| = 2`, `d₃ = 4`; property iff `4 ∣ d` | agree; contract's witness (`d = 4, 8`) true | none |
| same, nontrivial fusion | `C₇ ⋊ C₃`, `r = 7` | `a = 2`: `2, 4 ≢ 1`, `8 ≡ 1 mod 7`; invariants of `H^{2j}(C₇)` nonzero iff `3 ∣ j` | `d₇ = 2·3 = 6` | agree | none |
| same, `r = 2`, cyclic Sylow | `S₃`; `ℤ/6` | `H₁(S₃,ℤ_(2)) = ℤ/2 = ℤ/|G|₂`; `H₁(ℤ/6,ℤ_(2)) = ℤ/2` | `Aut(C_{2^m})` a 2-group and `e` odd, so `e = 1`, `d₂ = 2` | agree with 8.4's "2 for a nontrivial cyclic Sylow 2-subgroup" | none |
| same, generalised quaternion | `Q₈`; `SL₂(𝔽₃)` | `Q₈`: `H₁ = (ℤ/2)²` not cyclic, `H₂ = 0`, `H₃ = ℤ/8`; `SL₂(𝔽₃)`: `H₁(·,ℤ_(2)) = 0`, `H₃ = ℤ/24` | `d₂ = 4`; Hutchinson13 Cor. 3.3: `ℤ_(2)/q(q²−1) = ℤ/8` at `q = 3` in degrees `≡ 3 mod 4` | agree with 8.4's Checks | none |
| 8.4, definition of the `p`-period against §5.9's | `d ≥ 2`, finite `G`, `p ∣ |G|` | `Ĥ^d = H^d`, and `H^d(G,ℤ) ≅ Hom(H_{d−1}(G,ℤ), ℚ/ℤ)`; `Ĥ¹ = 0` so least `d` is ≥ 2 | §5.9 defines the `r`-period as least `d ≥ 2` with `H_{d−1}(G,ℤ_(r))` cyclic of order `|G|_r`, assumes `r ∣ |G|` | same number; same standing hypothesis | none |
| 8.4, `p ∤ |G|` Check against §5.9 | `G = ℤ/2`, `p = 3` | 8.4: least `d` is `1` | §5.9 excludes `r ∤ |G|` | no conflict | none |
| 6.7 five-term sequence (C01) | `S₃`, `N = A₃` | `H₂(S₃) = 0 → H₂(C₂) = 0 → H₁(A₃)_{C₂} = ℤ/3/2ℤ/3 = 0` | `→ H₁(S₃) = ℤ/2 → H₁(C₂) = ℤ/2 → 0` | exact on the instance | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 5.1 | SpectralSequencesAndConvergencePartII §4.3 | yes, on `main` | yes: two-column sequence when `Tor_{≥2} = 0`, cross product as edge map, abutment `Tot(K ⊗ L)` for flat bounded-above `K` | unchanged citation |
| 5.1 | SpectralSequencesAndConvergencePartII §4.5 | yes, at this head (added here, end of Layer 4) | yes: the three maps form a morphism of the two-column sequences for chain maps of bounded-above complexes | hypotheses wider than 5.1's |
| 5.1 | InductionRestrictionPartII RS.6.8 | yes, on `main` | yes, for the degree-two comparison bullet | unchanged citation |
| 8.4 | K3BlochGroups §5.2 | yes, on `main` | yes: finiteGroup_homologyDuality, finiteGroup_period_fromSylow | unchanged citation |
| 8.4 | K3BlochGroups §5.9 | yes, at this head (added here, end of Layer 5) | yes: the least `d ≥ 2` with `H_{d−1}(G,ℤ_(r))` cyclic of order `|G|_r` is `d_r`, and the others are its multiples | `r ∣ |G|`, Sylow cyclic or generalised quaternion, as in 8.4 |
| Layer 5 Dependencies | SpectralSequencesAndConvergencePartII §§4.3, 4.5 | yes | yes | |
| Layer 8 Dependencies | K3BlochGroups §§5.2, 5.9 | yes | yes | |
| Scope and ownership | SpectralSequencesAndConvergencePartII §4.5 | yes | yes | K3BlochGroups §5.9 not named there (C02) |
| Exact supplier contracts | SpectralSequencesAndConvergencePartII §4.5 | yes | yes: the item restates §4.5 with its hypotheses | |
| Exact supplier contracts | K3BlochGroups §5.9 | yes | yes: the item restates §5.9, target name finiteGroup_period_least included | |

- Earlier findings: the previous review, of this same head, raised none; its two small corrections are C01 and C02 here, both still in the text. Merge base against head: 8 layers with their ids and titles, no heading and no Lean declaration removed, added or restated; the only removed text is the two "must provide" bullets, replaced by the citations.
- Source locators checked against the text: 7. Loh19 Thm. 3.2.22, p. 135 (principal ideal domain, one flat complex, split not naturally; line 5854), Cor. 3.2.23 and its proof, p. 136 (line 5877), Example 3.2.25, pp. 137–138 (line 5960); Hutchinson13 definition of the `ℓ`-period, Thm. 3.1 and Cor. 3.3, p. 12 (lines 494–520). Of the seeded sample only 5.1 lies in changed or affected text.
- Library declarations opened at the pins: Mathlib `Sylow.conj_eq_normalizer_conj_of_mem` (`Mathlib/GroupTheory/Sylow.lean`; commutative Sylow subgroup, as §5.9 uses it); Tau Ceti `HomologicalComplex.homologyKunnethShortComplexMap` (`TauCeti/Algebra/Homology/Monoidal/Homology/Kunneth/Sequence/Basic.lean`).
- Cross-roadmap citations resolved: the 10 rows above, plus the sections the two new supplier sections rest on (SSACPartII §§1.2, 2.6; SpectralSequencesAndConvergence §§1.3, 1.4, 3.3, 3.4; DerivedModuleAlgebra §0.2; K3BlochGroups §4.15, §5.2 with its four named targets), all present. No open pull request changes this roadmap or drops an id it cites.
- Automatic checks: all pass at this head except as set aside below; the notes are the bare `import Mathlib` and the inherited gap of C01.
- Dependency check: `depcheck: 30 roadmaps, 150 edges, 0 problem(s)`; no UPWARD or CYCLE line. Both suppliers are on `main` and earlier in the merge order.
- Elaboration of `TauCetiRoadmap/CohomologyOfGroups/Suggested.lean`: 14 `sorry` warnings, nothing else. The file is identical to the merge base and no changed passage names a declaration of it, so the one-tactic probe was not rerun; the downstream-use check belongs to a full review.
- Ownership: searched `main` and the open heads for an `r`-period or `p`-period of finite groups and for a natural Künneth sequence; no owner other than K3BlochGroups §5.9 and SpectralSequencesAndConvergencePartII §4.5 (HomologicalStabilityOfGeneralLinearGroups uses a natural Künneth sequence for products of groups and owns none).

Overlap check: read FinitenessAndDualityOfGroups, SpectralSequencesAndConvergencePartII, ProfiniteCohomology and ArithmeticGaloisDuality; the naturality of the two-column Künneth sequence is owned by SpectralSequencesAndConvergencePartII (§4.5), which this roadmap cites; FinitenessAndDualityOfGroups and ProfiniteCohomology share nothing the change touches.

Source independence: changed passages only; 5 passages compared with 2 sources (Loh19 Thm. 3.2.22 and Cor. 3.2.23; Hutchinson13 p. 12), none shared beyond three-word phrases the mathematics forces ("the 2-period is"); largest share HS53 as counted by the previous review of this head, 32 of 101 source mentions; no layer added, removed or reordered, so the arrangement was not compared.

Research link: Layer 6 is the Hochschild–Serre theory of group extensions (Hochschild–Serre 1953); Layer 8's periods are Swan's (1960), which Hutchinson (2013, Thm. 3.1 and Cor. 3.3) uses for the 2-primary homology of `SL₂(𝔽_q)` in his Bloch–Wigner complex. Rests on the README's overview and on Hutchinson13 §3.

## Not verifiable

- SwanPPeriod60 (waived), Brown82 and CE56 (uncertified): not read. Swan's theorem as 8.4 and K3BlochGroups §5.9 use it was checked through Hutchinson13 Thm. 3.1, which restates it.
- The seeded-sample targets 1.2, 2.1, 3.2, 3.5, 3.6, 4.3, 5.4, 6.2, 6.4, 6.5, 6.9, 7.1, 8.2 and 8.3 lie in untouched text the change does not affect and were not re-read.

Automatic checks set aside as false positives: the check for changes outside the folder reported the consumer edits in RefinedTraceMethodsPartII and SymplecticReidemeisterTorsionModSquares (gap tokens replaced by citations) as not being supplier additions; both folders are this pull request's own and have reviews of their own.

## Source issues

- **Misprint** in Hutchinson13 at the proof of Cor. 3.3, p. 12: the source says the nonzero 2-primary homology occurs for `k ≡ 3` modulo 3; it should be modulo 4, as the corollary states; affects nothing.
- **Misprint** in Loh19 at Example 3.2.25, p. 138: the source says the final display computes the homology with integral coefficients; it should be with coefficients `𝔽_p`, as in the display before it; affects nothing.

## For the human reviewers

- none
