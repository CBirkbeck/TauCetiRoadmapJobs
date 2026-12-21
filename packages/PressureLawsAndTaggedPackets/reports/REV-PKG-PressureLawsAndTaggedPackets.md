<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41011#issuecomment-7906931888 -->
Review (claude) of 58e1537

Verdict: accepted

**Source independence:** 20 passages compared with 2 sources, none shared; largest share OAI26lib, 47 of 63 source-key mentions; contents compared with OAI26lib (its module layout, as far as the modules I read show it) and with OAI26RHE §§3.4–3.9: independent — Layers 1 and 2 separate setting from interfaces across the library's files, and the zeta layer precedes calibration where the manuscript has it after.

**Research link:** Layers 3 and 4 put Hecke's theta-function proof of the functional equation and an explicit formula for Dedekind zeta functions on Tau Ceti's records; Layer 5 states the conditional calibration and critical-line deductions of OpenAI (2026), OAI26RHE 3.6.11–§3.8 and OAI26lib Analytic/DES. Rests on the README and on both sources as read.

**Scope:** in scope by a maintainers' decision — Decision 1, "Roadmaps whose headline targets and central notions are carried by …", meets the tests of published mathematics, personal mathematics and importance for OAI26RHE and OAI26lib (openai/math, unrefereed; venue read from the preprint and the repository paths). Field: analytic number theory. The authors (OpenAI) do not match the package's author. Lowest rung: Tau Ceti's completed Dedekind zeta function, directly.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

**Summary.** The package is accepted: I found no false statement, no missing hypothesis and no
unowned prerequisite. `Suggested.lean` elaborates at the pins with `sorry` as its only warning, the
fifteen sampled targets agree with the formal library and the manuscript at their locators, and the
headline identities of Layers 3 and 4 were recomputed by hand. There are four small corrections (a
positivity clause dropped in 2.10, one locator slip in 1.9, one unnamed route input in 3.6, one
hypothesis that half of 4.4(b) does not need) and three format notes, none blocking.

No findings.

## C01 — In 2.10 the fee of a design is positive in both modes in the library, but the README asks it only in soft mode

The condition `Good` of 2.10 reads "`0 < fee ≤ e^(−g)` in soft mode and `fee ≤ Cg²` in hard mode", so
a hard-mode design with `fee ≤ 0` is good in the README. In the library the positivity is its own
clause, with no mode attached (OAI26lib, Sharp/Encoder.lean, `Design.Good`, fields `fee_pos` and
`fee_le`; OAI26lib lines 152–153 of that module). The README's `Engines` is therefore a
weaker interface than the library's, and `fee/a` is the depth of a `Forecast`, where a nonpositive
depth is not what is meant. No statement of this roadmap uses 2.10, so nothing becomes false.
Smallest change: "`0 < fee`, with `fee ≤ e^(−g)` in soft mode and `fee ≤ Cg²` in hard mode".

## C02 — The locator of 1.9 places `PowerTag` in DeskTheory/API.lean, where it is not

Section 1.9 ends "(OAI26lib: DeskTheory/API.lean, Setup, Desk, PowerTag, Vanish; …)". That file has
`Setup`, `Desk` and `Desk.Vanish` but no declaration `PowerTag` (the name does not occur in it);
`PowerTag` is defined in Sharp/Batch.lean, above `Batch`, with the signature 1.9 gives. A reader who
opens the cited file does not find it. Smallest change: move `PowerTag` to the Sharp/Batch.lean
locator, which 1.10 already cites.

## C03 — The route of 3.6(e) uses `ζ_ℚ = ζ` without naming what provides it

The route says "for real `s > 0` with `s ≠ 1`, `ξ_ℚ(s) = s(s − 1)Γ_ℝ(s)ζ(s)/2`, … equal on
`Re s > 1` by (a)". Clause (a) is about `NumberField.dedekindZeta ℚ`, and the `*Needs:*` line lists
Mathlib `riemannZeta` and `NumberField.dedekindZeta` but nothing that identifies the two. The pinned
Tau Ceti has it: `TauCeti.LFunctions.dedekindZeta_rat_eq_riemannZeta`
(`TauCeti/NumberTheory/LFunctions/DedekindZeta/Rat.lean`), for `Re s > 1`. Add that name to the route
and to the `*Needs:*` line of 3.6 (and to "From Tau Ceti").

## C04 — The upper-bound alternative of 4.4(b) holds without the hypothesis that `ξ_K` has no real zero

For real `z ∈ (0, 1)`, `flash_A(z) = a^(−z) − b^(−z) > 0` and `flash_B(1 − z) > 0`, so
`toll(A, B; z) > 0`: every real pole of `Φ` has a positive leading coefficient. The one-sided Landau
theorem, applied to `G ≤ Ce^(εt)`, leaves either no pole in `Re s > ε` or a rightmost real pole with
*negative* real trailing coefficient (`TauCeti.hasLaplace_toMeromorphicNFOn_or_exists_rightmost_real_pole_of_ae_le_exp`,
`TauCeti/Analysis/LaplaceTransform/Meromorphic.lean`), which the sign excludes. So an upper bound
alone gives `Z(K)` for every number field; only the lower-bound alternative needs the hypothesis, as
the Check with `e^(t/4)` shows. The statement as written is true and is what the library's
`line_test` has; the same applies to the case `σ ≤ −1` of (c). The author would either say this in a
sentence after (b), or state the upper-bound case without the hypothesis (and split
`zerosOnLine_of_one_sided` accordingly).

## N01 — The bullet of 1.10 gives `abs(σ(y)) ≤ e^w/√2`; the cube condition gives `e^w/2`

`(Re + Im)² + (Re − Im)² = 2 abs(σ(y))²`, and both squares are at most `e^(2w)/4`, so
`abs(σ(y)) ≤ e^w/2`. The printed bound is true and merely loose.

## N02 — Proof fields without docstrings

`Band.pos`, `Band.lt` and the fields of `Shelf`, `Gaps`, `Amount` and `Shadow` carry no docstring.

## N03 — `Shelf` is also a root-level Mathlib name

Mathlib has `Shelf` (`Mathlib/Algebra/Quandle.lean`). The roadmap's `Shelf` lives in its namespace
and the file elaborates; a later file that opens the namespace beside that module would see both.
A name such as `OnShelf` would avoid it; the author's choice.

## Questions for the author

- 5.6 assumes `K` Galois, as the library's `Shadow.resolve` does, while 5.4 was freed of it. The first
  step of the route (the comparison of `2(down + pairSum)` with the three energies) uses only
  `abs(c_i) ≤ 1` and the symmetry of `ping`; I did not rederive the wash argument, so I cannot say
  whether the rest uses Galois. Does it?
- Sections 2.8, 2.9, 2.10 and 2.12 are used by no theorem of this roadmap (the needs of Layer 5 are
  2.1, 2.5–2.7 and 2.11), and their consumers are the planned Parts II and III. Is there a statement
  of this roadmap that should name them, or are they kept only as the interface those Parts prove?

## Verified sound

**Elaboration.** `lake env lean` on `packages/PressureLawsAndTaggedPackets/Suggested.lean` at the pins:
exit code 0; eight warnings, all "declaration uses `sorry`" (the eight theorems). No `set_option`,
no sorry'd data, no `lemma`, 41 declarations, 13 imports all existing at the pins.

**One-tactic probe, all eight theorems.** Each `sorry` replaced in turn by `simp`, by `rfl` and by
`infer_instance` on a copy of the file: 8 of 8 fail under each tactic. Nothing is padding: no boundary
case, no restated definition, no mirrored Check.

**Elaborated types against the README (41 declarations).** No declaration lost a binder.
`explicit_formula` elaborates with `↑(nrRealPlaces K) / 2` and `↑(finrank ℚ K) * γ / 2` as real
(not natural-number) divisions; `kernel_self_eq_target` carries `[IsTotallyComplex K]` and
`A.b ≤ 2 * A.a`; `Shadow.height_nonneg` carries `[IsGalois ℚ K]`; `Shadow.zerosOnLine` does not.
All 41 backticked names the README gives as its own are declared; none is missing.

**Headline theorems.** From the summary: (1) `ξ_K` is `2^(−n)` times the entire completion —
`xi_eq_entireCompletion`; with `zerosOnLine_iff_extendedRiemannHypothesis`. (2) the explicit formula
— `explicit_formula`; the short-band kernel — `kernel_self_eq_target`. (3) the zero criterion —
`zerosOnLine_tfae`, `zerosOnLine_of_one_sided`; shadows — `Shadow.zerosOnLine`,
`Shadow.height_nonneg`. (4) destruction — named in the module docstring as not statable, with the
missing carriers; I searched the roadmaps on main and the open ones for scenes, signal models, ghost
sequences, setups of desks and tagged packets and found no declaration of them, so the reason holds.

**Downstream use.**

- Downstream use: destruction (5.8, from the summary and "Downstream consumers"), 9 clauses: WAPI →
  2.1; setup over `F` → 1.9; Laws → 2.5 with 2.2–2.4; Harvest → 2.6; Rebates → 2.7; Caps → 2.11;
  Coarse and Calibrated → 2.11; `P(1/2)` → RankAndOrderOfVanishing §4.1; Galois, totally complex →
  Mathlib `IsGalois`, `NumberField.IsTotallyComplex`. Not in Lean, by the docstring's reason.
- Downstream use: a shadow places the zeros (5.4), 5 clauses: `Shadow` → 5.3; shelf, gaps, amount,
  hue, ready → 5.1; `ping`, `ideal` → 5.1 on `kernel` of 4.1; `Z(ℚ)`, `Z(K)` → 3.2; no Galois
  hypothesis → none needed (recomputed below). In Lean, elaborates.
- Downstream use: `ξ_K = 2^(−n)·`entire completion (3.4), 4 clauses: `xi` → 3.2 on 3.1; `n` →
  Mathlib `finrank`; record → Tau Ceti `dedekindZetaData`; completion → Tau Ceti
  `AnalyticLFunctionData.entireCompletion`. In Lean, elaborates.

**Adversarial table** (sampled targets, headlines; values computed by me).

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| 1.1 cells | `{q₁ > a}`, `a > 0`; `{q₁ > 0}`; slab; intersection | cut by `(−e₁, −a)`, `c = −a ≠ 0`: allowed; `{q₁ > 0}` has `0` in its closure, a cell avoiding `0` lies in `{⟨x,·⟩ < c}`, `c < 0`: not a cell; slab = two cuts, second after `0` is gone | agrees with `IsCell`, `closedAt_zero`, `inter`, `smul` of the library | none |
| 1.2 Λ | half-space `c > 0`; band `(1, 2)`; scaling | `√(2π)·E[g⁺]/c = 1/c`; mass `1 − 1/2 = 1/2`; moment `∫₁² c·c⁻² dc = log 2 = 0.6931`; without `√(2π)`: `0.1995` | Checks true | none |
| 1.3 point model | cut of a cell containing `0`; products; tandem | exactly one of `c > 0`, `c < 0`: `1 + 0 = 1`; `0 ∈ U, V ⇒ 0 ∈ W`; `0 ∈ U ⇔` all `c_i > 0 ⇔ 0 ∈ V`; `c = 0` on `M_F`: `0 + 0 ≠ 1` | every law holds; laws match `Action` (`cross` on one-sided tandems) | none |
| 1.4 ghost sequences | `ϖ(j) = p^(p^j)`, `ϖ(−k) = π_k`; `ξ = p − ϖ`; constant `p` | `ϖ(0) = π₁^p = p`; `ghost₀ ξ = 0`, `ghost₁ ξ = p − p^p ≠ 0`; `δ(p) = 1 − p^(p−1) ∈ ℤ`; `Deep_0` vacuous | true; lifted projections preserve `W(A)` by the library's induction over cuts (WAction.lean, `seq_valid`), which I read | none |
| 1.10 cube | `i ∈ ℚ(i)` | `har = ±1`; `Cube(w) ⇔ e^w ≥ 2`; `abs(σ) ≤ e^w/2` | true; bullet loose | N01 |
| 1.11 edge, target | refBand; `ℚ(i)`, `ℚ`; scaling | `edge = (0.270310 + 0.366204)/2 = 0.318257`; `target_ℚ(i) = −0.219413 + 0.318257 = 0.098844`; `target_ℚ = −0.267361 + 0.318257 = 0.050896`; `log c` terms: `−(a⁻¹ − b⁻¹) + μ = 0` | true | none |
| 2.1 world rules | rules (i)–(ix), tag rule against WAPI.lean; (iii) with `V = ∅` | (i): test on `p^j U` with intercept `p^j h`, slope `d`; (iii): `c ≤ 0` on nonempty `V`, `exp(−p^j c) ≥ 1`; `V = ∅`: projection `0`, `Deep(c, 0)` | agrees clause by clause; (ii), (iii) do follow from `Hit` | none |
| 2.8 coupons | `span(0)`, `span(1)`; `feeG` against `target` | `2⌈1/4⌉ = 2`, `2⌈7.389/4⌉ = 4`; `feeG(w) − target = wt·μ(vol(w) − ℓ)` with `gaussianVol = (1 + log 2π)/2` | agrees with Marker.lean, Alphabet.lean | none |
| 2.10 engines | every clause of `Good`, `Works`, `Gates`, `Engines` against Encoder.lean | all agree except `0 < fee` in hard mode | README weaker in one clause | C01 |
| 3.1 points | move by `x`; stabiliser; orbit sum | `log N(J/(x)) + Σ m_w log abs(x)_w = log N(J)`; `Θ*(J, y) = Σ_(x ∈ J∖0) exp(−π Σ_σ abs(σx)² e^(2y_σ))` | true | none |
| 3.3 Mellin | real place, complex place; `ℚ`, `s = 2` | `Γ_ℝ(s)/2`, `Γ_ℂ(s)/4`, product `2^(−r₁−2r₂) = 2^(−n)`; `ζ(2)/(2π) = π/12 = 0.2618` | true | none |
| 3.4 `ξ_K`, pole | reflection on `e^(st)1_(t<0)`; `ℚ`, `ℚ(i)`, `ℚ(√−3)`, `ℚ(√2)`; polar polynomial | `ray(1 − s) + pole/(s − 1) − pole/s`; pole `= 2^(−r₂)hR/w`: `1/2`, `1/8`, `1/12`, `0.4407`; residue of `Λ_K`: `2^(r₁+r₂)hR/w`; `polarPolynomial = X(X − 1)`; `Θ* ≥ e − 1 ≥ 1` where `deg ≤ −1` | true; sign `s(s − 1)` confirmed at the pin | none |
| 3.5 zeros | `Z(K)` against `ExtendedRiemannHypothesis K = ZeroFreeRightOf (1/2) (dedekindZetaC K)` | zeros of `ξ_K` lie in `0 < Re < 1`, symmetric under `z ↦ 1 − z`; gamma factors without zeros or poles on `Re s > 0` | equivalent in both directions | none |
| 3.6 closed form | totally real, totally complex; `ℚ(i)`, `s = 2` | `C = (n/2)(R − log π)`, `(n/2)(R − log 2π)`; `π^(−s)Γ(s)/2 = 1/(2π²) = 0.0507`; `1/4 + 14.1347² = 200.04` | true | C03 |
| 3.7 explicit formula | `ℚ`, `x = 1/2`; `x = 1`; `x → 0` for every `K`; second derivative in `x` for every signature | right side `−0.346574 + 0.430486 − 0.130812 = −0.046900`; both sides `0` at `1`; limit `−S/2` with `S/2 = 1 + ½log abs(d) − r₁(½log π + γ/2 + log 2) − r₂(log 2π + γ) + γ_K` on both sides; `L″`: `−y² + r₁ y/(y² − 1) + r₂ y/(y − 1) + (r₁ + r₂ − 1)y +` point masses `log N𝔭` at `N𝔭^(−j)`, `y = 1/x`, on both sides; `D = n(log 2π + γ) − log abs(d) − EK` | true for every number field | none |
| 4.1 kernel | four corners; shift | `flash_A(z)flash_B(1 − z)`; exponent `(i + j)/2 − iz − j(1 − z) = (j − i)(z − 1/2)`; `(x + y)/2` cancels | true; agrees with Wave.lean | none |
| 4.3 short bands | `ℚ(i)`, `ℚ`, band `(1, 3)`; `b = 2a` | `−2L(2/3) = 0.395374 = 4·0.098844`; `ℚ`: `0.068234` against `0.101793`; `(1, 3)`: ramp `log 2/6`, kernel lower by `0.2310`; at `b = 2a` the ramp of norm `2` is `max(1/2 − 1/2, 0) = 0` | identity `2n·edge = n(ℓ/b − μ log μ − μ log a)` holds; both hypotheses needed | none |
| 4.4 criterion | (a) both directions; (b) lower and upper; (c) `abs(σ) < 1`, `σ ≥ 1`, `σ ≤ −1` | residue of `Φ` at `z − 1/2`: `m_z·toll ≠ 0`; real `z`: `toll > 0`; `e^(t/4)` has transform `1/(s − 1/4)` | true; upper-bound case needs no hypothesis | C04 |
| 5.1 definitions | refBand on shelf `D ≥ 10`; `(1, 3)` | `1/D ≤ 1`, `3/2 ≤ D`, `1/2 ≥ 1/D`, `3/2 ≤ 2`; `3 > 2` | agree with Scale, Pairs, Hue, Ideal of the library | none |
| 5.4 shadows place zeros | `t = {τ}`, `f = (m, 1)`, `c ∈ {0, 1, −1/n}`; `t = ∅` | energy `τ`; pair `m[c·kernel_K + (1 − c)kernel_ℚ] ≥ −Bτ`; `kernel_K ≤ nBτ + (n + 1)E`; `t = ∅`: `down + H ≥ 0` | true for every number field | none |
| 5.6 height | diagonal term at `0`; hue `c = p/(p + b)` | `m²·kernel_K(A, A; 0, 0) = 2·down`; `c ≥ −1/n ⇔ b ≥ −(n + 1)p` | statement is the library's `Shadow.resolve` (Galois); first step recomputed | question |
| 5.8 destruction | against `Destruction`, `Caps`, `Coarse`, `Calibrated`, `PNT.Effective` | `W(x) = θ(e^x)`; `x = 0`: `abs(0 − 1) = 1 ≤ C` | agrees with Calibration.lean and Response.lean (`[WAPI]` in scope there) | none |

**Library declarations opened at the pin.** Tau Ceti: `NumberField.ExtendedRiemannHypothesis`,
`NumberField.extendedRiemannHypothesis_rat_iff`
(`TauCeti/NumberTheory/LFunctions/Zeros/RiemannHypotheses/HalfPlane.lean`);
`TauCeti.LFunctions.dedekindZetaData` (`…/LFunctions/Data/DedekindZeta.lean`: polar order `1` at `0`
and at `1`); `AnalyticLFunctionData.polarPolynomial`, `entireCompletion`
(`…/Zeros/Completion/Basic.lean`); `AnalyticLFunctionData.GeneralizedRiemannHypothesis`
(`…/Zeros/Completion/GeneralizedRiemannHypothesis.lean`);
`PrimitiveRayClassCharacter.rieszRemainder_one_eq_dedekindZetaRieszZeroSide`,
`dedekindZetaRieszZeroSide` (`…/DedekindZeta/Riesz/ExplicitFormula.lean`);
`logDerivFinitePart_dedekindZetaC_one`, `NumberField.eulerKroneckerConstant`
(`…/DedekindZeta/EulerKronecker.lean`); `completedDedekindZeta_eq_mul_dedekindZeta`,
`tendsto_sub_one_mul_completedDedekindZeta`, `completedDedekindZeta_one_sub`
(`…/DedekindZeta/Completed.lean`); `TauCeti.NumberField.mixedEmbedding.mixedDual_idealLattice`
(`…/NumberField/CanonicalEmbedding/TraceDual.lean`); `TauCeti.riemannZeta_lt_zero`
(`…/LSeries/RiemannZeta/Basic.lean`); `TauCeti.HasLaplace` and the one-sided Landau theorem
(`TauCeti/Analysis/LaplaceTransform/`); `Ideal.orderOf_eq_inertiaDeg_of_isArithFrobAt`
(`…/NumberField/Frobenius/DecompositionGroup.lean`). All 17 names of "From Tau Ceti" exist with the
namespaces written. Mathlib: 23 names checked, all present (among them
`ProbabilityTheory.complexMGF`, `ProbabilityTheory.stdGaussian`, `PadicComplex`, `toPrincipalIdeal`,
`FractionalIdeal.absNorm`, `analyticOrderNatAt`, `meromorphicTrailingCoeffAt`,
`IsArithFrobAt.exists_of_isInvariant`, `AlgHom.IsArithFrobAt.eq_of_isUnramifiedAt`,
`Ideal.ncard_primesOver_mul_ramificationIdxIn_mul_inertiaDegIn`, `Complex.digamma_one_half`,
`Chebyshev.theta`, `Chebyshev.tendsto_theta_div_atTop`).

**Duplication, by object.** The pinned libraries have no theta weight on (ideal, logarithm) pairs,
no measure form of `ξ_K`, no four-corner kernel, no band, shelf or shadow; what they have (the
completed Dedekind zeta function, its entire completion, the Riesz explicit formula, Landau's
theorem, Frobenius elements) is cited and not restated. The one same-name hit, Mathlib's `Shelf`, is
an unrelated object (N03).

**Supplier citations** (every cross-roadmap citation of a needs line, resolved on main or at the
open head).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.4 | LFunctions §1.2 | yes, main | yes: lattice theta series with one parameter per place, `latticeTheta_inv` | |
| 3.4 | LFunctions §3.5 | yes, main | yes: completed Dedekind zeta, poles at `0`, `1`, residue | |
| 3.4, 3.5 | ZerosOfLFunctions §0.2 | yes, main | yes: entire completion `P·Λ` extended, orders, nonvanishing at cleared poles | |
| 3.5 | RiemannHypothesisStatementsAndConsequences §9.3 | yes, main (nested under RiemannHypothesisForDirichletLFunctions) | yes: GRH of a record | |
| 3.5 | RiemannHypothesisStatementsAndConsequences §9.5 | yes, main | yes: Records bullet, ERH `⇔` GRH of `dedekindZetaData K` | |
| 3.6 | ZerosOfLFunctions §5.6a | yes, main | yes: closed strip and summability of `m_ρ/(1 + (Im ρ)²)`, Dedekind family included | |
| 3.6 | ZerosOfLFunctions §6.5 | yes, main | yes: no zero on `Re s = 1` or `0` | |
| 3.7 | ZerosOfLFunctions §1.4 | yes, main | yes: `logDeriv` of `Γ_ℝ`, `Γ_ℂ` through digamma | |
| 2.11, 3.8 | RankAndOrderOfVanishing §4.1 | yes, open new roadmap | yes: `P(σ)` and (b) `RiemannHypothesis ⇒ P(1/2)` | a new-folder pull request, an allowed supplier |

The scope's citations also resolve: RiemannHypothesisStatementsAndConsequences §8.4a,
ClassicalArithmeticCompletion §5.0, PositivityOfDirichletSeriesWithKernels §§6.3 and 6.4,
GeneralizedRiemannHypothesisFromWindowBounds §§5.1 and 5.2, AnalyticNumberTheoryPartI §2.42 (named as
a neighbour, not a supplier), and the value `0.0230957` in ZerosOfLFunctions §5.6. The scope's
comparison with ClassicalArithmeticCompletion §5.0 was recomputed: the transform of
`max(sinh((T − u)/2), 0)`, `T = log(1/x)`, at `ρ − 1/2` is
`x^(−1/2)(x^ρ + x^(1−ρ) − 1 − x)/(2ρ(ρ − 1))`, that is `−x^(−1/2)` times the summand of 3.7.

**Dependency check.** Output: `depcheck: 60 roadmaps, 215 edges, 0 problem(s)`. No UPWARD or CYCLE
line. **Section check.** Output: `sections: citations of roadmaps not on main read against the head
of the open pull request that adds each: RankAndOrderOfVanishing`; `sections: 0 finding(s)`.
Every section has a `*Needs:*` line; no list of another roadmap's sections after a bare opener.

Overlap check: read ZerosOfEllipticLFunctions, RankAndOrderOfVanishing, RiemannHypothesisStatementsAndConsequences, GeneralizedRiemannHypothesisFromWindowBounds, ZerosOfLFunctions, LFunctions; nothing shared (ZerosOfEllipticLFunctions §§5.2–5.3 own tent sums of pole-free records, which exclude Dedekind zeta functions; RankAndOrderOfVanishing owns `P(σ)`, cited here).

**Sources: the sample.** OAI26lib, read in the texts of Scene, Spectrum/{Cell, Action,
Model}, WBase, WAction, WTag, World, WAPI, Sharp/{Batch, Encoder}, Analytic/{Hartley, Marker,
Alphabet, RMSVol, Calibration, PNT}, Analytic/Zeta/{Ideals, Lattice, Point, Charge, Mellin, Modulus},
Analytic/DES/{Wave, Line, Scale, Pairs, Hue, Ideal, Shadow, Response}, DeskTheory/API: the fifteen
sampled sections state what those files declare (one clause apart, C01; one locator apart, C02).
OAI26RHE, printed numbers read from the running heads: 3.4.9 p. 185, 3.4.14 p. 194, 3.4.17 p. 198,
§3.4 p. 173, 3.4.24 p. 209, §3.5 p. 231, 3.6.1 p. 242, 3.6.8 p. 257, Lemmas 3.118, 3.121, 3.122 on
pp. 246, 250, 251, Lemma 3.130 p. 264 (with `t³ ≤ m` and `0 < θ < e^(−5t)`, as 2.11 reports), 3.6.11
p. 266, (3.24) and Definition 3.135 p. 272, 3.6.12 p. 273, §3.7 p. 286 (`Ξ_F = 2^(r₁+r₂)ξ_F`
recomputed), §3.8 p. 287 (`x^(11/20) log² x`), §3.9 p. 288, Lemma 3.20 p. 121, Theorem 3.24 p. 122:
all 22 correct. The author flagged no locator as unverified. Both works are in the manifest;
`metadata.toml` has `topic = "math.NT"` and `core = true`, which is right for number theory.

Source independence: 20 passages compared with 2 sources, none shared; largest share OAI26lib, 47 of 63 source-key mentions; contents compared with OAI26lib (its module layout, as far as the modules I read show it) and with OAI26RHE §§3.4–3.9: independent — Layers 1 and 2 separate setting from interfaces across the library's files, and the zeta layer precedes calibration where the manuscript has it after.

Research link: Layers 3 and 4 put Hecke's theta-function proof of the functional equation and an explicit formula for Dedekind zeta functions on Tau Ceti's records; Layer 5 states the conditional calibration and critical-line deductions of OpenAI (2026), OAI26RHE 3.6.11–§3.8 and OAI26lib Analytic/DES. Rests on the README and on both sources as read.

Scope: in scope by a maintainers' decision — Decision 1, "Roadmaps whose headline targets and central notions are carried by …", meets the tests of published mathematics, personal mathematics and importance for OAI26RHE and OAI26lib (openai/math, unrefereed; venue read from the preprint and the repository paths). Field: analytic number theory. The authors (OpenAI) do not match the package's author. Lowest rung: Tau Ceti's completed Dedekind zeta function, directly.

## Not verifiable

- Whether the interfaces of Layer 2 (WAPI, Laws, Harvest, Rebates) are jointly satisfiable. The
  README says that their instances lie outside this roadmap and that no roadmap it cites states
  them; until one does, 5.2, 5.5, 5.7 and 5.8 are conditional statements whose hypotheses nobody has
  shown to hold.
- The library modules outside the sample that I did not open (Flow/, Config/, DeskTheory/Harvest,
  Analytic/Local, Sharp/Target, Analytic/{Box, Tiling}, the proofs in Analytic/DES/{Fade, Power,
  Wash}): sections 1.6–1.8, 2.2–2.7 and 2.12 were read for internal consistency and their Checks
  recomputed, not compared with those files.
- The wash argument of the route of 5.6 beyond its first identity.
- A natural-language search of the libraries by docstring was not available (the service returned
  errors); the duplication audit rests on searches by object and by name at the pins.

## Source issues

- none

## For the human reviewers

- Licence: `Shelf`, `Gaps`, `Amount`, `Shadow`, `down`, `Hue`, `charge`, `haar`, `pole`, `ray`, `xi`, `glass`, `kernel` of `Suggested.lean` agree in names, fields and statements with openai/math, `lean/OAI/NumberTheory/RankCircuits/Analytic/{DES,Zeta}`; the manifest records Apache-2.0.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "58e153749feb210a8a6629a855a753161b20fe64", "job": "REV-PKG-PressureLawsAndTaggedPackets", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
