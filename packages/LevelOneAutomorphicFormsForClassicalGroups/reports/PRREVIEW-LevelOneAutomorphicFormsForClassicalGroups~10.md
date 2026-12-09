# Review of LevelOneAutomorphicFormsForClassicalGroups (pull request #4856 at 0383a67)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 19 changed lines since `6efc72c`. Accepted, with no finding. The change replaces the declared gap for the lowest-weight modules `ρ_k` with citations of AutomorphicFormsOnReductiveGroups §6.9, which this pull request adds; I checked that §6.9 at this head states each clause §3.4 takes from it (the Enright–Howe–Wallach criterion `k_g ≥ g − u − v/2`, uniqueness, the infinitesimal character `0, ±(k_i − i)`, the holomorphic discrete series for `k_g > g`) in the normalisation of §3.4, its Checks and CT20 §5.2 with footnote 15. The folder is unchanged since the previous review, so its one small correction on a changed line stands, as do a small correction and a format note on untouched text; none blocks. Two bookkeeping facts are left to the human reviewers.

## C01 — The changed scope bullet cites AutomorphicFormsOnReductiveGroups §6.9, but its list of topics does not name what §6.9 provides

In the first bullet under "It leaves to named roadmaps, by section" (lines 2883–2887), the topics before the colon include holomorphic discrete series but not the unitary lowest-weight modules `ρ_k` or their existence criterion. A reader asking who owns `ρ_k` for `k_g ≤ g`, where it is not a discrete series (the small scalar weights of §§3.8–3.13, or `ρ₀` for `g = 1`), cannot tell from the scope that it is §6.9. After "holomorphic discrete series" one could add "the unitary lowest-weight modules of `Sp_{2g}(ℝ)` and their Enright–Howe–Wallach criterion".

## C02 — Untouched text: README, the §1.3 *Needs:* line and the ReductiveGroups contract: `gap:split-orthogonal-regular-form` asks ReductiveGroups for an identification that its §9B.6 already states

The contract "What ReductiveGroups must provide (gap:split-orthogonal-regular-form)" (lines 3230–3233) and the phrase "ReductiveGroups Layer 9 with the identification requested there" in §1.3 (lines 230–231) present as missing something ReductiveGroups on `main` supplies. Its §9B.6, under "Split forms and the pinned models", identifies `SO(q_{2n+1})` with the pinned model of the adjoint `B_n` datum and `SO(q_{2n})`, `n ≥ 2`, with that of the `D_n` datum, for `q_l = Σ_{i≤n} x_i x_{l+1−i}` plus `x_{n+1}²` when `l` is odd: the contract's two forms (`q₃ = x₁x₃ + x₂²`, `q₄ = x₁x₄ + x₂x₃`). Both sides are group schemes over `ℤ`, so the comparison of `ℤ₂`-points is base change. For a separate pull request: replace the contract by a citation of ReductiveGroups §9B.6, and "with the identification requested there" in §1.3 by "§9B.6".

## N01 — Untouched text: the headings "4.13 Mass tables through SO₁₇ and Sp₁₆" (line 1477) and "4.17 The masses of Sp₁₆" (line 1556) name masses their sections say are not determined

§4.13 says the masses of `SO₁₅`, `Sp₁₄`, `SO₁₆`, `SO₁₇` and `Sp₁₆` "are not determined in this roadmap". The headings could read "Mass tables through SO₁₃ and Sp₁₂" and "Recovery with part of the masses known".

## Previous findings

The previous review of this folder (at `34bb553`, same pull request) had no finding. The folder has not changed since that head. Its small correction on the changed scope bullet is not repaired and stands as C01; its small correction and format note on untouched text are not repaired and stand as C02 and N01.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §3.4 existence criterion = supplier §6.9 = CT20 footnote 15 | `g = 3`, `k = (1,0,0)` (§3.4 Check) | `u = 2`, `v = 1`, bound `3 − 2 − ½ = ½`; `0 ≥ ½` false in all three texts | agree | none |
| Same, the `v/2` term | `g = 4`, `k = (2,2,1,1)` (§6.9 Check) | `u = 2`, `v = 2`, bound `1`, holds; without `v/2`: `1 ≥ 2` fails; `det` of `O(2)` theta-lifts to type `(1,1,0,0) + (1,1,1,1)` | criterion right | none |
| Same, `g = 1` and `g = 2` | `k = 0`; `(1,0)`; `(1,1)` | `g = 1`: `u = 1`, `v = 0`, bound `0`, always holds. `(1,0)`: bound `½`, fails. `(1,1)`: bound `0`, holds | agree with §6.9 Checks | none |
| §3.4 infinitesimal character via §6.9 | general `g`; `g = 2` | `ρ_c − ρ(𝔭⁺)`: coordinate `i` is `(g+1)/2 − i − (g+1)/2 = −i`; `k + (−1,…,−g) = (k_i − i)`; `k = (3,3)` gives `(2,1)` = §6.8 at `k = 3` | agree | none |
| §6.9 discrete-series identification | `g = 2`, `k = (4,3)` | `λ = (3,1)` regular; `ρ_n − ρ_c = (1,2)`; `λ + (1,2) = (4,3) = k` | agree | none |
| §3.4 regularity, clause `a_i + a_j ≠ 0` | `g = 2`, `k = (2,1)` | exists (`1 ≥ ½`); `a = (1,−1)`, eigenvalues `0, ±1, ±1` repeated | clause needed and right | none |
| §3.4 regularity versus discrete series | `g = 1`, `k = 0` | `a = −1`, eigenvalues `0, ±1` distinct; `k > g` false; `L₀` trivial in §6.9 | README right; CT20 sentence overstated (Source issues) | none |
| §3.4 Check `(1,1)` against §6.9 Check | `g = 2`, `k = (1,1)` | `u = 2`, `v = 0`, `1 ≥ 0`; `a = (0,−1)` singular in both | agree | none |
| §3.4 *Needs:* and Layer 3 dependencies `§§6.7–6.9` | supplier headings at this head | §§6.7, 6.8, 6.9 present (README lines 1279, 1300, 1322); §6.9 needs §§2.4, 6.1, 6.8, LieHighestWeight, LieGroups only | resolve; no cycle | none |
| Contract bullet "§6.9" against supplier §6.9 | four clauses | lowest `K`-type `F_k`; `lowestWeight_unitary_iff`; `lowestWeight_infChar` with `0, ±(k_i − i)`; `lowestWeight_discreteSeries` for `k_g > g` | each stated there | none |
| Scope bullet (C01) | topics against section list | §6.9 in the list; topics omit lowest-weight modules, which for `k_g ≤ g` are not discrete series | slip | C01 |
| C02: `gap:split-orthogonal-regular-form` against ReductiveGroups §9B.6 | `n = 1`, `n = 2` | `q₃ = x₁x₃ + x₂²`, `q₄ = x₁x₄ + x₂x₃` in both; `B_n` adjoint, `D_n` for `n ≥ 2` | already provided | C02 |

- Source locators checked against the cached text: 2, both in CT20 §5.2 — footnote 15 (CT20 lines 1706–1708, printed p. 41) and the infinitesimal-character paragraph (CT20 lines 1720–1723, printed p. 42). None of the fifteen seeded targets lies in a changed passage; §§3.5 and 3.6 use `ρ_k`, whose statement in §3.4 the diff leaves as it was.
- Library: no declaration opened for a changed statement; `Suggested.lean` is unchanged since the merge base and states nothing about `ρ_k`.
- Cross-roadmap citations resolved: AutomorphicFormsOnReductiveGroups §§2.4, 6.7, 6.8, 6.9 at this head; ReductiveGroups §9B.6 on `main` (for C02). Among open pull requests, only one other touches the supplier's Layer 6 numbering, adding a §6.8a; none defines another §6.9 or drops §§6.7–6.9.
- Automatic checks: all passed, including the targeted build. Dependency check output: `depcheck: 47 roadmaps, 188 edges, 0 problem(s)`; no UPWARD or CYCLE line. All 37 files changed by the pull request lie in its own roadmap folders.
- Elaboration with `lake env lean`: `sorry` the only warning (lines 92, 135, 148, 160). No declaration changed, so no signature comparison or one-tactic probe was due; the elaborated signatures of the eight declarations show no lost binder.
- The roadmap as a record: merge base and head have the same 8 layers and headings; the diff removes one declared-gap contract bullet and replaces it by a citation bullet with the same statement. No id is dropped.
- Pull request's text: the row "AutomorphicFormsOnReductiveGroups … §6.9", "README files only", "no Lean file changes" and "Every cited roadmap is on `main`" hold for this folder; no supplier is added or dropped here.
- Declared gaps: eight remain in the README (contracts at lines 3050, 3102, 3113, 3123, 3144, 3169, 3219, 3230); the acceptance is conditional on them.

Downstream use: §3.4, `ρ_k` and its infinitesimal character (used by §§3.5, 7.1), 7 clauses: dominant `k` → Conventions; module with lowest `K`-type `k` → AutomorphicFormsOnReductiveGroups §6.9; existence iff `k_g ≥ g − u − v/2` → §6.9; uniqueness → §6.9 (unique irreducible quotient); eigenvalues `0, ±(k_i − i)` → §6.9; discrete series for `k_g > g` → §6.9 with §2.4; regularity criterion → §3.4 itself.

Overlap check: read SiegelModularForms, Rank24LatticeConstructions, OrthogonalTamagawaAndLatticeMass (on `main`; the closest open ones are revisions of the last, and the list by results and headings is empty); nothing shared. The owner of `ρ_k` is AutomorphicFormsOnReductiveGroups §6.9.

Source independence: changed passages only; 5 passages (the §3.4 sentence, its *Needs:* line, the Layer 3 dependencies, the scope bullet, the §6.9 contract bullet) compared with 1 source (CT20 §5.2 and footnote 15), none shared beyond the forced inequality and the names Enright, Howe and Wallach; largest share CT20, 122 of 182 source-key citations; no layer added, removed or reordered, so contents not compared.

Research link: the targets are the level-one classifications of Chenevier–Lannes (2014) and Chenevier–Taïbi (2020), which rest on Arthur's multiplicity formula and Taïbi (2017); Chenevier–Taïbi (2019) realise the weight-13 forms on the Leech lattice. §3.4 is the archimedean input of CT20 §5.2. Rests on the README's sources.

## Not verifiable

- None in the changed passages.

## Source issues

- **Error** in CT20 at §5.2, p. 42: the source says the eigenvalues `0, ±(k_i − i)` of the infinitesimal character of `ρ_k` are distinct exactly when `k_g > g`; it should be that they are distinct when `k_g > g`, the converse failing for `g = 1`, `k = 0` (eigenvalues `0, ±1`); affects nothing.

## For the human reviewers

- **Declared gaps.** `packages/LevelOneAutomorphicFormsForClassicalGroups/design/plan.json` still lists `sp2g-lowest-weight-modules`, which this head replaces by a citation of AutomorphicFormsOnReductiveGroups §6.9, and lacks `scalar-lowest-weight-packet-character`, which the README declares at line 3123.
- **Supplier overlap.** The discrete-series clause of the supplier's new §6.9 is also stated by RiemannHypothesisForDirichletLFunctions/DiscreteSeriesCoefficientsAndAutomorphicMetrics §6.8 on `main`, and by the §6.8a an open revision adds to AutomorphicFormsOnReductiveGroups. This roadmap's citation is unaffected.
