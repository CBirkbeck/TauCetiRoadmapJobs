# FIX-RT-ContinuousRankLatticesAndFiltrationsPartIV~2: repair of red-team round 2

Both passes accept the roadmap with no finding (no P1, no P2). Pass a has one format note (N01). Pass b has one small correction (C01) and one format note (N01). The three items do not overlap. I applied all three, after checking each against the supplier, the pins and the journal. The "For the human reviewers" sections of both passes (scope and licence questions) list no finding, so nothing changed because of them.

## RT-ContinuousRankLatticesAndFiltrationsPartIV~2a/N01 (format note) — applied

Old: the Conventions bullet "Shift lattices" ended "… and a base point o."

New: it ends "… and a base point o with val(o) = 0 and o ≤ shift_s(o) for every s ≥ 0."

These are the base-point conditions of LatticeSystemsWithRealScalingAndPlaces §1.1 (see Evidence).

## RT-ContinuousRankLatticesAndFiltrationsPartIV~2b/C01 (small correction) — applied

`filtrationDist_inf_sq_add_filtrationDist_sup_sq_eq` is deleted from `Suggested.lean`. README 2.3(b) keeps the statement and its Checks.

- 2.3's "Lean:" sentence now names only the inequality.
- The Conventions list of stated sections reads "2.3 (the inequality)" and names Pythagoras as a consequence.
- The module docstring says the same.

## RT-ContinuousRankLatticesAndFiltrationsPartIV~2b/N01 (format note) — applied

In `sources.toml`, Cor18 changes from `year = 2017` to `year = 2018`. This now matches the key, the README's References entry and the venue line. The journal prints "Tome 10 (2018)" (see Evidence).

## Evidence

- **2a/N01.** At its pull request's head, LatticeSystemsWithRealScalingAndPlaces §1.1 gives both conditions in the third bullet of its definition, and its `IsShiftLattice` has them as the fields `val_base_eq_zero` and `base_le_shift_base`. The `IsShiftLattice` restated in `Suggested.lean` already carries both fields.
- **2b/N01.** The journal's own article page (DOI 10.5802/cml.49) prints "Confluentes Mathematici, Tome 10 (2018) no. 2, pp. 3-49". The article went online on 2019-03-03, the date Crossref gives as "issued". 2017 is the year of arXiv v1.
- **2b/C01, other citations.** No other roadmap on main, at an open head, or in a board package cites the deleted name.
- **2b/C01, the derivation.** Write d for `filtrationDist`. Let x, y ∈ 𝔉(L). The inequality `filtrationDist_inf_sq_add_filtrationDist_sup_sq_le` at three quadruples gives Pythagoras:
  - (x, x, y, x) gives d(x ⊓ y, x)² + d(x ⊔ y, x)² ≤ d(y, x)².
  - (x, x ⊓ y, x ⊓ y, y) gives d(x, y)² ≤ d(x, x ⊓ y)² + d(x ⊓ y, y)².
  - (x, x ⊔ y, y, y) gives d(x ⊓ y, y)² ≤ d(x, x ⊔ y)².

  The other inputs are:
  - d(u, u) = 0, since `relRank val (u a) (u (a − r)) = 0` for antitone u and r > 0.
  - Symmetry of d, from `add_comm` inside the definition of `filtrationDist`.
  - x ⊓ y and x ⊔ y lie in 𝔉(L) (LatticeSystemsWithRealScalingAndPlaces §§1.5(a) and 2.4).

  This is the route of README 2.1(b). Deleting the restatement follows the treatment of 4.3(b) in round 1. The theorem stays a README target.
- **2b/C01, the pattern.** I checked every other theorem of the file for a derivation in a few lines from another stated declaration. None has one.
  - `rankDist_add_rankDist_supConv` (4.2), the vanishing of the triangle defect, is a separate headline of the Summary. Getting it from `supConv_eq_iInf_sup` needs two more steps: the meet-over-t argument for the strong inclusion, and the triangle-equality criterion of ContinuousRankLatticesAndFiltrationsPartIII §2.2(c). That criterion is a theorem about modular valuations in another roadmap and is not available to the file.
  - `filtrationDist_inf_sq_add_filtrationDist_sup_sq_le` (2.3) does not follow from 2.2 in a few lines. It needs the shift-lattice structure on 𝔉(L) built by LatticeSystemsWithRealScalingAndPlaces §2.4.
  - `isSquareIntegrableFiltration_iInf_iSup_and_tendsto_of_monotone` (3.3) does not follow from 3.2 in a few lines either. It needs the same structure and the left regularisation.

  Pass a found the same in its own one-tactic test. These theorems stay.

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions, shift lattices: val(o) = 0 and o ≤ shift_s(o) for s ≥ 0 | ℝⁿ with base 0 and shift_s(F) = F + s·(1, …, 1); ℝ² with shift_s(a, b) = (a + s, b), base (0, 0); rank 0 with identity shifts; negative control ℝ² with shift_s(a, b) = (a − s, b) | val(0) = 0 and shift_s(0) = (s, …, s) ≥ 0; val(0, 0) = 0 and (s, 0) ≥ (0, 0); o ≤ o; control: (0, 0) ≤ (−s, 0) fails for s > 0, and rank = −1 | the condition holds in the supplier's three Checks and excludes a negative rank, matching rank ≥ 0 in LatticeSystemsWithRealScalingAndPlaces §1.1 | bullet extended |
| Route of 3.2, first step, which uses the bullet | val(F_n) − val(o) ≤ rd(F_n, o) | val(F_n) ≤ val(F_n ⊔ o) and val(F_n ⊓ o) ≤ val(o) = 0, so val(F_n) ≤ val(F_n ⊔ o) − val(F_n ⊓ o) | holds; the base is an L² point, since rel(o, shift_r o) = val(o) − val(o) = 0 for r ≥ 0 | none |
| 2.3(b) Pythagoras, derived from the inequality (2b/C01) | two lines of K², normalised dimension, x = 1_(ℓ₁), y = 1_(ℓ₂) | at (x, x, y, x): 1/2 + 1/2 ≤ 0 + 1; at (x, x ⊓ y, x ⊓ y, y): 0 + 1 ≤ 1/2 + 1/2; at (x, x ⊔ y, y, y): 1/2 + 0 ≤ 1/2 + 0; so 1/2 + 1/2 = 1 | each instance is tight, and the identity holds | Lean restatement deleted, README target kept |
| 2.3(b), degenerate cases | val(⊤) = 0 (one-point L); x = y; x ≤ y | every distance 0, so 0 + 0 = 0; d(x, x)² + d(x, x)² = 0 = d(x, x)²; x ⊓ y = x and x ⊔ y = y, so 0 + d(x, y)² = d(x, y)² | holds | none |
| Junk values of `filtrationDist` | non-integrable integrand | the Bochner integral is 0 and `Real.sqrt` of it is 0; relRank ≥ 0 makes every integrand nonnegative, so sqrt(t)² = t on every value used | no sign issue in the derivation | none |
| Cor18 year | journal page, Crossref | "Tome 10 (2018)"; issued 2019-03-03 online; arXiv v1 March 2017 | volume year 2018 | `year = 2018` |

## Checks

- **Elaboration.** `lake env lean packages/ContinuousRankLatticesAndFiltrationsPartIV/Suggested.lean`, run from the content checkout: no error. There are 10 warnings "declaration uses `sorry`", one for each remaining theorem. No `TauCeti.*` module is imported, so nothing needed to be built first.
- **Binders (`#check @name`).** I put `#check @name` for all 23 declarations (13 definitions, 10 theorems) in one scratch copy of the file and elaborated it once. I compared each elaborated type with its README statement. Every type equals the one recorded for the previous head; the deleted theorem is the only change. The file has no `variable` or `include`, so no binder could be lost.
- **Dependency check:**

```text
depcheck: 60 roadmaps, 215 edges, 0 problem(s)
```

No UPWARD, CYCLE or moved line.

- **Section check:**

```text
sections: 0 finding(s) against 57ac747d4222 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

- **Gate failures listed in the brief:** none.

## Supplier citations of the changed text

No `*Needs:*` line and no Dependencies paragraph changed. The one changed sentence that cites another roadmap is the Conventions bullet.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, shift lattices | LatticeSystemsWithRealScalingAndPlaces §1.1 | yes (open head) | yes | third bullet of its definition: an element base with val(base) = 0 and base ≤ shift_s(base) for every s ≥ 0; Lean fields `val_base_eq_zero`, `base_le_shift_base` |

## For the maintainer

- `filtrationDist_inf_sq_add_filtrationDist_sup_sq_eq` has left this package's `Suggested.lean`. No roadmap on main, no open head and no board package cites it.
- No supplier addition: `additions.json` stays `{"additions": []}`, and `design/plan.json` is unchanged.
- Ownership against open pull requests: this round adds no construction, so no new ownership question arises.
- Nothing suspicious was found in the reviews' text.
