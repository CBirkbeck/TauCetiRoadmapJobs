<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/46584#issuecomment-8095693542 -->
Review (claude) of a4185b1

Verdict: accepted

**Source independence:** 12 passages compared with 3 sources (the comparisons of 2.3, 2.5, 2.6, 2.8 and 2.9 against OAI26TSF and OAI26BSD at their locators; the definitions of 2.3, 2.5, 2.7 and 2.9, the route of 1.2(c) and the docstrings of the Lean file against the library's files and docstrings), none shared beyond one phrase of eleven words (N02); largest share OAI26lib, 14 of 26 locators counted; contents compared with OAI26TSF Section 13 (13.1 criterion, 13.2 proof in nine parts, 13.3 joint selection) and with the library's folders: independent, and the order of 3.10–3.14 is forced by their *Needs:* lines (each needs the one before).

**Research link:** the extraction theorem and the stackable test are the two inputs through which the formal proofs of the OpenAI Math Release (OpenAI, 2026: the preprints OAI26TSF and OAI26BSD with the library OAI26lib) reach their statements on Tate–Shafarevich groups and on ranks of elliptic curves; rests on the README's Summary and on OAI26TSF Section 13, which I read.

**Scope:** in scope by a maintainers' decision — decision 1, "Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments", meets the tests of published mathematics, personal mathematics and importance here: all three headlines and the central notions are in OAI26lib (openai/math, commit 25d68c0), read file by file; no author of the sources is the pull request's author. Field: mathematics (hyperreal scales, modular lattices with dimension, Gaussian moments).

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The package is accepted: no finding. Every statement of the fourteen sections was compared with the formal library it restates, file by file, and with the filed text; the Lean file elaborates with `sorry` as its only warning, and none of its six theorems closes with one tactic. There are three small corrections (an ambiguous sentence in a Check of 2.3, a supplier description that names the wrong section's subject, two supplier sections used but not listed) and three format notes, none blocking.

## C01 — The third Check of 2.3 says that submodularity "fails at (a, b) alone", which reads as "only at that pair", and that is not so

A reader who takes "alone" as "only" is told something false about the example, and may look for a reason why the other pairs are safe. In the Check (the object of dimension 3 with lines U ≠ W in a plane P, slack equal to 1 at (⊥, P) and 0 elsewhere), take a third line W′ of P (a plane has at least three lines, exactly three over 𝔽₂) and the pair c = (⊥, U), d = (⊥, W′): c ⊓ d = (⊥, ⊥), c ⊔ d = (⊥, P), so the inequality reads 0 + 1 ≤ 0 + 0 there as well. It also fails at c = (⊥, ⊤), d = (U, P), whose meet is (⊥, P) and whose join (U, ⊤) has slack 0.

What the Check needs is true: submodularity is the only condition of (a) that fails, and the pair (a, b) already shows it. The smallest change is to say that: "…every condition of (a) except submodularity holds, and submodularity fails already at the pair (a, b), as 0 + 1 ≤ 0 + 0 is false".

## C02 — The supplier contracts describe HyperfiniteLengthCategoriesPartIII §2.7 as "the leakage D on zones and its laws", which is the subject of its §2.8

A reader who opens §2.7 for the laws of leakage finds another section. In the accepted design of that roadmap, §2.7 is "Detection, length, rank–nullity and modularity for zones": it gives U ≤ V if and only if D(U, V) = 0, D ≥ 0, the modular identity for dim and D(U, V) = dim(U ⊔ V) − dim V. The laws of leakage (monotonicity, the triangle inequality, additivity over products) are its §2.8, "Leakage of zones". This roadmap uses D on subobjects through §3.9(c) of the same supplier and the identity dim obj(through(a, b)) = D(b.lo, a.hi) of HyperfiniteLengthCategoriesPartVI §4.14(a), both cited, so no statement depends on §2.8.

The smallest change is in the parenthesis of the contract line (under "From TauCetiRoadmap.HyperfiniteLengthCategoriesPartIII"): describe §2.7 by what it states and this roadmap uses, for example "(detection of ≤ by D, the modular identity for dim, and D(U, V) = dim(U ⊔ V) − dim V)".

## C03 — Two sections of HyperfiniteLengthCategoriesPartIII that the text uses are in neither the Dependencies nor the supplier contracts

An implementer of 1.1 who reads its Dependencies does not learn that its statement needs precisions. Clause 1.1(b) states the evaluation formula "for every element x at a precision s such that I is small at s.q": precisions, with their component q, are HyperfiniteLengthCategoriesPartIII §1.1 (the Conventions, under "Words with two meanings", say so). The Dependencies of Layer 1 list §§2.4, 3.12, 3.13, 4.15 and 4.16 of that roadmap for 1.1, and the contracts list no §1.1. Likewise the Checks of 1.1 ("Order of the entries") and of 2.5 ("Injectivity of id + id") are computed in the algebraic length categories of its §2.22, which neither list names.

Add §1.1 to the entry of 1.1 in the Dependencies of Layer 1 and to the contracts, and name §2.22 in the contracts as used by those two Checks only. Both sections exist in the supplier's design under these ids.

## N01 — The *Needs:* lines name the two added supplier sections by layer and subject, and the HyperfiniteLengthCategories family through the Dependencies

The exact ids (StandardDistributions §1.13, StochasticOrders §4.6, and the signed lists of the family) stand in each layer's Dependencies, which I checked id by id, so nothing is lost today. Once the two units are in their suppliers and the family has content pull requests, the *Needs:* lines of 1.2 and 2.6 and the closing clauses of the others can take those ids directly.

## N02 — One phrase of the Comparison of 2.8 runs eleven words with the manuscript

"interval of flux at least an inverse standard power of d" stands in OAI26TSF line 17496 (the conclusion of Theorem 13.5). It is a description of a quantity and short, so no finding; "an interval whose flux is at least d^(−C) for a standard C" would say it in the roadmap's own words. The filed text has the same phrase.

## N03 — The second Check of 2.9 uses dim V > 0 without saying so

"x(i) = ⊤ gives dim y(i) = dim W" divides by dim V: for V = 0 and dim W = 1 the length clause gives dim y(i) = 0, not 1. The Conventions ("Legality and junk values") cover this, and reading asks 1 ≤ dim V; three words in the Check ("for dim V > 0") would spare the reader the detour. A suggestion only.

## Verified sound

**Elaboration.** `lake env lean` on `packages/ExtractionOfGaussianFlags/Suggested.lean` from the content checkout: exit 0, six warnings `declaration uses 'sorry'` (lines 67, 73, 80, 87, 91, 98), no other message. No `set_option`, no sorried definition, no `variable` block (so no binder can be lost); the header is `public import Mathlib.Probability.Distributions.Gaussian.Real`. The eight elaborated types were compared with 1.2(d): each matches its clause, with t ≥ 0 and b > 0 as binders of the two theorems that need them.

**Padding probe, every theorem.** On a scratch copy each of the six theorems was tried with `rfl`, `simp`, `simp [gaussOwe, gaussTail]`, `infer_instance`, `positivity` and `norm_num [gaussOwe, gaussTail]`: 36 attempts, 36 errors. `exact?` on each returned only the sorried theorem itself, no library lemma. `gaussTail_neg_le` follows from `gaussHinge_homogeneous` and `gaussTail_le_exp` in a few lines (the route of 1.2(d) says so) but not in one tactic. Nothing is padding.

**Headline theorems.** The Summary names three. The extraction theorem (2.8) and the stackable test (2.9(e), proved in 3.14(e)) are not statable: their carriers (scales, residue fields R_G, length categories at a scale, flags, legal families, sectors, lanes, menus) are in neither pinned library and in no roadmap on main; the module docstring names both with the carriers they lack, and nothing stands in their place. The Gaussian hinge moments (1.2) are stated in their real form, 1.2(d). The eight backticked names the README gives as its own are exactly the eight declarations of the Lean file.

**Library names at the pins** (elaborated with `#check @` in one scratch file, and opened where a statement is relied on): `ProbabilityTheory.gaussianReal` (`Mathlib/Probability/Distributions/Gaussian/Real.lean`, `ℝ → ℝ≥0 → Measure ℝ`), `ProbabilityTheory.integral_id_gaussianReal`, `ProbabilityTheory.variance_id_gaussianReal`, `ProbabilityTheory.gaussianReal_map_neg`, `ProbabilityTheory.mgf_gaussianReal` (same file), `Real.add_one_le_exp` (`∀ x, x + 1 ≤ Real.exp x`), `Fintype.sum_sum_type`, `Finset.sum_sigma`, `Finite.exists_max` (`Mathlib/Data/Fintype/Lattice.lean`), `CategoryTheory.Limits.biproduct.matrix`, `.components`, `.matrix_components`, `.components_matrix` (`Mathlib/CategoryTheory/Limits/Shapes/Biproducts.lean`), `MeasureTheory.eLpNorm_add_le`, `MeasureTheory.eLpNorm_le_eLpNorm_of_exponent_le`, `hasDerivAt_integral_of_dominated_loc_of_deriv_le`; Tau Ceti `TauCeti.Probability.integral_abs_gaussianReal` (`TauCeti/Probability/Distributions/Gaussian/Moments.lean`: `∫ x, |x| ∂gaussianReal 0 v = √(2 * v / π)`). All sixteen Mathlib names and the Tau Ceti name exist.

**Sources: the seeded sample, all fourteen sections.** The manifest records one file of the formal library; the worker's cache holds the others at the same commit, and I read them there.

- OAI26TSF: Section 7.3 begins on p. 130 (line 6413); Section 13 on p. 348 (line 17357); Definition 13.2 and Definition 13.3 on p. 349 (lines 17394, 17413); Theorem 13.5 on p. 350 (line 17455), continuing on p. 351; Definition 13.6 and Example 13.7 on p. 351 (lines 17500, 17524); Section 13.2 on p. 352 (line 17534) with its five numbered steps; Section 13.2.9 ends on p. 382 (line 19078); Theorem 13.17 on p. 383 (line 19114). The running heads of pp. 130, 348–352 and 383 carry the numbers of the page markers. The differences (1)–(10) the README records were each read at these places (the copies "from one through e_0.1" at line 17478, "2 is invertible" at line 17476, the conclusion at line 17496, the W₂ and f^(−8) tests at lines 17423–17445).
- OAI26BSD: Definition 3.63 on p. 87 (line 4263), with lists of ⌈d^0.000003⌉ packets (line 4265).
- OAI26lib: 2.3 against X/Vertical.lean (Band, Tight, Vertical, Window, obj, Live: clause for clause); 2.4 against X/BaseSpec.lean (Stack) and X/Stack.lean (12 names); 2.5 against X/BaseSpec.lean (ledgerD = QS 510000000, iterCap = SlackN 680000000, Recipient, Equipped with ledgerD ≤ G, G < H) and X/Input.lean (NoPort); 2.6 against X/Cert.lean (spin through g⁻¹, sigma, the six clauses of Cert), X/Output.lean, X/Sigma.lean, X/Lanes.lean (the bound by Cloud 689000000); 2.7 against X/FirstSpec.lean (LocStep with i + 2 and 100 ≤ i ≤ 509999900, Produces, Writes, Carries with Cloud 685000000 and factor Q 0, Fields), X/Located.lean (eleven fields), X/FlagTransfer.lean, X/Bad.lean, X/Cross.lean (reval_cross, reval_imp, hypotheses as in (g)); 2.8 against ER/Flux/Solver.lean and X/Main.lean (the closed term `fun n h => (h.fields n).output`); 2.9 against ER/Flux/Template.lean, ER/Desk/Concert.lean, ER/Desk/Score.lean (Forwards, Reads with 1 ≤ dim V and penalty ≤ dim V/100, SheetMusic with receipt ≤ G); 1.1 against ER/HX/Matrix.lean (31 names), RC/Harp/Arity.lean (11 names; `sum_reps` has the moderateness hypothesis 1.1(c) states), ER/HX/Biprod.lean (8 names); 1.2 against RC/Leaf/Normal.lean (owe and tail as defined here, and the 17 theorems named) and RC/Leaf/NormalResidue.lean (33 names; htail_ui and rtail_ui with the hypotheses of 1.2(c)); 3.10–3.14 against RC/Flags/Cell.lean and M/Grid.lean, Write.lean, Audition.lean, Stack.lean, Tune.lean, Lift.lean, Echo.lean, Read.lean and X/Music.lean (constants, find, permitted, ideal, hear, charge, shake_tail with the constant 40, Close, shake_avg, Plays, plays_of_fine, read, transcript, sheet_music). The declaration names on the Locator lines exist in the files named (178 names in fifteen files checked mechanically; the names of the other files, and all the definitions, read in the files).

**Adversarial pass.** Values: φ(1) = 0.2419707, Φ̄(1) = 0.1586553, 1/√(2π) = 0.3989423, log 2 = 0.6931472.

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| `gaussHinge_bounds`, 1.2(d) | (σ, a) = (1, 0), (0, 2), (0, −2) | 0 ≤ 0.39894 ≤ 0.70711 ≤ 1; 2 ≤ 2 ≤ 2; 0 ≤ 0 ≤ 2; in general tail ≤ ‖σX + a‖₂ = √(σ² + a²) ≤ \|σ\| + \|a\| | true | none |
| `gaussHinge_lipschitz` | (1, 0) against (0, 0); (1, −1) against (1, 0) | 0.70711 ≤ 1 and 0.39894 ≤ 1; \|0.27448 − 0.70711\| = 0.43263 ≤ 1 | true | none |
| `gaussHinge_homogeneous` | t = 0, 2 at (1, 0); t = −1 | 0 = 0; 1.41421 = 2·0.70711; at t = −1 the left side is 0.70711 and the right −0.70711 | true for t ≥ 0, which is a binder | none |
| `gaussTail_le_exp` | (1, 0), (0, 5), (3, 0) | 0.70711 ≤ e; 5 ≤ 148.41; 3/√2 = 2.1213 ≤ e⁹; in general E max(σX + a, 0)² ≤ E e^(2σX + 2a) = e^(2a + 2σ²) | true | none |
| `gaussHinge_zero_right` | σ = 1, −2 | owe(−2, 0) = 2·0.39894 = 0.79788 = \|−2\|/√(2π), where σ/√(2π) would be negative; tail(−2, 0)² = 4/2 = 2 | true; the absolute value is needed and present | none |
| `gaussTail_neg_le` | (σ, a, b) = (1, 1, 1), (1, 0, 1), (0, −1, 1), (1, −1, 1) | 0.27448 ≤ 1; 0.70711 ≤ e; 1 ≤ e; tail(1, 1)² = 2Φ(1) + φ(1) = 1.92466, so 1.38732 ≤ e² = 7.38906 | true for every real a | none |
| 1.2 Check "a computed tail" | tail(1, −1)² = 2Φ̄(1) − φ(1) | 0.3173105 − 0.2419707 = 0.0753398; √ = 0.27448 | as printed | none |
| 1.2(c) | σ = b, a = b; a/b infinite | 0.27448·b, not ≺ b; with x = −a/b + (σ/b)² negative infinite, e^x ≤ 1/(1 − x) is infinitesimal | b ≺ a needed and stated | none |
| 1.1(c), residue sum over Reps(k) | scale ⊥, I = pt, k = idx; k ≡ 0, 1; k = 3 | right side res(idx)·f = 0 while Reps(k) is not small; 0 = 0; Σ f(index p) = Σ f(i); 3 f(i₀) | hypothesis "every k(i) moderate" needed, stated, and in the library's `sum_reps` | none |
| 1.1(b), order of entries | f = [[0, 1], [0, 0]], g = [[0, 0], [1, 0]] | g·f = [[0, 0], [0, 1]], f·g = [[1, 0], [0, 0]] | the stated rule gives g·f | none |
| 2.3 identity arrow | D ≤ G = H, slack = dim hi − dim lo, pass(a) = a.lo | slack(a ⊓ b) + slack(a ⊔ b) = slack(a) + slack(b) by modularity; through((u, u), (w, w)) = (u, w), dim = dim w − dim u = D(w, u), so the width bound is 0 | a vertical arrow; excluded from equipment by G < H | none |
| 2.3(d) | the proof; the third Check | val slack(a ⊔ b) ≤ tiny + tiny − val min(slack(a ⊓ b), 0) and ≥ val min(slack(a ⊔ b), 0); in the Check 0 + 1 ≤ 0 + 0 fails at (a, b), and also at ((⊥, U), (⊥, W′)) | (d) true; the Check's "alone" misleads | C01 |
| 2.4 Check | dim O = 1, stack through I | dim obj(s) ≤ dim O^I = res(\|I\|ₕ) | an object of dimension 2·res(\|I\|ₕ) + 1 is no stack through I | none |
| 2.5(c), size of the clock | q = v(ledgerD)²; q = Q_509999999 | q ≼ v(ledgerD)² and v(ledgerD) ≼_q 1; Q_510000000 exceeds every power of Q_509999999 by (C1), so the second fails | as stated | none |
| Constants, the order | (C1)–(C4) against the supplier's §5.14 with K = 510000000 | 100 < 502900000 < 503000000 < 509999900; Slack_600000000 ≻ Q_(K−1) ≥ Q_509999900; Slack_0 = Q_K ≻ Slack_600000000 | locPrice < precision < accuracy < locTier < receipt < ledgerD | none |
| 2.6 σ | I = {1, 2}, v = (1, 0), w = (0, 1); I = {1} | √(2 log 2) = 1.17741; √(log 2) = 0.83255 | as printed | none |
| 2.6 (law), degenerate | w = v; f > G; dim V = 0; F ≡ 0 | left side max(res a, 0)², right side max(a, 0)²; for f > G take a = v(f): res a = 0 against a² ; for dim V = 0: 0 against 1 at a = 1; zero family: 0 against (log 2)/2 = 0.34657 | a certificate needs dim V > 0 and f ≤ G, as the Check says; in 2.8, accuracy < ledgerD ≤ G < H, and in 2.9 precision < receipt | none |
| 2.6(d) | \|I\|ₕ = 1, n slots; the exponent | 4ⁿ = 2^(n·2); 2·Slack_690000000·Q_503000000^k ≤ Slack_690000000² ≤ Slack_689000000 by (C2), (C3) | testable by (C4), index 689000000 > 0 | none |
| 2.7(a) LocStep | (QS_100, Q_102), (QS_99, Q_101), (QS_100, Q_101) | holds; fails (i = 99); fails (index i + 1) | as printed | none |
| 2.7(d) apart, bad | three lines of a plane | apart(ℓ₁, ℓ₂) = 0 + 2 − 2 = 0; apart(ℓ₁, ℓ₁) = 1 + 2 − 1 = 2; bad(…, ⊤) = 2 − 2 = 0; bad(…, ⊥) = 2 − 1 = 1 | as printed | none |
| 2.7(g)(ii) | weights ε, 1; f = (1, 0); g = (res(1/ε), 0) | ∫f = ε ≺ 1; ∫g = 1 | the bound val g(i) ≼_s 1 is needed and stated; the route's c = (ε + \|h\|)^(−1/2) has c·h ≤ \|h\|^(1/2) | none |
| 2.8 headline | dim O = 0; G = H; id + id over 𝔽₂ | NoPort fails (dim 1 asked); equipment fails (G < H); id + id = 0 injective only on 0 | not vacuous on degenerate data; hypotheses are those of the library's Solver | none |
| 2.9(c) forwarding | two lines u ≠ u′ of a plane, y = (ℓ, ℓ); V = 0, dim W = 1 | lengths 1/2 = 1/2, meets 0 against 1/2; for V = 0 the length clause gives dim y(i) = 0 | not forwarded; the second Check needs dim V > 0 | N03 |
| 2.9(e), 3.14(e) headline | the template penalty(u) = dim V, emit = id | (stack) holds with equality, reading is empty (dim V ≤ dim V/100 fails for dim V ≥ 1), and (lift) fails as soon as Output(P) holds for a P false on zero objects | (lift) is what excludes the trivial template | none |
| 3.10(d) mesh | (0, 1, 3/10); (0, 1/5, 3/10); a = b | n = 4, width 1/4 ∈ [3/20, 3/10], 5 ≤ 16/3 points; n = 1, width 1/5 ∈ [3/20, 3/10]; n = max(0, 1) = 1, grain {a} | as printed | none |
| 3.11(b) keys | x = 0, 1, 1/3, x < −limit | (x + limit)/step = count/2 + x·Q_508500000; note = 0, 1; ⌊Q/3⌋·step ≤ 1/3 < that + step; find = 0 | as printed; \|x\| ≤ Q_502900000ⁿ < limit by (C1) | none |
| 3.12(a) queue | \|I\| = 2, m = {1} | 2 ≤ 1 + 2² = 5 ≤ 2e⁴ = 109.2 | as printed | none |
| 3.13(a) | constants x = S, y = −S, a = S, shifted by Δ, b = S + Δ; Δ = 0 | (3S + 3Δ)² − (3S)² = 18SΔ + 9Δ² ≤ 27SΔ ≤ 40SΔ; 0 ≤ 0; in the route p − q ≤ 3Δ ≤ 4Δ and the sum of hinges ≤ 9S ≤ 10S | true | none |
| 3.13(b), 3.14(c) | the constants | 80·Q_508000000/Q_508500000 is accuracy-tiny by (C1); Q_502925000 × accuracy-tiny < 1; 1.01/Q_502925000 is precision-tiny | true | none |
| 3.14(a) | constant flags const_x, const_y in dimension 1 | portion = ([r ≤ x] − [r⁺ ≤ x])·([c ≤ y] − [c⁺ ≤ y]), 1 at (x, y) only; price tag max(x − y + c, 0)², respectively (x − y)² | as printed | none |
| Conventions, spin | g = (1 2 3), v = 1_({1}) | spin(g, v)_2 = v_1 = 1; with v_(g(i)) the 1 is at i = 3 | as printed; the library's spin uses g⁻¹ | none |
| StandardDistributions §1.13 (unit) | X standard Gaussian; X Rademacher; p < 1 | 0.39894 ≤ 0.70711 ≤ 1 ≤ e; 1/2 < 0.70711; for p = 1/2, X uniform on {0, 1}: h(0, 1) = 1 against h(1, 0) + h(−1, 1) = 1/4 + 1/4 | true for 1 ≤ p; ‖X‖₁ = 0.79788 ≤ 1, ‖X‖₂ = 1, E e^(2σX) = e^(2σ²) | none |
| StochasticOrders §4.6 (unit) | N(0, 1) against Rademacher at t = 0, 1; δ₂; two Cauchy laws; n = 0 | 1/2 = 1/2; 0.07534 against 0; Φ₂′(1) = −2 = −2·Φ₁(1); both sides 0 by the convention on non-integrable functions while the laws differ; for n = 0 both sides are 1 for all laws | true for n ≥ 1 with finite n-th moments, both hypotheses of the Lean declaration | none |

**Supplier citations.** Every id in the three Dependencies paragraphs (134 citations of sections) is a heading of the roadmap cited, as that roadmap is now: the HyperfiniteLengthCategories family in the accepted designs on the board, SamplingFromExpandingNets and GlobalAndLocalRegisters at the heads of their open pull requests, StandardDistributions and StochasticOrders on main, the two new sections in the package's units. The clause letters the contracts name were read: in HyperfiniteLengthCategories 3.6(e), 3.8(c), 4.12(e); in Part II 1.1(b), 1.2(d)–(e) and its least-scale Check, 2.6(a)–(c), 2.7(c)–(d), 3.8(a), (c)–(f), 4.10(b), 4.11(b), (d), (e), 4.12(a), (b), (d), 5.14(a)–(d), (f); in Part III 1.2(c), 3.9(c), 3.13(a)–(c), 3.14(a), 4.15(c)–(d), 4.16(b)–(d), 4.17(c)–(d); in Part IV 1.1(a), 1.2(a)–(c), 1.4(d)–(e), 2.5(e)–(f), 2.6(a), 2.7(e), 3.8(a)–(d), 3.10(d)–(e); in Part VI 1.2(b), 2.5(d), 2.7(a), 3.9(d), 3.10(a)–(b), 4.11(b), 4.12(d), 4.13(d)–(e), 4.14(a).

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | HyperfiniteLengthCategories §§2.4, 2.5, 3.6, 3.7, 4.10, 4.11 | yes | yes | internal types, transfer, internal maps, \|A\|ₕ, legality |
| 1.1 | HyperfiniteLengthCategoriesPartII §§1.2, 2.6, 2.7, 3.8, 4.10, 4.11, 4.12, 5.14 | yes | yes | hsum in 4.10(b); small types 4.12(a); bijections 5.14(f) |
| 1.1 | HyperfiniteLengthCategoriesPartIII §§2.4, 3.12, 3.13, 4.15, 4.16 | yes | yes | block identities in 4.15(c), copi in 4.16(c); §1.1 used, not listed (C03) |
| 1.2 | StandardDistributions Layer 1 (§1.13) | in the unit | yes | the Gaussian clause gives the real form of 1.2(a) |
| 1.2 | HyperfiniteLengthCategories §§2.5, 3.7 | yes | yes | transfer, exp on ℝˢ |
| 1.2 | HyperfiniteLengthCategoriesPartII §§1.1, 1.2, 2.6, 2.7 | yes | yes | 2.6(a): tiny value means 0; 2.7(c): legal maps |
| 2.3 | HyperfiniteLengthCategories §§2.4, 3.8, 4.9 | yes | yes | testable types, legal families |
| 2.3 | HyperfiniteLengthCategoriesPartII §§1.1, 1.2, 2.6 | yes | yes | tiny elements closed under sums, 1.2(d) |
| 2.3 | HyperfiniteLengthCategoriesPartIII §§1.2, 2.4, 2.7, 3.9, 3.14 | yes | yes | D of subobjects is 3.9(c); description of 2.7: C02 |
| 2.3 | HyperfiniteLengthCategoriesPartVI §4.14 | yes | yes | through(a, b) = (a.hi, b.lo ⊔ a.hi), dim = D(b.lo, a.hi) |
| 2.4 | HyperfiniteLengthCategoriesPartII §§2.7, 4.12 | yes | yes | products of small types are small |
| 2.4 | HyperfiniteLengthCategoriesPartIII §§3.12, 3.13, 3.14, 4.15, 4.17 | yes | yes | kernel and range of a block, 4.15(c); dim of a product, 4.17(d) |
| 2.4 | HyperfiniteLengthCategoriesPartVI §4.14 | yes | yes | composite sectors |
| 2.5 | GlobalAndLocalRegisters §4.11 | yes | yes | depth completeness at D ∈ ℕˢ; iterCap is a hypernatural |
| 2.5 | SamplingFromExpandingNets §§1.1, 1.6 | yes | yes | Port(c, V) with 2^50 ≤ h ≤ q, 2^40·s ≤ h, expansion at res q |
| 2.5 | HyperfiniteLengthCategoriesPartII §§1.1, 1.2, 2.7, 5.14 | yes | yes | QS_i, Slack_i |
| 2.6 | StochasticOrders Layer 4 (§4.6) | in the unit | yes | used at n = 2 in the Remark only |
| 2.6 | HyperfiniteLengthCategories §§2.4, 2.5, 3.6, 3.7, 3.8 | yes | yes | |
| 2.6 | HyperfiniteLengthCategoriesPartII §§1.1, 1.2, 2.6, 4.12, 5.14 | yes | yes | averages 4.12(d); (C2)–(C4) in 5.14(d) |
| 2.6 | HyperfiniteLengthCategoriesPartIII §§2.4, 3.9 | yes | yes | |
| 2.6 | HyperfiniteLengthCategoriesPartVI §§2.5, 3.9, 3.10, 4.13 | yes | yes | 2.5(d): tail² in both orders is d²; lanes in 4.13(e) |
| 2.7 | HyperfiniteLengthCategoriesPartII §§1.1, 3.8, 4.10, 4.11, 4.12, 5.14 | yes | yes | ≤ₐ_s under the integral, 4.11(b) |
| 2.7 | HyperfiniteLengthCategoriesPartIII §3.9 | yes | yes | |
| 2.7 | HyperfiniteLengthCategoriesPartVI §§3.10, 4.12, 4.13 | yes | yes | flatness and excess in 4.13(d); integral flags 4.12 |
| 2.9 | HyperfiniteLengthCategories §3.8 | yes | yes | |
| 2.9 | HyperfiniteLengthCategoriesPartII §§1.2, 2.6, 4.12 | yes | yes | residue sums 4.12(b) |
| 2.9 | HyperfiniteLengthCategoriesPartIII §§1.2, 2.4, 3.13, 4.15 | yes | yes | isomorphisms 3.13(c), products of subobjects 4.15(d) |
| 3.10 | HyperfiniteLengthCategories §4.12 | yes | yes | selection, (e) |
| 3.10 | HyperfiniteLengthCategoriesPartII §§3.8, 4.12 | yes | yes | minimisers, 3.8(f) |
| 3.10 | HyperfiniteLengthCategoriesPartIV §§1.1, 1.2, 1.3, 1.4, 2.5, 2.6 | yes | yes | levelwise comparison is 2.5(f); cross in 2.6(a) |
| 3.11 | HyperfiniteLengthCategoriesPartII §§1.2, 2.7, 5.14 | yes | yes | |
| 3.11 | HyperfiniteLengthCategoriesPartIII §4.16 | yes | yes | joins, (d) |
| 3.11 | HyperfiniteLengthCategoriesPartIV §§1.1, 1.2 | yes | yes | |
| 3.12 | HyperfiniteLengthCategories §3.8 | yes | yes | products of testable types, (c) |
| 3.12 | HyperfiniteLengthCategoriesPartII §§3.8, 4.11, 4.12, 5.14 | yes | yes | extrema 3.8(e) |
| 3.12 | HyperfiniteLengthCategoriesPartIII §§3.13, 4.16, 4.17 | yes | yes | |
| 3.12 | HyperfiniteLengthCategoriesPartIV §§1.4, 2.7, 3.10 | yes | yes | moves 1.4(e); pairing invariant 3.10(e) |
| 3.12 | HyperfiniteLengthCategoriesPartVI §§3.10, 4.11, 4.13 | yes | yes | tail² and d² additive over products, 4.11(b) |
| 3.13 | HyperfiniteLengthCategoriesPartII §5.14 | yes | yes | |
| 3.13 | HyperfiniteLengthCategoriesPartVI §§1.1, 1.2, 2.5, 2.7, 3.9, 3.10 | yes | yes | fine view of weight dim V, 3.9(d) |
| 3.14 | HyperfiniteLengthCategories §3.8 | yes | yes | |
| 3.14 | HyperfiniteLengthCategoriesPartII §§1.1, 2.7, 4.11, 4.12, 5.14 | yes | yes | |
| 3.14 | HyperfiniteLengthCategoriesPartIV §§3.8, 3.9 | yes | yes | codes and masses; the joint frame |
| 3.14 | HyperfiniteLengthCategoriesPartVI §§3.10, 4.12 | yes | yes | tail(X, Y, a) = d(shift(X, val a) ⊔ Y, Y); d² in a frame, 4.12(d) |

Section 2.8 cites this roadmap's own sections only. The sections the later parts are said to hold (the ones the family cites as §§7, 11 and 26 of ExtractionOfGaussianFlagsPartII, §17 of Part III, §§19 and 20 of Part IV) exist in those designs with these minor ids; Parts V and VI are targets on the board without a design.

**Supplier additions.** StandardDistributions on main ends its Layer 1 at `### 1.12`, and no line of its README uses the id 1.13 as a section; the unit is a `###` heading in that layer's form, carries a *Needs:* line and no record line, cites no source and derives each claim in its route (Minkowski, monotonicity of the L^p seminorm, y + 1 ≤ e^y, §1.10 and Mathlib's moment generating function). That roadmap's Lean file states headline theorems of Layers 5, 6, 14 and 15 only, so the unit needs no declaration. StochasticOrders on main ends its Layer 4 at `### 4.5` and mentions no 4.6; the unit has the layer's form (Target, Proof route, *Needs:*, Checks), rests on the stop-loss form and the antisymmetry of §4.1, both stated there, and its declaration `TauCetiRoadmap.StochasticOrders.eq_of_integral_max_sub_pow_eq` elaborates with `sorry` as the only warning (checked standalone against Mathlib; it uses no name of that file). Neither statement is in Mathlib, in Tau Ceti (which has the layer-cake formula and no determination theorem) or in another roadmap. The accepted design of HyperfiniteLengthCategoriesPartVI plans a further section at the end of the same layer of StochasticOrders; it is not written, so no id is shared today, and the second to merge renumbers its addition and its citations.

**Duplication and ownership.** Searched by object on main, at the heads of the open roadmap pull requests and in the board's packages: ray certificates, the stackable test, located cubes, hinge moments, stop-loss transforms of a degree, `gaussOwe`, `gaussTail`: no other owner. The matrix calculus of 1.1 is cited from here by VerticalFluxReduction and stated nowhere else; Mathlib's `biproduct.matrix` needs finite index types and is compared, not restated. No declaration of the Lean file has the qualified name of a declaration in another roadmap.

Overlap check: read SamplingFromExpandingNets, SamplingFromExpandingNetsPartII, RestrictionSpacesOfStations, ObstructionToMixing, GlobalAndLocalRegisters; nothing shared (SamplingFromExpandingNets owns clocks and ports, GlobalAndLocalRegisters depth completeness, both cited; the hinge moves of SamplingFromExpandingNetsPartII and the cubes of ObstructionToMixing are other objects, as those texts say).

**Dependency check.**

```text
depcheck: 155 roadmaps, 808 edges, 0 problem(s)
```

**Section check.**

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: GlobalAndLocalRegisters (#9167 at e7d3cee); SamplingFromExpandingNets (#9158 at 095dbb5)
sections: 0 finding(s) against d55cfc7931fd (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Downstream use.**

- Downstream use: the extraction theorem (2.8; the first headline of the filed text and the input VerticalFluxReduction takes), 8 clauses: scales G, H and length categories with signatures → HyperfiniteLengthCategoriesPartII §1.2, HyperfiniteLengthCategoriesPartIII §§1.2, 2.4; recipient P → 2.5(a); dim O = 1 and id + id injective → 2.5(c), HyperfiniteLengthCategoriesPartIII §§3.9, 3.13; clock of size equivalent to v(ledgerD) with no port → SamplingFromExpandingNets §§1.1, 1.6, constants of the Conventions; vertical arrows into O^I with windows and live cuts → 2.3, 1.1(a); depth completeness at iterCap → GlobalAndLocalRegisters §4.11; ray certificate with (zero), (box), (law), (cov), (keep±) → 2.6(a), 1.2, HyperfiniteLengthCategoriesPartVI §§3.10, 4.13; Output(P) → 2.6(b).
- Downstream use: the stackable test (2.9(e) = 3.14(e); the hypothesis RestrictionToSynchronizedIntervals takes), 6 clauses: scale G ≥ receipt → Conventions (constants), HyperfiniteLengthCategoriesPartII §5.14; template with (stack) and (lift) → 2.9(a), Output from 2.6(b); concert and book → 2.9(b), 2.6(a); forwarding → 2.9(c); reading → 2.9(d); the proof → 3.10–3.14.
- Downstream use: the Gaussian hinge moments (1.2), 3 clauses: owe and tail on the standard Gaussian → Mathlib `ProbabilityTheory.gaussianReal`, defined in the Lean file; the bounds, Lipschitz estimate, homogeneity and exponential bound → StandardDistributions §1.13 (the unit); the decay of 1.2(c) → 1.2(d) and transfer, HyperfiniteLengthCategories §2.5.

In Lean: the first two are named in the module docstring as not statable, and the reason holds against the suppliers as they are now (no roadmap on main declares scales, residue fields at a scale or length categories; the family that plans them is at the design stage). The third is stated.

**Copyright and scope lines.**

Source independence: 12 passages compared with 3 sources (the comparisons of 2.3, 2.5, 2.6, 2.8 and 2.9 against OAI26TSF and OAI26BSD at their locators; the definitions of 2.3, 2.5, 2.7 and 2.9, the route of 1.2(c) and the docstrings of the Lean file against the library's files and docstrings), none shared beyond one phrase of eleven words (N02); largest share OAI26lib, 14 of 26 locators counted; contents compared with OAI26TSF Section 13 (13.1 criterion, 13.2 proof in nine parts, 13.3 joint selection) and with the library's folders: independent, and the order of 3.10–3.14 is forced by their *Needs:* lines (each needs the one before).

Research link: the extraction theorem and the stackable test are the two inputs through which the formal proofs of the OpenAI Math Release (OpenAI, 2026: the preprints OAI26TSF and OAI26BSD with the library OAI26lib) reach their statements on Tate–Shafarevich groups and on ranks of elliptic curves; rests on the README's Summary and on OAI26TSF Section 13, which I read.

Scope: in scope by a maintainers' decision — decision 1, "Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments", meets the tests of published mathematics, personal mathematics and importance here: all three headlines and the central notions are in OAI26lib (openai/math, commit 25d68c0), read file by file; no author of the sources is the pull request's author. Field: mathematics (hyperreal scales, modular lattices with dimension, Gaussian moments).

Filed text: 14 sections compared; departures: none. One row of the package's report reads `corrected: F02` (the filed text of board issue 42163, §1(c): the residue sum over repetitions, now with "every k(i) is G-moderate"); I checked it against that finding's instance (scale ⊥, I a point, k = idx: the right side is 0 while the left side is not defined) and against the library's `sum_reps`, which has the hypothesis. The statuses (T1, definitions, "stated here" for §8 with the closed term) and the citations of other roadmaps are carried as filed; the filed route's "HLC-IV §5(c)" for the levelwise comparison is a slip for clause (f) of that section, where the comparison stands. Beyond the filed text: 1.2(d) with its six Lean statements, 2.3(d), the Checks, the order receipt < ledgerD, the Checks and second route of the two units and the Lean declaration of StochasticOrders §4.6; each was checked above.

## Not verifiable

- The formal library was read as text; nothing of it was built, so "proved in the collection's Lean development" rests on the declarations and closed terms being present in the files (they are), not on a compilation.
- That OAI26TSF Theorem 13.17 "has no Lean statement in the collection" (Comparison of 2.9): I found none in the files this roadmap names, and did not search the whole library.
- The unit of StochasticOrders was elaborated standalone, not appended to that roadmap's Lean file (its imports of Tau Ceti modules were not built here); the declaration is fully qualified and uses Mathlib names only.

Automatic checks set aside as false positives: the unresolved-citation leads for the HyperfiniteLengthCategories family and for StochasticOrders §4.6 (the family is on the board as accepted designs, where every cited id is a heading; §4.6 is the unit this package adds).

## Source issues

- none

## For the human reviewers

- **Licence.** The bodies of `gaussOwe` and `gaussTail` and the statements `gaussTail_le_exp`, the Lipschitz, homogeneity and bound clauses agree with `owe`, `tail`, `tail_exp`, `tail_lip`, `tail_scale`, `tail_le` of openai/math, lean/OAI/NumberTheory/RankCircuits/Leaf/Normal.lean (names differ; the filed text gives the repository's licence as Apache-2.0).
- **Licence.** The three sources are fetched from raw files of the openai/math repository, recorded as the authors' page; the manifest's licence note (Apache-2.0, copyright placeholder not filled in) is the filed text's, and I did not open the LICENSE file.
- **Scope.** All sources are machine-written and unrefereed (the manifest and the References say so); the scope rests on the maintainers' decision 1 alone. The two supplier units cite no source and are derived from Mathlib and the suppliers' own sections.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "a4185b1d4681303eb11962bf722437ab6994c51e", "job": "REV-PKG-ExtractionOfGaussianFlags", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x71"} -->
