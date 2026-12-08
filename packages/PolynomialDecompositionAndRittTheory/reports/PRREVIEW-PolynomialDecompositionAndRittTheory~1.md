# Review of PolynomialDecompositionAndRittTheory (pull request #4775 at 5df75f5)

**Verdict:** accepted

**Summary.** Accepted: no statement of the README or of `Suggested.lean` was found false, vacuous or unowned; every theorem was instantiated at its degenerate cases and every numeric Check that was recomputed came out as printed. There are two small corrections (a redundant hypothesis in the descent lemma, and a sentence of the pull-request description) and one format note, none blocking. None of the five cited books could be read legally, so no locator was checked against its text; that, the same-named prior formalization and the algorithm of Layer 8 are left to the human reviewers.

## C01 — The hypothesis `deg B = m` of the descent lemma follows from the other hypotheses

In 5.1 the descent `isRittSolution_of_map` assumes `deg B = m`, and the route says "These comparisons use `m > n > 1`, `deg B = m` and the two derivatives" (README line 437), while the statement says that only the degrees of `G`, `A`, `H` are determined by the normal form (lines 420–421). The degree of `B` is determined in the same way, so an implementer carries a hypothesis that no step needs and a reader is told that `B` differs from the other three.

In a normal form of the images, `ν ∘ B = B₀ ∘ ℓ₂` with `ν`, `ℓ₂` linear, so `deg B = deg B₀`. In the first form `B₀ = x^r P(x^n)` has degree `r + n deg P = m` as soon as `P ≠ 0`, and `P = 0` makes `G` constant, which `G′ ≠ 0` excludes (the README uses this for `G`, line 440). In the second form `B₀ = Dₘ(x, a)` has degree `m`. A field homomorphism preserves degrees. Either drop `hB` from the Lean statement and "`deg B = m`" from the two sentences, or keep it and say that it is redundant and kept for symmetry with `ritt_second`.

## C02 — The description says the organization follows one book, which the head does not show

The pull-request description says: "The organization follows Schinzel (*Polynomials with Special Regard to Reducibility*, §§1.2–1.5 and Appendix C), with Rivlin …". A roadmap's layers are its own, and at this head they are: Layers 1, 6 and 8 carry no locator into that book; its §1.3 is divided between Layers 2 and 3 and its §1.4 between Layers 4 and 5; and the routes of 5.2, 6.2 and 7.3 are stated in the README to differ from it. The order 2 → 3, 4 → 5 → 6 and 1–4 → 7 is forced by the `*Needs:*` lines.

A sentence that would be right: "The results of Layers 2–5 and 7 are cited from Schinzel (§§1.2–1.5 and Appendix C), those of Layer 6 from Rivlin (§4.1) and Prasolov (§3.4), the explicit formula of 4.1 also from Lidl–Niederreiter (§7.2), and Layer 8 from von zur Gathen–Gerhard (§20.1); the layering is by dependency."

## N01 — The Lean file states every named target, not only the headlines

`Suggested.lean` carries 26 admitted lemmas beside the 15 headline theorems, and seven proved statements; `dickson_one_one_comp_two_mul_X` is two rewrites by Mathlib lemmas. None of the 41 admitted statements closes by one tactic, and the proved ones are marked as API, so nothing needs to change; the docstring's sentence that the file "is not an exhaustive checklist" would read more exactly as "states the headline theorems and the lemmas their routes pass through".

## Questions for the author

- 6.2 cites Ritt's classification to a textbook statement that, as the README says, is printed without proof, without the degree hypothesis and without the sign condition, and the route is that of the prior formalization. Is there a published proof of the three forms as stated here (in particular the third, `(ε₁ R^∘k, ε₂ R^∘l)` with `R = x P(x^q)` and `ε₁^q = ε₂^q = 1`), for instance Ritt's 1923 paper on permutable rational functions, that could be cited with a locator? I verified the direction "normal form implies commuting" and several families of the converse by hand, but could not read Prasolov or open a primary source.
- The README's references are five books. Would the primary papers (Ritt 1922 for the two decomposition theorems, Engstrom 1941, Fried 1970, Zannier 1993 for the second theorem in every characteristic, Kozen–Landau 1989) be added with locators? I did not open them, so this is a question and not a required change.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 `Indecomposable`, `compList`, `IsCompleteDecomposition` | `x⁴`, `x+1`, `[]`, `[x²,x³]` vs `x⁵` | `x⁴ = x²∘x²` fails; `compList [] = X`, degree 1; composite `x⁶ ≠ x⁵` | sound | none |
| 1.1 `nextCoeff_comp` | `A=x²+x, B=x²+3x`; `A=5`; `B=x+1` | `x⁴+6x³+10x²+3x`: 6 = 1·2·1·3; 0 = 0; control: 3 vs 2 | sound | none |
| 2.1 `mem_adjoin_polynomial_iff`, `adjoin_polynomial_eq_iff` | constant `f`; `h`, `h′` both constant; one constant | both sides "p constant"; `ℓ = X + C(b−a)` works; both sides false | sound without hypotheses | none |
| 2.1 `bijOn_adjoin_rightComponents` | `x⁶`, `x⁶+x²` over `𝔽₇` (enumerated all monic `h`, `h(0)=0`) | `{x,x²,x³,x⁶}`, 4 fields; `{x,x²,x⁶+x²}` | as printed | none |
| 3.1 `engstrom` | `x⁴,x⁶/ℚ`; `x², x²+x` over `𝔽₂`, `𝔽₃`; constant `G` | lcm 12, gcd 2; `F²+F = G² = x⁴+x²`; `F³+F²+F = G³+G² = x⁶+x⁴+x²`; hypothesis empty | sound; route rechecked (index bound both ways) | none |
| 3.1 `Indecomposable.map` | `x⁴+x²+x` over `𝔽₂`, `𝔽₈` | no `g∘x²`, `g∘(x²+x)`; over `𝔽₈` coefficient `c²+c⁻¹ = 1 ⇔ c³+c+1 = 0` | control valid | none |
| 3.2 `RittMove`, `ritt_first` | swap `[x²,x³]`; linear `c=x+1`; `[x²,x⁴]`; Example 4, `p=2` and general `p` | `x⁴+2x²+1` both; no move; both sides `x^(p³+p²) − x^(p³+1) − x^(p²+p) + x^(p+1)`; lengths 3, 2 | sound | none |
| 4.1 `dicksonCoeff`, `dickson_one_eq_sum` | `n ≤ 40` integrality; `n ≤ 15`, `a ∈ {0,1,2,3,−1}`, `p = 2,3,7,101`; `n=0` | exact; formula = recurrence; `n=0`: sum 0 vs `D₀ = 2` | sound, `n ≠ 0` needed | none |
| 4.2 composition law (consumed) | ArithmeticDynamics §6.25 opened | states `Dₘ(Dₙ(X,a),aⁿ) = Dₘₙ(X,a)` and evaluation for `Polynomial.dickson 1`, any commutative ring | citation resolves | none |
| 4.3 rigidity | all `a≠0,b,c,d` over `𝔽₇` (`n ≤ 7`), `𝔽₁₁` (`n ≤ 6`) | 0 violations for `n ≤ 6`; `n=2`: 6 and 10 solutions; `n=7/𝔽₇`: 36 with `b≠0` | as printed | none |
| 4.3 Pell equation | brute force `𝔽₃` (`deg ≤ 5`), `𝔽₅` (`≤ 3`), `𝔽₇` (`≤ 2`); `d = 0, 1`; `Q = t³/𝔽₃` | 432, 3200, 10584 hypotheses, 0 failures; `L(2) = q₁` or `q₂` by `ε` | sound | none |
| 4.3 characteristic 2 | `n = 1, 2` general `S`; `Rₙ`, `n < 12` | `γ = t₀`; `β = ωα`, `γ = ω²α`; `t Rₙ² = D₂ₙ₊₁` | sound in tested cases | none |
| 5.1 `IsRittSolution.comp_eq` | both forms, `P = 0`, no hypothesis on `m,n` | `x^(rn) P(xⁿ)ⁿ` both sides; `Dₘₙ` both sides | sound | none |
| 5.1 `isRittSolution_of_map` | first and second form, `n = 2`, `gcd(m,n) > 1` | all linear maps and `a/α²` descend using `m,n ≠ 0` in `F`, `m ≥ 3`; `deg B = m` implied | sound; one hypothesis redundant | C01 |
| 5.1 `irreducible_map_C_sub_C` | `G = H = x²` | `(y−x)(y+x)` | control valid | none |
| 5.2 `ritt_second`, algebraically closed case | `x³∘x² = x²∘x³`; `B′ = 0` case | first form `P=1, r=3`; `p ∣ m, n` contradiction | statement consistent; proof assembles in Lean | none |
| 5.2 `ritt_second_counterexample` | `p = 3, 5, 7` exhaustive `λ,α,β,a,c` | 6 representations at `p=3`, 0 at `p = 5, 7`; by hand `β = 0` then even | sound, `p ≥ 5` needed | none |
| 6.1 commutants, quadratics, chains | `k = 1`; `−T₂` with `T₃`, `T₂`; `x²−2` over `𝔽₅`; `𝔽₂` | linear commutant `x`, `−x` (odd `n`); `{x}`, `{x²−2}`, `{x³−3x}`; four quadratics commute with `x²` | sound | none |
| 6.2 `RittCommutingNormalForm`, `ritt_commuting_map` | three forms; `R = x³P(x⁸)`, `(R², εR)`, `ε⁸ = 1`; translations; `(T₂,−T₂)` | `ε^m = ε`; `στ^m = τσ^n`; `ε₁ε₂R^(k+l)`; family lands in form 3 with `q = 2`, `ε₁ = −1` | converse direction verified; forward not refuted | question |
| 7.1 `separatedDifference`, chain rule, Dickson factorization | `x³+2x`; `x⁴`; `n = 3,5,7` over `𝔽₇, 𝔽₁₁, 𝔽₂₉`, `a ∈ {0,1,5}`; `m = 0` | `x²+xy+y²+2`; `(x²+y²)(x+y)`; products agree at all points; empty product 1 | sound | none |
| 7.2 monodromy lemmas | `x²`, char 2 quadratic, `x⁴`, `D₅ ∓ 2`; root count of `f′` | `S₂`; `D₄`; `(x−2)(x²+x−1)²`; `∑(1 − 1/r) = 1` forces two values, `r = 2`, `n` odd | sound | none |
| 7.3 Schur, Burnside | all `⟨c,s⟩` in `S₄,S₅,S₆,S₇`; card 0, 1; `p = 2` | 3, 5, 9, 8 subgroups; primitive ⇒ 2-transitive for 4, 6; affine or 2-transitive for 5, 7; vacuous | as printed | none |
| 7.4 `fried` | `n = 2`; `x³`, `D₃(x,a)`; `x⁴`; `x⁵−x/𝔽₅` | all three hold; split over cube roots, conic nondegenerate iff `3a ≠ 0`; reducible; `∏(x−y−c)` | sound | none |
| 8.1 digits, reversal, uniqueness | `(x²+1)∘(x³+2x)`; `r = 0`; trivial ring; `𝔽₂` | `rev(h)² − rev(f) = −x⁶`; vacuous; all equal; two decompositions of `x⁴+x²` | sound | none |
| 8.2 `powRootApprox`, `kozenLandau_eq_some_iff` | Exercise 20.3(v) composites; `𝔽₂`, `r = 2`; `reflect` involution | both composites equal `f` over `𝔽₅`; answer `(x²+x, x²)`; computed `h`, `g` equal the given ones | sound | none |

- Downstream use: Ritt's second theorem (README summary), 6 clauses: field → Mathlib; degrees, coprimality → `natDegree`, `Nat.Coprime`; `G′H′ ≠ 0` → `Polynomial.derivative`; composition → `Polynomial.comp`; normal forms → 5.1 `IsRittSolution`; Dickson polynomials → `Polynomial.dickson`.
- Downstream use: Fried's theorem (README summary), 5 clauses: `(f(x)−f(y))/(x−y)` → 7.1 `separatedDifference`; absolute irreducibility → `MvPolynomial.map` to `AlgebraicClosure`; cyclotomic extension → `IsCyclotomicExtension`; indecomposable → 1.1; Dickson exclusion → `Polynomial.dickson`.
- Downstream use: Ritt's classification of commuting pairs (README summary), 4 clauses: embedding → `RingHom`, `IsAlgClosed`, `CharZero`; degrees ≥ 2 → `natDegree`; normal forms → 6.2 `RittCommutingNormalForm`, `IsConjugate`; Chebyshev → `Polynomial.Chebyshev.T`.
- Source locators checked against the text: 0 of about 50 (37 into Schinzel); no text was readable.
- Library declarations opened at the pins: 12 Mathlib (among them `RatFunc.Luroth.eq_adjoin_generator` in Mathlib/FieldTheory/RatFunc/Luroth.lean, `Polynomial.dickson_one_one_eq_chebyshev_C`, `Polynomial.Chebyshev.C_comp_two_mul_X`, `Polynomial.comp_eq_zero_iff`) and 8 Tau Ceti (TauCeti/Algebra/Polynomial/Decomposition.lean, both Dickson files, RatFunc/Substitution.lean, GaloisGroups/Blocks.lean and MultipleTransitivity.lean) plus the five files named in *Scope*; all exist with the stated content. No Tau Ceti or Mathlib declaration states any target of the roadmap.
- Cross-roadmap citations resolved: ArithmeticDynamics §§6.23, 6.25; AlgebraicCurves §§7.2, 7.4; BelyiMaps (decomposition lemma); PrimitiveGroupSocles Layers 3, 5; FiniteTwoTransitiveGroups; MordellLawrenceVenkatesh 0.7; CurvesOverFiniteFields §1.4; ClassicalArithmeticCompletion (Lucas sequences); PolynomialsOverFiniteFields §3.3 at its open head. All exist and say what is attributed to them.
- Dependency check: `depcheck: 45 roadmaps, 154 edges, 0 problem(s)`; no UPWARD or CYCLE line. The only route supplier, ArithmeticDynamics, is on main.
- Elaboration of `Suggested.lean`: exit 0, 41 `sorry` warnings and the eight `#check` outputs, nothing else; no `set_option`, no sorry'd data, single `import Mathlib`. Elaborated signatures compared with the README statements for all 65 declarations: no lost binder, no change.
- One-tactic probe (`rfl`, `simp`, `simp_all`, `omega`, `infer_instance`, `trivial`) on a copy: 0 of the 41 admitted statements close.
- Automatic checks: all passed at this head. No change outside the roadmap folder.
- Overlap check: read PolynomialsOverFiniteFields, IrreducibilityCriteriaAndPrimeDivisors, FactorizationOfPolynomials, PolynomialRemainderSequencesAndResultants; nothing shared (the Dickson permutation criterion is PolynomialsOverFiniteFields §3.3, the Dickson composition law is ArithmeticDynamics §6.25, and both are cited, not restated). No list of close roadmaps on main or by results was given.

Source independence: 0 passages compared with 0 sources, since none of the five cited books could be read; largest share Schinzel, 37 of about 50 locators; contents compared with Schinzel by the README's own locators only (Layer 2 ↔ §1.2 and part of §1.3, Layer 3 ↔ rest of §1.3, Layers 4–5 ↔ §1.4, Layer 7 ↔ §1.5 and Appendix C, Layers 1, 6, 8 ↔ nothing): not one to one, section list of the book not readable.

Research link: Ritt's decomposition theorems and Dickson shapes are inputs of Bilu–Tichy (2000) on `f(x) = g(y)` and of Ghioca–Tucker–Zieve (2008) on polynomial orbits, both planned in ArithmeticDynamics §§6.23, 6.25; rests on the README's Scope section and the ArithmeticDynamics README.

## Not verifiable

- Schinzel, *Polynomials with Special Regard to Reducibility* (all locators of 1.1, 2.1, 3.1, 3.2, 4.1, 4.3, 5.1, 5.2, 7.1, 7.2, 7.3, 7.4): publisher page only, behind a paywall; not held locally.
- Rivlin, *Chebyshev Polynomials*, Theorems 4.1–4.4 (6.1): no legal copy found.
- Prasolov, *Polynomials*, Theorems 3.4.2–3.4.4 (6.1, 6.2): no legal copy found.
- Lidl–Niederreiter, *Finite Fields*, (7.6), (7.7) (4.1): publisher page only.
- Von zur Gathen–Gerhard, *Modern Computer Algebra*, Exercise 20.3, Algorithm 20.4 (8.1, 8.2): publisher page only.
- The two source errors the README reports (the relation and field in Schinzel's Example 3, p. 21; the missing degree and sign hypotheses in Prasolov's Theorem 3.4.4): the arithmetic the README gives is correct, the printed text was not seen.
- The claims about the prior formalization (which statements it has, in which form): the repository was not opened.

## Source issues

- none

## For the human reviewers

- **Not tested.** None of the five cited books (Schinzel has 37 of about 50 locators) could be read legally; wording and arrangement were not compared with any source, and no locator was checked against a text.
- **Licence.** The README (section *Prior formalization*) says most declarations exist under the same names in the author's own repository lean-POLY (Apache-2.0), directory POLY/Composition; the repository was not opened.
- **Scope.** Layer 8 defines the Kozen–Landau procedure as a function (`kozenLandau`, `powRootApprox`) and proves its correctness; complexity is excluded. Whether this is the mathematics of an algorithm or an algorithm is yours to decide.
- **Scope.** The references are five textbooks; no primary paper (Ritt, Engstrom, Fried, Zannier, Kozen–Landau) is cited, and 6.2 rests on a textbook statement printed without proof.
