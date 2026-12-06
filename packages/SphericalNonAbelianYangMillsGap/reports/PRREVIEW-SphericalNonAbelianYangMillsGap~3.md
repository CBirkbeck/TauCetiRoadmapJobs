# Review of SphericalNonAbelianYangMillsGap (pull request #3912 at 79d43a5)

**Verdict:** rejected

**Summary.** Rejected: the rewritten roadmap no longer claims the Yang–Mills mass gap, but what replaces it is seven identities between real numbers, of which the first is false (`C_M 4 ≈ −0.581`, while `C_M_four ≈ +0.017`), the "Szegő limit" is not the limit of the defined quantity, and the rest follow from Mathlib in a few lines and mention no chain, Hamiltonian or state. No target carries a source locator and no library is planned, so correcting the statements would leave nothing for an implementer to build. There are three findings, four small corrections and two format notes; the scope and the reliance on the author's own Physlib contributions are left to the human reviewers.

## R01 (P1) — `C_M 4 = C_M_four` is false: with the stated definitions the left side is negative and the right side positive

Layer 1 item 1 (README line 19) and `C_M_four_eq` in `Suggested.lean` ask an implementer to prove a false equation, and items 2 and 3 then say nothing about `C_M`. With `Nreal 4 = 5` and `theta 4 = π/5`, `sin(π/10) = (√5 − 1)/4`, so `4 sin²(π/10) = (3 − √5)/2` and `CoherenceConstantSq 4 = ((3 + √5)/2) / (25/4) = 2(3 + √5)/25 ≈ 0.4189`. Hence `C_M 4 = (2√5 − 19)/25 ≈ −0.5811`, whereas `C_M_four = (94 − 42√5)/5 ≈ +0.0170`. The negation `C_M 4 ≠ C_M_four` elaborates as a proved theorem against the pinned Mathlib (from `sin x > x − x³/6` and `√5 < 2.238`). More generally `CoherenceConstantSq d = 1 / (N² sin²(π/(2N)))` with `N = d + 1`, and `sin(π/(2N)) ≥ 1/N` by concavity, so `C_M d ≤ 0` for every `d`, with equality only at `d = 0`: a "strictly positive dimensionless mass constant" cannot come from this definition at any `d`.

The definition is therefore not the intended object. The Conventions call it "the normalized coherence ratio on the `d`-site open tight-binding chain" (line 14) without saying which ratio of which state. The repair is a definition from the chain itself (the state, the two observables whose variances are multiplied, the normalisation), with a source locator, and a Check that evaluates it at `d = 1` and `d = 2` by hand; only then can a closed form at `d = 4` be stated.

## R02 (P2) — `π² / 3 − 3` is not the limit of `C_M(d)`, and no source is cited for it

The Summary calls `π² / 3 − 3` "its Szegő asymptotic limit" (line 3) and Layer 1 is titled after it. For the `C_M` defined here, `N² sin²(π/(2N)) → π²/4`, so `C_M(d) → 4/π² − 1 ≈ −0.5947`, not `π²/3 − 3 ≈ +0.2899`. In `Suggested.lean` `szegoBound` is a bare constant related to `C_M` by no statement: `C_M_four_lt_szego` compares two closed-form numbers (`0.0170 < 0.2899`) and never mentions `C_M d` for general `d` or a limit. The only reference offered is a whole chapter of Szegő's 1939 book, attached to no statement. Either state the limit as a target (`C_M d → szegoBound` as `d → ∞`, for the corrected definition of R01, with monotonicity if "bound" is meant) and give the theorem or equation that proves it, or drop the words "Szegő", "asymptotic" and "limit".

## R03 (P1) — The roadmap plans no library: every target is an identity between free real numbers that Mathlib closes in a few lines, and none names an object of the tight-binding chain

A roadmap develops a general library whose headline theorems need what it builds. Here the layers define no chain, no Hamiltonian, no dispersion relation, no current operator and no state; `maxCurrent`, `tau_step`, `MandelstamTammEnergyCost` and `hoppingEnergyGap` are closed-form expressions in `t`, `a`, `ħ` and `cos(π/(N+1))`, and the theorems are algebra on them. Each true target that was tried was closed in a separate copy against the pinned Mathlib: `tau_step_cancels_lattice_spacing` by `abs_mul`, `abs_of_pos` and `field_simp`; `hopping_energy_gap_eq_mandelstam_tamm` by unfolding and `field_simp`; `maxCurrent_four_eq` by `norm_num [Real.cos_pi_div_five]; ring`; `C_M_four_pos` by `linarith` from `√5 < 2.238`. Nothing called Mandelstam–Tamm or Lieb–Robinson is stated: the Mandelstam–Tamm inequality is a statement about variances of observables in a state, and here its name is given to the definition `ħ / (2 τ)`. No target has a locator, and the four references are cited at the level of a book chapter or a whole article, for no particular statement.

The Scope section says the actual content (chain Hamiltonians, current expectation values, the operator inequality) is formalised in an outside library, which is neither Mathlib nor Tau Ceti at the pins nor a roadmap, so it cannot be imported and is not planned here either. This cannot be repaired by editing sentences: once R01 and R02 are corrected the folder still asks an implementer for nothing. A roadmap that could be accepted would own the objects: the open-chain hopping operator on `ℓ²(Fin N)`, its spectrum `2t cos(kπ/(N+1))` and eigenvectors, the current and position observables, and the variance inequalities as theorems about states, each with a published locator; whether that is in scope for this project is for the human reviewers.

## C01 — The title, the description and the folder name describe three different things

The folder is `SphericalNonAbelianYangMillsGap`, the title and README are about a tight-binding chain, and the description says the pull request "Reframes this roadmap", although the roadmap is not on main: the pull request adds it. The description's "published … references (with locators)" is not what the head shows (chapter-level references, attached to no target), and "all target definitions and theorem signatures checked against Mathlib" should say that they elaborate, since one of them is false (R01). The description should say that the pull request adds a new roadmap folder whose name no longer matches its subject, or the folder should be renamed.

## C02 — Three hypotheses are not needed

`hopping_energy_gap_eq_mandelstam_tamm` (Layer 3 item 1) holds for all real `ħ`, `t` and all `N`, without `t ≠ 0` and `2 ≤ N`: when `2|t|cos(π/(N+1)) = 0` both sides are `0` by Lean's division convention, and this version elaborates as proved. Likewise `tau_step_cancels_lattice_spacing` (Layer 2 item 1) holds without `t ≠ 0`. If the hypotheses are kept to exclude the junk value `tau_step = 0`, say so; otherwise drop them.

## C03 — `phi` is Mathlib's `Real.goldenRatio`

`phi = (1 + √5)/2` in `Suggested.lean` equals `Real.goldenRatio` (`Mathlib/NumberTheory/Real/GoldenRatio.lean`) by `rfl`. Use the library's constant instead of a second definition; `maxCurrentFour`, which only names the right-hand side of one theorem, can then be written inline.

## C04 — The outside library's module is named in the wrong namespace

The Scope section (line 37) places the Mandelstam–Tamm and velocity-band material in `Physlib.CondensedMatter.TightBindingChain`. In `leanprover-community/physlib` that directory holds only the basic chain file; the Mandelstam–Tamm and speed-limit files are under `PhyslibAlpha/CondensedMatter/TightBindingChain/` (for example `MaxCurrentState/MandelstamTamm.lean`, `Current/SpeedLimit.lean`), which is also where the four cited pull requests are titled. Name the module that holds what is credited.

## N01 — Pull-request numbers and a search URL stand in the README

Line 37 lists four pull-request numbers of another repository and line 45 a search URL for an author's merged pull requests. A README is timeless and credits an outside formalisation by repository, module and commit.

## N02 — Targets are a numbered list, and the definitions have no docstrings

The layers give their targets as list items, not as `### k.n` subsections, while the docstrings in `Suggested.lean` refer to "1.1", "2.3" and so on; and none of the ten definitions in the Lean file has a docstring saying what it is.

## Earlier findings

Against the review of `121ffd6`: R01 (headline is the open Yang–Mills problem) — the claim is gone, the text was replaced wholesale; repaired by removal. R02 (undefined objects) — partly: the new quantities have formulas, but "coherence ratio", "mass constant" and "threshold" still have no definition from a chain (R01, R03 above). R03 (curvature `2/N`) — the sentence is gone. R04 (no `Suggested.lean`) — repaired: the file exists and elaborates. R05 (edit of the top-level `README.md`) — repaired: the pull request now changes only the roadmap folder. R06 (supplier contracts) — the section is gone; the roadmap now cites no roadmap. C01, C02, N01 — the passages are gone; the description is new (C01 above).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 `C_M 4 = C_M_four` | `d = 4`; also `d = 0`, `d → ∞` | LHS `(2√5 − 19)/25 ≈ −0.5811`; RHS `≈ +0.0170`. `C_M 0 = 0`; limit `4/π² − 1 ≈ −0.5947`. Negation proved in Lean. | False | R01 |
| 1.2 `0 < C_M_four` | — | `42√5 ≈ 93.915 < 94`; value `≈ 0.01703`. Closed by `linarith`. | True; about a constant only | R03 |
| 1.3 `C_M_four < szegoBound` | — | `0.01703 < π²/3 − 3 ≈ 0.28987`. | True; not a statement about `C_M` | R02 |
| Summary: Szegő limit `π²/3 − 3` | `d → ∞` | `N² sin²(π/2N) → π²/4`; `C_M → −0.5947`; claimed `+0.2899`. | False for the stated definition | R02 |
| 2.1 `a / maxCurrent t a N = tau_step t N` | `N = 0` (cos = −1), `N = 1` (cos = 0), `t = 0` | `N = 1`: `a/0 = 0 = 1/0`. `t = 0`: both `0`. General: `a/(2a|t|c) = 1/(2|t|c)`. Proved without `t ≠ 0`. | True | C02 |
| 2.2 `0 < tau_step t N` | `N = 2`; `N = 1`, `t = 0` as controls | `N ≥ 2`: `π/(N+1) ≤ π/3`, cos ≥ 1/2 > 0. `N = 1` or `t = 0`: value `0`, hypotheses needed. | True | none |
| 2.3 `maxCurrent t a 4 = φ·|a t|` | `N = 4` | `2 cos(π/5) = (1 + √5)/2 ≈ 1.61803` both sides. Two tactics with `Real.cos_pi_div_five`. | True; padding | R03, C03 |
| 3.1 Mandelstam–Tamm identity | `t = 0`, `N = 1`, `N = 0` | `ħ/(2·(1/(2|t|c))) = ħ|t|c`; zero denominator: both sides `0`. Proved with no hypotheses. | True; hypotheses unused | C02, R03 |
| 3.2 Check at `N = 2` | `N = 2` | `cos(π/3) = 1/2`: `maxCurrent = |a t|`, `tau_step = 1/|t|`. | True | none |
| `phi` | — | `phi = Real.goldenRatio` by `rfl`. | Duplicate of Mathlib | C03 |

- Downstream use: "on the `d`-site open tight-binding chain the coherence ratio minus one is positive and bounded by its Szegő limit" (from the Summary; the README names no consumer), 4 clauses: the chain and its state → no provider; the coherence ratio → `CoherenceConstantSq`, which is not that object (R01); positivity at `d = 4` → false for the definition (R01); the limit → no target, no locator (R02).
- Source locators checked against the text: 0; no target carries a locator and the worker's sample found no target by heading.
- Library declarations opened at the pin: `Real.goldenRatio` (`Mathlib/NumberTheory/Real/GoldenRatio.lean`), `Real.cos_pi_div_five` (`Mathlib/Analysis/SpecialFunctions/Trigonometric/Basic.lean`), `Real.sin_gt_sub_cube`.
- Cross-roadmap citations: none in the README. Outside credit: the four cited Physlib pull requests (1711, 1745, 1746, 2122) exist, are by the author and are merged; the module path is misnamed (C04).
- Dependency check: `depcheck: 51 roadmaps, 247 edges, 0 problem(s)`; no UPWARD or CYCLE line. Changes outside the folder: none.
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning (7); all 19 elaborated signatures compared with the README, no lost binder (no section variables). One-tactic probe: four of the six true theorems closed in one to four tactics; the seventh is false.
- Duplication: no roadmap on main states tight-binding chains or the Mandelstam–Tamm inequality; Mathlib has the golden ratio.
- Overlap check: the three closest-roadmap lists are empty; nothing shared. Ownership against open pull requests: searched by "tight-binding" and "Mandelstam", none found.
- Source independence: 0 passages compared with 0 sources (no locator below chapter level; no source text was opened); largest share: none, 0 of 0 locators; contents comparison not applicable (three layers of scalar identities map onto no chapter sequence).
- Research link: none found. The four references are standard (Ashcroft–Mermin 1976, Lieb–Robinson 1972, Mandelstam–Tamm 1945, Szegő 1939), but no stated target is a result of any of them; rests on the README alone.

## Not verifiable

- The four references: not fetched, since no statement is attached to any of them; in particular whether Chapter XII of Szegő's book concerns "Toeplitz and Chebyshev sums", as the reference list says, was not checked.
- What the author's files in `PhyslibAlpha` prove (the velocity band `(threshold, maxCurrent]`, the operator inequality): the files were located by name, their statements were not examined.

Automatic checks set aside as false positives: none.

## Source issues

- none

## For the human reviewers

- Scope: the headline targets are closed-form identities in real numbers (`Suggested.lean`, all seven theorems); no refereed source states them, and the only material they connect to is the author's own merged Physlib contributions (README lines 37, 45).
- Scope: the folder name still announces a Yang–Mills mass gap; "dimensionless mass constant" and "mass-gap constant" (README lines 1, 3) are not terms of the cited literature that I could place, and the defined quantity is never positive.
- Licence: no declaration appears copied from `leanprover-community/physlib`, but the names `maxCurrent` and `threshold` come from its `PhyslibAlpha` files; its licence was not read.
- Not tested: no source has any share of locators, so wording and arrangement were compared with nothing.
