# PORT-ExtractionOfGaussianFlagsPartV

Branch `roadmap/extraction-of-gaussian-flags-part-v`, head commit `cc39791d4` ("ExtractionOfGaussianFlagsPartV: roadmap (README, Suggested.lean, metadata)"). It sits on `b3bb43f1e`, the worker's commit that applies the supplier addition RandomMatrices §2.7. The port commit changes only `TauCetiRoadmap/ExtractionOfGaussianFlagsPartV/{README.md,Suggested.lean,metadata.toml}`.

## Build

`lake build TauCetiRoadmap.ExtractionOfGaussianFlagsPartV.Suggested`:

    Build completed successfully (6488 jobs).

Warnings: 6, all `declaration uses `sorry`` in `TauCetiRoadmap/ExtractionOfGaussianFlagsPartV/Suggested.lean`, at lines 80, 125, 137, 165, 172 and 178 (the six theorems). There are no other warnings and no errors. `Suggested.lean` is byte-identical to the package's file. The README edits came after the build and do not touch Lean, so the build result stands.

## Gate

    gate ExtractionOfGaussianFlagsPartV: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK

This was run after the commit. The run before the commit failed only on `dirty=1` (the uncommitted folder).

Dependency check (`gate --depcheck … --movable`), on the final README:

    depcheck: 173 roadmaps, 1009 edges, 0 problem(s)

It shows no UPWARD, CYCLE or `moved:` line.

Section check (`gate --sections … --base origin/main`), on the final README:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ControlledPermutationNetworks (#8661 at 43db53a); ContinuousRankLatticesAndFiltrationsPartIII (#7443 at 941929c); ExtractionOfGaussianFlagsPartIV (#9337 at 82f4fb3); ExtractionOfGaussianFlags (#9330 at 33b19a5)
    sections: 0 finding(s) against 2aad708ff872 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

## Draft pull request body

This roadmap serves three arithmetic results that the source collection's formal proofs reach from named inputs: every zero of the completed L-function of an elliptic curve over ℚ lies on the central line Re s = 1 (ZerosOfEllipticLFunctions), the rank of such a curve equals the order of vanishing of its L-function at s = 1 (RankAndOrderOfVanishing), and Tate–Shafarevich groups of abelian varieties over number fields are finite (TateShafarevichFiniteness). Those proofs reach them through the extraction theorem for Gaussian flags, which ExtractionOfGaussianFlags states and ExtractionOfGaussianFlagsPartVI proves. This part supplies the tools of that proof, in four layers.

1. Tables of permutations of bit strings, written as short words in one fixed set of gates: the factorisations and tables of ControlledPermutationNetworks, padded to uniform lengths, relabelled inside a larger set of bits, and transferred to internal sets.
2. The expected rank and cost of a random 0/1 matrix of maps applied to a product of members of a semistable family of subobjects, and the codecs built on it. The bound is proved through a two-index profile lemma and a corner inequality.
3. A calculus of rays: families of flags over an ensemble of objects of a length category at a scale. It covers nearness, the bounded modular lattice of cuts modulo p-tiny leakage, calibrated systems, waves and literal bits, and the transport of rays by cables, glasses, trays and projectors.
4. The second-order expansion and the heat step of the Gaussian squared hinge x ↦ E max(sZ + x, 0)².

`Suggested.lean` states the headlines that live over finite sets, division rings and ℝ: the short menu, the expected rank and cost of a random 0/1 map over a division ring, and the three Gaussian statements. It names the forms at a scale as not statable at the pins. The replacement inequality for martingale differences against Gaussians is added to RandomMatrices as its §2.7, at the end of its Layer 2.

## Roadmaps this one depends on that are still pull requests

On the lines of needs:

- ControlledPermutationNetworks: §§1.1, 1.3, 1.4, 2.3, 5.1, 5.3, 5.7, 5.8, 6.1, 6.2, 7.2, 7.3, 7.4.
- ExtractionOfGaussianFlags: §1.2 and §2.7, clauses (d) and (g).
- ExtractionOfGaussianFlagsPartIV: §0.21.
- ContinuousRankLatticesAndFiltrationsPartIII: §§2.1, 2.2, 3.1, 3.2.

HyperfiniteLengthCategories and its Parts II, III, IV and VI are on the lines of needs as well, and stand before this roadmap in the merge order. They are neither on main nor open pull requests: each is an accepted design on the board. See "Anything unresolved".

Named but not dependencies:

- ContinuousRankLatticesAndFiltrationsPartII §4.5, compared at 3.13.
- ExtractionOfGaussianFlagsPartIV §4.12(a), compared at 3.12.
- ExtractionOfGaussianFlagsPartVI, the consumer.
- ExtractionOfGaussianFlagsPartII, ExtractionOfGaussianFlagsPartIII and SamplingFromExpandingNetsPartII, in the homonym notes of the Conventions.
- ZerosOfEllipticLFunctions and RankAndOrderOfVanishing, named in the Summary as end goals.

TateShafarevichFiniteness, StandardDistributions, RandomMatrices and MartingaleCentralLimitTheorem are on main.

## What moved from the Lean to the README

Nothing. The package's `Suggested.lean` already meets the Lean form:

- It has the four headlines, each stated where the pins allow: 1.3 as `short_menu`, 2.7(d) as `expected_rank_zeroOneMap` and `expected_cost_zeroOneMap`, and 4.24 as `hingeSq_expansion`, `hingeSq_heat` and `hingeSq_heat_step`.
- Its definitions are real ones: `hlength`, `DescendsTo`, `zeroOneMap`, `SemistableAt`, `cost`, `owe`, `hingeSq` and `gaussWeight`.
- There is no sorry'd data, no padding and no `set_option`.
- It has five Mathlib imports and no Tau Ceti import, since no Tau Ceti declaration is used. All five exist at the pinned Mathlib (`9a422c5`).
- The docstring names 2.7(b) at a scale and the wall 3.12(a) as not statable, together with 1.4 and the statements of Layers 2 and 3 at a scale. It names the missing carriers: the hyperfinite universe, scales and their residue fields, length categories at a scale, and flags. 3.12(c) and the first sentence of 3.20(c) are plain lattice theory and statable, but they are not headlines.

I did not re-run the `#check @name` comparison, because no declaration changed. Instead I compared each of the 14 elaborated types in the worker's `scratch/signatures.md` with its README statement:

- `expected_rank_zeroOneMap` and `expected_cost_zeroOneMap` carry `[FiniteDimensional k V]`, `[Fintype Ω]`, `[Nonempty Ω]`, `hT`, `1 ≤ b` and `m = b + b ^ 2`, as 2.7(d) says.
- `hingeSq_expansion` and `hingeSq_heat_step` carry `0 < s`. `hingeSq_heat` carries only `t ^ 2 + s ^ 2 = u ^ 2`, as 4.24(b) says.
- `short_menu` carries `hℱ` and `hU`.

No binder is lost, and nothing changed.

## What changed in the port

The README is the package's, already in the upstream order:

1. Summary.
2. How to read the build.
3. Conventions.
4. Layers 1–4, each ending with Examples and Dependencies.
5. Downstream consumers.
6. Scope and ownership.
7. Exact supplier contracts.
8. References.

The edits:

1. **2.7, Check "Degenerate families".** This applies the review's non-blocking correction C01 (REV-PKG), the one non-blocking remark the later rounds had not applied. The Check said the bound of (b) for T ≡ ⊤ is negative, which fails at dim V = 0.
   - Old: "semistable only at ε ≥ dim V/2, where the bound of (b) is M(dim V − 2·dim V) − 4B·dim V < 0".
   - New: "semistable exactly at ε ≥ dim V/2, where the bound of (b) is at most M(dim V − 2·dim V) − 4B·dim V = −(M + 4B)·dim V, negative when dim V > 0 (−72 at dim V = 2 and b = 4) and 0 at dim V = 0".
2. **Summary, rank headline.** It used U and f, which the Summary never defines.
   - Old: "the dimension lost on the product plus the codimension of the image, (dim U − dim f(U)) + (m·dim V − dim f(U)),".
   - New: "the dimension that the map loses on the product plus the codimension of the image in V^m,".
   - No claim changed.
3. **Summary, second paragraph.** The brief asks for no inventory of carriers in the overview, so the list "with nearness, calibrated systems, the lattice of cuts modulo p-tiny leakage, waves, cables, glasses, trays, projectors and keyed families" became "measured at a precision p by means normalised by the mass of the ensemble, with the transport of rays between ensembles". Every item stays in Layer 3, and the wall stays a headline.
4. **3.12 Comparison.**
   - "states this quotient for real values" became "for real values and the subgroup 0". A reviewer would flag the old wording, since the wall is taken modulo the p-tiny elements, not modulo 0. ExtractionOfGaussianFlagsPartIV §0.21 itself says its case Λ = ℝ, N = 0 is ContinuousRankLatticesAndFiltrationsPartIII §3.3.
   - New sentence, from the duplication sweep: "ExtractionOfGaussianFlagsPartIV §4.12(a) is another case of that section: the cut arrays of one fixed object over a testable index type, with mean leakage small against a normaliser m; (a) here is the case of an ensemble, whose objects vary with the sample, with leakage normalised by the mass of the ensemble."
5. **ExtractionOfGaussianFlagsPartIV §4.12(a), recorded as compared.** It is added to the "Compared only" sentence of Scope and ownership, with one clause on how it differs, to the contract `### From TauCetiRoadmap.ExtractionOfGaussianFlagsPartIV` ("Its §4.12(a) is compared at 3.12."), and to the list `### Compared only`.

`metadata.toml` is unchanged: `topic = "math.CO"`, `core = true`. The roadmap builds combinatorics (permutation networks), the rank of random 0/1 maps, lattice theory and Gaussian analysis, all core areas. The format follows `TauCetiRoadmap/RandomMatrices/metadata.toml`.

## Supplier replacements and duplication removals

Nothing is removed and nothing is replaced. The sweep was by object, against main, the open roadmap pull requests (with `roadmaps grep` and the heads listed in `scratch/open-pull-requests.md`), the five HyperfiniteLengthCategories designs on the board, and the pinned libraries.

- **Library.** I opened every lead in `scratch/library-matches.md` at the pins. None states a target here. `Matrix.mulVecLin` is the map of a matrix over the scalars, not a 0/1 matrix acting blockwise on V^n, so it is no match for `zeroOneMap`. Nothing in Mathlib or Tau Ceti states the expected rank of a random 0/1 map, the squared-hinge expansions, or `DescendsTo`/`short_menu`. `TauCeti.RankDegree.Semistable` and `TauCeti.Probability.abs_integral_pi_sub_integral_pi_le` stay as comparisons, as the package has them.
- **Roadmaps, the objects.** I searched for: random 0/1 or Bernoulli matrices and their rank; "expected rank"; semistable at ε; the squared hinge and E max(sZ + x, 0)²; the weight P(Z ≥ −x/s); heat identity or step; the profile lemma; calibrated systems; walls modulo leakage; short gate menus; Beneš networks; the sorting inequality; trays, projectors, codecs, cables, glasses, waves and keyed families in the family's roadmaps. The results:
  - The hits on main are unrelated objects: the expected-rank formula of VirtualFundamentalClass, a theta heat identity in AnalyticNumberTheoryPartII, and the squared hinge loss of StatisticalLearningTheory.
  - ExtractionOfGaussianFlags §3.13 ("Perturbation of squared hinges") bounds hinge statistics of perturbed points, which is a different statement from 4.24.
  - ExtractionOfGaussianFlagsPartVI cites these sections and does not restate them.
  - SamplingFromExpandingNetsPartII's wall(x, t) is a level set.
- **ExtractionOfGaussianFlagsPartIV §4.12(a).** This was the one close object. Shoal(V, I, m), the cut arrays of one object V modulo mean leakage pebble-small against m, is a bounded modular lattice. Like 3.12(a), it is a case of PartIV §0.21. Neither statement contains the other:
  - 3.12(a) lets the object vary with the sample, normalises by the mass of the ensemble, uses an arbitrary precision p, and adds the dimension criteria and the subadditivity of rd.
  - §4.12(a) allows any normaliser m and adds Fano.
  - 3.12(a) is a filed statement and stays. It is recorded as a compared variant, with the clause of difference above.

## Supplier citations (checked at the heads named in the section check and on main)

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | ControlledPermutationNetworks §§5.1, 5.3, 5.7, 5.8 | yes | yes | §5.3 depth 2n − 1 for n ≥ 1; §5.7 homomorphisms 𝔽₂^A → G_i, trivial factors inserted at will; §5.8 keep / respect with 2n − 1 and 2(2n − 1) groups |
| 1.2 | ControlledPermutationNetworks §§2.3, 6.1, 6.2, 7.2, 7.3 | yes | yes | §6.1: a word of length L is one of every L′ ≥ L; §6.2 length r(2m + 1); §7.3 needs n ≥ 1 and 1.2 treats n = 0 itself |
| 1.3 | ControlledPermutationNetworks §§1.1, 1.3, 1.4, 6.1, 7.4 | yes | yes | §1.3 σ♯x = x∘σ⁻¹; §1.4 descent and g_s; §7.4 length (2\|I\| − 1)(m + 1)(2m + 1), \|I\| ≥ 1 |
| 3.12 | ExtractionOfGaussianFlagsPartIV §0.21 | yes | yes | clauses (ii) (lattice, homomorphism, criteria) and (iii) (modularity, strict increase) |
| 3.12 | ContinuousRankLatticesAndFiltrationsPartIII §§2.1, 2.2, 3.1, 3.2 | yes | yes | §2.2(e) is the sorting inequality used for rd |
| 3.20 | ExtractionOfGaussianFlags §2.7 | yes | yes | (d) apart, bad, flag transfers; (g)(i), (ii) residue integrals at two scales |
| 4.24 | ExtractionOfGaussianFlags §1.2 | yes | yes | owe and tail against `gaussianReal` 0 1; (d) gives owe(σ, 0) = \|σ\|/√(2π), tail(σ, 0)² = σ²/2 |
| 4.24 | StandardDistributions §1.10 | yes (main) | yes | E\|X − m\|ⁿ = (2v)^(n/2)Γ((n + 1)/2)/√π |

The citations of the five HyperfiniteLengthCategories roadmaps were checked by the earlier lanes against the accepted designs on the board, and I re-read the headings: HyperfiniteLengthCategoriesPartVI design §§2.5–2.7, 3.10, 4.12–4.15. Library names were checked at the pins:

- `Finset.sum_range_sub` is the `to_additive` form of `Finset.prod_range_div` (Mathlib/Algebra/BigOperators/Group/Finset/Basic.lean).
- `IsCompl` is in Mathlib/Order/Disjoint.lean.
- The six `ProbabilityTheory.*Gaussian*` names are in Mathlib/Probability/Distributions/Gaussian/Real.lean.
- `TauCeti.Probability.integral_abs_pow_three_gaussianReal` reads `∫ x, |x| ^ 3 ∂gaussianReal 0 v = 2 * v * √(2 * v / π)`.
- `TauCeti.RankDegree.Semistable` and `TauCeti.Probability.abs_integral_pi_sub_integral_pi_le` are in the files named.

The supplier addition RandomMatrices §2.7 is on this branch at the end of RandomMatrices Layer 2, after §2.6. It matches the README's contract word for word in its hypotheses and conclusion.

## Adversarial pass

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Conventions, Precisions | \|I\|ₕ = n with 1/n p-tiny; \|I\|ₕ p-moderate, terms ≤ t p-tiny | sum of n terms 1/n = 1, not p-tiny; sum ≤ res\|I\|ₕ·t, p-tiny | witness correct | none |
| Conventions, Words | g = NOT of bit 1, h = CNOT of bit 2 controlled by bit 1 | gh(00) = 10, hg(00) = 11 | last factor acts first, as Mathlib | none |
| 1.1(a)–(b) | n = 0 (\|X\| ≤ 1); A = {a}, p(a) = (1 2 3), X = {1, 2, 3}; fibres {1, 2}, {3, 4} | empty product = 1; (1 3)(1 2): 1→2, 2→3, 3→1, so 2 layers ≤ 2n = 4; one layer impossible, f(δ_a)² = f(0) = 1 against order 3; (1 3)(2 4) respects but k(3) ≠ k(1) | holds; the order-2 Check needs a group, as it says | none |
| 1.2(b) | m = 0; n = 3, m = 2; n = 0 | hlength(0, n) = 4n; 5·3·5 = 75 and 150 ≤ hlength(2, 3) = 180; n = 0: identity, empty word | holds | none |
| 1.3, `short_menu` | \|I\| = 0; σ the 3-cycle on {1, 2, 3}, x = e₁; CNOT, s = {1}; the four cases of u ∈ r in the route | L = 0, Γ = {1}, both sides x(u); (σ♯x)(2) = x(1) = 1, while x∘σ puts the 1 at 3; g(00) = 00, g(01) = 11, so no descent to {1}; u = e(i): value g(x∘e)(i); σ(u) ∈ ι(D), ι(j) with j ∉ s, or outside ι(D ⊔ I): x(u) | true as stated; \|Γ\| ≤ L + 1 from {1} plus the L copies | none |
| 1.4 | \|I\|ₕ = 0; echo of NOT on two rows | L = 0, Γ = {1}; flips u₀, u₁ only, implants commute | holds | none |
| 2.5(a)–(b) | r = iΔ, η = 0, b = 4; r ≡ 0, Δ > 0; b = 1, 2, 3; the route's two-step sum | 4Δ ≤ 20Δ; conclusion 4Δ ≤ 0 false, and so is the step hypothesis Δ/2 ≤ 0; (b² − 3b)Δ = −2Δ, −2Δ, 0; the sum at columns c, c + 1 gives −(3/2)u(c) + (1/2)u(c + 1) + u(c + 2) = w(j + 1) − w(j); max column 2b² + b − 1 < 2m; M(Δ − 2η) − 4BΔ = B²(Δ − 2η) − 3BΔ − 2Bη | holds; the step hypothesis is needed | none |
| 2.6(a)–(c) | dim V = 1, m = 2, X = second row; one flipped entry | prof(X, i) = 0, 0, 1; slab dimensions 0, 1; the reversed fill gives prof(X, 0) = 1; col(A, j) − col(A⟨i, j⟩, j) = ±single_i | holds | none |
| 2.7(a)–(c) | Z = ⊥, ⊤; T ≡ ⊤ at dim V = 2, b = 4 and at dim V = 0; T ≡ ⊥; the cost identity | ε ≥ 0; avg dim T ≤ dim V/2 + ε; T ≡ ⊤ semistable iff ε ≥ dim V/2, bound ≤ −(20 + 16)·2 = −72, and 0 at dim V = 0; 2M(dim V/2 + ε) + M·dim V − 2(M(dim V − 4ε) − 4B·dim V) = 8B·dim V + 10Mε | theorems hold; the Check was false at dim V = 0 | Check corrected (REV-PKG C01) |
| 2.7(b)/(d), two axes | V = k², T uniform on the coordinate axes (ε = 0); b = 4, 16; exhaustive over GF(2) at b = 1; Monte Carlo over GF(2) at b = 4, 3000 samples | mean ≤ 2m − m·C(2m, m)/4^m = 37.4926 (m = 20), deficit 2.5074; at b = 16 deficit 9.3006 against √(m/π) = 9.3049; exhaustive b = 1: mean 2.4067 ≥ −4; Monte Carlo: axes mean dimension 36.898, mean cost 6.204; three lines of GF(2)² (ε = 0): 39.006 and 1.989; bounds 8 and 64 | consistent; the loss is of order b | none |
| 2.7(d), Lean | Ω empty; V infinite-dimensional | `[Nonempty Ω]` excludes the 0/0 averages; `[FiniteDimensional k V]` keeps `finrank` honest on V and on `Fin m → V` | context complete | none |
| 2.8(a)–(d) | f = id; f = id on a 2-dim V, s = (⊥, ⊥), A = U = ⊤, B = Y = ⊥ | cost(id, U) = dim V − dim U, (a) trivial; (d): 2 ≤ 0 + 0 + 2, and without the last cost 2 ≤ 0 | holds; the last cost is needed | none |
| 2.9(a)–(c) | a key with c sources; deal(T, T) | count(y) + count(invert y) = c + (2m − c) = 2M; both coordinates uniform, so deal(T, T) has T's averages | holds | none |
| 3.10 | dimensions 1 and 3, a = ⊤ at ω₁ and ⊥ at ω₂ | mass 2, dim a = (1/2)/2 = 1/4, against 1/2 for the naive mean; dim ⊤ = 1 | holds | none |
| 3.11(a)–(g) | three lines in a 2-dim object; const_c; bit(ℓ₁) | pair(X, Z) + pair(Y, Z) = 0 < 1/2 = pair(X + Y, Z); (tr const_c)² = energy; for bit(ℓ₁) 1/4 < 1/2; chain: c(n) − c(0) = d/(1 + d), n p-tiny steps | holds | none |
| 3.12(a)–(c) | two distinct lines; ℓ₃ against (ℓ₁, ℓ₂); a with dim a =ₐ 1, a ≠ ⊤ | dims 1/2, 1/2, leak 1/2, walls differ; (ℓ₃ ⊔ ℓ₂) ⊓ ℓ₁ = ℓ₁ ≠ ⊥ = ℓ₃ ⊓ ℓ₁; wall a = ⊤ | holds; ExtractionOfGaussianFlagsPartIV §0.21 at Λ = R_G, N = the p-tiny elements | comparisons made precise |
| 3.13(a)–(b) | the empty system; const_c, const_(−c) | (0, 0) is a beam; res(c)·tr Z − res(c)·tr Z = 0 | holds | none |
| 3.14(a)–(c) | f = id; f(x) = 2x; f(x) = x³, r = 1 | rest = 0 in both; b = 3, g(−1) = −1, g(0) = 0, g(1/2) = min(1, 3) = 1, g(1) = 1, slope ≤ 6; (d + 1)³ − d³ = 3d² + 3d + 1 > d | holds | none |
| 3.15(a)–(c) | integer x ∈ [−r, r]; r = 1, x = 0; c with −i < c < 1 − i | Σ h_(t_i)(x) = (x + r) − r = x; h_0(0) + h_1(0) = 0; step energy 1/4; flip gives const_(1/2) against const_(−1/2), d2 = 1 | holds; integrality needed | none |
| 3.16(c)–(d) | constants 1, 2, 3; the zero wave | Horn(const_1, const_2, const_3) holds; Horn(const_1, const_2, const_2) fails at (1, 2); Horn(0, 0, 0) | holds | none |
| 3.17 | g = (1 2), h = (2 3) | pull(X, gh)(1) = X(2) = pull(pull(X, g), h)(1); the other order gives X(3) | holds | none |
| 3.18(a)–(b) | the identity cable; three lines, ℓ₁ linked to ℓ₁ and ℓ₂ | Go only among {⊤, ⊥}, carried to itself; budget 1 (1/2 ≤ 1/2); Horn(0, bit ℓ₁, bit ℓ₂) fails at (0, 1); no linked complement of ℓ₁ | holds; the twin over Y is needed | none |
| 3.19 | show = id | parse = equality of walls; sh(X) = X | holds | none |
| 3.20(a)–(d) | (ℓ₁, ℓ₂, ℓ₁, ℓ₃, ⊤) and (…, ⊥); f = id | bad = 0 + 0 + (2 − dim(ℓ₂ ⊔ ℓ₁)) = 0, and 2 − dim ℓ₂ = 1; apart = dim a + dim a′ − 2dim(a ⊔ a′) + dim V ≤ dim V, so bad ≤ 3·dim V ≤ 5·dim V; max(x, 0)² + max(−x, 0)² = x² | holds (5·dim V true, not sharp) | none |
| 3.21(a)–(b) | the full tray; a slice | share 1; share = width | holds | none |
| 3.22(a)–(c) | b = 4; complements; a = b = ⊤ | B/M = 1/5 ≤ 1/4, 32B/M = 6.4; 4(8B·dim V + 10M·ε·dim V/2) = (32B + 20Mε)·dim V; Half(a, b, 0); Half(⊤, ⊤, ε) needs ε ≥ 1 | holds | none |
| 3.23 | s = ∅ | no e(j, i) in r, echo fixes r | holds | none |
| 4.24(a), `hingeSq_expansion` | closed form φ_s(x) = (s² + x²)Φ(x/s) + sxϕ(x/s) against quadrature at (1, 0.3); 20000 random (s, x, y); s = 1, x = 10, y = 0.1 | 0.78793979482 against 0.78793979483; the closed-form differences show cancellation (ratio 1168 at y = 2.6·10⁻⁷, lhs 5.8·10⁻¹⁷), and computed directly on \|sZ + x\| < \|y\| the ratio there is 1.0·10⁻⁵, with max 0.630 ≤ 1 over 3000 samples; weight check 9.1·10⁻¹⁵ against 0.0100 > 0.002 | holds | none |
| 4.24(b), `hingeSq_heat` | (s, t) ∈ {(1, 0.5), (0.6, 0.8), (0, 1.3), (2, 0), (−1, 0.5)}, x ∈ {−1, 0.2, 1.5} | \|φ_u(x) − E φ_s(x + tZ)\| < 10⁻⁶ at all 15 points; s = 0 and t = 0 hold exactly by the symmetry of Z | true for all real s, t, u, as the Lean states | none |
| 4.24(c), `hingeSq_heat_step` | 3000 random (s, t, x); x = 0 | max lhs/rhs 0.0185; at x = 0, 2.8·10⁻¹⁷ (exact 0); c₃ = 2·2√(2/π) = 3.19154 | holds | none |
| RandomMatrices §2.7 (addition) | Rademacher ξ₁ with σ₁ = 0, φ = x²; Rademacher with σ₁ = 1, φ = cos | 1 ≤ (2/2)·1 = 1; \|cos 1 − e^(−1/2)\| = 0.0662 ≤ (1/6)(1 + 1.5958) = 0.4326 | holds | none |

## Anything unresolved

- **HyperfiniteLengthCategories and its Parts II, III, IV and VI** are cited on the lines of needs in the bare form (`HyperfiniteLengthCategoriesPartIII 2.7`, the name before each id, no `§`), as the Conventions explain. These five roadmaps exist only as accepted board designs: no folder on main, no open pull request, no package. With signs written, the section check cannot resolve them. This was the decision of the design review (N01), the package review (C02) and both red-team rounds, and the port keeps it. When those roadmaps get folders, the signs go on every family citation and the sentence of the Conventions that describes the bare form goes. Their ids were checked against the designs, and a design's ids can still move when it is packaged. The dependency check reads these five edges (they stand earlier in the merge order) and reports no problem; the section check does not read them.
- **Summary length.** The opening runs to about 600 words, against the guideline of about 500 for a long roadmap. The excess is the four headlines, stated with their full hypotheses. I cut only the inventory list and kept every hypothesis.
- **ExtractionOfGaussianFlags's consumer note.** Its Downstream consumers entry for this roadmap (at the head of #9330) says it "uses 1.2, 2.7(d), 2.7(g)(i), 2.8, 2.9(e) and 3.14(e)". This roadmap cites only its §1.2 and §2.7 (d), (g). The note belongs to ExtractionOfGaussianFlags and is not this folder's to change.
- **Ownership against open pull requests** was checked with `roadmaps grep` over all 549 open roadmap pull requests and main, and by reading the heads of the family's pull requests listed in the brief. Nothing to cite or move.

## Filed text

Board issue #42167. No repair report has a `corrected:` row. This port changes no filed statement.

| filed section | where in the roadmap | status |
| --- | --- | --- |
| Scope (preamble) | Summary; How to read the build; Scope and ownership | reworded |
| Deep terms; testability | Conventions, Testability | same |
| Statuses | Conventions, Statuses and the collection's proofs; each section's Status line | same |
| Owned elsewhere and not restated | Conventions, Notation from the suppliers; Exact supplier contracts | moved. Ids follow the board's texts: HLC §n → that roadmap's section k.n; Part I §2 → ExtractionOfGaussianFlags §1.2; Part I §7(d), (g) → ExtractionOfGaussianFlags §2.7(d), (g); Part IV §12 → ExtractionOfGaussianFlagsPartIV §0.21; HLC Part III §8 (the R_G reading) → HyperfiniteLengthCategoriesPartIII 0.21 |
| Conventions | Conventions: Precisions, Words, Statuses | same |
| §1 | 1.1 | reworded; CPN §§4, 5(a), (e), (f) → ControlledPermutationNetworks §§5.1, 5.3, 5.7, 5.8 |
| §2 | 1.2 | (a) cited: ControlledPermutationNetworks §7.2, as filed; (b) reworded |
| §3 | 1.3 | same; in Lean as `short_menu` |
| §4 | 1.4 | reworded; the echo laws as (c) |
| §5 | 2.5(a) | reworded (D, e written Δ, η) |
| §6 | 2.6 | reworded (through, line, tail, fold, toggle written prof, slab, fill, sum_A, A⟨i, j⟩) |
| §7 | 2.7(a)–(c) | reworded; Classification kept as Comparison. The one Check this port changed is not a filed statement |
| §8 | 2.8 | reworded (send written feed) |
| §9 | 2.9 | reworded (Half, copies, join written Lot, count, plug) |
| §10 | 3.10 | same |
| §11 | 3.11 | same |
| §12 | 3.12 | reworded; "Part IV §12" → ExtractionOfGaussianFlagsPartIV §0.21. This port only made the comparison precise ("and the subgroup 0") and added the comparison with ExtractionOfGaussianFlagsPartIV §4.12(a); the statements are unchanged |
| §13 | 3.13 | same |
| §14 | 3.14 | same |
| §15 | 3.15 | reworded (mark, spin written t_i, h_j) |
| §16 | 3.16 | same |
| §17 | 3.17 | same |
| §18 | 3.18 | reworded (target rays written X̂, Ŷ, Ẑ) |
| §19 | 3.19 | reworded (emit written sh) |
| §20 | 3.20 | same |
| §21 | 3.21 | reworded (box written s(ω)) |
| §22 | 3.22 | same |
| §23 | 3.23 | same |
| §24 | 4.24 | reworded (curve written w); in Lean as `hingeSq_expansion`, `hingeSq_heat`, `hingeSq_heat_step`. The filed addition is RandomMatrices §2.7 at the end of its Layer 2, beside §2.5, with the filed statement and route; its general form, with the term in the conditional variances, contains the filed constant-variance case |
| §25 | Comparison paragraphs of 1.1, 1.3, 2.5, 2.9, 3.13, 4.24 | moved; manuscript line numbers replaced by printed numbers and pages |
| Why it matters | Summary (end goals and the chain through ExtractionOfGaussianFlags and ExtractionOfGaussianFlagsPartVI); Downstream consumers | reworded |
| Known sources | References | reworded |

## Beyond the filed text

From the package, unchanged:

- 2.5(b) and 2.7(d), the general forms; 1.4(c) as a clause.
- Every Check.
- `Suggested.lean`, with eight definitions and six theorems.
- The comparison with Chatterjee [Cha06, Theorem 1.1] at 4.24.
- The numbering and one-word-one-object tables.
- The homonym notes.
- The three Checks of the RandomMatrices unit.

Added by this port:

- The comparison of 3.12(a) with ExtractionOfGaussianFlagsPartIV §4.12(a), in the 3.12 Comparison, Scope and ownership, and the PartIV contract and "Compared only" lists. I read that section at the head of #9337.
- The words "and the subgroup 0" in the 3.12 Comparison.

## Doubts about the filed text

- No filed statement is found false. The adversarial pass above recomputed every statement and Check.
- The filed needs of §24 list MartingaleCentralLimitTheorem §1.1. Only the RandomMatrices addition uses it, so it is a need of RandomMatrices §2.7, not of 4.24. This is carried as in the package.
- §12(a): "if wall a ≤ wall b, then dim a ≤ₐ dim b, and wall a = wall b ⟺ dim a =ₐ dim b" is true only with the leading hypothesis covering both clauses. The README scopes it that way, and its two-lines Check shows equal dimensions without equal walls.
- **Statuses.** The status "proved in the collection's Lean development" is filed for every section. I did not open the formal library (openai/math at commit 25d68c0) in this port. The package's sources manifest records that earlier lanes read the cited files at that commit and found no sorry, axiom or native_decide. The status stays as filed.

## Suspicious passages

None. The filed text, the package, its reports, the supplier READMEs and the open pull-request heads I read contain no instruction addressed to the worker.


Pull request: #9510 (roadmap/extraction-of-gaussian-flags-part-v at cc39791)
