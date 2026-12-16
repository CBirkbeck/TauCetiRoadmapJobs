# Review of EntropySpeedAndLiouvillePropertyOfRandomWalks (pull request #6619 at 3554240)

**Verdict:** accepted

**Summary.** Accepted: no statement, Check or route was found false, every Lyons–Peres locator matches the text, every cited supplier section and pinned declaration exists and states what is used, and `Suggested.lean` elaborates with `sorry` as its only warning. There are two small corrections (a Check formula that is `0/0` at rank one, and an unnamed input in the route of 5.1) and two format notes, none blocking. Three points are left for the human reviewers: the roadmap rests on a single source, two declaration names coincide with outside formalizations, and the README carries a section on outside formalizations.

## C01 — The ball-size formula in the first Check of 3.2 is `0/0` at rank one

The Check opens "Free group of rank `k`, free generators: `|B(n)| = 1 + 2k((2k − 1)ⁿ − 1)/(2k − 2)`" (line 262) and restricts `k` only in its last clause. At `k = 1` the right side is `1 + 2·0/0`; the true value is `2n + 1`, which the next Check gives for `ℤ`. For `k = 2` the formula gives `5` and `17`, as stated, and `v = log (2k − 1)` holds for every `k ≥ 1`. Writing "Free group of rank `k ≥ 2`" at the start of the Check makes the sentence true as it stands.

## C02 — The route of 5.1 uses two bounds on the entropy of a mixture that its *Needs* line does not provide

The route says the entropy of `μ̃^{*n} = Σ wⱼ μ^{*j}` "lies between `Σ wⱼ H(μ^{*j})` and that plus the entropy of the weights" (line 412), but the *Needs* line of 5.1 is "§2.1, §3.1", and neither section states either bound. An implementer has to find the inputs. Both follow from declarations the README already cites elsewhere, applied to the lazy walk written as `X_{Bₙ}` with `Bₙ` binomial: conditioning does not increase entropy (`TauCeti.condExpCountablePartitionEntropy_le` with `TauCeti.condExpCountablePartitionEntropy_comap_eq_conditionalPartitionEntropy`, as in 2.1) gives the lower bound, and the function-of-a-label bound with the chain rule (`TauCeti.countablePartitionEntropy_comp_le`, `TauCeti.condExpCountablePartitionEntropy_pair`) gives the upper one. Naming them in the *Needs* line of 5.1 would close this.

## N01 — Counts of the submission stand in the mathematical text

"How to read the build" (lines 39–44), the second bullet of "Scope and ownership" and the module docstring of `Suggested.lean` say how many theorems the file states and which sections are "not counted as new targets". The credits to Tau Ceti (1.1) and to PaperLib (3.1) carry information; the counts ("sixteen", "eleven of the thirteen") describe the submission, and the next added target makes them wrong. They would be better left to the pull request's description.

## N02 — `IsHarmonic` and `HasLiouvilleProperty` are declared for every measurable space

The README defines both for a countable space, but the two definitions in `Suggested.lean` stand above the line that adds `[Countable α] [MeasurableSingletonClass α]`. On an uncountable space `HasLiouvilleProperty` quantifies over non-measurable `u`, whose integral is `0`. One sentence in the two docstrings saying that they are meant for countable spaces with measurable singletons would prevent a misuse.

## Verified sound

| statement | instances tried | values computed | result |
|---|---|---|---|
| 1.1 walk as a product | free group on `a, b`, `μ = (δ_a + δ_b)/2`; recursion direction | `P₁(X₁ = a, X₂ = ab) = 1/4`; `ag = ba` forces `g = a⁻¹ba`, so `0`. Pinned power is `μ^{*n} ∗ μ`; Kesten's is `μ ∗ μ^{*n}` | sound; equal by the pinned left recursion |
| 2.1 existence and bounds | rank 2 simple walk; `μ = δ_g`; `H(μ) = ∞` | `H(μ^{*2}) = (1/4) log 4 + (12/16) log 16 = (7/2) log 2`; `log 4 ≤ 3.5 log 2 ≤ 2 log 4`; `h = 0`; `h = ∞` | sound |
| 2.2 Avez's bound | rank 2; `ℤ`; trivial group | `2 log (2/√3) = log (4/3) = 0.2877`; `ρ = 1` gives `0`; `ρ = 1`, `h = 0` | sound |
| 2.3 entropy and tail | `k = 0`; `μ = δ₁`; simple walk on `ℤ` from `0`; mixed start | `0 + 0 = H(δ₁) = 0`; parity event has probability `1` from `0`, `1/2` from the mixed start | sound; point start needed and stated |
| 3.1 speed | `ℤ` with drift; rank 2, `n ≤ 4` | `|2p − 1|`; `E|Xₙ| = 1, 3/2, 17/8, 21/8` from `P(|X₃| = 1) = 7/16` | sound |
| 3.2 `h ≤ l v` (headline) | rank 2, 3; `ℤ`; trivial group; rank 1 in the Check | `|B(1)| = 5`, `|B(2)| = 17`; `0.2877 ≤ 0.5493`, `0.5878 ≤ 1.0730`; `v = 0`; rank 1 gives `0/0` | theorem sound; C01 for the Check |
| 3.2 route | log-sum on `B(N)` with sub-probability `ν_ε` | `ν_ε(Γ) ≤ Σ (1 − e^{−ε}) e^{−kε} = 1`; error term `≤ −p(B) log p(B) → 0` | sound |
| 3.2 Check, heavy tail | masses `∝ 1/(|n| log² |n|)` | entropy sum `~ Σ 1/(n log n) = ∞`; first moment `~ Σ 1/log² n = ∞` | sound |
| 3.3 pathwise entropy | `Γ` finite, `μ` uniform; Kingman's limit | `log |Γ|/n → 0`; supplier's limit `inf_{n ≥ 1} ∫fₙ/n = inf H(μ^{*n})/n = h` | sound |
| 4.1 harmonic and invariant | `κ = id` on two points; irreducibility at the pin | every `u` harmonic, every event `0/1`, Liouville fails; pinned class allows `n = 0`, so `id` on two points is not irreducible | sound |
| 4.2 lazy chains | binomial coefficients; conductances `2^{C(k,2)}` | `Σ_k |C(n,k) − C(n,k−1)| = 2 C(n, ⌊n/2⌋)`; back-step `1/(1 + 2ᵏ)`, summable | sound |
| 5.1 lazy halving | `μ = δ₁` on `ℤ`; `μ = δ_e`; `H(μ) = ∞` | `E|X̃ₙ| = n/2`, `l̃ = 1/2 = l/2`; `0 = 0/2`; `∞ = ∞/2` | sound; C02 for the route |
| 5.2 Kaimanovich–Vershik–Derriennic (headline) | `ℤ` with drift; `δ₁` and `δ₀` on `ℤ`; trivial group | drift: irreducible, `h = 0`, Liouville, `l = |2p − 1| > 0`; `δ₀`: `h = 0`, trivial σ-algebras, Liouville fails, not irreducible | sound; irreducibility needed and stated |
| 5.3 Karlsson–Ledrappier (headline) | `ℤ` with drift; `δ₁` on `ℤ`; `δ₀` | `φ(n) = ±n`, `∫φ dμ = |2p − 1|`; `δ₁`: Liouville, `l = 1`, `φ = id`; route gives `E φ(γZ) = φ(γ) + l`, `φ(1) = 0` | sound; first statement needs no irreducibility |
| 5.3 four equivalences | trivial group; `δ₀` on `ℤ` | all four false; `δ₀`: `l = h = 0`, Liouville fails, not irreducible | sound |
| 6.1 free group (headline) | `k = 2`, `k = 1`; recursion | `E|Xₙ| = n/2 + (1/2) Σ_{j<n} p_j(1)` gives `1, 3/2, 17/8, 21/8` with `p₂(1) = 1/4`; `p₄(1) = 28/256`; `k = 1` gives `0` | sound; elaborated casts are `(↑k − 1)/↑k` |

- Source locators checked against the text: 20 of 20 Lyons–Peres locators ((13.5) p. 429; Theorem 14.1 p. 470; (14.3), Proposition 14.6 p. 473; Theorem 14.7 p. 474; Theorem 14.9 p. 475; Theorem 14.10 p. 476; Proposition 14.12 p. 478; Corollary 14.13, Example 14.15, Lemma 14.16 p. 479; Proposition 14.17, Theorem 14.18 p. 480; Lemma 14.19, Theorem 14.20 p. 481; Proposition 14.22 pp. 482–483), LP lines 21689, 23928–24560.
- Library declarations opened at the pins: 38 of 38 cited names found in the files the README gives (11 Mathlib, 27 Tau Ceti); definitions read: `ProbabilityTheory.Kernel.IsIrreducible`, `MeasureTheory.Measure.mconvolutionPower`, `TauCeti.countablePartitionEntropy`, `TauCeti.condExpCountablePartitionEntropy`, `Group.Generators`, `MeasurableSpace.invariants`, `TauCeti.Probability.pathTail`. No pinned declaration states a harmonic function of a kernel, a Liouville property, a word-growth function or a multiplicative step kernel.
- Elaboration: `Suggested.lean` elaborates with 16 `sorry` warnings and nothing else. One-tactic probe (`rfl`, `simp`, `infer_instance`) closes none of the 16 theorems. All 29 elaborated types compared with the README; the three definitions `avezEntropy`, `walkSpeed`, `lazyStep` do not take `[Countable Γ] [DiscreteMeasurableSpace Γ]` and do not need them; every theorem carries them.
- Dependency check: `depcheck: 37 roadmaps, 142 edges, 0 problem(s)`. Nothing changes outside the folder. The automatic checks all passed.
- Downstream use: Kaimanovich–Vershik–Derriennic (Summary, 5.2), 6 clauses: countable discrete group → Mathlib; step law and kernel → 1.1 `mulWalk`; irreducible → Mathlib `Kernel.IsIrreducible Measure.count`; `H(μ) < ∞` → Tau Ceti `countablePartitionEntropy`; Liouville → 4.1; tail and invariant triviality → Tau Ceti `pathTail`, Mathlib `invariants`.
- Downstream use: `h ≤ l v` (Summary, 3.2), 5 clauses: finite generating family → Mathlib `Group.Generators` with `[Finite ι]`; first moment → `Integrable` of `wordLength`; `h` → 2.1; `l` → 3.1; `v` → 3.2 `growthExponent`.
- Downstream use: Karlsson–Ledrappier (Summary, 5.3), 4 clauses: Liouville → 4.1; first moment → as above; homomorphism bounded by word length → stated in 5.3; `l` → 3.1. A probe corollary (finite generating family, irreducible, first moment, `growthExponent P = 0` gives the Liouville property) elaborates from 3.2 and 5.2 with no further hypothesis.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | KestenAmenabilityAndSpectralRadius §1.1 | yes, on main | yes | `conv`, `convPow`, `returnProb`, `walkSpectralRadius` agree with the copies character for character |
| 1.1 (prose) | RandomWalksOnFiniteGroups 1.1 | yes, on main | yes | `randomWalk` is declared under `[Fintype G]`; a comparison, not a supplier |
| 2.2 | KestenAmenabilityAndSpectralRadius §1.1, §1.2 | yes | yes | §1.2 asks nonnegative, summable, symmetric; the mass function of a symmetric probability measure is |
| 3.3 | SubadditiveAndMultiplicativeErgodicTheorems §2.1, §2.5 | yes, on main | yes | §2.5 asks a probability measure, an ergodic map, integrable terms for `n ≥ 1`; limit is the infimum of averaged integrals |
| 6.1 | KestenAmenabilityAndSpectralRadius §1.1, §3.1 | yes | yes | §3.1 holds for `k ≥ 1`; its step is the mass function of `freeWalkStep k` for `k ≥ 2` |

Overlap check: read KestenAmenabilityAndSpectralRadius, KestenStigumAndCriticalBranching, HittingAndCoverTimes, SubadditiveAndMultiplicativeErgodicTheorems, RandomWalksOnFiniteGroups, CountableMarkovChainErgodicTheoremAndCLT; spectral radius → KestenAmenabilityAndSpectralRadius (cited, speed listed there as not treated); Kingman's theorem → SubadditiveAndMultiplicativeErgodicTheorems (cited); step kernel on a finite group → RandomWalksOnFiniteGroups, on a countable group → this roadmap (difference stated in 1.1); nothing else shared.

Source independence: 13 passages compared with 1 source (the routes of 2.1–5.3 and 6.1, the Check of 4.2, the convention on lazy chains), longest shared run 7 words of prose ("is a nonnegative harmonic function vanishing at"), none copied; largest share LP, 20 of 20 locators; contents compared with LP Chapter 14: sections 2.1–5.3 take the results of LP §§14.1–14.2 in their order, which the *Needs* lines force except for the place of Layer 4 and of 2.2, 3.3; the six layers do not map onto LP's sections and Layers 1, 4, 6 have their own scope: independent. The six primary papers were not read.

Research link: the entropy criterion of Kaimanovich–Vershik (1983) and Derriennic (1980), Avez's bounds (1972, 1976), Guivarc'h's inequality (1980) and the Karlsson–Ledrappier theorem (2007), as presented in Lyons–Peres (2016), Chapter 14; rests on the README's references and on LP §§14.1–14.2 and its notes.

## Not verifiable

- Avez 1972 and 1976, Derriennic 1980, Guivarc'h 1980, Kaimanovich–Vershik 1983, Karlsson–Ledrappier 2007: cited through Lyons–Peres only; not opened.
- The conductance exponent of Lyons–Peres, Example 14.15: the superscripts are lost in the text extraction; the README's `2^{C(k,2)}` gives the back-step probability `1/(1 + 2ᵏ)` that the source prints.
- "Prior formalization": the five PaperLib declarations of `Probability/Ergodic/SublinearTracking.lean` were found in that repository; the other outside declarations (PaperLib's Kingman, growth and Liouville files, atlas-lean, lean-fractal-geometry, formal-papers-2023 and -2024, Lattice-Probability) were not opened.

## Source issues

- **Gap** in LP at Exercise 14.3, p. 472: the source says a discrete variable whose conditional entropy given a σ-field equals its entropy is independent of the σ-field; it should be assumed that the entropy is finite (a pair of an independent variable of infinite entropy and a measurable nonconstant one is a counterexample); affects nothing.

## For the human reviewers

- Not tested against a second source: all 20 locators are to Lyons–Peres, *Probability on Trees and Networks* (authors' corrected version of 19 August 2026); the six primary papers in the references are cited through it and were not read.
- Licence: the README says `growth` (`Suggested.lean`, 3.2) is the same function as `Group.Generators.growth` of facebookresearch/atlas-lean, and `HasLiouvilleProperty` shares its name with PaperLib's `ProbabilityTheory.HasLiouvilleProperty` (google-deepmind/formal-papers); neither file was compared.
- The README has a "Prior formalization" section naming outside repositories and credits 3.1 to PaperLib; whether a roadmap carries such a section is a policy decision.
