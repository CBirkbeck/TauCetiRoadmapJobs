# Review of RemainingAndMainTermsOfSecondMoments (pull request #3533 at 8ccf5b3)
Folder: `TauCetiRoadmap/ShortGRH/RemainingAndMainTermsOfSecondMoments/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 168 changed lines since `c5393aa`. Checked: the new proof route of 7.4 through Siegel's class-sum formula, including the recomputed constant, `mod(π_T)`, the Gauss-sum bound off `T` and the density at `T`; the route of 8.2 (a) from the count of squarefree polynomials; the new Layer 9 (9.1) against HermitianFormsAndLattices §4.10 (a); and the new paragraphs in 1.1, 1.2, 6.2 and 6.3 against their suppliers and the pinned Mathlib. All of it holds, and nothing the README has on main is removed. The change is accepted with one small correction (the description leaves out the new supplier of 7.4 and the new layer) and one format note (the *Needs:* line of 7.4). One point goes to the human reviewers: the formal proof that carries most of the README's source pointers could not be read in this review.

## C01 — The description's account of this roadmap leaves out the new supplier of 7.4 and the new layer

A reader of the description learns only "8.2: ArithmeticStatisticsPartI; a new section 9.1" and "One section is new (RemainingAndMainTermsOfSecondMoments 9.1)". The head also does two other things:

- It gives 7.4 a proof route (README lines 1023–1073) through SiegelWeilAndRallisFormulasOnUnitaryGroups §3.3 (a), §3.4 (c), (d), §3.7 (a) and AdelicUnitaryGroupsAndAlgebraicModularForms §1.4. That makes SiegelWeilAndRallisFormulasOnUnitaryGroups a supplier of this roadmap for the first time (the README at the merge base does not cite it).
- It puts 9.1 in a new final layer, "Layer 9: Comparison with the standard theory". This roadmap had no comparison layer on main, and the description presents such layers as being dissolved.

Under "What does not change", after "One section is new (RemainingAndMainTermsOfSecondMoments 9.1)", the description could say: "it forms a new Layer 9, Comparison with the standard theory; 7.4 of that roadmap now also has a proof route from SiegelWeilAndRallisFormulasOnUnitaryGroups, a new supplier, and AdelicUnitaryGroupsAndAlgebraicModularForms §1.4."

## N01 — The *Needs:* line of 7.4 (lines 1087–1092) does not match the new route

The line keeps HermitianFormsAndLattices §6.5, which the route reaches only through SiegelWeilAndRallisFormulasOnUnitaryGroups §3.3 (a). It also omits that roadmap's §3.1 (c) and §3.4 (b), whose density `δ(Φ₀, β)` and Gauss sum `G(η)` the route uses by name. The line could list the sections the route uses.

## Questions for the author

- Is Layer 9 meant to outlast the dissolution of the comparison layers that the description announces? 9.1 makes one statement about the object of 1.1, and the description reports the reviewers' answer that identifications belong in the section that introduces that object. Once Layer 9 is on main its id stays. Placing 9.1 in 1.1 now (as a lettered statement with its proof route) would avoid adding a layer that a later revision could not remove. The description does not say whether this roadmap is among those whose comparison layers are to be dissolved.

## Verified sound

| Statement | Instances | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| 9.1 (a), local factor | `N𝔭 = 2`, `r = 2`, `μ = 2` | `Σ_e (2^(e+1) − 1)·2^(−4e) = 128/105 = (1 − 2⁻⁴)⁻¹(1 − 2⁻³)⁻¹`; bound factor `Σ_e 2^(−2e) = 4/3` | holds | none |
| 9.1 (a), count input (HFL §4.10 (a)) | `q = 2`, `r = 2`, `e = 1, 2` | `s(e) = 3, 7` (Gaussian binomials) against `q^(er) = 4, 16` | holds | none |
| 9.1 (a), rank one and small `μ` | `r = 1`; `μ = 0, 1` | product `ζ_E(1 + μ)` against `ζ_Ô(μ) = ζ_E(μ)`; for `μ ≤ 1` both sides `∞` | holds | none |
| 9.1 ⇒ 1.1 (c) | `r = 0`; `r ≥ 1` | `r = 0`: both sides `1` (`ζ⁰ = 1`, also for `ζ = ∞`); `ζ_Ô(μ) ≥ 1` gives `ζ ≤ ζ^r` | holds | none |
| 7.4 constant | `E = ℚ(i)` (`f = 1`, `rd_E = 2`), `k = 3`, `N = 5`, `t = 5 + 5i`, `β = 5` | `n_X·√2·π³·25/2 = 17.678π³·n_X`; `n_X·c_S·N·(50 − 25)² = 17.678π³·n_X` | equal | none |
| 7.4 `mod(π_T) = N^(−f)` | `E = ℚ(i)`, `N = 5`, `π = 2 + i` | modulus `5⁻¹` at `(2+i)`, `1` at `(2−i)`; product `5⁻¹ = N^(−f)` | holds | none |
| 7.4 off `T` | SiegelWeil §3.4 (d) at `n = 1, v = 2ϱ, u = ϱ`; §3.4 (c) at `μ = 3ϱ + 4` | needs `[E:ℚ] ≤ 2^(2ϱ)` (from `(ϱ+1)[E:ℚ] ≤ 2^(2ϱ)`) and `k ≥ 6ϱ + 10` (from `k ≥ 1000(2ϱ+2)⁹`) | holds | none |
| 7.4 at `T`, characters | `s = ba/ϖ` self-adjoint (`b`, `ϖ` skew; `a = x*x − β`) | `ψ_f(−s/2)` and `ψ_T(τba) = ψ_f(−τs)` both depend only on the trace `s` to `E⁺`; skew arguments have trace `0` | equal | none |
| 7.4 at `T`, measures | `η_T = −b/ϖ`, `ϖ` generating the different | `ψ_f(η_T O_T) = 1 ⟺ b ∈ O_T`; volume `1` on both sides, matching `ν` of SiegelWeil §3.6 | holds | none |
| 7.4 class sum | `K_X` free (SecondMoments §4.1) | `Γ ∩ gK_Xg⁻¹ = 1`, so `S(1) = n_X` and `S(σ) = Σ_c σ(g_c)` (AdelicUnitary §1.4) | holds | none |
| 7.4 split, non-integrable case | `B` not integrable | either `G^T = 0` almost everywhere or the product is not integrable; `δ = 0` and `|∫B| = 0` by the convention of §3.7 (a) | `0 ≤ 0` | none |
| 8.2 (a) route, square factors | `q = 2`, `r = 2` | `q^r − (q^r − q^(r−1)) = 2`: the polynomials `x²`, `(x+1)²` | holds | none |
| 8.2 (a) route, weight | `q = 101`, `r = 2`, `M = 1` | not allowed: `300 ≤ (2+M)q = 303 ≤ (1+M+r)q = 404`; weight of allowed `0.9514 ≥ 1 − 6/101 = 0.9406` | holds | none |
| 6.2 *In standard terms* | `E = ℚ(i)`, `ν = 1/2`; `ν = 3 + 4i` | `H(1/2) = 4 = N(𝔡(1/2))`, summand `1/64 = H⁻³`; `H(3+4i) = 25`, summand `5⁻⁶ = 25⁻³` | holds | none |
| 6.3 remark | AnalyticNumberTheoryPartII §5.3h; entry maps of 6.4 and 6.1 (a) | Poisson summation is stated for `S(V_𝔸)`; the entry maps send non-units, `0` among them, to `1` | holds | none |
| 1.2 remark | 1.2 (b) and 5.3 | bound `(200fk·rd_E)^(f(k+1)s)` has no `u`; 5.3 applies 1.2 (b) to each class's lattice | holds | none |
| 7.4 *Needs:* line | route against line | route uses SiegelWeil §3.1 (c), §3.4 (b), which are not listed; HFL §6.5 is listed but used only through §3.3 (a) | form | N01 |
| Description, this roadmap | head against text | head: new Layer 9 and SiegelWeil a new supplier of 7.4; text: "8.2: …; a new section 9.1" | incomplete | C01 |
| Headlines 5.5, 8.1, 8.2 (c) | `Suggested.lean` | unchanged (0 diff lines); docstring names each as not statable; elaborates with no message | unchanged | none |

- Cross-roadmap citations resolved at this head and on main: 17. They are SiegelWeil §3.1 (c), §3.3 (a), §3.4 (b)–(d), §3.6, §3.7 (a); PairsOfFrames §6.1 (a), (b); SecondMoments §4.1, §4.2; AdelicUnitary §1.4; ArithmeticStatisticsPartI §0.9; HermitianFormsAndLattices §4.10 (a) (also at the head of its open revision) and §6.5; AnalyticNumberTheoryPartII §5.3h; DivisibilityOfThetaDerivatives §1.4 (c), checked against WeilRepresentations §3.1.
- Library declarations opened at the pin: 3. `Height.mulHeight₁` (Mathlib/NumberTheory/Height/Basic.lean:110); `NumberField.mulHeight₁_eq` (Mathlib/NumberTheory/Height/NumberField.lean:111); `NumberField.FinitePlace` and its absolute value `absNorm(𝔭)^(−v_𝔭)` (Mathlib/NumberTheory/NumberField/Completion/FinitePlace.lean:134, 254).
- Source locators checked against a published text: none, because the change adds or alters no published locator. The 34 `[ShortProof]` pointers are unchanged.
- Record: 8 layers at the merge base, 9 at the head. No heading, layer, lettered item or Lean declaration is removed. Each of the 10 deleted lines was rewritten in place with additions.
- Dependency check: `depcheck: 50 roadmaps, 240 edges, 0 problem(s)`. No *Needs:* line of SiegelWeil, AdelicUnitary, ArithmeticStatisticsPartI or HermitianFormsAndLattices cites this roadmap.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with no message. The file has no declarations, so there was nothing to compare by `#check @`.
- Automatic checks: the worker's run passed every check. A hand re-run passed every check except the one for changes outside the folder (set aside below).
- Overlap check: read BesselPoincareSeriesAndGramBounds and HermitianFormsAndLattices (open revision), SecondMomentsOfPoincareSeries, PairsOfFramesAtOnePlace and the ShortGRH index (main). Only one object of the change is shared: the count of submodules of given colength over a discrete valuation ring, owned by HermitianFormsAndLattices §4.10 and cited by 9.1.

Source independence: changed passages only. 7 passages (the routes of 7.4, 8.2 (a) and 9.1, the Origin of 7.4, the paragraphs of 1.2, 6.2 and 6.3) were compared with 5 texts (SiegelWeil §3.3 and §3.7, ArithmeticStatisticsPartI §0.9, HermitianFormsAndLattices §4.10, AnalyticNumberTheoryPartII §5.3h, Mathlib's `mulHeight₁_eq` docstring), and no wording is shared. The largest share of source pointers is `[ShortProof]`, 34 of 43. Its contents were not read; the one added layer (Layer 9) has no counterpart in it, by the README's own statement.

Research link: 7.4 is the upper-bound form of Siegel's main theorem for unitary groups (Siegel 1935; Shimura 1997), 1.2 a Siegel's lemma after Bombieri–Vaaler (1983), 7.1 Kloosterman integrals (Jacquet–Ye 1999), and 8.2 rests on Green's characters of `GL_n(𝔽_q)` (Green 1955). They serve the spanning theorem of the `[ShortProof]` argument. Basis: the README's Summary and References.

## Not verifiable

- The `[ShortProof]` files that the changed sections point to (`Discriminants.lean`, `SiegelTopBound.lean`, `BadTypes.lean`): there is no copy on this machine, and this review records no source. The claim in Layer 9 that the formal proof proves 1.1 (c) only through 1.1 (d) agrees with the method line of 1.1 on main.
- The published locators of the sampled sections 1.1, 1.2 and 7.4 (Hey's formula; Bombieri–Vaaler 1983; Siegel 1935 and Shimura 1997) were not opened: no copy is recorded, and the change does not touch them. The other sampled sections (2.2, 2.3, 2.4, 3.2, 3.6, 4.1, 4.2, 4.4, 6.1, 7.3, 7.6) are untouched and unaffected by the change.

Automatic checks set aside as false positives: run by hand on this folder alone, the check for changes outside the folder flags the 34 files of the other ShortGRH roadmap folders and of the family index, all of which this pull request owns.

## Source issues

- none

## For the human reviewers

- Not tested: `[ShortProof]` (the formal proof `lsernau/grh-lean` at the commit pinned in the References) carries 34 of the README's 43 source pointers and could not be read in this review. The wording and arrangement of the changed passages were therefore not compared with it.
