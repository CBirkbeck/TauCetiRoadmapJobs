# Review of PolynomialRemainderSequencesAndResultants (pull request #4757 at d88fb81)

**Verdict:** accepted

**Summary.** Accepted: every statement of the seven layers, including the forms added since the last review (the gcd with the derivative over every field, Yun's algorithm for multiplicities below the characteristic, Lang's form of Davenport's inequality), was recomputed at degenerate and small cases and none failed; rank, signature, resultant and discriminant formulas were recomputed exactly against Mathlib's Sylvester matrix. The six remarks of the previous review are all repaired. There is one small correction (the perfect-field squarefree part is both a case of a prose target here and said to be owned elsewhere) and two format notes, none blocking. None of the ten cited texts could be read through a legal route, so no locator was checked against its text; that and four further points are left to the human reviewers.

## C01 — The perfect-field squarefree part is a case of the every-field statement of 4.2, yet 4.2 says it is owned elsewhere and is not a target here

An implementer cannot tell whether the perfect-field case is to be proved here. The first prose form of 4.2 (lines 459–463) is over every field: `f / gcd(f, f′)` is `lc(f)` times the product of the monic irreducible factors `P` with `e P′ ≠ 0`. Over a perfect field `P′ ≠ 0` always, so this is word for word the squarefree part of FactorizationOfPolynomials 1.0 (at its open head: "`v` is `lc(f)` times the product of the monic irreducible factors `g` of `f` with `p ∤ e_g`"), and the route given here (`f = Pᵉ h`) proves it. Lines 470–473 and the bullet of "Scope and ownership" at lines 958–963 nevertheless say that statement "is owned there and is not a separate target here", and that roadmap in turn says it owns "what 4.2 excludes", which was true of the previous head only.

The smallest change: say in both places that the every-field form is the target here and that FactorizationOfPolynomials 1.0 is its perfect-field case, which that roadmap names and from which it builds the `p`-th power part and the reduction through `p`-th roots (those two stay there). This roadmap is the earlier of the two, so the citation runs from that roadmap to 4.2.

## N01 — Three `*Needs:*` lines omit inputs of their own prose corollaries or route

5.1 uses Mathlib `Polynomial.flt` in its corollary; 6.2 uses Tau Ceti `Polynomial.cauchyIndex_derivative_mul_univ`, `Polynomial.cauchyIndex_derivative` and `Polynomial.tarskiQuery` in its corollaries; 7.1 uses `Polynomial.exists_mul_add_mul_eq_C_resultant` and `MvPolynomial.finSuccEquiv` in its corollaries, and its route's values `Res_{m,n}(f̄, 0) = 0` for `m ≥ 1` and `lc(f̄)ⁿ` for `m = 0` are Mathlib's `Polynomial.resultant_zero_right`, which the README names nowhere. Would list them, marked "for the corollaries only" as 6.1 already does.

## N02 — In 7.2 the letters of Swan's resultant `bⁿ ∏ⱼ f(βⱼ)` are not introduced and `b` collides with the constant of `Xˢ − b`

Lines 832–833 and 880: `b` and `n` there are (presumably) the leading coefficient of `g` and the degree of `f`, while in the same sentence `b` is the constant term of the second binomial. Would write "the product of `f(βⱼ)` over the roots `βⱼ` of `g`, for monic `f, g`", which is all the comparison uses.

## Verified sound

Previous review (head 534751d), remark by remark: C01 (general form of 4.2–4.3) repaired, lines 457–468 and 523–527 with Checks at 500–506 and 551–555; C02 (Lang's form) repaired, lines 603–606 and 619–626; C03 (three admitted statements that ask nothing) repaired, now proved and listed as API at lines 194–196, 304–306, 425–427; N01 repaired, lines 655–658; N02 repaired, lines 832 and 839; N03 repaired, lines 328–333.

| Statement | Instances tried | Values on each side | Result | Change |
|---|---|---|---|---|
| 1.1 recurrence, adding a node, Newton's form | nodes `(1,3,4)`, values `(2,0,5)`, `i = 1`; `n = 0`; nodes `(0,1,0)`, values `(1,2,5)` | `c(1,2) = (5+1)/3 = 2`; `2X²−9X+9 − 2(X−1)(X−3) = 3−X`; control: interpolant `2X²`, left `2`, right `(−3−1)/0 = 0` | holds; controls fail as stated | none |
| 2.1 identity, degree, uniqueness | `X³+1` by `tX+1`, by `2X²+1`; `g = 0`; `ℤ/4`, `g = 2X`; constant `g` | `q = t²X²−tX+1`, `r = t³−1`; `4f = 2X·g + 4−2X`; `g = 0`: `r = 0`, `q = f` iff `f` constant; `2X = 1·2X = 3·2X` | holds over rings with zero divisors | none |
| 2.2 base change | `t ↦ 2`; `X²` by `tX+1`, `t ↦ 0`; constant `g ↦ 0` | `8(X³+1) = (4X²−2X+1)(2X+1) + 7`; control: `prem = 1 ↦ 1`, `prem(X², 1) = 0`; `lc(0) = 0 = φ(c)` | holds under both degree hypotheses | none |
| 3.1 four invariants, all indices | `X³−1, X²−1`, junk `i = 3, 4`; `g = 0`; `i = 0, 1` | `r₄ = X−1`, `s₄ = 1`, `t₄ = −X`; `s₃t₄ − t₃s₄ = −1`; `gcd(r₃,t₃) = gcd(f,t₃) = X²+X+1` | holds at junk indices | none |
| 3.2 length, cofactor degrees, quotient sum, `xgcdAux` | `X²,X+1`; `X⁴,X²+1`; `X²,X⁵+1`; `X,X³`; `f = g = X`; `f = 0`; `ℓ = 0, 1` | sum `4 = 2−0+2 = 2+1+1`; `t₃ = X⁴`; `s₃ = −X³`, `3 = 5−2`; control `t₂ = 0`, sum `4 ≠ 2`; `xgcdAux = (X,1,0)` | holds; `deg g ≤ deg f` needed for `t` and the sum only | none |
| 3.3 `sturmSeq`, pseudo-remainder sequence | `X³, X²+1`; `g = 0`; `ℤ`: `X³+1, 2X²+1`; index `ℓ+2` | `[X³, X²+1, X, −1]`, signs `+,+,−,−`; `[f]`; `p₂ = 4−2X = 4r₂`, `p₃ = 36 = 4·9`; `p₄ = 0 ≠ r₄ = X−1` | holds for `i ≤ ℓ`, `i ≤ ℓ+1` | none |
| 4.1 factors, existence, uniqueness, radical | `3(X−1)³(X+2)²(X²+1)`; `f = 5`; `f = 0`; `m = 0`; `c = 0` | `(X²+1, X+2, X−1, 1)`; `f = 0`: all `gᵢ = 1`, radical `1`, empty product `1`; `c = 0`: `h₁ = X ≠ 1` | holds | none |
| 4.2 Lean-named gcd and quotient | `f = 0`; `f = 5`; `GF(11)`: `2X³(X+1)²(X+5)` | `0/0 = 0 = C 0·∏`; `gcd(5,0) = 1`; `X²(X+1)`, quotient `2X(X+1)(X+5)` | holds; `f ≠ 0` needed for the gcd only | none |
| 4.2 every field and separable factors (prose) | `GF(3)`: `X(X+1)³`, `X⁵−X`, `X²(X+1)⁵`; `GF(3)(t)`: `X(X³−t)` | `(X+1)³`; `f′ = 2(X⁴+1)`, gcd `1`; `f′ = X(X+1)⁴(X+2)`, gcd `X(X+1)⁴ = g₂g₅⁴`; `f′ = X³−t`, gcd `X³−t ≠ 1` | holds; `Pᵉ ∣ f′` iff `eP′ = 0` | C01 |
| 4.3 Yun's invariants and correctness | `X⁴`/`ℚ`; `f = 0`; constant; `GF(3)`: `X(X+1)³`, `X⁵−X`, `X²(X+1)⁵` | `v₁ = X`, `w₁ = 4`; all `0`; `v₁ = c`, `w₁−v₁′ = 0`; `h = (X,1,1,1)`; `h₁ = X⁵−X`; `w₂−v₂′ = −3X−3 = 0`, `h₂ = X(X+1)` | holds; multiplicity `5 > 3` breaks it as stated | none |
| 5.1 Mason–Stothers with `n₀` | `X², 2X+1, −(X+1)²`; `GF(5)`: `X³,1,−(X³+1)`; `X⁴, X+1`; `X⁵,1,−(X+1)⁵`; `a = 0`; `c = 0` | `3 = 3`; `4 = 4`; `5 ≤ 6` (disc `229`); control `6 > 2`; a zero entry forces three constants | holds; nonvanishing follows from the hypotheses | N01 |
| 5.2 Davenport, coprime form | `X²+2, X³+3X`; `1, X`; `GF(5)`: `X⁵, X⁵+1`; `GF(3)`, `GF(2)`; `GF(31)`; `f = g = 1` | `3X²+8`, `4 = 4`; `2 ≤ 4`; `(X³−X²−2X−1)⁵`, `7 ≤ 30`; `−1`, `1`: degree `0`; `X³(X+1)²`, `14 > 10` | holds for coprime, not both constant, `2, 3 ≠ 0` | none |
| 5.2 Lang's form (prose) | `X², X³+X`; `2X², X³`; `f = 0`; `g = 0`; one constant | `−X²(2X²+1)`, `4 ≤ 8`; terms `8, −1, −7`, `4 ≤ 12`; `2 ≤ 4 deg g`; `deg f+2 ≤ 6 deg f`; sum of the two bounds gives `deg f + 2 ≤ 2 deg h` | holds in characteristic `0` | none |
| 6.1 rank and Euclidean step | 400 random pairs over `ℚ` (common factors, equal degrees, constant `g`, `g = 0`); size `> deg f`; `deg g > deg f` | rank `= deg f − deg gcd` and step `= (n−m) + rank` in all; controls rank `1 ≠ 2`, `0 ≠ 1` | holds | none |
| 6.1 determinant at formal degrees (prose) | 200 random pairs, `n ≤ 5`, top coefficients zeroed at random | `det = (−1)^{n(n−1)/2} Res_{n,n}` with Mathlib's Sylvester matrix in all | holds | none |
| 6.2 signature step and Cauchy index | same 400 pairs, index summed from the definition of `cauchyJump` at rational roots; `X³−X, X²`; `X²−1, X²`; `f′, f` reversed | step equal in all; signature `=` index in all; `diag(0,1,1)`: `2`; rows `(0,1),(1,0)`: `0`; `2`, `0`, reversed `−2` | holds; `cauchyIndex f g` is the index of `g/f` at the pin | N01 |
| 7.1 specialization criterion | all tested `f, g` with coefficients in `{−1,0,1}`, formal degrees `≤ 3` not both `0` (random draws); `(0,0)`; `deg f > m` | vanishing `⇔` (both top coefficients `0` or nontrivial gcd) in all; `Res_{2,2}(X, X+1) = 0`; `Res_{0,0} = 1`; `Res_{1,1}(X²+X+1, X+1) = 0` | holds, `m = 0` or `n = 0` and zero polynomials included | N01 |
| 7.2 binomial resultant | all `0 ≤ r, s ≤ 6`, eight pairs `(a, b)` incl. zeros | Sylvester determinant `= (−1)^{(r+1)s}(a^{s/d} − b^{r/d})^d` in all 392; `r = 0, s = 3`: `(1−a)³` | holds | N02 |
| 7.2 Swan's formula | all `0 < k < n ≤ 9`, seven pairs `(a, b)`; `k = n = 3` | `discr` from Mathlib's `sylvesterDeriv` equals the formula in all 252; control `−216b² ≠ −108b²` | holds | none |

Downstream use: vanishing of the specialized resultant (consumed by the open roadmap GroebnerEliminationAndBezout 2.1, and README "Downstream consumers"), 5 clauses: resultant at formal degrees → Mathlib `Polynomial.resultant`; `deg f ≤ m`, `deg g ≤ n`, not both `0` → hypotheses of 7.1; `φ : A →+* K`, `K` algebraically closed → Mathlib `IsAlgClosed`; coefficients at `m`, `n` → `coeff`; common root → `eval` of `map φ`. Stated in Lean; elaborates.

Downstream use: signature of the Bézout matrix as a Cauchy index (README "Downstream consumers"; RealRootCountingAndIsolation names it as a second proof), 5 clauses: Bézout matrix at size `deg f` → HypergeometricMotives §3.8, copied definition (identical on main); signature → Mathlib `sigPos`, `sigNeg`, `Matrix.toQuadraticForm'`; real closed field → Mathlib `IsRealClosed`; `deg g ≤ deg f` → hypothesis of 6.2; index of `g/f` → Tau Ceti `Polynomial.cauchyIndex`. Stated in Lean; elaborates.

Downstream use: squarefree decomposition with Yun's factors (FactorizationOfPolynomials names 4.1–4.3 as supplied), 4 clauses: `gᵢ` → 4.1 `squarefreeFactor` on Mathlib `normalizedFactors`; `f = lc(f) ∏ gᵢⁱ` and uniqueness → 4.1; characteristic hypothesis → `ringChar`; `hᵢ = gᵢ` → 4.3. Stated in Lean; elaborates.

- Source locators checked against the text: 0 of about 57; no cited text was readable (see below).
- Library declarations opened at the pins (Mathlib `1b1ccf4`, Tau Ceti `2fd255d`): `Polynomial.sturmSeq`, `sturmSeq_cons`, `neg_mod` (`Algebra/Polynomial/Sturm/Sequence.lean`, `FieldDivision.lean`); `sylvester`, `resultant`, `discr`, `sylvesterDeriv`, `resultant_map_map`, `resultant_comm`, `resultant_add_mul_right`, `resultant_add_right_deg`, `resultant_eq_zero_of_lt_lt`, `resultant_eq_zero_iff`, `resultant_zero_right`, `exists_mul_add_mul_eq_C_resultant` (`RingTheory/Polynomial/Resultant/Basic.lean`); `Lagrange.interpolate_eq_add_interpolate_erase`, `coeff_eq_sum`, `eq_interpolate_of_eval_eq`, `degree_interpolate_lt`, `eval_interpolate_at_node`; `Polynomial.abc`, `Polynomial.flt`, `expand_contract`, `divRadical_dvd_derivative`; Tau Ceti `cauchyJump`, `cauchyIndex`, `cauchyIndex_derivative`, `cauchyIndex_univ_eq_add_cauchyIndex_neg_mod` (real closed, `p, q ≠ 0`), `tarskiQuery`, `getLast?_sturmSeq_associated_gcd`, and the squarefree-basis file. All say what the README says.
- Cross-roadmap citations resolved: HypergeometricMotives §3.8 (definition identical; determinant for exact degree `d`), SplinesAndMultiresolution §1.1–1.3 (Check value `4` agrees), ArithmeticDynamics §0.4, §0.12, ZeroDimensionalIdeals §4.2, RealAlgebraicGeometry Layers 1–2, all on main; FactorizationOfPolynomials 1.0 at its open head.
- Duplication by object: the pinned Mathlib and Tau Ceti have no pseudo-division, Newton form of the interpolant, squarefree decomposition by multiplicity, Yun's sequences, Bézout matrix, Mason–Stothers with a root count, Davenport's inequality, binomial resultant or trinomial discriminant; Tau Ceti's subresultant Bézout identities and squarefree bases are other objects. No other roadmap on main or open states them.
- Dependency check: `depcheck: 46 roadmaps, 163 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Automatic checks: all passed at this head. Elaboration on a copy with each of the 38 `sorry` replaced by `first | rfl | simp | simp_all | aesop | sorry`: none of the 38 closes (22 left goals after `aesop`, 16 fell through). The elaborated types were compared with the README statements declaration by declaration: every hypothesis is in the signature, none lost.
- The pull request's text against the head: adds a new roadmap; seven layers, 38 admitted and 8 proved statements, 12 definitions and the copied `bezout`, 16 headline theorems, the pins and the supplier list all agree with the files; no sentence contradicted.
- Overlap check: read FactorizationOfPolynomials, RealRootCountingAndIsolation, GroebnerEliminationAndBezout (open), ZeroDimensionalIdeals, RealAlgebraicGeometry (main); shared: the squarefree part over a perfect field, owner this roadmap's 4.2 as the every-field form, named case FactorizationOfPolynomials 1.0 (C01); the Bézout matrix, owner HypergeometricMotives §3.8; nothing else shared.

Source independence: 0 passages compared with 0 sources, since no cited text could be read through a legal route; largest share von zur Gathen–Gerhard, about 21 of about 57 locators; contents compared with the chapter numbers its locators give (Layer 1 ↔ Ch. 5 exercise, Layer 3 ↔ Ch. 3, Layer 4 ↔ §14.6, Layers 2, 5, 6, 7 not from it): no run in the same order, independent; its table of contents itself was not read.

Research link: Layer 7 states the trinomial discriminant of Swan (1962), used for the parity of the number of irreducible factors over finite fields; Layer 6 is Basu–Pollack–Roy (2006), Theorem 9.4, behind Hermite-type real root counting; Layer 5 is Mason–Stothers and Davenport's inequality (Lang 2002, Prasolov 2004). Rests on the README's references and "Downstream consumers".

## Not verifiable

- Swan, Lemma 3 and Theorem 2 (7.2): the journal's page and Project Euclid were tried; one host is not in a class the sources service reads and the other refused the request. The sign convention the README attributes to Swan's resultant was therefore not read; the README's own formula was recomputed.
- von zur Gathen–Gerhard, Algorithm 3.6, Lemmas 3.8 and 3.10, p. 51, Exercise 5.11, §14.6 with Algorithms 14.19, 14.21, Theorem 14.20, Lemma 14.22, Theorem 14.23, Exercises 14.22 and 14.30 (1.1, 3.1, 3.2, 4.1–4.3): publisher's page only.
- Basu–Pollack–Roy, Notation 9.3, Theorem 9.4, Lemmas 9.5 and 9.7, Corollaries 9.8–9.9, Proposition 9.10 (6.1, 6.2); Cox–Little–O'Shea, Ch. 3 §6 (7.1); Winkler, Theorem 2.2.2 and Definition 2.2.1; Bourbaki, Ch. IV §1 no. 6, Proposition 10; Mishra, Theorem 5.2.1 (2.1): paywalled.
- Lang, Ch. IV §7 and Exercise 13 (5.1, 5.2); Prasolov, Examples 1.3.10–1.3.11, Theorems 4.3.1–4.3.3, p. 135 (1.1, 5.1, 5.2, 7.2); Mignotte–Ştefănescu, §1.7.3 (1.1): no legal copy found.
- 2.2 and 3.3 carry no source locator; they were checked by computation only.

## Source issues

- none

## For the human reviewers

- **Not tested.** No cited text could be read legally (von zur Gathen–Gerhard has the largest share, about 21 of about 57 locators). No locator or wording was compared with a text, and its table of contents was not opened.
- **Licence.** Swan's 1962 paper appears to be open on the journal's own site, a host the sources service does not classify; a human can confirm and supply it for Lemma 3 and Theorem 2 of 7.2.
- **Licence.** The README's "Prior formalization" says the statements and names follow the author's own lean-POLY (github.com/bjbraams/lean-POLY, Apache-2.0, commit ee86ee8); the repository was not opened for this review.
- **Scope.** Nine of the ten sources are textbooks or monographs and one is a 1962 article; the subject is classical computer algebra (Euclidean algorithm, squarefree decomposition, resultants, Bézoutian).
- **Scope.** 2.1, Layer 3 and 4.3 state the pseudo-division loop, the extended Euclidean algorithm and Yun's algorithm as recursively defined sequences with identities and no cost statement; whether that is "mathematical background of an algorithm" is a human's call.
