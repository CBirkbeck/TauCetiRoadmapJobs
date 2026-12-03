# Review of MultivariateMomentProblemsAndPositivstellensatze (pull request #3501 at 9d07f41)

**Verdict:** needs changes

**Summary.** One finding blocks, and one word repairs it in each of three places: the prose target of §2.3 on determinacy of compactly supported measures, and the Check of §4.1 that rests on it, omit that the measure is finite, and `∞ · δ₀` is a counterexample to both as written. The finding and all nine remarks of the previous review are repaired; every statement of `Suggested.lean` was recomputed on degenerate instances (dimension `0` included) and none was found false, and the file elaborates with 22 `sorry` warnings only. There are one small correction and one format note, neither blocking. The two cited books are still unreadable here, which is left to the human reviewers.

## R01 (P2) — The determinacy of compactly supported measures (§2.3) and the Check of §4.1 that uses it are false for an infinite measure: "finite" is missing

In §2.3 (lines 314–318) the prose target reads "a measure carried by a compact set is determined among all measures with finite moments by its moments", and the first Check of Layer 4 (lines 579–580) reads "a measure carried by `[0, 1]²` is determinate". An implementer who states either as written states something false, and the README's own negative control five lines below the Check (line 584) uses exactly this kind of measure.

Instance: `μ = ∞ · δ₀` on `ℝ²` is carried by `[0, 1]²`. The monomial `1` is not `μ`-integrable, so `IsMvMomentDeterminate μ` fails at its first field. In the form of §2.3: every Bochner integral `∫ p dμ` is `0` (the junk value when `p(0) ≠ 0`, the true value otherwise), so `ν = 0` has all moments finite and equal to those of `μ`, and `ν ≠ μ`. The route breaks at the same place: the forward direction of the moment-growth criterion takes `Mⱼ = μ(ℝ^d)`, and `TauCeti.Measure.ext_of_forall_integral_monomial_eq_of_support` (`TauCeti/Probability/Moments/CompactDeterminacy.lean:121` at the pin) assumes `[IsFiniteMeasure μ] [IsFiniteMeasure ν]`.

Smallest change: write "a finite measure carried by a compact set" in §2.3 and in the Check of §4.1, as §2.4, §3.5 and §5.1 already do, and "compactly supported finite measures" in the matching bullet of *Scope and ownership* (line 809).

## C01 — The joint eigenbasis of §5.5 is cited to the Mathlib theorem for two operators; the theorem for a family is a different declaration

§5.5 (lines 685–686, 694) and the Mathlib contract (lines 883–885) name `LinearMap.IsSymmetric.directSum_isInternal_of_commute` for the `d` commuting multiplication operators. At the pin that theorem takes two operators `A B` (`Mathlib/Analysis/InnerProductSpace/JointEigenspace.lean:111`); the statement for a finite family of pairwise commuting symmetric operators is `LinearMap.IsSymmetric.directSum_isInternal_of_pairwise_commute` (same file, line 137), and it covers `d = 0` and `d = 1` without a case split. Name that one in §5.5, in its *Needs:* line, in the contract and in the `#check` list.

## N01 — The supplier on Jacobi operators is never named by its folder

It appears eight times as "the roadmap on Jacobi operators and indeterminate moment problems"; a reader searching for JacobiOperatorsAndIndeterminateMomentProblems finds nothing. Give the name once (for instance in the contract under *From other roadmaps*).

## Questions for the author

- §3.4 cites Schmüdgen's Theorems 12.44 and 12.45 "for `m = k`". Schmüdgen's arXiv lectures state the moment form with the first `m ≤ k` generators linear and the others arbitrary, and give "[MP, Theorem 12.45]" as its proof (SchmudgenTenLectures lines 1088–1096). Does the book's Theorem 12.45 already have the mixed form, so that "for `m = k`" applies to 12.44 only? The book is not readable here.

## Verified sound

Earlier review (at 44e634e): R01 repaired (`hι` is gone from the three theorems of §§5.5–5.6; "the theorems here are stated in every dimension, by one route that does not distinguish `d`", lines 836–839; `d = 0` in §§5.5–5.7 routes). C01 repaired (no Tau Ceti `IsMomentDeterminate` is claimed; the copy is that of the Jacobi roadmap, compared field by field: identical). C02 repaired (`max(2ρ − ‖t − t₀‖, 0)`, line 337). C03 repaired ("finite compactly supported", line 607). C04 repaired (lines 435–437). C05 repaired (lines 822–827, checked against that roadmap's §§2.1–2.2, 3.4, 4.1–4.2 and its scope). N01–N04 repaired.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 `exists_subalgebra_eq_boundedElements` | zero ring; `−1 ∈ Q`; route identities | `(λ+a)²(λ−a)+(λ−a)²(λ+a) = 2λ(λ²−a²)`; preprime products sum to `2(λ₁λ₂ ± ab)` | holds; SchmudgenTenLectures lines 949–962 | none |
| 1.2 `isArchimedeanCone_iff` (sampled) | `ι = ∅`; `Q(1−x²)`; sums of squares; `N ≤ 0` | empty: all sides true; `N = 1`; `N − x² < 0` for `x² > N` | holds; lectures lines 963–970 (Cor. 4.7) | none |
| 1.3 separation (prose) | `−1 ∈ Q`; `q(−a) < 0` | `b = (c+b) + |c|(±1)`; `λ < 0`, `λ + a ∈ Q` gives `a ∈ Q`; `q(±1) = ±1` | route sound | none |
| 1.4 `nonneg_on_quadraticModuleOf_iff` (sampled) | `k = 0`; `δ_{1/2}`, `δ₂`, `g = 1−x²` | `g(1/2) = 3/4`; `(0,0)` entry `−3`; `PosSemidef` at pin tests `n →₀ R` | holds; lectures lines 1072–1077 (Prop. 4.16) | none |
| 2.1 `IsAdapted`, representation (sampled) | `X = ∅`; compact `X`; bounded functions on `ℝ` | `x²/(1+x²)² ≤ 1/(1+x²)`; `f ≤ εg + fη`; `1` not dominated by bounded `g` | holds; definition equals lectures lines 208–213, theorem lines 247–253 | none |
| 2.2 `haviland` (sampled) | `K = ∅`; `ι = ∅`; `δ₂` on `[−1,1]` | `K = ∅`: both sides `L = 0`; `f/((1+‖x‖²)(1+f)) ≤ 1/(1+‖x‖²)`; `δ₂(1−x²) = −3` | holds; lectures lines 321–326 | none |
| 2.3 `measure_compl_eq_zero_iff_integral_pow_le` (sampled) | `m = 0`; `cⱼ = 0`; Gaussian, `c = 10` | `m = 0`: both true; `c = 0`: `gⱼ = 0` a.e.; `6.973e−22` (`n = 60`), `6.666e−14` (`n = 100`) | holds | none |
| 2.3 compact determinacy (prose) | `μ = ∞·δ₀`, `ν = 0` | all Bochner moments of `μ` are `0`; `ν ≠ μ`; pinned lemma needs both finite | false without "finite" | R01 |
| 2.4 two support theorems | `I = ⊤`; tent on `U`, off `2U` | `I = ⊤`: `μ = 0`; `h ≥ ρ` on `U`, `h = 0` off `2U`: `∫gⱼh² ≤ −δρ²μ(U)` | hold | none |
| 3.1 `exists_mem_extremePoints_states_nonpos` (sampled) | zero ring; `Q = A`; gauge bounds | `1 = 0 ∈ Q` vacuous; `−q(−b) ≤ φ(b) ≤ q(b)` finite when `−1 ∉ Q` | holds | none |
| 3.2 `mem_of_forall_charactersOn_pos` (sampled) | zero ring; no characters; `Q(−x²)`, `a = x` | `a = 0 ∈ Q`; no characters forces `−1 ∈ Q`, `Q = A`; `σ₀(0) = 0` gives `x² ∣ σ₀ − σ₁x²` | holds; strictness needed | none |
| 3.3 `putinar` | `ι = ∅` with `g = (−1)`; `3/2 + x` | `Q = ℝ`, `K = ∅`, both sides `L = 0`; `(x+1)²/2 + 1/2 + (1−x²)/2 = x + 3/2` | holds; lectures lines 1023–1025 | none |
| 3.4 `handelman` (sampled) | `g = (−1)`, one variable; `m = 0`; `g = (x, 1−x, −1)` | `x ∉ P(−1) = ℝ`, `K = ∅`: `hne` needed; `m = 0` forces `ι = ∅`; `−1 ∈ P` Archimedean gives `P = A` | holds; lectures lines 1088–1096 | none |
| 3.5 `exists_bounded_density_iff` (sampled) | `μ = 0`; `ν = 0`, `c < 0`; `ν = δ_{1/2}` | `μ = 0 ⇒ ν = 0`; `q = 1` gives `c ≥ 0`; `0.27026`, `0.19455`, `0.13883` at `n = 5, 10, 20` | holds via 3.3 and compact determinacy | none |
| 4.1 `isMvMomentDeterminate_of_marginals` (sampled) | `ι = ∅`, `∞·δ`; telescoping order; Carleman sums | hypothesis vacuous, conclusion false; factor before `pᵢ` fixed first; `5.49945`, `21.2345`, `71.5838` | holds with `Nonempty ι`; 14.6 confirmed, lectures line 1561 | none |
| 4.1 Check, measure on `[0,1]²` | `∞·δ₀` on `ℝ²` | `1` not integrable; `integrable_monomial 0` fails | false without "finite" | R01 |
| 4.2 `exists_pos_sq_not_isMomentFunctional` (sampled) | `d = 1`; Motzkin; Gaussian; Schur step | `M(1,1) = 0`; `G(M) = 3+3−3+1 = 4`; `L₆(M) = ℓ(M)+4δ < 0`; `tG − BᵀHₙ⁻¹B` positive for large `t` | route sound for `d ≥ 2` | none |
| 5.1 `exists_finset_integral_eq_sum` | `μ = 0`; `V = ⊥`; infinite `μ`; Gauss–Legendre | `s = ∅`; separation uses only `∫_Y f ≥ 0`; `x⁴`: `7/36 = 0.19444 ≠ 0.2` | holds; lectures lines 2006–2079 | none |
| 5.2 `truncated_compact_iff` | `K = ∅`; `d = 0`; `d = 2` | `L = 0`, `s = ∅`; `C(2n,0) = 1`; `1, 6, 15, 28` | holds | none |
| 5.4 `hankelRank_le_card_and_eq_iff` (sampled) | `s = ∅`; collinear atoms, weights `1,−1,1`; triangle | Gram on `span{(1,1,1),(0,1,2)}`: `[[1,1],[1,3]]`, det `2`; ranks `1,2,3,3`; `1,3,3,3` | holds for nonzero weights; lectures lines 2422–2453 (positive weights) | none |
| 5.5 `exists_atomic_of_hankelRank_eventually_eq` (sampled) | `d = 0`, `r = 0, 1`; cyclic vector | `r = 0`: `L = 0`, zero set of `1` empty; `r = 1`: one point; `1` cyclic gives distinct atoms, weights `> 0` | holds in every `d`; 17.29 confirmed, lectures line 2341 | C01 (citation) |
| 5.6 `existsUnique_flat_extension`, `existsUnique_atomic_of_flat` (sampled) | `d = 0`; `d = 1`, `L = (−1,0,0)`; uniqueness of the measure | `[[−1,0,0],[0,0,a],[0,a,b]]` rank `1` forces `a = b = 0`; evaluations independent on degree `≤ n` fix weights | holds; 17.34, 17.37 confirmed, lectures lines 2363–2383 | none |
| 5.7 `exists_atomic_basicClosedSet_iff` (sampled) | `n = 0`, `L(1) <, =, > 0`; rank monotone | both sides false, true, `K(g) ≠ ∅`; `r ≤ rank H_{n+1} ≤ rank H_{n+m} = r`; `L'(gₖpⱼ²) = wⱼgₖ(xⱼ)` | holds; equals lectures lines 2391–2398 (17.38) | none |
| Hausdorff on the cube (prose, 3.4) | uniform on `[0,1]²`; `δ_(2,0)` | `B(2,3)B(1,2) = 1/24`; `(2!3!/6!)² = 1/3600`; `1 − 2 = −1` | holds | none |

- Source locators checked against the text: 0 on the pages of the two cited books; 11 statements compared with SchmudgenTenLectures, which confirms the book's numbers 12.45, 14.6, 17.29, 17.34, 17.37, 17.38.
- Library declarations opened at the pin: 22 contract names (all present in the files the README names), plus `LinearMap.IsSymmetric.directSum_isInternal_of_pairwise_commute`, `Matrix.PosSemidef` (`Mathlib/LinearAlgebra/Matrix/PosDef.lean:62`), `Subsemiring.IsPreordering`, the `Algebra ℝ≥0 A` instance, and the Tau Ceti lemma at `CompactDeterminacy.lean:121`.
- Cross-roadmap citations resolved: 14 (HankelFormsAndRealMomentProblems §§1.2, 2.1, 2.2, 3.1, 3.3, 4.1, 4.2 and its scope; ConvexAnalysisAndDuality §§1.4, 6.1; NonnegativePolynomialsAndSumsOfSquares §§1.1, 3.1; the Jacobi roadmap §§3.3, 3.5 at its open head), all present where cited.
- Dependency check: `depcheck: 34 roadmaps, 257 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration against the pins: 22 `declaration uses 'sorry'` warnings, no error, no other warning. Elaborated types compared with the README: `IsQuadraticModule` does not carry `[Algebra ℝ A]`, which its fields do not use; nothing else differs.
- One-tactic probe on a copy: none of the 22 theorems closes with `simp`, `rfl` or `infer_instance`; no padding found. No pinned Mathlib or Tau Ceti declaration states Haviland's, Putinar's, Handelman's, Petersen's, the Richter–Tchakaloff or the flat extension theorem.
- No change outside the roadmap folder; no `set_option`, no sorried data; `import Mathlib` plus one existing Tau Ceti module. Title and description agree with the head (22 theorems, 16 definitions, one local copy).

Overlap check: read JacobiOperatorsAndIndeterminateMomentProblems, HankelFormsAndRealMomentProblems, NonnegativePolynomialsAndSumsOfSquares, ConvexAnalysisAndDuality (and AsymptoticSpectra for the Kadison–Dubois theorem, which it does not state); shared: one-variable determinacy, owner the Jacobi roadmap (local copy of its predicate, identical); Farkas' lemma, owner ConvexAnalysisAndDuality; the Gram criterion and the Motzkin polynomial, owner NonnegativePolynomialsAndSumsOfSquares; for `d = 1` the positive finite-rank and flat cases coincide in content with HankelFormsAndRealMomentProblems §2.1 and §§4.1–4.2 on another carrier, stated as such.

Source independence: 9 passages compared with 1 source (SchmudgenTenLectures, the same author's open lectures), none shared beyond forced formulas, and the routes of §§1.3, 2.2, 3.5, 4.2, 5.3 are the roadmap's own; largest share Schmüdgen 2017, about 50 of 57 locators; its text and contents could not be read, so contents were compared with the lectures' contents: independent (Layers 1 and 3 split its Lecture 4, Layer 2 joins Lecture 1 with support criteria, Layer 5 joins Lectures 8 and 9).

Research link: Layer 3 is Putinar's Positivstellensatz (Putinar 1993) and Layer 5 the flat extension theorem of Curto and Fialkow (1996), on which Lasserre's semidefinite relaxations for polynomial optimization (Lasserre 2010) rest; README *Downstream consumers* and SchmudgenTenLectures, Lectures 7 and 9.

## Not verifiable

- Schmüdgen, *The Moment Problem* (2017): paywalled, no legal copy found; every page number, the statements of 12.15, 12.18, 12.19, 12.32–12.35, 13.5, 17.3, 17.6, 17.7, 17.35, 17.36 and the two errata the README records were not checked on the page.
- Lasserre, *Moments, Positive Polynomials and Their Applications* (2010): not readable; Theorems 2.14, 3.1, 3.7, 3.8, 3.10, 3.11, 3.12 and Assumption 2.1 were not checked.
- Which of the book's Theorems 17.3, 17.6, 17.7 carries the compact case and which Stochel's theorem: the lectures give "[MP, Theorem 17.3]" for both the closed-set theorem and Stochel's theorem.
- The description's statement about Tau Ceti after the pin (`IsMomentDeterminate` on its main branch): not at the pinned revision, not checked.
- Ownership against open pull requests was checked through the search of the open heads, not by reading every folder.

## Source issues

- **Misprint** in SchmudgenTenLectures at Theorem 6.6, p. 50 (line 1615): the source says the proof of the theorem on Carleman's condition for marginal sequences is the book's Theorem 14.6, which it also cites for Petersen's theorem; it should be the book's theorem on the multivariate Carleman condition (14.20 by the roadmap's locator, not checked); affects nothing.
- **Misprint** in SchmudgenTenLectures at Theorem 8.8, p. 65 (line 2243): the source says Stochel's theorem is the book's Theorem 17.3, the number it also gives for Theorem 8.6; it should be the book's own number for Stochel's theorem (17.7 by the roadmap's locator, not checked); affects nothing.

## For the human reviewers

- **Not tested.** Schmüdgen 2017 carries about 50 of 57 locators and could not be read; wording and arrangement were compared only with the same author's arXiv lectures (arXiv:2008.12698).
- **Licence.** The README's *Prior formalization* names lean-CKMA (the author's project, Apache 2.0, commit f2c08ab) as listing these statements without proofs; `Suggested.lean` was not compared with that repository.
