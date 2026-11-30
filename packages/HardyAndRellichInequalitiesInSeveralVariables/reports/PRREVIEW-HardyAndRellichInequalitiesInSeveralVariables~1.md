# Review of HardyAndRellichInequalitiesInSeveralVariables (pull request #3334 at bc1d88f)

**Verdict:** accepted

**Summary.** Accepted: no finding. All nine statements survive the degenerate cases (dimension 0, 1, 2, `p = 1`, `R ≤ 0`, `Ω = ∅` and `Ω = E`), every route was rederived, every numerical Check was recomputed exactly, and the nine source locators agree with the texts. There are two small corrections (a Mathlib lemma cited for a step it does not give, and a pointer to Checks that do not contain the dimension-0 argument) and two format notes, none blocking. Three questions are left to the human reviewers: an unpublished set of lecture notes among the sources, the licence remark on reuse of outside formalisations, and who owns the Hardy inequality that YangMillsConnectionsAndCaloricGauge requests of PDE.

## C01 — The mean value inequality cited in the route of 1.1 gives a bound by a constant, not the bound `g(r) ≤ ∫_r^∞ f`

In the first case of the route of 1.1 (README line 84–85) the ray estimate `g(r) ≤ ∫_r^∞ f` is attributed to `norm_image_sub_le_of_norm_deriv_le_segment'`, and the supplier contract (line 498) repeats it. That lemma (`Mathlib/Analysis/Calculus/MeanValue.lean`, line 326) concludes `‖f x − f a‖ ≤ C * (x − a)` from a uniform bound `‖f′‖ ≤ C`; it does not give an integral of the pointwise bound. An implementer cannot fall back on the fundamental theorem of calculus either, because `F` is an arbitrary real normed space, not assumed complete.

The estimate itself is true. The declaration that gives it without completeness is `image_norm_le_of_norm_deriv_right_le_deriv_boundary'` (same file, line 280), applied with the comparison function `B(ρ) = ∫ f` along the ray. Replacing the name in the route, in the `*Needs:*` line's wording and in the contract is enough.

## C02 — The Conventions send the reader to the Checks for the case `n = 0`, but no Check contains that argument

The Integrals convention (line 54–55) says that for `n = 0` "the statements hold for the reason given in their Checks". For 1.1 and 4.1 the reason is in the Route, not in a Check; for 2.1 and 2.2, which are stated without a nontriviality hypothesis, it is given nowhere. Both do hold on `E = {0}`: `0 ∉ tsupport u` forces `u(0) = 0`, the derivative of any map out of the zero space is `0`, and every integrand is then `0` (in 2.1 the right side carries the factor `‖0‖^(2 − 0) = 0`).

Writing "for the reason given in their routes" and adding the sentence above to 2.1 and 2.2 would make the convention true as written.

## N01 — The function `ψ(t) = (1 − t²)²` of the Checks of 1.3 and 1.4 is `C¹` but not smooth at `±1`, while the route takes `ψ` smooth; the computed ratios `4R²/(R² + 12)` and `R²/3` are right, so one word ("a `C¹` profile") suffices.

## N02 — Bazan–Neves state Lemma 3.1 for `n ≥ 3`; the attribution in 1.1 ("for `p = 2` and `s = −2a` it is their Lemma 3.1") gives only `a < (n − 2)/2`. Adding "`n ≥ 3`" there keeps the attribution exact; the statement of 1.1 is not affected.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 `hardy_le` | `n = 0` both cases; `n = 3, p = 2, s = 0`, `u = (1 − r²)³`; ray reduction with `α = n − 1 + s − p` | `n = 0`: left `0` (weight `0^(s−p) = 0`, resp. `u(0) = 0`). `4096π/3003 ≤ 4 · 6144π/5005`, ratio `10/9`. Tail/prefix constants `(p/|α + 1|)^p` | holds | none |
| 1.1 against supplier | `ε = (n − 1 + s)/p` in HardyHilbertAndCarlemanInequalities §2.2 | `ε − 1 + 1/p = (n + s − p)/p`; `1 − 1/p − ε = (p − n − s)/p`; hypotheses `ε ≷ 1 − 1/p` ⇔ `p ≶ n + s` | agrees | none |
| 1.1 route, mean value step | `norm_image_sub_le_of_norm_deriv_le_segment'` opened | conclusion `‖f x − f a‖ ≤ C (x − a)`, constant `C` | wrong lemma | C01 |
| 1.2 `hardy_lt` | `p = 1`, `n = 3`, `u = (1 − r²)³`; `E = {0}`; `n = 1`, `u = x` for large `x` | `4π/8 = (1/2) · 4π · (1/4)`: equality at `p = 1`. `0 < 0` false. Both sides `⊤` | hypotheses needed, holds | none |
| 1.3 `hardy_sharp` | `n = 3, p = 2, s = 0`, `ψ = (1 − t²)²`; `c = 0`; `E = {0}` | `∫ψ² = 256/315`, `∫ψ′² = 256/105`, ratio `4R²/(R² + 12)`, `25/7` at `R = 10`; limit `|a|^(−p)` | holds | N01 |
| 1.4 `hardy_critical_unbounded` | `n = 3, p = 2, s = −1`; `0 < p < 1` | ratio `R^p ∫|ψ|^p/∫|ψ′|^p = R²/3`; exponent `s − p + n − 1 = −1` | holds | none |
| 2.1 `groundState_identity` | `n = 0, 1, 2`; `n = 3`, `u = cos θ (r − 1)⁴(2 − r)⁴` | `n = 0`: `0 = 0`. `n = 2`: weights `1`. `652π/2297295 − (1/4)(2π/328185) = 1297π/4594590` | holds | C02 |
| 2.2 `hardy_log_remainder` | `R ≤ 0`; `n = 0`; `n = 1`; substitution `r = R e^(−t)` | `u = 0`; `0 ≤ 0`; `∫ r (∂_r v)² dr = ∫ w′²`, `∫ v²/(r log²) dr = ∫ w²/t²`, constant `4` | holds | C02 |
| 3.1 `rellich_le` | `n = 5`, `u = (1 − r²)³`; `n = 5, 6` constants; `Δ|x|^(−2)` | `∫(Δu)² = σ(S) · 512/143`, `∫u²/|x|⁴ = σ(S) · 1024/3003`, ratio `21/2 ≥ 25/16`; `(n−4)²/4 + n − 4 = n(n−4)/4`; `−2(n − 4)|x|^(−4)` | holds | none |
| 3.2 `rellich_sharp` | radial formula at `a = (n − 4)/2`; `c = ⊤` | coefficients `n − 2 − 2a = 2`, `a² − (n − 2)a = −n(n − 4)/4`; weight `r^(−2a−4+n−1) = r^(−1)` | holds | none |
| 4.1 `hardy_convex_le` | `Ω = ∅`, `Ω = E`; `Ω = (0,1)`, `p = 2`, cubic bump; no compact support | `0 ≤ 0`; `d = ⊤`, left `0`; left `1867655/968884224 − 729 log 2/262144 ≈ 5.194e−8`, right `1/394240` | holds | none |
| Laplacian convention | `Laplacian.laplacian` on `E → ℝ` | instance `InnerProductSpace.instLaplacian`, trace of the second derivative (`Mathlib/Analysis/InnerProductSpace/Laplacian.lean`, line 138) | intended object | none |
| Conventions, `n = 0` | 1.1, 2.1, 2.2, 4.1 on `E = {0}` | each side `0` | true, misplaced pointer | C02 |

- Source locators checked against the text: 9 of 9 (BazanNeves2010 lines 196, 286, 407, 747; Davies1998 lines 84, 97, 297; Frank2011 lines 216, 228 with the proof at 236–262); pages as printed.
- Library declarations opened at the pin: 15 (`HaarToSphere.lean` 76, 114, 143; `MeanValue.lean` 280, 326; `Markov.lean` 131; `InnerProductSpace/Calculus.lean` 155; `IntegrationByParts.lean` 226; `Laplacian.lean` 138, 171; `Bochner/Basic.lean` 1232; `LocallyConvex/Separation.lean` 124; `HausdorffDistance.lean` 75, 619; `Haar/InnerProductSpace.lean` 151). No Hardy or Rellich inequality of this kind in the pinned Mathlib or Tau Ceti.
- Cross-roadmap citations resolved on main: 7 (HardyHilbertAndCarlemanInequalities §2.2 with four declarations, §2.3 and its list of further work; UnboundedOperators §4.8; QuantumFoundations §4.2; PDE; YangMillsConnectionsAndCaloricGauge; MinimalSurfaces).
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line. Sole supplier roadmap HardyHilbertAndCarlemanInequalities, on main.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: `sorry` warnings only. `#check @name` for all nine declarations: each elaborated type compared with its README statement, nothing lost (`[Nontrivial E]` present on 1.2–1.4; all binders explicit); nothing changed.
- One-tactic probe (`simp`, `rfl`, `exact?`) on a copy: none of the nine closes. No padding; all nine headlines of the README are stated, none through a stand-in.
- Pull request text read against the head: adds a new roadmap, nine theorems, no definitions, supplier on main; no sentence contradicted.
- Overlap check: read BlochLandauAndSchottky, FirstDirichletEigenvalueAndFaberKrahn, DispersiveHarmonicAnalysis, HardyHilbertAndCarlemanInequalities, YangMillsConnectionsAndCaloricGauge, ComplexHessianEquations; nothing shared (HardyHilbertAndCarlemanInequalities owns the half-line inequalities, cited here; YangMillsConnectionsAndCaloricGauge requests the `ℝ^d` inequality and states none).

Source independence: 14 passages compared with 3 sources, none shared; largest share BazanNeves2010, 6 of 13 locators; contents compared with BazanNeves2010 (§2 Hardy, §3 Caffarelli–Kohn–Nirenberg, §4 Rellich): independent, Layers 2 and 4 have no counterpart there and its §3 has no layer here.

Research link: Layers 1 and 3 are the sharp Hardy and Rellich inequalities of Bazan–Neves (2010), Layer 2 the ground state representation in Frank (2011), Layer 4 the convex-domain inequality in Davies's review (1998); 1.1 is the estimate YangMillsConnectionsAndCaloricGauge requests. Rests on the README's references and on the three texts read.

## Not verifiable

- The six outside Lean repositories of the "Prior formalization" paragraph (file names, statements, licences, commits): not opened; no statement of the roadmap depends on them.
- The authorship attributions of other roadmaps in the pull request description: not checked against the git history.

## Source issues

- **Misprint** in Frank2011 at proof of Lemma 1.5, pp. 4–5: the source says the expansion of the squared gradient of `ωv` ends with `|v|²|∇v|²`, twice; it should be `|v|²|∇ω|²`; affects nothing.

## For the human reviewers

- Licence: Frank2011 is a "first draft" of lecture notes (Frank2011 line 8), unpublished, read from the author's own page; it is cited for 1.2, 1.3 and 2.1 only as a locator.
- Licence: the README (lines 450–451) says an implementer "may reuse or adapt" six outside Lean developments, one of which (atlas-lean) it describes as carrying a notice restricting use for model training.
- Scope: YangMillsConnectionsAndCaloricGauge (README line 2501) declares the `ℝ^d` Hardy inequality as a gap supplied by PDE; 1.1 here states its smooth case and leaves the Sobolev extension to PDE, which states neither on main.
