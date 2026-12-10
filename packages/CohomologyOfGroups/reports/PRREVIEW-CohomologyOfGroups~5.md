# Review of CohomologyOfGroups (pull request #5313 at 13f2ee2)

**Verdict:** accepted

**Summary.** An incremental re-review of the 4 lines changed since `cf484cd`: one sentence added to the scope paragraph on K3BlochGroups, naming its §5.9 as the owner of the minimality of the `r`-period. The sentence agrees with K3BlochGroups §5.9 at this head and with 8.4, and the instances computed below confirm it. Accepted with no finding and one small correction, carried from the previous review and not blocking (the supplier gap that stays from `main`); nothing is left for a human to decide.

## C01 — Untouched text: the homological edge maps and five-term sequence of Layer 6 are still requested from DerivedModuleAlgebra as a declared gap

This is in the README's supplier contracts, under "From TauCetiRoadmap.DerivedModuleAlgebra" (line 2706), and is used in 6.3 (line 1386), 6.4 (line 1406), 6.7 (line 1541) and the Layer 6 Dependencies (line 1650). The edge maps `H_n(Tot C) → E²_{n,0}`, `E²_{0,n} → H_n(Tot C)` and the sequence `H₂(Tot C) → E²_{2,0} → E²_{0,1} → H₁(Tot C) → E²_{1,0} → 0` for a first-quadrant homological double complex are stated in no roadmap: DerivedModuleAlgebra §S.1 gives edge morphisms and the five-term sequence in cohomological indexing only, so an implementer of 6.7 has no statement to cite.

The text is on `main` and this change does not touch it, so the remark does not block. The repair is the one this pull request applies to its other two gaps: state the statement in DerivedModuleAlgebra as a new section at the end of Layer 1 (the layer of §S.1), derived from §S.1's homological form by the argument §S.1 gives cohomologically (no `d_r` with `r ≥ 2` leaves `E_{n,0}` or enters `E_{0,n}`), and cite that section from 6.3, 6.4 and 6.7 in place of the token. Here or in a separate pull request.

## Previous findings

- (The previous report, of `cf484cd`, had no finding; its two small corrections are accounted for.)
- C01 (previous) — not repaired: "What DerivedModuleAlgebra must provide (gap:homological-low-degree)" stands at line 2706, with its four uses. Inherited from `main`; written again as C01 above, not blocking.
- C02 (previous) — repaired: "…and Swan's theorem on `r`-periods; its §5.9 owns the statement that the period Swan's theorem computes is the least `d ≥ 2` with `H_{d−1}(G, ℤ_(r))` cyclic of order `|G|_r`." (lines 2316–2317). No new problem introduced.

## Verified sound

| Statement | Instances tried | Computed left side | Computed right side | Result | Change |
| --- | --- | --- | --- | --- | --- |
| Scope sentence: Swan's period is the least `d ≥ 2` with `H_{d−1}(G, ℤ_(r))` cyclic of order `|G|_r` (K3BlochGroups §5.9) | `S₃`, `r = 3` | `d₃ = 2·|S₃/A₃| = 4` | 3-parts of `H₁, H₃, H₅, H₇ = ℤ/2, ℤ/6, ℤ/2, ℤ/6`: `0, ℤ/3, 0, ℤ/3`; least `d = 4` | Agree | — |
| same | `C₇ ⋊ C₃` (`x ↦ x²`), `r = 7` | `e = 3`, `d₇ = 6` | `2, 4 ≢ 1`, `8 ≡ 1 mod 7`: 7-parts of `H₁, H₃` are `0`, `H₅ = ℤ/7`; least `d = 6` | Agree | — |
| same, generalised quaternion | `Q₈`; `SL₂(𝔽₃)`, `r = 2` | `d₂ = 4` | `Q₈`: `H₁ = (ℤ/2)²` not cyclic, `H₂ = 0`, `H₃ = ℤ/8`. `SL₂(𝔽₃)`: `H₁₍₂₎ = 0`, `H₃ = ℤ/24`, 2-part `ℤ/8` | Agree | — |
| same, period depends on the prime | `SL₂(𝔽₃)`, `r = 3` | `N_G(P) = C₆` abelian, `e = 1`, `d₃ = 2` | `H₁(SL₂(𝔽₃)) = ℤ/3 = |G|₃` | Agree | — |
| same, hypothesis `r ∣ |G|` | `G = ℤ/2`, `r = 3` | sentence read with §5.9's hypothesis `r ∣ |G|` | without it `H₁(G, ℤ_(3)) = 0` is cyclic of order `|G|₃ = 1` already at `d = 2`, for every `d` | §5.9 and 8.4 both assume `r ∣ |G|`; sentence is a pointer to §5.9 | — |
| Scope sentence against 8.4 (lines 2067–2069, 2082) | wording of both | 8.4: least `d` "is K3BlochGroups §5.2's `p`-period by K3BlochGroups §5.9" | scope: "its §5.9 owns the statement that the period Swan's theorem computes is the least `d ≥ 2`…" | Consistent | — |

The rows of the previous review for untouched statements stand as in the previous review, of `cf484cd`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Scope and ownership (K3BlochGroups paragraph) | K3BlochGroups §5.2 | yes, `main` and this head | yes: stable elements with `ℤ_(r)`, integral duality, quaternion resolution and period class, Swan's theorem | unchanged citation |
| Scope and ownership (K3BlochGroups paragraph) | K3BlochGroups §5.9 | yes, added by this pull request (heading "5.9 The r-period as the least periodic degree") | yes: for `r ∣ |G|` with cyclic or (at `r = 2`) generalised quaternion Sylow subgroup, `H_{d−1}(G, ℤ_(r))` is cyclic of order `|G|_r` exactly when `d_r ∣ d` | new citation |

- Source locators checked against the text: 1 (Hutchinson13 p. 12, the definition of the `ℓ`-period and Thm. 3.1, lines 494–504), for the changed sentence. No seeded-sample target lies in the changed passage or depends on it.
- Library declarations opened at the pins: none new; the change names no declaration.
- Cross-roadmap citations resolved: 2 rows above, at this head; K3BlochGroups's consumer line for §5.9 names CohomologyOfGroups §8.4.
- Merge base against head: 8 layers kept with their titles, 0 headings and 0 Lean declarations removed, added or restated. No file outside the folder changed since `cf484cd`.
- Pull request text: the title and description still describe the change (K3BlochGroups §5.9 and SpectralSequencesAndConvergencePartII §4.5 for CohomologyOfGroups; READMEs only); nothing in them is contradicted by this head.
- Automatic checks: the worker's checks all passed; a rerun gives the same except as set aside below. The only note of substance is the inherited gap of C01.
- Dependency check: `depcheck: 30 roadmaps, 150 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/CohomologyOfGroups/Suggested.lean` gives 14 `sorry` warnings and nothing else; the file is unchanged since the merge base.

Overlap check: read FinitenessAndDualityOfGroups, SpectralSequencesAndConvergencePartII, ProfiniteCohomology and ArithmeticGaloisDuality as in the previous review; the changed sentence hands the minimality of the `r`-period to K3BlochGroups §5.9, on `main` and earlier in the merge order, its only owner. No open pull request changes this roadmap or drops an id it cites. Nothing else shared.

Source independence: changed passages only; 1 passage (the added scope sentence) compared with 1 source (Hutchinson13 p. 12, lines 494–497), no run of more than 3 words shared beyond the formula. Largest share HS53, as in the previous review. The diff adds, removes or reorders no layer, so the arrangement was not compared again.

Research link: Layer 6 is the Hochschild–Serre theory of group extensions (HS53, 1953). Layer 8's periods are Swan's (1960), which Hutchinson (2013, Thm. 3.1, p. 12) uses to compute the 2-primary homology of `SL₂(𝔽_q)` for his Bloch–Wigner complex. Based on the README overview and Hutchinson13 §3.

## Not verifiable

- SwanPPeriod60 (settled as waived): Swan's theorem behind the changed sentence was read only through Hutchinson13 Thm. 3.1, which restates it.
- The seeded-sample targets (1.1, 1.4, 3.1, 3.2, 3.4, 3.6, 4.5, 4.6, 4.7, 5.1, 6.1, 6.5, 7.1, 8.2, 8.5) lie outside the changed passage and were not re-read in this incremental re-review.

Automatic checks set aside as false positives: a rerun of the checks that was not told the pull request's other folders reported the consumer edits in RefinedTraceMethodsPartII and SymplecticReidemeisterTorsionModSquares as changes outside the folder; both folders belong to this pull request and have reviews of their own.

## Source issues

- **Misprint** in Hutchinson13 at the proof of Cor. 3.3, p. 12: the proof gives the degrees of the nonzero 2-primary homology as `k ≡ 3` modulo 3; it should be modulo 4, as the statement of Cor. 3.3 says; affects nothing.
- **Misprint** in Loh19 at Example 3.2.25, p. 138: the closing display writes integral coefficients on the left and the `n`-th power of `𝔽_p` on the right; it should be `H_n(ℤ/p × ℤ/p; 𝔽_p) ≅ 𝔽_p^{n+1}`, the sum over `j = 0, …, n`; affects nothing (the README's Check of 5.1 states `n + 1`).

## For the human reviewers

- none
