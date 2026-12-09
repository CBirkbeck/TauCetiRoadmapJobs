# Review of LevelOneAutomorphicFormsForClassicalGroups (pull request #4856 at 34bb553)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 19 changed lines since `6efc72c`. Accepted, with no finding. The change replaces the declared gap for the lowest-weight modules `ρ_k` with citations of AutomorphicFormsOnReductiveGroups §6.9, which this pull request adds. That section states everything §3.4 takes from it: the Enright–Howe–Wallach criterion `k_g ≥ g − u − v/2`, uniqueness, the infinitesimal character `0, ±(k_i − i)`, and the identification with the holomorphic discrete series for `k_g > g`. It uses the same normalisation as §3.4, its Checks and CT20 §5.2 with footnote 15. There is one small correction on a changed line, and a second small correction and a format note on untouched text; none of them blocks. Two bookkeeping facts are left to the human reviewers.

## C01 — The changed scope bullet cites AutomorphicFormsOnReductiveGroups §6.9, but its list of topics does not name what §6.9 provides

In the bullet under "It leaves to named roadmaps, by section" (lines 2883–2887), the list of topics before the colon covers holomorphic discrete series but not the unitary lowest-weight modules `ρ_k` or their existence criterion. A reader who wants to know who owns `ρ_k` for `k_g ≤ g` cannot tell from the scope that it is §6.9. That includes the small scalar weights used in §§3.8–3.13, where `ρ_k` is not a discrete series. After "holomorphic discrete series", one could add "the unitary lowest-weight modules of `Sp_{2g}(ℝ)` and their Enright–Howe–Wallach criterion".

## C02 — Untouched text: README, the §1.3 *Needs:* line and the ReductiveGroups contract: `gap:split-orthogonal-regular-form` asks ReductiveGroups for an identification that its §9B.6 already states

The contract "What ReductiveGroups must provide (gap:split-orthogonal-regular-form)" (lines 3230–3233) and the phrase "ReductiveGroups Layer 9 with the identification requested there" in §1.3 (lines 230–231) present as missing something that ReductiveGroups on `main` already supplies. ReductiveGroups §9B.6, under "Split forms and the pinned models", identifies `SO(q_{2n+1})` with the pinned model of the adjoint `B_n` datum. It identifies `SO(q_{2n})`, `n ≥ 2`, with the pinned model of the `D_n` datum. Its split forms, `q_l = Σ_{i≤n} x_i x_{l+1−i}` plus `x_{n+1}²` for odd `l` (Conventions for §§9B.5–9B.8), are the contract's two forms: `q₃ = x₁x₃ + x₂²` and `q₄ = x₁x₄ + x₂x₃`. Since `SO(q_l)` is a group scheme over `ℤ`, the comparison on `ℤ₂`-points follows by base change. The repair belongs in a separate pull request: replace the contract with a citation of ReductiveGroups §9B.6, and in §1.3 replace "with the identification requested there" with "§9B.6".

## N01 — Untouched text: the headings "4.13 Mass tables through SO₁₇ and Sp₁₆" (line 1477) and "4.17 The masses of Sp₁₆" (line 1556) name masses that the sections say are not determined

The headings could read "Mass tables through SO₁₃ and Sp₁₂" and "Recovery with part of the masses known".

## Previous findings

The previous review of this folder, made at `efa4dca` in another pull request, had no finding. Its small correction and its format note concern untouched text that this change does not affect. Neither is repaired; they appear above as C02 and N01.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §3.4 existence criterion = supplier §6.9 = CT20 footnote 15 | `g = 3`, `k = (1,0,0)` | `u = 2`, `v = 1`, bound `0.5`; `0 ≥ 0.5` false in all three; theta from `O(p)` gives `p/2 + λ`, so no such lowest type | agree | none |
| Same, `v/2` term | `g = 4`, `k = (2,2,1,1)` (§6.9 Check) | `u = 2`, `v = 2`, bound `1`, holds; without `v/2`, `1 ≥ 2` fails; theta lift of `det` of `O(2)` has type `(2,2,1,1)` | criterion right | none |
| Same, `g = 2` | `(1,0)`, `(2,1)`, `(3,1)` | bounds `0.5`, `0.5`, `1`: fail, hold, hold; `O(2)` theta types `(1+a,1)` give `(2,1)`, `(3,1)` | agree | none |
| §3.4 infinitesimal character via §6.9 | `ρ` for `Δ_c⁺ ∪ Δ(𝔭⁻)`, `g = 2` | `ρ_c − ρ_n = (½,−½) − (3/2,3/2) = (−1,−2)`; `k = (3,3)` gives `(2,1)` = §6.8 parameter at `k = 3` | agree | none |
| §6.9 discrete-series identification | `g = 2`, `k = (4,3)` | `λ = (3,1)` regular, `λ + ρ_n − ρ_c = (3,1) + (1,2) = (4,3) = k` | agree | none |
| §3.4 regularity, clause `a_i + a_j ≠ 0` | `g = 2`, `k = (2,1)` | exists (`1 ≥ 0.5`); `a = (1,−1)`, eigenvalues `0, ±1, ±1` repeated; singular | clause needed and right | none |
| §3.4 regularity versus discrete series | `g = 1`, `k = 0` | `a = −1`, eigenvalues `0, ±1` distinct, regular; `k > g` false; `ρ₀` trivial (§6.9 Check) | README right; CT20 sentence overstated (Source issues) | none |
| §3.4 Check `(1,1)` against §6.9 Check | `g = 2`, `k = (1,1)` | `u = 2`, `1 ≥ 0` holds; `a = (0,−1)` singular in both texts | agree | none |
| §3.4 *Needs:*, Layer 3 dependencies `§§6.7–6.9` | supplier headings at this head | §6.7, §6.8, §6.9 present; §6.9 needs only §§2.4, 6.1, 6.8, LieHighestWeight, LieGroups | resolve; no cycle | none |
| Contract bullet "§6.9" against supplier §6.9 | four clauses | lowest `K`-type `F_k`, criterion, character `0, ±(k_i − i)`, discrete series for `k_g > g`: each stated there | matches | none |
| Scope bullet (C01) | topics against §§ list | §6.9 added to §§; topics omit lowest-weight modules, which differ from discrete series for `k_g ≤ g` | slip | C01 |
| C02: `gap:split-orthogonal-regular-form` against ReductiveGroups §9B.6 | `n = 1`, `n = 2` | `q₃ = x₁x₃ + x₂²`, `q₄ = x₁x₄ + x₂x₃` in both texts; `B_n` adjoint, `D_n` for `n ≥ 2` | already provided | C02 |

- Source locators checked against the cached text: CT20 §5.2, footnote 15 (CT20 lines 1701–1708, printed p. 41) and the infinitesimal-character paragraph (CT20 lines 1720–1726, printed p. 42), cited by §3.4 and by the supplier's §6.9. None of the fifteen seeded targets lies in the changed or affected passages.
- Library: the pinned Mathlib and Tau Ceti have no unitary lowest-weight `(𝔤, K)`-modules. Tau Ceti's `TauCeti/Algebra/Lie/HighestWeight/LowestWeight.lean` concerns the lowest weight `w₀λ` of a finite-dimensional module, so nothing is duplicated.
- Cross-roadmap citations resolved at this head: AutomorphicFormsOnReductiveGroups §§2.4, 6.7, 6.8, 6.9; ReductiveGroups §9B.6 on `main`, for C02. No other open pull request renumbers AutomorphicFormsOnReductiveGroups Layer 6. The ten open heads that change it keep §§6.1–6.8, and one adds a §6.8a.
- Automatic checks: all passed, the targeted build included. Dependency check: `depcheck: 48 roadmaps, 191 edges, 0 problem(s)`, with no UPWARD or CYCLE line. Every file changed outside this folder lies in one of the pull request's own folders, and nothing outside `TauCetiRoadmap/` changes.
- Elaboration with `lake env lean`: `sorry` is the only warning (lines 92, 135, 148, 160). `Suggested.lean` is unchanged since the merge base, so no signature comparison or one-tactic probe was due. The elaborated signatures of all eight declarations show no dropped binder.
- The roadmap as a record: the merge base and this head have the same eight layers with the same titles, and no heading or id is removed. No open pull request drops an id this README cites. The three that change this roadmap's pull-request files conflict only in other folders.
- Pull request's text: the table row "AutomorphicFormsOnReductiveGroups … §6.9" and "Every cited roadmap is on `main`" hold for this folder. No supplier is added or dropped here, and the README has no sentence counting its contracts.
- Declared gaps: eight remain in the README, with their contracts at lines 3050, 3102, 3113, 3123, 3144, 3169, 3219 and 3230, and the acceptance is conditional on them.

Downstream use: §3.4, `ρ_k` and its infinitesimal character, used by §§3.5, 7.1, 6 clauses: dominant `k` → Conventions; module with lowest `K`-type `k` → AutomorphicFormsOnReductiveGroups §6.9; existence iff `k_g ≥ g − u − v/2` → §6.9; uniqueness → §6.9 (unique irreducible quotient); eigenvalues `0, ±(k_i − i)` → §6.9; discrete series for `k_g > g` → §6.9 with §2.4; regularity criterion → §3.4 itself.

Overlap check: read SiegelModularForms, Rank24LatticeConstructions and OrthogonalTamagawaAndLatticeMass on `main` (the closest open roadmaps are revisions of the last; the list by results and headings is empty). None of them owns lowest-weight `(𝔤, K)`-modules, so nothing is shared. The owner of `ρ_k` is AutomorphicFormsOnReductiveGroups §6.9.

Source independence: changed passages only; 5 passages (the §3.4 statement, its *Needs:* line, the Layer 3 dependencies, the scope bullet and the §6.9 contract bullet) compared with 1 source (CT20 §5.2 and footnote 15). None is shared beyond the forced formula and the names Enright, Howe and Wallach. The largest share is CT20, 122 of 182 source-key citations, unchanged by the diff. No layer is added, removed or reordered, so the contents were not compared.

Research link: the targets are the classifications of Chenevier–Lannes (2014) and Chenevier–Taïbi (2020), resting on Arthur's multiplicity formula and Taïbi (2017). Chenevier–Taïbi (2019) realises the weight-13 forms on the Leech lattice. §3.4 is the archimedean input of CT20 §5.2. The line rests on the README's sources.

## Not verifiable

- None in the changed passages.

## Source issues

- **Error** in CT20 at §5.2, p. 42: the source says the eigenvalues `0, ±(k_i − i)` of the infinitesimal character of `ρ_k` are distinct exactly when `k_g > g`; it should say only that they are distinct when `k_g > g`, since `g = 1`, `k = 0` gives the distinct `0, ±1`; affects nothing.

## For the human reviewers

- **Declared gaps.** `packages/LevelOneAutomorphicFormsForClassicalGroups/design/plan.json` still lists `sp2g-lowest-weight-modules`, which this head replaces with a citation of AutomorphicFormsOnReductiveGroups §6.9. It lacks `scalar-lowest-weight-packet-character`, which the README declares at line 3123.
- **Supplier overlap.** The discrete-series clause of the supplier's new §6.9 is also stated, for every Hermitian group, by RiemannHypothesisForDirichletLFunctions/DiscreteSeriesCoefficientsAndAutomorphicMetrics §6.8 on `main`. The open revision #3027 adds the same statement as AutomorphicFormsOnReductiveGroups §6.8a. This roadmap's citation is unaffected.
