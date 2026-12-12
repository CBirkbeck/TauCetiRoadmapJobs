# Review of PDE (pull request #3027 at 61d121e)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 145 changed lines since `8703658`. The change is the two added sections, §3.2a (upper semicontinuous subharmonic functions) and §3.4a (the Riesz representation on balls and Hartogs' lemma), with their overview, contract, Examples, Dependencies and References lines; the statements, routes and Checks were recomputed, the eight Demailly locators re-read, the cited library names opened at the pins, and the three roadmaps that consume the sections read against them. No finding: accepted, with one small correction (in untouched text, for a separate pull request) and two format notes, none blocking. Nothing is left for a human to decide.

## C01 — Untouched text: `TauCetiRoadmap/PDE/README.md`, section "From Tau Ceti" and §§1.6, 3.2, 5.4, cites six library names that the pinned libraries do not contain

A reader who searches the pinned Tau Ceti (`f98bd9c`) or Mathlib for `TauCeti.sq_le_integral_Ioi_sq_add_deriv_sq` and `TauCeti.sq_le_integral_sq_add_deriv_sq` (line 356), `TauCeti.W1p.isCompactOperator_valueL_restrictL` (line 362; the file it names now has `W1p.isCompactOperator_value_restrictL`), `MeasureTheory.Lp.exists_w1p_value_eq_of_memSobolev_one` (line 383), `TauCeti.exists_neg_constant_laplacian_eq_mul_eq_zero_on_frontier_pos` (line 596; the file it names now has `exists_laplacian_eq_mul_eqOn_zero_frontier_pos_of_neg`) and `TauCeti.PDE.exists_ae_value_le_add_mul_rpow_mul_sqrt_setIntegral_of_inv_add_eq_inv` (line 2450) finds nothing. The contract says its line numbers are those of revision `2fd255d` (line 287), which is not the pin. The change neither touches nor relies on these passages; for a separate pull request: give the names the pin has.

## N01 — Two line numbers in the new Mathlib contract bullet are one off at the pin

In the bullet added under "From Mathlib" (lines 242–243), `UpperSemicontinuous` is at line 316 of `Mathlib/Topology/Semicontinuity/Defs.lean` and `EReal` at line 36 of `Mathlib/Data/EReal/Basic.lean` at the pinned Mathlib, not 317 and 35 (`MeasureTheory.LocallyIntegrableOn` is at line 50, as written). A line number after a declaration's name drifts with each commit; the name and the file alone would stay true.

## N02 — Untouched text: `TauCetiRoadmap/PDE/Suggested.lean`, line 190, elaborates with a warning that is not a `sorry`

In the body of `w1pVanishingOnSubmodule`, the `simpa using map_zero …` is closed by `simp` alone, and the linter says so. The pull request does not change this file; for a separate pull request: write `simp` there.

## Previous findings

- No finding (P1 or P2) was open: the previous review accepted.
- C01 of the previous review (the route of §3.4a (b) took a limit point of maximising points without choosing the subsequence along which they converge) — repaired: the route now reads "there are a compact `K`, a constant `c`, a subsequence `u_{k_j}` and points `x_j ∈ K` with `u_{k_j}(x_j) ≥ −c` and, `K` being compact, `x_j → x₀`", and the open-and-closed set "contains `x₀`".
- C02 of the previous review (untouched text: library names absent at the pin) — not repaired, in untouched text the change does not affect; it is C01 above, now with six names.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §3.2a mean and definition | `log|x|` on `|x| = r`; the `0`/`−∞` step function at a centre on `|x| = 1`; `u ≡ −∞`; `n = 1` | `log r`; an arc of positive measure at `−∞` gives mean `−∞ < 0`; `−∞ ≤ −∞`; two-point sphere `(0 + (−∞))/2 = −∞` | holds; third Check excludes the model sending `−∞` to `0` | none |
| §3.2a (a) | `log|x|` in `ℝ²`; `−1/|x|` in `ℝ³`; `0`/`−∞` on two disjoint balls | sphere means `log r`, `−1/r`; ball means `log r − ½`, `−3/(2r)`; increasing, limit `−∞ = u(0)`; disjoint case not `L¹_loc` | holds; connectedness needed | none |
| §3.2a (b) | `|x|²` on the unit ball; `0`/`−1` on two balls; `u ≡ −∞` | supremum `1` not attained; attains `0`, not constant; constant | holds; Demailly 4.13 | none |
| §3.2a bullet | Demailly 4.12 d), e); `TauCeti.SubharmonicOn` | field `∃ᶠ r in 𝓝[>] 0, u x ≤ ⨍ y in ball x r, u y` with `ContinuousOn` | ball form along `r_ν → 0` matches | none |
| §3.4a (a), `n = 2` (seeded sample) | `log|x|`; `|x|²` | `0 − (2π)⁻¹log(1/|x|)·2π = log|x|`; `P = 1`, `μ = 4dx`, potential `1 − |x|²`, gives `|x|²` | holds; sign opposite to Demailly's `G_r ≤ 0`, consistent | none |
| §3.4a (a), `n = 1` | `|x|` on `(−1, 1)`; pinned kernels | `newtonianKernel 1 x = −|x|/2`, corrector at pole `0` is `−1/2`, Green kernel `(1 − |y|)/2`; `1 − 2·(1 − |x|)/2 = |x|` | holds; kernel without `1/2` gives `2|x| − 1` | none |
| §3.4a mass bound | `log|x|`, `K = {0}`, radial `ψ` | `μ(K) = 2π = ∫uΔψ = 2πψ(0)`; `ψ ≥ 1_K` gives `μ(K) ≤ ∫ψ dμ` | holds; Demailly 4.21, proof | none |
| §3.4a `n = 2` Needs clause | `newtonianKernel 2`, `ballGreenCorrector 2` | constant `(2·0·π)⁻¹ = 0` in both, so `ballGreenKernel 2 ≡ 0` | "vanishes identically for `n = 2`" true; `planarGreenKernelDisk` used | none |
| §3.4a (b) | `k·log|x|`; `(1/k)·log|x|`; `0, −1, 0, −2, …`; all `≡ −∞` | `k log ρ → −∞`; `L¹` norm `∝ 1/k`, `u_k(0) = −∞ < 0`; zeros converge; first alternative | holds | none |
| §3.4a (b) `limsup` clause | `u_{k_j}(x) ≤` ball mean, `L¹_loc` limit, radius `→ 0` | `limsup ≤` mean of `u` over `B(x, r) → u(x)` by §3.2a (a) | holds | none |
| §3.4a route of (b), repaired passage | `x_j → x₀`, `B(x₀, ρ/2) ⊆ B(x_j, ρ) ⊆ B(x₀, 2ρ)` for large `j` | `∫_{B(x₀,ρ/2)}(u_{k_j} − C) ≥ ∫_{B(x_j,ρ)}(u_{k_j} − C) ≥ (−c − C)·|B_ρ|` | `x₀` lies in the set; route sound | none |
| §3.4a third Check | dense poles, `u_k = v/k` | `∫_D log(2/|x − q|) ≤ π log 2 + π/2 ≈ 3.75 ≤ 2π`; `u_k(q_m) = −∞`, limit `0` | true | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.2a | PDE §3.1 (own section) | yes | yes | the changed sections cite no other roadmap |
| §3.4a | PDE §§3.1, 3.2a, 3.4 (own sections) | yes | yes | Weyl's lemma, the Green and Poisson kernels of the ball |

- Source locators checked against the text: 8, all in `demailly-agbook` Chapter I §4 (4.12 at line 1523, 4.13 at 1542, 4.14 at 1556, 4.17 at 1625, 4.18 at 1632, 4.19 at 1652, 4.21 at 1686 with the mass bound at 1690–1700, 4.22 a) at 1717; printed pages 33–37).
- Library declarations opened at the pins: `TauCeti.SubharmonicOn` and `SubharmonicOn.le_of_le_sphere` (`Analysis/InnerProductSpace/Harmonic/Subharmonic.lean`), `ballGreenKernel`, `ballGreenCorrector`, `ballPoissonKernel` (`Analysis/PDE/GreenFunction/Ball.lean`), `ballPoissonIntegral` (`Analysis/PDE/PoissonIntegral/Ball.lean`), `planarGreenKernelDisk` (`Analysis/PDE/GreenFunction/Disk.lean`), `newtonianKernel` (`Analysis/PDE/FundamentalSolution/Euclidean/Basic.lean`); Mathlib `UpperSemicontinuous`, `EReal`, `MeasureTheory.LocallyIntegrableOn`.
- Cross-roadmap citations resolved: the change cites only PDE's own sections. Its consumers at this head, CapacityAndFinePotentialTheory (Conventions, §§1.1, 1.3), ComplexComparisonPartII (C5.4a onwards) and SingularHermitianMetricsAndL2Methods (§§0.2, 0.3a), cite §3.2a (a), (b), its last item and §3.4a (a), (b) for what those state.
- Record of the README at the merge base: no heading removed or retitled, two added (3.2a, 3.4a); the 4 deleted lines are extended in place. No file outside the roadmap folders is changed.
- Dependency check: `depcheck: 37 roadmaps, 162 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/PDE/Suggested.lean`: no error; the warnings are `declaration uses sorry` and the one of N02. The pull request does not change `Suggested.lean`, so the `#check @name` comparison and the one-tactic probe were not run.
- Headline theorems: §§3.2a and 3.4a are supporting results for consumers, not headlines; `Suggested.lean` states neither, and an `EReal`-valued subharmonic carrier is not at the pins.
- The description's text on PDE ("PDE gains §3.2a … and §3.4a"; "None of PDE, … loses or renumbers a section or gains a supplier") agrees with the head.

Overlap check: read CapacityAndFinePotentialTheory, EllipticSystemsAndElasticity, RealVariableHarmonicAnalysis (main) and DispersiveHarmonicAnalysis (open) for the objects of the change (upper semicontinuous subharmonic functions, the Riesz measure and representation on balls, Hartogs' lemma). PDE owns all three; CapacityAndFinePotentialTheory cites PDE §§3.2a and 3.4a for them and owns superharmonic functions and the Riesz decomposition on Greenian sets; the other three share nothing.

Source independence: changed passages only; 11 passages (both statements, the routes of each section, the bullet, the Checks, the Examples sentence) compared with 1 source (`demailly-agbook` Ch. I §4), none shared beyond standard names and formulas; Hörmander could not be read; largest share of the README's citations Gilbarg–Trudinger; contents not compared (no layer added, removed or reordered).

Research link: Layers 3–5 are the classical elliptic theory of Gilbarg–Trudinger (1983). The added §§3.2a and 3.4a supply the subharmonic-function input (Demailly's book, Ch. I §4; Hörmander 1990, Theorem 4.1.9) to the pluripotential theory of ComplexComparisonPartII and to CapacityAndFinePotentialTheory. Rests on the README's overview and references and on `demailly-agbook`.

## Not verifiable

- Hörmander, *The Analysis of Linear Partial Differential Operators I*, Theorem 4.1.9 (§3.4a (b)): a Springer book with no legal open copy and no text in the sources cache; the locator was not opened. The statement was checked by computation and its compactness half against Demailly 4.21.
- The seeded sample targets other than §3.2a and §3.4a (1.1, 1.3, 2.2, 3.1, 3.3, 4.2, 4.3, 4.4, 5.6, 6.1, 7.1, 7.3, 8.2) lie in text the change neither touches nor affects, and are outside a review of the change.

Automatic checks set aside as false positives: the check that the roadmap's Lean files build with `sorry` as the only warning reported a failure, but the build does not fail: every module compiles with no error, and the one extra warning is a style linter's remark (a `simpa` that `simp` alone closes) at line 190 of `TauCetiRoadmap/PDE/Suggested.lean`, in the proof of a kept definition's `zero_mem'` field, in a file this pull request does not change (the line is on `main` at the merge base). It is recorded as format note N02 for a separate pull request, not as a finding.

## Source issues

- **Misprint** in demailly-agbook at Theorem 4.18, proof, printed page 35: the source derives the inequality between the mollification and the function from (4.19), a corollary stated after 4.18 and deduced from it; it should be formula (4.11) with the sub-mean-value inequality 4.12; affects nothing.

## For the human reviewers

- none
