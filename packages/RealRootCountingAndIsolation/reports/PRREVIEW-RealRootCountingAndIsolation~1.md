# Review of RealRootCountingAndIsolation (pull request #4758 at 1e7361a)

**Verdict:** needs changes

**Summary.** Changes are needed for one finding: the prose target of 6.4 on isolating the real roots by bisection is false when a root is a subdivision point (`f = x` on `[−1, 1]` cut at `0`). Every statement of `Suggested.lean` and every numerical Check that was recomputed came out true, the supplier citations resolve, and no other roadmap owns a target of this one. There are two small corrections and one format note. None of the six cited books could be read from a legal place, so no locator was checked against its text; that, the textbook-only sources and the author's own prior formalization are left to the human reviewers.

## R01 (P2) — The prose target of 6.4 is false when a real root is a subdivision point

An implementer who formalizes the sentence as written proves something false, and a reader takes the output of the subdivision for a complete list of the roots when it is not. In 6.4 (README line 767) the prose target says that, from an interval containing all real roots, "the intervals with `V = 1` isolate the real roots and those with `V = 0` contain none".

Take `f = x`, squarefree, on `[−1, 1]`, with `N = 1`, a subdivision that `exists_forall_intervalSignVariations_le_one` allows. On `[−1, 0]` the transform is `(0·y − 1) = −1`, so `V = 0`; on `[0, 1]` it is `y`, with coefficients `0, 1`, so `V = 0`. No interval has `V = 1`, yet `0` is a root, and it lies in both closed intervals with `V = 0`. The roadmap's own 6.3 says what is true: `V` counts the roots of the open interval, and its Check on `x(x − 3)` shows an endpoint root with `V = 0`.

The smallest change is to the sentence: each open subinterval with `V = 1` contains exactly one real root, each with `V = 0` contains none, and the real roots not found this way are subdivision points, at which `f` vanishes (they are seen by evaluating `f` there).

## C01 — The Bernstein form of `V_{a,b}` in 5.2 assumes `a < b` where `a ≠ b` suffices

`intervalSignVariations_eq_signVariations_of_eq_sum` (5.2, README line 604; `Suggested.lean` line 504) assumes `a < b`, while the basis statement of 5.1 that supplies the coefficients assumes only `a ≠ b`, and 6.2 and 7.1 use `V_{a,b}` with `a > b`. The transform of `bernsteinBasis n a b i` is `C(n, i) yⁱ` for every `a ≠ b` (the factors `(b − a)ⁱ (b − a)ⁿ⁻ⁱ / (b − a)ⁿ` cancel without any sign condition), so the statement holds for `a > b` too: `f = x`, `a = 3`, `b = 1` has Bernstein coefficients `3, 1` and transform `3 + y`. Stating it for `a ≠ b` would match 5.1; if `a < b` is kept to follow the source, a clause saying so would do.

## C02 — The description lists two bordering open pull requests and leaves out a third

The description says "Two open PRs border it" and names the roadmaps on Routh–Hurwitz criteria and on positive operators. The open roadmap PolynomialRemainderSequencesAndResultants (pull request #4757) states, in its Layer 6, the rank and the signature of the Bézout matrix, with the Tarski query as the signature for `f` and `f′ q % f` as a prose corollary; these are the theorems that *Scope* here calls "a neighbouring subject" and attributes only to the book. That roadmap also names Hermite's root count through the congruence of 4.4 as its downstream use. The description would be right with a third entry: PolynomialRemainderSequencesAndResultants, Layer 6, owns the rank and signature of the Bézout matrix; 4.4 here is the congruence relating the two matrices; neither states the other's theorem.

## N01 — Three neighbouring roadmaps are named by description or not at all in *Scope*

*Scope* refers to "the roadmap on Routh–Hurwitz criteria and stable polynomials" and "the roadmap on positive operators and Müntz theorems", and gives no owner for the Bézout rank and signature theorems. A reader cannot search for these. Their names are RouthHurwitzAndStablePolynomials §4.1, PositiveOperatorsAndMuntzTheorems §3.2 and PolynomialRemainderSequencesAndResultants Layer 6.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 intermediate value characterization | `ℚ`, `x² − 2` on `(0, 2)`; `x² − c` on `[0, c + 1]` | `f(0) f(2) = −4 < 0`, no rational root; `−c < 0 < c² + c + 1` | true | none |
| 1.2 maximal real fields | `ℂ`; `ℚ ⊂ ℚ(√2)`; quadratic minimal polynomial over real closed `R` | `−1 = i²`, not semireal; proper real extension; `(β + p/2)² = −d²`, so `−1` a square | true | none |
| 2.1 parity of variations | `[−2, 0, 3, −1]`; `[1, 0, −2]`; `[]`; `[0, 0]` | Var `2`, signs `−, −`; Var `1`, signs `+, −`; Var `0`, signs `0, 0` twice | true | none |
| 2.2 reflection bound | 5000 random sparse integer polynomials; `x³ − x`; `0` | bound held in all; `1 + 1 + 1 = 3`; `0 ≤ 0` | true | none |
| 2.2 split case | `x⁴ − 3x² + 2x`; `2(x − 1)` over `ℤ`; `x³ − x² + x − 1` | Var `2`, root `1` twice; Var `1`, one root; Var `3`, one positive root, hypothesis fails | true | none |
| 2.3 parity and Descartes | `x³ − 3x + 1`; `−x³ + 2x²`; `x`; `x² − 2` over `ℚ` | `2 = 2 + 0`; one root, signs `2, −1` differ; none, signs equal; Var `1`, count `0` | true | none |
| 3.1 Fourier sequence | `x³ − 2x + 1` at `0`, `±∞`; `f = 0` | `[1, −2, 0, 6]`: `2 = Var(f)`; `−∞` signs alternate: `3`; `+∞`: `0`; `[0]`: `0 = natDegree 0` | true | none |
| 3.2 one-sided variations | `(x − 1)²(x + 1)` at `1`; `x² + 1` at `0`; zero block of length `k` | left `2 = 0 + 2 + 0`, right `0`; left `2 = 0 + 0 + 2`; surplus `k + [s ≠ (−1)ᵏ t] − [s ≠ t]`, even and `≥ 0` | true | none |
| 3.3 Budan–Fourier | `(x − 1)²(x + 2)` at `−3, 0, 1`; `(x − 1)(x² + 1)` at `0`; `a = b` | Var `3, 2, 0`: losses `2`, `3` equal the counts; `3 = 1 + 2`; `0 = 0 + 0` | true | none |
| 3.4 ordered field | `(x − 1)(x − 2)(x + 3)` over `ℚ`; `x² + 1` on `(−1, 1]`; `x² − 2` on `(0, 2]` | Var `2` at `0`, `0` at `2`, two roots; loss `2`, count `0`; loss `1 ≥ 0` | true | none |
| 4.1 entries, Horner determinant | `Her(2x² − 3x + 1, x² + 1)` by traces modulo `f`; 300 random `f`, degree `1`–`5` | `[[13/4, 21/8], [21/8, 37/16]]`, the power sums over `1, 1/2`; `det H = (−1)^{n(n−1)/2} lcⁿ` each time | true | none |
| 4.2 rank | characteristic `3`, `x² + x`; `5`, `x²(x + 1)`; `2`, `x²`; `3`, `x³ − x`; `f = 0` | `[[2, 2], [2, 1]]`, rank `2`; rank `2`, and `1` for `g = x`; `Her = 0` against one root; determinant `1`, rank `3`; `0 = 0` | true | none |
| 4.3 inertia and signature | `(x − 1)(x + 2)(x² + 1)`, `g = 1, x, x − 1`; `x⁴ + 1`; `x²(x − 1)`; `f = 0` | `(3, 1), (2, 2), (1, 2)`, signatures `2, 0, −1`; minors `4, 0, 0, 256`, inertia `(2, 2)`; `(2, 0)`, rank `2`; empty, `0` | true | none |
| 4.4 Hermite and Bézout | 300 random pairs, `f` not monic, `deg g` up to `6`; `3x + 4`, `g = x`; `x² − 1`, `g = x²` unreduced | both sides equal exactly; both `[[−12]]`; `[[0, 0], [0, 2]]` against `[[2, 0], [0, 2]]` | true | none |
| 5.1 definitions, basis | `−33x³ + 69x² − 30x + 4` on `[0, 1]`; transform of `bernsteinBasis n a b i` | `4, −18, 21, 10 = C(3, i)·(4, −6, 7, 10)`; `C(n, i) yⁱ` for every `a ≠ b` | true | C01 |
| 5.2 Descartes on an interval | `(x − 1)(x − 2)²(x − 5)` on `[0, 3]`; `a = b`; `x − 1` on `[0, 1]`; `f = x`, `a = 3`, `b = 1` | `20, −52, 21, 8, −4`: `V = 3`, roots `1, 2, 2`; `f(a)(1 + y)ⁿ`, `V = 0`; `−1`, count `0`; `3 + y` against coefficients `3, 1` | true | C01 |
| 6.1 normal polynomials, sector | 3000 random pairs of normal integer polynomials, `x > 0` rational; `X² − 2sX + s² + t²` | product normal and `Var((X − x)A) = 1` each time; normal iff `s ≤ 0`, `t² ≤ 3s²`; a single outside root is real and positive | true | none |
| 6.2 three circles | `(x − 1/2)(x² + 100)` on `[0, 1]` and reversed; `x − 1` on `[0, 1]`; `(x − 1/2)²`; apex | `−50, −50, 99/2, 101/2`, `V = 1`, reversed list; `V = 0`; `V = 2`; distance to centre `1/√3`, the radius | true | none |
| 6.3 short intervals | `x(x − 3)` on `[0, 1]`, `[−1, 0]`, `[2, 3]`; `x² − 2` on `[1, 2]`; `x(x − 1)` on `[−1/2, 3/2]` | `V = 0`, count `0` thrice; `V = 1`, one root; `V = 2`; discs within `(√3/2)(b − a)` of the midpoint | true | none |
| 6.4 termination | `(x − 1/3)(x − 2/5)(x² + 1)` on `[0, 1]`; `x³ − 2x − 5` on `[−4, 4]` | first `N = 3`, `V = 0, 0, 1, 1, 0, 0, 0, 0`; first `N = 2`, `V = 0, 0, 0, 1` | true | none |
| 6.4 prose target on isolation | `f = x` on `[−1, 1]`, `N = 1` | `V = 0` on `[−1, 0]` (transform `−1`) and on `[0, 1]` (transform `y`); root `0` in both | false | R01 |
| 7.1 Vincent, isolation | `[1; 1, …]` with `x² − x − 1`, `(x − 3/2)(x − 8/5)(x² − x − 1)`, `(x² − x − 1)²`; denominators `3/2`; `[1; 2]`; denominators `2⁻ᵏ` | `1` for `m ≤ 9`; `3, 2, 2, 1, …` equal to the root counts; `2` for `m ≤ 11`; `1, 0, …`; `1, 0, …`; `2` for `m ≤ 29`; transform `= qₘⁿ` times that of the interval | true | none |

- Source locators checked against the text: 0 of about 59 (no cited text could be read; see below).
- Library declarations opened at the pins: 41 (Mathlib `1b1ccf4`, Tau Ceti `2fd255d`), among them `List.signVariations`, `List.firstSign`, `TauCeti.Sturm.signVariationsAt`, `signVariationsAtBot`, `signVariationsRight`, `Polynomial.tarskiQuery`, `sigPos`, `IsRealClosed`, `IsSemireal`, `SimpContFract.determinant`, `Matrix.det_aeval_eq_prod_roots_charpoly`, `Matrix.rank_map`; each says what the README says of it.
- Cross-roadmap citations resolved: 9 (HypergeometricMotives §3.8 with its `bezout` definition, identical to the copy; QuadraticFormInvariantsPartII §6.0; ZeroDimensionalIdeals §2.3, §3.1, §3.2; EffectiveDiophantineMethods §0.2; ComputationalNumberTheory §4.19; RealAlgebraicGeometry Layers 1 and 3; and at open heads RouthHurwitzAndStablePolynomials §4.1 and PositiveOperatorsAndMuntzTheorems §3.2).
- Automatic checks: all passed. Dependency check output: `depcheck: 45 roadmaps, 155 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: 41 `sorry` warnings, nothing else. The elaborated type of each of the 57 declarations was compared with its README statement; three definitions (`sector`, `diameterDisc`, `circumscribedDiscs`) need only a field with a linear order and so do not carry the real closed hypothesis, which every theorem about them carries; nothing changed.
- One-tactic probe (`rfl`, `simp`, each also after `intros`) on a copy: none of the 41 admitted theorems closes.
- No file outside the roadmap folder is changed.
- Downstream use: Budan–Fourier (`budan_fourier`, from the Summary and the module docstring), 6 clauses: real closed ordered field → Mathlib `IsRealClosed`; `Der(f)` → `fourierSequence` (3.1); variations at a point → `TauCeti.Sturm.signVariationsAt`; `a ≤ b` → hypothesis; roots in `(a, b]` with multiplicity → `Polynomial.roots`, `countP`; even surplus → `∃ k`.
- Downstream use: Hermite's theorem (`rank_hermiteMatrix`, `sigPos_sigNeg_hermiteMatrix`), 6 clauses: `Her(f, g)` → `hermiteMatrix` (4.1) on Mathlib `Algebra.trace`, `AdjoinRoot`; characteristic hypothesis → `ringChar`; inertia → Mathlib `sigPos`, `sigNeg`; `R[i]` → `QuadraticAlgebra R (-1) 0`, a domain in the file through its Tau Ceti imports; Tarski query → `Polynomial.tarskiQuery f g`; distinct roots → `Multiset.toFinset`.
- Downstream use: Vincent's theorem (`vincent`), 5 clauses: archimedean ordered field → Mathlib `Archimedean`; squarefree → Mathlib `Squarefree`; continued fraction, numerators, denominators → Mathlib `SimpContFract`, `GenContFract.nums`, `GenContFract.dens`; transform → `homographicTransform` (5.1); for all large `m` → `∃ M, ∀ m ≥ M`.

Overlap check: read UniformQuantifierEliminationForRealClosedFields, PolynomialRemainderSequencesAndResultants, RouthHurwitzAndStablePolynomials, PositiveOperatorsAndMuntzTheorems, RealAlgebraicGeometry, RealSurfacePeriodIndex, and also ZeroDimensionalIdeals and HypergeometricMotives; the Bézout matrix is shared and owned by HypergeometricMotives §3.8 (copied here and cited); the rank and signature of the Bézout matrix are owned by PolynomialRemainderSequencesAndResultants Layer 6 and are not targets here; the Möbius transform of RouthHurwitzAndStablePolynomials §4.1 is an instance of `homographicTransform`, owned here under another name; the trace form over `ℝ` in several variables is owned by ZeroDimensionalIdeals §3 and Layer 4 is the univariate form over a real closed field; nothing else shared. Ownership was also searched in the 38 open pull requests whose files were available: nothing shared.

Source independence: 0 passages compared with 0 sources, because none of the six cited texts could be read; largest share Basu–Pollack–Roy, 43 of 59 locators; its table of contents was not opened, and by the README's own theorem numbers the layers do not map one to one onto a run of its sections (Layers 2, 3 and 6.1 all draw on its §2.2, Layer 4 on Chapters 4 and 9, Layer 6 on Chapters 2 and 10, Layer 7 on another book): not established as independent, no dependence seen.

Research link: Layers 5–7 state the correctness of the Descartes and continued-fraction methods of real root isolation (Basu–Pollack–Roy 2006, §10.2; Akritas 1989; Mignotte 1992) and Layer 4 Hermite's root count (Bochnak–Coste–Roy 1998); this rests on the README's references alone, the texts were not read, and the README names no later theory that uses them.

## Not verifiable

- Basu–Pollack–Roy, every locator (43 mentions, among them Theorems 2.11, 2.33, 2.35, 4.57, 10.44, Propositions 9.20, 10.27, 10.32, Remark 10.46): the publisher's page is paywalled and the authors' pages tried did not answer or did not have the file.
- Bochnak–Coste–Roy, Mignotte, Prestel–Delzell: resolve only to a paywalled publisher.
- Akritas, McNamee: no legal copy found.
- The README's two reports of errors in sources (the missing endpoint condition in Basu–Pollack–Roy's Theorem 10.44 and the missing squarefreeness in McNamee's Theorem 3.3.3): the counterexamples were recomputed (`x − 1` on `[0, 1]` gives `V = 0`; `(x² − x − 1)²` gives `2` variations for `m ≤ 11`), but the printed statements were not read.
- The exhaustive Check of 4.2 over `𝔽₅` was not rerun; the three single instances in characteristics `2`, `3` and `5` were.

## Source issues

- none

## For the human reviewers

- **Not tested.** Basu–Pollack–Roy carries 43 of about 59 locators and could not be read, nor could the five other books: wording and arrangement were not compared with any source, and no page or theorem number was confirmed.
- **Scope.** All six sources are textbooks or monographs (1989–2007) and the headline theorems are classical; the README names no downstream consumer and no research article. PolynomialRemainderSequencesAndResultants (open) names Hermite's root count as a use of its Layer 6.
- **Licence.** The README (`## Prior formalization`) says most of Layers 1–7 is formalized in the author's own repository `bjbraams/lean-POLY` (Apache-2.0, commit `41d413c`, `POLY/RealRoots/`); the Lean statements here were not compared with those files.
