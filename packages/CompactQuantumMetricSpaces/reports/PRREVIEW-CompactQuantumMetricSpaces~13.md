# Review of CompactQuantumMetricSpaces (pull request #10467 at ae1afbc)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 7 changed lines since `93b9b6d`. The change rewrites one Check of §0.1 (the self-adjoint part of a C*-algebra): the sentence on `main` that a definition by the C*-norm of `a²` gives the same value as the order-unit norm is false (`A = ℂ`, `a = 2`: 2 against 4), and the new text, `√‖a²‖ = ‖a‖` with that instance, is true. Accepted with no finding, no small correction and no format note; nothing is left for a human to decide.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §0.1 Check: `−r·1 ≤ a ≤ r·1` iff spectrum in `[−r, r]` iff `‖a‖ ≤ r` | `A = ℂ`, `a = 2`; `A = ℂ²`, `a = (1, −3)`; `A = M₂(ℂ)`, `a = diag(1, −3)`; `r < 0` | `a = 2`: holds iff `r ≥ 2`, `‖a‖ = 2`. `(1, −3)`: iff `r ≥ 3`, norm 3. `r < 0`: both sides false in a nonzero algebra | true | none |
| §0.1 Check: `‖a²‖ = ‖a‖²`, so `√‖a²‖ = ‖a‖` for self-adjoint `a` | `a = 2` in `ℂ`; `(1, −3)` in `ℂ²`; `a = 0` | `‖4‖ = 4 = 2²`, `√4 = 2`; `‖(1, 9)‖ = 9 = 3²`; `0 = 0` | true | none |
| §0.1 Check: for `A = ℂ`, `a = 2` the order-unit norm is 2 and `‖a²‖ = 4` | direct | `inf {r ≥ 0 : −r ≤ 2 ≤ r} = 2`; `‖4‖ = 4` | true; refutes the sentence of `main` | none |
| §0.1 Check: `‖a⁺‖` gives 0 on `a = −1` | `A = ℂ`; the zero algebra | `(−1)⁺ = 0`, so `‖a⁺‖ = 0`, while the order-unit norm of `−1` is 1 when `1 ≠ 0`; in the zero algebra both are 0, so "nonzero" is needed for the contrast | true | none |
| §0.1 target (order-unit norm, interval formula, `‖e‖ = 1`), which the Check cites | `selfAdjoint ℂ = ℝ`, `e = 1`, `a = 2`, `r = 2` and `r = 1.9` | `‖2‖ ≤ 2` and `−2 ≤ 2 ≤ 2`; `‖2‖ ≤ 1.9` false and `2 ≤ 1.9` false; `‖1‖ = 1` | consistent with the new Check and with the API bullet on `selfAdjoint A` (nonzero unital) | none |

- Scope of the change: a correction of one Check; no section, target, source or Lean declaration added or removed; passes without more.
- Source locators checked against the text: 0 in the changed passage (it carries none); none of the seeded sample's sections is changed or affected. `rieffel99` line 101 opens §1 on order-unit spaces, the locator of the untouched target.
- Library declarations opened at the pin: `IsSelfAdjoint.norm_mul_self` (`Mathlib/Analysis/CStarAlgebra/Basic.lean`), `norm_le_iff_le_algebraMap` (`Mathlib/Analysis/CStarAlgebra/ContinuousFunctionalCalculus/Order.lean`): both agree with the Check.
- Cross-roadmap citations in the changed passage: none (no `| section | cites | found | states what is used? | note |` row is owed). Dependency check: `depcheck: 165 roadmaps, 1143 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 93b9b6d71320 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `TauCetiRoadmap/CompactQuantumMetricSpaces/Suggested.lean`: `sorry` warnings only; the file is unchanged by the pull request. Automatic checks: all passed.
- Record at the merge base: 7 layers, none removed, retitled or added; no heading or item removed. Fingerprint record: `CompactQuantumMetricSpaces.0.1` is `strengthened`; the Check's assertion changed (a false identity replaced by a different, true one with a new instance), so this is not a pure rewording and the kind stands. Nothing changed outside the folder besides that record.
- Pull request text: title and description agree with the head (the instance `A = ℂ`, `a = 2`; the example uses `√‖a²‖`; no Lean file changes).
- Overlap check: read HeisenbergImprimitivity, HilbertModules, SpectralManifolds; nothing shared. The three other open pull requests that change this roadmap (#6810, #10445, #10461) merge cleanly with this head and touch other passages.
- Filed text: none found.

Source independence: changed passages only; 1 passage (the Check of §0.1) compared with 1 source (`rieffel99` §1), none shared; the arrangement was not compared, since the diff adds, removes or reorders no layer.

Research link: the roadmap states Rieffel's compact quantum metric spaces and quantum Gromov–Hausdorff distance (Rieffel 1998, 1999, 2000), up to the continuity of quantum tori (Rieffel 2000, Theorem 9.2); README Summary and References.

Scope: mainstream mathematics — the change adds no target. Headline sources as the README's References give them: Rieffel, Doc. Math. 3 (1998) and 4 (1999), and Mem. Amer. Math. Soc. (Gromov–Hausdorff distance for quantum metric spaces); I read the arXiv texts (math/9807084v2, math/9906151v2, math/0011063v4), not the publishers' pages.

## Filed text

Filed text: none found.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
