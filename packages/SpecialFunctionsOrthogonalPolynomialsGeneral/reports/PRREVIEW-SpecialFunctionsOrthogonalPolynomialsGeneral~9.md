# Review of SpecialFunctionsOrthogonalPolynomialsGeneral (pull request #3510 at 6b519ae)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 359 changed lines since `4fb50d2`. Accepted: every statement, route and Check of the new §§6.4–6.7 (Christoffel's determinant, Uvarov's point-mass formula, the Geronimus transform and the Darboux factorization), the five new theorems and one definition of `Suggested.lean`, and the edited summary, scope and supplier lines were recomputed in exact arithmetic or proved by hand, and no finding remains. There is one small correction (a normalisation in §6.6) and no format note. For the human reviewers: the three books the new sections cite (Ismail, Gautschi, Chihara) have no legally readable text, so their locators and the wording were not compared.

## C01 — The measures of §6.6 have kernel polynomials at `a` proportional to `p_n`, not equal to them, in the normalisation of 4.3

A reader who takes "kernel polynomial" as 4.3 defines it (`kernelPolynomial`, the polynomial `K_n(·, a)`) will find the sentence of the third bullet of §6.6 (README line 921), "have pairwise different monic orthogonal polynomials, all with the kernel polynomials `p_n` at `a` (6.1)", off by constants. For `μ = (1 + x) dx` on `[−1, 1]`, `a = −1`, `M = 0` (so `ν` is Lebesgue measure): `K₀(·, −1) = 1/2` while `p₀ = 1`, and `K₁(·, −1) = 1/2 − 3x/2 = −(3/2)(X − 1/3) = −(3/2) p₁`. What 6.1 gives is that `kernelPolynomial ν (monic ν) a` is an orthogonal system for `|a − x| dν = μ`, hence a nonzero multiple of `p_n` for each `n`.

Smallest change: "all with kernel polynomials at `a` proportional to `p_n` (6.1)", or "all with the monic kernel polynomials `p_n`".

## Previous findings

- The previous review (of the text now on `main`) had no finding; its two small corrections concerned the description of an earlier pull request and its format note (the page of Szegő's Theorem 7.2 in §5.7) lies in text this change does not touch.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 6.4 `christoffel_det` | Lebesgue `[−1,1]`: `a=(−1,−2)`, n=1; `a=(−1,1)`, n=2; Chebyshev `a=(2,3)`, n=1; m=0; m=1 | `C=−7/3`, mean of `(x+1)(x+2)dx` is `2/(14/3)=3/7`; `C=8/15`, `S₂=X²−1/5`; `C=13/2`, mean `−5/13`; `1·p_n`; `p_n(a)p_{n+1}−p_{n+1}(a)p_n` | holds; Lean has the three conjuncts of the README | none |
| 6.4 sign hypothesis | Lebesgue, `a₀=0`, n=1 | `C_{1,1}=p₁(0)=0` | hypothesis needed, Check true | none |
| 6.4 route | n=0; zeros on the support | `deg G<0` gives `G=0`; cofactor of `p_{n+m}` at position `(m,m)` is `+C_{n,m}`; `\|Φ\|dμ` keeps infinite support | sound for both signs | none |
| 6.5 `monic_add_dirac` | Lebesgue, `a=1`, `M=1/2`, n=0,1; `a=0`, `M=2`; `M=0` | Gram–Schmidt for `ν`: `X−1/5`, `X²−X/4−5/12`, `h₂=13/45`; `X²−1/6`; formula gives the same (`K₁(1,1)=2`, `K₂(1,1)=9/2`) | holds | none |
| 6.5 norm route | general | `h+Mp²/(1+MK_n) = h(1+MK_{n+1})/(1+MK_n)` using `K_{n+1}=K_n+p²/h` | holds | none |
| 6.6 `geronimusMeasure_spec` | `μ=(1+x)dx`, `a=−1`, `M=0,1`; atom at `a` | Lebesgue; mass 3, mean −1/3; `ofReal(0⁻¹)=0` loses the atom | holds; converse: `ν′` restricted to `(a,∞)` is `μ.withDensity (x−a)⁻¹` by `withDensity_mul` | none |
| 6.6 `monic_geronimusMeasure` | same `μ`, `M=0`: n≤3; `M=1`: n≤3 | `∫p_n dν=2,−2/3,4/15,−4/35`; `c=1/3,2/5,3/7,4/9`, sums are monic Legendre; `M=1`: `c=2/3,11/15,54/77`, equal to Gram–Schmidt for `ν` | holds | none |
| 6.6 `c₁` in `M` | `μ=(1+x)dx`; Lebesgue, `a=−2` | `(2+4M)/(3(M+2))`; `2−2/log 3=0.17952…`, `M=1/3`: `0.60329…`; derivative `μ(ℝ)/(I₀+M)²` | increasing; Checks true | none |
| 6.6 kernel polynomials at `a` | `ν` Lebesgue, `a=−1` | `K₀=1/2`, `K₁=−(3/2)p₁` | proportional, not equal | C01 |
| 6.6 mirror case | `μ=(1−x)dx`, `a=1`, `M=0` | `∫p_n dν=2,2/3,4/15`; `c=−1/3,−2/5,−3/7,−4/9` | holds | none |
| 6.7 `alpha_beta_withDensity_sub` | Lebesgue, `a=−1`, `a=−2`, n≤3 | `q=1,2/3,3/5,4/7`, `e=1/3,2/5,3/7,4/9`; `q=2,11/6,102/55`, `e=1/6,8/55,33/238`; `α̂_n`, `β̂_{n+1}`, `α_{n+1}`, mass (`2=1·2`, `4=2·2`) agree with Gram–Schmidt for `(x−a)dx` | holds | none |
| 6.7 matrix form | index convention of `jacobiMatrix 1 α β n` | entry `(k+1,k)` is `β_{k+1}=e_k q_k=(LU)_{k+1,k}`; `(UL)_{kk}=q_k+e_k` except last `q_{n−1}` | agrees with `Suggested.lean` line 66 and the truncation Check | none |
| 6.7 reverse exchange | `μ=(1+x)dx`, `a=−1`, `M=1` | `q′=2/3,1/3,18/55,22/63`; `e′=2/3,11/15,54/77=c_{n+1}`; `α_n(μ)=a+q′_n+e′_n`, `β_{n+1}(μ)=q′_{n+1}e′_n`, `β_{n+1}(ν)=c_{n+1}q′_n` all exact | holds; `q′₀=2/(2+M)` | none |
| 6.7 mirror case | Lebesgue, `a=1` | `q=−1,−2/3,−3/5`, `e=−1/3,−2/5,−3/7`; mass `2=−q₀·2` | holds | none |
| Summary paragraph (Christoffel, Uvarov, Geronimus, Darboux) | against §§6.4–6.7 | same hypotheses: sign condition, `M≥0`, `μ` on `(a,∞)` with `∫(x−a)⁻¹dμ<∞`, `c_n>0` | agrees with the layers | none |

- Source locators checked against the text: 0 of about 19 new ones (Ismail, Gautschi, Chihara: no legal text); every formula they are cited for was recomputed instead.
- Seeded sample: of the 15 targets only 6.6 lies in the change; recomputed above. The other 14 are untouched and unaffected.
- Library declarations opened at the pin (Mathlib 1b1ccf4): `MeasureTheory.withDensity_mul` (`MeasureTheory/Measure/WithDensity.lean` 563, measurability only), `withDensity_add_measure` (same file, 120, no hypothesis), `ofReal_integral_eq_lintegral_ofReal` (`MeasureTheory/Integral/Bochner/Basic.lean` 737), `Matrix.det_zero_of_row_eq` and `RingHom.map_det` (`LinearAlgebra/Matrix/Determinant/Basic.lean` 379, 321), `Matrix.det_succ_row` (779), `Polynomial.dvd_iff_isRoot` (`Algebra/Polynomial/Div.lean` 627). Neither pinned library mentions Geronimus or Uvarov, and the pinned Tau Ceti (2fd255d) has no three-term-recurrence or orthogonality-measure file.
- Elaboration of `TauCetiRoadmap/SpecialFunctionsOrthogonalPolynomialsGeneral/Suggested.lean`: 76 `sorry` warnings, no other warning, no error. The file has no `variable` line; the elaborated types of the six new declarations carry every hypothesis of their README statements.
- One-tactic probe on a scratch copy (`rfl`, `simp`, `infer_instance`, `simp_all`, `exact?`): none of the five new theorems closes.
- Automatic checks: all pass at this head. Dependency check: `depcheck: 19 roadmaps, 248 edges, 0 problem(s)`; no UPWARD or CYCLE line. The change adds no supplier outside the roadmap and Mathlib.
- Record: the README at the merge base has 10 layers; the head keeps all ten ids and titles, removes no heading or declaration, and adds §§6.4–6.7 under new numbers. No file outside the folder changes.
- Pull-request text: the sections edited, the suppliers by section, the counts (5 theorems, 1 definition, 76 `sorry`), the pins and the ownership paragraph agree with the head.

Overlap check: searched the open roadmaps and main for the Christoffel, Uvarov and Geronimus transformations, Darboux/LU factorizations, point-mass and linear-factor modifications, and read the hits in JacobiOperatorsAndIndeterminateMomentProblems, FiniteJacobiMatricesAndInverseSpectralProblems, AsymptoticsAndPotentialTheoryOfOrthogonalPolynomials, OrthogonalPolynomialsOnTheUnitCircle, GaussQuadratureErrorsAndExtrapolation, ZerosOfOrthogonalPolynomials, KrylovMethodsAndOrthogonalPolynomials and HankelFormsAndRealMomentProblems; nothing shared. OrthogonalPolynomialsOnTheUnitCircle owns Geronimus' theorem on Schur parameters (a different result, as the scope now says); FiniteJacobiMatricesAndInverseSpectralProblems owns the Toda flow (left outside here); GaussQuadratureErrorsAndExtrapolation §1.2 consumes 6.1 for its Radau and Lobatto measures and states no determinant formula.

Source independence: changed passages only: 0 passages could be compared with a source, since none of the three books the new sections cite (Ismail, Gautschi, Chihara) is legally readable; largest share DLMF, 53 of 174 locators before the change, which adds about 19 locators, all to those three books; the change adds, removes or reorders no layer, so the contents were not compared.

Research link: §§6.4–6.7 are the Christoffel, Uvarov and Geronimus modifications and the Darboux (LU/UL) step on Jacobi matrices as in Ismail (2005, §§2.7, 2.9) and Gautschi (2004, §§1.6, 2.4); they underlie Gauss–Radau and Gauss–Lobatto rules and modification of recurrence coefficients. Rests on the README's sources and downstream-consumers section.

## Not verifiable

- Ismail (2005): Theorem 2.7.1 (p. 37), Theorem 2.7.3 (p. 39), (2.9.3)–(2.9.7) (p. 44), §2.8, and the remark of §6.7 that §2.7 notes the Darboux connection: publisher page refuses access, no local copy.
- Gautschi (2004): (1.6.3), Lemma 1.53, Theorem 1.57, (1.6.10), (2.4.1), Theorems 2.52–2.53, (2.4.9)–(2.4.13), (2.4.22)–(2.4.23): publisher page refuses access, no local copy.
- Chihara (1978), Ch. I, Exercises 7.2 and 7.12: no legal copy found, no local copy.
- The statement of §6.4 on which sign and zero conditions each of the three books assumes, and "(2.9.6) at `r = 1`" in §6.5: depend on the same unread texts.

## Source issues

- none

## For the human reviewers

- **Not tested.** The new §§6.4–6.7 cite only Ismail (2005), Gautschi (2004) and Chihara (1978); none could be read, so their roughly 19 locators and the wording (including the route of §6.4, labelled "Ismail's proof") were not compared with the books.
- **Licence.** The README's prior-formalization section names the author's `lean-DLMF` repository; the description says it does not state the results of 6.4–6.7, and the new declarations were not compared with it.
