# Review of WeilPeterssonWelding (pull request #10938 at b1100d9)
**Verdict:** accepted

**Summary.** Accepted: the finite-energy hypothesis is now stated where §§1.2–1.3 use it, with the linear density as a negative Check, and the other changed passages (§§1.1, 2.3, 3.2, 4.2, the sanity-check docstrings and the Shen–Tang–Wu reference) are correct as far as they could be computed. There are no small corrections and two format notes carried from the previous review, none blocking. One question to the author and one to the human reviewers concern the Shen–Tang–Wu conventions, whose text could not be read.

## N01 — The Lean header imports another roadmap’s prototype.

Line 5 of `Suggested.lean` still imports `TauCetiRoadmap.PlanarQuasiconformalMaps.Suggested` (for `IsQuasisymmetric`, `beurlingAhlfors` and `IsQuasiconformalOn`), beside all of Mathlib at line 3. A roadmap's Lean file is meant to stand on the pinned Mathlib and Tau Ceti modules alone; the carriers taken from the other roadmap would then be named in the module docstring as what the affected statements lack.

## N02 — The README writes its formulas with TeX delimiters and commands.

From the two densities at line 4 and the display at lines 10–12 onwards, including the lines this change adds (the Check at lines 140–144, the reference at lines 480–483). Unicode or code spans say the same mathematics.

## Questions for the author

- The reference at lines 480–483 now says that the squared seminorm of STW (1.1) is `E(u)/(4π²)` and that STW (2.1) gives metric density `1/(2y)`. The second is consistent with the quarter stated next to it (`1/(2y)² = (1/4)·(1/y²)`). Could you confirm both factors against the journal text? I could not read the paper: the journal's host is not one the project's source service reads.

## Previous findings

- R01 — repaired: “Assume `HasHalfEnergy u`” opens §1.2 (line 87) and §1.3 (line 115); the Check at lines 140–144 computes the failure for `u(x) = x`. The repair introduced no new problem.
- C01 — repaired: the docstrings of `energy_add_const`, `coord_const`, `match_id` and `log_id` now begin “Sanity check for §…”.
- C02 — repaired: the STW entry links the journal's own record and its page 936.
- N01 — not repaired: written again above.
- N02 — not repaired: written again above.

## Verified sound

| Statement | Instance | Computed left | Computed right | Result | Change |
|---|---|---|---|---|---|
| 1.1 variance formula, now for finite-energy u | tent T = max(1−abs(x),0) on [0,1] | mean 1/2, V = 1/3 − 1/4 = 1/12 | pair integral 1/6, so 1/(2·1)·1/6 = 1/12; localized half-energy 1/2 | 1/12 = 1/12 ≤ 1/2 | — |
| 1.2 exponential_average with `HasHalfEnergy u` | u = 3 constant, p = 2 | E = 0, average of exp(2·0) = 1 | any C ≥ 1 | passes | — |
| 1.2 without the hypothesis (new Check) | u = x, I = [−R,R] | integrand 1 off the diagonal, E = ∞; mean 0 | (1/2R)·2·(exp(pR) − 1)/p = (exp(pR) − 1)/(pR) → ∞ | Check true; hypothesis needed | — |
| 1.3 length_coordinate with `HasHalfEnergy u` | u = log 2 | U(x) = 2x, onto, U(−2) = −4 | inverse slope 1/2, ratio of adjacent images 1 | passes | — |
| 1.3 without the hypothesis (new Check) | u = x | U(x) = exp(x) − 1 | range (−1, ∞), misses −1 | Check true | — |
| 2.3 matching_log, energy bound | u = log 2, v = 0 | h = 2x, log h′ = log 2, E = 0 | 2·0 + 2·C_M·0 = 0 | passes | — |
| 2.3 bound, sign and shape | u = T, v = 0 | h = coord(T), log h′ = T, E(T) | 2E(T) + 0 ≥ E(T); general case from E(a − b) ≤ 2E(a) + 2E(b) and §2.2 | passes | — |
| 3.2 coeff_bound under `HasFiniteLogDerivative h` | h = 2x + 1 | F_x = 2, F_y = 2i, μ = 0 | w = log 2, V = 0, C·0 = 0 | 0 ≤ 0 | — |
| 3.2 hypothesis separates | h = x³, w = log 3 + 2 log abs(x) | pairs in [2ᵏ,2ᵏ⁺¹]² contribute the same positive amount for every k (E is scale invariant, w(2x) − w(x) constant) | sum over k is ∞ | E(w) = ∞: excluded, as intended | — |
| 4.2 weld_lengths, weld_measure for finite-energy u, v | u = log 2, v = 0 | h = 2x, f = id, g = z/2; mass of [0,1] under first length 2 | lower preimage [0,2], mass 2 | passes | — |
| References, STW conventions | density 1/(2y) | area density 1/(4y²) | (1/4)·(1/y²) | internally consistent; source not read | Question |

The rows for untouched statements stand as in the previous review, of `a2d4079`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.3 | PlanarQuasiconformalMaps §7.2 | yes | yes | on main: two-sided ratio bound defining `IsQuasisymmetric M h` |
| 3.2 | PlanarQuasiconformalMaps §7.2 | yes | yes | on main: explicit formula of `beurlingAhlfors h`, with factor ½ on the real part and 1 on the imaginary part; F_x = ½∫a + i∫sgn(t)a recomputed from it |

- Previous finding R01 and corrections C01–C02 checked against the head; the 42 changed lines read in full; the seeded sample falls in the changed §§1.1, 1.2, 1.3, 2.3, 3.2 and 4.2, whose VW locators are unchanged.
- Lean: the change touches four docstrings only, no statement; `exponential_average`, `length_coordinate`, `matching_log`, `coeff_bound` and `weld_lengths` carry the hypotheses the README now states (`HasHalfEnergy u`, `HasFiniteLogDerivative h`).
- 2 supplier citations of changed sections resolved on main (PlanarQuasiconformalMaps §7.2 in the README and `IsQuasisymmetric`, `beurlingAhlfors` in its `Suggested.lean`).
- `depcheck: 158 roadmaps, 1111 edges, 0 problem(s)`
- `sections: 0 finding(s) against c11bd46dc781 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`
- Direct elaboration of `Suggested.lean`: 17 `sorry` warnings, nothing else. No supplier gap, no change outside the folder, no existing unit's fingerprint changed, `core = true` present. The automatic checks that failed are the TeX syntax and the import of a roadmap module (N01, N02).
- Pull request text: title and description read against this head; 17 admitted targets and 9 + 3 proved theorems counted in the file, as the description says; nothing contradicted.
- Filed text: none found.

Overlap check: read PlanarQuasiconformalMaps, PlanarLoopSoupIsomorphism, PlanarGaussianFreeField, LiouvilleQuantumGravityArea, ChordalConformalRestriction, QuasiconformalDeformationsOfRationalMaps; the change adds no object; nothing shared beyond what PlanarQuasiconformalMaps owns and this roadmap cites (quasisymmetry, the Beurling–Ahlfors extension).

Source independence: changed passages only: 8 changed passages read; they add hypotheses, one Check computed here and convention factors, and no wording was compared with STW, whose text could not be read; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: Viklund and Wang (2020), Theorem 1.2 and §2.2, use the marked matching to weld Dirichlet traces and study Loewner energy. Shen, Tang and Wu (2018) study the real-line Weil–Petersson characterization in universal Teichmüller theory. No cited author matches igor-kortchemski. §1.1 starts directly from pinned fractional energy and BMO.

Scope: mainstream mathematics — Complex analysis. Publisher records verified [Viklund–Wang, Geometric and Functional Analysis 30 (2020)](https://link.springer.com/article/10.1007/s00039-020-00521-9) for isometric welding and [Shen–Tang–Wu, Annales Academiæ Scientiarum Fennicæ Mathematica 43 (2018)](https://www.acadsci.fi/mathematica/Vol43/ShenTangWu.html) for real-line Weil–Petersson theory.

## Filed text

Filed text: none found.

## Not verifiable

- STW Theorems 1.2–1.3, and the factors now attributed to its (1.1) and (2.1) (`E(u)/(4π²)`, density `1/(2y)`): the source service refused the journal's PDF, its DOI landing page and a search by title (hosts in no licence class). Only the internal arithmetic of the quarter was checked.

## Source issues

- none

## For the human reviewers

- Can STW Theorems 1.2–1.3 and equations (1.1), (2.1) be checked against the journal edition? README lines 475–483 now link the journal's own record and PDF; the source service could not retrieve the paper, so its locators and convention factors are unread.
