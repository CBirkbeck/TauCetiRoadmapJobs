# Review of ClassicalArithmeticCompletion (pull request #4811 at efa4dca)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 79 changed lines since `7d85c93`. The change is the four new units §§2.82–2.85 (moments of the descent number; closure of log-concave sequences under convolution and reflection; support, real zeros and log-concavity of the Eulerian rows; the central limit theorem for descents); every identity, range restriction, proof step and Check value in them was recomputed (exactly for n ≤ 9) and holds, the new supplier MathematicalStatisticsAsymptotic §1.2 is on `main` with no cycle, and nothing in the pinned libraries or another roadmap owns these statements. Accepted with no finding; the folder is unchanged since the previous review, so its three small corrections (the new supplier is absent from the supplier contracts, two classical theorems carry no source, two sentences of the description do not hold for this folder) and its format notes stand, three format notes in all, one on untouched text. The human reviewers have one licence question and one source that was not tested.

## C01 — The new supplier MathematicalStatisticsAsymptotic has no entry under `## Exact supplier contracts`

The *Needs:* line of §2.85 (line 4543) cites MathematicalStatisticsAsymptotic §1.2, and that is the only place in the README where the roadmap is named. Every other roadmap a *Needs:* line cites has a `### From …` subsection saying what is assumed of it, and Layer 2's `### Dependencies` list names neither this supplier nor the new library inputs (`ProbabilityTheory.gaussianReal`, `MeasureTheory.TendstoInDistribution`, `Polynomial.Splits`, `Finset.sum_comm`, `Finset.sum_nonneg`). A reader of the contracts does not learn that Layer 2 now rests on a statistics roadmap.

§1.2 there states the Lindeberg–Feller theorem for independent centred square-integrable vectors in `EuclideanSpace ℝ (Fin k)` on spaces `(Ωₙ, μₙ)` varying with n; §2.85 uses it at k = 1 and reads the limit as `gaussianReal 0 (1/12)` on ℝ. Would add a subsection `### From TauCetiRoadmap.MathematicalStatisticsAsymptotic, §1.2` saying exactly that, and add the names to Layer 2's list.

## C02 — §§2.83 and 2.85 state published theorems and give no source

§2.83 is Hoggar's theorem (convolution preserves log-concavity of nonnegative sequences without internal zeros) and §2.85 is the asymptotic normality of the descent number; neither unit has a source line, so a reader cannot trace either to the literature, while nearly every other unit of Layer 2 has one.

A source for §2.83 must keep hypothesis (iii). The reference the consumer's source uses for this step (Lawrence–Sawin, proof of Lemma A.2, p. 91, citing Johnson–Goldschmidt, Theorem 1.4) does not: its Definition 1.1 is the quadratic inequality alone, and §2.83's own second Check, `(1, 0, 0, 1) ∗ (1, 1) = (1, 1, 0, 1, 1)`, refutes the theorem as worded there. Would cite a source that states the no-internal-zeros hypothesis, and one for the descent central limit theorem; or say in one clause in each unit that the statement is proved here in full from the named inputs.

## C03 — Two sentences of the description do not hold for this folder

"The only other added lines are reference-list entries for sources the new units cite and one line per supplier naming the new consumer": this README gains no line naming MordellLawrenceVenkateshPartII, which consumes §§2.82–2.85; its 79 added lines are the four units. "Units without a source line derive their statement from the sections named in their `*Needs:*` line": the *Needs:* line of §2.83 names only `Finset.sum_comm` and `Finset.sum_nonneg`; the unit is proved from first principles.

For the first, write "one line naming the new consumer in the suppliers that list their consumers" (or add the consumer to the overview sentence that begins "In the other direction, ArithmeticDynamics uses …", line 13). For the second, add "except ClassicalArithmeticCompletion §2.83, which is proved from first principles".

## N01 — Subscripts with TeX braces stand outside code spans in §§2.83–2.85

`a_{r−s}`, `a_{k+1}` (line 4493), `G_{n+1}`, `r_{i+1}`, `r_{n−1}` (line 4514), `B_{n,i}`, `Y_{n,i}` (lines 4533, 4535). Would put them in code spans like the neighbouring formulas.

## N02 — §2.85 names `TendstoInDistribution` without its namespace

The declaration is `MeasureTheory.TendstoInDistribution` (lines 4529 and 4543); `ProbabilityTheory.gaussianReal` beside it is given in full.

## N03 — Untouched text: §7.26 (line 14347) does not say that the comparison with AA.3.4 uses the same basis of D

"left multiplication in an F-basis of D embeds SL₁(D) in `GL_n`, n=d², as a closed subgroup equal to the norm-one group SL₁(D) of AdelicAlgebraicGroups AA.3.4": in another basis the image is a `GL_n(F)`-conjugate of that subgroup, not equal to it. Would say "in the F-basis in which AA.3.4 takes its left regular `GL_n`". For a separate pull request.

## Previous review

- The previous review, of an earlier head, raised no finding. The folder has not changed since that head, so its small corrections and format notes are not repaired: the contracts still lack MathematicalStatisticsAsymptotic (C01), §§2.83 and 2.85 still have no source (C02), the description still reads as quoted (C03), the braces remain (N01), and the §7.26 bullet is as quoted (N03, untouched text). None blocks.

## Verified sound

### Adversarial table

| Statement (line) | Instances and values computed on each side | Result |
|---|---|---|
| §2.82 mean `Σ q·A(n,q) = n!(n−1)/2`, n ≥ 1 (4468) | n=0: 0 vs −1/2 (excluded); n=1: 0=0; n=2: 1=1; n=3: 6=6; n=4: 36=36; n=9: 1451520 both | holds; range sharp |
| §2.82 variance `n!(n+1)/12`, n ≥ 2 | n=1: 0 vs 1/6 (excluded); n=2: 1/2; n=3: 2; n=4: 10; n=5: 60; n=9: 302400, both sides | holds; range sharp |
| §2.82 second moment `n!(3n²−5n+4)/12` | n=1: 0 vs 1/6; n=2: 1; n=3: 8; n=4: 64; n=5: 540; n=9: 6108480, both sides | holds for n ≥ 2 |
| §2.82 proof: pair count | n−1 diagonal, 2(n−2) adjacent, (n−2)(n−3) far, total (n−1)²; weights 1/2, 1/6, 1/4; 12×sum = 3n²−5n+4 | correct |
| §2.83 closure (4487) | (1,2,1)∗(1,1) = (1,3,3,1), 9 ≥ 3; 3000 random pairs satisfying (i)–(iv), entries 0–6, length ≤ 5: convolution satisfies (i)–(iv) every time | holds |
| §2.83 negative controls | (1,0,0,1) meets (i),(ii),(iv); ∗(1,1) = (1,1,0,1,1), 0 < 1·1. (1,−1,1) meets (ii)–(iv); ∗(1,1) = (1,0,0,1) | Checks true |
| §2.83 proof: (iii)+(iv) ⇔ `a_i·a_j ≥ a_(i−1)·a_(j+1)`, i ≤ j | ⇐: i=j is (iv); a_i, a_k ≠ 0 forces a_(i+1)·a_(k−1) ≥ a_i·a_k > 0, inward. Minor rows k,k+1, cols 0,1: `c_k² − c_(k−1)c_(k+1)` | correct |
| §2.84(a) support (4506) | n=0: {0}; n ≤ 9: support {0..n−1}; the permutation i ↦ q−i (i ≤ q), i ↦ i has descents exactly 0..q−1 for all n ≤ 6, q < n | holds |
| §2.84(b) monic, n−1 distinct negative roots | Sturm count on (−∞, 0] equals n−1 and G_n squarefree for n = 2..9; G₃ roots −2±√3; n=1: G₁ = 1 | holds |
| §2.84 proof: `G_(n+1) = (1+nx)G_n + x(1−x)G_n′` | exact coefficient match n = 1..8; follows from §2.39(c) with q+1 ↦ q; sign of `G_(n+1)(r_i)` is that of −G_n′(r_i), negative at the top root | correct |
| §2.84(c), q ≥ 1 | rows n ≤ 9 all pass; with natural subtraction at q=0 it would read 1 ≥ A(n,1), false for n=3 (4); n=0,1: 0 ≥ 0 | holds; range needed |
| §2.85 CLT (4529) | n=2: Z = ±1/(2√2), variance 1/8 = 3/24; n=3: p = 1/(3∓√3) ≈ 0.789, 0.211, Σp = 1, Σp(1−p) = 1/3; summands ≤ 1/√n < ε once n > 1/ε² | holds |
| §2.85 distribution-function form | N(0, 1/12) has σ = 1/√12, so P(≤ x) = Φ(√12·x); continuous, so convergence at every x | holds |
| C01: MathematicalStatisticsAsymptotic §1.2 | on `main`: multivariate Lindeberg–Feller on `(Ωₙ, μₙ)` in `EuclideanSpace ℝ (Fin k)`; README names the roadmap once, at line 4543 | resolves; contract missing |
| C02: Johnson–Goldschmidt Def. 1.1, Thm 1.4 | u = (1,0,0,1): 0 ≥ 0, 0 ≥ 0, 1 ≥ 0, so log-concave by Def. 1.1; ∗(1,1) fails at i = 2 (0 < 1) | source lacks (iii) |

### Counts

- Source locators: the change adds one (Stanley, Exercises 1.49 and 1.50(a)–(b), in §2.84; the locator §2.56 already carries on `main`), not readable. No seeded target lies in the changed or affected passages (all are in Layers 1 and 3–7), and the README flags no locator as unverified. Read for comparison: lawrence-sawin lines 4229–4254 (pp. 90–91), johnson-goldschmidt lines 21–53 (pp. 1–2).
- Library declarations opened at the pin: `MeasureTheory.TendstoInDistribution` (Mathlib/MeasureTheory/Function/ConvergenceInDistribution.lean:64, `Ω i` depending on the index), `ProbabilityTheory.gaussianReal` (Probability/Distributions/Gaussian/Real.lean:220, variance in ℝ≥0), `Polynomial.Splits` (Algebra/Polynomial/Splits.lean:35), `Fintype.card_perm` (Data/Fintype/Perm.lean:156), `Finset.prod_comm` with its additive form (Algebra/BigOperators/Group/Finset/Sigma.lean:121), `Finset.sum_nonneg` (Algebra/Order/BigOperators/Group/Finset.lean:161).
- Duplication: the pinned Mathlib and Tau Ceti have no Eulerian numbers (the only "Eulerian" hits are graph trails) and no Lindeberg–Feller theorem. The ids 2.82–2.85 were unused at the merge base.
- Cross-roadmap citations resolved: MathematicalStatisticsAsymptotic §1.2 (on `main`, not changed by the pull request, cites neither this roadmap nor its consumer). MordellLawrenceVenkateshPartII §§8.3, 8.8 and its contract bullets cite §§2.82–2.85 at this head with matching statements. Internal links to §§2.18, 2.39 and 2.82–2.84 resolve; §2.39(a),(b),(c),(e) say what the new proofs use.
- Dependency check, verbatim: `depcheck: 48 roadmaps, 182 edges, 0 problem(s)`. No UPWARD, CYCLE or `moved:` line.
- Automatic checks: the only failure is the scan for TeX braces outside code spans, real, at lines 4493, 4514, 4533, 4535 (N01). The note on the bare `import Mathlib` is no remark.
- Elaboration: `lake env lean` on `TauCetiRoadmap/ClassicalArithmeticCompletion/Suggested.lean`: 45 `sorry` warnings, two `#check` outputs pinning library declarations, no error, no `set_option`. The file is identical to `main`'s; the change adds no Lean declaration, so no signature changed and no one-tactic probe applies.
- Record: 8 layers at the merge base, none removed or retitled; Layer 2 gains 4 sections and loses none. No file outside the pull request's own roadmap folders changes. Two other open pull requests change this README (a reference-list chore and a pin bump); both merge cleanly with this head.

Downstream use: MordellLawrenceVenkateshPartII §8.3 (second moment (n+1)/6 and log-concavity of the Eulerian difference law), 5 clauses: difference law → that roadmap's §8.2; variance (n+1)/12 of the descent number → §2.82; support and log-concavity of each row → §2.84(a),(c); reflection and convolution preserve (i)–(iv), with the support → §2.83; row symmetry → §2.39(b).

Downstream use: MordellLawrenceVenkateshPartII §8.8 (normal limit of the centred descent count over √n), 3 clauses: law of the descent count under the uniform measure on `Equiv.Perm (Fin n)` → §§2.18, 2.85; limit N(0, 1/12) → Mathlib `ProbabilityTheory.gaussianReal`; convergence in law on varying spaces → Mathlib `MeasureTheory.TendstoInDistribution`.

Overlap check: read AnalyticNumberTheoryPartI, NumberFieldArithmetic, EffectiveDiophantineMethods (the two vocabulary lists; the results-and-headings list is empty), and by object MathematicalStatisticsAsymptotic and MordellLawrenceVenkateshPartII; nothing shared: Lindeberg–Feller is owned by MathematicalStatisticsAsymptotic §1.2 and cited, the descent moments, the convolution theorem, the Eulerian real zeros and the descent central limit theorem are owned here and cited by MordellLawrenceVenkateshPartII.

Source independence: changed passages only: 8 passages compared (statement and proof route of each of §§2.82–2.85) with 2 sources, Lawrence–Sawin Appendix A (pp. 90–91) and Johnson–Goldschmidt §1 (pp. 1–2), none shared (both sources state these facts in a sentence and give no proof). Stanley, the only source the changed passages cite (1 of 1 new locators), could not be read. Contents not compared: the change adds, removes and reorders no layer.

Research link: §§2.82–2.85 supply the Eulerian second-moment, log-concavity and normal-limit inputs of Lawrence–Sawin, Appendix A, Lemmas A.2–A.3 (Annals of Mathematics 2025), and of Lawrence–Venkatesh's Lemma 10.3 as MordellLawrenceVenkateshPartII §§8.3 and 8.8 cite it. Rests on Lawrence–Sawin (read) and on the consumer's README.

## Not verifiable

- Stanley, *Enumerative Combinatorics, Volume 1*, second edition, Exercises 1.49 and 1.50(a)–(b), p. 124, with solutions p. 177 (§2.84): the sources service refuses the PDF the README links, since the URL does not show an author's own page, and no local copy is held.

## Source issues

- **Misprint** in lawrence-sawin at Appendix A, the paragraph proving (9), p. 90: the source says the Eulerian numbers approximate a normal law of variance √n/12; it should be variance (n+1)/12, standard deviation about √(n/12); affects nothing.
- **Error** in johnson-goldschmidt at Definition 1.1 with Theorem 1.4, pp. 1–2 (arXiv:math/0502548): the source defines log-concavity by the quadratic inequality alone and says convolutions of log-concave sequences are log-concave; it should also require no internal zeros, since (1,0,0,1)∗(1,1) = (1,1,0,1,1) fails; affects a stated result.

## For the human reviewers

- **Licence.** `TauCetiRoadmap/ClassicalArithmeticCompletion/README.md` line 17060 links math.mit.edu/~rstan/ec/ec1.pdf as "the author's posted PDF"; the sources service does not classify that URL as an author's page, so whether it may be read is a human's call.
- **Not tested.** Stanley, the only source the changed passages cite (§2.84), could not be read: the locator and the wording of §2.84's source sentence were not compared with it.
