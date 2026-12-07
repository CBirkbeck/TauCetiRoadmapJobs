# Review of FormalLagrangeInversion (pull request #4333 at 316d8b6)

**Verdict:** accepted

**Summary.** Accepted: no statement was found false or unsupported. Every headline was recomputed on small and degenerate cases (the first, second, Laurent and residue forms, Good's formula in two variables, the cycle lemma, the Fuss–Catalan and tree series, the forest count by brute force for `n ≤ 5`), and `Suggested.lean` elaborates at the pins with `sorry` as its only warning. There are five small corrections and two format notes, none blocking. The locators into Gessel, Sambale (arXiv version) and Stanley EC1 were read; those into Stanley EC2, Goulden–Jackson, Graham–Knuth–Patashnik, Good, Kauers–Paule and Lando could not be, and that and one licence question are left to the human reviewers.

## C01 — The value the Conventions give `powOf f a` for `f(0) − 1` not nilpotent is not what the pinned definition yields

A reader who relies on the parenthesis in the "Junk values" bullet (README line 66), "it is `1` when `f(0) − 1` is not nilpotent, since `logOf f` is then Mathlib's junk value `0`", will try to prove something the library does not give. At the pin `MvPowerSeries.subst` is `MvPowerSeries.eval₂` (`Mathlib/RingTheory/MvPowerSeries/Substitution.lean`, `Mathlib/RingTheory/MvPowerSeries/Evaluation.lean`), which on a series that is not a polynomial is `IsDenseInducing.extend`, a `limUnder`. For `log` at a series with constant coefficient `1 + c`, the constant coefficients of the truncations are `∑_{n ≤ M} (−1)ⁿ⁺¹ cⁿ/n`, which change by `c^{M+1}/(M+1) ≠ 0` at every step when `c` is not nilpotent; no limit exists, and the value is an arbitrary element, not provably `0` (the docstring of `subst` says `0`; the definition does not).

Drop the parenthesis: "its value is unspecified" is already the true statement. `powOf_zero` is unaffected, since `exp` substituted at `0 • _ = 0` is `1` whatever `logOf f` is.

## C02 — The reason given in the negative control of 3.3 fails over rings with nilpotents

The Check (line 307) says that no `f` with `f(0) = 0` has `f² = X` "since `f²` has even order". Section 3.3 is stated over a commutative ring, and there the order of a square can be odd: over `ℤ[ε]/(ε²)`, `f = εX + X²` has `f² = 2εX³ + X⁴`, of order `3`. The conclusion is right for the reason that `[X¹] f² = 0`; "since `f²` has order at least `2`" would be true in the generality of the section.

## C03 — Several statements of `Suggested.lean` close in one step at the pins and ask an implementer for nothing

On a copy of the file: `logOf_powOf` is `exact PowerSeries.logOf_subst_exp (by simp [constantCoeff_logOf hf])`; `constantCoeff_powOf` is `PowerSeries.constantCoeff_subst_exp` in the same way; `powOf_one` is `simpa [powOf] using subst_exp_logOf hf`; `constantCoeff_lagrangeSolution` is `simp [lagrangeSolution]`; `jacobianAtZero_X` is `ext; simp` with the definition; `isUnit_coe_substInvOfIsUnit` is `isUnit_coe_of_isUnit_coeff_one (constantCoeff_substInvOfIsUnit g hg₁) (by simp)`, and `isUnit_coe_lagrangeSolution` is the same lemma with `coeff_one_lagrangeSolution`. The README says as much for three of them (lines 98–100).

If they are kept as the API of the owned definitions, their docstrings could say that they are sanity checks of the definitions, so that the 62 statements are not read as 62 targets of equal weight; the README already carries them as API bullets.

## C04 — The weighted cycle lemma is announced in the overview with the headlines but is the one such result with no Lean statement

The third paragraph of the overview says the roadmap proves the weighted cycle lemma, and 5.3 then gives it "in prose only". It is statable with the copied `IsForestCode`; this elaborates at the pin (with `import Mathlib` and the two copied definitions):

```lean
theorem weighted_cycle {S : Type*} [CommSemiring S] (w : ℕ → S) (k n : ℕ) :
    n • ∑ᶠ v ∈ {v : List ℕ | v.length = n ∧ v.sum + k = n ∧ IsForestCode k v}, (v.map w).prod =
      k • ∑ᶠ v ∈ {v : List ℕ | v.length = n ∧ v.sum + k = n}, (v.map w).prod := by
  sorry
```

Written with `v.sum + k = n` it needs no hypothesis `k ≤ n` (for `k > n` both sums are empty), which also removes the truncated subtraction that the last Check of 5.3 has to explain. Either state it, or let the overview say what 5.3 says: that it is the count by type of BienaymeGaltonWatsonTrees 2.6 summed with weights.

## C05 — The description says the Riordan-array roadmap "is not filed"; three open roadmaps now consume this one

The sentence "a calculus of Riordan arrays and Bell polynomials, which is not filed" is out of date. At their heads, BellPolynomialsAndRiordanArrays cites 4.1, 4.3 and 7.2 in its supplier contracts, FiniteOperatorCalculus cites 4.1, 4.3 and 7.2, and EulerAndNorlundPolynomials cites 1.1 and carries a verbatim copy of `powOf`. The text that would be right: "No roadmap on main consumes this one; the open roadmaps BellPolynomialsAndRiordanArrays, FiniteOperatorCalculus and EulerAndNorlundPolynomials cite its 1.1, 4.1, 4.3 and 7.2." The README's *Downstream consumers* could name the first two instead of describing them.

## N01 — `Suggested.lean` imports 17 individual Mathlib modules behind `module` and `public import`

The house form is the single line `import Mathlib` followed by the `TauCeti.*` modules used. The file builds as it is; this is form only.

## N02 — Two paragraphs are broken mid-sentence

In *Scope and ownership* the AsymptoticExpansions bullet (lines 867–869) loses its indentation inside a parenthesis, and the proof route of 4.5 (lines 479, 485) has two short stray lines.

## Questions for the author

- The references cite Sambale's "journal version" at Definition 3.14, Theorem 4.1, Theorem 9.7 and Theorem 9.8. In arXiv v7 the last two carry these numbers (the inverse function theorem and Lagrange–Good, Sambale2023 lines 2132 and 2177), but the definition of `(1 + α)^c` with the remark on unique roots is Definition 3.15 (line 521; 3.14 is an example) and Newton's binomial theorem is Theorem 5.1 (line 640; Section 4 is on Laurent series). Are 3.14 and 4.1 the journal's numbers while 9.7 and 9.8 are unchanged, or are two versions mixed? The journal text is paywalled and was not read.
- 5.3 cites "Gessel, Lemma 4.5.2, p. 244, and its application, pp. 243–244". In the arXiv version the application follows the lemma on the same page (Gessel2016 lines 1693–1709). Does the application really begin a page before the lemma in the journal? The journal pagination was not readable here.
- 2.2 cites Stanley EC1, Example 1.1.11, at p. 9. The example was read in the author's 2011 version (it derives `F = exp G` from `G′ = F′/F`, `G(0) = 0`, `F(0) = 1`, which supports the case `c = 1`); the printed page could not be checked.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 `powOf`, exponent laws | `(1+X)^(1/2)` to degree 5; `a = −1`; `a = 0` with any `f` | `1, 1/2, −1/8, 1/16, −5/128, 7/256`; `1, −1, 1, …`; `exp.subst 0 = 1` | holds | C01 (junk-value sentence only) |
| 1.2 binomial series | `a = 1/2`, `n = 3`; rising-factorial control | `(1/2)(−1/2)(−3/2)/6 = 1/16`; `(1/2)(3/2)(5/2)/6 = 5/16` | holds; control separates | none |
| 1.3 unique roots | `m = 1`; `m = 2`, `f = 1+X`; without `g(0) = 1` | root `f`; `(1+X)^(1/2)`; `−(1+X)^(1/2)` is a second root | holds; hypothesis needed | none |
| 2.2 linear equation | `a = 2, c = 3`; `a = 1/(1−X), c = 1`; `c = 0` | `3·2ⁿ/n! = 3, 6, 6, 4, 2`; `∫a = −log(1−X)`, `y = 1/(1−X)`; `y = 0` | holds both directions | none |
| 2.3 nonlinear equations | `y′ = 1+y²`, `y(0)=0`; `y′ = y²`, `y(0) = 1` and `0`; `F = ∑yʲ`, `y(0)=1` | `tan`: `1, 1/3, 2/15, 17/315, 62/2835`; `1/(1−X)`; `0`; constant term `∑1` undefined | holds; `y(0)=0` needed for series `F` | none |
| 3.1 Jacobian, chain rule | `g = (2x₁+x₂+x₁x₂, x₁−x₂+x₁²)`; `g` with nonzero constant term; `σ` empty | `[[2,1],[1,−1]]`, det `−3`; linear coefficient of `gᵢ(h)` is `∑ⱼ [xⱼ]gᵢ [xₖ]hⱼ` regardless of `g(0)` | holds | none |
| 3.2 inverse function theorem | same `g` over `ℚ` and `ℤ`; `(x₁², x₂)`; empty index set | `J⁻¹ = [[1/3,1/3],[1/3,−2/3]]`; det `−3` not a unit in `ℤ`; singular; empty matrix is a unit, unique empty `h` | holds both directions | none |
| 3.3 implicit function theorem | `a = y−x−y²`; `a = y−cx`; `a = y²−x`; `ℤ[ε]/(ε²)` | `x+x²+2x³+5x⁴+14x⁵`; `cX`; no solution since `[X¹]f² = 0`; `(εX+X²)² = 2εX³+X⁴` | holds | C02 (reason in the Check) |
| 4.1 solution operator | `φ = (1+X)²`, `2+X`, `X+3X²`, `5`, `0`; iterate count | `X+2X²+5X³+14X⁴`; `2X/(1−X)`; `0`; `5X`; `k`-th iterate exact through degree `k` | holds | none |
| 4.2 residue form over a field | `g = X−X²`, `H = X`, `n = 3`; `g = X−X²`, `3X+X²` with `H = X⁻²+3X⁻¹+1−X+5X³`, `n ∈ [−3,5]`; `n = 0` | `3·2 = 6 = [X²](1−X)⁻³`; both sides equal for all `n` (exact rationals); `0 = 0` | holds | none |
| 4.3 Lagrange inversion | `φ = (1+X)²`, `H = X`, `n = 3`; `φ = 2+X`; `φ = 0`; `n = 0` without the hypothesis | `3·5 = C(6,2) = 15`; `n·2 = 2n`; `0 = 0`; `0 ≠ [X⁰]H′` so `n ≥ 1` needed | holds | none |
| 4.4 second form | `φ = (1+X)²`, `2+X`, `0`; `H = 1, X, 1+X²−3X³`; `n ≤ 5` | `H = 1, n = 2`: `6 = C(4,2)`; all 54 instances equal | holds | none |
| 4.5 Laurent form, `substOfIsUnit` | `φ = 1+X, (1+X)², 2+X`; same Laurent `H`; `n ∈ [−4,6]`; powers `k ∈ [−3,3]`; `H = 0`; zero-divisor products | `H = X⁻¹, n = −1`: `−1 = −1`; all instances equal; `0 ↦ 0`; `f^m Q(f)` independent of the split `H = X^m Q` | holds | none |
| 4.6 residue form over a ring | `H = X, n = 1`; `g = 2X` over `ℤ`; `g(0) ≠ 0` for the unit lemma | `[X¹]ḡ = ([X¹]g)⁻¹`; excluded by hypothesis; `constantCoeff_substInvOfIsUnit` needs no `g(0) = 0` at the pin | holds | none |
| 5.1 cycle lemma | `⟨3,−5,2,−2,3,0⟩`; `[1]`; `[1,−1]`; `[3,−1]`; 3000 random lists, length `≤ 8` | rotation by 4 only, sums `3,3,6,1,3,1`; 1; 0; 1 (not 2); always 1 | holds | none |
| 5.2 tree and forest expansions | `n ≤ 3` symbolic; `k = 2, n = 3`; `k = 0`; `n = 0` | `φ₀`, `φ₀φ₁`, `φ₀φ₁²+φ₀²φ₂`; `2φ₀²φ₁`; `1` at `n=0`, else `0`; no tree of size 0 | holds | none |
| 5.3 weighted cycle lemma | `n = 3, k = 1`; `k = 0`, `n = 0` and `n ≥ 1`; `k > n` | `3(w₂w₀²+w₁²w₀)` both sides; `0·1 = 0·1`; `0 = 0`; empty sums in the `v.sum + k = n` form | holds | C04 |
| 6.1 multivariate solution | `φ₁ = 1+x+2y`, `φ₂ = eˣ(1+y)²`; infinite `σ` for the map lemma | `f₁ = x+x²+2xy+x³+4x²y+4xy²`, `f₂ = y+xy+2y²`; iterates lie in `xⱼ·(…)`, so `HasSubst` holds | holds | none |
| 6.2 Good's formula | same `φ`, `H = 1+3x−y+xy²`, all `n₁+n₂ ≤ 4`; one variable `φ = 1+X`; `φ = X`; empty `σ`; route identity | `(1,1)`: `5 = 5`, all 15 equal; `1, 2, 0`; `0 ≠ 1` (unit needed); `H = H`; `pₖφᵖ det M = ∑ⱼ(pⱼ−θⱼ)(φᵖ adjⱼₖ)` rederived | holds | none |
| 7.1 Fuss–Catalan | `s = 0,1,2,3`, `n ≤ 7`; `r = 2` and `−2` at `s = 2`; `s = 0` general `r` | `1,1,3,12,55,273`; `C = 1+XCˢ` to degree 7; `2,5,14`; `−2`; `n C(r,n) = r C(r−1,n−1)` | holds | none |
| 7.2 tree function | `k ≤ 6`, `n ≤ 8`; `n = k = 0` | `n[Xⁿ]Tᵏ = k nⁿ⁻ᵏ/(n−k)!` in all cases; `0 = 0` | holds | none |
| 7.3 rooted forests | brute force `0 ≤ k ≤ n ≤ 5`, `R = {0,…,k−1}`; `R = ∅`; `n = 0` | `n·#forests = k nⁿ⁻ᵏ` in all 21 cases; `0 = 0`; `0 = 0` | holds | none |
| Conventions, junk values | `logOf` at `f(0)−1` not nilpotent | truncation constants differ by `c^{M+1}/(M+1) ≠ 0`; `limUnder` has no limit | value unspecified, not `1` | C01 |

- Source locators checked against the text: 12 (Gessel2016: Theorem 2.1.1, (2.1.1), (2.1.4), (2.1.7), (2.1.9), the residue proof, Lemma 4.5.2 and its application; Sambale2023 arXiv v7: the definition of powers and the root remark, Newton's binomial theorem, Theorems 9.7 and 9.8, each supporting the statement as the README qualifies it; Stanley EC1 Example 1.1.11 in the author's version). Printed page numbers not checked.
- Library declarations opened at the pin: `MvPowerSeries.subst`, `MvPowerSeries.eval₂`, `IsDenseInducing.extend`, `PowerSeries.logOf`, `PowerSeries.substInvOfIsUnit` and its six lemmas, `PowerSeries.derivative` (it is `MvPowerSeries.pderiv ()`), `PowerSeries.binomialSeries`; Tau Ceti `MvPowerSeries.primitive` and three lemmas, `PowerSeries.map_substInvOfIsUnit`, `TauCeti.LaurentSeries.substAlgHom`, `coeff_neg_one_substAlgHom_mul_derivative` (no characteristic hypothesis), the logarithm lemmas, `exists_pow_eq_of_constantCoeff_eq_pow`.
- Duplication at the pins: no Lagrange inversion, formal powers, formal inverse or implicit function theorem, Fuss–Catalan numbers, tree function, plane trees or rooted forests in the pinned Mathlib or Tau Ceti.
- Cross-roadmap citations resolved on main or at the open head: 21 section citations in 13 roadmaps, all found with the cited content. The nine local copies agree with BienaymeGaltonWatsonTrees and LaplacianSpectraAndSpanningTrees `Suggested.lean`.
- Dependency check: `depcheck: 51 roadmaps, 247 edges, 0 problem(s)`.
- Elaboration: `Suggested.lean` exit 0, 62 `sorry` warnings and nothing else but the `#check` output; signatures compared with the README, none lost a binder. One-tactic probe: 7 of the statements tried close (C03); the weighted cycle lemma elaborates as written in C04.
- Downstream use: Lagrange inversion as cited by BellPolynomialsAndRiordanArrays 3.1 and FiniteOperatorCalculus 5.3, 5 clauses: `φ, H` arbitrary over a commutative ring → Mathlib `PowerSeries`; `f` → 4.1 `lagrangeSolution`; `H(f)` → Mathlib `subst` with `constantCoeff_lagrangeSolution`; `H′` → Mathlib derivative; `n ≥ 1` → hypothesis. In `Suggested.lean`.
- Downstream use: residue form for the inverse of a delta series (FiniteOperatorCalculus), 6 clauses: `g(0) = 0`, `[X¹]g` unit → hypotheses; `ḡ` → Mathlib `substInvOfIsUnit`; `H(ḡ)` → 4.5 `substOfIsUnit`; `H′` → Tau Ceti `LaurentSeries.derivative`; `g⁻ⁿ` → unit from 4.5; `n ∈ ℤ` → binder. In `Suggested.lean`. Downstream use: `powOf` with its laws as cited by EulerAndNorlundPolynomials, 3 clauses: `ℚ`-algebra → binder; `exp`, `logOf` → Mathlib; laws → 1.1. In `Suggested.lean`.

Overlap check: read BellPolynomialsAndRiordanArrays, SymbolicMethodAndCombinatorialClasses, EulerAndNorlundPolynomials, HadamardProductsAndDFiniteSeries, FiniteOperatorCalculus (open), BienaymeGaltonWatsonTrees, ExponentialFormulaAndLabelledStructures, FormalLaurentPuiseux (main); nothing shared: `lagrangeSolution`, `powOf` and the tree function are owned here and cited by the open three; the cycle lemma on natural-number words and the count by type are BienaymeGaltonWatsonTrees'; Cayley's formula is SpanningTreesAndShortestPaths'; Laurent substitution over a field is FormalLaurentPuiseux's.

Source independence: 11 passages compared with 3 sources (Gessel2016, Sambale2023 in arXiv v7, Stanley EC1 in the author's version), none shared; largest share Stanley EC2, 15 of 53 layer locators; its text and table of contents could not be read, so the contents were compared only through the sections the README cites from it (5.3 and 5.4, which reach Layers 4, 5 and 7 of seven): no one-to-one mapping.

Research link: the headline targets are the forms of Lagrange inversion surveyed in Gessel (2016) and Good's formula (Good 1960); the open roadmaps BellPolynomialsAndRiordanArrays and FiniteOperatorCalculus use 4.1, 4.3 and 7.2 for Riordan arrays and Rota's operator calculus. Rests on Gessel2016 §§2 and 4 and on those roadmaps' supplier contracts.

## Not verifiable

- Stanley, *Enumerative Combinatorics* Vol. 2, 2nd ed. (15 locators, among them the sampled 5.2 and 7.2): not open; no legal copy looked for beyond the sources service's cache.
- Goulden–Jackson, *Combinatorial Enumeration* (sampled 1.1–1.3, 2.2, 4.1, 4.4, 6.2): a book, no legal copy.
- Graham–Knuth–Patashnik, *Concrete Mathematics* (sampled 7.1; also 5.1): a book, no legal copy.
- Sambale, journal version (sampled 1.1–1.3, 3.2, 6.2): paywalled; the statements were read in arXiv v7, whose numbering differs in part (see the question above), and the journal's numbers and pages were not checked.
- Good 1960 (sampled 6.2): paywalled; Kauers–Paule Theorem 2.9 (sampled 3.3) and Lando Theorem 5.10 (sampled 2.3): books, no legal copy.
- Printed pages of the journal version of Gessel (2016) and of the printed Stanley EC1: only the arXiv and the author's versions were read; theorem and equation numbers agree.
- The statement that lean-COMB at commit 8341dcc proves most of the roadmap: the repository was not opened.

Automatic checks set aside as false positives: the check that every backticked name of the roadmap's own is declared in the Lean file flagged a Mathlib lemma on finite substitution sums whose name ends in a prime, which the file pins by `#check` and which elaborates; the check for a section header with no declaration under it flagged the header of the closing block of `#check` pins, which is what that header introduces.

## Source issues

- **Gap** in Gessel2016 at Theorem 2.1.1 (arXiv v1 p. 2; journal p. 214 per the README): the source says the kernel may be any power series while the two test series are Laurent and `n` any integer; it should require a nonzero constant term of the kernel for Laurent test series, since otherwise the solution is `0` and the substitution is undefined; affects nothing.

## For the human reviewers

- **Not tested.** Stanley EC2 (2nd ed.) has the largest share of the locators (15 of 53) and could not be read: wording and arrangement were not compared against it. Goulden–Jackson (12) and Graham–Knuth–Patashnik (9) were not read either.
- **Licence.** The README (*Prior formalization*) says the author's repository lean-COMB (stated Apache-2.0) proves most of the roadmap, and `Suggested.lean` shares declaration names with it (for example `lagrangeSolution_eq`, `map_lagrangeSolution`, `existsUnique_subst_eq_zero`); the repository was not opened.
