# Review of WidthsOfFunctionClasses (pull request #3500 at e51db02)

**Verdict:** accepted

**Summary.** Accepted: no finding. Every stated result was recomputed on small instances and in its degenerate cases, and the eighteen Lean statements agree with the README and none closes by one tactic. There are five small corrections and four format notes, none blocking. Two of the three books (Pinkus, Foucart–Rauhut) are behind a paywall, so their locators were not checked against the text; that, and a licence header, are left to the human reviewers.

## C01 — The sentence that the Checks are recomputed in `notes/` points at a directory the folder does not have

In "How to read the build" (README line 43) the text says that every number of the Checks "is recomputed in `notes/`". The folder holds `README.md`, `Suggested.lean` and `metadata.toml` only, so a reader who looks for the computations finds nothing. Drop the clause, or say in words how the numbers were obtained.

## C02 — The lifting identity of 2.3 is a consequence of SNumbers SN-A14, not its finite case

In 2.3 (README line 229) the identity `aₙ(S) = dₙ(S)` for `S` out of `ℓ₁` is called "the finite case of SNumbers SN-A14". SN-A14 states something else: `dₙ(T) = aₙ(T ∘ Q_X)` for the summation surjection `Q_X : ℓ₁(B_X) → X`. The identity of 2.3 follows from it in one step (for `S : ℓ₁(I) → F` the map `j : e_i ↦ δ_{e_i}` has norm `1` and `Q j = id`, so `aₙ(S) = aₙ(S Q j) ≤ aₙ(S Q) = dₙ(S)`), but a reader who opens SN-A14 expecting the statement of 2.3 with a finite index set does not find it. Write "a consequence of SN-A14 (compose with the norm-one section of the summation map)".

## C03 — The module docstring calls the prose-only targets "headlines of the same standing", and three of them are statable in one line each

The docstring of `Suggested.lean` (lines 12–16) says the README's "other headlines" are stated in prose only. Those are: the Gelfand numbers of 2.1, the approximation numbers and the case `σ = 1` of 2.2, the bound `#Γ_d(N) ≤ 3ᵈ N (1 + log N)^(d−1)` of 4.1 (which the Summary names with its constant), and the equality of the four widths in 4.2. I read each as a corollary of a stated headline by one named input (2.4; the `ℓ₁` lifting identity; the sieve bound of SieveMethodsAndPrimePatterns §1.1; SNumbers SN-B03), so their absence does not weaken the acceptance test. But the file is meant to state every statable headline, and the docstring's word invites the objection. Either call them corollaries in the docstring, or state the ones that need no further definition: the bound of 4.1 is `((hyperbolicCross d N).card : ℝ) ≤ 3 ^ d * N * (1 + Real.log N) ^ (d - 1)` for `1 ≤ d`, `1 ≤ N`, and the Gelfand numbers of 2.1 are the statement of `kolmogorovNumber_diagOp` with `gelfandNumber`.

## C04 — The range given for the preasymptotic bound in "Beyond this roadmap" is not the source's

The last bullet of "Beyond this roadmap" (README line 607) describes Theorem 10.2.3 of Dũng–Temlyakov–Ullrich as "Preasymptotic bounds for `m ≤ 4ᵈ`". In the text I could read (the arXiv version, where it is Theorem 10.3, DTU line 7377) the hypotheses are `d ≥ 2` and `2 ≤ m ≤ (d/2)·4ᵈ`. Give that range.

## C05 — The description says the post-pin Tau Ceti declarations are "named in Scope only", but 2.3 and 3.0 name them too

The description's line on Tau Ceti says of the `ℓ₁` lifting identity and the diagonal index-set bounds: "named in Scope only, not contracts". At the head they are also named in 2.3 (README lines 225–227) and in 3.0 (lines 324–326), with their files. The text that would be right: "named in 2.3, 3.0 and Scope, not in the contracts".

## N01 — Give the open version's numbering for Dũng–Temlyakov–Ullrich beside the book's

The README cites the book's three-level numbers and pages. The openly readable arXiv version (1601.03978v3) numbers by chapter: Theorem 6.1.5 is Theorem 6.5, Theorem 6.1.3 is 6.3, Theorems 6.1.10–6.1.11 are 6.10–6.11, (2.3.1) and (2.3.2) are (2.15) and (2.16), (4.1.1) is (4.1), (6.2.1) is (6.3), (10.2.1) and (10.2.2) are (10.1) and (10.2), Theorems 10.2.2 and 10.2.3 are 10.2 and 10.3. One sentence in References saying so lets a reader without the book find each statement.

## N02 — "Formalized in Tau Ceti, but not in the pinned version" will date

The Scope bullet (README lines 519–523) and the two "not a target" paragraphs describe the library relative to the pin. A later Tau Ceti does contain `ContinuousLinearMap.singularValue_lpOne_eq_kolmogorovNumber`, `lp.singularValue_diagonalCLM_le` and `lp.le_singularValue_diagonalCLM` with the statements the README gives; the pin has only `lp.singularValue_diagonalCLM` for antitone symbols on `ℕ`. Would the README name the declarations in code font once the pin moves, and until then say only "Tau Ceti's s-number library proves it"?

## N03 — Lean form

`abs_sobolevWeight_le_one` and `abs_mixedWeight_le_one` have no docstring. `matrixCLM` is the continuous version of Mathlib's `Matrix.toLpLin p q A` (file `Mathlib/Analysis/Normed/Lp/Matrix.lean`); the README and the definition could name it instead of composing `Matrix.toLin'` with `WithLp.linearEquiv` by hand.

## N04 — The value `2.25` in the Check of 3.2 for `d = 1` is an infimum, not a smallest ratio

For `d = 1` the ratio is `9/4 + 9/n²` at even `n`, so it decreases to `2.25` and never equals it (`2.2500006` at `n = 3998`). Write "infimum `2.25`".

## Verified sound

Adversarial table. "Locator n.v." means the cited text could not be read (see Not verifiable); the mathematics was then checked independently, as the row says.

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 Tikhomirov, `kolmogorovNumber_subtypeL_eq_one` | `n = k = 0`; route with Borsuk–Ulam | `d₀` = norm of inclusion = 1; supplier §4.1 needs `finrank V < finrank M`: `n < n+1` | true; Pinkus locator n.v. | none |
| 1.2 `bₙ ≤ dₙ` | `id : ℓ₁³ → ℓ₂³`, `n = 1`; source of rank `≤ n` | `b₁ = 0.7071`, `d₁ = √(2/3) = 0.8165`; empty supremum gives `0 ≤ dₙ` | true | none |
| 1.3 `dₙ = bₙ` when `finrank X = n+1` | non-injective `T`; `id : ℓ₂² → ℓ∞²`, `n = 1`; dim 2, `n = 0` | both `0`; `γ = 1/√2`, `V = T(ker g)` gives distance `≤ γ`; control: `d₀ = ‖T‖` | true; route checked | none |
| 1.4 Carl, `entropyNumber_le_of_kolmogorovNumber_le` | identity of `ℓ₂ᴹ`, `n = M` and `n = 1`; `n = 0`; indexing against DTU | `e_{M-1} ≥ 2^{-(M-1)/M} ≥ 1/2`; `n = 1`: `(M−1)^r/2` unbounded, so `k ≤ n` needed; DTU Thm 6.5 has same `2ᵏ`-ball indexing | true; DTU line 4241 | none |
| 2.0 `matrixCLM` | `[[1,1],[0,0]] : ℓ₁² → ℓ₂²`; `diagOp p q σ` | norm 1 (largest column), not `√2`; `diagOp p q σ = matrixCLM q p (diagonal σ)` from the two bodies | determines its object | N03 |
| 2.1 `kolmogorovNumber_diagOp` | `σ = (3,2,1)`, `p = 1`, `q = 2`, `n = 1`; `id : ℓ₂² → ℓ₁²`; `id : ℓ∞² → ℓ₁²`; `m = 1` | `√5`; lines in `ℓ₁`: distance `√(a²+b²)/max(|a|,|b|) ≥ 1` = tail 1; 1 = tail 1; `|σ₀|` | true (also from SN-E05 flat vector plus SN-C13); Pinkus n.v. | none |
| 2.1 `singularValue_diagOp_top` | `m = 2`, `σ = 1`, `p = 1`, `n = 1` | `a₁ ≥ d₁ = 1`, truncation error 1 | true; SNumbers SN-E05 records Pietsch 7.2 covers `q = ∞` | none |
| 2.2 `kolmogorovNumber_diagOp_one_two` | `σ = (1, 0.3)`; `σ = (3,2,1)`; `n = 0`; `σ = (1,0)` | `0.3/√1.09 = 0.28735` by direct minimisation; `6/√13 = 1.6641` at `r = 2` (`r = 3` gives 1.212); `σ₀`; formula gives 1 against `d₁ = 0` | true; positivity needed | none |
| 2.3 lifting (not a target) | later Tau Ceti snapshot; SN-A14 | declaration present for `lp` over any index; pin lacks it; SN-A14 is `dₙ(T) = aₙ(T Q_X)` | true | C02, N02 |
| 2.4 transpose duality | types; `p = 1, q = ∞`; `N = 0` | `Aᵀ : ℓ_{q'}ᴺ → ℓ_{p'}ᴹ`, dual is `A`; SN-C13 `dₙ(T') = cₙ(T)` for all `T`; both sides 0 | true; Pinkus, FR n.v. | none |
| 2.5 Pinkus's lower bound | `n = 0`; `n = 1`; `n = M−1`; `M = 10, n = 3` | `1 ≤ 1`; `1/2` (= `d₁`, line `(1,…,1)`); `1/M` (hyperplane `∑x = 0`); `0.33739 > 0.26458`; route recomputed: `n/(M−n)` under the root | true; Pinkus n.v. | none |
| 2.6 `kolmogorovNumber_id_top_asymp` | `N = 2m`, `p = 2`, `m = 1, 10, 1000`; `m = N−1`; exponent | `1`, `0.41148`, `0.041148`; flat vector gives `N^{-1/p}`; `1 − 1/p' = 1/p`; CSR §6.5 (`1 ≤ m < N`), §6.6 (`p ≤ 2`, `m ≥ 1`) cover the range | true; FR n.v. | none |
| 3.0 multipliers and rearrangement | symbol 1; later Tau Ceti snapshot | identity, `aₙ = 1`; index-set bounds present there, absent at pin | sound | N02 |
| 3.1 circle | `n = 0..4`; `s = 0` | sorted `1+k²`: 1,2,2,5,5; `(n+1)/2` = 0,1,1,2,2; all 1 | true; Pinkus n.v. | none |
| 3.2 two-sided bounds | `d = 1,2,3` enumerated; `n = 0`; `s = 0` | upper ratio min `2.2500006`, `2.7`, `3.3932`; lower ratio min `4`, `3`, `3.1748` (`n ≥ 1`), `2` at `n = 0`, `d = 1`; `1 ≤ 1` | true | N04 |
| 3.3 sharp constant | `d = 1,2,3` | `n/value^{d/2}` = 1.99999975, 3.14103, 4.18800 against `2, π, 4π/3`; Mathlib hypothesis `F(rx) = r^d F(x)` holds for `‖·‖^d` | true | none |
| 3.4 entropy order | lower constant; `s = 0`; scalars | `(1+d)^{-s/2} 2^{-s/d}/2`; `1/2 ≤ eₙ ≤ 1`; real `d_{2n} ≤` complex `dₙ` | true; DTU line 4329 (univariate) | none |
| 4.0 `hyperbolicCross` | `N = 0`; `d = 0`; box | empty; one point iff `N ≥ 1`; product `≤ N` forces `|k_j| ≤ N` | DTU line 931 | none |
| 4.1 `card_hyperbolicCross` | brute force `d ≤ 3`, `0 ≤ N ≤ 12`; `d = 2`, `N = 1..6` | equal in all 39 cases; 9, 21, 33, 49, 61, 81 | true | none |
| 4.1 bound and `tendsto_card_hyperbolicCross` | `N = 1`; `d = 1`; `d = 2` at `10³..2·10⁵` | `3ᵈ = 3ᵈ`; `(2N+1)/N → 2`; `4 + 4.6177/log N` = 4.668, 4.501, 4.401, 4.378 | true; DTU line 964 (order only) | C03 |
| 4.2 `tendsto_singularValue_mixedMultiplier` | `d = 1`; `s = 0`; `d = 2`, `s = 1` counted | limit `2ˢ`, agreeing with 3.3 at `d = 1` (`ω₁ = 2`); `1 → 1`; `m aₘ/log m` = 2.84, 2.99, 3.07, 3.10 at `m` = 2.9·10⁴ … 4.8·10⁶ | true; DTU lines 7345, 7353 | none |
| Checks of Layers 1–4 | every numerical value | all reproduced (table above), except `2.25` is an infimum | consistent with the theorems | N04 |

- Source locators checked against the text: 13 of Dũng–Temlyakov–Ullrich, in the arXiv version (statements agree; book pages and three-level numbers not checkable); 0 of 19 for Pinkus and 0 of 3 for Foucart–Rauhut.
- Library declarations opened at the pin: `ContinuousLinearMap.singularValue` (`ApproximationNumber/Basic.lean:77`), `lp.diagonalCLM` (`Lp/Diagonal/Basic.lean:38`), `TauCeti.coveringNumber_le_of_subset_closedBall` (`CoveringNumber.lean:143`), `TauCeti.CircleSobolev.weight` and `inclusion` (`Sobolev/Circle/Basic.lean:88, 592`), `lp.singularValue_diagonalCLM` (`ApproximationNumber/Diagonal.lean:42`), Mathlib `ZLattice.covolume.tendsto_card_le_div'`, `EuclideanSpace.volume_ball`, `UnitAddTorus.mFourierBasis`, `Matrix.toLpLin`.
- Cross-roadmap citations resolved: 21 SNumbers ids on main (the five copied definitions compared with its Lean file: identical bodies); TopologicalCombinatorics §4.1; SieveMethodsAndPrimePatterns §1.1 (ordered-divisor majorant); ArithmeticDirichletSeriesPartII §5.1; AnalyticNumberTheoryPartI §3.12a; QuasiMonteCarloSparseGridsAndTractability §4.1, §4.4; CompressedSensingRecovery §6.1, §6.5, §6.6 and ParametricApproximationAndModelReduction §1.1 at their open heads.
- Dependency check: `depcheck: 34 roadmaps, 259 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration: `Suggested.lean` with 18 `sorry` and nothing else; one-tactic probe (`rfl`, `simp`, `norm_num`, `infer_instance`, `le_rfl`) on a copy of the file closed 0 of 18.
- Elaborated signatures of the 33 declarations compared with the README statements: none lost a binder; no change.
- No change outside the roadmap folder.

Overlap check: read SNumbers, CompressedSensingRecovery, OperatorIdeals (not present on main as a folder; nothing to read); nothing shared. SNumbers owns the definitions and SN-E05 (`q < ∞`); CompressedSensingRecovery owns the Gelfand widths of `ℓ₁` balls; SN-E10 is the infinite inclusion `ℓ₁ → ℓ∞` and does not state 2.5.

Source independence: 10 passages compared with 1 source (Dũng–Temlyakov–Ullrich, arXiv version), none shared beyond formulas; largest share Pinkus, 19 of 35 locators; Pinkus's text and contents page could not be read, and by the chapter numbers the README itself cites (Layer 1 ↔ Ch. II with DTU §6.1, Layer 2 ↔ Ch. VI with Foucart–Rauhut, Layer 3 ↔ one citation of Ch. IV, Layer 4 ↔ DTU) the layers do not follow a run of its chapters.

Research link: The headlines are stated in Pinkus 1985 (Tikhomirov's theorem, widths of diagonal maps), Carl 1981, Foucart–Rauhut 2013 (Kashin–Garnaev–Gluskin widths) and Kühn–Sickel–Ullrich 2015 as reported in Dũng–Temlyakov–Ullrich 2018, the current survey of hyperbolic cross approximation; rests on the README's sources and the DTU text read.

## Not verifiable

- Pinkus 1985, all 19 locators (Ch. II §7, Thms 1.5, 2.1, 3.4, Prop. 1.6, Example 1; Ch. IV Thm 4.1, Cor. 4.3; Ch. VI Prop. 1.1, Thms 2.2, 2.7, 2.13, Lemmas 2.3, 2.4, 2.8, Cor. 2.11; Ch. VII Thms 1.1, 2.1): Springer, paywalled; no legal copy found by the sources service.
- Foucart–Rauhut 2013, Theorems 10.14, 10.16 and Lemma 10.15: Birkhäuser, paywalled.
- Dũng–Temlyakov–Ullrich 2018, the book's page numbers and three-level numbering: only the arXiv version was readable; the statements were checked there.
- Carl 1981, Schütt 1984, Kühn–Sickel–Ullrich 2015: the README cites them through DTU and says they were not read; not opened.

## Source issues

- none

## For the human reviewers

- **Not tested.** Pinkus 1985 has the largest share of the locators (19 of 35) and its text and contents page could not be read; wording and arrangement were not compared with it, nor with Foucart–Rauhut 2013.
- **Licence.** `TauCetiRoadmap/WidthsOfFunctionClasses/Suggested.lean` lines 65–106 copy five definitions verbatim from `TauCetiRoadmap/SNumbers/Suggested.lean`, which carries a copyright line (Mario Ullrich, Apache 2.0); the new file has no header.
