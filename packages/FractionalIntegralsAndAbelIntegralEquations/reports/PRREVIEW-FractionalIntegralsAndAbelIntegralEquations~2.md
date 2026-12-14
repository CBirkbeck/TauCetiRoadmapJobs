# Review of FractionalIntegralsAndAbelIntegralEquations (pull request #5884 at 6957ecb)

**Verdict:** accepted

**Summary.** Accepted: the six small corrections of the previous review are all repaired, the repairs introduce no false statement, the new citations of RadonTransform and TemperedDistributionsHomogeneousAndPrincipalValue resolve at their open heads, and the new numbers recompute. There is one small correction (the step credited to RadonTransform is written without its range of orders, and at order `1` it contradicts this README's convention for order `0`) and no format note; it does not block. No source could be read legally, so the locators, the dating of the main source and the relation to the two prior formalizations remain for the human reviewers.

## C01 — The step `−D I^m_{−,2} = I^{m−1}_{−,2}` in *Downstream consumers* fails at `m = 1` under this README's own convention for order `0`

In the last sentence of the RadonTransform bullet (lines 743–745) the identity is given for "the integer orders" with no range. At `m = 1` its right side is `I^0_{−,2}`, which the Conventions make the junk value `0` ("the integral operators of order `0, −1, …` are the junk value `0`"), while `−D I^1_{−,2} f = f`: for `f = e^{−r²}`, `I^1_{−,2} f(t) = e^{−t²}` and `−(2t)⁻¹ d/dt e^{−t²} = e^{−t²}`, not `0`. RadonTransform §6.2 itself states the step as two cases: `−D I^m_{−,2} f₀ = I^{m−1}_{−,2} f₀` for `m ≥ 2`, and `−D I^1_{−,2} f₀ = f₀` almost everywhere. Write "for `m ≥ 2`, and `−D I^1_{−,2} f = f` almost everywhere".

## Previous findings

The previous review had no finding; its six small corrections are accounted for here.

- C01 — repaired: "RadonTransform owns the Radon transform of radial functions on `ℝⁿ`, `n ≥ 2`, its Weyl form and the radial inversion (§§6.1–6.2)"; the index-transform companion is gone; TemperedDistributionsHomogeneousAndPrincipalValue §§2.3, 3.1 is named.
- C02 — repaired: "Young's inequality for `(0, ∞)` with the measure `dx/x` (Tau Ceti's Young inequality, transported by `x = e^u`) gives `‖I^α_− f‖_{X²_c} ≤ ‖x^α f‖_{X²_c} ‖k_−‖_{X_c}`"; the `*Needs:*` line and the supplier contract list it.
- C03 — repaired: "`I^α_{−,2} 1` diverges for every `Re α > 0`, since the truncations `(R² − t²)^α/Γ(α + 1)` have modulus `(R² − t²)^{Re α}/|Γ(α + 1)|`"; the added values at `α = 0.2 + 0.1i` recompute.
- C04 — repaired: "The identity needs no hypothesis on `α`: under the absolute convergence it is Fubini's theorem for every complex `α`, and at the poles of `Γ` both sides are `0`"; Conventions and both docstrings say the same.
- C05 — repaired: the module docstring lists `euclideanAbelTransform_eq_weylIntegralSq` among the short interface lemmas, and 7.1 says "it is kept as the interface that carries Layers 4 and 6 to the Abel transform".
- C06 — repaired: integration by parts on an interval is now a prose target of 4.2 ("from the half-line identity above"), whose `*Needs:*` line lists 1.1 and 4.1; 1.2 no longer uses 4.2.

The three questions of the previous review: the Check of 7.1 now says the factor `1/2` is the one Deans prints; the inverse for `n ≥ 3` is stated to be RadonTransform's own (C01 above is about its wording); the edition of Rubin's book stays with the human reviewers.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 4.2 integration by parts, every complex `α` | `α = −1/2`, `f = 1_{(2,3)}`, `φ = 1_{(0,1)}`; `α = 0`; Lean signature | both sides `Γ(−1/2)⁻¹ · 4(2√2 − 1 − √3) = −0.10875`; at `α = 0` both `0`; no `0 < α.re` in Lean | true | none |
| 4.2 integration by parts on an interval (moved from 1.2) | zero extension, translation to `a = 0` | `I^α_−[g 1_{(0,b−a)}](y) = Γ(α)⁻¹ ∫_y^{b−a} (x − y)^{α−1} g = I^α_{b−} g(y)`; left side likewise | true | none |
| 5.1 bound on `X²_c` by Young | `α = 1`, `c = 1`, `f = e^{−y}`; kernel norm; weight shift | `∫ e^{−2x} x dx = 0.25 ≤ (B(1,1)/Γ(1))² ∫ e^{−2x} x³ dx = 0.375`; `‖k_−‖_{X_c} = B(c, Re α)/|Γ(α)|`; `x^{2 Re α} x^{2c−1} = x^{2(c+Re α)−1}` | true | none |
| 6.1 Check, divergence of `I^α_{−,2} 1` | `α = 0.6`; `α = 0.2 + 0.1i`, `t = 1.3` | `17.5573, 281.0955, 4455.5112` at `R = 10, 10², 10³`; `|Γ(1.2 + 0.1i)| = 0.912381`, moduli `2.74374, 17.37095, 109.60332` at `R = 10, 10³, 10⁵` | agree | none |
| 7.1 Check, factor `1/2` | `x = 0.6` | `√π · 1.72 · e^{−0.36} = 2.12695`, twice `1.06348` | agree | none |
| 7.1 Weyl form (docstring changed) | `n = 2` of the radial formula | `2 ∫_x^∞ f r (r² − x²)^{−1/2} dr = Γ(1/2) · (2/Γ(1/2)) ∫ …`, so `A = √π I^{1/2}_{−,2}` | true | none |
| Consumers: radial Radon transform as `π^{(n−1)/2} I^{(n−1)/2}_{−,2}` | general `n ≥ 2`; `n = 2`; `n = 3` | `|S^{n−2}| = 2π^{(n−1)/2}/Γ((n−1)/2)` against kernel constant `2/Γ((n−1)/2)`; `n = 2`: `A`; `n = 3`: `2π ∫_p^∞ f r dr` | true | none |
| Consumers: `−D I^m_{−,2} = I^{m−1}_{−,2}` | `m = 2`; `m = 1`, `f = e^{−r²}` | `m ≥ 2`: `d/du I^m_− g = −I^{m−1}_− g`, `d/du = (2t)⁻¹ d/dt`; `m = 1`: left `e^{−t²}`, right junk `0` | true for `m ≥ 2` | C01 |

The rows for the untouched statements stand as in the previous review, of `6321073`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.1 | MellinTransformOnWeightedSpaces §1.1 | yes, open head | yes: `X_c`; `X²_c` is `L²` of `x^{2c−1} dx` | |
| 5.1 | MellinTransformOnWeightedSpaces §4.3 | yes, open head | yes: membership of `f ⋆ g` in `X²_c` and the multiplier; the norm bound is now taken from Young's inequality | previous C02 |
| Downstream consumers | RadonTransform §6.1 | yes, open head | yes: radial formula for `n ≥ 2` and the Weyl form `π^{(n−1)/2} I^{(n−1)/2}_{−,2}`, citing §6.1 here | consumer |
| Downstream consumers | RadonTransform §6.2 | yes, open head | yes: even `n` by the semigroup law of §6.1 here, `n = 2` by §7.2 here; integer step for `m ≥ 2` and `m = 1` | C01 |
| Scope | RadonTransform §§6.1–6.2 | yes, open head | yes: its Scope says the same split, the Abel transform kept here | boundary |
| Scope | TemperedDistributionsHomogeneousAndPrincipalValue §2.3 | yes, open head | yes: the Riesz family and `𝓕(|x|^{−α})` for `0 < Re α < n` | boundary |
| Scope | TemperedDistributionsHomogeneousAndPrincipalValue §3.1 | yes, open head | yes: `p.v. 1/x` | boundary |

- Source locators checked against the text: 0; the changed passages add no locator, and none of the six cited books is readable (below).
- Library declarations opened at the pin (Tau Ceti `f98bd9c`): 1, `eLpNorm_convolution_le` in `TauCeti/Analysis/Convolution/Young.lean` (`[SFinite μ] [IsAddRightInvariant μ]` on an additive group, `1 ≤ p`, bound `‖L‖ ‖f‖₁ ‖g‖_p`), as the supplier contract now describes it.
- Cross-roadmap citations resolved: 7 (table above), all at open heads.
- Numerical Checks recomputed: 3 changed Checks, 8 values, all agreeing to the digits printed.
- Automatic checks: all passed; the dependency check reports `depcheck: 28 roadmaps, 116 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates with 30 `sorry` warnings and nothing else; the change touches docstrings only, no statement, so the one-tactic probe and the comparison of elaborated types of the previous review stand.
- The pull request's title and description were read against this head: the consumer paragraph, the neighbour entry for TemperedDistributionsHomogeneousAndPrincipalValue, the Young inequality entry and the counts (30 theorems, 11 definitions) agree with it.
- Changes outside the folder: none against the base (`origin/main...HEAD` outside the folder is empty; the branch merged main).

Overlap check: read FractionalCalculusAndMittagLeffler, MellinTransformOnWeightedSpaces, RieszDistributionsAndFractionalIntegralsOnMatrixCones as in the previous review, and RadonTransform and TemperedDistributionsHomogeneousAndPrincipalValue for the changed passages; the radial Radon transform (`n ≥ 2`) is owned by RadonTransform, the Abel transform and the quadratic Weyl integral by this roadmap, and both READMEs say so; `|x|^{−α}` and `p.v. 1/x` are owned by TemperedDistributionsHomogeneousAndPrincipalValue; nothing else shared.

Source independence: changed passages only; 0 passages compared with 0 sources, since none of the six cited books could be read; largest share Rubin, 34 of 63 source mentions in Layers 1–7; contents not compared again (the change adds, removes and reorders no layer).

Research link: per the README, Rubin's monograph on Radon transforms uses these operators to reduce the Radon transform of radial functions to `I^{(n−1)/2}_{−,2}` and invert it (Lemma 4.17, Theorem 4.20), and Deans and Bracewell use the Abel transform inversion in tomography; rests on the README only, no source was readable.

## Not verifiable

- Rubin, *Introduction to Radon Transforms*; Debnath–Bhatta; Sneddon; Yakubovich–Luchko; Bracewell; Deans in Poularikas: no legal copy, as in the previous review; the changed passages add no locator.
- Whether Deans (8.132) prints the factor `1/2`, as the reworded Check of 7.1 says: the handbook could not be read.
- The two prior formalizations named in the README (lean-SFIT, lean-DLMF) were not opened.

## Source issues

- none

## For the human reviewers

- Not tested: Rubin has the largest share of the locators (34 of 63 source mentions in Layers 1–7); neither its text nor its table of contents could be read, so wording and arrangement were not compared with it or with any other source.
- Licence: the README (*References*) dates Rubin's second edition 2027 and gives volume 191; the edition and its page numbers could not be confirmed from any readable record.
- Licence: the README (*Prior formalization*) says lean-SFIT at `33d8c89` already proves most of these statements; whether `Suggested.lean` is adapted from it, and under which licence, was not checked.
- Scope: Layers 1–3 contain FractionalCalculusAndMittagLeffler §§1.1, 2.1, 2.2 (an open roadmap of the same author) as the case of real order and base point `0`; two derivative definitions would coexist, linked by a prose target of 2.1.
