<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43682#issuecomment-7991270479 -->
Red team round 2 pass b (claude) of 178ccc5

Verdict: needs_changes

> [!WARNING]
> **Possibly out of scope.** Field: linear and commutative algebra, mathematics. Sources: OAI26lib (formal repository) and OAI26TCD (OpenAI Math Release preprint, 2026, not refereed), both read; decision 1 covers what that development carries: extraction for infinite fields, common complements for infinite fields, staircases for bounded antitone cutoffs, transport for equal finite dimensions. The forms for #k ≥ 2d, #I < #K, every κ and isomorphic targets are this roadmap's, routed through pinned Mathlib, with no refereed source. No source author matches the pull request's author.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 13 passages compared with 2 sources (8 against OAI26TCD Section 11: Definitions 11.1, 11.4, 11.5, Proposition 11.3, Lemma 11.6(i) and (ii), the remark after Definition 11.5 and the opening of the section; 5 docstrings of OAI26lib in Proof.lean, Codes.lean and Corner.lean against 6.2, 6.4, 3.5 and the module docstring), none shared beyond formulas and the words "memory" and "spectators"; largest share OAI26lib, 28 of 35 locators; contents compared with OAI26lib's ten modules: independent (Layer 1 draws on Frame.lean and Near.lean, Codes.lean is split over Layers 2, 3, 4 and 6, Extension.lean and Sum.lean over Layers 4 and 5; the order 2 → 3 → 4 → 5 → 6 is forced by the needs of 3.2, 4.2, 5.2, 5.7 and 6.4).

**Research link:** the extraction theorem is the linear-algebra form of Section 11 (Proposition 11.3, Definitions 11.4–11.5, Lemma 11.6) of OpenAI (2026), *The Tate conjecture for divisors in positive characteristic*, an unrefereed preprint, whose formal library uses it for the compression of jets. Rests on the README Summary and on OAI26TCD pp. 52–56 as read.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The Check "The bound is not sharp" of 1.1 says that a vector space over K is not the union of #K or fewer proper subspaces, which is false for every infinite K

   A reader takes from this sentence a general avoidance statement with the bound #K, and an implementer who formalises the Check as written proves something false. The plane ℚ² is the union of its lines through the origin, and there are countably many of them, that is #ℚ of them; likewise K^(ℕ) is the union of the countably many subspaces K^n for every countable K. The argument that follows in the Check (line 83) shows where it stops: it needs a cover with no redundant member, which a finite cover always contains, and it ends with "at least #K + 1 members", which contradicts "#K or fewer" only when #K is finite, since #K + 1 = #K for an infinite cardinal. What the Check is used for is true: I is finite in 1.1, a vector space is not the union of finitely many proper subspaces when their number is at most #K, and so #I ≤ #K suffices.

   The smallest change is to the "because" clause and to the first words of the argument: "because a vector space over K is not the union of finitely many proper subspaces when their number is at most #K. Indeed, a finite cover contains one in which no member is redundant; in it take u …". Tested on the instances: ℚ² with its countably many lines is no longer contradicted (the cover is not finite); 𝔽₂² with three lines has 3 > 2 members, as the count #K + 1 = 3 requires; 𝔽₃² needs 4 lines (three cover 1 + 3·2 = 7 of 9 vectors).

**Summary.** Possibly out of scope: extraction for #k ≥ 2d, common complements for #I < #K, staircases for every κ and the widened 1.2 are not in the formal development the maintainers' decision covers. One finding (P2): the Check of 1.1 that the last repair rewrote now asserts a general fact about covers by subspaces that is false over every infinite field. Nothing else blocks: the seven items of round 1 are repaired, every statement, Check and worked number I recomputed holds, the eleven Lean theorems say what the README says, and the filed text is carried without departure. Two small corrections and one format note besides.

Source independence: 13 passages compared with 2 sources (8 against OAI26TCD Section 11: Definitions 11.1, 11.4, 11.5, Proposition 11.3, Lemma 11.6(i) and (ii), the remark after Definition 11.5 and the opening of the section; 5 docstrings of OAI26lib in Proof.lean, Codes.lean and Corner.lean against 6.2, 6.4, 3.5 and the module docstring), none shared beyond formulas and the words "memory" and "spectators"; largest share OAI26lib, 28 of 35 locators; contents compared with OAI26lib's ten modules: independent (Layer 1 draws on Frame.lean and Near.lean, Codes.lean is split over Layers 2, 3, 4 and 6, Extension.lean and Sum.lean over Layers 4 and 5; the order 2 → 3 → 4 → 5 → 6 is forced by the needs of 3.2, 4.2, 5.2, 5.7 and 6.4).

Research link: the extraction theorem is the linear-algebra form of Section 11 (Proposition 11.3, Definitions 11.4–11.5, Lemma 11.6) of OpenAI (2026), *The Tate conjecture for divisors in positive characteristic*, an unrefereed preprint, whose formal library uses it for the compression of jets. Rests on the README Summary and on OAI26TCD pp. 52–56 as read.

Scope: POSSIBLY OUT OF SCOPE — Field: linear and commutative algebra, mathematics. Sources: OAI26lib (formal repository) and OAI26TCD (OpenAI Math Release preprint, 2026, not refereed), both read; decision 1 covers what that development carries: extraction for infinite fields, common complements for infinite fields, staircases for bounded antitone cutoffs, transport for equal finite dimensions. The forms for #k ≥ 2d, #I < #K, every κ and isomorphic targets are this roadmap's, routed through pinned Mathlib, with no refereed source. No source author matches the pull request's author.

## Earlier findings, one by one

Round 1 had no finding; its two passes raised four small corrections and three distinct format notes. Each is checked at this head.

| item of round 1 | repaired passage at this head | status |
|---|---|---|
| pass a, C01 (one isomorphism of 6.1 is already in Part I §1.1) | 6.1, second item: "(RankTestsAndBlockApproximation §1.1 for families of two: products of termwise isomorphic families are isomorphic)"; Scope and ownership: "which, of these, states only the compatibility of ≅ with products". Part I §1.1 at its open head has "Products of termwise isomorphic families are isomorphic" under Prove | repaired |
| pass a, C02 (the bound #I < #K is not sharp, and the Check credited the wrong reason) | 1.1, Check "The bound is not sharp": "In general #I ≤ #K suffices, because a vector space over K is not the union of #K or fewer proper subspaces. …" | repaired for finite fields; the new "because" clause is false for infinite K: S01 |
| passes a and b, N01 (the Check of 2.3 at r = 0) | 2.3: "for every r, but for r ≥ 1 its J/𝔪J = 0 has dimension 0, not r" | repaired |
| pass a, N02 (a kernel is not O(…)) | comparison table, row Frames: "whose kernel has dimension O((d/P)N)"; Proposition 11.3, p. 54 says the same (OAI26TCD line 2718) | repaired |
| pass b, C01 (the Tau Ceti lemma was not a case of 1.2) | 1.2: "where X and Y are isomorphic and α(Z) is finite-dimensional … In particular, this holds when X and Y are finite-dimensional of the same dimension"; new Check with the shift of k^(ℕ). At the pin `TauCeti.exists_linearEquiv_comp_eq_of_injective` asks only `[FiniteDimensional K U]`, and `Submodule.exists_linearEquiv_restrict_eq` only `[FiniteDimensional K W]` | repaired; the widened statement was recomputed (table below) and is true |
| pass b, C02 (the two-map form at the pin) | after the route of 1.1: "In the form of maps, for two surjective maps onto one space W, it is Tau Ceti `LinearMap.exists_injective_comp_of_surjective`"; the same in the Tau Ceti contract and under Scope and ownership. The declaration is in `TauCeti/LinearAlgebra/Submodule/CommonComplement.lean` with `[DivisionRing K]` and `[FiniteDimensional K V]` | repaired |
| pass b, N02 (Checks using sections their needs lines omit) | 3.1: "*Needs:* 2.4 (for the last Check only)"; 3.4: "2.4 and 3.2 (for the first Check only)"; the Layer 3 Dependencies say the same. The section check still gives 0 findings | repaired |

## C01 — 6.2(c) and the one-copy case of 6.3 use t^I ≅ t for I a point, which neither 6.1 nor RankTestsAndBlockApproximation §1.1 states

An implementer of 6.2(c) ("Take I a point") must pass from u × x to v^I × x, and so needs v^I ≅ v for a one-point I; in 6.3 the one-summand case of 5.7(b) likewise gives a tuple isomorphic to the product of the one-member family, not to the tuple of F itself. The list of 6.1 (line 690) has t × 0 ≅ t, commutativity, associativity and t^(I ⊔ J) ≅ t^I × t^J, and Part I §1.1 has (t^J)^I ≅ t^K; neither gives t^(point) ≅ t. (The library's Proof.lean avoids the need by taking the product over a one-point type as it comes from its direct-sum lemma.) Adding "t^I ≅ t for I a point (Mathlib `LinearEquiv.funUnique`)" to the first item of 6.1 closes it.

## C02 — The row "Comparison of tuples" of the comparison table says "with errors on a common subspace", where Definition 11.5 has errors that vanish on it

As written (line 840) the row reads as if the errors were confined to a subspace of small codimension, the opposite of the manuscript's condition: Definition 11.5 (p. 55) asks for additive errors vanishing on a common subspace of codimension at most a constant times Nd³/P (OAI26TCD lines 2760–2761). "with errors vanishing on a common subspace of codimension O(Nd³/P)" says it.

## N01 — The Check "One copy" of 3.5 says that (agree) gives the same conclusion; that needs D to be good of rank r, which is 4.4. It is used by the Check only; say so on the needs line of 3.5, as 3.1 and 3.4 now do.

## Supplier citations of the sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | GroebnerGeometry §1.2 | yes, on main (`### 1.2 Normal forms and the standard-monomial basis`) | yes: the standard monomials give the basis `MonomialOrder.IsGroebnerBasis.basisQuotient` for a Gröbner basis with unit leading coefficients | over a field the ideal itself qualifies by `MonomialOrder.isGroebnerBasis_self`; both opened at the pin |
| 2.3 | DeformationAndDerivedPatchingAlgebra Layer 7 | layer on main, last unit §7.10; the section used is the unit `packages/RankTestsAndBlockApproximationPartII/additions/length-test-for-freeness.md`, id 7.11 | yes: the bound, equality exactly for a basis, the local form with "every family lifting a basis is a basis", the algebra form | the layer form of the line was settled before round 1 as not actionable before the port; the reason holds |
| 2.4 | ZeroDimensionalIdeals Layer 2 | layer on main, last unit §2.4; the section used is the unit `packages/RankTestsAndBlockApproximationPartII/additions/monomial-ideals-of-truncated-polynomial-rings.md`, id 2.5 | yes: box basis, the test by x^(e−1−a), dim F/𝔞F = ρ·#N(𝔞) on free modules | as above |
| 2.5 | DeformationAndDerivedPatchingAlgebra Layer 7 | as for 2.3 | yes: n generators with length(M) = n·length(A) form a basis | as above |
| 3.4 | RankTestsAndBlockApproximation §1.1 | yes, at the head of its open pull request (`### 1.1 Tuples, maps and short exact sequences`) | yes: tuples on an alphabet with their operators | |
| 3.5 | RankTestsAndBlockApproximation §§1.1–1.3 | yes (`### 1.2 Nearness`, `### 1.3 Approximability over a repertoire`) | yes: products, δ-nearness, repertoires, approximability with its five rules | |
| 5.4, 5.5, 5.7 | RankTestsAndBlockApproximation §1.1 | yes | yes: maps, isomorphisms, short exact sequences and finite products of tuples | |
| 5.6 | RankTestsAndBlockApproximation §1.2 | yes | yes: the definition of δ-near; δ ≥ 1 with S = 0 is its Check "Large error" | |
| 6.1 | RankTestsAndBlockApproximation §§1.1 and 1.2 | yes | yes: termwise isomorphic families have isomorphic products; isomorphic tuples are 0-near; composition adds the errors | C01 |
| 6.2 | RankTestsAndBlockApproximation §§1.1 and 1.3 | yes | yes: the splitting rule, descent from nonempty copies, passage to isomorphic tuples | C01 |
| 6.4 | RankTestsAndBlockApproximation §§1.2 and 1.3 | yes | yes: the near rule with every error e′ ≥ e + δ | |
| 6.5 | RankTestsAndBlockApproximation §§1.2 and 1.3 | yes | yes: symmetry of nearness (a Prove item of §1.2), the product, near and copies rules; the zero tuple approximable with every error (Check "Empty product") | |

The remark of 2.2 names DeformationAndDerivedPatchingAlgebra §7.5; on main that section says that across a nilpotent ideal arbitrary lifted residue generators span, with no finite Nakayama hypothesis. The consumer notes agree with the consumers as they stand: TwistedBundlesAndHermitianPencilsPartIV, at the head of its open pull request, lists §§2.1, 3.1–3.5, 4.1–4.4, 6.4 and 6.5 of this roadmap in its supplier contracts; the design of TwistedBundlesAndHermitianPencilsPartV cites §§4.1–4.4 and 6.4; RankGapsOnThickCrossesPartII has `### 15.2 Frames, letters and compressed carriers` and `### 15.3 Bounded exponent`; DivisorClassesOnSurfacesOverFiniteFields has `### 8.2 Crosses, corners, frames and letters` and J7 in `### 8.4`.

## Dependency and section checks

```
depcheck: 93 roadmaps, 390 edges, 0 problem(s)
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RankTestsAndBlockApproximation (pull request 7661 at 1531293)
sections: 0 finding(s) against 03ac9faff584 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD, CYCLE, UNRESOLVED or HELD line.

## The pass: declarations and targets, with the values computed

Lean context: every declaration carries its own binders (`{k : Type} [Field k]`, `{d : ℕ}`, `{q : Setup d}`); `Setup` holds `2 ≤ d`, `0 < h`, `0 < N` and the two bounds as fields, so they are in scope wherever a setup is. The instances below are new to this round where round 1 had already computed the README's own.

| statement (README; Lean) | instances tried | values on each side | result | change |
|---|---|---|---|---|
| 1.1; `exists_submodule_forall_bijective` | I = ∅; n = 0; 𝔽₃² with its 4 lines and with 3 of them; route step j → j + 1 | I = ∅: hypothesis `0 < ENat.card K` holds, conclusion empty. n = 0: U = 0. 𝔽₃², 4 lines: #I = 4 > 3, they cover 1 + 4·2 = 9 vectors, no complement. 3 lines: 3 < 3 fails although the fourth line is a common complement. y ∉ f_i⁻¹(f_i U_j) ⊇ U_j gives dim U_(j+1) = j + 1 only for I ≠ ∅, which the route treats apart | holds | none |
| 1.1, Check "The bound is not sharp" | ℚ² with all lines through 0; K^(ℕ) = ⋃ K^n for K countable; 𝔽₂² | ℵ₀ = #ℚ proper subspaces cover ℚ²; ℵ₀ = #K cover K^(ℕ); the count gives "≥ #K + 1 = #K" members, no contradiction | the "because" clause is false for infinite K | S01 |
| 1.2 | Z = k², X = Y = k, α = first coordinate, β = 2α (char ≠ 2), and β = second coordinate; Z = X = Y = k^(ℕ), α = id, β = shift; Z = k, X = Y = k^(ℕ), α = e_0, β = e_3 | u = 2; kernels differ, hypothesis fails and no u exists; u = β forced, misses e_0; g = swap of e_0, e_3, u(α z) = z e_3. Complements of two subspaces of one finite dimension have equal (possibly infinite) dimension, which is what the pinned extension lemma uses | holds as widened | none |
| 2.1 ring and laws | A_(3,2); m = 0 | basis 1, x, x², t, xt, x²t, dimension 6; (x, t)⁴ = 0 since i + j ≥ 4 forces i ≥ 3 or j ≥ 2; x⁰ = 1 = 0 forces J = 0 | holds | none |
| 2.2 | A_(3,2), f(1) = 1 and f(1) = t | bijection k⁶ → A; image span{t, xt, x²t} ≠ A, and sq_1 ∘ f = 0 | holds | none |
| 2.3(a); `Corner.Size.synth_bijective` | r = 0; A_(3,2)² | J = 0, head 0 = r, synth 0 → 0; dim 12 = 2·3·2, head 2, source of syn has dimension 6·2 | holds | none |
| 2.3(b) | A_(3,2), z with 1 at (1, 0) | syn = x; the opposite monomial of (1, 0) is xt, and xt·x = x²t ≠ 0, in agreement with z_(1,0) ≠ 0; the opposite monomial of (2, 1) is 1, which does not kill x although z_(2,1) = 0, so only the stated direction holds | holds | none |
| 2.4(a); `hull`, `Corner.Size.stair_spec` | A_(3,2), κ = (5, 1, 3) | hull = (2, 1, 1), sum 4; I_κ = (t⁵, xt, x²t³) = (xt), box monomials outside: 1, t, x, x², four of them; test monomials x²t, x², xt, t kill xt and x²t and no other box monomial combination (t·x = xt ≠ 0) | holds; `j < hull B κ i ≤ B` keeps `B - 1 - j` a true difference | none |
| 2.4(b); `Corner.Size.tail_spec` | A_(2,3), n = 2; n = 5 | tail_2 = t²J, quotient 1, t, x, xt: 4 = 1·min(2,2)·min(2,3); n = 5: tail 0, 6 = 1·2·3 | holds | none |
| 2.5 | A_(4,2), P = 2, (a, b) = (2, 1), V = span{1, x, t, xt} | tail_2 = x²J (t² = 0), V maps onto J/x²J; x^(2i)·V for i = 0, 1 fills the box, 8 = 2·1·4 | holds | none |
| 3.1; `Setup`, `Setup.Allowed` | d = 3, c = 1, h = 2, L = 24, N = 2 | least b = 6·145·2 = 1740, P = 3027600, m = 2P, B = 24P, s = 8P, ds = 24P = B; c = 1 < 6 ≤ b; d(s − j) > 18P ≥ c | holds | none |
| 3.2; `Code.Size`, `Code.Layered`, `Code.Good` | zero code; a code with zero corners and S ≠ 0 | good of rank 0; size fails for every r (corners force r = 0, then dim S ≤ 0), so the rank of a good code is always unique | holds | none |
| 3.3; `Code.ShortExact`, `Code.Iter`, `Code.pi` | A → A × A → A | exact on sections and corners, laws hold: Iter(A, 2, A × A) | holds | none |
| 3.4; `Code.Frames`, `Code.Agrees` | φ = identity; S′ = 0 | f = g = id, range S_A, bound 0 ≤ r; 0 ≤ 0 + r needs r ≥ dim S_A | holds | none |
| 3.5; `Extractor` | I = ∅ | zero code, dimension 0·P², both tuples of dimension 0 | holds | N01 |
| 4.1; `Code.Size.good_of_layered` | step j < m | ev(u − u′) − x^j w = z − (ev u′ − x^(j+1) y) ∈ stair; Σ_σ κ_σ(j) ≤ d(s − j) − c by allowedness | holds | none |
| 4.2; `Code.ShortExact.good` | ranks r, t | dim (r + t)mB; head ≤ r + t by right exactness mod tail_1; dim S_D = dim S_A + dim S_E′ ≤ (r + t)·Σ(d(s − j) + c) | holds; `D.Laws q` is a hypothesis | none |
| 4.3; `Code.Good.pi`. 4.4; `Code.Iter.good` | I = ∅; n = 1 | rank 0; rank 1·r | holds | none |
| 5.1 | the setup d = 3, c = 1, h = 2, L = 24 above | credit(a) = 15P − 6ab − 1 ≥ 8P; Σ_σ strip = 6ab + 3(3P − j) + 15P − 6ab − 1 − taper = 24P − 3j − 1 − taper = d(s − j) − c − taper | holds | none |
| 5.2 | (b), (c), (d) | dim Bl ≤ r(2cm + Pb + P); b·rPb = rP²; in (c) the bumped staircase has terms in x^P J for j ≥ P and in t^((a+1)b) J for j < P; in (d) j < (a + 1)P gives t-exponent > (L + h − 1 − a − b′)P ≥ B | holds | none |
| 5.3 | d = 3 | side H: 3 sites of weight 0; side V: 5 = 2d − 1; both below #k iff #k ≥ 6, so 𝔽₇ is the first field | holds | none |
| 5.4, 5.5 | dimension; (a) at a = b = 0 | dim J_(Y_i) = r·hP·LP = hL·rP²; Φ^G_i of (p(op^F v)) and of (op^G(p v)) both equal ev(sec^G_H(p v)) | holds | none |
| 5.6 | the setup above | (1 + dhL)(2ch + 2)N = 145·6·2 = 1740 = b, so N·dim(target) ≤ b·brP = rP², with equality at the least b again | holds | none |
| 5.7 | (a) | y′ = 0 by G's frame after applying g, then y = 0 by injectivity mod tail_P and F's frame; rP² + tP² = (r + t)P² | holds | none |
| 6.1, 6.2, 6.3 | I a point | v^I ≅ v is needed and unlisted | holds | C01 |
| 6.4; `exists_extractor` | d = 3 | `(6 : ℕ∞) ≤ ENat.card k`; (dim) reads rP² off dim J_ρ/tail_P, independent of the frame's witness | holds | none |
| 6.5; `Extractor.near_of_siteInjective`, `Extractor.approx_of_copies` | I = ∅ | E(A^∅) of dimension 0, approximable with every error; `[Nonempty I]` is a binder | holds | none |
| unit DeformationAndDerivedPatchingAlgebra §7.11 | A = k[x]/(x³), M = A/(x²) ⊕ A | 2 generators, length 5 < 2·3, not free; ρ = 2, local form 5 < 6 | holds | none |
| unit ZeroDimensionalIdeals §2.5 and its Lean | e = (3, 2), 𝔞 = (x², xy) | box monomials in 𝔞: x², xy, x²y; N = {(0,0), (1,0), (0,1)}; opposite monomials x²y, xy, x²; ann(𝔞) = span{x², xy, x²y}; dim A/𝔞 = 3 = #N | holds as typed | none |

Headlines (README Summary): free corners, goodness, extraction, common complements. Each is stated in `Suggested.lean` and the module docstring says all are statable. Padding probe, read against the definitions: none of the eleven theorems follows by one tactic or one library lemma (`near_of_siteInjective` needs the agreement lemma of 3.4, `approx_of_copies` the symmetry of nearness), and every definition is used by a stated theorem.

## Verified sound

- Declarations read: all of `Suggested.lean` (11 theorems with `sorry`, 43 definitions, structures and instances, no sorry'd data, no `set_option`, no `lemma`) and the one declaration of the ZeroDimensionalIdeals unit. Targets read: 28 sections and 2 supplier units, every line.
- The restated `Tuple`, `Tuple.pi`, `Tuple.prod`, `Tuple.copies`, `Tuple.Near`, `Tuple.ShortExact`, `Repertoire` and `Approx` were diffed against the `Suggested.lean` of RankTestsAndBlockApproximation at its open head: same bodies, another namespace.
- Locators verified: the 7 manuscript locators against OAI26TCD (Section 11 on pp. 52–56, the next section beginning on p. 56; Definition 11.1 and Lemma 11.2 p. 53; Proposition 11.3 p. 54; Definitions 11.4–11.5 and Lemma 11.6 p. 55) and the seven rows of the comparison table; of the 28 library locator lines, those of 1.1, 1.2, 2.1–2.5, 3.5, 5.3, 6.1–6.4 were reopened in Frame.lean, Near.lean, Corner.lean, Codes.lean and Proof.lean (`simultaneous` with `[Infinite k]`, finite-dimensional X and a chosen index; `gauge` with both targets finite of equal `finrank`; `Full.stair` with `Antitone` and `≤ B`; `Full.tail` with n ≤ m, n ≤ B; `Good.frame` and `extractor` under `[Infinite k]`; `Desc` with a finite nonempty index type). The remaining lines were verified in round 1 and the README text at them is unchanged.
- Checks tested: all of the README's and the units'; one false sentence (S01), none vacuous beyond those already labelled boundary cases.
- Pinned declarations opened: 34 Mathlib names (the README's and the units', with `LinearEquiv.funUnique` for C01) and 6 Tau Ceti names, each in the file the contracts give, with the hypotheses the routes need (`Submodule.iUnion_ssubset_of_forall_ne_top_of_card_lt` with `s.card < ENat.card K`; `IsLocalRing.length_restrictScalars`; `IsLocalRing.map_mkQ_eq_top` with `Module.Finite`; `MonomialOrder.standardMonomials` as the exponents above no leading exponent of a nonzero member). `Mathlib.Basic.Real.Basic` exists at the pin.
- Supplier units: each stands after the last unit of its layer on main (§7.10, §2.4) under the next free id, in the layer's form, with no record line, source line or gap. The supplier's two mentions of "§7.11" are locators into Boxer–Calegari–Gee–Pilloni after the authors' names, and ZeroDimensionalIdeals mentions 2.5 only as Sturmfels's Proposition and display, so neither id needed skipping. Neither statement is in Mathlib, Tau Ceti or a roadmap on main or open (searched by object).
- Ownership against the open pull requests listed for this pass: no second owner of common complements of a family, the length test, the monomial ideals with annihilators, corners, codes or extractors. BabaiInvariantGroups, LieGroupoidsPoisson and JetSchemesAndArcSpaces are as the README describes them.
- Policy: the pull request changes only the package folder; no pull-request number, machine path, source line number or process narrative in the README, the Lean file or the units.
- The filed text is §§1–14 of board issue 40600, with its scope, notation and "Owned elsewhere" paragraphs. §2(d), §2(e), §6(b)(v), §10(a) and step (1) of the route of §11 stand as the named cases of the wider 2.4(a), 2.4(b), 6.4, 1.1 and 1.2; the end goal of the filed "Why it matters" is the Summary's first sentences.

Filed text: 14 sections compared; departures: none

## Not verifiable

- That `Suggested.lean` and the appended ZeroDimensionalIdeals declaration elaborate: no Lean is run in this pass. The transcript of elaborated signatures supplied to this pass prints 14 of the 54 signatures and fails on its own namespacing of the others; the last repair reports a clean elaboration of the unchanged file, and the remaining signatures were compared with the README by reading the file.
- The consumer folder JetCompression of the library and Assembly/TateSurface.lean: located by the filed text only, not opened.

## Source issues

- none

## For the human reviewers

- Scope: 6.4 and 5.3 are stated for #k ≥ 2d, 1.1 for #I < #K, 2.4 for every κ and n, 1.2 for isomorphic targets; OAI26lib (Frame.lean, Proof.lean, Corner.lean, Near.lean) has the infinite-field, bounded antitone and equal-finite-dimension cases only.
- Licence: the structures of `Suggested.lean` (`Setup`, `Corner`, `Code`, `Frames`, `Agrees`, `Iter`, `Extractor`) agree in names, fields and bodies with openai/math, lean/OAI/AlgebraicGeometry/FunctionFieldBSD/RankTests/Codes.lean, which has no licence header; the repository is recorded as Apache-2.0.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "178ccc50788330e5e156d83cc86f933a8d398190", "job": "RT-RankTestsAndBlockApproximationPartII~2b", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x27"} -->
