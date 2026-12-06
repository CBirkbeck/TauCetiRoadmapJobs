# Review of MobiusFunctionsOfLattices (pull request #3906 at ffbd870)

**Verdict:** accepted

**Summary.** Accepted: the change since the last review adds credits to two outside formalisations in the README's Scope, and every declaration it names was opened at the cited commit and says what the README reports; no statement of the roadmap changed. The text of Stanley's EC1, which the previous review could not read, was read this time, and the twelve sampled locators and all cited pages agree with it. One small correction is carried over from the previous review and there is no format note; nothing blocks. Two points are left for the humans: a licence note on the outside repositories and the one-textbook scope.

## C01 — The hypothesis `s ≤ t` of `mu_sign` is not needed for the Lean statement

Carried over unchanged from the previous review. In `TauCetiRoadmap/MobiusFunctionsOfLattices/Suggested.lean`, 2.3 (`mu_sign`, line 62) takes `hst : s ≤ t`, but when `s ≰ t` Mathlib's `IncidenceAlgebra.apply_eq_zero_of_not_le` gives `μ(s, t) = 0` and the left side is `(±1) · 0 = 0 ≥ 0`. The hypothesis could be dropped from the Lean signature, or kept so that the Lean reads as the README's "for all `s ≤ t`"; either is fine, and the README sentence is true as it stands.

## Previous findings

- none: the previous report (of `5b600ec`) had no finding. Its small correction C01 is not applied (`mu_sign` still takes `hst : s ≤ t`) and is written again above; it does not block.

## Verified sound

| Statement | Instances tried | Values computed (left / right) | Result | Change |
|---|---|---|---|---|
| 1.2 `mu_pi` against the credited `IncidenceAlgebra.mu_pi_apply` | product of two 2-chains; coefficient ring `ℤ` | `μ((0,0),(1,1)) = 1` / `(−1)(−1) = 1`; outside statement at `𝕜 = ℤ` is the same equation | credit "at our generality" is accurate | none |
| 2.1 against the credited equivalence under finite dimension | `ℤ`; the lattice `⊥`, `⊤`, infinitely many atoms | `ℤ`: locally finite, chains unbounded; second: every chain has length ≤ 2, `[⊥, ⊤]` infinite | "neither implies nor follows" holds | none |
| 2.3 `mu_sign` against the credited strict form for flats | 3-chain; flats of `U_{2,3}` (`M₃`); `s ≰ t` | chain: `(−1)²·0 = 0`, so `0 < …` fails and `0 ≤ …` holds; `M₃`: `(−1)²·2 = 2 > 0`; `s ≰ t`: `0` | "`μ` can vanish" holds; `hst` unused | C01 |
| 3.1 against `IncidenceAlgebra.mu_submodule_of_le` | `F₂²`, `U = 0`, `W = ⊤` | `(−1)²·2^(2 choose 2) = 2` / `2` (three lines, `μ = −(1 − 3) = 2`) | same value; outside one needs `FiniteDimensional F V` | none |
| 4.1 against `IncidenceAlgebra.mu_finpartition_int` | `1∣2∣3∣45 ≤ 123∣45` | README: `(+2)·(+1) = 2`; outside form: `(−1)^(4−2)·2!·0! = 2`; signs agree since `∑(k_B − 1) = #P − #Q` | "the closed form of 4.1" is accurate | none |
| 5.1 against `mu_bot_top_eq_zero_of_sup_atomFinset_lt_top` | 3-chain; `B₂` | chain: join of atoms `1 < ⊤`, `μ(⊥, ⊤) = 0`; `B₂`: join of atoms `= ⊤`, no conclusion, `μ = 1` | "the case `[⊥, ⊤]` of 5.1" is accurate | none |
| 5.2 against `IncidenceAlgebra.mu_distribLattice_apply` | 3-chain; `B₂` | chain: atom `1` has no complement in `[0, 2]`, both give `0`; `B₂`: complemented, `(−1)² = 1` both | conditions agree on the instances; outside one is in terms of complements | none |
| 6.2 against `signed_mu_eq_card_fallingChains` | `B₂` labelled by the added element; `[a, b] = [0̂, 1̂]` | `(−1)²·1 = 1` / one chain with labels `2, 1`; exponent `rk b − rk a = n` | "6.2 for every interval" is accurate | none |
| 6.3 against `cast_card_jordanHolderSet_descentSet_eq_flagHCount` | poset `1<3, 2<3, 2<4` of EC1 Fig. 3.25 | `β = 1,1,1,1,0,1,0,0`, sum `5` / extensions `1234, 2134, 1243, 2143, 2413`; outside index set is `S` shifted by `1` | "up to the translation between definitions" is accurate | none |

The rows of the previous review for the untouched statements stand as in that review, of `5b600ec`.

- Outside declarations opened at the cited commits: 16 of 16 named in the added text (14 in `google-deepmind/formal-papers` at `73c76b4ba`, in 11 files; 2 in `google-deepmind/formal-papers-2024` at `6af5c4815`), each in the file the README gives, with the hypotheses the README reports (`FiniteDimensionalOrder` for the semimodularity equivalence, `M.Finite` and strict inequality for the matroid sign theorem, `FiniteDimensional F V` over a finite division ring for the subspace formula, `Finpartition s`, `DistribLattice` with `LocallyFiniteOrder`). Both repositories carry an Apache-2.0 licence file.
- Source locators checked against the text: 21 EC1 locators, including the twelve sampled targets (EC1 lines 13968, 14722, 14744, 15063, 15089, 15129–15131, 15156–15187, 15222–15266, 15881, 15910, 15977, 16005, 18383–18384); every page range of the References matches the printed footers (286–287, 305–306, 314, 316, 317, 318–319, 335–337, 338–339, 391–392).
- Cross-roadmap citations: none added or changed; the dependency check resolves the existing ones.
- Dependency check: `depcheck: 51 roadmaps, 247 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` is unchanged since `5b600ec` and elaborates with `sorry` as the only warning (12 warnings, one per theorem); no `set_option`, no sorried data, single `import Mathlib`.
- Automatic checks: all passed at this head.
- The pull request's title and description agree with this head: the description names both outside repositories, the declarations and the same boundaries as the README.

Overlap check: read EulerianPosetsAndCdIndex, DifferentialPosets, SymbolicMethodAndCombinatorialClasses, SymmetricChainDecompositions, PeckOrdersAndGaussianUnimodality, TuttePolynomialAndArrangements; flag f- and h-vectors and the zeta polynomial are owned by EulerianPosetsAndCdIndex (cited); SymbolicMethodAndCombinatorialClasses owns Möbius inversion with finite principal ideals and the divisor poset, which this roadmap does not state; nothing else shared.

Source independence: changed passages only: the added text cites no source passage (it describes 16 outside Lean declarations in the roadmap's own words, compared with their docstrings, none shared); in addition 7 untouched passages (2.1, 2.2, 3.1, 4.1, 5.2, 6.1, 6.3) compared with 1 source, EC1, longest shared run 4 words; largest share EC1, 31 of 31 locators; contents compared with EC1: independent (the layers draw on §3.8, §3.3 with §3.10, Example 3.10.2, Example 3.10.4, §3.9, §3.14 with §3.13, in that order, not the source's).

Research link: Rota's sign theorem (Rota 1964) and the R-labeling theorem with rank-selected Möbius invariants (Stanley, EC1 §3.13–3.14) are stated here; FiniteGroupInvariants §5.1 (Hall's vanishing theorem) is a dual case of 5.1 and TuttePolynomialAndArrangements uses the same Möbius functions. Rests on the README and those roadmaps.

## Not verifiable

- The sentence that none of the outside repositories states the coatom recurrence 2.2, Rota's sign theorem beyond matroids, or 6.1 as a count for each `S`: a negative over two large repositories. A code search of `google-deepmind/formal-papers` for the Möbius function together with coatoms, and with upper semimodular lattices, and a reading of the six files it returned, found no such statement; the repositories were not read in full.
- The two sentences that a step is "not proved there" (the equivalence of the atom-join condition with relative complementation; 6.1 from the ab-index expansion): the two named files contain neither, the rest of the repositories was not read.
- The four outside repositories credited before this change (atlas-lean, conjecture-lab, tournament-hamiltonian-counts, cslib-frontier) were not opened, as in the previous review.

## Source issues

- **Misprint** in EC1 at Example 3.10.4, p. 319: the source says the recurrence `μ_n = −(n − 1) μ_(n−1)` is started from `μ_0 = 1`; it should be started from `μ_1 = 1`, since at `n = 1` the recurrence gives `0`; affects nothing.

## For the human reviewers

- **Licence.** `mu_pi` in `TauCetiRoadmap/MobiusFunctionsOfLattices/Suggested.lean` (line 36) is the same equation, with the same binders up to names, as `IncidenceAlgebra.mu_pi_apply` of `google-deepmind/formal-papers` (Apache-2.0) at `𝕜 = ℤ`; the README says so and keeps 1.2 as a target.
- **Licence.** The README cites the author's version of 15 July 2011 of EC1 and says agreement with the printed 2012 edition is not claimed (`TauCetiRoadmap/MobiusFunctionsOfLattices/README.md`, References). That version was read here from the author's MIT page.
- **Licence.** The Scope names six outside formalisations, one with no licence file and one whose licence restricts machine-learning use. The two Apache-2.0 repositories added by this change were opened; the other four were not.
- **Scope.** The roadmap rests on one textbook; its second reference (Rota 1964) is cited through that textbook, not read.
