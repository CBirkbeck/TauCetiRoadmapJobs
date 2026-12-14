# Review of AbelianAndTauberianTheoremsForLaplaceIntegrals (pull request #5881 at 3880b07)

**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review (the false closed form for `f = sin` in a Check of 2.1) is repaired, and so are its four small corrections and its format note; the repairs introduce no false statement, and the file elaborates with `sorry` as the only warning. There is one small correction (a half-plane in the new uniqueness argument of 5.1) and no format note; it does not block. As before, none of the three books cited could be read legally, so no page or theorem number was checked against the text; that, and the relation of `Suggested.lean` to the author's lean-SFIT, are left to the human reviewers.

## C01 — The uniqueness step of 5.1 shows the transform of `Φ − Φ′` vanishes "on `Re s > 0`", but the support theorem it then applies asks for agreement on `Re s > σ_c`, which can be a larger half-plane

In the proof route of 5.1 (line 520): "the transform of `Φ − Φ′` vanishes on `(0, ∞)`, hence on `Re s > 0` by holomorphy (§1.5 there) and the identity theorem, so `Φ = Φ′` almost everywhere by LaplaceTransformConditionalConvergenceAndAbscissae §4.2 at `h = 0`". That section, as it stands at the supplier's head, asks for an entire `G` equal to the transform on `Re s > σ_c` of the function, here `D = Φ − Φ′`, and only `σ_c(D) ≤ 0` is known (from `D = O(t)`). An implementer who takes `G = 0` therefore has to show that the transform vanishes on all of `Re s > σ_c(D)`, not only on `Re s > 0`. The same argument gives it: the transform is holomorphic on `Re s > σ_c(D)` by §1.5, that half-plane is connected and contains `(0, ∞)`, and the two bounds of §4.2 hold for `G = 0` with `C = 0`. Writing "hence on `Re s > σ_c(Φ − Φ′)`" for "hence on `Re s > 0`" makes the step match the theorem it cites.

## Previous findings

- R01 — repaired: the Check of 2.1 reads "`f = sin` has `s F(s) = s/(s² + 1) → 0` and `F(s) → 1`" (at `s = 2`: `2/5`, the transform `1/5` times `2`).
- C01 (previous) — repaired: Conventions now say "5.3 is stated for `ℂ` … the rest is `E`-valued, including the norm identity 5.2", and list the density statement of 3.1 and the function forms of 3.6 as scalar.
- C02 (previous) — repaired: the supplier's §4.2 is now stated for `f : ℝ → E` (README and `ae_eq_zero_Ioi_iff_exists_entire` at its head), and 5.1 spells out the uniqueness argument; see C01 above for one half-plane in it.
- C03 (previous) — repaired: 4.1 and `hasAsymptoticExpansion_atTop_of_singularity` take `π/2 < ψ < π`, with a paragraph on why `ψ = π` is left out.
- C04 (previous) — repaired: the kernel is `firstPassageKernel`, with the relation `ψ_a(t) = (a/t) · TauCeti.heatKernel t a` in Conventions, a Check of 6.1 and the docstring.
- N01 (previous) — repaired: `tendsto_average_of_tendsto_smul_improperLaplace` now carries the absolute-convergence conjunct for real `x > 0`.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 2.1, Check for `f = sin` | `s = 2`, `s = 1/2` | `s F(s) = s/(s²+1)`: `0.4`, `0.4`; the old `s²/(s²+1)`: `0.8`, `0.2`; `F = 1/(s²+1)`: `0.2`, `0.8` | Check now true | none |
| 3.1 Abel to Cesàro, new conjunct | `τ > 0`, `τ ≤ 0`, `M < 0`, `f = cos` | `∫₀^∞ e^{−xt}‖f‖ ≤ ∫₀^{τ⁺}‖f‖ + M/x < ∞`; `M < 0` makes the a.e. bound false (vacuous); `cos`: `x²/(x²+1) → 0`, mean `sin t/t → 0` | holds; same pattern as 2.1 and 3.2 | none |
| 4.1 singular expansion, `ψ < π` | `(s+1)^{−1/2}` at `ψ = 3π/4`; `ψ → π`; Doetsch's `ψ = π` data restricted | principal power holomorphic on `|arg(s+1)| ≤ ψ < π`; coefficient `1/Γ(1/2)`, `f = e^{−t}(πt)^{−1/2}` exact; subsector hypotheses inherited | holds; restriction loses no conclusion | none |
| 5.1 uniqueness of `Φ` | `D = Φ − Φ′` Lipschitz, `D(0) = 0`; `E`-valued | `σ_c(D) ≤ 0`; `G = 0`, `C = 0` meets both bounds of supplier §4.2 at `h = 0`; needs vanishing on `Re s > σ_c(D)` | holds; half-plane misnamed | C01 |
| Conventions, scalar and `E`-valued sections | 5.2, 5.3, 3.6, 3.1 density in Lean | `eLpNorm_top_eq_widderNorm` has `f : ℝ → E`; 5.3 has `r : ℝ → ℂ`; density statement on real `L¹` | text agrees with Lean | none |
| 6.1 `firstPassageKernel` and the library kernel | `a = 1`, `t = 2`, `n = 1` | `ψ_1(2) = 0.0880163317`, `TauCeti.heatKernel 2 1 = 0.1760326634`, kernel of 6.2 `= 0.3520653268`; `ψ − (a/t)K = 0`, `(πt)^{−1/2}e^{−a²/4t} − 2K = 0` | Check true to all digits given | none |
| 6.1 pair, 6.3 semigroup (renamed only) | statement text against the previous head | identical up to the name `firstPassageKernel` | unchanged | none |

Rows for the statements the change does not touch stand as in the previous review, of `2a09875`.

Supplier citations of the changed sections:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | AsymptoticExpansions §4.1 | yes (main) | yes | complex Gamma integral `∫₀^∞ t^{s−1} e^{−zt} dt = Γ(s) z^{−s}` for `Re s > 0`, `Re z > 0`; used at exponent `ν + 1` with `Re ν > −1` and `Re z > 0` in the sector |
| 3.1 | (no other roadmap) | — | — | *Needs:* names Tau Ceti and Mathlib only |
| 4.1 | SpecialFunctionsGamma §8.1 | yes (main) | yes | Hankel's loop integral |
| 4.1 | AsymptoticExpansions §4.2 | yes (main) | yes | Watson's lemma in a sector |
| 5.1 | LaplaceTransformConditionalConvergenceAndAbscissae §1.5 | yes (open pull request, named in the description) | yes | holomorphy on `Re s > σ_c` |
| 5.1 | LaplaceTransformConditionalConvergenceAndAbscissae §3.1 | yes | yes | linear substitutions |
| 5.1 | LaplaceTransformConditionalConvergenceAndAbscissae §4.2 | yes | yes | now `f : ℝ → E`; agreement asked on `Re s > σ_c` (C01) |
| 6.1 | LaplaceTransformConditionalConvergenceAndAbscissae §3.2 | yes | yes | transform of the primitive, `Re s > 0` |
| 6.3 | LaplaceTransformConditionalConvergenceAndAbscissae §§3.4, 4.2 | yes | yes | one factor absolutely convergent; uniqueness at `h = 0` |

- Source locators checked against the text: 0; the changed passages add no locator, and the books behind the sampled sections 3.1, 4.1, 5.1, 6.1 and 6.3 (Doetsch, ABHN, Widder) are unreadable here. The new sentence "Doetsch allows `ψ = π`" is listed under Not verifiable.
- Library declarations opened at the pins: `TauCeti.heatKernel` (`TauCeti/Analysis/PDE/HeatKernel/Basic.lean`: `(4πt)^(−n/2) exp(−‖x‖²/(4t))`, arguments `t` then `x`, real-valued, `n` the dimension of a real inner product space), which is what the README and the docstring say of it.
- Cross-roadmap citations resolved: the 8 rows above, the supplier read at the head of its open pull request, the others on main; StochasticCalculus §6.2 (prose of 6.1) exists on main.
- Elaboration: `Suggested.lean` elaborates with 18 `sorry` warnings and nothing else; the elaborated types of the three changed theorems and of `firstPassageKernel` agree with the README (the four declarations whose type does not mention `CompleteSpace` are the three copied definitions and `widderNorm`, whose bodies do not need it; no theorem lost a binder).
- Padding probe: each of the 18 theorems tried with `first | rfl | simp | infer_instance` on a scratch copy; none closes, the new conjunct of 3.1 included.
- Dependency check: `depcheck: 28 roadmaps, 116 edges, 0 problem(s)`; no UPWARD or CYCLE line. Against main the pull request changes nothing outside the folder.
- Automatic checks: all passed on this head.
- Pull request text against this head: the title, the 18 headlines and 18 `sorry`, the two owned definitions (`widderNorm`, `firstPassageKernel`), the `E`-valued §4.2 and the pins agree with the head; no sentence is contradicted.

Overlap check: read LaplaceTransformConditionalConvergenceAndAbscissae (open), AsymptoticExpansions (main), InfinitelyDivisibleLawsAndTriangularArrays (main); nothing shared: the improper transform, its rules, the support theorem and Post–Widder inversion are the first's, absolutely convergent Watson and the Gamma integral the second's, Karamata for measures the third's; the first names this roadmap as the consumer of its §4.2 for `E`-valued functions.

Source independence: changed passages only; 0 passages compared with 0 sources (none of the three books could be read); largest share ABHN, 18 of about 57 locators; contents not compared with any source, and the change adds, removes or reorders no layer.

Research link: the README names no research article as its goal; its targets are the Abelian and Tauberian chapters of Arendt–Batty–Hieber–Neubrander (2011), Doetsch (1974) and Widder (1946), and the supplier's consumer list names companion roadmaps on the Stieltjes and Kontorovich–Lebedev transforms. Rests on the README and the supplier's README only.

## Not verifiable

- The new sentence of 4.1 that Doetsch's Theorem 37.1 allows `ψ = π`, with the two rays on the two sides of a cut: Doetsch 1974 is Springer, paywalled, recorded as uncertified.
- Every locator into Doetsch 1974, Arendt–Batty–Hieber–Neubrander 2011 and Widder 1946, as in the previous review: the first two are paywalled, and no legal copy of the third was found.

Automatic checks set aside as false positives: none failed.

## Source issues

- none

## For the human reviewers

- **Not tested.** The source with the largest share of locators (Arendt–Batty–Hieber–Neubrander, 18 of about 57) and the other two books could not be read; wording and arrangement were not compared with any of them.
- **Licence.** The README's "Prior formalization" section says lean-SFIT (the author's repository, Apache 2.0, commit `33d8c89`) states or proves parts of 2.1, 3.2 and 6.1–6.3; `Suggested.lean` was not compared with that repository.
- **Scope.** All sources are published monographs (1946, 1974, 2011); the README names no research article or later theory that the headline theorems serve beyond companion transform roadmaps.
