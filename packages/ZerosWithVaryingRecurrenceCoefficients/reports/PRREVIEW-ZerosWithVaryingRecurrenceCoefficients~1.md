# Review of ZerosWithVaryingRecurrenceCoefficients (pull request #6734 at 6369b75)

**Verdict:** accepted

**Summary.** Accepted: no finding. Every statement, Check and negative control was recomputed and agrees (the moments of both averages of Layer 3, the monic Laguerre and Jacobi coefficients and their limits, the interlacing count of §1.2, the truncation estimate of §2.4), and every locator into the three readable sources supports the text. There are three small corrections and one format note, none blocking. For the humans: the main comparison source [CY] is an unrefereed preprint with AI-drafted proofs, and four journal sources, [KV] among them, could not be read.

## C01 — In `Suggested.lean`, §2.2 is the case `f = xʲ` of §2.3 and follows from it in one step

As a statement of the acceptance test, `tendsto_integral_pow_rootMeasure` asks an implementer for nothing beyond `tendsto_integral_rootMeasure`: with the same hypotheses, `exact tendsto_integral_rootMeasure hβ hα hβlim ht (continuous_pow j)` closes it (elaborated on a copy of the file, no error). The README is right to prove §2.2 first, since the route of §2.3 rests on it; the point is only about the Lean file. The smallest repair would be to say in its docstring that it is the intermediate step of §2.3 kept as a sanity check, or to leave §2.2 to the README.

## C02 — Two Mathlib declarations are given the wrong file in the supplier contracts

Under "From Mathlib", "Symmetric matrices" (line 638), `Matrix.IsHermitian.submatrix` and `Matrix.IsHermitian.roots_charpoly_eq_eigenvalues` are both located in `Mathlib/Analysis/InnerProductSpace/Spectrum.lean`. At the pin the first is in `Mathlib/LinearAlgebra/Matrix/Hermitian.lean` and the second in `Mathlib/Analysis/Matrix/Spectrum.lean`; the file named holds `LinearMap.IsSymmetric.roots_charpoly_eq_eigenvalues`, a different declaration. Give each its own file.

## C03 — The semicircle law for Wigner matrices is RandomMatrices §4.3, not §3.3

Scope and ownership (line 582) says "The semicircle law for Wigner matrices is RandomMatrices §3.3, a different theorem", and the description's Boundaries paragraph repeats it. On main, RandomMatrices §3.3 ("Semicircle laws") is the law itself, the measure `semicircleReal` and its moments and transform; the limit theorem for Wigner matrices is its §4.3 ("Semicircle law", in Layer 4, "Wigner and sample-covariance global laws"). Write §4.3 in both places.

## N01 — Section comments of `Suggested.lean` carry other titles than the README's layers

"Layer 1: finite degree" and "Layer 3: the two mixtures in closed form" in the Lean file are "Layer 1: one recurrence of finite length" and "Layer 3: two averages of arcsine laws" in the README; one title for each would let a reader match them.

## Questions for the author

- §4.4 ends its statement with [MSV]. Does [MSV] give the limit in this averaged form, or as a closed density on an interval `[r, s]`? If the latter, would a Check stating the closed form help (for `A = B = 1` the ends are `a(1) ± 2√b(1) = ±√3/2`), as §§3.1 and 3.2 do for the other two families? The text of [MSV] could not be read (the publisher's page refused the request), so the attribution is unchecked.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 Root location | `α=0, β_k=k, n=2`; `α=(0,5), β₁=−4`; `n=1`; `He₃` | roots `±1`, bound `1`; roots `1, 4` in `[−2,2]`, `[3,7]`; `n=1`: `|x−α₀| ≤ 0`; `He₃`: `√3 ≤ 1+√2` | holds; route's row sums `|β_k|/ρ_k + ρ_{k+1} ≤ r_k + r′_k + ε` | none |
| 1.2 Deleting the first steps | `β=1/4, n=3, m=1`; `β₂=−1` | counts `2,1` at `0`; `1,0` at `−3/5`; control `p₃=x³`, `q=x²+1`: `3` vs `0` | interlacing gives `0 ≤ c_p − c_q ≤ m` | none |
| 2.1 Uniform approximation | `α N 0 = 1`, else `0`; `T < 0` | hypothesis fails at `s=0` (pairs `(0,N)` give `1`); `T<0`: no `k` for `N ≥ 1` | holds; control separates `s=0` | none |
| 2.2 Moments | Hermite scaling `j=2`; `β N 0 = 0`; `β=−1/N` | `(n−1)/n`: `0, 1/2, 4/5`; limit `∫₀¹2s = 1`; `2(n−1)/(4n) → 1/2`; even `n`: mass `0` | holds; `m₂ = a² + 2b` | C01 (Lean only) |
| 2.3 Limit with limits at `t ≥ 0` | constant `β=1/4`; Hermite at `t=1`; applied to Hermite family in Lean | arcsine on `[−1,1]`; average = semicircle variance `1`; application elaborates | holds | none |
| 2.4 General limit (headline) | `N`-independent coefficients; `α N k = N/(k+1)`; [CCVA] Thm 1.3 | `s=0` forces `α_k = a`; `a(s)=1/s`; error `m/n + ε/t → 2ε/t` | holds; hypotheses match [CCVA] Thm 1.3 minus continuity (derived) | none |
| 3.1 Semicircle average | `t=1`, `j ≤ 8`; general `t`; `t=0` | `∫₀¹C(2k,k)sᵏ = C_k`: `1,1,2,5,14`; `t`, `2t²`; `t=0`: `0` vs `1` | density `√(4t−y²)/(2πt)` matches pin | none |
| 3.2 Marchenko–Pastur average | `c=0,1/2,1,3`, `j ≤ 4`; `c=−1/2` | 2nd: `2+3c+c²` both sides; `22, 90`; `93/8, 645/16`; `116, 740`; control `19/24` vs `3/4` | holds; ends `(√(1+c)±1)²` | none |
| 4.1 Hermite zeros (headline) | `n=2,3,5`; [KM] Prop. 1 | `(n−1)/(4n)`: `1/8, 1/6, 1/5 → 1/4`; [KM]: zeros `/(2√n)`, density `(2/π)√(1−x²)` | holds | none |
| 4.2 Laguerre monic form | `n=1,2`; recurrence | `q₁ = x−(α+1)`; `n=2`: both `x²−(2α+4)x+(α+1)(α+2)`; step gives `β_{n+1}=(n+1)(n+1+α)` | holds | none |
| 4.3 Laguerre zeros (headline) | `αₙ=n`; `αₙ=−n−1`; limits at `s=0` | zero sum `2n²`, mean `2`; 2nd `6`; control `(−1)ⁿ∑xᵏ/k!`; `a(0)=c`, `b(0)=0` | holds | none |
| 4.4 Jacobi zeros (headline) | `A=B=1`; `A=0,B=2`; `A=B=0`; `αₙ=βₙ=−n−1` | `∫₀¹2b = 1/4`; mean `1/2`; `b=1/4`; control `(3x²+1)/4` at `n=2` | holds; supplier §4.5 gives the coefficients | question on [MSV] |
| 4.5 Edges | `He₃`; `c=0,3`; monotonicity | `max(1,1+√2,√2) < 2√3`; edges `0,4` and `1,9`; lower derivative `≤ 0` since `c² ≥ 0` | holds | none |
| Supplier contracts | 42 names | all present at the pins; two under another file | sound | C02 |
| Scope: RandomMatrices | §3.3, §4.3 on main | §3.3 the law; §4.3 the Wigner theorem | wrong section number | C03 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.4 | ZerosOfOrthogonalPolynomials §4.5 | yes, on main | yes: the monic form for `α, β > −1` with the same four coefficient formulas | declared in its `Suggested.lean` with the same binders |
| 2.4 (Check), Scope | ZerosOfOrthogonalPolynomials §4.4 | yes, on main | yes: convergent coefficients, continuous `f` | not a Needs item |
| Scope | RandomMatrices §3.3 | yes, on main | no: the Wigner theorem is §4.3 | C03 |

- Source locators checked against the text: 20 (CCVA 3, CY 16, KM 1), all correct; printed pages of CY equal its running heads.
- Library declarations: 42 names located at the pins, 24 statements read (among them `Polynomial.monicThreeTerm`, `TauCeti.jacobiMatrix`, `TauCeti.charpoly_jacobiMatrix`, `Polynomial.rootMeasure`, `TauCeti.Probability.marchenkoPastur`, `semicircleReal`, both interlacing inequalities, the method of moments and the two distribution-function lemmas).
- Cross-roadmap citations resolved: 3 (table above). The quoted boundary sentence of ZerosOfOrthogonalPolynomials is as on main.
- Dependency check: `depcheck: 40 roadmaps, 149 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed at this head. Elaboration of `Suggested.lean`: 14 `sorry` warnings, nothing else. One-tactic probe (`simp`, `rfl`) on a copy: none of the 14 closes; `#check` of the elaborated types against the README: no binder lost, generality equal.
- Downstream use: the Kuijlaars–Van Assche limit (§2.4), 6 clauses: family and recurrence → `Polynomial.monicThreeTerm`; eventual positivity → hypothesis on `β N (k+1)`; joint limits at `s > 0` → `ratioFilter`; root measure → `Polynomial.rootMeasure`; arcsine average → `Polynomial.Chebyshev.measureT`; bounded continuous `f` → Mathlib.
- Downstream use: Hermite and Laguerre zero limits (§§4.1, 4.3), 5 clauses: polynomials → `Polynomial.hermite`, `Polynomial.laguerre`; rescaling → §4.1 scaling identity, §4.2; limit law → `semicircleMeasure`, `marchenkoPastur`; parameter hypotheses → §4.3; the limit → §§2.3, 3.1, 3.2.
- Overlap check: read ZerosOfOrthogonalPolynomials, AsymptoticsAndPotentialTheoryOfOrthogonalPolynomials, RandomMatrices; nothing shared (the first owns convergent coefficients and the monic Jacobi form, cited; the second owns zero limits from sup-norm bounds; the third the laws and the Wigner theorem).

Source independence: 8 passages compared with 3 sources, none shared beyond formulas (the continuity step of §2.1 is the same three-line argument as CY p. 6, attributed there); largest share CY, 24 of 41 locators; contents compared with CY: independent.

Research link: §2.4 is the theorem of Kuijlaars and Van Assche (1999) as restated by Coussement, Coussement and Van Assche (2008, Theorem 1.3); §§4.1, 4.3, 4.4 are the limits of Gawronski (1987) and Moak, Saff and Varga (1979); Castillo and Yakubovich (2026 preprint) extend it. Rests on the README and on CCVA, CY, KM as read.

## Not verifiable

- [KV], [KS], [G]: the journal is paywalled; cited for statements only, [KV] through [CCVA, Theorem 1.3]. Volume and pages of [KV], [KS] agree with the bibliography of [CY], those of [G] and [CCVA] with Crossref.
- [MSV]: the publisher's page refused the request; the attribution in §4.4 is unchecked (question above).
- The "Prior formalization" bullets (four external repositories at named commits): not opened.
- The description's sentence on what Tau Ceti main adds after the pin: only the pin was read; the name is absent there, as the sentence implies.

## Source issues

- **Misprint** in CCVA at Theorem 1.3, p. 2: the source defines the right end of the interval without its argument; it should be `δ(t) := b(t) + 2a(t)`; affects nothing.

## For the human reviewers

- Scope: [CY] (arXiv:2610.19930v1) is an unrefereed preprint whose §4, p. 11, says its proofs were drafted by AI, Appendix A entirely. The README says no target rests on it; each route was read and is self-contained.
- Not tested: [KV], the primary source of the headline theorem, and [KS], [G], [MSV] could not be read; statements were checked against [CCVA, Theorem 1.3] and [KM, Proposition 1] only.
- Licence: the first step of the route of §2.1 (README lines 177–180) is the same argument, step for step, as CY p. 6, first paragraph of §2, with the attribution given in §2.1.
- Licence: the declarations the README names in four external formalisation repositories were not opened; no reuse is claimed by the author and none was tested.
