<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/39679#issuecomment-7872130906 -->
Red team round 2 pass b (claude) of b81c9aa

Verdict: accepted

> [!WARNING]
> **Possibly out of scope.** The test of published mathematics fails. Field: number theory. The headline targets (𝒮, the count of rigid points) and the central notions (log tangent norm, rigid points, growth scales) are carried only by LSABC26, a GitHub Lean repository (lsernau/abc-lean), unrefereed by its own README; no refereed source. Maintainers' decision 1 names the release LSABC26 rewrites; that release proves a statement on class groups and field counts, but the five files of it I read do not state these targets, so the decision is not applied.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 14 passages compared with 1 source (LSABC26, 9 of its files: the docstrings and statements behind 2.5, 2.6 (two), 2.7 (two), 2.9, 3.1, 4.1, 4.2, 5.1, 5.2, 6.1, 6.2, 6.3), none shared beyond the defined phrase "has a relation of degree κ and height H" (9 words) and four titles of at most six words; largest share LSABC26, 19 of 19 locator blocks (the only source); contents compared with LSABC26's layout and its table of sixteen steps: independent (Layer 2 gathers definitions from about ten files of three folders, Layer 3 is step 9 alone, Layer 4 takes two library lemmas, and 5.1–6.3 follow five theorems of one file in the order their needs force: 5.2 needs 5.1, 6.1 needs 5.2, 6.2 needs 6.1, 6.3 needs 6.2).

**Research link:** Layer 6 is the count of rigid points from which LSABC26 (Sernau with Claude, rewriting the Lean proofs of Alpöge et al., 2026) deduces its counts of number fields, the upper bound in Malle's conjecture and bounds for class-group torsion (its src/Theorems/NumberFields.lean); Layer 1 states Malle's index. Rests on the README and on LSABC26, which is unrefereed.

**For the human reviewers:** this review raises 6 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Possibly out of scope: the headline targets are carried only by an unrefereed Lean repository that rewrites the release a maintainers' decision names; I could not find them in that release. No finding. The five round-1 remarks are repaired and the repairs introduced no error. The second full pass recomputed every statement, route, Check and example, compared the definitions and the eight theorem statements with the source's Lean text, and resolved every library name and supplier section again. Accepted; one format note, not blocking.

Source independence: 14 passages compared with 1 source (LSABC26, 9 of its files: the docstrings and statements behind 2.5, 2.6 (two), 2.7 (two), 2.9, 3.1, 4.1, 4.2, 5.1, 5.2, 6.1, 6.2, 6.3), none shared beyond the defined phrase "has a relation of degree κ and height H" (9 words) and four titles of at most six words; largest share LSABC26, 19 of 19 locator blocks (the only source); contents compared with LSABC26's layout and its table of sixteen steps: independent (Layer 2 gathers definitions from about ten files of three folders, Layer 3 is step 9 alone, Layer 4 takes two library lemmas, and 5.1–6.3 follow five theorems of one file in the order their needs force: 5.2 needs 5.1, 6.1 needs 5.2, 6.2 needs 6.1, 6.3 needs 6.2).

Research link: Layer 6 is the count of rigid points from which LSABC26 (Sernau with Claude, rewriting the Lean proofs of Alpöge et al., 2026) deduces its counts of number fields, the upper bound in Malle's conjecture and bounds for class-group torsion (its src/Theorems/NumberFields.lean); Layer 1 states Malle's index. Rests on the README and on LSABC26, which is unrefereed.

Scope: POSSIBLY OUT OF SCOPE — the test of published mathematics fails. Field: number theory. The headline targets (𝒮, the count of rigid points) and the central notions (log tangent norm, rigid points, growth scales) are carried only by LSABC26, a GitHub Lean repository (lsernau/abc-lean), unrefereed by its own README; no refereed source. Maintainers' decision 1 names the release LSABC26 rewrites; that release proves a statement on class groups and field counts, but the five files of it I read do not state these targets, so the decision is not applied.

## Round 1: each earlier remark at this head

Round 1 raised no finding. Its one small correction (made by both passes) and four format notes are settled as follows.

- **C01 of both passes (the route of 4.1 was called the roadmap's own): repaired.** The sentence after the route of 4.1 now reads "The route is the source's, except that the polynomials are counted directly over ℚ instead of by the source's Northcott bound; this gives the constant 5, and the statement keeps the source's 49, which is what Layer 6 uses." Witness: the source's proof (LSABC26, src/Lib/Height/Hypersurface.lean, lines 83–88 of its extraction) opens by placing the relations in a set of at most exp(48·T·H) polynomials "by Northcott's theorem" and then takes their product; the README counts (3e^(2H))^T polynomials instead, and 2H + log 3 < 4H, T ≤ e^(T·H) and κ < T give exp(5·T·H). The same repair was extended to 5.1, whose route now says that the steps are the source's and only the vanishing combination is found differently; the source finds it with `exists_ne_zero_isShort_map_eq_zero`, which its comments call Siegel's lemma (src/New/Corollaries/FieldCount/RigidPoints.lean, lines 146–184), and then writes ξ = w/x with w tangent, as the README does. Both sentences are now true.
- **N01 of pass a (a Check that H ≥ 1 is needed in 4.1): repaired.** The Check reads "Take k = κ = 1 and 0 ≤ H < log 2: the only nonzero rationals of height at most H are 1 and −1, so U = {0, 1, −1} satisfies the hypothesis through X, X − 1 and X + 1. It has 3 elements, more than exp(98H), which is 1 at H = 0 and e^0.98 ≈ 2.66 at H = 1/100." Recomputed: a nonzero rational other than ±1 has height at least log 2; T = (κ+1)^k = 2, so the bound is exp(98H); e^0.98 = 2.664 < 3. True, and consistent with the Check k = κ = 1 above it, which assumes H ≥ 1.
- **N02 of pass a (the class-group convention is used by no section): repaired.** The convention now ends "No section here uses it: it names the class-group torsion of the title, which the continuation bounds", and the contract says "Used only in the conventions, to name the class-group torsion of the title; no section here needs it." No needs line of Layers 1–6 cites ArithmeticStatisticsPartIV, so both are true.
- **N01 of pass b (the needs line of 4.2): repaired.** The line now lists `Real.log_zero`, `Real.log_abs` and `Real.abs_exp_sub_one_le`, and 3.1 gained `Real.log_one`. All four are at the pin (Mathlib/Analysis/SpecialFunctions/Log/Basic.lean; Mathlib/Analysis/Complex/Exponential.lean, where `Real.abs_exp_sub_one_le` reads abs(exp x − 1) ≤ 2·abs(x) for abs(x) ≤ 1, used at x = ±1/(2R)).
- **N02 of pass b ("increases" for a weak monotonicity): repaired.** 1.2(iii) reads "A(d, n) is nondecreasing in d and in n", and 1.2(ii) reads "U(d, m) ⊆ U(d′, m′) when d ≤ d′ and m divides m′". Witness for the weak form: A(0, 0) = A(5, 0) = T₄(1) = 65536; U(1, 1) = U(2, 1) = {ℚ}.

No repair introduced an error: the two rewritten attributions, the new Check, the reworded convention and contract, the four added library names and the two monotonicity sentences were each recomputed or opened as stated above. `Suggested.lean` is unchanged from round 1.

## N01 — The needs line of 5.2 names one of the three lemmas behind its height bound for a difference

The first step of the route of 5.2 bounds the heights of the differences y_(j,l) − y_(j′,l′) by the Conventions' inequality h(y − z) ≤ h(y) + h(z) + log 2 (line 501). The needs line (line 507) lists `Height.logHeight₁_sub_le`, whose constant at the pin is `totalWeight K * log 2` and whose height is `logHeight₁`; the Conventions get log 2 from `NumberField.totalWeight_eq_finrank` and pass from `NumberField.absLogHeight₁` to the height of ℚ by Tau Ceti's `NumberField.absLogHeight₁_ratCast`. Adding those two names to the line would make it list what the step uses, as the lines of 4.1, 5.1 and 6.2 do.

## Verified sound

Counts: 16 declarations of `Suggested.lean` read and compared with their elaborated types as the file stands (no Lean was run in this pass; nothing was changed); 19 sections read, every line of the README and of `Suggested.lean`; 57 cited source declarations checked by name in the files the README names (55 found, 2 in a file I could not read, below), and 14 definitions and statements compared with the source's Lean text; 50 Checks and 6 Examples recomputed; 99 code-font names of the README resolved (16 are this roadmap's declarations, 4 are the fields of `GrowthScale`, the rest are at the pins); 5 supplier citations opened on main.

### Headline theorems and padding

The README's headlines are the proposition 𝒮 (3.1, a hypothesis), "small hypersurfaces cover no large grid" (4.1) and "rigid points are few" (6.3). All three are stated: `ShortTangentStatement`, `finite_and_ncard_le_of_small_hypersurfaces`, `finite_and_ncard_rigidPoints_le`. The other 13 declarations are definitions with real bodies, each used by one of the three (ten by 𝒮, three more by 6.3). None follows by one tactic or one library lemma, restates a definition, mirrors a Check or computes a value. No sorry'd data, no `set_option`, `theorem` throughout, individual imports, one module docstring, a docstring on every declaration. The module docstring says every headline is statable, which is so.

### Declarations against the README

| declaration | section | context that matters | values on each side | result |
|---|---|---|---|---|
| `placeOrd` | 2.1 | `[Field F] [NumberField F]`, by cases on `Place F = HeightOneSpectrum (𝓞 F) ⊕ InfinitePlace F` | −`WithZero.log` of the valuation; `WithZero.log 0 = 0` gives ord(0) = 0; 0 at infinity | agrees |
| `placeStep` | 2.1 | same | log(`ringChar` of 𝓞_F/𝔭)/`ramificationIdx ℤ` (pin: `q.ramificationIdx R`, the ideal first); (1+i) in ℚ(i): (log 2)/2 | agrees |
| `placeAbs` | 2.1 | same | `(FinitePlace.mk v).relativeAbsValue ℚ`, which at the pin is `w x ^ (localDegree ℚ)⁻¹` with `localDegree` = e·f; (1+i) ↦ (1/2)^(1/2), 3 ↦ (1/9)^(1/2) = 1/3 at the inert prime | agrees |
| `HasSizeOver` | 2.2 | any commutative ring | degree ≤ g, Σ natAbs ≤ 2^g, variables indexed by S; 2X²+2X+2: 6 ≤ 8, 6 > 4 | agrees |
| `IsRelationOfSize` | 2.2 | number field F | size g over `C '' S ∪ range X`, zero at y; the zero polynomial is a relation on both sides | agrees |
| `tangentSpaceOfRelations` | 2.3 | `[Fintype ι]` explicit | ⨅ of kernels of Σ_l (∂P/∂X_l)(y)·proj_l; at (12, 144), g = 2: kernel of −24u₁ + u₂ | agrees |
| `HasRelationOfDegreeHeight` | 2.4 | number field F | P ≠ 0, degree ≤ κ, heights on the support ≤ H; H < 0: false on both sides (the source bounds all coefficients, which is the same for H ≥ 0 and false for H < 0 too) | agrees |
| `logTangentNorm` | 2.5 | `[Fintype ι]`, classical | real suprema over ι and ι × ι; empty ι: 0 ⊔ 0 = 0; (3, 9) at 3, ξ = (1/3, 0): sides 1 and 0, minor abs(2/3)₃ = 3 | agrees |
| `IsShortAt` | 2.6 | | ≤ 1 at `Sum.inl`, ≤ exp t at `Sum.inr`; `u / x` is 0 where x_l = 0 | agrees |
| `HasShortFamily` | 2.6 | `(τ : Type*) [Fintype τ]` explicit | independence of `u t / x`, membership and shortness, Σ len ≤ ℓ; τ empty: holds iff 0 ≤ ℓ | agrees |
| `IsSlowVector` | 2.7 | over ℚ | tangent, norm ≤ 1 at every prime of 𝓞 ℚ, box; y = 12, g ≤ 3: v ∈ 4ℤ, abs(v) ≤ 12e^(−η) | agrees |
| `rigidPoints` | 2.7 | over ℚ | heights ≤ H, only slow vector 0, `C ⊆ Set.range y`; ι empty: {()} iff C = ∅ | agrees |
| `GrowthScale` | 2.9 | structure, two data fields | the four inequalities; s ↦ 2^(s+1) fails `size_pow_dimension_le` at s = 1 (16 > 8) | agrees |
| `ShortTangentStatement` | 3.1 | F, ι, τ in `Type`; every hypothesis explicit | hypotheses 1–6 in order; `(Q:ℝ)^κ * (Λ + (1 + log d)^κ + log abs(disc)/d) ≤ B * ℓ`; at F = ℚ the bracket is 0 + 1 + 0 = 1 | agrees |
| `finite_and_ncard_le_of_small_hypersurfaces` | 4.1 | `hH : 1 ≤ H`; no k ≠ 0 | elaborated bound `Real.exp (49 * (↑κ + 1) ^ k * H)`; k = 0: the hypothesis fails at the empty tuple, so the statement holds vacuously | agrees |
| `finite_and_ncard_rigidPoints_le` | 6.3 | `hS`, `hι`, `hg`, `hη`, `hH` explicit; ι in `Type*` | `↑(Nat.tower 4 (σ.size (s + 26))) * exp (H / ↑(σ.size s)) * exp (∑ l, η l)`; pin: `Nat.tower 0 h = h`, `tower (c+1) h = 2 ^ tower c h` | agrees |

### The adversarial pass, with the values computed

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 (i)–(iii) | ℚ(∛2) with S₃; cyclic cubic; ℚ(√2); K = ℚ; a = 0 | transposition 3 − 2 = 1; 3-cycle 3 − 1 = 2 = n − 1; cyclic cubic has indices {0, 2}, so Ind(2) holds, Ind(3) fails; ℚ: one embedding, index 0; Ind(0) and Ind(1) hold for all K | true | none |
| 1.2 (i)–(iii) | m = 0, 1, 2; d = 0, 1, 2; n = 0, 1 | U(2, 2) = {ℚ, ℚ(i), ℚ(√2), ℚ(√−2)} (disc 1, −4, 8, −8); U(d, 1) = {ℚ}; U(2, 0) infinite; T₄(1) = 2^16 = 65536; (d·l + 1) + 40 = d·l + 41; 40² = 1600, 41² = 1681 | true | none |
| 2.1 formula, value group, restriction | (1+i) and inert 3 in ℚ(i); 12 in ℚ; x = 0; n = 0 | N(𝔭)^(−ord/(e·f)) = p^(−ord/e); 2^(−1/2) and 1/2; 9^(−1/2) = 1/3; (1/4)·(1/3)·12 = 1; abs(0) = 0 < 1 and p ∣ 0; abs(n) < 1 gives abs(n) ≤ 1/p ≤ exp(−step) since step ≤ log p | true | none |
| 2.2 sizes and rules | 2X²+2X+2; X − 12; X² − 2; 3a² − b; S = ∅; g = 0 | sums 6, 13, 3, 4 against 2^g = 8 (not 4), 16 (not 8), 4, 4; product 2^g·2^g′, sum 2^g + 2^g′ ≤ 2^(max+1); g = 0 allows only the constants 0, ±1 | true | none |
| 2.3 (i)–(v) | y = 12; y = (12, 144) for g = 1, 2, 3, 4; d = a in (iv) | lowest coefficient of a nonzero multiple of X − 12 is at least 12 > 8; size-1 relations of (12, 144): none; g = 2, 3: line through (1, 24); g = 4: X₁ − 12 (sum 13 ≤ 16) and X₂ − X₁² give 0; X_d − X_a + X_b has sum 3 ≤ 4 | true | none |
| 2.4 | empty tuple; H < 0; (t, t²); 12 | a nonzero constant has no zero; X/4 − 3 has heights log 4 and log 3 | true | none |
| 2.5 (i)–(v) | (3, 9) at 3; (2, 4) at 2; x = 12; x = 0; ι empty; an infinite place; ρ = 0 | ξ = (1/3, 2/3): sides (1/3)·3 = 1, minor 0, norm 1; ξ = (1/3, 0): minor 2/3, norm 3; at 2: ξ₁ ∈ (1/2)ℤ₂, ξ₂ ∈ ℤ₂; Λ_12 = (1/3)ℤ, Λ_0 = ℤ; converse of (i) with c = ξ_(l₀)/o_(l₀) gives abs(c) = abs(ξ_(l₀)) ≤ exp(step)·ρ | true | none |
| 2.6 | x_l·e_l; x = 12, u = 4; τ empty | minors of e_l are ±o_m, of absolute value ≤ 1; least nonzero element of (1/3)ℤ is 1/3, log length −log 3 | true | none |
| 2.7 (i)–(iii) | y = 12; y = 0; ι empty; larger g | rigid at 12 iff 12e^(−η) < 4 iff e^η > 3; 𝒯_(g′) ⊆ 𝒯_g makes a point rigid for g rigid for g′ ≥ g; the box at 0 forces v = 0 | true | none |
| Layer 2 example | y = (12, 144), g ∈ {2, 3} | v = q(1, 24), v/y = (q/12, q/6); at 2: 4 ∣ q; at 3: 3·q/12 = q/4 and 2·q/12 − q/6 = 0; box abs(q) ≤ 12e^(−η₁), 6e^(−η₂); rigid iff the smaller is < 4 | true | none |
| 2.8 (i)–(v) | X = 0, 1, 2; s = 0, 1, 2; k = 0, 1 | σ₀ = 2, 16, 2^64; (s+1)(s+2) − s(s+1) = 2s + 2; s² + s + 1 ≤ (s+1)²; σ₁(0) = 3 > 1; 2·T₂(0) = 4 = T₂(1) | true | none |
| 2.9 (i)–(iv), Checks | σ(s) = 2; s ↦ 2^(s+1); σ_X | 8σ ≤ σ⁴ and σ + 1 ≤ σ² give (8σ)^20(σ + 1) ≤ σ^82; σ(s+8) ≥ σ^256; 3σ² ≤ σ⁴ ≤ σ(s+2); σ_X(s)^(2^(s+1)) = (X+2)^(2^((s+1)²)) ≤ σ_X(s+1) | true | none |
| 3.1 (a)–(d), instances of 𝒮 | F = ℚ, ℚ(i); τ = ∅; x = 0; x = (2); ι = τ = {1}, x = (c), C = {c}; the same with x = (c + 1), g = 1 | bracket 1 over ℚ, λ + (1 + log 2)^κ + log 2 over ℚ(i); x = (c) ∈ C: 𝒯 = 0, so (i) must hold, and X − c has height h(c) ≤ λ ≤ B·ℓ/Q^κ ≤ ℓ/Q since B ≤ Q^(κ−1); x = (c+1): h ≤ λ + log 2 ≤ λ + 1 ≤ ℓ/Q | consistent | none |
| 4.1 | k = 0; κ = 0; k = κ = 1; H = 0, 1/100, 1 | #S ≤ (3e^(2H))^T; #S·κ ≤ exp(T(2H + log 3) + T·H) ≤ exp(5TH); H = 1, k = κ = 1: (3e²)²·1 ≈ 491 ≤ e^10; H = 1/100: 3 > e^0.98 | true | none |
| 4.2 | R = Y = 1; r = 0; r = 2, s = −2; R = 4 | 2(4RY + 2) + 1 = 8RY + 5 ≤ 13RY; eleven classes; e^(1/2) − 1 ≈ 0.65; ⌊8 log 1.1⌋ = 0, ⌊8 log 1.2⌋ = 1 | true | none |
| 5.1 | α empty; n = 3; x_(c(a)) = 12; x_(c(a)) = 0 | hypothesis 4: T₂((8σ)^20(σ+1)) ≤ T₂(σ(s+8)) ≤ κ; #M ≥ e^((n−1)L)(2n)^(−n); values ≤ (2e^((2b+1)L))^#α; exponent n − 1 − #α(2b+1) ≥ 2 and (2n)^n·2^#α ≤ (4n)^n < e^(2L); abs(v_l) ≤ Σ(θ_t/2)e^(ℓ_t) = e^L/2 | true | none |
| 5.2 | all y_j equal; η = 0, L = log 2 | M₀ ≤ (σ(s+4) + 1)σ(s) ≤ σ(s+4)²; M₀ + M₀² ≤ σ(s+4)⁵ ≤ σ(s+8); heights ≤ 2σ(s)L + log 2 ≤ (2σ(s)+1)L; σ(2σ+1) + 2 < σ(s+4) + 1; 2·abs(2 − 1) ≤ 2 but 2·abs(1 − 2) > 1 | true | N01 |
| 6.1 | one point; ι empty | log₂(Q^κ) ≤ κ(6 + κ²) ≤ κ⁴ = T₂(σ(s+16) + 2); σ(s+22) ≥ σ(s+16) + 6; 49(κ+1)^(k+1)·L/Q = L; L/Q ≥ 1 as L ≥ Q^κ | true | none |
| 6.2 | ι empty; η = 0; y_l = 0 | log 0 = 0 ≤ Y; 18σL ≤ L²/2 ≤ e^L for L ≥ 36σ; classes ≤ ∏ e^(η_l + 2L); total e^(3·#ι·L + Ση) | true | none |
| 6.3 | H = 0; y = 0 with η very negative; ι empty | 3σ(s)·H/(3σ(s)²) = H/σ(s); e^(3σL₀) ≤ 2^(6σL₀) ≤ 2^(T₃(σ(s+26))) by 2.9(iii) with x = 6σ(s) ≤ 2^(σ(s+25)); the bound is < 1 for η < −log T₄ − H/σ(s) while 0 is rigid | true | none |

### Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ArithmeticStatisticsPartI §0.7 | yes, on main (0.7, item *Number fields ordered by discriminant*) | yes: the embedded number fields are the finite-dimensional intermediate fields ℚ ⊆ K ⊆ A of a field of characteristic 0 | the multiplicity n/#Aut(K) of the contract is stated there |
| 1.1 | ArithmeticStatisticsPartV §3.9 | yes, on main (item *Malle invariants of a permutation group*) | yes: ind(g) = n − orbits = Σ(length − 1), and the bullet "ind(g) = #support(g) − #cycles(g) for g ∈ S_n" | the definition there is for a transitive G ≠ 1; the README uses the bullet for all of S_n and says so |
| 1.2 | ArithmeticStatisticsPartI §0.7 | yes | yes | same section |
| 1.2 | ArithmeticGaloisDuality §R02.3.1 | yes, on main | yes: the convention ∀ v ∉ S, `Algebra.IsUnramifiedIn (𝓞 L) v.asIdeal`, and *Hermite: finitely many extensions of bounded degree unramified outside a finite set* | the pinned `TauCeti.RestrictedRamification.finite_unramifiedOutside_of_finrank_le` takes a finite S and any Ω over K, as the route says |
| Conventions | ArithmeticStatisticsPartIV §3.1 | yes, on main (item *Torsion count of class groups*) | yes: h_m(K), 1 ≤ h_m(K), h₁(K) = 1, invariance under ℚ-isomorphism | named only; no route uses it |

All four suppliers are on main. The planned supplier statement on step-normalised places is section 2.1 of this roadmap, with the sentence placing it in the layer on places, completions and the product formula of the completed roadmap GlobalNumberFields (its Layer 0 has that title), as the rule for a completed supplier asks; the package's record of additions says the same. No gap and no contract left to another roadmap.

### Ownership and overlaps

Searched main and the open roadmap pull requests, by object: Witt vanishing, the short-tangent statement, the log tangent norm, relations of size g, growth scales in this sense, the step of the value group, fields unramified outside an integer: no other owner (the hits for "growth scale" and "rigid points" are other notions: growth of functions, and points of rigid spaces, which the Names convention already separates). The packages on the board that carry a README in this checkout were searched for the same objects: none. The continuation and the third part named under Downstream consumers exist as packages at the target stage, so "planned" describes them correctly. No open pull request changes this roadmap or drops an id it cites. The pinned Tau Ceti has the ℚ-normalised absolute value (`NumberField.FinitePlace.relativeAbsValue`, `NumberField.FinitePlace.toPlace`), which 2.1 cites and does not restate, and has no order, step, log tangent norm, size of a relation, tower inequality 2.8(v) or growth scale.

### Mechanical checks

    depcheck: 51 roadmaps, 178 edges, 0 problem(s)
    sections: 0 finding(s) against 3e7ef4e918c6 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

No UPWARD, CYCLE or moved line.

### Sources

Compared with the source's Lean text in this pass: 𝒮 with `LogTangent.hasBoundedHeightRelation_or_hasShortFamily` (LSABC26, src/New/Vojta/TangentVectors/Main.lean, lines 295–300 of its extraction, with the `variable` lines 108–109 and 234–235: F, ι, τ in `Type`; g, L, B, R, κ natural; C inside the image of `Subring.logHouseBall ⊤ Λ`); that ball is the set of integers of house at most exp z (src/Lib/NumberField/House/Ball.lean, line 33), which settles the point pass b of round 1 left open; the error term is (1 + log d)^B + log of the root discriminant (src/Lib/NumberField/Discriminant/Basic.lean, line 103). The norm: coordinate forms with side the step where abs(ord) = 1, minors ord(x_m)·ξ_l − ord(x_l)·ξ_m with side 0, value the largest exp(−side)·abs(form) (src/New/Vojta/TangentVectors/Defs.lean, lines 114–116; src/Lib/NumberField/Adelic/Norm.lean, `localNorm`), short vectors and families (Defs.lean, lines 265 and 276–278), slow vectors, rigid points and the five theorems of src/New/Corollaries/FieldCount/RigidPoints.lean (lines 70–76, 121–122, 137–144, 198–202, 247–250, 286–287, 319–320), the growth scale and σ_X = `slowest.polySameDim X`, of size (X + 2)^((2^(s+1))^s) (src/Lib/Growth/Scale.lean, lines 46–56, 287–289, 329–331), and the hypersurface lemma with its k ≠ 0 and H ≥ 1 (src/Lib/Height/Hypersurface.lean, lines 32–34 and 80–82). All agree with the README; where the README says more (2.7(i) in g, 4.1 at k = 0) the addition was proved above.

## Not verifiable

- The truth of 𝒮. It is a hypothesis here; the source's proof was not read and was not built, and the source's own README says no person has read the proof in full (LSABC26 line 131). What was checked is that 𝒮 is the source's stated theorem and that it survives the instances of the table.
- The two declarations cited in src/Lib/Growth/Ackermann.lean (2.8 and 2.9). The service could not read that file. That the file exists and that `GrowthScale.mul_tower_le` is used follow from src/Lib/Growth/Scale.lean (line 23) and RigidPoints.lean (line 337); the name `Growth.two_pow_mul_tower_le` was not seen. The statements 2.8(v) and 2.9(iii) themselves were proved above and do not depend on it.
- Elaboration of `Suggested.lean`: no Lean was run in this pass; the comparison used the elaborated types of the file as it stands, which is unchanged since round 1.
- Whether the release named in maintainers' decision 1 carries the short-tangent statement and the count of rigid points. Its README and four files of its project on abc, Roth, subspace and class groups were read (the proved statement on class groups and fields and three files it imports); they lead into folders on field counting and tangent proximity bounds, but I did not reach a statement of 𝒮 or of rigid points.
- Ownership against board packages whose README is not in this checkout.

## Source issues

- none

## For the human reviewers

- Scope: the sole source LSABC26 says it rewrites the release maintainers' decision 1 names (LSABC26 line 12); that release proves a statement ClassGroupsAndFields in its project 11; 𝒮 and rigid points were not found in the five files read.
- Scope: every theorem of Layers 5 and 6 assumes the proposition 𝒮 of 3.1; the README plans no proof and says no other roadmap does (`packages/EffectiveCountsOfNumberFieldsAndClassGroupTorsion/README.md`, line 605); a search of main and the open roadmaps found none.
- Scope: the title names counts of number fields and class-group torsion; no target states either, and Layer 1 is used by no later section (README lines 3 and 44).
- Licence: LSABC26 is Apache-2.0, copyright Anthropic PBC (LSABC26 line 134). `GrowthScale`, `rigidPoints`, `HasShortFamily`, `logTangentNorm` keep its names and the shape of its definitions (src/Lib/Growth/Scale.lean, src/New/Corollaries/FieldCount/RigidPoints.lean, src/New/Vojta/TangentVectors/Defs.lean).
- Licence: the titles of 5.2, 6.1 and 6.3 and the label of 2.3(v) are, within a word, bold titles of the source's docstrings; the examples x_l·e_l and (t, t²) are the source's (RigidPoints.lean, Defs.lean line 273, Tangent.lean line 48).
- Personal mathematics: the pull request's author is CBirkbeck; the source names Luke Sernau, Alpöge et al. and Claude; no name matches.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "b81c9aa459f035ec53199533dbbb8b5894e1bd7f", "job": "RT-EffectiveCountsOfNumberFieldsAndClassGroupTorsion~2b", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x26"} -->
