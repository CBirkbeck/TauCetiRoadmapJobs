<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/39679#issuecomment-7872018507 -->
Red team round 2 pass a (claude) of b81c9aa

Verdict: accepted

> [!WARNING]
> **Possibly out of scope.** The test of published mathematics fails. Field: number theory. The headline targets (𝒮, the count of rigid points) and the central notions (log tangent norm, rigid points, growth scales) are carried only by LSABC26, a GitHub Lean repository (lsernau/abc-lean), unrefereed by its own README; no refereed source is cited. Maintainers' decision 1 names another repository; 808 files of it held locally contain none of these notions (no file mentions a tangent, a deformation or fields unramified outside a set), so the decision is not applied.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 22 passages compared with 1 source (LSABC26, 13 of its files: the statements and definitions of 2.3, 2.5, 2.6, 2.7, 2.9, 3.1, 4.1, 4.2, 5.1, 5.2, 6.1, 6.2, 6.3, the Summary's gloss of the norm, the Conventions' gloss of a rigid point, the opening of Layer 3, the Checks on 12 and on x_l·e_l, and the docstrings of `rigidPoints`, `logTangentNorm` and `ShortTangentStatement`), none shared beyond four result titles of at most six words and runs of four or five words that the mathematics fixes; largest share LSABC26, 19 of 19 locator blocks; contents compared with LSABC26's layout and its table of steps: independent (Layer 2 gathers definitions from ten files in an order of its own; 5.1–6.3 follow five theorems of one file in the order the needs 5.2→5.1, 6.1→5.2, 6.2→6.1, 6.3→6.2 force).

**Research link:** Layers 2–6 are the count of rigid points from which LSABC26 (Sernau's rewriting, with Claude, of the Lean proofs of Alpöge et al., 2026) deduces its counts of number fields and bounds for class-group torsion; Layer 1 states the index of Malle's conjecture (ArithmeticStatisticsPartV §3.9). Rests on the README and on LSABC26, which is unrefereed.

**For the human reviewers:** this review raises 6 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Possibly out of scope: the only source is an unrefereed Lean repository, and the cached files of the release a maintainers' decision names do not show the roadmap's headline notions. No finding. All six remarks of round 1 are repaired at this head and no repair introduced an error. The full pass was run again: every statement, route, Check and example was recomputed, the source's statements were read beside the README's, every cited library lemma was opened at the pins, and the four supplier sections were opened on main. Accepted; one small correction and one format note, neither blocking.

Source independence: 22 passages compared with 1 source (LSABC26, 13 of its files: the statements and definitions of 2.3, 2.5, 2.6, 2.7, 2.9, 3.1, 4.1, 4.2, 5.1, 5.2, 6.1, 6.2, 6.3, the Summary's gloss of the norm, the Conventions' gloss of a rigid point, the opening of Layer 3, the Checks on 12 and on x_l·e_l, and the docstrings of `rigidPoints`, `logTangentNorm` and `ShortTangentStatement`), none shared beyond four result titles of at most six words and runs of four or five words that the mathematics fixes; largest share LSABC26, 19 of 19 locator blocks; contents compared with LSABC26's layout and its table of steps: independent (Layer 2 gathers definitions from ten files in an order of its own; 5.1–6.3 follow five theorems of one file in the order the needs 5.2→5.1, 6.1→5.2, 6.2→6.1, 6.3→6.2 force).

Research link: Layers 2–6 are the count of rigid points from which LSABC26 (Sernau's rewriting, with Claude, of the Lean proofs of Alpöge et al., 2026) deduces its counts of number fields and bounds for class-group torsion; Layer 1 states the index of Malle's conjecture (ArithmeticStatisticsPartV §3.9). Rests on the README and on LSABC26, which is unrefereed.

Scope: POSSIBLY OUT OF SCOPE — the test of published mathematics fails. Field: number theory. The headline targets (𝒮, the count of rigid points) and the central notions (log tangent norm, rigid points, growth scales) are carried only by LSABC26, a GitHub Lean repository (lsernau/abc-lean), unrefereed by its own README; no refereed source is cited. Maintainers' decision 1 names another repository; 808 files of it held locally contain none of these notions (no file mentions a tangent, a deformation or fields unramified outside a set), so the decision is not applied.

## Round 1: the earlier remarks at this head

Round 1 raised no finding. Its six remarks, each checked against the text at this head:

- **Pass a C01 and pass b C01 (the route of 4.1 was called the roadmap's own): repaired.** The sentence after the route now reads "The route is the source's, except that the polynomials are counted directly over ℚ instead of by the source's Northcott bound; this gives the constant 5, and the statement keeps the source's 49, which is what Layer 6 uses." I read the source's proof (LSABC26, src/Lib/Height/Hypersurface.lean, `NumberField.cardLE_of_forall_hasBoundedHeightRelation`): a finite set of polynomials bounded by exp(48·T·H), their nonzero product of degree at most #S·κ, vanishing on U^k, and κ ≤ exp(T·H). The sentence is true. The repair also reworded the attribution of 5.1 ("The steps are the source's … The vanishing combination is found here by a direct pigeonhole argument, in place of the source's lemma on short vectors with prescribed zeros for adelic norms"); the source's proof of `FieldCount.exists_isSlowLogTangent_of_not_hasBoundedHeightRelation` does take that vector from a lemma on adelic norms and then writes it as w/x, so this sentence is true as well.
- **Pass a N01 (a Check that H ≥ 1 is needed in 4.1): repaired.** The new Check reads "Take k = κ = 1 and 0 ≤ H < log 2: the only nonzero rationals of height at most H are 1 and −1, so U = {0, 1, −1} satisfies the hypothesis through X, X − 1 and X + 1. It has 3 elements, more than exp(98H), which is 1 at H = 0 and e^0.98 ≈ 2.66 at H = 1/100." Recomputed: a nonzero rational a/b with max(abs(a), b) ≥ 2 has height at least log 2 ≈ 0.693; T = 2, so the bound is exp(98H); e^0.98 = 2.664 < 3. True, and it does not contradict the Check for k = κ = 1, which is used with H ≥ 1 (3e^(4H) ≤ e^(98H)).
- **Pass a N02 (the class-group convention is used by no section): repaired.** The Conventions now say "No section here uses it: it names the class-group torsion of the title, which the continuation bounds", and the contract from ArithmeticStatisticsPartIV says "Used only in the conventions, to name the class-group torsion of the title; no section here needs it." No `*Needs:*` line cites ArithmeticStatisticsPartIV, so both are true.
- **Pass b N01 (the needs line of 4.2 omitted `Real.log_zero`): repaired.** The line now reads "Mathlib `Real.log`, `Real.log_zero`, `Real.log_abs`, `Real.add_one_le_exp`, `Real.abs_exp_sub_one_le`, `Int.floor`, `SignType.sign`", and 3.1 gained `Real.log_one`. `Real.abs_exp_sub_one_le` at the pin states abs(exp x − 1) ≤ 2·abs(x) for abs(x) ≤ 1, which covers the route's use at x = 1/(2R) ≤ 1/2.
- **Pass b N02 ("increases" where the route proves "nondecreasing"): repaired.** 1.2(iii) now reads "A(d, n) is nondecreasing in d and in n", and 1.2(ii) "U(d, m) ⊆ U(d′, m′) when d ≤ d′ and m divides m′". Both hold, and neither is strict: A(d, 0) = 65536 for every d, and U(d, 1) = {ℚ} for every d ≥ 1.

No repair touched `Suggested.lean`, a section number or a supplier citation.

## C01 — The Conventions say that no object other than Euler's number and a ramification index is named e, and a Check of 2.6 names the standard basis vectors e_l

A reader who takes the "Letters" convention at its word ("The letter e denotes Euler's number, and e(𝔭 | p) a ramification index; no other object is named e", line 34) meets, in the first Check of 2.6 (line 275), "the vectors x_l·e_l, with (e_l) the standard basis of F^ι", and "each quotient is the basis vector e_l". The Check itself is correct (the quotient of x_l·e_l by x is e_l, of norm at most 1 at every prime and 1 at infinity, so the total length is 0); only the letter contradicts the convention, in a section where e^t and e(𝔭 | p) also occur.

The smallest change is one of two: give the basis vectors another letter in that Check (b_l, say), or add them to the convention ("…, and e_l a standard basis vector in 2.6").

## N01 — The properties of 3.1 carry the letters (a)–(d), which the Conventions reserve for the principal subjects of a layer

The "Lettered statements" convention says that the letters (a), (b), … mark the principal subjects of each layer and stand in the section headings, and that items inside a section are numbered (i), (ii), …. In 3.1 the heading has no letter and the four properties are (a)–(d), cited as "3.1(c)" in 5.1. Numbering them (i)–(iv), or a clause in the convention, would make the two agree.

## Declarations of `Suggested.lean` against the README

All 16 were read with their elaborated types. The file has no `variable` line, so each declaration carries its own binders and none can lose one. No Lean command was run.

| declaration | README | context and what was compared | agrees? |
|---|---|---|---|
| `placeOrd` | 2.1 | `[Field F] [NumberField F]`; minus `WithZero.log` of the valuation at a prime (0 at x = 0, as log of 0 is 0), 0 at an infinite place | yes |
| `placeStep` | 2.1 | log of `ringChar` of the residue ring over `ramificationIdx ℤ` (Mathlib: the ideal first, the base ring second) | yes; (1+i) in ℚ(i): (log 2)/2 |
| `placeAbs` | 2.1 | `(FinitePlace.mk v).relativeAbsValue ℚ`, which Tau Ceti defines as the finite place to the power 1/(e·f); `w x` at an infinite place | yes; (1/2)^(1/2) at 1+i, (1/9)^(1/2) = 1/3 at the inert 3 |
| `HasSizeOver` | 2.2 | `[CommRing R]`; integer polynomial in variables indexed by S, degree ≤ g, sum of `natAbs` of coefficients ≤ 2^g | yes |
| `IsRelationOfSize` | 2.2 | size over `C '' S ∪ range X`, zero at y | yes |
| `tangentSpaceOfRelations` | 2.3 | `[Fintype ι]`; infimum of the kernels of Σ_l (∂P/∂X_l)(y)·proj_l | yes; at (12, 144) and g = 2 the kernel of (−24, 1) |
| `HasRelationOfDegreeHeight` | 2.4 | nonzero, degree ≤ κ, heights of the coefficients of the support ≤ H | yes; H < 0 gives none on both sides |
| `logTangentNorm` | 2.5 | supremum in ℝ of the weighted coordinates and of the minors; 0 for empty ι (supremum of the empty family) | yes; (1/3, 2/3) at (3, 9): 1; (1/3, 0): 3 |
| `IsShortAt`, `HasShortFamily` | 2.6 | `u / x` coordinatewise with 0 where x_l = 0; independence of the quotients; Σ len ≤ ℓ | yes |
| `IsSlowVector`, `rigidPoints` | 2.7 | over ℚ; primes of `𝓞 ℚ`; box in ℝ; `C ⊆ Set.range y` | yes |
| `GrowthScale` | 2.9 | the four inequalities as fields | yes; (2^(s+1), σ_X) satisfies them |
| `ShortTangentStatement` | 3.1 | F, ι, τ in `Type`; `IsIntegral ℤ c ∧ house c ≤ exp Λ`; six hypotheses; bracket with `finrank` and `discr` | yes; at F = ℚ the bracket is 0 + 1 + 0 = 1 |
| `finite_and_ncard_le_of_small_hypersurfaces` | 4.1 | `1 ≤ H`, no hypothesis on k, `Fin k → ℚ` | yes |
| `finite_and_ncard_rigidPoints_le` | 6.3 | `hS`, `hι`, `hg`, `hη`, `hH`; `Nat.tower 4` (number of twos first) | yes |

Headline theorems of the README: the hypothesis 𝒮 (3.1), "small hypersurfaces cover no large grid" (4.1) and "rigid points are few" (6.3). All three are stated, and the module docstring says that every headline is statable. Nothing is padding: the 13 definitions are each used by a headline, and neither theorem follows from the library in one step. The pinned Tau Ceti has none of these objects (searched for the norm, rigid points, short families, relations of bounded height, sizes of polynomials, a step of the value group, and a tower inequality beside `Nat.tower`).

## Adversarial pass: computed values

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 index, (i)–(iii) | ℚ; ℚ(√2); ℚ(∛2); cyclic cubic; a = 0 | one embedding: index 0. Transposition 1; 3-cycle 2 = n − 1. #support − #cycles ≤ n − 1 for π ≠ 1. Ind(0) holds for every K | holds | none |
| 1.2 unramified outside m | m = 0, 1, 2; d = 0, 1, 2 | m = 0: every prime divides 0. U(0, m) = ∅, U(1, m) = {ℚ}. U(2, 2): discriminants 1, −4, 8, −8 | holds | none |
| 1.2 constants | n = 0; d = 0, n = 1 | (d·l+1)+40 = d·l+41; T₄(1) = 2^(2^4) = 65536; 40² = 1600, 41² = 1681 | holds; agrees with the five statements of the source's Statements.lean | none |
| 2.1 formula and restriction | (1+i), inert 3 in ℚ(i); 12 in ℚ; x = 0; n = 0 | 2^(−1/2); 1/2; 1/3; 1/4·1/3·12 = 1; abs(0) = 0 < 1 and p divides 0 | holds; the source's absolute value has the same base exp(step) | none |
| 2.2 size | 2X²+2X+2; X − 12; 3a² − b; g = 0; S = ∅ | sums 6, 13, 4; g = 0 excludes the members of S (degree 0); integers of abs ≤ 2^g | holds | none |
| 2.3 (i)–(v) | 12; (12, 144) for g = 1, 2, 3, 4; y_l = 0; y_l ∈ S | X_l − c: degree 1, sum 2 ≤ 2. X_d − X_a + X_b: sum 3 ≤ 4. g = 4 at (12, 144): X₁ − 12 (sum 13 ≤ 16) and X₂ − X₁² have gradients (1, 0), (−24, 1), independent, so 𝒯 = 0; X₂ − 144 (sum 145) is not needed | holds | none |
| 2.4 | empty tuple; H < 0; X/4 − 3 at 12 | constant has no zero; heights log 4, log 3; 12/4 − 3 = 0 | holds | none |
| 2.5 (i), both directions | prime with a unit order; prime with none; infinite place; ι = ∅ | (⇐) minor = o_m(ξ_l − c·o_l) − o_l(ξ_m − c·o_m); abs(o_l) < 1 gives abs(o_l) ≤ 1/p ≤ exp(−step). (⇒) c = ξ_(l₀)/o_(l₀). Infinite: o = 0, c = 0. Empty: 0 ≤ ρ | holds | none |
| 2.5 (iii), (v) and Checks | (3, 9) at 3; (2, 4) at 2; 12; x = 0 | norm 1 and 3; ξ₁ ∈ (1/2)ℤ₂, ξ₂ ∈ ℤ₂ (the minor 2ξ₁ − ξ₂ follows); Λ_12 = (1/3)ℤ; Λ_0 = ℤ | holds | none |
| 2.6 | x_l·e_l; x = 12, u = 4; τ = ∅ | total length 0; least nonzero element of Λ_12 is 1/3, length −log 3 | holds | C01 (a letter) |
| 2.7 (i)–(iii) | y = 12; y = 0; ι = ∅; larger g | v ∈ 4ℤ, abs(v) ≤ 12e^(−η): rigid iff e^η > 3; larger g gives a smaller 𝒯 and more rigid points | holds | none |
| Layer 2 example | (12, 144), g = 2, 3 | v/y = (q/12, q/6); at 2: 4 ∣ q; at 3: q/4 ∈ ℤ₃, minor 0; box abs(q) ≤ 12e^(−η₁), 6e^(−η₂) | holds | none |
| 2.8, 2.9 | X = 0, 1, 2; s = 0, 1, 2; σ = 2 | σ₀ = 2, 16, 2^64; (2^(s+1))^s = 2^(s(s+1)), the source's scale; 16^20·3 ≤ 2^82; (v): 2·T₂(0) = 4 = T₂(1); 2^(s+1) as a size: 16 > 8 | holds | none |
| 3.1 𝒮, looking for a false instance | x_(j(t)) = 0; x_(j(t)) ∈ C; x = p prime with log p > ℓ/Q; τ = ∅; τ = ι over ℚ with a relation of size g | X_t, height 0. X_t − c, height ≤ λ ≤ B·ℓ/Q^κ ≤ ℓ/Q. For p > 2^g no relation of size g, so 𝒯 = ℚ and u = p gives (ii); for p ≤ 2^g, log p ≤ 2^(2^r)·log 2 ≤ ℓ/Q and X − p gives (i). A relation of size g has degree ≤ g ≤ κ and height ≤ g·log 2 ≤ ℓ/Q | no false instance found, so the hypothesis of Layers 5 and 6 is not visibly empty | none |
| 3.1 (a)–(d) | F = ℚ; ℚ(i) | bracket ≥ 1; 1 at ℚ; λ + (1+log 2)^κ + log 2 at ℚ(i) | holds | N01 (lettering) |
| 4.1 | k = 0; κ = 0; k = κ = 1; H = 0, 1/100, 1 | (2e^H+1)e^H ≤ 3e^(2H); C(κ+k, k) ≤ (κ+1)^k; κ < T needs k ≥ 1; (2H + 2H + H)·T; H = 1: 3e^4 ≈ 164 ≤ e^98 | holds | none |
| 4.2 | R = Y = 1; r = 0; r = 2, s = −2 | 2(4RY+2)+1 = 8RY+5 ≤ 13RY; eleven classes; e^(1/2) − 1 ≈ 0.649; ⌊8 log 1.1⌋ = 0, ⌊8 log 1.2⌋ = 1 | holds | none |
| 5.1 route | α = ∅; x_l = 0; #α = n − 3 | #M ≥ e^((n−1)L)(2n)^(−n); values ≤ 2^(#α)·e^(#α(2b+1)L); ratio ≥ e^(2L)/(4n)^n > 1; abs(v_l) ≤ n·(e^L/(2n)) = e^L/2; w/x = v since ξ vanishes where x does | holds | none |
| 5.1 use of 𝒮 | B = g = r = σ(s), λ = 0, C = ∅ | (8σ)^20(σ+1) ≤ σ^82 ≤ σ(s+8); Q^κ ≤ L ≤ σ(s)·L | hypotheses met | none |
| 5.2 | level s + 8; equal points; ι = ∅ | (σ₄+1)σ ≤ σ₄²; σ₄² + σ₄⁴ ≤ σ(s+8); heights ≤ (2σ+1)L; 2σ²+σ+2 < σ₄+1; abs(v_(j,l)) ≤ e^L·abs(y_j − y_0) ≤ e^(−η_l)·abs(y_j) | holds | none |
| 6.1 | κ = T₂(σ(s+16)), Q = 49(κ+1)^(k+1) | log₂ 49 < 6; κ(6+κ²) ≤ κ⁴ = T₂(σ(s+16)+2); L/Q ≥ 1; exponent 49(κ+1)^(k+1)·L/Q = L | holds | none |
| 6.2 | ι = ∅; y_l = 0 | 18σL ≤ L²/2 ≤ e^L for L ≥ 36σ; e^(η_l+2L) classes per coordinate, e^(#ι·L) per class | holds | none |
| 6.3 | η < 0 at y = 0; ι = ∅ | 3σ·(H/(3σ²)) = H/σ; e^(3σL₀) ≤ 2^(6σL₀) ≤ 2^(T₃(σ(s+26))); bound below 1 for very negative η | holds; η ≥ 0 is needed | none |

## Supplier citations

No section changed its supplier citations since round 1; they were opened again on main.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, 1.1, 1.2 | ArithmeticStatisticsPartI §0.7 | on main, heading 0.7 with the unit "Number fields ordered by discriminant" | yes: the finite-dimensional intermediate fields ℚ ⊆ K ⊆ A of a field A of characteristic 0; n/#Aut(K/ℚ) embedded representatives for A algebraically closed | none |
| Conventions | ArithmeticStatisticsPartIV §3.1 | on main, unit "Torsion count of class groups" under heading 3.1 | yes: h_m(K) for m ≥ 1 | used by no section, as the text now says |
| 1.1 | ArithmeticStatisticsPartV §3.9 | on main, unit "Malle invariants of a permutation group" under heading 3.9 | yes: ind(g) = #support(g) − #cycles(g) for g ∈ S_n, and invariance under conjugation | none |
| 1.2 | ArithmeticGaloisDuality §R02.3.1 | on main, the convention on `Algebra.IsUnramifiedIn` and the unit on Hermite's theorem under heading R02.3.1 | yes: finitely many L of degree at most n unramified outside a finite S | realised by `TauCeti.RestrictedRamification.finite_unramifiedOutside_of_finrank_le`, read at the pin: intermediate fields of any Ω over K |

All four suppliers are on main and earlier in the merge order. The dependency check prints `depcheck: 51 roadmaps, 178 edges, 0 problem(s)`, with no UPWARD, CYCLE or moved line. The section check prints `sections: 0 finding(s) against 3e7ef4e918c6 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.

The record for the planned supplier statement on places with the step normalisation names this roadmap, section 2.1, with no unit added to another roadmap. That is the rule for a completed supplier: GlobalNumberFields is a completed roadmap, and 2.1 says that the statement belongs with its layer on places, completions and the product formula. Section 2.1 contains everything the plan asked for (the absolute value as `adicAbv` with base p^(1/e), the order, the step, integrality, the comparison with N(𝔭)^(−ord), and restriction with order and step scaled by the relative ramification index). The README contains no gap.

## Verified sound

- 16 declarations read; 19 sections read (1.1, 1.2, 2.1–2.9, 3.1, 4.1, 4.2, 5.1, 5.2, 6.1–6.3), every line of the README and of `Suggested.lean`.
- 19 locator blocks verified in 23 of the 24 files of LSABC26 that the README cites (src/Lib/Elimination/Polynomial/Combination.lean, cited without a declaration, was not opened). Read in full beside the README: the statements of all eight theorems of src/New/Corollaries/FieldCount/RigidPoints.lean (same hypotheses and constants: T₂(σ(s+8)) and #α(2b+1)+2 < #τ; T₂(σ(s+16)) with σ(s+4)+1 points; T₃(σ(s+22)); e^(3·#ι·L); T₄(σ(s+26))), the short tangent theorem and its `variable` line in src/New/Vojta/TangentVectors/Main.lean, the norm, `logTangentNorm_le_iff`, `IsShort` and `HasShortFamily` in Defs.lean, `HasBoundedHeightRelation` and the grid lemma in src/Lib/Height/Hypersurface.lean, the tangent space, `PolySizeLE`, `smallPolysOver`, the places, `Place.ord`, `GrowthScale` with `slowest` and `polySameDim`, the classes lemma, the index, `unramifiedOutside`, and the error term (1 + log d)^κ + log of the root discriminant. The remaining cited declarations were found by name in the files the README names.
- One item round 1 left open is now settled: the source's set of constants is `Subring.logHouseBall ⊤ Λ`, defined in src/Lib/NumberField/House/Ball.lean as the elements of 𝓞_F whose house is at most exp Λ. That is the README's "algebraic integers of F whose houses are at most e^λ".
- The source's relation of bounded height bounds the heights of all coefficients, the README's and the Lean's those of the support; the two agree, since a zero coefficient has height 0 and a nonzero polynomial has a coefficient of height at least 0.
- 50 Checks and 6 worked examples recomputed; none false, none vacuous.
- 4 sibling citations checked (table above). 76 library names of the README resolved at the pins, and the statements of 48 of them read, among them `AlgHom.card`, `Height.logHeight₁_sub_le` (with the total weight times log 2), `Rat.logHeight₁_eq_log_max`, `MvPolynomial.eq_zero_of_eval_zero_at_prod_finset` (degree in each variable below the size of the finite set, over a domain), `Real.abs_exp_sub_one_le`, `Ideal.natAbs_pow_inertiaDeg`, `NumberField.exists_not_isUnramifiedIn`, `NumberField.not_dvd_discr_iff_isUnramifiedIn`, `NumberField.FinitePlace.relativeAbsValue_apply`, `…_algebraMap`, `NumberField.FinitePlace.isStandard_under_relativeAbsValue`, `AbsoluteValue.Place.eq_of_isEquiv`, `TauCeti.GlobalNumberFields.forall_normalizedAbsValue_inl_le_one_iff`, `Nat.tower`, `Nat.monotone_tower`. The file paths given for the Tau Ceti declarations are right.
- Ownership: main and the open roadmaps were searched by object (log tangent, short tangent, rigid point in this sense, growth scale in this sense, step normalisation, unramified outside m, relations of size). No second owner. The continuation and the third part named under Downstream consumers are packages on the board.
- Policy: no `set_option`, no `lemma`, no sorry'd data, no process narrative, no pull-request number, no machine path, no gap; every target has a locator by file and declaration; the pull request changes only the package folder.

## Not verifiable

- That 𝒮 is true. It is a hypothesis here; the source's proof was not read and not built. What was checked is that 𝒮 is the source's stated theorem, with an instance of its class hypothesis for every number field, and that no degenerate instance tried refutes it.
- Elaboration of `Suggested.lean`: no Lean command was run in this pass; the elaborated types of the file as it stands were compared.
- Whether the release named in maintainers' decision 1 carries the notions of this roadmap under other names: the 808 files of it held locally (591 of its project on abc, Roth, the subspace theorem and class groups) were searched for them and contain none; the release may hold files that were not at hand.

## Source issues

- none

## For the human reviewers

- Scope: the sole source is lsernau/abc-lean, an unrefereed rewriting of the release decision 1 names. The 808 locally held files of AndrewVSutherland/alpoge-anon-claude mention no tangent norm, rigid point or field unramified outside a set; its README lists a class-groups-and-fields statement.
- Scope: every theorem of Layers 5 and 6 assumes the proposition 𝒮 of 3.1; the README plans no proof of it and says no other roadmap does (`packages/EffectiveCountsOfNumberFieldsAndClassGroupTorsion/README.md`, Scope and ownership).
- Scope: the title names counts of number fields and class-group torsion; no target states either, and Layer 1 is used by no later section (README, Summary and the opening of Layer 1).
- Licence: LSABC26's README gives Apache-2.0, copyright Anthropic PBC (LSABC26 line 134). `Suggested.lean`'s `GrowthScale`, `rigidPoints`, `HasShortFamily`, `logTangentNorm` and `ShortTangentStatement` follow its src/Lib/Growth/Scale.lean and src/New (RigidPoints.lean, TangentVectors/Defs.lean and Main.lean).
- Licence: the titles of 4.1, 5.2, 6.1 and 6.3 and the worked examples on 12, (t, t²) and x_l·e_l are those of the source's docstrings (RigidPoints.lean, Tangent.lean, Defs.lean).
- Personal mathematics: the pull request's git author is CBirkbeck; the source names Luke Sernau and Alpöge et al.; no name matches.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "b81c9aa459f035ec53199533dbbb8b5894e1bd7f", "job": "RT-EffectiveCountsOfNumberFieldsAndClassGroupTorsion~2a", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x29"} -->
