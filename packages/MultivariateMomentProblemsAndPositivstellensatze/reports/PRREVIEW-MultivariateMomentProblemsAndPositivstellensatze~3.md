# Review of MultivariateMomentProblemsAndPositivstellensatze (pull request #3501 at f5302d6)

**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review is repaired ("finite" now stands in the determinacy target of §2.3, in the Check of §4.1 and in *Scope and ownership*), and so are its small correction and its format note; no repair introduced a new problem, and no finding remains. This was an incremental re-review of the 28 changed lines; the file elaborates with 22 `sorry` warnings only. There is one format note, not blocking. The two cited books remain unreadable here, which is left to the human reviewers.

## N01 — Two one-line summaries of the compact determinacy still omit "finite"

The overview (line 63, "determinacy of compactly supported measures on `ℝ^d` by their mixed moments") and the list of prose targets in the module docstring of `Suggested.lean` (line 24, "determinacy of compactly supported measures among all measures") name the result without the word that §2.3, §4.1 and *Scope and ownership* now carry. "Compactly supported finite measures" in both would keep the five places in step.

## Previous findings

- R01 — repaired: "a finite measure carried by a compact set is determined among all measures with finite moments" (§2.3); "a finite measure carried by `[0, 1]²` is determinate" (§4.1 Check); "compactly supported finite measures" (*Scope and ownership*).
- C01 — repaired: §5.5, its *Needs:* line, the Mathlib contract and the `#check` list name `LinearMap.IsSymmetric.directSum_isInternal_of_pairwise_commute`, which exists at the pin in the file the contract names.
- N01 — repaired: "The roadmap on Jacobi operators and indeterminate moment problems (JacobiOperatorsAndIndeterminateMomentProblems)" in the contract under *From other roadmaps*.
- Question on §3.4 — answered by the change: the qualifier "for `m = k`" is gone from the README and the docstring; SchmudgenTenLectures gives the book's Theorem 12.45 as the proof of the mixed moment form (Theorem 4.18).

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 2.3 compact determinacy (prose, changed) | `μ = ∞·δ₀`, `ν = 0`; `μ = δ₀`, `ν` with the same moments | `∞·δ₀` is now excluded; for `δ₀`: `∫ xⱼ^{2n} dν = 0 ≤ M·cⱼ^{2n}` with every `cⱼ > 0`, so `ν` sits on `{0}`, `ν = ν(ℝ^d)·δ₀ = δ₀` | holds; pinned lemma takes both measures finite, `ν` finite since `∫ 1 dν` is a finite moment | none |
| 4.1 Check, measure on `[0,1]²` (changed) | `∞·δ₀`; Lebesgue on `[0,1]²` | `∞·δ₀` excluded; monomials bounded by `1` on the square, so integrable against a finite measure; moments `1/((a+1)(b+1))` | holds; agrees with the negative control below it | none |
| 5.5 `exists_atomic_of_hankelRank_eventually_eq` (citation changed) | `d = 0`; `d = 1`; `d = 2`, `L = δ_(0,0) + δ_(1,0)` | pinned theorem: family `T : n → End E`, summands `⨅ j, eigenspace (T j) (α j)`; `n = ∅`: one summand `⊤`; `d = 2`: joint eigenvalues `(0,0)`, `(1,0)`, `r = 2` | the cited theorem covers every `d` without a case split | none |
| 3.4 `handelman` (docstring changed) | `g = (x, 1−x)`, `m = k = 2`; `g = (x, 1−x, x−1/2)`, `m = 2`, `k = 3` | `1 = x + (1−x) ∈ P(g)`; `δ₂`: `L(x(1−x)) = −2 < 0`; mixed: `K = [1/2, 1]`, `δ_{1/4}`: `L(g₃) = −1/4 < 0` | holds; mixed moment form is Theorem 4.18 of the lectures, proof cited to the book's 12.45 | none |

The rows for the untouched statements stand as in the previous review, of `9d07f41`.

- Source locators checked against the text: 1 (SchmudgenTenLectures Theorem 4.18, lines 1090–1096, for the changed locator of §3.4); the seeded sample fell on no other changed passage.
- Library declarations opened at the pin: `LinearMap.IsSymmetric.directSum_isInternal_of_pairwise_commute` and `directSum_isInternal_of_commute` (`Mathlib/Analysis/InnerProductSpace/JointEigenspace.lean`), `TauCeti.Measure.ext_of_forall_integral_monomial_eq_of_support` (elaborated type: both measures `IsFiniteMeasure`).
- Cross-roadmap citations resolved: 1 changed (JacobiOperatorsAndIndeterminateMomentProblems, an open new roadmap, §§3.3, 3.5 as in the previous review); the others are untouched.
- Dependency check: `depcheck: 22 roadmaps, 96 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed at this head. Elaboration against the pins: 22 `declaration uses 'sorry'` warnings, no error, no other warning; the changed `#check` resolves, with no deprecation warning.
- No change outside the roadmap folder; no `set_option`, no sorried data; `import Mathlib` plus one existing Tau Ceti module. No statement of `Suggested.lean` changed (one docstring, one `#check`).
- Title and description read against this head: 22 theorems, 16 definitions, one local copy, suppliers and layers as described; nothing the 28 changed lines contradict.

Overlap check: read JacobiOperatorsAndIndeterminateMomentProblems, HankelFormsAndRealMomentProblems, NonnegativePolynomialsAndSumsOfSquares, ConvexAnalysisAndDuality as in the previous review (the change touches no ownership); shared: one-variable determinacy, owner the Jacobi roadmap (local copy of its predicate); Farkas' lemma, owner ConvexAnalysisAndDuality; the Gram criterion and the Motzkin polynomial, owner NonnegativePolynomialsAndSumsOfSquares; for `d = 1` the positive finite-rank and flat cases coincide in content with HankelFormsAndRealMomentProblems §2.1 and §§4.1–4.2 on another carrier, stated as such.

Source independence: changed passages only; 4 passages compared with 1 source (SchmudgenTenLectures), none shared; largest share Schmüdgen 2017, about 50 of 57 locators, whose text and contents could not be read; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: Layer 3 is Putinar's Positivstellensatz (Putinar 1993) and Layer 5 the flat extension theorem of Curto and Fialkow (1996), on which Lasserre's semidefinite relaxations for polynomial optimization (Lasserre 2010) rest; README *Downstream consumers* and SchmudgenTenLectures, Lectures 7 and 9.

## Not verifiable

- Schmüdgen, *The Moment Problem* (2017): paywalled, no legal copy found; its page numbers and the statements of Theorems 12.44 and 12.45 (whether 12.44, the Positivstellensatz half, already has the mixed form now cited without qualifier) were not checked on the page.
- Lasserre, *Moments, Positive Polynomials and Their Applications* (2010): not readable; its locators were not checked.
- The description's statement about Tau Ceti after the pin (`IsMomentDeterminate` on its main branch): not at the pinned revision, not checked.
- Ownership against open pull requests was checked through the search of the open heads, not by reading every folder.

## Source issues

- **Misprint** in SchmudgenTenLectures at Theorem 6.6, p. 50 (line 1615): the source says the proof of the theorem on Carleman's condition for marginal sequences is the book's Theorem 14.6, which it also cites for Petersen's theorem; it should be the book's theorem on the multivariate Carleman condition (14.20 by the roadmap's locator, not checked); affects nothing.
- **Misprint** in SchmudgenTenLectures at Theorem 8.8, p. 65 (line 2243): the source says Stochel's theorem is the book's Theorem 17.3, the number it also gives for Theorem 8.6; it should be the book's own number for Stochel's theorem (17.7 by the roadmap's locator, not checked); affects nothing.

## For the human reviewers

- **Not tested.** Schmüdgen 2017 carries about 50 of 57 locators and could not be read; wording and arrangement were compared only with the same author's arXiv lectures (arXiv:2008.12698).
- **Licence.** The README's *Prior formalization* names lean-CKMA (the author's project, Apache 2.0, commit f2c08ab) as listing these statements without proofs; `Suggested.lean` was not compared with that repository.
