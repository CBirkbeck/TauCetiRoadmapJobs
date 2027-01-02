<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/50466#issuecomment-8309912762 -->
Review (claude) of 9c948a9

Verdict: needs_changes

**Source independence:** 9 passages compared with 2 sources, none shared beyond two-word terms; largest share OAI26lib, 21 of 22 locators; contents compared with OAI26lib (its eight files): independent.

**Research link:** the part supplies the box and board toolkit for the collection's theorem on leading terms of L-functions of abelian varieties (OpenAI, 2026; README Summary); 2.4(b) is the half-line form of the Cauchy-equation results of Wright–Weigert (2019) and Ostrowski (1929) (WW19, Theorem 1).

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the tests of published and personal mathematics and of importance are met for OAI26lib, which carries all four headlines (files read). Field: mathematics. WW19, a comparison, is Found. Phys. 49 (2019) 594 (journal reference on its arXiv listing).

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

1. **F01** (P2) The Check of 3.7 says that with strict separation the splitting of 3.8(a) would not follow; it does, because the strict form of axiom (iv) implies the weak form

   An implementer who reads the second Check of 3.7 (line 312, "The separation must be weak … With strict separation (B_i⁺ < C_i⁻) axiom (iv) would say nothing about adjacent halves, and the splitting of 3.8(a) would not follow") will believe that the weak inequality in 3.7(b)(iv) carries information the strict one lacks, and will not know that a board may be constructed by checking strictly separated boxes only. The claim is false. Let W satisfy (i)–(iii) of 3.7(b) and (iv) only for B_i⁺ < C_i⁻, and let i ∈ D with B_i⁺ ≤ C_i⁻. If |B_i| = 0 then vol_D(B) = 0 and W(B) = ⊥ by (iii) and 2.5(a). Otherwise, for 0 < ε < |B_i| put B_ε = B[i↦[B_i⁻, B_i⁺ − ε]] and z = W(B) ⊓ W(C). Then z ⊓ W(B_ε) ≤ W(C) ⊓ W(B_ε) = ⊥ by the strict axiom, so μ(z) + μ(W(B_ε)) = μ(z ⊔ W(B_ε)) ≤ μ(W(B)) by 2.5(a) and (i), whence μ(z) ≤ ρ·(vol_D(B) − vol_D(B_ε)) = ρ·ε·vol_(D∖{i})(B). Letting ε → 0 gives μ(z) ≤ 0, so z = ⊥. On the Check's own instance, B_i = [0, 1] and C_i = [1, 2] with ρ = 1: μ(z) ≤ ε for every ε ∈ (0, 1), so the values of the adjacent halves meet in ⊥ and 3.8(a) follows as written.

   The smallest change is to replace the last sentence of that Check by a true one, for instance: "The strict form (B_i⁺ < C_i⁻) of axiom (iv) is equivalent to it: shrink the side B_i by ε, apply the strict form and the modular size, and let ε → 0; the weak form is stated because it is the one 3.8(a) applies to adjacent halves." and its opening words "The separation must be weak" by "The separation is stated weakly". The first sentence of the Check (the adjacent halves are separated and their Lebesgue values meet in ⊥) is true and stays. The author may wish to add the equivalence as a bullet of 3.7(c), since it halves the work of verifying a board; that is an offer, not a requirement.

2. **F02** (P2) The support action of 3.6 is not a gauge action over the zero ring, which is a ring without zero divisors

   The second Check of 3.6 (line 275) says that the support action, a·x = x for a ≠ 0 and 0·x = ⊥, "satisfies every axiom of (a)(ii) over a ring without zero divisors". The zero ring has no zero divisors (it is an instance of Mathlib `NoZeroDivisors`), and there 1 = 0, so 1·x = 0·x = ⊥, which contradicts the axiom 1·x = x as soon as L has an element other than ⊥: take L = {⊥ < ⊤} with μ(⊤) = 1. The same action is reused as the action of the Lebesgue board (first Check of 3.7, line 311, and the Examples of Layer 3, line 393), whose lattice is never trivial, so over the zero ring that example is not a board. Someone who formalises the example with the hypothesis as written proves a false statement.

   The smallest change: write "a nonzero ring without zero divisors" in the three places (the Check of 3.6, the Check of 3.7 and the Examples of Layer 3). With 1 ≠ 0 the axiom 1·x = x holds, and the other six axioms were checked as the Check says: (ab)·x uses that ab ≠ 0 exactly when a ≠ 0 and b ≠ 0, and (a + b)·x ≤ a·x ⊔ b·x uses that a + b ≠ 0 forces a ≠ 0 or b ≠ 0. The zero ring can then serve as a negative control: over it a gauge exists only on the one-element lattice, since x = 1·x = 0·x = ⊥.

**Summary.** The design is sound in its stated results: all twenty filed sections are carried with their hypotheses and statuses, every cited library declaration and supplier section resolves, and the sampled statements agree with the cited Lean development. Two Checks assert false mathematics and must be corrected: the Check of 3.7 that says the separation axiom "must be weak" (the strict form implies the weak one, so splitting does follow from it), and the support-action Check of 3.6, which fails over the zero ring. There are two small corrections and four format notes, none blocking.

## C01 — The comparison with WW19 in 2.4(b) misplaces the proof of Theorem 1 (ii)

In 2.4(b) (line 158) the text says that the proof of WW19, Theorem 1 (ii), "extends such a function to an additive function on ℝ and applies Ostrowski's theorem", and the References (line 764) and the manifest give the proof as pp. 3–5. In the version cited, the statement with conditions (i) and (ii) is on p. 3 (WW19 lines 96–102), the proof written out on pp. 4–5 is that of case (i), bounded above (WW19 lines 111–207), and case (ii) is proved in Appendix A, p. 14, by passing to −f and quoting case (i) (WW19 lines 585–588). The theorem on additive functions bounded above on a set of positive measure is attributed there to Ostrowski and to Kestelman together (WW19 lines 204–205), as the References entry already says.

A reader who opens p. 5 for the bounded-below case finds the other case. Say instead: "its case (i), bounded above, is proved on pp. 4–5 by extending the function to an additive function on ℝ and applying the theorem of Ostrowski and Kestelman; case (ii) follows in Appendix A, p. 14, by passing to −f", and give the locator as "Theorem 1 (ii), p. 3; proof of (i) pp. 4–5, of (ii) Appendix A, p. 14" in the References and the manifest. No stated result depends on the comparison.

## C02 — The later parts and the end-goal roadmap named in the Summary, the consumers and the scope exist nowhere yet, and the text speaks of them in the present tense

The Summary (line 3), the Downstream consumers (lines 706–708) and the last sentence of Scope and ownership (line 719, "which are the subject of its later parts") name SwitchesAndEquationsPreservingIntersectionLengthsPartII, PartV, PartVI, PartVII, four parts of other families and LeadingTermsOfLFunctionsOfAbelianVarieties. None of these is on main, among the open roadmap pull requests or among the board's packages (searched by name in all three). The names are the ones the filed text gives (board issue 50374, "Why it matters for the library"), so naming them is right; but "cite its sections by number" and "are the subject of its later parts" read as facts about existing texts. Say that these parts are planned ("the planned later parts … will cite its sections by number"; "which are the subject of the planned later parts").

## N01 — "The specification" in How to read the build is not explained

Line 20 numbers the sections "by the numbers 1–20 of the specification". A reader of the roadmap has no specification to consult; say "the sections keep one running number, 1–20, across the seven layers" or similar.

## N02 — The Check of 6.18(d) attributes a specific value to an existence statement

Line 633: "`exists_nat_gt` gives n = 4". It gives some n > 3; write "n = 4 serves, and s = 3/4".

## N03 — The last sentence of the sixth Check of 2.4 drops the standing bound

Line 189: "For D = ∅ the hypotheses of (d) are empty and f is arbitrary." The invariance and additivity hypotheses are empty; the sign or lower-bound hypothesis remains. Write "the invariance and additivity hypotheses are empty, and f is any function bounded below".

## N04 — The Needs line of 2.4 lists a declaration the route does not use

Line 180 lists Tau Ceti `Monotone.apply_eq_mul_of_map_add`, which 2.4(b) cites as an instance of its statement and the route never applies. The other sections put such items in a separate sentence ("The comparison … uses …"); do the same here.

## Questions for the author

- The supplier's Conventions fix intervals as `NonemptyInterval ℝ` "for every target" (IntervalArithmeticAndVerifiedEnclosures, Conventions). The planned §1.2 is stated over ordered monoids and groups, as the filed text asks, and says that the real case is the supplier's. Is one sentence wanted in the planned section saying that it is stated beyond that convention on purpose? I could not decide from the texts whether the supplier's convention line is meant to bind additions.

## Adversarial table

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1(a) cancellation, Check 2 | r = [0,3], s = [1,2], t = {0} | r⊔s = r⊔t = [0,3]; r+s = [1,5], r+t = [0,3]; [1,5] ⊄ [0,3] | true | none |
| 1.1(c)(iv), Check 4 | d a point, x = 1, B = C = [0,1] | y = max(0, 1−1) = 0, z = 1 ∈ [0,1] | true | none |
| Conventions, clamps | [0,1]⇂[3,4]; [5,6]⇂[3,4]; [0,5]⇂[1,2] | ([3,3])∧4 = {3}; ([5,6])∧4 = {4}; [1,5]∧2 = [1,2] | true | none |
| 1.2(b),(c), Check 1 | B = ([0,2],[0,3],{5}), D = {1,2}, T = {1}; D = ∅ | vol_D = 6, vol = 0, 2·3 = 6; vol_∅ = 1 | true | none |
| 1.3(b) item 5 | s = [0,4], r = 1 and r = 7 | 1 + 3 = 4; 4 + 0 = 4 | true | none |
| 1.3(b) item 8 | general endpoints; w = [0,1], u = {0}, v = {5} | lower: max(w⁻+v⁻, min(w⁺+v⁺, w⁻+u⁻)) ≥ max(w⁻+v⁻, min(w⁻+v⁺, w⁻+u⁻)); upper symmetric; instance {5} ⊊ [5,6] | true | none |
| 2.4(a) | a = 1, b = 0, c = 5 | hypothesis fails at n = 6 | true | none |
| 2.4(b) | g(x) = −x; route with h(x) ≠ 0 | h(nx − q) = n·h(x) since h(nx) = h(nx − q) + h(q), h(q) = 0; q = ⌊m(nx − a)⌋/m lies in [nx − b, nx − a] when m(b − a) > 1 | true | none |
| 2.4(d), Check 2 | f = vol_(D∪{j}), unit sides in D, B_j = [0,2] | f(B) = 2; f(mix_D(□(1),B)) = 2; f(□(1))·vol_D(B) = 1 | true; congruence needed | none |
| 2.4(d) at D = ∅; cube | D = ∅; x = −1 | f(B) = f(B)·1; vol_D(□(−1)) = 0^|D|, 1 at D = ∅ | true | N03 |
| 2.4(e), Check 6 | D ≠ ∅, m < 0 | c·v ≥ m for all v ≥ 0 forces c ≥ 0 | true | none |
| 2.21(a),(b), Checks | three lines in 𝔽₂²; three lines in a plane of K³, y = K³; s = ∅ | dim join 2 < 3; Σ = 3 = dim y, join = P ≠ y; μ(y) ≤ 0 ⇒ y = ⊥ | true | none |
| 2.5(b), Check 2 | x = z = ℓ₁, y = ℓ₂, t = ℓ₁ and t = ℓ₃ | ℓ₁ = ℓ₁; ℓ₁ ⊓ 𝔽₂² = ℓ₁ ≠ 0 = ℓ₁ ⊓ ℓ₃ | true | none |
| 2.5 setting, Check 1 | V infinite-dimensional, μ = 0 off F | x < y ∈ F ⇒ x ∈ F, so strictness only on F | true | none |
| 3.6 Check 2 (support action) | ℤ/6ℤ; zero ring with L = {⊥ < ⊤} | (2·3)·x = ⊥ ≠ x = 2·(3·x); zero ring: 1·⊤ = 0·⊤ = ⊥ ≠ ⊤ | false at the zero ring | R02 |
| 3.6 Check 3 | projection onto ℓ₁ along ℓ₂, third line ℓ₃ | a(ℓ₁ ⊓ ℓ₃) = 0; a(ℓ₁) ⊓ a(ℓ₃) = ℓ₁ | true | none |
| 3.7(a) comparison | D = ∅; B_i = {0}, C_i = [−1,1] | D = ∅: not separated, products both everything; degenerate: ∅ and (−1,1) disjoint, 0 ≤ −1 and 1 ≤ 0 fail | true | none |
| 3.7 Check 2 (strict separation) | B_i = [0,1], C_i = [1,2], strict axiom only | μ(W(B) ⊓ W(C)) ≤ ρ·ε for all ε ∈ (0,1), so the meet is ⊥ | Check false | R01 |
| 3.8(c) | u = ∅; u a singleton, B, C disjoint at i ∈ D | W(B) ⊓ ⊥ = ⊥; C⇂B has a point side, both sides ⊥ | true | none |
| 3.8(c2) Check | three lines of k² | ℓ₁ ⊓ (ℓ₂ ⊔ ℓ₃) = ℓ₁; join of meets 0 | true | none |
| 3.9(a),(b) | u = ∅; ρ = 0; C₁ = C₂ = B; B = [0,2] cut at 1 | 0 = 0; all values ⊥; W(B) ⊓ W(B) ≠ ⊥ so hypothesis fails; 2 ≤ 1 + 1 | true | none |
| 3.10(a),(b) | s = ∅ with D ≠ ∅ and with D = ∅; Check 1; Check 3 | s = ∅, D ≠ ∅: hypothesis forces a point side, W(B) = ⊥; D = ∅: hypothesis false; E₁ = ([0,1],{5}): W(B) = W(E₁); x = 1 ∈ [0,1] closed | true | none |
| 4.11(b) | P = ℕ, F(p) = {0..p}, T(X) = X + 1 | T(F(p)) = {1..p+1} ⊆ F(p+1); T² ⊆ F(p+2) | true | none |
| 4.11(c),(d) | a = 0 with shift pt(x); shifts [0,2], [1,3] | 0·W(B) = ⊥ ≠ W(B + pt(x)) if ρ·vol_D(B) > 0; [0,2]⇂[1,3] = [1,2] | true | none |
| 4.12(a) | T = D; T = ∅ | density ρ·vol_∅(F) = ρ, W(mix_D(B,F)) = W(B); constant W(F), μ = ρ·vol_D(F)·1 | true | none |
| 5.13(b),(c), Checks | r = ℓ − ℓ, U = {ℓ}; r = ℓ − 1 with ℓ², 1; ℓ₁ℓ₂ + ℓ₁ | vars ∅ but support tested on U; ℓ² − 1 ≠ ℓ − 1; image ℓ₁ | true | none |
| 5.14(a), Check 1 | A = 𝔽₂, ℤ, zero ring | 2 invertible in ℚ, not in 𝔽₂ or ℤ; zero ring admits φ | true | none |
| 5.15(a)–(d), Checks | inverse equations; no equations; shifts on k^ℕ | λ(i,a)λ(i,−a) ~ 1 ⇒ λ(i,a) certified by the factor rule; λ ↦ −1 is a quotient point with λ ≠ 1; fg = 1 in a domain ⇒ f ∈ ℚ^×; LR = 1, L not invertible | true | none |
| 6.16(a), Check 3 | "constant or all sides ≥ 1" on ℚ[ℝ^d], d ≠ ∅ | five axioms hold (product: constant·x keeps sides ≥ 1); boxes [0,1]^d, [1,2]^d clamp to points | true | none |
| 6.16(b) | N = 0 | loc₀ = 0, z = 1 is a translation system | true | none |
| 6.17(d) | s = [0,1], N = 2; N = 0; x = −1/2, N = 1 | R = {0,1,2}, 3 ≤ 4; R₀ = {0}, 1 ≤ 2; ⌊−1/2⌋ = −1, x ∈ [−1,0] | true | none |
| 6.17(d) general | count bound | ⌊Ns⁺⌋ − ⌊Ns⁻⌋ + 1 ≤ Ns⁺ − (Ns⁻ − 1) + 1 = N|s| + 2 | true | none |
| 6.17(e),(f) | D = ∅; N = 1, m = 1 window | one address, T(B) = B; sides (−1, 2), floors −1, 0, 1 | true | none |
| 6.18(c) headline | n = 0, D ≠ ∅; n = 2, D = {1,2}, s = 1; s = 0 | both ⊥; four squares, volume 4 = 4·1; all values ⊥ | true | N02 |
| 6.19(b)(1),(5) Checks | B_i = [0,1], η = 1/2 and η = 1; z = 1/2, z = 1 | side {1/2}, margins 1/2 ≤ 1/2; side {1}, 1 ≤ 0 fails; [1/2,3/4] meets B; [1,5/4] after B | true | none |
| 7.20(b) | c(2,(3,−1)); K = ∅ | 2·3·0 = 0; max(h,0) | true | none |
| Planned IntervalArithmeticAndVerifiedEnclosures §1.2 | ℝ; {0,1} with 1 + 1 = 1 | [2,4] ⊆ [1,5] gives [2,3] ⊆ [1,4]; {1} ⊆ {1} but {0} ⊄ {1}; hull lengths 3 = 1 + 2 and 3 ≠ 2 | true | none |

## Verified sound

- **Principles.** No route-specific shortcut: the general forms 2.4(b) and (e), 4.11(b), 5.13(d)–5.15(e) and 6.17(f) are stated beside the filed ones. No re-planned roadmap, no algorithm. Supply is one-directional; the dependency check printed: `candidate: SwitchesAndEquationsPreservingIntersectionLengths is not in the merge order yet; checked as if placed after ContinuousRankLatticesAndFiltrationsPartIII (the intake inserts it when its design is accepted)` and `depcheck: 158 roadmaps, 1111 edges, 0 problem(s)`. The section check printed `sections: 0 finding(s)` against main at c36cd47, reading ContinuousRankLatticesAndFiltrationsPartIII at the head 3852316 of the open pull request that adds it.
- **Sources, the seeded sample (15 targets).** 1.1, 1.2, 1.3, 2.4, 2.21, 2.5, 3.8, 3.9, 3.10, 4.11, 4.12, 5.13, 5.14, 5.15, 6.16, 6.17 were read against the eight files of OAI26lib at commit a2bbc6f. Every declaration name in the 21 locator lines was found in the file it is cited from. Statements and hypotheses agree: Gauge and Board (Board.lean lines 17–48), Bounds and its rules (lines 53, 168–194), freeze (lines 201–230), Model (lines 61–65, 237–256); lePart, gePart, clipInto and their lemmas, W_split to W_cover_volume, mass_linear to mass_eq (Split.lean lines 33–437); W_avoid_one, W_cover_open, W_cover, Bounds.clip, inv, zpow (OpsCover.lean); Presentation, Live, EqLive, Relates, mask (Presentation.lean lines 21–61); UnitCert, UnitCert.eval, Points (Axis.lean lines 25–75); Filtration, loc, Step, W_tiles, W_tile_sep, W_window (Cells.lean lines 31–38, 95–129, 392–417). The source's nonnegative forms of 2.4(b)–(d) are as the Status of 2.4 says. None of the eight files contains `sorry`, `axiom` or `admit`. WW19, Theorem 1 (ii) is on p. 3 as cited (C01 for its proof).
- **Library declarations at the pins (143 backticked names resolved).** All exist. Opened: `Finset.SupIndep.map_finset_sup` (TauCeti/Order/Disjoint.lean: lattice with ⊥, additive commutative monoid, φ ⊥ = 0, disjoint binary joins to sums); `Monotone.apply_eq_mul_of_map_add` (TauCeti/Basic/NNReal/MonotoneAdditive.lean: monotone additive ℝ≥0 → ℝ); `MvPolynomial.restrictVars`, `restrictVars_eq_self_iff` (TauCeti/Algebra/MvPolynomial/Supported.lean); `TauCeti.box` (TauCeti/Numerics/Interval/Box.lean); `NonemptyInterval.coe_add`, `add_mem_add`, `add_le_add` (TauCeti/Algebra/Order/Interval/Pointwise.lean, additive forms of `coe_mul`, `mul_mem_mul`, `mul_le_mul`); `Set.Icc_add_Icc_of_semilatticeSup` (TauCeti/Algebra/Order/Group/Pointwise/Interval.lean); Mathlib `NonemptyInterval.length` (needs an additive commutative group with a partial order and `IsOrderedAddMonoid`, as the planned §1.2(b) assumes), `fst_sup`, `snd_sup` (need a lattice, as (c) assumes), `IsOrderedCancelMonoid` (a preorder suffices, as (a) assumes), `Pi.isOrderedCancelMonoid`, `BoxIntegral.unitPartition.box` (needs N ≠ 0, as 6.17(c) says), and the additive forms `Function.support_subset_iff'`, `min_add_max`, `MeasureTheory.measure_preimage_add`, `MeasureTheory.Measure.pi.isAddLeftInvariant`, `Set.add_subset_iff_left`.
- **Duplication audit.** The pins have no `IsOrderedCancelAddMonoid` instance on `NonemptyInterval`, no monotonicity of `NonemptyInterval.length` and no hull-length lemma; no roadmap on main or open states them, nor the rigidity on supremum-independent families, nor a translation-invariant additive content on boxes, nor boards (searched by object). `BoxIntegral` and Lebesgue measure are comparisons only and are listed so.
- Overlap check: read ObstructionToMixing, ObstructionToMixingPartII, ExtractionOfGaussianFlagsPartIV, SquaredRectanglesAndElectricalNetworks; nothing shared (the rectangles of ObstructionToMixingPartII are pairs of centres and widths with no sign condition, another object).
- **Suppliers.** ContinuousRankLatticesAndFiltrationsPartIII, at its open head: the Conventions define isotone and positive valuations; §2.3(a), (b), (d) state nonnegativity, binary and finite subadditivity and disjoint additivity for an isotone valuation with val(⊥) = 0; §3.1(a) states the rigidity and the ⊥ clause; §3.2 states the modular law from strict increase on an interval. Each covers its use in 2.21 and 2.5. IntervalArithmeticAndVerifiedEnclosures is on main, its Layer 1 holds the single unit 1.1, and the planned section is listed under it as one the package adds.
- **Planned additions.** `interval-cancellation-and-width`: general, supplier on main, belongs to its Layer 1, stated nowhere else, listed in the supplier contracts; its three statements and three Checks were recomputed (table). `positive-valuation-rigidity-on-independent-families`: its owner is still a pull request, and 2.21 states it in a section of its own that says where it belongs. Both gap tokens of the plan have a `gaps` entry.
- **Completeness.** 21 sections, each with a Needs line, a status and a locator; the plan's 33 targets have no cyclic prerequisite. No backticked name is presented as this roadmap's own. No machine path, pull-request number or LaTeX delimiter in the README.
- **Arrangement.** Layers 1–7 draw on the source files as 1 ↔ Box, Split, OpsCover; 2 ↔ Split, Board; 3 ↔ Board, Cubes, Split, OpsCover; 4 ↔ Board, OpsCover; 5 ↔ Presentation, Board, Axis; 6 ↔ Cells, Cubes; 7 ↔ Axis: no one-to-one run.
- Downstream use: point letters act as translations (5.15(d)), 7 clauses: presentation → 5.13(a); point letters → 5.15(c); model → 5.14(a); board and gauge → 3.7(b), 3.6(a); unit → Mathlib `IsUnit`; B + e_i({a}) → 1.1(b); equality of values → 4.11(c).
- Downstream use: tiling of a board value (6.17(e)(1), (f)(1)), 5 clauses: board on D → 3.7(b); mesh N > 0 → Conventions; index set R_N(B) → 6.17(c); clamp into a tile → 1.3(a), 6.17(c); finite join → Mathlib `Finset.sup`.
- Downstream use: the meet formula (3.8(c)), 4 clauses: board → 3.7(b); finite family → Mathlib `Finset`; clamp C⇂B → 1.3(a); modular law → 2.5(b) through ContinuousRankLatticesAndFiltrationsPartIII §3.2.
- Filed text: 20 sections compared; departures: none. (The filed addition to ContinuousRankLatticesAndFiltrationsPartIII §3.1 is carried as 2.21 of this roadmap because that roadmap is still a pull request; the filed additions for IntervalArithmeticAndVerifiedEnclosures are carried as the planned §1.2; filed §1(c)(iii) is carried as a citation of Tau Ceti `NonemptyInterval.coe_add`.)
- Source independence: 9 passages compared with 2 sources, none shared beyond two-word terms; largest share OAI26lib, 21 of 22 locators; contents compared with OAI26lib (its eight files): independent.
- Research link: the part supplies the box and board toolkit for the collection's theorem on leading terms of L-functions of abelian varieties (OpenAI, 2026; README Summary); 2.4(b) is the half-line form of the Cauchy-equation results of Wright–Weigert (2019) and Ostrowski (1929) (WW19, Theorem 1).
- Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the tests of published and personal mathematics and of importance are met for OAI26lib, which carries all four headlines (files read). Field: mathematics. WW19, a comparison, is Found. Phys. 49 (2019) 594 (journal reference on its arXiv listing).

## Not verifiable

- The cited Lean development was read as text and not built; "proved in the collection's Lean development" rests on closed declarations with no `sorry` in the eight files.
- This lane does not elaborate Lean, and a design has no `Suggested.lean`; no statement was elaborated.
- The consumer roadmaps and the end-goal roadmap exist in no text I could open (C02), so what they take from this part was not checked.
- The publisher's page of WW19 was not opened; the journal reference is the one on its arXiv listing.
- Automatic checks set aside as false positives: the name `Set.add_subset_iff_left` does not occur literally in the pinned sources because it is generated by `to_additive` from `Set.mul_subset_iff_left` (Mathlib/Algebra/Group/Action/Pointwise/Set/Basic.lean).

## Source issues

- none

## For the human reviewers

- Licence: the plan's proposed Lean names reuse several declaration names of openai/math (volOn, Gauge, Board, Model, Presentation, UnitCert, freeze, W_split; Ops/Box.lean, Board.lean, Axis.lean, Split.lean); the filed text reports Apache-2.0 for that repository.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "9c948a9edaf8a1043c08eaf7a615e01d51bcafad", "job": "REV-DESIGN-SwitchesAndEquationsPreservingIntersectionLengths", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
