<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40784#issuecomment-7905719349 -->
Red team round 1 pass b (claude) of 14c946f

Verdict: needs_changes

> [!WARNING]
> **Possibly out of scope.** The published-mathematics test fails. Field: number theory and probability. The headlines 6.2(b), 8.1, 8.3 and the central notions (convex log volume, family at all primes) are carried only by LSABC26, a GitHub repository (lsernau/abc-lean, one commit, 2026, unrefereed; 14 files read). It calls itself a rewriting of the Alpöge release and is not the repository decision 1 names, so the decision is not applied. 5.4 is classical; 2.6 is the roadmap's own. No refereed source is cited.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 16 passages compared with 1 source (8 files of LSABC26: the heads of Balanced.lean, Independent.lean, Profile/Basic.lean, Profile/Frame.lean, LogVolume/Basic.lean, ProductFormula/Defs.lean and LogVolume/Realization.lean, and the docstrings of `PartitionProfile`, `frame`, `laplace`, `ConvexLogVolume`, `GaussianLogVolume`, `LocalLogVolumeFamily`, `raise`, `convexOn_val_mapSup` and `exists_action`); one follows the source clause by clause and one sentence is within two words of it (R02), the others are independent; largest share LSABC26, 30 of 30 source lines; contents compared with LSABC26's files and stated reading order: independent (Layers 4, 6, 7 and 8 draw on one file each, but Profile/Copies.lean is split over 1.3, 2.5, 3.3, 3.4 and 3.5, Layers 1, 3 and 5 gather several files, 2.6 has no counterpart, and Layer 7 stands before Layer 8 against the source's order; the orders 4 → 6 → 8 and 5, 6 → 7 are forced by the needs of 6.1, 8.1 and 7.1).

**Research link:** the source's docstrings present convex log volumes and their families at the primes as the Gaussian-model step of a Lean proof of abc-type statements (Sernau, after Alpöge et al., 2026), and 5.4 is the classical product-formula inequality for algebraic integers. The README names no published result that uses the headlines; this rests on the source.

**For the human reviewers:** this review raises 5 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The product inequality 5.4 is ArithmeticTensorPrices §2.1 in another normalisation, yet the roadmap owns it, names it a headline and lists that roadmap as a neighbour "with no statement taken"

   A reader of the Summary and of "Scope and ownership" takes the first inequality of 5.4 and its equality case to be this roadmap's theorem, and an implementer would prove it a second time. ArithmeticTensorPrices, which is on main and earlier in the merge order, states in its §2.1: for x ∈ K^×, Σ_v n_v·log₂|x|_v = 0, and for a nonzero algebraic integer x and every finite set s of finite places, Σ_(v∈s) n_v·log₂|x|_v ≥ −Σ_(w|∞) n_w·log₂|x|_w, with n_v = [K_v : ℚ_p]/[K : ℚ] (its Conventions, Number fields). At a prime 𝔭 with ramification index e and residue degree f over p, n_v = ef/d and |x|_v = p^(−ord_𝔭(x)/e), so n_v·log|x|_v = −(f·log p/d)·ord_𝔭(x) = −w_𝔭·ord_𝔭(x); and Σ_(w|∞) n_w·log|x|_w = log abs(N(x))/d. So the first inequality of 5.4 is that inequality multiplied by −log 2, and the equality clause is its product formula restricted to a P containing every prime of positive order. I checked the dictionary on the instance both roadmaps compute: K = ℚ(i), x = 1 + i gives −1/2 there (in log₂) and (log 2)/2 here. The README says the same in the last Check of 5.4 ("the first inequality is its inequality … multiplied by −log 2") and under Neighbours ("5.4 is an equivalent form"), while "This roadmap owns: … the product inequality in the form of 5.4" (Scope and ownership, line 850), the Summary lists it among the headline theorems (line 8), and the contract "From TauCetiRoadmap.ArithmeticTensorPrices" says "in a Check of 5.4 only" (line 944). What is new in 5.4 is the dictionary between (n_v, |·|_v) and (w_𝔭, ord_𝔭), and the bound log abs(N(z))/d ≤ log house(z).

   The smallest repair: in 5.4, say that the first inequality and its equality case are ArithmeticTensorPrices §2.1 read through w_𝔭·ord_𝔭(z) = −n_v·log|z|_v and log abs(N(z))/d = Σ_(w|∞) n_w·log|z|_w, and make that dictionary and the house bound the target; add `ArithmeticTensorPrices §2.1` to the needs line of 5.4 and to the Layer 5 Dependencies; move ArithmeticTensorPrices from "Neighbours, with no statement taken from them" to "Stated elsewhere and used here", and change its contract bullet from "in a Check of 5.4 only" to "used in 5.4"; in "This roadmap owns", replace "the product inequality in the form of 5.4" by "the form of the product inequality in the weights w_𝔭 and orders ord_𝔭, and its bound by the house"; in the Summary, say whose inequality it is. The route from Mathlib may stay as the proof of the dictionary. `sum_primeWeight_mul_primeOrder_le` may stay in the Lean file as the form on this roadmap's `primeWeight` and `primeOrder`; its docstring and the module docstring would then say that it is the form of ArithmeticTensorPrices §2.1 in these definitions rather than a headline the roadmap is built to reach. The dependency direction is sound: ArithmeticTensorPrices precedes this roadmap in the merge order and is on main.

2. **F02** (P2) The second Check of 4.2 follows the source's description of `frame` clause by clause, with its first sentence word for word

   The project's contract is that no source passage is copied, and this Check is one. Its title, "Two labels need not lie in one frame", is the source's sentence verbatim (8 consecutive words; LSABC26, New/Model/Gaussian/Profile/Frame.lean, docstring of `frame`, lines 69–73 of the worker's extraction). The body then runs through the same four clauses in the same order: three bits and two profiles whose levels in (0, 1] are one bit and the majority; "in one frame"; "the same partition or … independent"; "agree with probability 3/4". The README's source line says that both Checks of 4.2 are the examples of that docstring, which makes the origin clear but not the wording the roadmap's own. A second, lesser instance of the same kind is in the Summary (line 3): "two variables are independent when they are functions of the members of a uniform pair" against the head of Lib/Probability/Independent.lean (extraction lines 15–16), which differs by "when" for "if" and one dropped word.

   A side effect: the Check argues with independence and a probability, notions that 4.2 does not have among its needs (they are those of 2.6). A rewriting by counting repairs both. One that I verified:

   > *A label outside the frames of another.* Binary alphabet. Let Y be the partition of Ω by the majority of ω(0), ω(1), ω(2); the majority is a balanced function on Ω_({0,1,2}), so F(Y) = g·x_(1_0) for some g ∈ 𝒢 (2.1(c)), and (F(Y), 0) is a label. Suppose x_(1_0) = k·x_ξ and F(Y) = k·x_η for one k ∈ 𝒢. Both paths are ⊥ for t ≤ 0, have two classes for 0 < t ≤ 1 and are ⊤ after, so ξ = 1_A and η = 1_B for coordinates A, B of size 2 (3.1(b)), and π_({0}) = k·π_({A}), Y = k·π_({B}). For A = B the two partitions are equal; for A ≠ B each class of one meets each class of the other in a quarter of Ω_J, for J finite and large. But on Ω_({0,1,2}) the classes of ω(0) and of the majority meet in 3, 1, 1 and 3 points: neither 4, 0, 0, 4 nor 2, 2, 2, 2.

   (The counts: ω(0) = 0 with majority 0 at 000, 001, 010; with majority 1 at 011; ω(0) = 1 with majority 0 at 100; with majority 1 at 101, 110, 111.) For the Summary: "two variables are independent when each is a function of one member of a pair that is uniform as a pair".

**Summary.** Possibly out of scope: the headlines 6.2(b), 8.1 and 8.3 and the notion of a convex log volume are carried only by an unrefereed GitHub repository. Two findings (both P2), three small corrections and two format notes. No stated result was found false: every theorem, Check and worked value I recomputed holds as written, the nine Lean statements say what the README says, and all 47 supplier citations on the needs lines resolve to sections that state what is used. The two findings concern ownership of the product inequality 5.4 and one Check whose wording follows the source.

## C01 — The statement `ConvexLogVolumeFunction.exists_realisation` is the supplier's realisation theorem at T = Lab and G = ℝ × S, and neither the docstring nor the Summary says so

DimensionModulesAndDefinableSubspacesPartII states `LogVolumeFunction.exists_realisation` (its §§13.4 and 13.5): for every log-volume function with labels in a nonempty preorder, a strict complete calculus with the U(a), the value formula, and an action by exact maps of every monoid G acting on the labels with vol(v, g·a) = vol(v, a) + #κ·d(g). The statement here is that one with T = `Alphabet.PathLabel`, G = `Multiplicative ℝ × τ.symmetries` and d(c, φ) = c, the universe levels included (`CalculusData.{v, max v u 1}` on both sides). What this roadmap adds is that the hypothesis holds: S acts on labels (3.4(b)), and f(v, (c, φ)·p) = f(v, p) + #ρ·c (6.2(b) and (C2)). The route of 8.3 says this; the docstring and the Summary present the realisation as a theorem of its own. One sentence in the docstring ("the realisation of DimensionModulesAndDefinableSubspacesPartII 13.4–13.5 for the labels of 4.1 and the monoid ℝ × S, whose hypothesis is 3.4(b), 6.2(b) and (C2)") would keep an implementer from proving the completion twice.

## C02 — "Downstream consumers" and "Outside this roadmap" call LogVolumesOfLabelledMatricesAndTheirModelsPartII planned, while it is an open roadmap with Layers 9–13 that cites sections of this one

A reader cannot tell from "(planned)" (lines 839 and 873) that the consumer exists and what it reads here. At its head it cites, among others, §3.1(c) and §4.1(a) of this roadmap and takes its realisations to be the triples (C, U, Φ) of 8.1 and 8.3. Dropping "(planned)" for that roadmap, and keeping it for PrimePowerFiltrationSystems, would be accurate. No statement is affected.

## C03 — The needs line of 5.4 lists §5.1, which 5.4 does not use

The statement and the three routes of 5.4 use the house through Mathlib's and Tau Ceti's declarations and the orders of 5.3; row masses (5.1) occur nowhere in it. The line `*Needs:* §§5.1 and 5.3` and the sentence "5.4 uses 5.1, 5.3, …" in the Layer 5 Dependencies would read `§5.3`.

## N01 — The supplier citations on the needs lines carry no section sign

`EntropyProfilesAndGaussianModels 1.1` and the like are written once per section with the roadmap's full name, so no id is lost today; the signed form (`EntropyProfilesAndGaussianModels §1.1`) is the one to restore when the four suppliers are on main. The repair report of round 2 records why it is not written now; nothing to change in this round.

## N02 — `sources.toml` records the repository under the licence class of an author's page

The entry's `url` is a raw file of a GitHub repository; its `version_note` gives the licence (Apache-2.0). The class is the service's to assign; listed for the human reviewers below.

## Verified sound

Counts: 48 declarations read (9 theorems, 39 definitions, structures and instances); 30 README sections with all their targets read (every line of the README and of the Lean file); 30 source lines checked: the 174 declaration names cited from 12 files of LSABC26 were searched mechanically and all found, and the 15 names cited from LogVolume/Basic.lean and ProductFormula/Defs.lean were read in place; 76 Check bullets read, and every one that carries a value or a counterexample recomputed (the values are in the two tables below); 47 supplier citations on needs lines opened, plus the 9 used in Checks and prose; the 9 Tau Ceti declarations and the Mathlib declarations of the routes and needs lines opened at the pins (about fifty names).

### Suggested.lean, declaration by declaration

| declaration | section, context | README statement | instances and values | result |
|---|---|---|---|---|
| `Alphabet`, `Alphabet.Space`, `Alphabet.Block`, the `NeZero` instance, `Alphabet.IsRenamingOn`, `Alphabet.zeroPath`, `Alphabet.pathDilation`, `Alphabet.pathSum` | supplier definitions; explicit binders | Conventions | compared line by line with the companion file of EntropyProfilesAndGaussianModels at its open head: bodies identical | sound |
| `Alphabet.pathTransport` | supplier definition | Conventions, Renamings | `(x t).comap g.symm`: ω ~ ω′ iff g⁻¹ω ~ g⁻¹ω′; size 3, cycle 0↦1↦2↦0, classes {0,1},{2} go to {1,2},{0} | sound |
| `Alphabet.copyPath` | supplier definition | 3.3, EntropyProfiles 4.7 | zero ↦ zero: at t ≤ 0 equality on the range of e and off it is ⊥; at t > 0 the preimage of ⊤ is ⊤ | sound |
| `IsLabelIncreasing`, `LogVolumeFunction` | supplier definitions | Conventions; 6.1 | identical to the bodies in the companion files of RealisationOfMatrixRankFunctionals and DimensionModulesAndDefinableSubspacesPartII; (V1) direction: θ label-increasing from a′ to a gives vol(lvθ, a′) ≤ vol(v, a); zero ring, (1) = (0): 1 ≤ 0 with (C1), as 6.1(b) says | sound |
| `CalculusData`, `.IsSubmoduleCalculus`, `.objDist`, `.IsComplete`, `.IsStrict`, `.IsBox`, `.IsExactMap` | supplier definitions | 8.1, 8.3 | `objDist`, `IsComplete`, `IsBox`, `IsExactMap` compared with the supplier files: identical; for ι = Unit a box of U(p) in a strict calculus is U(p) itself, so the value clause of the realisation is not vacuous | sound |
| `IsEquifibred` | 1.1 | balanced maps | 3 → 2: 3 = 2·#γ impossible; ℤ/6 → ℤ/3: γ = kernel of order 2; empty domain: γ empty; γ in the universe of α loses nothing (a fibre is a subtype of α) | sound |
| `Alphabet.DependsOnFinitelyMany`, `Alphabet.HasInfiniteSizeClasses`, `Alphabet.Splitting` | 1.2, Conventions, 1.3 | same | empty N: splitting by empty maps, infinite size classes vacuously; one coordinate of size 3 among size 2: no splitting; fields give injective, disjoint, covering | sound |
| `Alphabet.IsCountingUniform`, `Alphabet.IsCountingIndependent` | 2.1, 2.2 | same | (ω(0), ω(0)): fibres 1, 0, 0, 1 on Ω_({0}), not uniform; γ, δ in the universe of the coordinates: a uniform pair has finitely many values | sound |
| `Alphabet.exists_isRenamingOn_isCountingIndependent` | 2.3(b); hA, hZ explicit | same | one coordinate of size 2 (no infinite size class): g·ω(0) ∈ {ω(0), 1 − ω(0)}, pair takes 2 of 4 values, statement fails, hypothesis needed; constant Z: g = 1 | sound |
| `Alphabet.exists_isCountingUniform_quotient` | 2.4(b) | same | A = ℤ/4, Λ = 2A, Λ′ = 0: υ a point; wrong model U = Z mod Λ fails the first clause unless Λ + Λ′ = A; ψ bijective checked both ways | sound |
| `Alphabet.productLaw` | 2.6 | μ | `infinitePi` of `uniformOn univ`, probability measures as s(n) ≥ 2 | sound |
| `Alphabet.isCountingUniform_iff` | 2.6(a); `[DiscreteMeasurableSpace α]` | same | empty N: both sides say α is a point; binary alphabet, E = ω(0) changed at one point: uniform law, not finitely dependent, not uniform, so the middle clause is needed; with finite dependence E is measurable, so `map` is the law | sound |
| `Alphabet.IsCountingIndependent.indepFun`, `Alphabet.isCountingIndependent_iff_indepFun` | 2.6(b) | same | size 8, h = 1_{4..7}, h′ = 1 off {0, 4}: n = (4, 4), m = (2, 6), cells 1, 3, 1, 3 = n_a·m_b/8; after the fresh copy 8, 24, 8, 24 = n_a·m_b | sound |
| `Alphabet.coeffPath`, `Alphabet.IsCoeffPath`, `Alphabet.pathScale`, `Alphabet.coeffVariance` | 3.1, 3.2 | same | ξ = 1_m − 1_n, m ≠ n: ⊥, π^({n}), π_({m}), ⊤ on the four intervals; ξ = 0: zero; var((3/2)·1_m − 2·1_n) = (9/4)·log 2 + 4·log 3 | sound |
| `IsUnitPair`, `Alphabet.Splitting.rotatePath`, `.rotatedCoeffs` | 3.3 | same | c = (1, 0): rot = C_(τ_0) x + zero = C_(τ_0) x (join with ⊥, meet with ⊤) | sound |
| `Alphabet.Splitting.rotatePath_coeffPath` | 3.3(c); `variable {A}` only, hc explicit | same | t > 0: meet of the two comaps is "agree at τ_a(n) with t ≤ c_a·ξ_n"; t ≤ 0: join of R₀ × Eq and Eq × R₁ is R₀ × R₁; c = (1, 0) checked separately; var = (c₀² + c₁²)·var; c = (1, 1) doubles it | sound |
| `Alphabet.Splitting.symmetries` | 3.4 | same | empty N: one path, S trivial | sound |
| `Alphabet.PathLabel` and its order, `.addShift`, `Alphabet.frameLabel` | 4.1, 4.2 | same | antisymmetry by structure eta; `frameLabel` carries its witness; nonempty: (zero, 0) = frame_1(0, 0) | sound |
| `primeWeight`, `primeOrder` | 5.3 | same | ℚ, (2): w = log 2, ord(12) = 2, ord(3/4) = −2, ord(0) = 0; ℚ(i), (1 + i): w = (log 2)/2, ord(2) = 2 | sound |
| `sum_primeWeight_mul_primeOrder_le` | 5.4; z : 𝓞 K, hz explicit | same | z = 12: log 12 = log 12 = log 12; 1 + i: (log 2)/2 three times; 1 + √2: 0 = 0 < log(1 + √2); z = 2/3 (not integral): log 2 > log(2/3), integrality needed | true; ownership is R01 |
| `ConvexLogVolumeFunction` | 6.1; `{A}`, `(τ)` | (C1)–(C3) | J₀ and Δ_ℓ satisfy (V1)–(V3) and (C1)–(C3) (below); C·#κ fails (C1) | sound |
| `ConvexLogVolumeFunction.vol_addShift` | 6.2(b); hv explicit | same | J₀, zero 1 × 1 matrix: raising adds 0, surjectivity needed; no rows: adds 0 = 0·c | sound |
| `ConvexLogVolumeFunction.exists_realisation` | 8.1, 8.3 | existence form | J₀: U(x, β) = U(zero, β), Φ(c, φ) translates the chain; d(c, φ) = −c fails at v = (1); instance of the supplier's statement (C01) | sound |

No declaration is padding by the one-tactic probe: none restates a definition, mirrors a Check or follows from one pinned lemma. No statable headline is absent: 7.2 has the conclusion of 5.4, and the uniqueness clause of 8.3 needs the canonical map from formulas, which the pins lack; the module docstring says both. The elaborated types supplied with the brief agree with the source text of the file, and no section binder is lost (the only `variable` lines bind `A`, `O`, `τ`, which every type mentions).

### README, section by section

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 (a)–(e) | 3 → 2; {0..3} → {0, 1} with fibres 3, 1; empty domain; ℤ/6 → ℤ/3 | not balanced; not balanced; balanced, onto only for empty β; fibres of size 2 | holds | none |
| 1.2 (a)–(d) | flip at 0 on ω(0), ω(1); flip of every coordinate | 1 − ω(0), ω(1); no renaming | holds | none |
| 1.3 (a)–(d) | empty N; one coordinate of size 3; mixed alphabet (0, 3) = τ_1(0, 1); g_0 = flip, g_1 = 1 | splitting exists; none; h_1(ω)(0, 1) = ω(0, 3); k = g_0; g_D⁻¹(ω) = ω∘σ gives g_D·X = X∘(ω ↦ ω∘e) | holds | none |
| 2.1 (a)–(d) | ω(0) against ω(0)·ω(1) on Ω_({0,1}) | fibres 2, 2 against 3, 1 | holds | none |
| 2.2 (a)–(c) | ω(0), ω(0) + ω(1); (ω(0), ω(0)); three values on the binary alphabet | bijection of (ℤ/2)²; 1, 0, 0, 1; 3 ∤ 2^#I | holds | none |
| 2.3 (a)–(e) | single coordinate of size 2; E = ω(0), Y = ω(1); constant Z | fails without fresh coordinates; ω(0) + ω(1) uniform and independent of ω(1); g = 1 | holds | none |
| 2.4 (a), (b) | ℤ/4, H = {0, 2}, T = ω(0), U = 2ω(1) and U = 2ω(0) | values 0, 1, 2, 3 once each; only 0 and 3 | holds | none |
| 2.5 (a)–(c) | X = ω(0), τ_a(n) = 2n + a | X∘h_0 = ω(0), X∘h_1 = ω(1) | holds | none |
| 2.6 (a), (b) | as in the Lean table | as there; the entropy of the values of a uniform E on I is log #α | holds | none |
| 3.1 (a)–(e) | coin; ξ = 1_m − 1_n; c = 0 in the meet formula; c < 0 | F(π_({n})); four levels; ⊥ for t ≤ 0 and ⊤ after; x_(c·1_n) = D_(−c) N_({n})(⊤) with levels ⊥ (t ≤ c), π^({n}), ⊤ | holds | none |
| 3.2 | coin; sizes 2 and 3 with coefficients 1, 1 | log 2; log 6 | holds | none |
| 3.3 (a)–(d) | s + t = 0; c = (1, 0); c = (1, 1); m = τ_1(n) | c = (1, 0) serves; copy; variance doubled; x_(1_m) is no copy_0(y) | holds | none |
| 3.4 (a)–(c) | rot_c(zero); copy_0∘copy_1 against copy_1∘copy_0; empty N | zero; x_(1_m) with m = τ_0τ_1(n) ≠ τ_1τ_0(n); trivial group | holds | none |
| 3.5 (a)–(d) | binary alphabet; one k for all y | exchange n ↦ n + 1 − 2(n mod 2); impossible, k fixes x_(1_(2n)) for 2n, 2n + 1 off its set | holds | none |
| 4.1 (a)–(c) | ℤ and the zero ring; 0·(x, β) | direction as stated; (zero, 0) | holds | none |
| 4.2 (a)–(c) | flip at n; ω(0) against the majority | same label from two frames; cells 3, 1, 1, 3 | holds | wording, R02 |
| 4.3 (a), (b) | coin with shift β; the family of the Check at t = 10⁻⁵ | e^β·√2; 1.5 + 10⁻⁵·(0.5916 + 3.6970 + 2) = 1.50006 | holds | none |
| 5.1 (a), (b) | (12, −5); (1 + i, 1); (1/2) over ℚ | 17; √2 + 1; 1/2 < 1 | holds | none |
| 5.2 (a), (b) | identity; a = (1 −1), (1 1) with f constant | #κ·log 2; mass 0 < 2, 2 = 2 | holds | none |
| 5.3 (a), (b) | as in the Lean table | as there | holds | none |
| 5.4 | as in the Lean table; n-th powers | sum is log n for a positive integer n | holds | R01, C03 |
| 6.1 (a), (b) | J₀ over a field; Δ_ℓ over ℤ; C·#κ; zero ring | (V1) for J₀ by Cauchy–Binet and a matching in θ; for Δ_ℓ with det l = ±1 and a nonzero term of least ℓ-order; (V2) by the block-triangular minor; (V3) as nonzero minors of full rank of diag(v, v′) are products; Δ_ℓ((ℓ), (x, β)) = β − 1; 1 ≤ 0 | holds | none |
| 6.2 (a), (b) | F = max(b, 0), w = γ = 1; midpoint bound | F(0) = 0 ≠ 1 = F(−1) + 1 when only t ≥ 0 is assumed; η(s) ≤ F(2b)/2 | holds | none |
| 6.3 (a), (b) | J₀; Δ_ℓ at (a 1) with shifts 0, −e; Δ_2 at (1 1) with 0, −1 | max(β, r); max(−ord_ℓ(a), −e); 0 ≠ −1 | holds | none |
| 6.4 | J₀ with N nonempty and N empty; Δ_ℓ at (ℓ 1) with shifts 0, −1 and 0, −2 | difference 0 < e^(−5); (N) vacuous; −1 and −1 ≠ −2; (N) and its constants 12, 1, −5, e^(−5) agree with the source's structure | holds | none |
| 7.1 (a), (b) | K = ℚ, J₀ and Δ_ℓ on integer matrices surjective over ℤ | 0 ≤ J₀ − Δ_ℓ ≤ ord_ℓ(det v_I); Σ log ℓ·ord_ℓ ≤ log abs(det v_I) ≤ Σ_j log mass(v_j) | holds | none |
| 7.2 | a = 12, P = {(2), (3)}; powers | first step log 13, limit log 12; J(v, p) = 0 from both sides; Δ_𝔭(v, p) ≤ −ord_𝔭(a) | holds | none |
| 8.1 (a)–(c) | J₀; Δ_ℓ; unbounded β | d(U(x, β), U(zero, β)) = 2β − 2β = 0; max(−ord_ℓ(a), −e); no least subspace of arity one | holds | C01 |
| 8.2 | J₀, v = (1) | max(β, γ), convex and not affine | holds | none |
| 8.3 (a)–(c) | (c, φ)·((c′, φ′)·p); d = −c | (c + c′, φφ′)·p; β + c ≠ β − c | holds | none |

### Supplier citations of the needs lines

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | EntropyProfilesAndGaussianModels 1.1 | yes, open head | yes | Ω_I a factor, restriction splits over disjoint sets |
| 1.2 | EntropyProfilesAndGaussianModels 2.1 | yes | yes | definition of a renaming on I |
| 1.2 | EntropyProfilesAndGaussianModels 2.2 | yes | yes | (a) larger sets, (b) permutations of Ω_I |
| 1.3 | EntropyProfilesAndGaussianModels 1.1 | yes | yes | mixed and binary alphabets |
| 1.3 | EntropyProfilesAndGaussianModels 2.1 | yes | yes | |
| 1.3 | EntropyProfilesAndGaussianModels 2.2 | yes | yes | |
| 1.3 | EntropyProfilesAndGaussianModels 2.4 | yes | yes | (a) r_σ with r_σ⁻¹(ω) = ω∘σ, (b) extension fixing everything off I ∪ ι(I) |
| 2.1 | EntropyProfilesAndGaussianModels 1.1 | yes | yes | |
| 2.1 | EntropyProfilesAndGaussianModels 2.2 | yes | yes | |
| 2.1 | EntropyProfilesAndGaussianModels 2.3 | yes | yes | f′∘g = f for equal fibre counts, which is g·E_1 = E_2 |
| 2.2 | EntropyProfilesAndGaussianModels 1.1 | yes | yes | bijection Ω_(I∪J) → Ω_I × Ω_J |
| 2.3 | EntropyProfilesAndGaussianModels 1.1 | yes | yes | |
| 2.6 | EntropyProfilesAndGaussianModels 1.1 | yes | yes | uniform laws of the Ω_I |
| 3.1 | EntropyProfilesAndGaussianModels 1.2 | yes | yes | π_I, π^I, supports |
| 3.1 | EntropyProfilesAndGaussianModels 1.3 | yes | yes | (a) and (c) |
| 3.1 | EntropyProfilesAndGaussianModels 2.1 | yes | yes | transport is an action, g·ker f = ker(f∘g⁻¹) |
| 3.1 | EntropyProfilesAndGaussianModels 2.2 | yes | yes | (d) |
| 3.1 | EntropyProfilesAndGaussianModels 4.1 | yes | yes | conditions (i)–(vii) |
| 3.1 | EntropyProfilesAndGaussianModels 4.2 | yes | yes | F(Y), N_I(Y), D_ξ, sums; levels of N_I(⊤) as used |
| 3.1 | EntropyProfilesAndGaussianModels 4.5 | yes | yes | D_ξ D_ξ′ = D_(ξξ′), transport commutes |
| 3.2 | EntropyProfilesAndGaussianModels 5.2 | yes | yes | quantiles 1 and −1 |
| 3.2 | EntropyProfilesAndGaussianModels 5.4 | yes | yes | the norm |
| 3.2 | EntropyProfilesAndGaussianModels 5.5 | yes | yes | dilation, invariance, additivity on disjoint sets |
| 3.3 | EntropyProfilesAndGaussianModels 4.2 | yes | yes | |
| 3.3 | EntropyProfilesAndGaussianModels 4.5 | yes | yes | |
| 3.3 | EntropyProfilesAndGaussianModels 4.7 | yes | yes | C_ι, T_W with positive weights of square sum 1 |
| 3.4 | EntropyProfilesAndGaussianModels 4.5 | yes | yes | |
| 3.4 | EntropyProfilesAndGaussianModels 4.7 | yes | yes | |
| 3.5 | EntropyProfilesAndGaussianModels 2.4 | yes | yes | |
| 3.5 | EntropyProfilesAndGaussianModels 4.3 | yes | yes | finitely many filtrations on one set |
| 3.5 | EntropyProfilesAndGaussianModels 4.5 | yes | yes | |
| 3.5 | EntropyProfilesAndGaussianModels 4.7 | yes | yes | (a), with r = r_σ depending on ι and I only |
| 4.1 | RealisationOfMatrixRankFunctionals 1.1 | yes, open head | yes | definition and direction |
| 6.1 | DimensionModulesAndDefinableSubspacesPartII 13.1 | yes, open head | yes | (V1)–(V3), (c) |
| 6.2 | DimensionModulesAndDefinableSubspacesPartII 13.1 | yes | yes | (b) with v = 1_ρ, θ = v |
| 6.3 | DimensionModulesAndDefinableSubspacesPartII 13.1 | yes | yes | (V1), (e) |
| 6.3 | RealisationOfMatrixRankFunctionals 1.1 | yes | yes | |
| 7.2 | DimensionModulesAndDefinableSubspacesPartII 13.1 | yes | yes | (V1), (e) |
| 7.2 | RealisationOfMatrixRankFunctionals 1.1 | yes | yes | |
| 8.1 | DimensionModulesAndDefinableSubspacesPartII 10.2 | yes | yes | strict, complete in every arity |
| 8.1 | DimensionModulesAndDefinableSubspacesPartII 13.3 | yes | yes | needs T nonempty; Lab is |
| 8.1 | DimensionModulesAndDefinableSubspacesPartII 13.4 | yes | yes | (a)–(d) |
| 8.1 | DimensionModulesAndDefinableSubspaces 3.1 | yes, open head | yes | (a): A ⊔ A′ = A + A′ |
| 8.1 | DimensionModulesAndDefinableSubspaces 3.2 | yes | yes | boxes, criterion (b) |
| 8.1 | DimensionModulesAndDefinableSubspaces 4.1 | yes | yes | (c) |
| 8.3 | DimensionModulesAndDefinableSubspacesPartII 13.5 | yes | yes | hypothesis vol(v, g·a) = vol(v, a) + #κ·d(g), met by 6.2(b) and (C2) |
| 8.3 | DimensionModulesAndDefinableSubspaces 7.3 | yes | yes | exact maps and their monoid |

Cited outside the needs lines and also opened: EntropyProfilesAndGaussianModels §2.2 Checks, §3.1, §4.4, §5.1, §8.1; DimensionModulesAndDefinableSubspaces §8.2; DimensionModulesAndDefinableSubspacesPartII §13.5 Checks; ArithmeticTensorPrices §2.1 (on main; R01); the sections named under Neighbours exist under their numbers.

### Ownership, policy, checks

- Ownership against open work, by object: balanced maps, uniform and independent variables by counting, coefficient paths, row masses, Hadamard sizes and convex log volumes have no other owner on main or at the open heads; the only other roadmaps that name them are the two that cite this one. The one second owner found is R01.
- The package changes nothing outside its folder; `additions.json` is empty and no gap is declared. No `lemma`, `set_option`, `#eval` or sorry'd data; no pull-request number or process narrative in the README or the docstrings; every section has a source line; locators are by file and declaration, without line numbers.
- Pinned declarations: every Mathlib and Tau Ceti name of a route or needs line that I opened exists in the file the contract gives, with the hypotheses the routes use (`NumberField.one_le_house_of_isIntegral` needs a nonzero integral element; `Valuation.ord_mul` needs nonzero valuations; `ConvexOn.eq_of_bddAbove` is on a whole real vector space; `Cardinal.add_eq_self` needs an infinite cardinal). `Fintype.card`, `AddMonoidHom`, `Real.exp` and `Real.log` were not looked up.
- Dependency check:

```text
depcheck: 59 roadmaps, 210 edges, 0 problem(s)
```

- Needs of the sections:

```text
sections: 0 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Source independence: 16 passages compared with 1 source (8 files of LSABC26: the heads of Balanced.lean, Independent.lean, Profile/Basic.lean, Profile/Frame.lean, LogVolume/Basic.lean, ProductFormula/Defs.lean and LogVolume/Realization.lean, and the docstrings of `PartitionProfile`, `frame`, `laplace`, `ConvexLogVolume`, `GaussianLogVolume`, `LocalLogVolumeFamily`, `raise`, `convexOn_val_mapSup` and `exists_action`); one follows the source clause by clause and one sentence is within two words of it (R02), the others are independent; largest share LSABC26, 30 of 30 source lines; contents compared with LSABC26's files and stated reading order: independent (Layers 4, 6, 7 and 8 draw on one file each, but Profile/Copies.lean is split over 1.3, 2.5, 3.3, 3.4 and 3.5, Layers 1, 3 and 5 gather several files, 2.6 has no counterpart, and Layer 7 stands before Layer 8 against the source's order; the orders 4 → 6 → 8 and 5, 6 → 7 are forced by the needs of 6.1, 8.1 and 7.1).

Research link: the source's docstrings present convex log volumes and their families at the primes as the Gaussian-model step of a Lean proof of abc-type statements (Sernau, after Alpöge et al., 2026), and 5.4 is the classical product-formula inequality for algebraic integers. The README names no published result that uses the headlines; this rests on the source.

Scope: POSSIBLY OUT OF SCOPE — the published-mathematics test fails. Field: number theory and probability. The headlines 6.2(b), 8.1, 8.3 and the central notions (convex log volume, family at all primes) are carried only by LSABC26, a GitHub repository (lsernau/abc-lean, one commit, 2026, unrefereed; 14 files read). It calls itself a rewriting of the Alpöge release and is not the repository decision 1 names, so the decision is not applied. 5.4 is classical; 2.6 is the roadmap's own. No refereed source is cited.

## Not verifiable

- Elaboration of `Suggested.lean`: no Lean was run in this pass. The elaborated signatures supplied with the brief were compared with the file's text; the repair report of round 4 records a clean elaboration with nine `sorry` warnings.
- LSABC26 beyond the 14 cached files the README cites from: the two files cited "for names only" (Foundations/Place/Basic.lean, ValuedLattice/RealFiltration/Basic.lean) were not opened; the claim that no other declaration name coincides with the source's was not rechecked.
- The suppliers' own proofs (the completion of DimensionModulesAndDefinableSubspacesPartII §10.2, the realisation of its §§13.4–13.5, the norm of EntropyProfilesAndGaussianModels §5.4): taken as stated at their open heads; three of the four suppliers are not on main, so their section numbers can still move.
- Whether the Alpöge release carries convex log volumes under other names: only a name search of its cached files was made.

## Source issues

- none

## For the human reviewers

- Scope: the headlines 6.2(b), 8.1, 8.3 and the notions of Layers 6–8 rest on LSABC26 alone, an unrefereed GitHub repository that describes itself as a rewriting of the Alpöge release; decision 1 names the release's repository, not this one.
- Scope, authorship: the source's owners (L. Sernau; Alpöge et al.) do not match the pull request's author; the comparison 2.6, the fibre criterion 1.1(c), splittings of a general alphabet and 6.1(b) are the roadmap's own statements, with routes from Mathlib.
- Licence: several definitions of `Suggested.lean` have the source's bodies under other names (`IsEquifibred`/`IsBalanced` in Lib/Probability/Balanced.lean, `Alphabet.IsCountingUniform`/`Uniform`, `Alphabet.coeffVariance`/`siteVariance`, the fields of `ConvexLogVolumeFunction`/`ConvexLogVolume`, `vol_addShift`/`raise`); the manifest records Apache-2.0 with a NOTICE.
- Licence: seven Checks (1.1 first, 3.1 negative coefficient, 3.3 coin rotated, 4.2 both, 6.1 J₀ and Δ_ℓ, 7.1) restate examples of the source's docstrings, each attributed in its source line; one of them in the source's wording (R02).
- Licence: `sources.toml` classes the raw GitHub URL of LSABC26 as an author's page; the repository owner is one of the named authors.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "14c946fc12b4c6c7a305cfd1aa5a97bb6f9aae69", "job": "RT-LogVolumesOfLabelledMatricesAndTheirModels~1b", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x26"} -->
