# Review of CohomologyOfGroups (pull request #5313 at 405d8d2)

**Verdict:** accepted

**Summary.** An incremental re-review of the 24 lines changed since `13f2ee2`, with the title and description read against this head. The change replaces the last declared supplier gap (the homological edge morphisms and five-term sequence used in 6.3, 6.4 and 6.7) by citations of DerivedModuleAlgebra §0.26, which this pull request adds; §0.26 exists at this head, states what the three sections use with the same edge directions, and the instances computed below agree with it. The title and description describe the change at this head. Accepted with no finding, no small correction and no format note; nothing is left for a human to decide.

## Previous findings

- (The previous report, of `13f2ee2`, had no finding; its one small correction is accounted for.)
- C01 (previous) — repaired: "`groupHomology.isZero_indBot_succ`; DerivedModuleAlgebra §§S.1, 0.26." (6.3, line 1385); likewise 6.4 (line 1405), 6.7 (line 1540), the Layer 6 Dependencies (line 1649), the scope paragraph (line 2221) and the supplier contract (line 2705). No gap token or "must provide" contract remains in the README. No new problem introduced.

## Verified sound

| Statement | Instances tried | Computed left side | Computed right side | Result | Change |
| --- | --- | --- | --- | --- | --- |
| Supplier contract for §0.26: edge maps `H_n(Tot C) → E²_{n,0}`, `E²_{0,n} → H_n(Tot C)` | bidegree of `d_r` is `(−r, r−1)`; positions `(n,0)`, `(0,n)` | into `(n,0)`: source `(n+r, 1−r)`, zero for `r ≥ 2`, so `E^∞_{n,0} ⊂ E²_{n,0}` | out of `(0,n)`: target `(−r, n+r−1)`, zero, so `E²_{0,n} ↠ E^∞_{0,n} = F_0 H_n` | Directions as the contract and §0.26 state | — |
| Five-term sequence of §0.26 as cited | positions `(1,0)`, `(2,0)`, `(0,1)` | `E^∞_{1,0} = E²_{1,0}`; `E^∞_{2,0} = ker d²` (`r ≥ 3` lands in column `2 − r < 0`) | `E^∞_{0,1} = coker d²` (only source `(r, 2−r)` with `r = 2`); splice with `0 → F_0H₁ → H₁ → E^∞_{1,0} → 0` | Exact, five terms as stated | — |
| 6.7 homological five-term sequence against §0.26 | `ℤ/2 ⊂ ℤ/4`, `M = ℤ` | `H₂(ℤ/4) = 0 → H₂(ℤ/2) = 0 → ℤ/2 → ℤ/4 → ℤ/2 → 0` | corestriction `1 ↦ 2` injective, coinflation onto, kernel `2ℤ/4` | Exact; agrees with the Check of 6.7 | — |
| same, nonzero `d²` | `ℤ/2 ⊂ ℤ/4`, `M = 𝔽₂` | terms `𝔽₂ → 𝔽₂ → 𝔽₂ → 𝔽₂ → 𝔽₂ → 0`; coinflation on `H₁` is `ℤ/4 ⊗ 𝔽₂ → ℤ/2`, an isomorphism | so corestriction on `H₁` is `0`, `d²` is onto hence bijective, coinflation on `H₂` is `0` | Exact only with `d² ≠ 0`; agrees with the Check of 6.3 | — |
| 6.4 homological edge maps against §0.26 | `N = 1`; `N = G` | `N = 1`: row `q = 0`, `E²_{n,0} = H_n(G, M)`, edge `H_n → E²_{n,0}` is the identity (coinflation along `G → G`) | `N = G`: column `p = 0`, `E²_{0,n} = H_n(G, M)_1`, edge `E²_{0,n} → H_n` is the identity (corestriction along `G = G`) | Source and target of each edge map match §0.26 | — |
| Check of §0.26 (four generators in `(2,0), (1,1), (1,0), (0,1)`) | nonzero commutative `R` | `E² = R` at `(2,0)`, `(0,1)`; `H_*(Tot) = 0` | sequence `0 → R → R → 0 → 0 → 0`, exact iff `d²` bijective; `d²[a] = [−e]` | True; the zero map fails at `E²_{2,0}` | — |

The rows of the previous reviews for untouched statements stand as in the previous review, of `13f2ee2`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 6.3 | DerivedModuleAlgebra §S.1 | yes, on `main` and at this head | yes: homological form, `E²_(p,q) = H_p(H_q(C)) ⇒ H_(p+q)(Tot C)`, convergence, naturality | unchanged citation |
| 6.3 | DerivedModuleAlgebra §0.26 | yes, added by this pull request at the end of Layer 1 (after §0.3) | yes: edge morphisms and five-term sequence for a first-quadrant chain double complex in an abelian category | new citation |
| 6.4 | DerivedModuleAlgebra §0.26 | yes | yes: `E²_(0,n) ↠ E^∞_(0,n) ≅ F_0 H_n ↪ H_n` and `H_n ↠ E^∞_(n,0) ↪ E²_(n,0)`, natural in `C`, the two composites 6.4 identifies | new citation |
| 6.4 | IntegralIwasawaTheoryPartII §0.7 | yes, as in the previous reviews | yes (Check only) | unchanged citation |
| 6.7 | DerivedModuleAlgebra §0.26 | yes | yes: `H₂ → E²_(2,0) → E²_(0,1) → H₁ → E²_(1,0) → 0` with middle map `d²` | new citation |
| 6.7 | MappingClassGroupsAndCanonicalRepresentations §1.1 | yes, as in the previous reviews | yes | unchanged citation |
| Layer 6 Dependencies | DerivedModuleAlgebra §§S.1, 0.26 | yes | yes, as above | new citation of §0.26 |
| Scope and ownership (DerivedModuleAlgebra paragraph) | DerivedModuleAlgebra §0.26 | yes | yes: "owns the edge morphisms and the five-term sequence in homological indexing" is §0.26's title and statement | new citation |
| Exact supplier contracts, From DerivedModuleAlgebra | §0.26 | yes | yes: the contract's wording matches §0.26 (hypotheses, naturality, middle map `d²`) | new entry |

- Source locators checked against the text: 3, in the changed sections. Loh19 Thm. 3.2.12(1), printed p. 123 (Loh19 line 5306) and HS53 Ch. I §7, closing remark, printed p. 118 (HS53 lines 355–362), for 6.3 of the seeded sample; Loh19 Thm. 3.2.18 and its proof, printed pp. 129–131 (Loh19 line 5568 on), for 6.7. Each supports the statement as written. The other seeded-sample targets (1.1, 1.2, 1.3, 2.1, 3.3, 4.2, 4.3, 4.4, 6.1, 6.5, 8.1, 8.2, 8.3, 8.4) lie outside the changed passages.
- Library declarations opened at the pins: none new; the changed lines name no declaration that the previous reviews did not resolve.
- Cross-roadmap citations resolved: the 9 rows above, at this head; DerivedModuleAlgebra's consumers paragraph names CohomologyOfGroups for §§S.1 and 0.26.
- Merge base against head: 8 layers kept with their titles; 0 headings and 0 Lean declarations removed, added or restated; the folder differs from `main` in `README.md` only.
- Pull request text against this head: 7 new units in 5 suppliers, 5 declarations closed in 3 consumers (three of them here: K3BlochGroups §5.9, SpectralSequencesAndConvergencePartII §4.5, DerivedModuleAlgebra §0.26), 8 README files, 17 of 24 declarations left open (the table has 17 rows), §0.26 the last unit of Layer 1 after §0.3: each agrees with the diff against `main`. No sentence is contradicted.
- Automatic checks: all passed in the worker's run; a rerun agrees except as set aside below. No gap token remains.
- Dependency check: `depcheck: 28 roadmaps, 133 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/CohomologyOfGroups/Suggested.lean` gives 14 `sorry` warnings and nothing else; the file is unchanged since the merge base.

Overlap check: read FinitenessAndDualityOfGroups, SpectralSequencesAndConvergencePartII, ProfiniteCohomology and DerivedModuleAlgebra (at this head and at the head of its other open revision); the homological edge morphisms and five-term sequence are owned by DerivedModuleAlgebra §0.26, on `main` and earlier in the merge order. Another open revision of DerivedModuleAlgebra adds a §S.2 with the same statement; the description names it and says which section is dropped by whichever merges second. No open pull request changes this roadmap or drops an id it cites. Nothing else shared.

Source independence: changed passages only; 3 passages (the supplier-contract entry for §0.26, the scope sentence, the `*Needs:*` lines) compared with 2 sources (Loh19 §3.2.3–3.2.4, HS53 Ch. I §7), none shared beyond the formula of the five-term sequence. Largest share HS53, as in the previous review. The diff adds, removes or reorders no layer, so the arrangement was not compared again.

Research link: Layer 6 is the Hochschild–Serre theory of group extensions (HS53, 1953). Layer 8's periods are Swan's (1960), which Hutchinson (2013, Thm. 3.1, p. 12) uses to compute the 2-primary homology of `SL₂(𝔽_q)` for his Bloch–Wigner complex. Based on the README overview and Hutchinson13 §3.

## Not verifiable

- none in the changed passages. The seeded-sample targets outside the changed passages were not re-read in this incremental re-review.

Automatic checks set aside as false positives: a rerun of the checks that was not told the pull request's other folders reported the edits in RefinedTraceMethodsPartII, SpectralSequencesAndConvergencePartII and SymplecticReidemeisterTorsionModSquares as changes outside the folder; all three folders belong to this pull request and have reviews of their own.

## Source issues

- none

## For the human reviewers

- none
