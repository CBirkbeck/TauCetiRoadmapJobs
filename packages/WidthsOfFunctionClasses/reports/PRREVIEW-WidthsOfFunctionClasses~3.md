# Review of WidthsOfFunctionClasses (pull request #3500 at 0df9a56)

**Verdict:** accepted

**Summary.** Accepted: no finding. The four remarks of the previous review are repaired, and the whole roadmap was reviewed again after its move onto the pinned Tau Ceti s-number modules: every stated result was recomputed on small and degenerate instances, each cited Tau Ceti declaration and supplier section was opened and states what is used, and none of the eighteen Lean statements closes by one tactic. There are three small corrections and two format notes, none blocking. Pinkus 1985 and Foucart–Rauhut 2013 are behind a paywall, so their locators (eight of the fifteen sampled targets) could not be checked against the text; that and the copied SNumbers definition are left to the human reviewers.

## C01 — The diagonal lemma in the route of 2.2 is already in the pinned Tau Ceti

The route of 2.2 (README line 229) takes from Pinkus's Lemma 2.8 that numbers `0 ≤ λ_k ≤ 1` with sum `n` are the diagonal of a rank-`n` orthogonal projection, and the `*Needs:*` line (lines 235–237) offers only "Mathlib `Matrix.PosSemidef`, orthogonal projections" for it, so an implementer would prove Horn's lemma again. The pinned Tau Ceti has the Schur–Horn theorem in majorization form, `LinearMap.IsSymmetric.exists_orthonormalBasis_re_inner_apply_self_eq_iff` in `TauCeti/Analysis/InnerProductSpace/SchurHorn.lean`: a real vector is the diagonal of a symmetric `T` in some orthonormal basis exactly when the spectrum majorizes it. For a rank-`n` projection the spectrum is `n` ones and `M − n` zeros, and `0 ≤ λ_k ≤ 1` with sum `n` is majorized by it (the `j` largest entries sum to at most `min(j, n)`). Name that declaration in the `*Needs:*` line of 2.2 and under *From Tau Ceti*.

## C02 — The sign-like vector in the route of 2.1 is the flat vector of SNumbers SN-C20

The lower bound of 2.1 (README lines 209–212) rests on "every `n`-codimensional subspace contains a sign-like vector with at most `n` coordinates off `±1`", cited to Pinkus's Lemma 2.3 only. SNumbers proves this vector inside SN-C20 (every `(n+1)`-dimensional subspace contains a vector with all coordinates of modulus `≤ 1` and at least `n + 1` of modulus `1`; Pietsch 1974, Lemma 7.1), and SN-E05 uses it in exactly this form. The `*Needs:*` line of 2.1 lists SN-E05 but not SN-C20, so the dependency of the Kolmogorov and Gelfand lower bounds on it is invisible. Add SNumbers SN-C20 to the `*Needs:*` line of 2.1 and to *From SNumbers*.

## C03 — `#Γ₁(N) = 2N + 1` needs `N ≥ 1`

In the Checks of Layer 4 (README line 534) the bullet reads "`Γ_d(0)` is empty, `#Γ₁(N) = 2N + 1`". At `N = 0` the formula gives `1`, against the first clause of the same bullet (`#Γ₁(0) = 0`, since the product is at least `1`). Write "`#Γ₁(N) = 2N + 1` for `N ≥ 1`".

## N01 — The module docstring calls imported results "not imported here"

The last paragraph of the module docstring of `Suggested.lean` (lines 38–50) lists Tau Ceti results "cited there by module path and not imported here". Nine of them are declared in the four s-number modules the file imports by name (`kolmogorovNumber_le_singularValue`, `kolmogorovNumber_comp_comp_le`, `kolmogorovNumber_eq_iInf_sSup_infNndist` and `isSNumberSequence_kolmogorov` in `Kolmogorov.lean`; `gelfandNumber_le_singularValue` in `Gelfand.lean`; `bernsteinNumber_le_gelfandNumber` in `Bernstein.lean`; the three entropy results in `Entropy/Basic.lean`). "used by the routes of the README and not by the statements below" would be exact.

## N02 — *From Mathlib* omits four declarations the `*Needs:*` lines cite

`Real.inner_le_Lp_mul_Lq` (2.1, 2.4), `Matrix.PosSemidef` (2.2), `Fintype.card_piFinset` and `Int.card_Icc` (3.2) are named in `*Needs:*` lines and pinned by `#check` in the Lean file, but are not in the list under *From Mathlib* (README lines 670–672).

## Verified sound

Adversarial table. "n.v." means the cited text could not be read (see Not verifiable); the mathematics was then checked independently, as the row says.

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 Tikhomirov, `kolmogorovNumber_subtypeL_eq_one` | `n = k = 0`; route against supplier | `d₀` = norm of inclusion = 1; Borsuk–Ulam needs `finrank V < finrank M`: `≤ n < n + 1`; odd `P_ε` gives `P_ε x = 0` | true; Pinkus n.v. | none |
| 1.2 `bₙ ≤ dₙ` | `id : ℓ₁³ → ℓ₂³`, `n = 1`; `dim X ≤ n` | `b₁ = 1/√2` (span `e₁, e₂`; `c₁ ≤ 1/√2` on `x+y+z=0`), `d₁ = √(2/3) = 0.8165`; empty supremum `0` | true; Pinkus n.v. | none |
| 1.3 `dₙ = bₙ`, `finrank X = n + 1` | non-injective `T`; `id : ℓ₂² → ℓ∞²`, `n = 1`; dim 2, `n = 0` | both 0; `γ = 1/√2`, kernel of `(1,0)` leaves distance 1; `d₀ = ‖T‖` largest gain | true; Pinkus n.v. | none |
| 1.4 Carl | identity of `ℓ₂ᴹ`, `n = M`, `n = 1`; `n = 0`; `B < 0` | `C ≥ ½((M−1)/M)^r`; `(M−1)^r/2` unbounded; vacuous; `m = 1` forces `B ≥ ‖T‖` | true; DTU2018 line 4241, `2ᵏ` balls (line 4178) as Tau Ceti | none |
| 2.0 `matrixCLM` | `[[1,1],[0,0]] : ℓ₁² → ℓ₂²`; `diagOp` | norm 1 (column), row norm `√2`; `diagOp p q σ = matrixCLM q p (diagonal σ)` from the bodies | determines its object | none |
| 2.1 `kolmogorovNumber_diagOp` | `σ = (3,2,1)`, `ℓ₂ → ℓ₁`, `n = 1`; `q = ∞`; `r` from `hr` | tail `(4+1)^{1/2} = √5 = 2.2360680`; `1/q.toReal = 0`, `r = p`; `1/r > 0` fixes `r` | true; flat-vector argument gives `cₙ`, duality `dₙ`; Pinkus n.v. | C02 |
| 2.1 `singularValue_diagOp_top` | `m = 2`, `σ = 1`, `p = 1`, `n = 1` | `a₁ ≥ d₁ = 1`, truncation error 1 | true; SNumbers SN-E05 states `q < ∞` only | none |
| 2.2 `kolmogorovNumber_diagOp_one_two` | `σ = (3,2,1)`, `n = 1`; `(1, 0.3)`; `σ = 1`; `(1,0)` | `r=2`: `6/√13 = 1.6641006`, `r=3`: `1.2122`; line `(3,2,0)/√13` distances `1.6641, 1.6641, 1`; `0.2873479`; formula 1 vs `d₁ = 0` | true; positivity needed; Pinkus n.v. | C01 |
| 2.3 `aₙ = dₙ` out of `ℓ₁ᴹ` (prose) | route against the pin | lifting identity is for `lp (fun _ : ι ↦ 𝕜) 1`, complete `𝕜`; `lpPiLpₗᵢ : lp E p ≃ₗᵢ PiLp p E` | true; Pinkus n.v. | none |
| 2.4 transpose duality | types; `p = 1, q = ∞` | `Aᵀ : ℓ_{q'}ᴺ → ℓ_{p'}ᴹ`, dual `A : ℓ_pᴹ → ℓ_qᴺ`; SN-C13 is `dₙ(T') = cₙ(T)` for every `T` | true; Pinkus, Foucart–Rauhut n.v. | none |
| 2.5 Pinkus's lower bound | `n = 0, 1, M − 1`; `M = 10, n = 3`; real vs complex | `1`; `1/2`; `1/M`; `0.3373864 > 0.2645751`; complexified subspace gives complex `dₙ ≤` real `dₙ` | true; Pinkus n.v. | none |
| 2.6 `kolmogorovNumber_id_top_asymp` | `N = 2m`, `p = 2`, `m = 1, 10, 1000`; `N = 2, m = 1` | `1`, `0.4114787`, `0.0411479`; `d₁ = c₁(ℓ₁² → ℓ₂²) = 1/√2`; exponent `1 − 1/p' = 1/p` | true; supplier ranges cover `1 < p' ≤ 2`; Foucart–Rauhut n.v. | none |
| 3.0 multipliers, rearrangement | symbol 1; indicator of `S`; `d = 0`; Bernstein | `aₙ = 1`; 1 for `n < #S`, else 0; one frequency; `IsStrictSNumberSequence` extends `IsSNumberSequence`, so `bₙ = aₙ` | sound | none |
| 3.1 circle | `n = 0..3`; `s = 0` | sorted `1 + k²`: 1, 2, 2, 5; `(n+1)/2` = 0, 1, 1, 2; all 1 | true; Pinkus n.v. | none |
| 3.2 two-sided bounds | `d = 1..4` enumerated, `n ≥ 1`; `n = 0`; `s = 0` | upper ratio min `2.25000025`, `2.7`, `3.3932`, `4.0337`; lower ratio min `4`, `3`, `3.1748`, `3.5355` at `n = 1`; `0 < 1` | true | none |
| 3.3 sharp constant | `d = 1..4` | `n/value^{d/2}` = `1.9999999`, `3.14103`, `4.17983`, `4.89886` against `2`, `π`, `4π/3`, `π²/2` | true (no source locator claimed) | none |
| 3.4 entropy order | lower constant; real index `m`; `s = 0` | `(1+d)^{−s/2} 2^{−s/d}/2`; `d^ℝ_{m−1} ≤ a_{⌊(m−1)/2⌋} ≤ 3ˢ (m/6)^{−s/d}`, `m ≥ 3`; `1/2 ≤ eₙ ≤ 1` | true; DTU2018 line 4329 (univariate) | none |
| 4.0 `hyperbolicCross`, `mixedWeight` | `N = 0`; `d = 0`; `Γ̃` at `N = 1`; `(1,1)` | empty; one point iff `N ≥ 1`; 9 against 1; `2^{−s}` against `3^{−s/2}` | DTU2018 lines 919–931, 7345, 7383–7390 | C03 |
| 4.1 `card_hyperbolicCross` | brute force `d ≤ 3`, `0 ≤ N ≤ 12`; `d = 2`, `N = 0..6`; `d = 1` | equal in all 52 cases; 0, 9, 21, 33, 49, 61, 81; 0, 3, 5, 7 | true | C03 |
| 4.1 bound (prose), `tendsto_card_hyperbolicCross` | `d ≤ 3`, `N < 40`; `d = 2` at `10³, 10⁴, 10⁵, 2·10⁵` | ratio to bound `≤ 1`, equal at `N = 1`; `4.6726`, `4.5023`, `4.4011`, `4.3783` | true; DTU2018 line 958 (order only) | none |
| 4.2 `tendsto_singularValue_mixedMultiplier` | `d = 1`; `s = 0`; `d = 2`, `s = 1` counted | limit `2ˢ`, as 3.1; `1 → 1`; `m aₘ/log m` = `2.987`, `3.096`, `3.128`, `3.182` at `m` = 3.8·10⁵ … 5.7·10⁷ | true; DTU2018 lines 7345, 7353 | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | TopologicalCombinatorics §4.1 | yes, on main | yes | sphere of any real normed `E`, target of smaller `finrank` |
| 2.1 | SNumbers SN-E05 | yes, on main | yes | `aₙ` for `p < q < ∞`; see C02 for SN-C20 |
| 2.4 | SNumbers SN-C13 | yes, on main | yes | `dₙ(T') = cₙ(T)`, every `T` between normed spaces |
| 2.6 | CompressedSensingRecovery §6.1 | yes, on main | yes | `d^m(B₁ᴺ, ℓᵖ) = c_m(id)`, zero-based, in prose |
| 2.6 | CompressedSensingRecovery §6.5 | yes, on main | yes | lower bound, `1 ≤ p ≤ ∞`, `1 ≤ m < N` |
| 2.6 | CompressedSensingRecovery §6.6 | yes, on main | yes | upper bound, `1 ≤ p ≤ 2`, `m ≥ 1` |
| 4.1, 4.2 | SieveMethodsAndPrimePatterns §1.1 | yes, on main | yes | ordered-divisor majorant, `k ≥ 1`, real `Z ≥ 1` |
| 4.1 | ArithmeticDirichletSeriesPartII §5.1 | yes, on main | yes | `∑ d_{k+1}(n)/(X (log X)^k) → 1/k!` |
| 4.2 | QuasiMonteCarloSparseGridsAndTractability §4.1 | yes, on main | yes | minimal error equals `aₙ(S)` on a Hilbert source |
| Conventions, Scope | SNumbers SN-A08, A10, A11, A12, A14, A16, B01, B03, B11, C12–C15, D01, D06, D07, D09, D11, D12, E04, E05, E10–E14 | yes, on main | yes | named as owner or as the target a pinned declaration realises |

- Previous review, remark by remark (it had no finding): the enumeration of 3.0 now reads "For `d ≥ 1`, `sobolevWeight d s` and `mixedWeight d s` have such an `e`": repaired. The Scope bullet now reads "The prose targets of 2.3 and 3.0 are these results transported along isometric isomorphisms", which the routes of 2.3 and 3.0 confirm: repaired. Beyond now reads "a lower bound of the same order": repaired. The Check of 2.1 now reads "a direct minimization … gives `2.2360680` for both": repaired.
- Source locators checked against the text: 12 of Dũng–Temlyakov–Ullrich in the arXiv version (Theorems 6.3, 6.5, 6.10, 6.11, 10.2, 10.3; (2.15), (2.16), (4.1), (6.3), (10.1), (10.2)), with the README's map between the two numberings; 0 of about 22 for Pinkus and 0 of 3 for Foucart–Rauhut.
- Library declarations opened at the pin (Tau Ceti f98bd9c, file and line): `kolmogorovNumber` (`SNumbers/Kolmogorov.lean:56`), `kolmogorovNumber_comp_comp_le` (:187), `kolmogorovNumber_le_singularValue` (:204), `kolmogorovNumber_eq_iInf_sSup_infNndist` (:219), `isSNumberSequence_kolmogorov` (:294); `gelfandNumber` (`Gelfand.lean:81`), `gelfandNumber_le_singularValue` (:240); `bernsteinNumber` (`Bernstein.lean:85`), `bernsteinNumber_le_gelfandNumber` (:275); `entropyNumber` (`Entropy/Basic.lean:112`), `entropyNumber_le_nnnorm` (:211), `isCompactOperator_iff_tendsto_entropyNumber` (:489), `one_half_le_entropyNumber_id` (:688); `singularValue_le_two_mul_entropyNumber` (`Entropy/Hilbert.lean:53`); `singularValue_lpOne_eq_kolmogorovNumber` (`Lifting.lean:104`); `IsSNumberSequence.eq_singularValue` (`Uniqueness.lean:79`); `lp.singularValue_diagonalCLM_le`, `lp.le_singularValue_diagonalCLM`, `lp.singularValue_diagonalCLM` (`ApproximationNumber/Diagonal.lean:48, 57, 77`); `singularValue_comp_linearIsometryEquiv` (`Isometry.lean:68`); `TauCeti.coveringNumber_le_of_subset_closedBall` (`CoveringNumber.lean:284`); `TauCeti.CircleSobolev.weight` (`Sobolev/Circle/Basic.lean:99`); Mathlib `lpPiLpₗᵢ` (`Normed/Lp/LpEquiv.lean:93`). The pin has neither Carl's inequality, Tikhomirov's theorem, `bₙ ≤ dₙ`, nor s-numbers of diagonal maps with unequal exponents.
- Dependency check: `depcheck: 29 roadmaps, 123 edges, 0 problem(s)`; no UPWARD or CYCLE line. All suppliers are on main.
- Automatic checks: all passed. Elaboration: `Suggested.lean` with 18 `sorry` warnings and nothing else. One-tactic probe (`rfl`, `simp`, `norm_num`, `infer_instance`, `le_rfl`) on a copy: closed 0 of 18. Elaborated types of the 29 declarations compared with the README: no binder lost; `2 ^ d / (d − 1)!` is a real division, the subtractions of 2.2 and 2.5 are in `ℝ`, `d − 1` is guarded by `1 ≤ d`.
- Headlines of the Summary: all stated in `Suggested.lean` except the Gelfand numbers of 2.1 and the bound `3ᵈ N (1 + log N)^(d−1)`, which the README marks as prose targets and the module docstring names as corollaries of stated headlines by 2.4 and by the supplier's divisor-sum bound.
- No change outside the roadmap folder against the base; the description (pins, counts 18 + 8 + 2 + 1, suppliers on main) agrees with the head.
- Downstream use: Kühn–Sickel–Ullrich constant (4.2; Summary and Research link), 5 clauses: `L²(𝕋ᵈ)` and its Fourier basis → Mathlib `UnitAddTorus.mFourierBasis`; multiplier → 3.0 `torusMultiplier`, `boundedSymbol`; symbol `∏(1 + k_j²)^(−s/2)` → 4.0; `aₘ` → Tau Ceti `ContinuousLinearMap.singularValue`; identification with the unit ball of `Hˢ_mix` → Conventions, in prose (no Sobolev space on `𝕋ᵈ` is declared; the multiplier is the statement's carrier).
- Downstream use: Kashin–Garnaev–Gluskin order (2.6), 4 clauses: `ℓ_pᴺ`, `ℓ∞ᴺ` → Mathlib `PiLp`; identity map → 2.0 `matrixCLM`; `d_m` → Tau Ceti `kolmogorovNumber`; `2 ≤ p < ∞`, `1 ≤ m < N` → CompressedSensingRecovery §§6.5, 6.6 through 2.4. Declared in the Lean file with `[Fact (1 ≤ p)]`; no hidden hypothesis.
- Downstream use: sharp isotropic constant (3.3), 4 clauses: multiplier → 3.0; `ω_d` → Mathlib `EuclideanSpace.volume_ball`; lattice count → Mathlib `ZLattice.covolume.tendsto_card_le_div'`; `d ≥ 1` → stated.

Overlap check: read SNumbers, CompressedSensingRecovery, OperatorTheory/OperatorIdeals; nothing shared. SNumbers owns the definitions, the comparisons and `aₙ` of diagonal maps for `q < ∞` (SN-E05), and has neither `bₙ ≤ dₙ` nor the Kolmogorov numbers of diagonal maps nor Carl's inequality; CompressedSensingRecovery owns the Gelfand widths of `ℓ₁` balls, 2.6 only their dual; OperatorIdeals owns the approximation numbers and their calculus. No other roadmap, on main or open, states Tikhomirov's theorem, Carl's inequality, the hyperbolic-cross count or widths of torus multipliers.

Source independence: 12 passages compared with 1 source (Dũng–Temlyakov–Ullrich, arXiv v3), none shared beyond formulas; largest share Pinkus 1985, about 22 of 39 locators; Pinkus's text and contents page could not be read, and by the chapter numbers the README itself cites (Layer 1 ↔ Ch. II with DTU §6.1, Layer 2 ↔ Ch. VI with Foucart–Rauhut, Layer 3 ↔ two citations of Ch. IV, Layer 4 ↔ DTU) the layers do not follow a run of its chapters.

Research link: The headlines are stated in Pinkus 1985 (Tikhomirov's theorem, widths of diagonal maps), Carl 1981, Foucart–Rauhut 2013 (Kashin–Garnaev–Gluskin widths) and Kühn–Sickel–Ullrich 2015 as reported in Dũng–Temlyakov–Ullrich 2018, a survey of hyperbolic cross approximation; rests on the README's sources and the DTU text read.

## Not verifiable

- Pinkus 1985, every locator (Ch. II §7, Thms 1.5, 2.1, 3.4, Prop. 1.6, Example 1; Ch. IV Thm 4.1, Cor. 4.3; Ch. VI Prop. 1.1, Thms 2.2, 2.7, 2.13, Lemmas 2.3, 2.4, 2.8, Cor. 2.11; Ch. VII Thms 1.1, 2.1), which covers the sampled targets 1.1, 1.2, 1.3, 2.1, 2.2, 2.3, 2.5, 3.1: Springer, paywalled; the sources service resolved it to a paywalled page only.
- Foucart–Rauhut 2013, Theorems 10.14, 10.16 and Lemma 10.15 (2.4, 2.6): Birkhäuser, paywalled.
- Dũng–Temlyakov–Ullrich 2018, the book's page numbers and three-level numbering: only the arXiv version was readable; the statements were checked there.
- Carl 1981, Schütt 1984, Kühn–Sickel–Ullrich 2015: the README cites them through DTU and says they were not read; not opened.
- Sampled targets 2.0 and 3.3 carry no source locator (a definition on a Mathlib carrier, and an adaptation the README says has no printed locator); they were checked by computation only.

## Source issues

- **Misprint** in DTU2018 at §10.2, the sentence before (10.2.1) (arXiv v3: before (10.1), p. 150): the source says "Theorem (10.1)" for the theorem it contrasts with; it should be the theorem number of that section, without parentheses; affects nothing.

## For the human reviewers

- **Not tested.** Pinkus 1985 has the largest share of the locators (about 22 of 39) and its text and contents page could not be read; wording and arrangement were not compared with it, nor with Foucart–Rauhut 2013.
- **Licence.** `TauCetiRoadmap/WidthsOfFunctionClasses/Suggested.lean` lines 80–98 copy the definition `diagOp` verbatim from `TauCetiRoadmap/SNumbers/Suggested.lean`; the section comment credits Mario Ullrich and Apache 2.0. Whether that notice suffices is yours to decide.
