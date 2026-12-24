# Review of ArithmeticStatisticsPartII (pull request #4629 at ff00df2)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 28 changed lines since `b25317f`. Accepted: the one statement the change adds, the naturality of the explicit two-descent under a change of variables with `s = t = 0` (the bold unit at the end of §1.6), was recomputed term by term together with both of its Checks, every library declaration it names was opened at the pins, and the three edits of §1.7 and the four edits of Scope and ownership and the supplier contracts agree with it. No finding, no small correction and no format note; nothing is left for a human to decide.

## Previous findings

- The previous review (of `7bbc75a`) had no finding. Its one small correction, that the description did not mention the conflict of this README with #7157 in the EllipticCurves bullet of Scope and ownership, no longer applies: #7157 is on `main`, this head has merged it (the bullet on GenusOneCurvesAndJacobians now stands above the EllipticCurves bullet, which keeps this pull request's "and that interface's naturality under a change of variables (§1.6)"), and no other open pull request changes this folder. The 246 lines by which the folder differs from `7bbc75a` are that merge; against the merge base the change is the same 28 lines as before.

## Verified sound

**Adversarial table.**

| Statement | Instances and computed values | Result |
|---|---|---|
| §1.6 unit: `C • W` has `a₁ = a₃ = 0` and cubic `f_C(X) = u⁻⁶ f(u²X + r)` | Mathlib's formulas with `a₁ = a₃ = s = t = 0`: `a₂' = u⁻²(a₂+3r)`, `a₄' = u⁻⁴(a₄+2ra₂+3r²)`, `a₆' = u⁻⁶f(r)`; expanding `u⁻⁶f(u²X+r)` gives the same three. | Holds |
| §1.6 unit, hypotheses sentence: char ≠ 2 forced; `a₁ = a₃ = 0` kept exactly when `s = t = 0` | `a₁ = a₃ = 0`, char 2: `b₂ = b₄ = b₆ = 0`, so `Δ = 0`. `a₁' = 2s/u`, `a₃' = 2t/u³`: zero iff `s = 0`, `t = 0` when `2 ≠ 0`. | Holds |
| §1.6 unit: `T' ↦ (T − r)/u²` well defined; `x' − T' ↦ u⁻²(x − T)` | `f_C((T−r)/u²) = u⁻⁶f(T) = 0`; `x' − (T−r)/u² = (u²x'+r−T)/u²`; `u⁻² = (u⁻¹)²`, `u ∈ K`. | Holds |
| §1.6 unit: at a two-torsion point the corrected representatives differ by a square | Cofactor `f_C/(T'−x') ↦ u⁻⁶f(T)/(u⁻²(T−x)) = u⁻⁴·fCofactor(x)`; components `(u⁻⁴f'(x), u⁻²(x−T))` against `(f'(x), x−T)`: ratio `(u⁻², u⁻¹)²`. | Holds |
| §1.6 unit: norm class, `localRes`, local conditions and `selmerGroup₂` carried over | Algebra isomorphism preserves `Algebra.norm`; `(C•W)_L = C_L • W_L`; `localCondition = comap localRes (range μ_L)`; `selmerGroup₂ = ker normM ⊓ ⨅ localCondition` (definitions read at the pin). | Holds |
| §1.6, first Check: `y² = x³ − 1296x`, `u = 1/6`, `r = 0` | `6⁶((X/36)³ − X/36) = X³ − 1296X`. At `(36,0)`: cofactor `T(T+36)`; values `2592, 36, 72` at `36, 0, −36`; at `(1,0)`: `2, 1, 2`; classes `(2,1,2)` both. | Holds |
| §1.6, second Check: `y² = x³ − 4x`, `u² = 1/2` (negative control) | `u⁻⁴·(−1) = −4` gives `u⁴ = 1/4`; `(2T)³ − 4(2T) = 8(T³−T)`. At `(2,0)`: cofactor `T(T+2)`; values `8, 2, 4`; classes `(2,2,1) ≠ (2,1,2)`. | Holds |
| §1.7, binary quartic parametrization: `E_{2⁴I, 2⁶J}` is `E_{A,B}` rescaled by `u = 1/6` | Curve `y² = x³ − 27I'x − 27J'` at `I' = −48A`, `J' = −1728B`: `1296A`, `46656B`; `u⁻⁴ = 1296`, `u⁻⁶ = 46656`; `r = s = t = 0`, so the §1.6 unit applies. | Holds |

Supplier citations of the changed sections:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.6, quartic of a point (*Needs:*, untouched) | ArithmeticStatisticsPartI §0.3 | yes (`### 0.3 Binary quartics and eligible invariants`, unit "Binary quartic invariants") | yes: `I = 12ae − 3bd + c²` and J of a binary quartic | the unit §1.6 adds cites no roadmap |
| §1.7, binary quartic parametrization (*Needs:*) | ArithmeticStatisticsPartI §0.4 | yes (`### 0.4 Elliptic invariant families`, unit "Invariants height and eligible pairs") | yes: the invariants, height and eligible pairs | line changed only by the added §1.6 item |
| §1.7, binary quartic parametrization (hypotheses sentence) | EllipticCurves §8.1 | yes (`#### 8.1 The minimal-pair integral short equation`, in this pull request's EllipticCurves) | yes: the minimal-pair condition | prose, not a need |
| §1.7, primitive vectors extend to special linear matrices (*Needs:*, untouched) | GenusOneCurvesAndJacobians §1.6 | yes (`### 1.6 Comparisons of model invariants`, on main) | yes: over a principal ideal domain every primitive vector of `O^m` is the j-th column of a matrix in `SL_m(O)`, for each m ≥ 2 | the case m = 3 is used |
| §1.7, ternary cubic forms and their invariants (*Needs:*, untouched) | GenusOneCurvesAndJacobians §1.3 | yes (`### 1.3 The invariants`) | yes: `c₄`, `c₆` for n = 3 as polynomials over ℤ in the ten coefficients, with no division by 2 or 1728 after specialization | — |
| §1.7, ternary cubic forms and their invariants (*Needs:*, untouched) | GenusOneCurvesAndJacobians §1.4 | yes (`### 1.4 Weierstrass models and comparisons between degrees`) | yes: `π_3(φ)` and, with §1.3, `c_i ∘ π_3 = c_i`; on `π_3(0,0,0,A,B)` this gives `c₄ = −48A`, `c₆ = −864B` | — |
| §1.7, invariance of ternary cubic invariants (*Needs:*, untouched) | GenusOneCurvesAndJacobians §1.3 | yes | yes: `c₄(U ∘ M) = (det M)⁴c₄(U)`, `c₆(U ∘ M) = (det M)⁶c₆(U)` for every 3 × 3 matrix M | — |
| §1.7, projection of a plane cubic from a rational point (*Needs:*, untouched) | GenusOneCurvesAndJacobians §1.6 | yes | yes: `F_U = f₂² + 4f₁f₃` with `I(F_U) = c₄(U)`, `J(F_U) = 2c₆(U)` as polynomial identities | — |
| §1.7, projection of a plane cubic from a rational point (*Needs:*, untouched) | ArithmeticStatisticsPartI §0.3 | yes (`### 0.3 Binary quartics and eligible invariants`, units "Binary quartic form" and "Binary quartic invariants") | yes: the coefficient carrier and `I = 12ae − 3bd + c²`, J | — |
| §1.7, local integral representatives of soluble quartics (*Needs:*, untouched) | GenusOneCurvesAndJacobians §1.1 | yes (`### 1.1 Spaces of models and their groups`) | yes: the determinant-one elements `[(det M)⁻¹, 0, M]` act on the models `(0, g)` by the twisted action | — |
| §1.7, local integral representatives of soluble quartics (*Needs:*, untouched) | GenusOneCurvesAndJacobians §7.1 | yes (`### 7.1 Integral models and their level`) | yes: `v(Δ(Φ)) = v(Δ_E) + 12ℓ(Φ)` and `ℓ(gΦ) = ℓ(Φ) + v(det g)` | with `Δ(0, f) = 2⁴Δ(f)` of its §1.3 this gives the level `v_p(2u_0)` used |
| §1.7, local integral representatives of soluble quartics (*Needs:*, untouched) | GenusOneCurvesAndJacobians §7.2 | yes (`### 7.2 The minimisation theorems`) | yes: a non-singular model with a K-point is K-equivalent to an integral model of level 0, n = 2 included | — |
| §1.7, local integral representatives of soluble quartics (*Needs:*, untouched) | EllipticCurves Layer 4 | yes (`### Layer 4: elliptic curves over local fields`, in this pull request's EllipticCurves) | yes: minimal Weierstrass equations over a DVR (`IsMinimal`, `W.minimal R`) | — |

- Source locators checked against the text: 1 ([1] Theorem 3.5 with its second paragraph, printed p. 23, and Lemma 3.4's divisibility hypotheses; ref-1 lines 1272–1281). The seeded sample falls in the changed text only at §§1.6 and 1.7; the new unit of §1.6 cites no source and is derived in its route, which was recomputed above.
- Library declarations opened at the pins: `WeierstrassCurve.IsCharNeTwoNF` (Mathlib `AlgebraicGeometry/EllipticCurve/NormalForms.lean`); `WeierstrassCurve.Affine.f`, `fCofactor`, `A`, `equivProdA'`, `M`, `μX`, `μ`, `normM` (Tau Ceti `AlgebraicGeometry/EllipticCurve/MordellWeil/XSubT.lean`); `localRes`, `localCondition` (`.../MordellWeil/LocalCondition.lean`); `selmerGroup₂`, `mem_selmerGroup₂_iff` (`.../MordellWeil/SelmerGroup.lean`); `Point.addEquivVariableChange`, `equivVariableChange_some` (`.../Affine/Point/VariableChange.lean`: `(x, y) ↦ (u²x + r, u³y + u²sx + t)`).
- Duplication: the pinned Tau Ceti uses `addEquivVariableChange` in the Mordell–Weil directory only for finite generation (`fg_point_of_variableChange`); no declaration compares `μ`, `normM` or `selmerGroup₂` across a change of variables. No other roadmap in this tree states the naturality; EllipticCurves at this head does not.
- Merge base against head: one bold unit added at the end of §1.6; no layer, heading, item or Lean declaration removed, renumbered or retitled.
- Pull-request text: the description's entry on this roadmap ("§1.6 states the naturality of the explicit two-descent under a change of variables, which §1.7 attributed to EllipticCurves (strengthened)") agrees with the diff; the merge base's §1.7 cites "EllipticCurves Layers 6–7, variable-change naturality". No supplier is added or dropped.
- Changes outside the folder against `main`: 107 files, all in the roadmap folders that are the pull request's own, plus its fingerprint-change record.
- Automatic checks: all passed. Dependency check: `depcheck: 109 roadmaps, 506 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`. Elaboration of `Suggested.lean`: ten `sorry` warnings, nothing else.
- Filed text: none found.

Overlap check: read ArithmeticStatisticsPartIII, GenusOneCurvesAndJacobians, ArithmeticStatisticsPartI; nothing shared. EllipticCurves keeps the Selmer groups and the explicit/cohomological comparison; this part owns the naturality of the explicit interface under a change of variables (§1.6).

Source independence: changed passages only; 1 passage (§1.7's changed lines) compared with 1 source ([1], Theorem 3.5), none shared; the new unit of §1.6 cites no source; largest share of locators not recounted (the previous review counted [6], about 19 of 136); no layer added, removed or reordered, so contents not compared.

Research link: §§1.6–1.7 are the Birch–Swinnerton-Dyer correspondence between 2-Selmer elements and locally soluble integral binary quartics, which Bhargava–Shankar (2010, [1] Theorem 3.5) use to bound the average size of 2-Selmer groups and the average rank of elliptic curves over ℚ; rests on the README's statement of purpose and ref-1.

Scope: mainstream mathematics — number theory; headlines stated in Bhargava–Shankar, Annals of Mathematics 181 (2015), 191–242, and Bhargava, Annals of Mathematics 159 (2004), 1329–1360 and 167 (2008), 53–94, each verified on the journal's own article page; no cited work is by the pull request's author; the revision adds one statement, the transport that [1] Theorem 3.5 uses.

## Filed text

Filed text: none found.

## Not verifiable

- The kinds in the pull request's fingerprint-change record: the fingerprint report for this head could not be made, so the record's entries for this folder were not compared with the change.

## Source issues

- none

## For the human reviewers

- none
