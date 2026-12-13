# Review of GroebnerEliminationAndBezout (pull request #4774 at f0db72c)

**Verdict:** accepted

**Summary.** Accepted: a full review of the head found no false or unsupported statement. Every Check was recomputed and holds, the 20 admitted Lean statements survive their degenerate cases, every supplier section and library declaration cited exists and states what is used, and the 19 open-access locators agree with the texts. There is one small correction (the open-access citation of 1.2 supports a different form of the criterion) and no format note; it does not block. Left to the human reviewers: five cited texts are behind paywalls, the exact constants of Layer 5 rest on the author's own formalization, and the Fulton link is an archived copy.

## Previous findings

The previous review (of `f527066`) had no finding, no small correction and no format note, so there is nothing to repair. The folder changed by 556 lines since; the whole head was reviewed again.

## C01 — The open-access citation of 1.2 supports the criterion with remainder `0`, not the criterion with representations below the lcm

A reader who follows the open-access pointer of 1.2 expects to find Buchberger's criterion in the form the target states: every S-polynomial is `0` or has a `t`-representation with `t` below the lcm. The cited passage does not state that form. In 1.2, line 190, the criterion is given with "open access: Eder–Faugère, the text after Definition 2.6 and Theorem 2.8, p. 6, over a field and for finite `G`". On that page the text after Definition 2.6 says that `G` is a Gröbner basis when every nonzero member of the ideal it generates has a standard representation, and Theorem 2.8 is the criterion with S-polynomials that reduce to zero (ederfaugere2014 lines 371–372 and 379–380). That is the form of [GroebnerGeometry] 1.4, which 1.2 is written to strengthen. The statement of 1.2 itself is not affected: its sources are Becker–Weispfenning, Theorem 5.64, and Cox–Little–O'Shea IVA, §2.9, Theorem 6.

The smallest change is a qualifier of the kind 1.4 already carries for the chain criterion, for example: "open access: Eder–Faugère, …, p. 6, over a field and for finite `G`, with reduction to zero in the place of representations below the lcm".

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 remainder `0` iff `deg f`-representation | `f = 0`; `0 ∈ G` with nonzero cofactor; `x y² − x` by `(x y + 1, y² − 1)` | Tau Ceti's bound is a sum of `WithBot` degrees: `f = 0` forces `q_b b = 0`; both sides hold by zero family; division gives `−x − y` | true | none |
| 1.2 criterion below the lcm | `{2, 3}` over `ℚ`; `{x y − 1, y² − 1}` lex | `S(2,3) = 3·2 − 2·3 = 0`, lcm exponent `0`; `S = x − y`, cofactor `y + s(y² − 1)` never constant | true; first disjunct needed | C01 (citation only) |
| 1.3 first criterion | `g = 0`; `g` constant; `g = h`; `ℤ/4`, `x + 2y`, `2y + 1` | `S(0,h) = 0`; `S(c,h) = −c(h − lt h)`; `S = −x`, `a = −1` forces `(2b − 2)y + b = 0`, impossible | true; domain hypothesis needed | none |
| 1.4 second criterion | `2x² + y`, `3y² + z`, `5x y + z` grlex | both sides `15y³ − 10x² z`; identity `b S = c s₁ S(g₁,p) + a s₂ S(p,g₂)` rechecked symbolically | true | none |
| 2.1 corollary of the consumed 7.1 | `x₀y − 1`, `x₀z − 1`; `g = 0`; degrees `(0, n)` | `Res = z − y`; `Res_{m,0}(f,0) = 0^m`, root exists; `Res_{0,n} = fⁿ ≠ 0` at `a` | true | none |
| 2.2 extension theorem | `S = ∅`, `{0}`, `{1}`; `n = 0`; `ℝ`, `x₀² − y`, `x₀² − z` | `hc` fails; `hc` fails; `ha` fails (`1` in elimination ideal); root by closure; `(−1,−1)` needs `±i` | true | none |
| 3.1 radical membership (proved) | `(x², y³)` with `x + y`, `x − 1`; `ℤ/4`, `f = 2` | reduced bases `{1}`; `{y³, x + w + 1, w² + 2w + 1}`; `{x², y³, w + x + 1}`; `(2w − 1)(−2w − 1) = 1` | true | none |
| 3.2 unit ideal (proved) | `⊤`, `⊥`, `(x)`, zero ring | `{1}`; `∅`; `1 ∉ (x)`; in the zero ring `1 = 0` is not a nonzero member | true | none |
| 4.1 Hilbert polynomial of `⊥`, uniqueness | `n = 0, 1, 2, 4`; twisted cubic; `(x²)`; `(x − 1)` | `0`; `1`; `s + 1`; `C(s+3,3)`; `3s + 1`; `1,2,2,…`; `1,1,1,…` (only form in `(x − 1)` is `0`) | true | none |
| 4.2 dimension by independent variables | `⊥`; `⊤`; twisted cubic | `n`; excluded (`dim = ⊥`, no `T`); `{x, w}`, `2` | true | none |
| 4.3 `dim = deg P + 1`, `P = 0` criterion | `⊥` in `0, 1, 2` variables; `⊤`; `(x,y,z)²`; `(x − 1)` | `P = 0` excluded; `0+1 = 1`; `1+1 = 2`; `P = 0`, `r = 0`; `1,3,0,…`; non-homogeneous gives `0 ≠ 1` | true; both hypotheses needed | none |
| 4.4 projective weak Nullstellensatz | `σ = ∅`; `⊤`; `(x² + y²)` over `ℂ`, `ℝ`; `(x − 1)` | `∅` and `⊥ ≤ I`; `r = 0`; two points; no real point but `P = 2`; `c − 1 = 0` only at `c = 1` | true | none |
| 4.5 dimension theorem | `⊥` in `ℂ[x]`; `(x²)` in `ℂ[x,y]`; `(x,y)²` | `P = 1`, cone `ℂ`, `1`; `P = 2`, cone `x = 0`, `1`; `V = ∅` excluded (`0 ≠ 1`) | true | none |
| 5.1 Hermann, linear systems | no rows; `N = 0`; `d = 0`; recursion | `y = 0`; constant solution; componentwise solution of degree `≤ D`; `(m+d+2)⁴ ≥ m²d + md + d + 2 + (m+1)d` | consistent; constant not derived from a source | none |
| 5.2 Hermann, membership | `n = 0`; `f = 0`; `{x − 1}`, `xᵏ − 1` | constants; `q = 0`; cofactor degree `k − 1`; `d + 3 ≤ (d+2)²`, `2·4ⁿ ≤ 8ⁿ` for `n ≥ 1` | true given 5.1 | none |
| 5.3 reduced bases, forms | grevlex ideal of the Check; exact family `N = 1, 2, 3` | reduced basis recomputed: contains `z⁵ − y⁴w`; `b = q+1`, `2q+1`, `q²+3q+1 ≤ (q+1)^(2^N)`; `2D^(2^(N−1)) ≤ (d+2)^(3^N)` | true (implied by Liang, Cor. 38) | none |
| 5.4 reduced bases, all ideals | `n = 0`; `d = 0`; constant `c` | degree `0`; `0` or `⊤`; `B + B²·n!(B+1)ⁿ ≤ B^(3n+3)`, `9·6 = 54` at `n = 1`; `2D^(2ⁿ) ≤ (d+2)^(3ⁿ)` | true (implied by Liang, Cor. 42) | none |
| 6.1 one regular form (proved) | `(x², y³)`; `(x², x y)`; constant | `(1+2X+2X²+X³)(1−X)² = (1−X²)(1−X³)`; `1 − 2X² + X³`; factor `1 − X⁰ = 0` | true | none |
| 6.2 regularity (consumed) | `(x², y³)`; `(x, x)`; `(0, 1)` | regular, dimension `6`; infinite quotient; finite quotient but `0` not regular | true; positive degrees needed | none |
| 6.3 Bézout, `n` equations | `n = 0`; a zero `fᵢ`; constant `fᵢ`; circle and ellipse; `x y − 1`, `x y + y − 2` | `1`; forces a constant member, `0 = 0`; `0 = 0`; dimension `4` recomputed; `1 ≠ 4`, hypothesis fails | true | none |
| 6.4 chart multiplicities, comparison with lengths | `[1:2:3]`, `[0:2:4]`; constant `f`; cusp; common component; cubics at origin | index `0`, `1`; `0 = 0`; `3`, `2`; `0` against `⊤`; `M/𝔪ʲ` dimensions `1,3,4,5,5` recomputed | true; relative primality needed | none |
| 6.5 plane Bézout and the bound | `f = 0`, `g = 1`; cubics of the Check; `ℓ = x+y+z`, `x − y`; char `2`, `7` | `0 = m·0`; dimension `9` recomputed, `Res = 2y(x−y)³(2x+y)`; `9`; `1`; common factor `x + y`; extra zero at `z = 0` | true | none |

Citations of other roadmaps, each opened on main:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 (Check) | GroebnerGeometry 1.4 | yes | yes | the same pair `{x y − 1, y² − 1}` is its Check |
| 2.1, 2.2 | PolynomialRemainderSequencesAndResultants 7.1 | yes | yes | formal degrees not both `0`, `K` algebraically closed, as restated |
| 2.2 | GroebnerGeometry 1.7 | yes | yes | elimination theorem, for the geometric corollary only |
| 4.1, Conventions | MacaulayHilbertFunctions, Conventions item 3 | yes | yes | definition identical to the local copy |
| 4.1 | AlgebraicModuliForArithmeticGeometry 1.5 | yes | yes | rank `C(n+d, n)` and Hilbert–Serre |
| 4.1, Conventions | GroebnerGeometry 4.9 | yes | yes | defines the eventual polynomial in words |
| 4.4 | ZeroDimensionalIdeals 1.1 | yes | yes | items 1 and 5 of its equivalence |
| 5.4 | GroebnerGeometry 1.8 | yes | yes | `MonomialOrder.exists_pos_weight_lt` |
| 6.2 | ReflectionInvariantTheory 1.2 | yes | yes | freeness of the polynomial ring over `K[θ]` is its first step |
| 6.3, 6.5 | ZeroDimensionalIdeals 1.2 | yes | yes | the inequality for every `K ⊇ k` is stated there |
| 6.5 | GroebnerGeometry 1.10 | yes | yes | standard monomials under a field extension |
| 6.3, Conventions | ZeroDimensionalIdeals 2.1, 2.3 | yes | yes | consumed as Tau Ceti's `MvPolynomial.pointMultiplicity` |

- Source locators checked against the text: 19, all correct. Fulton 6 (§1.7 pp. 10–11, fulton2008 lines 553–567; §3.3 Theorem 3 p. 37, line 1567; §4.2 p. 46, line 1863; §5.3 pp. 57–58, lines 2276–2335; Corollary 3 p. 58, line 2344); Eder–Faugère 4 (lines 364, 379, 1970, 1973); Liang 3 (lines 31–34, 708–711, 787–790); Aschenbrenner 3 (lines 21–26, 886, 1129); Stacks 3 (algebra lines 6432, 6461, 13062).
- Library declarations opened at the pins: 49 of Tau Ceti and 22 of Mathlib, all present under the cited names and files; statements read for `MonomialOrder.IsRemainder`, `TauCeti.GradedModule.hilbertSerre_field`, `TauCeti.exists_homogeneous_coordinate_certificate`, the two Krull-dimension lemmas, `MvPolynomial.pointMultiplicity` with its sum and positivity, `TauCeti.finrank_eq_length_mul_finrank_residueField`, the length theorems, `Projectivization.affineChart_mk`.
- Cross-roadmap citations resolved: 12 supplier citations (table above) and 9 sections named in *Scope and ownership*, all on main. BernsteinKushnirenkoRootCounts names this roadmap and says, as this one does, that neither uses the other.
- Dependency check: `depcheck: 31 roadmaps, 131 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing changes outside the roadmap folder. The automatic checks all passed.
- Elaboration of `Suggested.lean`: no error, 20 `sorry` warnings and the `#check` output. The elaborated types were compared with the README statements: no binder lost, generality equal.
- One-tactic probe on a copy (`rfl`, `simp`, `infer_instance`, `simp` with the roadmap's definitions unfolded): none of the 20 admitted statements closes. The 11 proved statements are marked as API and not as targets.
- Duplication by object: the pinned Tau Ceti and Mathlib state none of the headlines (no Bézout theorem, no first or second criterion, no extension theorem, no degree bound); no open pull request or roadmap on main owns one besides those the README cites.
- Pull request text: title and description agree with the head (31 named theorems, 20 admitted, 11 proved, 5 owned definitions and one copy, the pins, the suppliers).

Downstream use: plane Bézout (`bezout_plane`, the title's theorem), 6 clauses: field algebraically closed → Mathlib; forms of degrees `m`, `n` → Mathlib `IsHomogeneous`; relatively prime → Mathlib `IsRelPrime`; zero set → 4.4 `projectiveZeroLocus`; multiplicity → 6.4 `projectivePointMultiplicity` on Tau Ceti's `MvPolynomial.pointMultiplicity` and charts; sum `m n` → `finsum`.
Downstream use: Bézout for `n` equations (`finrank_quotient_eq_prod_totalDegree`), 3 clauses: leading forms → Mathlib `homogeneousComponent` at `totalDegree`; finite codimension → `Module.Finite`; dimension `∏ deg fᵢ` → `Module.finrank`.
Downstream use: degree of the Hilbert polynomial (`ringKrullDim_quotient_eq_natDegree_hilbertPolynomial_add_one`), 4 clauses: homogeneous ideal → Mathlib; Hilbert function → local copy of MacaulayHilbertFunctions' definition; polynomial with its values in large degrees → hypothesis, existence from `TauCeti.GradedModule.hilbertSerre_field`; Krull dimension → Mathlib `ringKrullDim`.

Overlap check: read GroebnerGeometry, ZeroDimensionalIdeals, MacaulayHilbertFunctions (all on main, and the open revisions of the first two change no id cited here); the eventual Hilbert polynomial is GroebnerGeometry 4.9's and is not defined here, the multiplicity of a point is ZeroDimensionalIdeals 2.1's and is consumed in its Tau Ceti form, the Hilbert function is MacaulayHilbertFunctions' and is copied with a citation.

Source independence: 20 passages compared with 5 sources (Fulton, Eder–Faugère, Liang, Aschenbrenner, the Stacks Project), none shared; largest share Cox–Little–O'Shea IVA, 26 of 58 locators in the layers, whose text could not be read; contents compared with it through the sections cited only (Layers 1–4 and 6 draw on §2.9, Chapter 3, §4.2, §8.3 with Chapter 9, and §8.7; Layer 5 on none): independent, no run of chapters is followed with the same scope.

Research link: Layer 5 states degree bounds in the line of Hermann (1926), Dubé (1990), Mayr–Ritscher (2013) and Liang (2020); Layers 4 and 6 are the dimension theorem and Bézout's theorem as in Cox–Little–O'Shea (2015) and Fulton (2008). Rests on the README's references and on Liang's, Aschenbrenner's and Fulton's texts.

## Not verifiable

- Cox–Little–O'Shea, *Ideals, Varieties, and Algorithms* (4th ed.): paywalled; its 26 locators (among the sample: 1.1–1.3, 2.1, 3.2, 4.2, 4.5) were not checked against the text.
- Becker–Weispfenning, *Gröbner Bases*: paywalled; Theorem 5.64, Lemma 5.66, Theorem 5.68, Proposition 5.70 not checked.
- Cox–Little–O'Shea, *Using Algebraic Geometry*: paywalled; Chapter 3, Theorem (5.5), cited for 6.3, not checked.
- von zur Gathen–Gerhard, *Modern Computer Algebra*: paywalled; §21.7, cited for 5.1, 5.2 and 5.4, not checked.
- Dubé (1990): paywalled; cited by title only, no locator depends on it.
- The exact constants of 5.1 and 5.2 (`D + (m + d + 2)^(4^N)`, `deg f + (d + 2)^(8^n)`): no text read states them; Aschenbrenner's Theorem 3.4 has the shape with `A` and `b` of one degree bound.

## Source issues

- **Error** in ederfaugere2014 at Theorem 2.8, p. 6: the source says a finite `G` inside `I` whose S-polynomials all reduce to zero is a Gröbner basis for `I`; it should be the same statement with the further hypothesis that `G` generates `I`, since the empty set lies in every ideal; affects nothing.

## For the human reviewers

- **Not tested.** Cox–Little–O'Shea IVA carries 26 of the 58 source locators of the layers and could not be read: wording was not compared with it, and the arrangement only through the section numbers the README cites.
- **Scope.** The constants of 5.1–5.4 are those of the author's formalization, which the README names under *Prior formalization*; the open texts state bounds of the same shape (Aschenbrenner, Theorem 3.4) or sharper ones (Liang, Corollaries 38 and 42).
- **Licence.** The README says `Suggested.lean` follows the author's own lean-POLY (Apache-2.0, commit `ee86ee8`); the repository was not opened in this review.
- **Licence.** The Fulton link in the References is an archived copy of the author's University of Michigan page; the page itself did not answer. The book's Third Preface says the author makes the edition available without charge.
