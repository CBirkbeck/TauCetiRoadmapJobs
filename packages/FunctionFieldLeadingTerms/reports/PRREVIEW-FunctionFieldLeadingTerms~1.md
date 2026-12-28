# Review of FunctionFieldLeadingTerms (pull request #9842 at 6edec2e)
**Verdict:** needs changes

Scope: POSSIBLY OUT OF SCOPE — the test of published mathematics fails for the headline 5.24, the étale twisted length test on every smooth affine curve over a finite field: no refereed source states it, and the OpenAI development, which decision 1 covers, carries the test only for Selmer frames over 𝕋_p. Decision 1 meets the tests for the other headlines and central notions (OAI26lib, read at commit 25d68c0); 4.23 rests on Deligne, Publ. Math. IHÉS 43 (1974), read on Numdam. Field: arithmetic geometry. No source author matches the pull request's.

**Summary.** Possibly out of scope: the headline 5.24 is stated in no refereed source and is not carried by the OpenAI development that decision 1 covers. Changes are needed for one finding: the Check "An isomorphism" of 3.22 says `R = 1`, while `R` is a fraction that, by the roadmap's own convention in 1.1, is only cross-equal to `1`. Every other statement, Check and worked example I recomputed holds, both theorems of `Suggested.lean` are true as typed, and the sampled locators support the statements. There are two small corrections and one format note; the scope flag and a licence question on three Lean declarations are for the human reviewers.

## R01 (P2) — The Check "An isomorphism" of 3.22 says that `R` equals `1`, but `R` is a fraction that is only cross-equal to `1`.

Checks are the unit tests of the roadmap, and this one would fail on its first instance. In 3.22, `R` is the image of the fraction `Det(F₁)·Det(F₂)⁻¹`, that is the pair `(det(1 − XF₁), det(1 − XF₂))`. With `F₁ = F₂ = F` it is `(det(1 − XF), det(1 − XF))`, which equals `1 = (1, 1)` only when `det(1 − XF) = 1`. For `F = (1)` it is `(1 − X, 1 − X)`, and the fourth Check of 1.1 says of exactly this pair that it is cross-equal to `1` and not equal to it. (`Fraction` in `Suggested.lean` is a structure, so equality there is equality of both polynomials.)

The Check at line 1023 would read: "both cohomology groups vanish and `R` is cross-equal to `1`, so `v_ℓ(R(z)) = 0` wherever its denominator does not vanish".

## C01 — The four citations of EtaleCohomologyFoundations §F.9 name an id that two open pull requests add, with different subjects.

The route of 2.7 (line 632), the route of 2.25(d) (line 769), Scope and ownership (line 1700) and the supplier contract (line 1842) cite §F.9 as compact support on a curve as a fibre over the henselian local fields. That is the section the pull request adding AbelianDualityOnTori adds to EtaleCohomologyFoundations. The pull request adding TwistedBundlesAndHermitianPencilsPartIV adds a different §F.9 to the same README (gerbes neutralised along a closed subscheme). The second to merge renumbers its addition and its citations. If AbelianDualityOnTori's is second, these four citations should follow its new id; each carries the section's title in the meantime.

## C02 — The consumer entry for TransferToTheTorus states as fact a use that TransferToTheTorus's only text plans otherwise.

Line 1625 says that TransferToTheTorus states its leading-term statement in terms of the fractions and leads of 1.1(a) and 1.3(a), the trace sums and L-fractions of 1.26 and the families of 1.27. TransferToTheTorus has no roadmap on main, in a pull request or in the merge order. Its filed target (board issue 45400, §1) plans to state families, fractions with their ghost components and leads, and L-fractions itself. The entry would be accurate as: "TransferToTheTorus is to state its leading-term statement of a family in terms of …, citing these sections rather than stating them again".

## N01 — The module docstring of `Suggested.lean` cites README 5.20(b) for "the class of cells gives the class of the twisted length test". 5.20(b) also assumes the tame class and the Frobenius-polynomial hypothesis; the cells-alone form is 5.20(c).

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1(b) ghost components, sign against Tau Ceti | `(1, 1 − aX)`; `(1 + X, 1)` at `n = 1`; `signedLogDerivCoeff` at the pin | `gh_n = a^n`; `gh_n = (−1)^(n−1)`, `2s₂ = 1 − 1 = 0`; `signedLogDerivCoeff 1 = −coeff₁(S′/S) = −a²` | holds; `gh_(n+1) = (−1)^n·signedLogDerivCoeff n` | none |
| 1.1(c), (d) | `(1 − X^p, 1)` over `𝔽_p`; Mathlib `HasUniqueDiv` | `X·S′ = −pX^p = 0`, all `gh_n = 0`, not cross-equal to `1`; `HasUniqueDiv` is injectivity of `n•` for `n ≠ 0` | characteristic zero needed | none |
| 1.2 | swap `[[0,1],[1,0]]`; `[[0,1],[0,0]]` | `1 − X²`, `gh₁ = 0`, `gh₂ = −2 = −tr(I)`; `det(1 − XA) = 1` | holds | none |
| 1.3(a), (b); `valuation_eval_probe` | `((1−X)², 1−2X)`; `(1−3X, 1)` at 2; `(1−4X, 1)` at 3; `(1, 1−X)` | lead `(2, −1)`, `v = 2m`; `v = 3` at `m = 1`, `1` after; `v = 1`; lead `(−1, 1)` | holds; Lean statement is library's `IsLead.padic` | none |
| 1.4 | `ℚ ⊂ ℚ₁₁`, `X² − X − 1`; `𝔽_p ⊂ 𝔽_p(t)`, `(1 − tX^p, 1)` | `4² ≡ 5 mod 11`; `gh_n = −(α^n + β^n)`, cross-equal to `(1 − X − X², 1)`; all `gh_n = 0`, no `M` | holds; char 0 needed | none |
| 1.26 | `E` over `Spec 𝔽_p`; `U = Spec 𝔽_(p²)`; zero group | `(1, 1 − (a/p)X + X²/p)`: `gh_n = α^(−n) + β^(−n)`; morphisms from `Spec 𝔽_p`: 0, from `Spec 𝔽_(p²)`: 2; trace 0 | holds | none |
| 1.27 | zero family; `E × 𝕋_p` with Néron model `E × ℙ¹` | `P = 0 ∈ Pic(U)`; `a_η` unique by the fibre-product property of `A = N ×_X U` | holds | none |
| 1.5 | `E × 𝕋_p`; `p = 2`, `y² + xy = x³ + x² + 1` | `gh_n = (p^n − 1)(α^n + β^n)/p^n`; values `#E/p`, `#E` at 1, lead `(0, 1/p)`; points `(0,1), ∞`, `Δ = a₆ = 1`, `gh₁ = 1/2` | `a > 0` | none |
| 2.7(d) trace, 2.7(g) chart | constant `ℤ/ℓ^k`; char 3, `ℤ/2`, disks `T ↦ X²` | `#Fix(p, r) = p^r − 1 = −1 + p^r`; pocket `H¹_c` order 4, cochain fibre `H¹` order 2 | sign and chart condition pinned | none |
| 2.8 | `p = 2`, `r = 1, 2` | fixed iff `t^(p^r) = t`, `t ≠ 0`: `{1}`; `𝔽₄^×`, 3 points on each side | holds | none |
| 2.25(b), (c) | `Z = {1}`; `p = 2`, `Z = {1, T²+T+1}`; `ℓ = p`; `M[ℓ] = ℓ^(k−1)M` | `C₁ ≅ coker(A → A²) ≅ A`, `d = 0`; `χ = −3`, `tr φ = 2`, `tr φ² = 12`, `2^r − 1 = 1, 3`; `H¹(𝔸¹, ℤ/p)` infinite | holds | none |
| 3.9 | constant `ℤ/ℓ` tower; `diag(1,1)`, `diag(1, 1+ℓ^r)` | transition to `H₁` has kernel `0 ≠ H_n`; traces `2`, `2 + ℓ^r`, equal mod `ℓ^r` | criterion fails where it should | none |
| 3.10, 3.11 | `(ℓ)`; `(ℓ⁵)`, `n = 2`; square `A = (ℓ)`, `B = (1)`, `u = ℓ`, `v = id`; `x ↦ x^p` on `𝔽_p⟦t⟧/t^n` | length 1; `2 ≠ 5`; `1 − 0 = 1 − 0`; image contains `1`, not `t` | holds | none |
| 3.22, `ellLength_twoTerm` | `κ = ∅`, `F₁ = (1)`; `ι = κ = {∗}`, `d = 0`; `d = id`, `F₁ = F₂ = (1)` | `m = m`; `min(v(1−zf₁), m²) − min(v(1−zf₂), m²)` equals the valuation difference for large `m`; `R = (1 − X, 1 − X)` | identity true, `m₀` independent of `d`; the Check's `R = 1` false | R01 |
| 4.12 | zero scheme; `E × 𝕋_p`, `ℓ ≠ p` | rank 0; stalks `(ℤ/ℓ^n)²`, rank `2 = 2·dim E` | holds | none |
| 4.13 | `p = 2`, `a = 1`, `ℓ = 3` | `t = a/p = 1/2 ≡ 2 mod 3`; library `Ready.trace_fiber` has the same hypotheses | geometric convention | none |
| 4.14 | `E × 𝕋_p`, `r = 1` | both sides `(p − 1)a/p`; `gh_r(ratio) = −tr(Φ₁^r) + tr(Φ₂^r)` | holds | none |
| 4.15(a), 1.5(a) | `E × 𝕋_p` | `H¹_c` eigenvalues `α⁻¹, β⁻¹`; `H²_c`: `p/α = β`, `p/β = α`; ratio `(1 − (a/p)T + T²/p)/(1 − aT + pT²)` | agrees with 1.5 | none |
| 4.23 | `Spec k`; `𝔸¹`; empty `X`; `T = p^(1−s)` | `(1 − (a/q)T + T²/q)⁻¹`, sign `(−1)^(0+1)`; `gh_n = α^n + β^n`, `H²_c = V_ℓE(−1)`; `L = 1`; `det(1 − T^dσ_x) = (1 − αq_x^(−s))(1 − βq_x^(−s))` | holds | none |
| 5.16 | `ar = 0`, `geo = ℤ` in degree 0 or 1 | `H¹ = ℤ/ℓ^(m²)`, twist `−ℓ^m`, kernel length `m`; in degree 1 the value is `−m` | holds | none |
| 5.17, 5.18 | `ar = geo = ℤ`, `Φ = res = id`; `U = 0`, `L_v = D_v = ℤ` | `H²(W ⫽ n) = ℤ/n`, `H²(ar ⫽ n) = 0`; `H¹(C) = ℤ²`, `tot` acyclic | goodness fails, `i ≥ 2` needed | none |
| 5.19 | `Y = ℚ_ℓ/ℤ_ℓ`; `Y = ℤ/ℓ^(2n)` | quasi-isomorphism; `H¹` of the fibre `ℤ/ℓ^n` | `ℓ^n` onto needed | none |
| 5.20 | zero scheme; `(1 − X, 1)` | value 0; lead `(1, 1)`, `v_ℓ(−ℓ^m) = m` | holds | none |
| 5.24 | `𝔽₃`, `y² = x³ − x`, `ℓ = 2`; `U = ℙ¹` | 4 points, `a = 0`; `3 + z² = 4(1 + 2^(m−1) + 2^(2m−2))`, `1 + 3z² = 4·odd`, value 0; `H⁰_c ≠ 0` | holds; affineness needed | none |
| Conventions, `len_ℓ` | `A₃ → S₃ → C₂` | `0, 1, 1` at 2; `1, 1, 0` at 3 | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | RepresentationTheory/SchurWeyl §7.8 | main | yes | integral recurrence for `charpolyRev` |
| 1.4 | PadicDifferentialEquationsAndRigidCohomology §RD.6.24 | main | yes | fields `k ⊆ L`, `Q(0) = 1` |
| 1.26, 1.5, 4.15, 4.23 | NeronModelsAndHeightsPartII §1.1 | open head | yes | fitted polynomial; trace `a/q`; (b)(iv) `σ(x)^q = x` |
| 4.13, 4.14, 4.23, 5.20 | NeronModelsAndHeightsPartII §1.6 | open head | yes | the hypothesis holds |
| 1.26, 1.27, 1.5, 4.23 | AbelianDualityAndLifting §1.1 | open head | yes | (a3); (b) dual pairs |
| 4.13 | AbelianDualityAndLifting §2.3 | open head | yes | (étale multiplication) |
| 1.26, 1.27 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 | open head | yes | (c) windows, finite points |
| 4.12, 4.13 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | open head | yes | `A_s`, (a)–(c) |
| 1.27, 1.5, 2.25 | NeronModelsAndHeights §1.1 | open head | yes | (b) line, torus, window |
| 1.27 | NeronModelsAndHeights §2.2 | open head | yes | (a) Néron models |
| 2.7, 2.8, 2.25 | CrystalsAndSyntomicWindows §1.1 | open head | yes | (a) `k_p`, `φ = a⁻¹`, `L_p^g` |
| 2.7, 2.25, 4.12, 5.16, 5.17, 5.18, 5.19, 5.20 | CrystalsAndSyntomicWindowsPartVI §1.1 | open head | yes | (a)–(i) as used; 5.17 (a), (c); 5.18 (c)–(i); 5.19 (e), (h), (i) |
| 2.6, 3.9 | AbelianDualityOnTori §1.2 | open head | yes | (a) lisse |
| 2.7, 4.12 | AbelianDualityOnTori §1.1 | open head | yes | torus, pockets |
| 2.7, 2.25, 4.12, 4.13, 5.20 | AbelianDualityOnTori §1.3 | open head | yes | (a)–(e) |
| 2.7, 2.25 | AbelianDualityOnTori §1.13 | open head | yes | comparison over `𝔽_p` |
| 4.12, 4.13, 5.19 | AbelianDualityOnTori §2.7 | open head | yes | (b) |
| 2.7 | InverseGaloisAndArithmeticFundamentalGroups §IG.0.T2 | main | yes | hypotheses as restated |
| 3.9 | InverseGaloisAndArithmeticFundamentalGroups §IG.0.3 | main | yes | remark only |
| 2.7, 2.25, 5.24 | EtaleCohomologyFoundations §§0.7, F.2.5, F.3.0, F.3 | main | yes | |
| 2.25 | EtaleCohomologyFoundations §F.6 | main | yes | smooth purity |
| 2.25 | EtaleCohomologyFoundations Layer EC.5 (§F.9) | layer on main; §F.9 at AbelianDualityOnTori's head | yes | C01 |
| 2.8, 4.23 | EtaleCohomologyFoundations §F.10.1 | main | yes | |
| 2.25, 5.24 | EtaleCohomologyFoundations §F.10.2 | main | yes | |
| 3.9, 4.15, 4.23, 5.24 | EtaleCohomologyFoundations §§F.4.1, F.4.2, F.4.4, F.4.5, F.10.2b | main | yes | |
| 5.24 | EtaleCohomologyFoundations §F.10.3 | main | yes | bounded finite-projective lift |
| 2.7, 5.24 | EtaleDualityAndPerverseSheaves §0.6 | main | yes | (b) affine `H⁰_c = 0` |
| 2.7, 2.25 | DefectOfValuedFields §4.1 | main | yes | Krasner; closed in completion |
| 2.7, 2.25 | SchemeAndStackFoundations §§2.11, 2.15 | main | yes | |
| 4.15 | FunctionFieldArithmetic §§5.1, 5.7 | main | yes | remark |
| 4.15, 4.23 | DeligneWeightsAndPurity §1.10 | main | yes | coefficient form in one sentence |
| 4.15 | DeligneWeightsAndPurity §5.2 | main | yes | lattices over a finite coefficient field |
| 4.23, 5.24 | DeligneWeightsAndPurity §§0.8, 0.10 | main | yes | |
| 4.12, 4.15, 4.23, 5.24 | AbelianSchemesAndArithmeticModuli §§A0.1, A3.2, A4.1, A6.11 | main | yes | |
| 4.23 | WeightsInEtaleCohomology §2.1 | main | yes | geometric Frobenius is `π_A⁻¹` |

- Source locators checked: the seeded sample (1.1, 1.4, 1.26, 1.27, 1.5, 2.7, 3.9, 4.12, 4.13, 4.14, 5.16, 5.18, 5.19, 5.20, 5.24) against 24 files of OAI26lib at commit 25d68c0 (every named declaration found with the stated hypotheses); also 1.3(b), 3.22, the Assembly closed terms, OAI26TCD Theorem 1.2 (p. 2), Definition 13.5 (p. 64), Lemma 13.12 (p. 70), and Deligne (1.14.1)–(1.14.3) (p. 279). The README flags no locator as unverified.
- Library declarations: 50 Mathlib and Tau Ceti names `#check`ed at the pins, all resolving. Read at the pin: `PowerSeries.signedLogDerivCoeff`, `xLogDeriv` and `eq_of_X_mul_derivative_eq_mul` (Derivative.lean); `mk_trace_pow_succ_mul_charpolyRev` (Zeta.lean); `fromSpecEquivOfRangeEq` (FixedField.lean); Mathlib `HasUniqueDiv` (Algebra/Group/Monoid.lean); `Scheme.EllAdicCohomology` (constant coefficients only).
- Cross-roadmap citations resolved: 35 rows above, in 18 roadmaps; 11 on main, 7 at the heads of their open pull requests.
- Automatic checks: all passed at this head. My runs: dependency check `depcheck: 164 roadmaps, 1106 edges, 0 problem(s)`; section check `sections: 0 finding(s) against ece7efb6978e`. `lake env lean` on `Suggested.lean` gives two `sorry` warnings only. `simp`, `rfl` and `aesop` close neither theorem. `#check @` of the six declarations matches the README's generality; no binder is lost. Nothing changes outside the folder.
- Filed text: 26 sections compared (the scope, statuses, owned-elsewhere and notation paragraphs, §§1–21 and the end goal of board issue 45410); departures: none. TransferToTheTorus §1(a)–(c) has no text and no place in the merge order, so the vocabulary is stated here (1.1(a), 1.3(a), 1.26, 1.27). The route of §7(e) through 2.25 carries the row `corrected: F04`.
- Overlap check: read AbelianDualityOnTori, CrystalsAndSyntomicWindowsPartVI, AbelianDualityOnToriPartII, NeronModelsAndHeightsPartII, CrystalsAndSyntomicWindowsPartV (open) and EtaleCohomologyFoundations (main). Shared: the bounds and bridge classes, owned here (2.7(f), (g)), as AbelianDualityOnTori's scope says; trace sums, owned here (1.26), while CrystalsAndSyntomicWindowsPartV writes out one sum and owns no notion. No other declaration of any open roadmap carries these objects.

Downstream use: the class of the twisted length test (5.20(a); filed headline, applied by Parts III and IV), 8 clauses: primes `ℓ ≠ p` → Mathlib; abelian scheme over `𝕋_p` → Conventions, AbelianDualityAndLifting §1.1 (a3), NeronModelsAndHeights §1.1; condition `D` → CrystalsAndSyntomicWindowsPartVI §1.1(g); `ℓ` bijective on `D_v^g` → same, `geo_v`; `D`'s frame → §1.1(h) there; tame and passes → 5.16; `L` with `IsL` → 1.1(a), 1.26; value `padicValRat_ℓ(L(1 + ℓ^m))` → 1.1(a), Mathlib `padicValRat`.

Downstream use: the class of rationality on the torus (1.5(a)), 4 clauses: prime `p` → Mathlib; family over the window of the line → 1.27(a), NeronModelsAndHeights §1.1(b), DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1(c); `A_f` → 1.27(a), (b); `IsL` → 1.26, NeronModelsAndHeightsPartII §1.1(a).

Downstream use: the étale test 5.24(b), (c), 7 clauses: smooth affine curve over finite `k` → Mathlib; abelian scheme → AbelianSchemesAndArithmeticModuli §A0.1 (Tau Ceti `TauCeti.AlgebraicGeometry.AbelianScheme`); `A[ℓ^n]` → §A3.2 there; `Hⁱ_c(U_k̄, ·)` with geometric Frobenius → EtaleCohomologyFoundations §§F.2.5, F.10.2; `len_ℓ` → Conventions; `L(U, A)` → 4.23(c); lead → 1.3(a). Not statable at the pins, as the docstring says: no compact support with Frobenius there.

Source independence: 14 passages compared with 3 sources (docstrings of OAI26lib's Defs, Ghost, Special, CellTrace, Moment and Twist; OAI26TCD Theorem 1.2, Definition 13.5, Lemma 13.12; Deligne (1.14.1)–(1.14.3)), none shared beyond what the mathematics forces (longest run seven words, a list of properties of `N(t)`, OAI26TCD line 3476); largest share OAI26lib, 25 of 28 locator groups; contents compared with OAI26lib's folder structure (a formal library has no table of contents): independent, each layer drawing on several folders and the layer order forced by the *Needs:* lines.

Research link: the headline targets are steps of the route from finiteness of one primary part of Ш to the Birch–Swinnerton-Dyer formula over global function fields, which OAI26TCD §1.2 (p. 2) attributes to Kato and Trihan and states as its Theorem 1.2; 4.23 is Grothendieck's cohomological L-function formula, Deligne 1974, (1.14.3). Rests on both texts, read at those locators.

## Not verifiable

- OAI26lib files outside the seeded sample (ZTrace, Obs, Det, Lead, FixEquiv, Square, CellTheory, BuildSkeleton, FrameOps, FrobeniusPolynomials, MixedTate/AV/Division, DeterminantDerivative) were not opened; their locators are unchecked.
- The venue of Kato and Trihan, known here only as OAI26TCD p. 2 cites it, was not opened.

## Source issues

- none

## For the human reviewers

- **Scope.** Headline 5.24 (README lines 26–30, section 5.24) is the roadmap's own étale form of the library's `TwistTheory` class. It is derived from 4.23 (Deligne 1974) and 3.22. No refereed source and no OpenAI file states it.
- **Licence.** `Fraction.eval` and `Fraction.IsLead` (`Suggested.lean` lines 72–82) agree in name, binders and body with `PolyFrac.eval` and `PolyFrac.IsLead` of github.com/openai/math (`LFunctions/Defs.lean`). `valuation_eval_probe` has the statement and binders of `IsLead.padic` (`LFunctions/Padic.lean`). The manifest records Apache-2.0.
