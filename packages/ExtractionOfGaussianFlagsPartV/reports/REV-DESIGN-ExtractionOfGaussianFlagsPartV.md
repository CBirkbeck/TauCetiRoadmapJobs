<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/47351#issuecomment-8108872866 -->
Review (claude) of 684b1e7

Verdict: needs_changes

**Source independence:** 14 passages compared with 3 sources (8 manuscript passages at the locators above, 6 groups of library docstrings), none shared beyond forced terms of at most 6 words; largest share OAI26lib, 24 of 33 locators; contents compared with OAI26lib's folders: Layers 1–4 correspond to Lookup, Dither, Lab and Taylor, each one mathematical subject as the filed text sets them, with 3.22 → 2.9 and 3.23 → 1.4 forcing Layers 1 and 2 before 3 (see the human reviewers' section).

**Research link:** the four layers are the tools of the second half of the collection's formal proof of the extraction theorem for Gaussian flags (OAI26TSF Theorem 13.5; OpenAI, 2026), which its results on zeros of elliptic L-functions, ranks and Tate–Shafarevich groups use; rests on the README Summary and OAI26lib.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published and personal mathematics for the OpenAI collection, whose library carries 1.3, 2.7(b), 3.12 and 4.24 (files read). Field: combinatorics, lattice theory, probability. No cited author matches the pull request's author. Fit: serves ExtractionOfGaussianFlagsPartVI.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) In 3.18(a), Horn(X, Y, Z) is carried to Horn(X̂, Ŷ, Ẑ) only when Y is the first ray of a twin; for a mere wire Y → Ŷ the statement fails.

   The last sentence of 3.18(a) (line 446) reads "Twins carry OppBits and SplitBits, and carry Horn(X, Y, Z) to Horn(X̂, Ŷ, Ẑ) for wires Y → Ŷ and Z → Ẑ". An implementer who proves it in that form is stuck, and a consumer who applies it to a wired Y gets a false conclusion. The filed text (§18(a), board issue 42167) has "twins carry OppBits, SplitBits and Horn(X, Y, Z) to Horn(U, V, W) (wire Z → W)": X and Y both come from twins and only Z is a wire. The library agrees: `Twin.horn` in LB/Cable.lean takes two twins `P.Twin F X X′ U U′`, `P.Twin F Y Y′ V V′` and one wire `P.Wire Z W`. The route needs it: Go_p(a, a′, b, b′, c) at the literal cuts asks for a linked complement of cut(Y, j), which is a cut of the partner Y′.

   The instance. Take E = D the one-sample ensemble on a plane with three lines ℓ₁, ℓ₂, ℓ₃, p = q with 1/2 not p-tiny, and link = {(⊤, ⊤), (⊥, ⊥), (ℓ₁, ℓ₁), (ℓ₁, ℓ₂)} with budget 1. I checked all 1024 five-tuples of links: Go_p implies Go_q in each (the only linked complement pairs are (⊤, ⊥) and (⊥, ⊤)), and the length bound holds, so this is a cable. (0, 0) → (0, 0) is a twin; Y = bit(ℓ₁) → Ŷ = bit(ℓ₁) and Z = bit(ℓ₁) → Ẑ = bit(ℓ₂) are wires. Horn(0, Y, Z) holds, and Horn(0, Ŷ, Ẑ) fails at i = 0, j = 1: ⊤ ⊓ ℓ₁ = ℓ₁ ≰ ℓ₂.

   Smallest change: "Twins (X, X′) → (X̂, X̂′) and (Y, Y′) → (Ŷ, Ŷ′) carry OppBits and SplitBits, and with a wire Z → Ẑ carry Horn(X, Y, Z) to Horn(X̂, Ŷ, Ẑ)." On the instance the repaired hypothesis fails as it should: a partner Y′ of bit(ℓ₁) needs a cut whose wall is a complement of ℓ₁, and no such cut is linked. This is also the one departure from the filed text.

2. **F02** (P2) The Comparison of 4.24 says that the second derivative 2w(s, x) of the squared hinge "is not differentiable at the scale of s"; for s > 0 it is smooth.

   In the last sentence of the Comparison of 4.24 (line 594). A reader takes from it that x ↦ E max(x + sZ, 0)² has no third derivative, which is false: its second derivative is 2w(s, x) = 2Φ(x/s), with derivative 2ϕ(x/s)/s (0.798 at x = 0, s = 1; 7.979 at s = 0.1). What separates this test from the manuscript's tests with three bounded derivatives is that the third derivative is of size 1/s, not bounded uniformly in s, and that is what the remainder min(1, 2|y|/s)·y² of (a) records. Smallest change: "whose third derivative 2ϕ(x/s)/s is of size 1/s, with no bound uniform in s; hence the remainder min(1, 2|y|/s)·y²". No statement of 4.24 changes.

**Summary.** The design needs two one-sentence changes before it is accepted. Clause 3.18(a) lets Horn implications pass along a cable when Y is only wired, where the filed text and the collection's library require Y to be a twin, and the statement as written fails on an explicit cable; and a sentence of the Comparison of 4.24 says that a smooth function is not differentiable. Everything else I checked holds: the fifteen sampled sections agree with the library's declarations and with my own computations, every supplier citation resolves, and both gates are clean. There are five small corrections and one format note, none blocking.

## C01 — Four names on the Locator lines are not the library's.

The Conventions say the locator names are the library's declaration names, so a reader who searches for them finds nothing. In 3.13 "Calibrated" is `Cal` (LB/Bay.lean); in 3.14 "InBox" is `ZBox` (LB/Integer.lean); in 3.21 "slice" is the structure `Slice` with its `tray` (LB/Slice.lean); in 3.22 "throw" is `throwCut` (LB/Projector.lean). The other 198 names I matched are declared in the files named.

## C02 — The Summary's short menu says the read set is what g descends to.

"on every read set of at least m(m + 1) + |I| positions to which g descends" (line 7): in 1.3, g descends to s ⊆ I, the positions i with e(i) in the read set r, and the letters descend to σ(r). The sentence would read correctly as "on every read set r of at least m(m + 1) + |I| positions such that g descends to the set of i with e(i) ∈ r".

## C03 — No line of needs in Layers 2 and 3 names the sections that define "testable", "legal" and "internally finite".

2.5, 2.7, 2.9, 3.10 and 3.23 carry these as hypotheses (a legal r; Ω internally finite, testable and nonempty; testable types of hands, keys and matrices). They are HyperfiniteLengthCategories §§3.6, 3.8 and 4.9–4.11, which the Conventions and the supplier contracts cite, and only 1.4 has that roadmap on its line of needs. The schedule read from the lines of needs therefore does not place 2.5–3.23 after those sections. Adding the sections used to the lines of 2.5, 2.7, 2.9, 3.10 and 3.23 settles it.

## C04 — The standing sentence of 3.22 makes only the type of hands testable, while (c) needs the four types of 2.9.

"A packed tray with B⁻¹ ≺_p share has a projector" rests on 2.9(c), whose hypotheses are that 0/1 matrices, keys, hands and hands of draws are testable; the library's `Tray.Packed.project` (LB/Project.lean) carries all four as class arguments. The Conventions bullet on testability covers this in general; naming the four types in 3.22, or in (c), makes the clause self-contained.

## C05 — The Downstream consumers say that ExtractionOfGaussianFlagsPartVI "names RandomMatrices §2.7"; at its head it names no id.

Its 4.12 says that the form for martingale differences "is a section that ExtractionOfGaussianFlagsPartV plans as an addition to RandomMatrices, beside its §2.5". Write "names the planned section of RandomMatrices as a comparison".

## N01 — The sections of the five HyperfiniteLengthCategories roadmaps are cited on the lines of needs without a section sign.

The Conventions say so and why. These five are accepted designs on the board with no content pull request, and the section check gives no line for them in either form. When they have one, the sign belongs back (`HyperfiniteLengthCategoriesPartII §4.12`): this roadmap has sections numbered 1.1–1.4, 2.5–2.9 and 3.10–3.14, which the cited ids repeat.

## Verified sound

**Gates.** Dependency check:

    candidate: ExtractionOfGaussianFlagsPartV is not in the merge order yet; checked as if placed after ExtractionOfGaussianFlagsPartIV (the intake inserts it when its design is accepted)
    depcheck: 167 roadmaps, 957 edges, 0 problem(s)

Section check: citations read at the heads of ControlledPermutationNetworks (pull request 8661 at 43db53a), ContinuousRankLatticesAndFiltrationsPartIII (pull request 7443 at 941929c), ExtractionOfGaussianFlagsPartIV (pull request 9337 at 82f4fb3) and ExtractionOfGaussianFlags (pull request 9330 at 33b19a5); 0 findings (no CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED line). No UPWARD or CYCLE line.

**Sources.** 42 files of OAI26lib were read in the cache at commit 25d68c0 (the 41 on the Locator lines: Lookup 10, Dither 6, Lab 24, Taylor; and Leaf/Normal for the supplier's owe and tail); none holds `sorry`, `axiom` or `native_decide`. 202 locator names were matched by script against the declarations of the file named; 4 differ (C01). Manuscript locators read at the page: OAI26TSF Theorem 13.5 (p. 350, line 17455), §13.2.2 and Definition 13.10 (p. 354, lines 17673 and 17676), §13.2.6 (p. 365, line 18224), Definition 13.14 (p. 367, line 18321), §13.2.7 (p. 371, line 18490), §13.2.9 (p. 379, line 18910); OAI26BSD Definition 4.46 and Lemma 4.47 (p. 173, lines 8563 and 8568). Each comparison says what the passage holds (two matchings coloured alternately; Vandermonde matrix and truncated binomial; additivity by polarization; a test with three bounded derivatives; contiguous blocks, dirty bits, 2L⌈log₂(4L)⌉ auxiliary bits).

**Adversarial table** (sampled sections, headlines, and what the findings touch).

| Statement | Instances | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.2(b) length hlength(m, n) | library `lookup`, `length`; m = 0; n = 3, m = 2; n = 0 | `length m n` = 4n(m+1)(2m+1); m = 0 gives 4n; 5·3·5 = 75 and 150 ≤ 180; n = 0 the empty word | holds; equals the library statement | none |
| 1.3 short menu (headline) | route case by case; σ♯ on {1,2,3}; CNOT with s = {1}; \|I\| = 0 | u = e(i): value g_s(x∘e)(i) = g(x∘e)(i); u ∉ e(I): σ(u) off ι(D ⊔ I), in ι(D), or ι(j), j ∉ s, all fixed; σ♯e₁ = e₂; CNOT sends 00, 01 to 00, 11; `move σ x (σ u) = x u` in the library | holds; equals `small_menu` | none |
| 2.5(a), (b) profile lemma | the route, line by line; r = iΔ at b = 1…4; r ≡ 0 | sum of two steps gives Δ − 2η ≤ r(I+1, J+2) − r(I, J) + w(j+1) − w(j) with w = (3/2)v(j) + v(j+1); columns ≤ 2b² + b − 1 < 2m; bounds (b² − 3b)Δ = −2Δ, −2Δ, 0, 4Δ against 2Δ, 6Δ, 12Δ, 20Δ; r ≡ 0 breaks the step (Δ/2 ≤ 0) | holds | none |
| 2.6(a)–(c) | dim V = 1, m = 2, X the second row; (b) by the modular law; one flipped entry | prof = 0, 0, 1, slab = ⊥, V; reversed fill gives prof(X, 0) = 1; col(A, j) − col(A⟨i, j⟩, j) = ±single_i | holds; equals `jump`, `final_rank`, `cross`, `corner` | none |
| 2.7(b)–(d) expected rank (headline) | the averaging of 2.6(c); cost algebra; two axes of 𝔽₂², b = 4 (my Monte Carlo, 600 samples) | step: avg of the corner gives Δ/2 − 2ε + (r(i+1, j) − r(i, j))/2 on the left; cost: 2M(dim V/2 + ε) + M dim V − 2(M(dim V − 4ε) − 4B dim V) = 8B dim V + 10Mε; mean dimension 36.93 between 8 and 37.49; deficits 2.51 (b = 4), 9.30 (b = 16) against √(m/π) = 2.52, 9.30 | holds; equals `Stable.rank`, `Stable.cost_bound` | none |
| 3.11(b), (f) | three lines in a plane; constants; the chain algebra | pair 0 + 0 < 1/2; (tr)² = 1/4 < 1/2 = energy for bit(ℓ₁); c(n) − c(0) = d/(1 + d), (c(i+1) − c(i))² ≤ d2·d/(1 + d)² ≤ d2/4 | holds; equals `quad_cs`, `Ray.chain` | none |
| 3.12(a)–(c) the wall (headline) | two lines; ℓ₃ against (ℓ₁, ℓ₂); a cut with dim =ₐ 1 | dim ℓ₁ = dim ℓ₂ = 1/2 with leak 1/2; (ℓ₃ ⊔ ℓ₂) ⊓ ℓ₁ = ℓ₁ ≠ ⊥ = ℓ₃ ⊓ ℓ₁; rel(⊤, a) = 1 − dim a | holds; (a) is ExtractionOfGaussianFlagsPartIV §0.21 (ii), (iii) with N the p-tiny elements; equals `wall_eq_iff` with its hypothesis | none |
| 3.13 | empty system; const_c and const_(−c) | pair(Z, const_c) + pair(Z, const_(−c)) = res(c)·tr Z − res(c)·tr Z = 0; energies (res c)² | holds; equals `Opp`, `Bay`, `Cal`, `Beam` and their laws | C01 |
| 3.14 | f = id, 2x; x³ with r = 1 | rest = 0; b = 3, g(0), g(1/2), g(1) = 0, 1, 1; (d+1)³ − d³ > d | holds; equals `Gentle.pair`, `Tame.gentle` | C01 |
| 3.16 | constants 1, 2, 3; zero wave | Horn(1, 2, 3) holds, Horn(1, 2, 2) fails at (1, 2); high(0, i) = ⊤ iff i ≤ 0 | holds; equals `horn`, `Horn.high`, `Wave.add_iff` | none |
| 3.17 | Ω = {1, 2, 3}, g = (1 2), h = (2 3) | pull(X, gh)(1) = X(2) = pull(pull(X, g), h)(1); other order X(3) | holds; equals `pull_mul` | none |
| 3.18(a) Horn along a cable | the cable with links (⊤, ⊤), (⊥, ⊥), (ℓ₁, ℓ₁), (ℓ₁, ℓ₂); 1024 tuples | Go carried in all 1024; Horn(0, bit ℓ₁, bit ℓ₁) true, Horn(0, bit ℓ₁, bit ℓ₂) false (ℓ₁ ≰ ℓ₂) | fails as written | R01 |
| 3.18, rest | identity cable; library `Cable`, `Wire`, `Twin`, `bay` | budget 1; fields agree clause by clause | holds | none |
| 3.20(a)–(d) | three lines; f = id; `green_iff`, `go_iff`, `Ladder`, `of_transfer` | bad = 0 at c = ⊤, 1 at c = ⊥ (the values of ExtractionOfGaussianFlags §2.7); max(x, 0)² + max(−x, 0)² = x² | holds | none |
| 3.22(c) | δ for the pad; Half at complements and at (⊤, ⊤) | δ = 4(8B + 10Mε/2)·dim V = (32B + 20Mε)·dim V; B/M = 1/5 at b = 4; Half(⊤, ⊤, ε) needs 2 ≤ 1 + ε | holds | C04 |
| 3.23 | s = ∅; `Keyed`, `Ray.word`, `Keyed.block`, `Keyed.echo_key` | echo fixes the columns of r; hypotheses agree clause by clause | holds | none |
| 4.24(a) (headline) | the four sign cases; 75 points by the closed form; s = 1, x = 10, y = 0.1 | pointwise remainder 0, 0, −(a + y)², (a + y)²; worst left/right 0.661; 9.1e−15 with the weight, 0.0100 > 0.002 with P(Z ≤ −10) | holds; equals `taylor` | none |
| 4.24(b), (c) (headline) | 60 points; x = 0; the constant | worst left/right 0.0165; (u² − s²)/2 − t²/2 = 0; c₃ = 4√(2/π) = 3.19154; φ₁(0.3) = 0.78794 | holds; equals `heat`, `taylorC` | none |
| 4.24 Comparison | third derivative of φ_s | 2ϕ(x/s)/s = 0.798 (s = 1), 7.979 (s = 0.1) at x = 0 | the sentence is false | R02 |
| RandomMatrices §2.7 (planned) | Taylor remainder; telescoping; n = 1 Gaussian | \|∫₀¹(1 − t)(h″(x + ty) − h″(x))y² dt\| ≤ min(αy², κ\|y\|³/6); τ_(j−1)² = τ_j² + σ_j²; left side 0 | holds | none |

**Library declarations opened at the pins.** Tau Ceti: `TauCeti.Probability.integral_abs_pow_three_gaussianReal` (Probability/Distributions/Gaussian/Moments.lean, value 2v√(2v/π)); `TauCeti.RankDegree.Semistable` and `RankDegree` (Order/HarderNarasimhan/Basic.lean: rank in ℕ, strictly monotone and modular, degree supermodular, as the Comparison of 2.7 says); `TauCeti.Probability.abs_integral_pi_sub_integral_pi_le` (Probability/Moments/Lindeberg.lean: product measures, matching moments, a bound on the derivative of order r + 1). The pinned Tau Ceti has martingale central limit theorems (Probability/CentralLimitTheorem) and no finite replacement bound for martingale differences.

**Supplier citations resolved** (each cited section opened at the head named above, on main, or in the accepted board design). ControlledPermutationNetworks §§1.1, 1.3, 1.4, 2.3, 5.1, 5.3, 5.7, 5.8, 6.1, 6.2, 7.1–7.4: each states what 1.1–1.3 take (5.7 the padding by trivial factors, 6.1 "a word of length L is one of every length L′ ≥ L", 6.2 length r(2m + 1), 7.3 the lengths 75 and 150 of the Check). ExtractionOfGaussianFlags §1.2 (owe, tail, the values of 1.2(d)) and §2.7(d), (g)(i). ExtractionOfGaussianFlagsPartIV §0.21, clauses (ii) and (iii). ContinuousRankLatticesAndFiltrationsPartIII §§2.1, 2.2(e), 3.1, 3.2 and HyperfiniteLengthCategoriesPartIII 0.21, which reads them in an ordered group. HyperfiniteLengthCategories 2.5, 3.6–3.8, 4.9–4.11; HyperfiniteLengthCategoriesPartII 1.1, 1.2, 2.6, 2.7, 3.8(e), 4.11–4.13, 5.14(f); HyperfiniteLengthCategoriesPartIII 2.4, 2.7, 2.8, 3.9, 3.12, 3.14, 4.15–4.17(e); HyperfiniteLengthCategoriesPartIV 1.2–1.4, 2.7, 3.9–3.11; HyperfiniteLengthCategoriesPartVI 2.5(c), 2.6(b)–(c), 2.7(c), 3.10, 4.12(a)–(b), (d), 4.13(a), (e), 4.14(a): all exist with the content used. StandardDistributions §1.10 (absolute moments). RandomMatrices Layer 2 ends at §2.6, §2.7 is free, §§0.1, 2.5 and 10.1 are as described; MartingaleCentralLimitTheorem §1.1 defines martingale difference arrays as the addition uses them, and neither of those two roadmaps cites the other. ExtractionOfGaussianFlagsPartVI cites this roadmap at 1.4, 2.5, 2.9, 3.10–3.14, 3.16–3.23 and 4.24, all present.

**The planned addition.** `martingale-difference-replacement`: RandomMatrices is on main and has the layer named; the statement is at the generality of that layer's replacement section (one finite row, any filtration, constant conditional variances); no roadmap on main or open, and neither pinned library, states it (RandomMatrices §2.5 and RandomPerceptrons §7.3 are for independent coordinates); the README lists it under its supplier as a section the package adds. No finding.

**Duplication audit.** Nothing of Layers 1–4 is restated from Mathlib, Tau Ceti or another roadmap: 1.2(a) is cited, the wall is the case of ExtractionOfGaussianFlagsPartIV §0.21, the Gaussian moments are cited. The overlap facts list no dropped id, no open revision and no second copy.

Overlap check: read ExtractionOfGaussianFlagsPartVI, SamplingFromExpandingNetsPartII, ExtractionOfGaussianFlagsPartIV, ExtractionOfGaussianFlagsPartIII, ExtractionOfGaussianFlags; the quotient of a lattice by a valuation modulo a convex subgroup is owned by ExtractionOfGaussianFlagsPartIV §0.21 and cited here; nothing else shared.

**Headline theorems.** The short menu (1.3), the rank of a random 0/1 map (2.7(b), (d)), the wall (3.12(a)), the Gaussian expansions (4.24). The design has no Lean file; its Conventions plan one stating 1.3, 2.5(b), 2.7(d) and 4.24, and naming the statements at a scale as not statable. This lane does not elaborate.

Downstream use: keyed invariance 3.23(b), 9 clauses: U, R internally finite → HyperfiniteLengthCategories §3.6; tapes testable → §3.8 there; room → 3.17; keyed, menus, align, sew, pure, himage → 3.23 and HyperfiniteLengthCategoriesPartVI §4.13(e); Scripts → 1.4; hlength p-moderate → 1.2 and HyperfiniteLengthCategoriesPartII §1.1; implant, echo → 1.4; ≈ → 3.10; chain → 3.11(f).

Downstream use: a packed tray has a projector, 3.22(c), 7 clauses: tray, share → 3.21; room → 3.17; tilt, B → 2.5; Half, packed → 3.22(c); codec → 2.9; δ ≺_p M·mass → 3.22(a); testable matrices, keys, hands, hands of draws → Conventions and 2.9 (C04).

Downstream use: the one-step expansions 4.24(a), (c), 5 clauses: Z → Mathlib `ProbabilityTheory.gaussianReal`; owe, tail → ExtractionOfGaussianFlags §1.2; w → 4.24; s > 0 → statement; c₃ → StandardDistributions §1.10.

Source independence: 14 passages compared with 3 sources (8 manuscript passages at the locators above, 6 groups of library docstrings), none shared beyond forced terms of at most 6 words; largest share OAI26lib, 24 of 33 locators; contents compared with OAI26lib's folders: Layers 1–4 correspond to Lookup, Dither, Lab and Taylor, each one mathematical subject as the filed text sets them, with 3.22 → 2.9 and 3.23 → 1.4 forcing Layers 1 and 2 before 3 (see the human reviewers' section).

Research link: the four layers are the tools of the second half of the collection's formal proof of the extraction theorem for Gaussian flags (OAI26TSF Theorem 13.5; OpenAI, 2026), which its results on zeros of elliptic L-functions, ranks and Tate–Shafarevich groups use; rests on the README Summary and OAI26lib.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published and personal mathematics for the OpenAI collection, whose library carries 1.3, 2.7(b), 3.12 and 4.24 (files read). Field: combinatorics, lattice theory, probability. No cited author matches the pull request's author. Fit: serves ExtractionOfGaussianFlagsPartVI.

Filed text: 25 sections compared; departures: R01.

## Not verifiable

- Elaboration: not available in this lane, and a design has no Lean file.
- The library's proofs were read as text, not built; "closed term" rests on the absence of `sorry`, `axiom` and `native_decide` in the files read.
- 2.8(d) and 2.9(c) were compared with the library's statements and their routes read; I recomputed only the Checks.

Automatic checks set aside as false positives: the five "found nowhere" citations of HyperfiniteLengthCategories and its Parts II, III, IV and VI are accepted designs on the board, earlier in the merge order.

## Source issues

- none

## For the human reviewers

- The README's four layers correspond one to one to the library's folders Lookup, Dither, Lab and the file Taylor; the filed text (board issue 42167) fixes these layers and ExtractionOfGaussianFlagsPartVI cites their ids. Whether a formal library's folder layout counts as a source's arrangement is yours to decide.
- 2.5(b) and 2.7(d), over an ordered field and a division ring, are the design's own general forms; the collection's library proves the forms at a scale. No refereed source states either.
- All three sources are machine-written and unrefereed (openai/math at commit 25d68c0, Apache-2.0, copyright line of the licence not filled in).
- The HyperfiniteLengthCategories family is cited from accepted board designs that have no content pull request yet; this roadmap cannot be ported before they are.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "684b1e7815c26cee9269080366feebb45d233df1", "job": "REV-DESIGN-ExtractionOfGaussianFlagsPartV", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
