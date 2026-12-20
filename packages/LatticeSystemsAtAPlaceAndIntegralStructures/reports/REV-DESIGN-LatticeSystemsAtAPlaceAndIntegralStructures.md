<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40051#issuecomment-7881013822 -->
Review (claude) of 73da260

Verdict: needs_changes

> [!WARNING]
> **Possibly out of scope.** Published-mathematics test fails. Field: algebra and arithmetic (lattices over discrete valuation rings). All three headlines and the central notions (lattice system at a place, ray, module of rays, integral structure, index) are carried only by LSABC26, a GitHub repository (2026, unrefereed, four files read at its commit). It is a rewriting of the Alpöge et al. release, not that repository; 812 cached files of the release show none of these notions by name, so decision 1 is not applied. No refereed source is cited.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 27 passages compared with 1 source (the statements and locator lines of the 15 sampled sections, the locator lines of the other 7, and 5 further Checks and conventions, against the docstrings of the four LSABC26 files); five sentences follow the source (R02), none other shared; largest share LSABC26, 22 of 22 locator lines; contents compared with LSABC26's folder src/New/Foundations/Place and its stated reading order: independent as a whole (Layers 1 and 2 divide Basic.lean in another order and add 1.2; Layer 6 has no counterpart; Reduction.lean and Pairing.lean are excluded), with Layers 3, 4, 5 ↔ Ray, GenericFibre, IntegralStructure in an order that the needs of 3.1 (2.1), 4.1 (3.1–3.4) and 5.1 (4.1) force.

**Research link:** the source uses these objects in its steps 3 (Gaussian model) and 4 (adelic model: the index is the term of a prime in its slope inequality) towards its Lean proofs (Sernau, with Alpöge et al., 2026, unrefereed). The README names no published result that uses the headlines; this rests on the module docstrings of LSABC26.

**For the human reviewers:** this review raises 5 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) In 6.5(c) the hypotheses "a ≠ 0" and "nonzero determinant" are stated in O, but O → K is not assumed injective, and the formulas fail when the image in K is zero.

   Section 6.5 was deliberately widened to "O a commutative ring with ring maps O → K and O → R whose composites to F agree" (line 594). Part (c), line 598, then says that for t = (a) with a ≠ 0 one has i_n = min(v(a), n) and i = v(a), and that a square t with nonzero determinant has i(t, ⊤) = v(det t). An implementer who states (c) as written states something false, and it contradicts (b) of the same section, which gives every matrix finite index.

   Take O = ℤ[x], K = ℚ and R = ℤ_(p) with x ↦ 0, F = ℚ, d = 1, S = K and t = (x). Then x ≠ 0 in O, but t acts on M as 0, so tS = ⊥, lat(tS, n) = B_n and t·lat(S, n) + B_n = B_n: i_n(t, S) = 0 for every n and i = 0. The right side is min(v(0), n) = n and v(0) = ∞ (with Mathlib's `Ring.ordFrac` the value at 0 is the junk value 0, so the Lean form would hold only by accident). The same t is a square matrix with det t = x ≠ 0 in O and i(t, ⊤) = 0.

   The smallest change: in (c) write "t = (a) with a of nonzero image in K" and "a square t whose determinant has nonzero image in K", with v read on the image in F. On the instance above x is then excluded, and for O = ℤ → ℚ the Checks at lines 612–613 are unchanged.

2. **F02** (P2) Five sentences follow docstrings of LSABC26 clause by clause.

   The roadmap is published under the project's licence, so its sentences must be its own; LSABC26 carries its own copyright notice (see the last section). In five places the README keeps the source's sentence with a few words exchanged:

   - 3.1, line 231, against the docstring of `depthShift` in Ray.lean: the sentence on the k + n + l digits; 12 consecutive words shared ("in base π it drops the first k and the last l"), and the rest of the sentence differs by three inserted words.
   - 2.1, line 160, against the docstring of `layer` in Basic.lean (and its glossary entry): the gloss of the window; same clauses in the same order, two words changed, runs of 4 and 5 shared words.
   - 2.1, Check "A window saturates", line 184, against the second paragraph of the same docstring: same example, same clauses; 8 consecutive words shared ("through a vector that is not primitive. Its").
   - 3.1, Check "Saturation and lifting", line 252, against the two bullets of the docstring of `depthShift`: same example, clause by clause, with "shifted" replaced by "moved" and "family" by "ray".
   - 5.3, Check "(b) on a line", line 466, against the last sentence of the docstring of `conditions_infKer_sub_mem_Icc` in IntegralStructure.lean: "u = (1) and d = n … one expects n + k … and finds max(n + k − m, n)".

   The facts stay; only the wording changes. Replacements that keep every value:

   - 3.1: "X_(k+n+l) carries k + n + l digits in base π; the shift discards k of them at the shallow end and l at the deep end, and keeps the n in between."
   - 2.1: "keep the members of X that π^s divides, cancel π^s, and record the result up to π^n. On digits in base π: the s leading ones are discarded and the following n retained."
   - 2.1, Check: "*Generators that are not primitive.* In arity two of P(K, O), X = O·(ϖ, ϖ) + ϖ³·O² is generated modulo ϖ³ by ϖ·(1, 1), so it meets the line K·(1, 1) one step late. Dividing by ϖ repairs this: win_(1,2)(X) = O·(1, 1) + ϖ²·O², of val −2 = val(X ⊔ B_3) − val(X ⊔ B_1) = −4 − (−2)."
   - 3.1, Check: "*The two indices.* Take t = (ϖ^a) in arity one. For the lattices t·O + ϖ^n·O = ϖ^(min(a, n))·O, D_(k,l) gives the constant ray O as soon as k ≥ a: dividing by ϖ^k recovers the image of t, all of K. For the lattices {x ∈ O : ϖ^a·x ∈ ϖ^n·O} = ϖ^(max(n − a, 0))·O, D_(k,l) gives the ray of balls as soon as l ≥ a: only the solutions that persist l digits deeper remain, and the kernel of t is 0."
   - 5.3, Check: "… t = (c) with v(c) = m, u = (1) and every d_j = n. Were the index zero, the count would be (n + k)·dim tS + cond(lat(⊥, n); u, B_n) = n + k. The count cond(O; [c; 1], B_(n+k) ⊕ B_n) is max(n + k − m, n), so the middle term is min(m, k) …"

3. **F03** (P2) The Check "Saturation and lifting" of 3.1 writes the congruence a·x ≡ 0 where ϖ^a·x ≡ 0 is meant, and the sentence is false as written.

   Line 252 takes t = (ϖ^a) and calls X_n = ϖ^(max(n − a, 0))·O "the solutions … of a·x ≡ 0 modulo ϖ^n". Here a is the exponent, an integer. For O = ℤ₃, a = 2 and n = 3 the solutions of 2·x ≡ 0 modulo 27 are 27·ℤ₃, while the formula gives 3·ℤ₃; the solutions of 9·x ≡ 0 modulo 27 are 3·ℤ₃. Write "of ϖ^a·x ≡ 0 modulo ϖ^n" (the replacement text of R02 for this Check already does).

**Summary.** Possibly out of scope: every headline rests on one unrefereed GitHub repository, a rewriting of the Alpöge et al. release and not that release itself. The mathematics of the design is sound almost everywhere: all 22 sections were recomputed and every supplier citation and library name resolves. Three findings need a fix round: 6.5(c) states its hypothesis on the wrong ring and is false when O → K is not injective; five sentences follow docstrings of the source clause by clause; and one Check of 3.1 writes a false congruence. There are three small corrections and six format notes, none blocking.

Source independence: 27 passages compared with 1 source (the statements and locator lines of the 15 sampled sections, the locator lines of the other 7, and 5 further Checks and conventions, against the docstrings of the four LSABC26 files); five sentences follow the source (R02), none other shared; largest share LSABC26, 22 of 22 locator lines; contents compared with LSABC26's folder src/New/Foundations/Place and its stated reading order: independent as a whole (Layers 1 and 2 divide Basic.lean in another order and add 1.2; Layer 6 has no counterpart; Reduction.lean and Pairing.lean are excluded), with Layers 3, 4, 5 ↔ Ray, GenericFibre, IntegralStructure in an order that the needs of 3.1 (2.1), 4.1 (3.1–3.4) and 5.1 (4.1) force.

Research link: the source uses these objects in its steps 3 (Gaussian model) and 4 (adelic model: the index is the term of a prime in its slope inequality) towards its Lean proofs (Sernau, with Alpöge et al., 2026, unrefereed). The README names no published result that uses the headlines; this rests on the module docstrings of LSABC26.

Scope: POSSIBLY OUT OF SCOPE — published-mathematics test fails. Field: algebra and arithmetic (lattices over discrete valuation rings). All three headlines and the central notions (lattice system at a place, ray, module of rays, integral structure, index) are carried only by LSABC26, a GitHub repository (2026, unrefereed, four files read at its commit). It is a rewriting of the Alpöge et al. release, not that repository; 812 cached files of the release show none of these notions by name, so decision 1 is not applied. No refereed source is cited.

## C01 — 6.5 takes "the normalised field calculus of K^d is a dimension module" from a Check of the supplier, so no target provides the module M of its statement.

Line 594 cites DimensionModulesAndDefinableSubspaces §6.1, Checks. A Check has no formal counterpart, and (a) cannot be stated without M as a dimension module over K. The supplier does prove it: §6.2(b) turns the finite-mass system of all subspaces of the V^ι with rank dim/dim V into a dimension module, and its Check "General linear groups" identifies that with the normalised field calculus. Cite DimensionModulesAndDefinableSubspaces §6.2 in the statement and the *Needs:* line of 6.5, or add to the route of (a) one line proving (R1)–(R4) for the subspaces of (K^d)^ι with dim/d. The same remark applies, more mildly, to "the normalised field calculus of V read over O" of 6.2 and 6.4, which is defined inline; there the isomorphism with Rays(P(V, o)) supplies the axioms.

## C02 — The *Needs:* lines of 4.1 and 5.1 omit sections that their statements use.

4.1(b), line 333, says A ↦ A_n is lax along the identity of R; lax maps are DimensionModulesAndDefinableSubspaces §7.1, which line 346 does not list. 5.1, line 404, defines equivariance for an exact map of M and a symmetry of P "with the action of 4.3"; line 416 lists neither §1.4, §4.3 nor DimensionModulesAndDefinableSubspaces §7.3. Add them to the two lines and to the Dependencies paragraphs of Layers 4 and 5 (4.3 does not need 5.1, so no cycle arises).

## C03 — The consumer LogVolumesOfLabelledMatricesAndTheirModelsPartII is named as an owner although no such roadmap exists yet.

Lines 628 and 651 say that this roadmap "builds" and that the lattice system of a convex log volume "belongs to" it. It is not on main, not an open pull request, not a package on the board and not in the merge order (only LogVolumesOfLabelledMatricesAndTheirModels is). Say that the construction is outside this roadmap and planned for a second part of LogVolumesOfLabelledMatricesAndTheirModels, as line 650 already does for this roadmap's own second part.

## N01 — The letter d stands for the distance, for dim_K V and for depths (d_i in 1.3(a), d_j in 5.3(b)); in the route of 1.2 (A1), "distances lie in (1/d)ℤ and d is a metric" uses two of them in one clause. Another letter for one of them would help.

## N02 — Six parentheses of the form "(Verified for p = 2 …)" (lines 251, 352, 367, 446, 466, 612) narrate the author's computation; the Check stands without them.

## N03 — "Integral structure" also occurs in ArakelovDegreesOnArithmeticGaussianGeometriesPartII §3.3 (a change of integral structure: points n_ℓ of the spaces X_ℓ) and in the summary of ArithmeticGaussianGeometriesPartII, for other objects; the list of nearby words in the scope could name them.

## N04 — In 5.3(a) the chain ends "≤ i_n(t, S) ≤ i(t, S)" with a real number against an element of [0, ∞]; say that i_n is read in [0, ∞]. In the Check "Growth of the images" of 3.4 the second ray (the ray of balls) is not named.

## N05 — The `version_note` of LSABC26 in `sources.toml` tells how the files were fetched ("fetched here", "scratch keys of this one work"); the note on the commit, the licence and the unrefereed status is enough.

## N06 — A negative-control Check for 6.5(c) would pin R01: O = ℤ[x] with x ↦ 0, t = (x), where every i_n is 0.

## Questions for the author

- 6.3 and 6.4 are stated "for every discrete valuation ring O". The Tau Ceti lemmas they rest on take a field K with a valuative relation, its valuative topology and `IsDiscreteValuationRing 𝒪[K]`. Will the formal statement take K with these instances and O = 𝒪[K], or transport from an abstract discrete valuation ring? I did not elaborate anything, so I could not see which instance arguments the transport needs.
- The route of 6.2 lets the y_m converge in o^ι. Which pinned declaration gives adic completeness of the finite free module o^ι from `IsAdicComplete` of O? I looked in Mathlib's `RingTheory/AdicCompletion` and did not find one for finite free modules.

## Adversarial table

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.2 (headline) | (A5) for o^ι with d general; sign of idx; X = O(ϖ,ϖ)+ϖ³O²; d = 2, O⊕ϖO; subgroups of (ℤ/2^n)² | idx(ϖ^s o^ι, o^ι) = −s·d·#ι, val −s·#ι; `lengthIndex` = length(A/A∩B) − length(B/A∩B) at the pin; val −4; −1/2; counts Σ_k (2(n−k)+1)·2^k = 5, 15, 37, 83 | holds | none |
| 1.3 Balls | (e) X = ϖ²O, s = 1, 3; (c) S = ϖ²O, φ = 0, T = ϖO; (d) by points | ϖO, −1 = −2−(−1); O, 0 = −2−(−2); left O, right ϖO | holds; hypothesis of (c) needed | none |
| 2.1 Windows | (b) s = 2, n = 3, φ = 4, 1, 9; (f) k = 0, m = 1, s = n = 1, X = B_2; (e) X = ϖ⁻¹O; X = O(ϖ,ϖ)+ϖ³O², (1,2); (f) route recomputed | B_2, B_0, B_3; B_0 against B_1; 0 against 1; O(1,1)+ϖ²O², −2 = −4−(−2); B_0 ⊓ B_(−s) ⊓ π^(−k−s)(X ⊔ B_(k+s+n)) | holds | wording, R02 |
| 2.2 Conditions | a·x ≡ 0 mod ϖ^e on O, a = 0; chain rule X = O², E = ϖO, D = ϖ²O | e − min(v(a), e); 0; 3 = 1 + 2 | holds | none |
| 3.1 (Check) | t = (ϖ^a): images, solutions; a = 2, O = ℤ₃, n = 3 for "a·x ≡ 0" | win_(k,n)(B_a) = B_0 for k ≥ a; B_min(max(0,n+l−a),n) = B_n for l ≥ a; 27ℤ₃ against 3ℤ₃ | statements hold; the sentence is false | R03, R02 |
| 3.3 Limit rays (headline) | q = (0,0): (D_0 X)_n = (B_0 ⊓ X_n) ⊔ B_n; X_n = O(ϖ,ϖ)+ϖ^nO², k ≥ 1; images and solutions of ϖ^a; (c) from (b) with t = 1 and a ray | X ≤ D_0X forces X_n ≤ B_0; D_qX ⊇ O(1,1)+ϖ^nO²; min(a,n) ≥ min(max(0,a−k),n); limit rays O and (B_n) | holds | none |
| 3.4 Growth rates | X_n = B_(2n); (c) increments for I and P; t = (ϖ^a) | D_qX = (B_n), −#ι against −2·#ι; val(D_(k,k)P)_1 = (val P_(2k+1) − val P_k) − (val P_(2k+1) − val P_(k+1)); −min(a,m)/m → 0 | holds; hypothesis of (a) needed | none |
| 4.1 Module of rays (headline) | (P6) in the limit; arity ∅; joins K(1,0), K(1,ϖ); meets K(1,0), K(1,ϖ⁵) at depths 6, 7 | val(lim I)_1 + val(lim P)_1 = val A_1 + val A′_1, add #ι + #κ; one object, rank 0; O⊕ϖO, val −1, against ⊤; ϖO⊕ϖ⁶O, −7; ϖ²O⊕ϖ⁷O, −9; rate −2 | holds | Needs line, C02 |
| 4.2 Growth rate (headline) | ray of K(1,1), t = (1 −1), (1 0) | tA_m + B_m = ϖ^mO, cond 0; = O, cond m | holds | none |
| 4.3 Symmetries on rays | π¹ on a ray; h = diag(ϖ, 1), d = 2 | (π¹A)_0 = B_1 ≠ B_0; val(h·o) = −1/2 | holds | none |
| 5.2 Index (headline) | i_0; t = 1; t = 0; (b), (c), (d) recomputed; diag(ϖ, ϖ²); rows (ϖ,ϖ), (0,ϖ) | tB_0 + B_0 = B_0, 0; 0; lat(⊥,n) = B_n, 0; i_(n+k) − i_k = (val Y_(n+k) − val Y_k) − n·val Z_1; 0, 2, 3, 3; 0, 2, 2 | holds | none |
| 5.3 Conditions | (a) t = (ϖ²), u = (1), n = 1, D = ϖ³O; (b) v(c) = m, u = (1), d = n | 3 − 1 = 2 > i_1 = 1; n + k − max(n+k−m, n) = min(m, k) between min(m,k) and min(m,n+k) | holds; B_n ≤ D needed | wording, R02 |
| 5.4 Composites | t = (ϖ^a), u = (ϖ^b); a = b = n = 1; n ≥ a + b; difference in 5.3(a) with D = B_n | 1 ≤ 1 ≤ 2; b ≤ a + b ≤ a + b; (n·dim utS − i_n(u,tS)) − (n·dim utS − i_n(ut,S)) | holds, upper bound included | none |
| 6.2 Complete O | Ψ(K·Ã)_n = Ã + ϖ^n o^ι; y∞ − y_m ∈ B_m ≤ A_m; (ϖ⁻¹) on K | = A_n; limit in every A_m; O ↦ ϖ⁻¹O | holds | question on completeness of o^ι |
| 6.3 Completion | `lengthIndex_baseChange` factor; lattices between B_4 and B_0 | length_Ô(Ô/𝔪_O Ô) = 1 by `map_maximalIdeal_integer`; X/B_n a module over O/ϖ^n = Ô/ϖ^n | holds | question on the carrier |
| 6.4 Rays of a DVR (headline) | ℤ_(p), α ∉ ℚ; d = 2, K̂(1,0) | Φ⁻¹(ℚ_p(1,α)) not of the form Ψ(W); rank 1/2 | holds | none |
| 6.5 Saturated lattices (headline) | (b): Λ(tS) ∩ (tΛ(S) + ϖ^nR^(dκ)); square t, general d; O = ℤ[x], x ↦ 0, t = (x); diag(2, 4) over ℤ₂ | = tΛ(S) + ϖ^nΛ(tS); length(R^(dm)/tR^(dm))/d = v(det t); i_n = 0 against min(v(0), n); 0, 2, 3, 3 | (a), (b), (d) hold; (c) fails on the instance | R01 |
| 1.1 Check, real flows | (A3), (A4), (A5) from (L5)–(L7) | ind(shift_(−s)(o^ι)) = −s·#ι by §3.2(b) and §3.3(c) there; ind(shift_r o) = r for real r against values in ℤ | holds, one-way | none |

## Supplier citations

DimensionModulesAndDefinableSubspaces is read in its accepted design on the board (`packages/DimensionModulesAndDefinableSubspaces/design/README.md`; merge order line 11; not yet on main or in a pull request). The other three are read at the heads of their open pull requests.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | DimensionModulesAndDefinableSubspaces §§1.2, 2.1, 3.2, 7.1, 7.3 | yes | yes | completeness; strict calculi; powers; 7.1(b); 7.3(a), (b) |
| 1.1 (Checks) | DimensionModulesAndDefinableSubspaces §§2.1 (Checks), 2.4 (Checks), 4.1 | yes | yes | lattice systems as strict calculi; zero ring; 4.1(e) |
| 1.1 (Checks) | LatticeSystemsWithRealScalingAndPlaces §§3.1, 3.2, 3.3 | yes | yes | (L5)–(L7); 3.2(a), (b) and its Check; 3.3(c) |
| 1.1 (Checks) | ContinuousRankLatticesAndFiltrations §1.1 | yes | yes | conditions (i)–(iv) |
| 1.2 | DimensionModulesAndDefinableSubspaces §§2.1, 4.1 | yes | yes | 4.1(c) |
| 1.3 | DimensionModulesAndDefinableSubspaces §§1.1, 2.4, 3.2, 4.1 | yes | yes | 1.1(c); points; 3.2(d); 4.1(a) |
| 1.4 | DimensionModulesAndDefinableSubspaces §§7.1, 7.3 | yes | yes | 7.3(c) monoid |
| 2.1 | DimensionModulesAndDefinableSubspaces §§1.2, 3.1, 7.1, 7.3 | yes | yes | 1.2(c); modular law 3.1(a); criterion 7.1(c) |
| 2.2 | DimensionModulesAndDefinableSubspaces §§1.1, 2.1, 2.4, 3.2, 4.1 | yes | yes | (P2), (P3), (P6); 4.1(b) |
| 3.1 | DimensionModulesAndDefinableSubspaces §4.1 | yes | yes | d a metric |
| 3.2 | DimensionModulesAndDefinableSubspaces §4.1 | yes | yes | 4.1(a), (c) give a metric lattice |
| 3.2 | ContinuousRankLatticesAndFiltrationsPartIII §4.2 | yes | yes | (a), nets over a nonempty directed preorder, no ⊥ or ⊤ assumed |
| 3.3 | DimensionModulesAndDefinableSubspaces §§1.1, 1.2, 2.1, 4.1 | yes | yes | 1.1(c); 1.2(c) |
| 3.4 | DimensionModulesAndDefinableSubspaces §1.2 | yes | yes | val continuous |
| 4.1 | DimensionModulesAndDefinableSubspaces §§1.1, 1.2, 2.1, 3.4, 4.1, 6.1 | yes | yes | (R1)–(R4) are the labels of 6.1; §7.1 is used and not listed (C02) |
| 4.1 | ContinuousRankLatticesAndFiltrationsPartIII §§1.2, 2.2 | yes | yes | 1.2; 2.2(e), (g) |
| 4.3 | DimensionModulesAndDefinableSubspaces §7.3 | yes | yes | definition and (b) |
| 5.1 | DimensionModulesAndDefinableSubspaces §§3.4, 6.1, 7.1, 7.2, 7.4 | yes | yes | Layer 7 allows M over an O-algebra and σ : O → R; 7.4(a) with equal masses; §7.3 used and not listed (C02) |
| 5.2 | DimensionModulesAndDefinableSubspaces §§3.4, 6.1 | yes | yes | 3.4(c); rank–nullity 6.1(b) |
| 5.3 | DimensionModulesAndDefinableSubspaces §3.2 | yes | yes | 3.2(d) |
| 5.4 | DimensionModulesAndDefinableSubspaces §3.4 | yes | yes | s(tA) = (st)A; kernels of stacked matrices |
| 6.2 | DimensionModulesAndDefinableSubspaces §§1.1, 2.1 | yes | yes | 1.1(d) |
| 6.3 | DimensionModulesAndDefinableSubspaces §1.1 | yes | yes | 1.1(d) |
| 6.5 | DimensionModulesAndDefinableSubspaces §§6.1, 7.3 | yes | partly | the field calculus as a dimension module is a Check of 6.1; the theorem is §6.2(b) (C01) |

4.2, 6.1 and 6.4 cite no other roadmap.

## Verified sound

- All 22 sections were read against the four LSABC26 files; the 15 sampled sections and the three headlines were recomputed (table above). Every declaration named on the 16 locator lines that name declarations (about 90 names across the four files) exists in the file named, with the hypotheses the README states; the six "no source" lines (1.2 and 6.1–6.5) are accurate, and the docstrings they point to say what is claimed.
- The author flagged no locator as unverified.
- Library names at the pins: all 24 Mathlib and 19 Tau Ceti declarations of the supplier contracts exist in the files named, among them `Submodule.lengthIndex` and its seven lemmas in `TauCeti/Algebra/Module/Lattice/LengthIndex.lean`, the three completion lemmas in `TauCeti/Algebra/Module/Lattice/Completion.lean`, `Submodule.lengthIndex_baseChange` in `IndexBaseChange.lean`, the four instances and lemmas of `TauCeti/Topology/Algebra/ValuativeRel/Completion.lean`, `Ideal.iInf_pow_smul_eq_bot_of_isLocalRing`, `Module.free_of_finite_type_torsion_free`, `Filter.Tendsto.cesaro`, `Filter.tendsto_atTop_diagonal` and `Real.iSup_of_not_bddAbove`. `Submodule.IsFullLattice.smul` takes a unit of the field, which the route of 1.2 supplies.
- Principles: no gap, no "must provide", no machine path, no pull-request number, no LaTeX delimiter, no algorithm; one direction of supply.
- Duplication by object: no place module, depth shift, ray of lattices, limit ray or module of rays in the pinned Mathlib or Tau Ceti, on main or in the open pull requests; "truncated index" (EulerSystemsAndKolyvaginSystems, HeegnerPointEulerSystems) and "limit ray" (CStarAlgebras) name other objects. One search ("generic fibre of a place") failed in the tool and was not repeated. The pointers of the scope section resolve: RiemannHypothesisForDirichletLFunctions/HermitianFormsAndLattices §4.0b, ReductiveGroupsPartII RG2.2.4, LatticeSystemsWithRealScalingAndPlaces Layers 9 and 12 and §12.1.
- Overlap check: read ContinuousRankLatticesAndFiltrationsPartIII, LatticeSystemsWithRealScalingAndPlaces, ArithmeticGaussianGeometriesPartII, ArakelovDegreesOnArithmeticGaussianGeometriesPartII; nothing shared (EffectiveCountsOfNumberFieldsAndClassGroupTorsion was not read).
- Dependency check: "LatticeSystemsAtAPlaceAndIntegralStructures is not in the merge order yet; checked as if placed after DimensionModulesAndDefinableSubspaces"; "depcheck: 53 roadmaps, 183 edges, 0 problem(s)". No UPWARD or CYCLE line.
- Citation forms on *Needs:* lines and in Dependencies paragraphs: every list of another roadmap's sections carries the full name and §§.
- Downstream use: Rays(P) is a dimension module over R (4.1, used by the planned consumer), 7 clauses: strict calculus → DimensionModulesAndDefinableSubspaces §2.1; complete → §1.2 there; exact maps π^s → §7.3 there; powers in (A5) → §3.2 there; rays → 3.1; limit rays → 3.3 and 3.4(b); dimension module → §6.1 there.
- Downstream use: the saturated lattices form an integral structure with finite index (6.5(a), (b)), 7 clauses: discrete valuation ring → Mathlib `IsDiscreteValuationRing`; P(F^d, R^d) → 1.2; reduction along O → R → DimensionModulesAndDefinableSubspaces §7.2; Rays(P) → 4.1; Ψ → 6.1; index → 5.2; M a dimension module → a Check only, see C01.
- Downstream use: rays of P(V, o) are the subspaces over the completion (6.4), 5 clauses: completion and its valuation ring → Tau Ceti `ValuativeRel/Completion.lean`; descent of lattices → Tau Ceti `Lattice/Completion.lean`; index under base change → `Submodule.lengthIndex_baseChange`; complete case → 6.2; comparison → 6.3. The carrier is a question above.
- Elaboration: not available (this lane does not elaborate); the design has no Lean file yet, so the padding probe and the `#check` comparison do not apply.

## Not verifiable

- Whether the Alpöge et al. release carries the notions of this roadmap under other names: only a name search over the 812 cached files of the release was made.
- The two questions above, for want of elaboration.
- Automatic checks set aside as false positives: the section check prints 53 lines of the form "UNRESOLVED: … DimensionModulesAndDefinableSubspaces §x.y: no roadmap has that name" (and the same for ContinuousRankLatticesAndFiltrationsPartIII §§1.2, 2.2, 4.2) and nothing else; both roadmaps are earlier in the merge order and absent only from the content checkout, and each cited section was opened by hand (table above). The citation lead that DimensionModulesAndDefinableSubspaces exists nowhere is set aside for the same reason.

## Source issues

- none

## For the human reviewers

- Scope: every headline and central notion rests on LSABC26 alone, an unrefereed repository of 2026 that rewrites the Alpöge et al. release. Does maintainers' decision 1 extend to this rewriting? I did not apply it.
- Scope: 1.1(b), 1.2, 3.3(c), the index in [0, ∞], the upper bound of 5.4(a) and all of Layer 6 are the design's own statements, with no source of any kind; I recomputed them and found one error (R01).
- Licence: LSABC26 is Apache-2.0 with a notice "Copyright 2026 Anthropic PBC" (its README, last section). Five README sentences follow its docstrings (R02); whether attribution suffices is yours to read.
- Arrangement: Layers 3, 4, 5 correspond in order to the source files Ray, GenericFibre, IntegralStructure; I judged the order forced by the needs of 3.1, 4.1 and 5.1 and the whole not a copy of the folder.
- Personal mathematics: the source's authors (Sernau; Alpöge et al.; Claude) are not named as the author of this design anywhere I could read; the design's author is not named to me.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "73da26018751146b41f6ce11e904a2d35f65c16f", "job": "REV-DESIGN-LatticeSystemsAtAPlaceAndIntegralStructures", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x29"} -->
