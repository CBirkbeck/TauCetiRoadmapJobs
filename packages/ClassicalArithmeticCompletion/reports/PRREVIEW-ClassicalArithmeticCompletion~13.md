# Review of ClassicalArithmeticCompletion (pull request #4811 at dbb3079)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 79 changed lines since `7d85c93`. The review covered the four new units §§2.82–2.85, which state the moments of the descent number, the closure of log-concave sequences under convolution and reflection, the support, real zeros and log-concavity of Eulerian rows, and the central limit theorem for descents. Every identity, range restriction and Check value was recomputed (exactly up to n = 9, and n = 4 also by `decide` in Lean), and the central limit theorem elaborates against the pinned `MeasureTheory.TendstoInDistribution`. The new supplier, MathematicalStatisticsAsymptotic §1.2, is on `main` and creates no cycle, and neither the pinned libraries nor any other roadmap owns these objects. Accepted with no finding, three small corrections (the new supplier is missing from the supplier contracts, the two classical theorems give no source, and two sentences of the description are wrong) and two format notes, one on untouched text; the human reviewers have a licence question and a not-tested source.

## C01 — The new supplier MathematicalStatisticsAsymptotic has no entry under `## Exact supplier contracts`

§2.85's *Needs:* line (line 4543) cites MathematicalStatisticsAsymptotic §1.2. Every other roadmap that a *Needs:* line of this README cites has a `### From …` subsection in the contracts: NewtonPolygons, SchemeAndStackFoundations §2.22, AdelicAlgebraicGroups and the rest. This one has none. Layer 2's `### Dependencies` list also names neither it nor the new library inputs `ProbabilityTheory.gaussianReal`, `MeasureTheory.TendstoInDistribution`, `Polynomial.Splits`, `Finset.sum_comm` and `Finset.sum_nonneg`. A reader of the contracts therefore does not learn that Layer 2 now rests on a statistics roadmap, or what it assumes of it.

MathematicalStatisticsAsymptotic §1.2 states the Lindeberg–Feller theorem for independent centred square-integrable vectors in `EuclideanSpace ℝ (Fin k)` on spaces `(Ωₙ, μₙ)` that vary with n, and §2.85 uses it at k = 1. Would add a `### From TauCetiRoadmap.MathematicalStatisticsAsymptotic, §1.2` subsection saying that (used at k = 1 and transported to ℝ), and add the six names to Layer 2's list.

## C02 — §§2.83 and 2.85 state published theorems but give no source

78 of the 85 units of Layer 2 carry a locator. §2.83 is Hoggar's theorem that convolution preserves log-concavity of nonnegative sequences without internal zeros, and §2.85 is the asymptotic normality of the descent number. Both are published results, and neither unit gives a source, so a reader cannot trace them to the literature.

A citation for §2.83 has to keep its hypothesis (iii). Lawrence–Sawin's proof of Lemma A.2 (p. 91) cites Johnson–Goldschmidt, Theorem 1.4 (arXiv:math/0502548v2, p. 2), for this step. That paper's Definition 1.1 defines log-concavity by the quadratic inequality alone, so its theorem omits (iii), and §2.83's second Check, `(1, 0, 0, 1) ∗ (1, 1)`, refutes its wording. Would cite a source that keeps the no-internal-zeros hypothesis (Hoggar's own paper, which this review could not read), and give a locator for the central limit theorem for descents. Alternatively, say in one clause that each is proved here in full.

## C03 — Two sentences of the description do not hold for this folder

"the only other added lines are reference-list entries for sources the new units cite and one line per supplier naming the new consumer": this README gains no line naming MordellLawrenceVenkateshPartII, the consumer of §§2.82–2.85. Its 79 added lines are the four units. "Units without a source line derive their statement from the sections named in their *Needs:* line": §2.83's *Needs:* line names only `Finset.sum_comm` and `Finset.sum_nonneg`, and the unit proves its statement from first principles.

For the first sentence, either add the consumer to the overview's sentence "In the other direction, ArithmeticDynamics uses …" (line 13), or change the description to "one line naming the new consumer in the suppliers that list their consumers". For the second, add "except ClassicalArithmeticCompletion §2.83, which is proved from first principles", or drop the clause once §2.83 has a source (C02).

## N01 — Subscripts written with TeX braces stand outside code spans in §§2.83–2.85

These are `a_{r−s}` and `a_{k+1}` (line 4493), `G_{n+1}`, `r_{i+1}` and `r_{n−1}` (line 4514), and `B_{n,i}` and `Y_{n,i}` (lines 4533 and 4535). Would put them in code spans, as the neighbouring formulas are, or write `a_(r−s)` and `Y_(n,i)`, as the consumer does.

## N02 — Untouched text: in §7.26 (line 14347) the comparison with AA.3.4 does not say that both sides use the same basis of D

The bullet reads "left multiplication in an F-basis of D embeds SL₁(D) in `GL_n`, n=d², as a closed subgroup equal to the norm-one group SL₁(D) of AdelicAlgebraicGroups AA.3.4". In another basis the image is conjugate to AA.3.4's subgroup in `GL_n(F)`, not equal to it. Would read "in the F-basis of D in which AA.3.4 takes its left regular `GL_n`". This is for a separate pull request.

## Previous review

- The previous review (of another pull request's head, 30bbd1b) raised no finding. Its one format note, on §7.26, is not repaired: the bullet still reads as quoted in N02, in text this change does not touch, so it is carried as N02.

## Verified sound

### Adversarial table

| Statement (line) | Instances and values computed on each side | Result |
|---|---|---|
| §2.82 mean, n ≥ 1 (4468) | n=0: LHS 0, RHS −1/2 (excluded, as the Check says); n=1: 0=0; n=2: 1=1; n=3: 6=6; exact up to n=9 | holds; range sharp |
| §2.82 variance, n ≥ 2 | n=1: 0 against 1/6 (excluded); n=2: 1/2=1/2; n=3: 2=2; n=4: 10=10; exact up to n=9 | holds; range sharp |
| §2.82 second moment `n!(3n²−5n+4)/12` | n=1: 0 against 1/6; n=2: 1; n=3: 8; n=4: 64, also `decide` over S₄ in Lean; second moment minus n!·((n−1)/2)² gives n!(n+1)/12 | holds |
| §2.82 proof: pair count | ordered pairs: n−1 diagonal, 2(n−2) adjacent, (n−2)(n−3) far, total (n−1)²; probabilities 1/2, 1/6, 1/4; 12× the sum is 3n²−5n+4 | correct |
| §2.83 closure (4487) | (1,2,1)∗(1,1)=(1,3,3,1), 9 ≥ 3; zero and one-point sequences allowed; (1,1) on {0,1} reflects to {−1,0} | holds |
| §2.83 negative controls | (1,0,0,1)∗(1,1)=(1,1,0,1,1): 0 < 1·1, so (iii) is needed; (1,−1,1)∗(1,1)=(1,0,0,1): internal zeros, so (i) is needed | Checks true |
| §2.83 proof: (iii)+(iv) ⇔ `a_i a_j ≥ a_(i−1) a_(j+1)` | ⇐: shrinking to (i+1, k−1) forces positivity inside; minors `a_(x+d)a_(x+e) − a_x a_(x+d+e)` chain to one-step inequalities; rows k, k+1, columns 0, 1 give `c_k² − c_(k−1)c_(k+1)` | correct |
| §2.84(a) support (4506) | n=0: support {0}; reversing the first q+1 entries of Fin n gives exactly q descents (n=4, q=2: 2,1,0,3) | holds |
| §2.84(b) real simple negative roots | Sturm count of distinct negative roots of G_n is n−1 for n=2,…,9; G₃ has roots −2±√3; G₄=(1+x)(1+10x+x²) | holds |
| §2.84 recurrence `G_(n+1) = (1+nx)G_n + x(1−x)G_n′` | matches the rows exactly for n=1,…,8 (G₄ = 1+11x+11x²+x³); the constant term comes from (e) | holds |
| §2.84(c), q ≥ 1 | at q=0, natural subtraction would give 1 ≥ A(n,1), false for n ≥ 3 (A(3,1)=4); q ≥ 1 checked on rows n ≤ 9; n=0: 0 ≥ 0 | holds; range needed |
| §2.85 CLT (4529) | n=2: Z=±1/(2√2), variance 1/8 = (n+1)/(12n); n=3: p=(3±√3)/6, Σp=1, Σp(1−p)=1/3; Lindeberg sum is 0 once n > 1/ε² | holds |
| §2.85 in Lean | probe statement: `TendstoInDistribution (Ω := fun n => Perm (Fin n)) … atTop id (uniformOn univ) (gaussianReal 0 (1/12))` elaborates; needs a σ-algebra on `Perm (Fin n)` | writable at pin |
| §2.85 distribution-function form | `P(N(0,1/12) ≤ x) = Φ(x/√(1/12)) = Φ(√12·x)`; the limit is continuous, so the convergence holds at every x | holds |
| C01: MathematicalStatisticsAsymptotic §1.2 | states the multivariate Lindeberg–Feller theorem on `(Ωₙ, μₙ)` in `EuclideanSpace ℝ (Fin k)`; k=1 is §2.85's input; the README's contracts have no subsection for it | resolves; contract missing |
| C02: Johnson–Goldschmidt Def 1.1 / Thm 1.4 | (1,0,0,1) meets their Def 1.1; convolving with (1,1) fails at i=2; §2.83 keeps (iii) | source drops a hypothesis |

### Counts

- Source locators: the change adds 1 locator (Stanley, Exercises 1.49–1.50, §2.84, the same locator as §2.56 on `main`), which could not be read. None of the 15 seeded targets falls in the changed or affected passages, and the README flags no locator as unverified. For comparison, Lawrence–Sawin Appendix A pp. 90–91 (lawrence-sawin lines 4229–4254) and Johnson–Goldschmidt pp. 1–2, 7 and 9 (johnson-goldschmidt lines 22–53, 295–300, 426–428) were read.
- Library declarations opened at the pins: `MeasureTheory.TendstoInDistribution` (Mathlib/MeasureTheory/Function/ConvergenceInDistribution.lean:64, with Ω varying with the index), `ProbabilityTheory.gaussianReal` (Probability/Distributions/Gaussian/Real.lean:220, variance in ℝ≥0), `Polynomial.Splits` (Algebra/Polynomial/Splits.lean:35), `Fintype.card_perm` (Data/Fintype/Perm.lean:156), `Finset.prod_comm` and its additive form (BigOperators/Group/Finset/Sigma.lean:121), `instIsProbabilityMeasure_uniformOn_univ` (Probability/UniformOn.lean:94). From Tau Ceti: `Matrix.det_mul_eq_sum_prod_mul_det_submatrix` (LinearAlgebra/Matrix/Divisibility.lean:183) and `TauCeti.LogConcave` (Analysis/Convex/LogConcave.lean:73, which is about functions, not sequences).
- Duplication: the pins have no Eulerian numbers, no discrete log-concavity, no Newton inequalities and no Lindeberg–Feller theorem. No roadmap on `main` or at the open heads owns the descent moments, the convolution theorem, real-rootedness of Eulerian polynomials or the descent CLT. StochasticOrders' log-concave convolution is about Lebesgue densities.
- Cross-roadmap citations resolved: MathematicalStatisticsAsymptotic §1.2 (on `main`, unchanged by the pull request; it cites neither this roadmap nor its consumer). MordellLawrenceVenkateshPartII §§8.3 and 8.8 and its contract bullets cite §§2.82–2.85 at this head, and their wording matches the new units. The internal links to §§2.18, 2.39 and 2.82–2.84 resolve.
- Dependency check, verbatim: `depcheck: 48 roadmaps, 182 edges, 0 problem(s)`. No UPWARD, CYCLE or `moved:` line.
- Automatic checks: the only failure is the TeX-brace scan at lines 4493, 4514, 4533 and 4535 (real, N01). The bare `import Mathlib` note is not a remark.
- Elaboration: `lake env lean` on `TauCetiRoadmap/ClassicalArithmeticCompletion/Suggested.lean` gives 45 `sorry` warnings, no other diagnostic and no `set_option`. The file is unchanged against `main`. A probe statement of §§2.82 and 2.85 elaborates, and its two `decide` checks on S₄ (Σ des = 36, Σ des² = 64) pass.
- Record: 8 layers at the merge base, 0 removed or retitled; Layer 2 goes from 81 to 85 sections, with 0 removed. The ids 2.82–2.85 were unused at the merge base. No change lies outside roadmap folders the pull request owns. #2772 and #4770 also change this README and both merge cleanly with this head.

Downstream use: MordellLawrenceVenkateshPartII §8.3 (second moment (n+1)/6 and log-concavity of the Eulerian difference law), 5 clauses: difference law `β_j = Σ α_q α_(q−j)` → MordellLawrenceVenkateshPartII §8.2; mean and variance of the descent number → §2.82; support and log-concavity of each row → §2.84(a), (c); reflection and convolution preserve (i)–(iv), with the support → §2.83; row symmetry → §2.39(b).

Downstream use: MordellLawrenceVenkateshPartII §8.8 (normal limit of the descent count over √n), 3 clauses: law of the descent count under uniform `Perm (Fin n)` → §§2.18, 2.85; limit `N(0, 1/12)` → Mathlib `ProbabilityTheory.gaussianReal`; convergence in law on varying spaces → Mathlib `MeasureTheory.TendstoInDistribution`.

Overlap check: read AnalyticNumberTheoryPartI (main; open #3027), NumberFieldArithmetic (main; open #4770) and EffectiveDiophantineMethods (main) from the two vocabulary lists (the results-and-headings list is empty). By object, read MathematicalStatisticsAsymptotic, MordellLawrenceVenkateshPartII, SheafConvolutionOnAbelianVarieties, StirlingLahAndBellNumbers and StochasticOrders. None of them owns the descent moments, the convolution theorem, the Eulerian real zeros or the descent CLT, so this roadmap owns all four. Lindeberg–Feller is owned by MathematicalStatisticsAsymptotic §1.2 and cited here; StirlingLahAndBellNumbers and SheafConvolutionOnAbelianVarieties cite §§2.18 and 2.39 as owned here.

Source independence: changed passages only: 8 passages compared (the statement and the proof route of each of §§2.82–2.85) with 2 sources, Lawrence–Sawin Appendix A (pp. 90–91) and Johnson–Goldschmidt (§1 and §3, pp. 1–2 and 9); nothing shared beyond standard terms ("log-concave", "convolution"). Stanley, the only source the changed passages cite (1 of 1 new locators), could not be read. The largest share in the README is Johnston, *Notes on Galois Modules*, 65 of 961 bracketed source lines. Contents were not compared: the change adds units at the end of Layer 2 and adds, removes or reorders no layer.

Research link: §§2.82–2.85 supply the Eulerian moment, log-concavity and normal-limit inputs of Lawrence–Sawin's Appendix A (Lemmas A.2–A.3, p. 91; Annals 2025) and of Lawrence–Venkatesh's Lemma 10.3, consumed by MordellLawrenceVenkateshPartII §§8.3 and 8.8. Layer 7 reaches Taylor's theorem on Fröhlich's conjecture. This rests on the README and on Lawrence–Sawin, read.

## Not verifiable

- Stanley, *Enumerative Combinatorics, Volume 1*, second edition, Exercises 1.49 and 1.50(a)–(b), p. 124, with solutions p. 177 (cited by §2.84 and, on `main`, by §2.56). The sources service would not accept the posted PDF the README links as the author's own page, and the operator's local sources do not hold the book.

## Source issues

- **Misprint** in lawrence-sawin at Appendix A, the paragraph proving (9) after the GO computation of Lemma A.1, p. 90: the source says the Eulerian numbers approximate a normal law of variance √n/12; it should be variance (n+1)/12, that is standard deviation about √(n/12); affects nothing.
- **Error** in johnson-goldschmidt at Definition 1.1 with Theorem 1.4, pp. 1–2 (arXiv:math/0502548v2): the source defines log-concavity by the quadratic inequality alone and asserts that convolutions of log-concave sequences are log-concave; it should require no internal zeros, since (1,0,0,1)∗(1,1) = (1,1,0,1,1) fails; affects a stated result.

## For the human reviewers

- **Licence.** The README's Stanley entry links math.mit.edu/~rstan/ec/ec1.pdf as "the author's posted PDF". The sources service would not classify that URL as the author's own page, so whether the copy may be read is for a human to settle.
- **Not tested.** Stanley, the only source the changed passages cite, could not be read, so §2.84's source sentence was not compared with its wording.
- **Restatement carried forward.** `TauCetiRoadmap/ClassicalArithmeticCompletion/Suggested.lean` still declares `HasStrongApproximation` and `strongApproximation`, as `TauCetiRoadmap/AdelicAlgebraicGroups/Suggested.lean` does (`HasStrongApproximation`, `hasStrongApproximation_of_simplyConnected`); this change leaves both untouched.
