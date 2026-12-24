<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44570#issuecomment-8029876792 -->
Red team round 2 pass a (claude) of 6866b3d

Verdict: needs_changes

> [!WARNING]
> **Possibly out of scope.** The published-mathematics test fails for part of the headlines. Field: mathematical logic. Łoś, properness, overspill, saturation: DGL (arXiv:1709.04076v2 read; its Springer volume not opened) and GN (unrefereed notes). §5.11(a)–(e): OpenAI's formal library (REval.lean, HMeasure.lean, opened), covered by the maintainers' decision 1. §5.11(f) and §1.1(e), three Lean targets, cite no source; no cached file of that library's NSA folder states null sets. 0.13: ADH, Princeton 2017 (arXiv v7 read). No author match.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 13 passages compared with 4 sources (GN: proofs of Theorems 8.11, 8.21, 8.26 and 8.28 and the definition of proper on p. 48, beside 2.3(b), 4.9(a), 3.4(c), 4.9(c) and 1.14; DGL: proofs of Propositions 2.41, 2.66, 2.67 and Theorem 2.78, beside 1.2(d), 3.4(a)–(b) and 4.7; ADH: Lemmas 3.5.10–3.5.11 with their proofs beside 0.13(a)–(b); OAI26lib REval.lean beside the docstrings of the Layer 5 theorems), none shared: the routes give the sources' arguments in other words, runs of at most five common words; largest share GN by citation groups, 19 of 38 (DGL 16, ADH 3), and DGL by numbered items, 37 of 66; contents compared with GN §8 (8.1–8.5) and DGL Chapter 2 (sections 1 and 4–9): independent (both sources put the standard part first and the roadmap last; GN puts saturation before overflow; Layer 3 merges DGL's sections 6 and 7 in the reverse order; 0.13, §1.1(d)–(e), 1.14, 3.6, 4.8, 5.11, 5.12 and 5.15 match no section of either; the order of Layers 1 to 4 is forced by the *Needs:* lines of 2.3, 3.4, 3.5 and 4.7).

**Research link:** Layers 1–4 are the ultrapower framework of nonstandard methods in combinatorial number theory (Di Nasso, Goldbring and Lupini, 2018, Chapter 2, read); Layer 5 and §1.1(d)–(e) are the classical counterparts of the hyperfinite arguments of the OpenAI formal library (2026) toward statements on elliptic L-functions and ranks. Rests on the README Summary and on both sources.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) §5.11(g) claims the whole of (e) for every ordered field K of the standard universe, but the last sentence of (e) needs an embedding of ℝ and fails for K = ℚ

   An implementer who states (g) as written must produce, for the finite elements of *K, an isomorphism of the residue field with ℝ through §0.13(e), and there is none in general. Clause (e), line 400, ends: for A the ring of finite elements, π_A followed by the isomorphism of the residue field with ℝ (§0.13(e)) is st, and these are (a)–(d). Clause (g), line 404, says that "(e), and (f) without (2) and (3), hold for every convex subring of *K, with *K in place of *ℝ", and its route, line 406, says that the routes of (e) and (f) use of *ℝ only that it is an ordered field with hyperfinite sums and that π_A is a monotone surjective ring map, "except the square root in (2)". But the route of (e) closes with "The last sentence is §0.13(e)", and §0.13(e) assumes an ordered ring embedding j : ℝ → K. Take K = ℚ, which a standard universe may contain, and U principal: *ℚ = ℚ (§1.1(c)), every element is finite, the residue field of the finite elements is ℚ, and ℚ is not isomorphic to ℝ. For every U there is no ordered embedding ℝ → *ℚ at all, since x² = 2 has no solution in *ℚ by transfer, so §0.13(e) never applies to *ℚ. §5.15(a) repeats the claim by listing §5.11(a)–(g).

   Smallest change: in (g) write "Then (e), except its last sentence, and (f) without (2) and (3), hold for every convex subring of *K …; the last sentence of (e) holds when ℝ ⊆ K, with j the restriction of d_K to ℝ", and in the route add "and the last sentence of (e), which uses the embedding j". Tested: K = ℚ is now excluded from the last sentence, and K = ℝ gives (e) unchanged. (For every K, π_A followed by the unique ordered embedding of the archimedean residue field into ℝ is Mathlib's `ArchimedeanClass.stdPart`, by its definition at the pin; the author may prefer to say that instead.)

**Summary.** Possibly out of scope: the null-set laws of §5.11(f) and the product of ultrafilters of §1.1(e), three Lean targets, cite no refereed source and no formal development. One finding (P2): §5.11(g) extends all of §5.11(e) to every ordered field of the standard universe, and the last sentence of (e) is false there. Two small corrections and one format note, none blocking. All nine remarks of round 1 are repaired and no repair introduced an error. Every line of the README and of `Suggested.lean` was read and recomputed; every supplier section, pinned declaration and printed locator was opened again at this head.

## Round 1, remark by remark

Round 1 raised no finding; both passes listed small corrections and format notes only. Each is checked against the text at this head.

| round 1 remark | status | witness at this head |
|---|---|---|
| a/C01 (Part IV named as a consumer; consumers spoken of as existing) | repaired | Downstream consumers, line 473: "The planned roadmaps HyperfiniteLengthCategories (Parts I–III, V and VI), SimultaneousNearMinimizers and VerticalFluxReductionPartII cite this roadmap". |
| a/C02 (0.13 does not say to which roadmap its facts belong) | repaired | Layer 0 opening, line 36, and Scope, line 481: "in the roadmap ValuationsOfOrderedFields and its layer on convex valuation rings". The word "planned" was left out; see C02 below. |
| a/C03 (§1.14(d) restated the definition of proper) | repaired | Line 140: "Properness is not inherited: the diagonal image of a proper ultrapower is an elementary substructure that is not proper"; line 449: "which need not be proper: the diagonal image d(𝔉) is the trivial extension". Recomputed: d(𝔉) is elementary in *𝔉 by §1.1(b), its sort ℕ is d(ℕ); [i ↦ i] ∉ d(ℕ) for U on ℕ not principal. True. |
| a/C04 = b/C02 (`hX` and `[Infinite K]` used by no statement) | repaired (kept, explained) | Docstrings of `nonempty_iInter_of_isGood`, `stdPart_hsum_linear` and `residue_hsum_le_of_null` say the hypothesis is the README's setting and why the conclusion holds without it. Recomputed: X = ∅ forces S(i) = ∅ for U-most i, every `hsum` is 0, and the five conclusions read \|0\| ≤ C·0, 0 = st a·0 + st b·0, 0 ≤ 0, 0² ≤ 0·0, and ν = the germ of ∅; for finite K the conclusion is `hfip Finset.univ`. True. |
| a/N01 (§3.4 source sentence) | repaired | Line 217: "(a) and (b) are DGL, Propositions 2.66(2)–(3) and 2.67, p. 19; (c) and (d) are GN, Theorems 8.24–8.27, pp. 53–54". Opened: DGL lines 1111–1124 (printed p. 19); GN lines 2247, 2254, 2260, 2271 (printed pp. 53–54). |
| a/N02 (`Stage.sequence_bound`) | repaired | Line 32: "Hull.lean, declaration Stage.sequence_bound". |
| b/C01 (§4.7 and DGL Theorem 2.78) | repaired | Line 301 cites DGL Definitions 2.71 and 2.73 (p. 20) and Theorem 2.78 (p. 21) with the remark after its proof. Opened: DGL lines 1156, 1164, 1197, 1210–1211. |
| b/N01 (5.15 needs 1.1 and 1.2) | repaired | Line 455 and line 469 list "0.13, 1.1, 1.2, 1.14, 2.3, …". |

## C01 — §0.13(d) is one Mathlib lemma once (a) is known, and the README proves it again

Clause (d), line 48, asks to prove that A ⊆ A′ gives m_(A′) ⊆ m_A for convex subrings, with a route of its own (line 54), and §5.11(f)(4) rests on it. By (a) both rings are valuation subrings of K, and the pinned Mathlib has `ValuationSubring.nonunits_le_nonunits : B.nonunits ≤ A.nonunits ↔ A ≤ B` in `Mathlib/RingTheory/Valuation/ValuationSubring.lean`, on the same carrier `ValuationSubring.nonunits` that the formal statements of 5.11 use. The clause may stay as a statement; its route would be that lemma, named on the *Needs:* line of 0.13 and in the Mathlib list of the supplier contracts beside `ValuationSubring.nonunits`.

## C02 — ValuationsOfOrderedFields is named as "the roadmap" where 0.13 belongs, but it is a planned roadmap

Layer 0 (line 36) and Scope and ownership (line 481) say that the facts of 0.13 belong "in the roadmap ValuationsOfOrderedFields and its layer on convex valuation rings". A reader who looks for that roadmap finds none: it is not on main, not among the open roadmaps and not in the merge order; it exists as a filed target only. The Downstream consumers section already says "The planned roadmaps …" for the roadmaps of the same family; "the planned roadmap ValuationsOfOrderedFields" in these two places would say the same here. The Summary's "the HyperfiniteLengthCategories and SimultaneousNearMinimizers roadmaps, which argue with hyperfinite objects" (line 3) describes two roadmaps of the same status in the present tense; "planned" there too would agree with line 473.

## N01 — The *Needs:* line of 5.10 omits §2.3, whose internal sets and maps clause (d) is stated with

§5.10(d) (line 374) is about an internal X and an internal F : X → *ℝ, notions of 2.3, while its *Needs:* line (line 380) and the Layer 5 Dependencies paragraph list 1.2, 3.4 and 3.5 only. 2.3 is reached through 3.4 and 3.5, so no order changes; add it to both lists.

## Verified sound

Counts: 16 declarations read (6 definitions, 10 theorems); 15 sections with 66 lettered clauses read; 66 printed locators verified (GN 26, DGL 37, ADH 3) and 14 declarations of OAI26lib opened in Saturation.lean, REval.lean, HMeasure.lean, Boot.lean and Hull.lean; 38 Checks and 10 examples evaluated; 11 sibling citations checked; the 58 Mathlib and Tau Ceti declarations the README names and its 14 file paths found at the pins (`Finset.sum_add_distrib`, `Finset.sum_union_inter` and `Finset.sum_range_sub` as the additive forms of `prod_mul_distrib`, `prod_union_inter` and `prod_range_div`).

### Declarations of `Suggested.lean`

No section `variable` exists in the file; every binder is in the declaration's own signature. The elaborated types produced for this head were compared with the README statements binder for binder; I ran no Lean.

| declaration | README | context and binders | instances and values | result |
|---|---|---|---|---|
| `exists_ultrafilter_wellOrderedProduct` | §1.1(e) | `[LinearOrder C] [WellFoundedLT C]`, `W c : Ultrafilter (X c)` (so every `X c` is nonempty) | C = ∅: product a point, statement empty. C = {0}: p(a, ·) constant, V = W₀. C = {0 < 1}, W₀ = W₁ = W on ℕ not principal: "x(0) > x(1)" holds V-most (for every a₂, {a₁ > a₂} ∈ W), "x(0) < x(1)" does not. C = ω + 1, c = ω: V must project to W_ω ⊗ (projection to the first ω coordinates); the route's (i)–(iii) recomputed at the limit stage | true, agrees with the Check |
| `const_surjective_nat_iff` | §1.2(d) | `U : Ultrafilter I` | U principal: onto, countably complete. U on ℕ not principal: [i ↦ i] is no constant; S_n = {i ≥ n} ∈ U has empty intersection | true |
| `internalSet`, `IsInternal` | §§1.2(c), 2.3 | real bodies (`Germ.LiftRel (· ∈ ·)`) | σ constant at S: *S; σ = germ of ∅: ∅ | intended objects |
| `hyperfiniteSet` | §3.5 | real body | S constant at {0, 1}: the two constants; S(i) = {0, …, i}: {M ≤ N} | intended |
| `internalApply` | §2.3(a) | `Germ.map₂` | F constant at f: `Germ.map f` | intended |
| `overspill` | §3.4(a) | `¬ CountableInterFilter`, `IsInternal U B` | U principal, B = ℕ: `hU` fails. B = {M ≤ N}: N works. `<` on germs of ℕ along an ultrafilter is `LiftRel (· < ·)` (`Filter.Germ.lt_def`) | true |
| `hsum` | §3.6 | `[AddCommMonoid R]`, `Germ.map₂` | S(i) = {1, …, i}, F = 1: [i ↦ i]; S = ∅: 0 | intended |
| `countable_saturation` | §4.7(a) | `¬ CountableInterFilter`, `hfip` on initial segments | U principal, X_n = {m ≥ n}: `hU` fails. A empty: `hfip 0` fails. X_n = {0 < x < 1/(n+1)}: a positive infinitesimal | true |
| `IsGood` | §4.8 | `Antitone f`, bound only for `s.Nonempty` | f(∅) is free, as in the README (k ≥ 1). K finite: G α = ⋂ of f(s) over s ∋ α works for every U | the standard notion |
| `nonempty_iInter_of_isGood` | §4.8(a) | `[Infinite K]`, `hfip` for every finite s (s = ∅ gives a nonempty germ type) | route recomputed: f(s) = J_(#s) ∩ {i : ⋂ S_α(i) ≠ ∅}, f(∅) = I, s_i finite since i ∉ J_k for some k | true |
| `stdPart_hsum_linear` | §5.11(a) | `hm` (finite mass), real `C`, `ha`, `hb`; `a • F` is the germwise action | w = 1, F = 1/N on {1, …, N}: `hm` fails (mass N). Pointwise hypotheses on [S] give the coordinatewise ones for U-most i (choose a bad point where one exists). Σ w(aF + bG) = a·ΣwF + b·ΣwG exactly | true |
| `stdPart_hsum_mono` | §5.11(b) | as above, `hFG` on standard parts | w = 1/N, F(1) = N, F = 0 elsewhere, G = 0: `hF` fails; with it, F − G < ε on X for each real ε > 0, so I(F) ≤ I(G) + ε·m(w) | true |
| `stdPart_hsum_sq_le` | §5.11(c) | as above | the three sums are bounded by C²·m(w); st is monotone and multiplicative on finite elements | true |
| `residue_hsum_le_of_null` | §5.11(f)(1) | `A : ValuationSubring`, `Set.OrdConnected`, `A.nonunits` = {v(x) < 1} | A = ⊤: nonunits {0}, hypothesis forces w = 0 on N, conclusion I(F) ≤ I(G). A = finite elements, N = {1}, w = 1/N: \|I(F′) − I(F)\| ≤ 2C/N | true |
| `exists_null_of_hsum_mem_nonunits` | §5.11(f)(2) | `hF₀`, `hI` | c = 0: N = {F > 0}, I(1_N) = 0. c > 0: b = √c ∈ m_A, b·I(1_N) ≤ b² | true |

Headlines of the README: Łoś's theorem (not statable, named in the module docstring with the missing carrier: Mathlib at the pin has one-sorted `FirstOrder.Language` only); properness and countable saturation (`const_surjective_nat_iff`, `countable_saturation`); overspill (`overspill`); standard parts and residues of hyperfinite sums (the three `stdPart_hsum_*` and the two residue theorems). None statable is absent. Padding: none; no theorem follows from one library lemma (searched the pinned Mathlib and Tau Ceti for overspill, hyperfinite and internal sets, good ultrafilters, a surjectivity statement for `Germ.const`, and convex subrings: no declaration).

### The adversarial pass on the README

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Conventions, finite / infinitesimal / st | x = [2 + 1/(i+1)], [i], [1/(i+1)], 0 | `stdPart` at the pin is `if 0 ≤ mk x then … else 0`: 2, 0, 0, 0; `stdPart_eq_zero : stdPart x = 0 ↔ mk x ≠ 0` | agrees | none |
| Conventions, many-sorted presentation | countably many sorts, U on ℕ | the ultrapower of the disjoint union has germs in no sort (i ↦ an element of sort i); the sort predicates cut out a substructure closed under the extended functions, and relativised formulas do not see the rest | the route's substructure step is needed and is there | none |
| §0.13(a) | A = ℤ_(2) ⊂ ℚ; A = K | 1/2 ∈ [0, 1] ∖ ℤ_(2); x ∉ A gives \|x\| > 1 | agrees | none |
| §0.13(b) | ℤ_(p); finite elements; A = K | p ∈ m, p ≥ 1 (not convex); infinitesimals; {0} | agrees | none |
| §0.13(c) | ℝ(t), 0 < t < every positive real, x = −t | −t ≤ 0 and 0 − (−t) = t ∈ m: π(−t) = 0; "π(x) > 0 iff x > 0 and x ∉ m" fails both ways at −t, as it should | agrees | none |
| §0.13(d) | finite ⊆ ℝ(t) | {0} ⊆ infinitesimals; Mathlib `ValuationSubring.nonunits_le_nonunits` | agrees | C01 |
| §0.13(e) | K = ℝ; K = *ℝ; K = ℚ | `ofArchimedean_stdPart (f : ℝ →+*o K)` gives surjectivity; for K = ℚ no j exists and the clause is void | agrees | none |
| P_g | g = 2 in ℚ; g = t; g = 1 + ε (excluded by \|g\| ≥ 2) | ℚ; ℝ(t); 2 > (1 + ε)ⁿ for all n, so not a ring | agrees | none |
| §1.1(a)–(c) | one-point I; cofinite filter on (ℕ, even); empty carrier; U principal | M; "v is not even" and "v is even" both fail at [i ↦ i]; no families; [x] = d(x(i₀)) | agrees | none |
| §1.1(d) | I′ a point; 𝒫 = {p, q, (p, q)} | p_*U principal, embedding = d; [y∘p] = [(y∘π₁)∘(p, q)]; Tau Ceti `aElementary_iSup` asks `[Nonempty ι]` and `Directed (· ≤ ·) S`, as the README states | agrees | none |
| §1.1(e) | see the first row of the table above | | agrees | none |
| §1.2(b)–(e) | A finite; [S] ≠ [T]; U principal; U on ℕ not principal | d_A onto; a point of the symmetric difference separates; *A = d(A); [i ↦ i] > every *n | agrees | none |
| §1.14(a)–(d) | identity of 𝔉; ultrapower; diagonal image of a proper ultrapower | internal = all subsets, not proper; §1.2; elementary and not proper | agrees | none |
| §2.3(a)–(e) | [S] = ∅; [T] = ∅ ≠ [S]; U principal; infinitesimals with supremum s | empty map; no map and no F_i; every set internal; s infinitesimal gives 2s larger, s not infinitesimal gives s/2 a smaller bound | agrees | none |
| §3.4(a)–(e) | B = ∅ in (b); A = {−N} in (d); s(n) = n/N; U principal, F(n) = n in (e) | hypothesis of (b) fails; positivity excludes it; infinitesimal up to ⌊√N⌋; the standing hypothesis excludes it | agrees | none |
| §3.5(a)–(e) | X = ∅; {N, …, M}; *S, S infinite, U principal; X finite with \|X\| = n | 0; M − N + 1 with N ≤ M; *S = S not hyperfinite; n + 1 distinct points impossible | agrees | none |
| §3.6(a)–(d) | g(n) = n², N = 3; F = n/N on {1, …, N}; M = ℕ, F = 1; M = ℤ for Cauchy–Schwarz | 1 + 3 + 5 = 9; (N + 1)/(2N); \|X\|; Lagrange's identity, and `Finset.sum_sq_le_sum_mul_sum_of_sq_le_mul` asks a commutative semiring with a strict linear order | agrees | none |
| §4.7(a)–(c) | U principal; (A, P(A), E_A); K an ordered field, p of degree 0 | {m ≥ n} has empty intersection; finite language, Keisler's hypothesis of SaturationAndQuantifierElimination §0.4 holds; a constant sign condition | agrees | none |
| §4.8(a)–(b) and Checks | κ ≤ κ′; U on ℕ not principal, X = *ℕ | f(s ∩ κ) is antitone; #*ℕ ≤ 𝔠 and the sets *ℕ ∖ {x} have empty intersection | agrees | none |
| §4.9(a)–(d) | X₀ = ∅, Y = ∅ ≠ X; N_m = N − m | excluded by the stated condition; ⌊N/2⌋ is infinite and ≤ every N − m | agrees | none |
| §5.10(a)–(d) | x = −N, r = −1; x = N, r = 1; U principal, F(n) = −1/(n+1) | st x = 0 > −1 and st x = 0 < 1 with x > 1: finiteness is needed in both implications and is stated (`stdPart_le_of_le`, `lt_of_stdPart_lt` take `0 ≤ mk x`); supremum 0 not attained | agrees | none |
| §5.11(a)–(d) | the two Checks | I(F) = 1 with st F = 0 in each; the dropped hypothesis is the one named | agrees | none |
| §5.11(e) | A = *ℝ; A = finite elements; π m(w) = 0 and > 0 in the monotonicity route | π = id; (a)–(d); a ≤ b + δc for all δ > 0 gives a ≤ b in both cases | agrees | none |
| §5.11(f)(1)–(4) | A = finite ⊂ A′ = P_N, the point {1}, w = 1/N | 1/N ∈ m_A, a unit of P_N: null at A, not at A′ | agrees with the Check | none |
| §5.11(g) | K = ℚ, U principal; K = ℝ | residue field of the finite elements of *ℚ = ℚ is ℚ, not ℝ; for K = ℝ it is (e) | the last sentence of (e) fails | S01 |
| §5.12(a)–(c) | X finite; evens in {1, …, N}; a point | #(A ∩ X)/#X; ⌊N/2⌋/N within 1/N of 1/2; 1/N | agrees | none |
| §5.15(a)–(d) and Checks | identity of 𝔉; a union of a countable elementary chain whose steps add an element of *ℕ above the previous model | (a) holds, §3.4(a) fails for B = ℕ; proper, and the sets {m ≥ N_n} for a cofinal sequence have empty intersection, so not ℵ₁-saturated: saturation is not a consequence of properness | agrees (S01 for the item §5.11(g)) | none |

### Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, 1.2 | LengthSpacesAndPointedLimitsDictionary §1.7 | yes, at the head of its open pull request | yes | its paragraph on countably incomplete ultrafilters: the three equivalent forms, principal ultrafilters, ultrafilters on a countable set |
| 4.7 | MetricUltraproductsOfNormedRings §5.1 | yes, at the head of its open pull request | yes | every filter l, n tending to infinity along l, nonempty X_i, P_m(i) decreasing and nonempty for l-most i |
| 4.7 | LengthSpacesAndPointedLimitsDictionary §1.7 | yes | yes | a map I → ℕ tending to infinity |
| 4.7 | SaturationAndQuantifierElimination §0.4 | yes, on main | yes | comparison only; Keisler's theorem for countably many symbols and `¬ CountableInterFilter U` |
| 4.7 | MetricUltraproductsOfNormedRings §5.3 | yes | yes | comparison only |
| 4.8 | LengthSpacesAndPointedLimitsDictionary §1.7 | yes | yes | a sequence of members with empty intersection |
| 5.10 | MetricUltraproductsOfNormedRings §3.1 | yes | yes | one limit of a real family bounded for U-most i |
| 5.10 | MetricUltraproductsOfNormedRings §3.5 | yes | yes | bounded for U-most i; class 0 exactly when the norm vanishes for U-most i |
| 5.10 | MetricUltraproductsOfNormedRings §3.6 | yes | yes | comparison only; its Check on `Filter.hyperfilter ℕ` |
| Scope | SaturationAndQuantifierElimination §§0.3–0.4 | yes, on main | yes | compared, not used |
| Scope | MeasurableCardinalsAndUltrapowers §2.1 and Layer 4 | yes, on main | yes | compared, not used; well-foundedness exactly for countably complete U; Layer 4 is its iterated ultrapowers |

MetricUltraproductsOfNormedRings itself cites LengthSpacesAndPointedLimitsDictionary §1.7 for countable incompleteness, so the README's citation follows that text. Neither open supplier cites this roadmap; both stand before it in the merge order. The dependency check and the section check at this head:

```
depcheck: 106 roadmaps, 467 edges, 0 problem(s)
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: LengthSpacesAndPointedLimitsDictionary (#6314 at 53b7c0e); MetricUltraproductsOfNormedRings (#7675 at bab5dad)
sections: 0 finding(s) against 2cd83c7b4018 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Supplier addition: the one planned statement (convex subrings of ordered fields) is written as §0.13 of this roadmap with a record and no unit, as the rule for a supplier that is not on main requires, and the section says where it belongs. No gap is left. The statement is at the generality of an arbitrary ordered field; no roadmap on main or among the open ones states convex subrings of ordered fields; Mathlib has the ring of finite elements and, for (d), the lemma of C01.

Ownership: searched the roadmaps on main and the open heads by object (overspill, hyperfinite sets in the nonstandard sense, internal sets, good ultrafilters, convex valuation rings of ordered fields): no other owner. The "hyperfinite" of the operator-algebra and descriptive-set-theory roadmaps on main is another notion.

Policy: the pull request changes only the package folder; no pull-request number or process narrative in the README or the docstrings; `theorem` throughout; no `set_option`; no sorry'd data; no extraction line numbers in the README or the Lean file.

Filed text: 12 sections compared; departures: none. The citations of ValuationsOfOrderedFields are carried as Mathlib's declarations (its §2) and as §0.13 here (its §§3 and 5(a)); its property (S) in filed §7(c) is carried as the statement on polynomial sign conditions; the citations of MetricUltraproductsOfNormedRings "§6", "§6(b)", "§3", "§7" follow that text to LengthSpacesAndPointedLimitsDictionary §1.7 and to its §§5.1, 3.1 and 3.5, 5.3; the closing remark of filed §8(b) (a hyperfinite set {0, …, N} already defeats 𝔠⁺-saturation) is carried in the route of §4.8(b) and its second Check. Beyond the filed text: §0.13, §§1.14 and 5.15, §3.6(d), §5.11(g), the last sentence of §2.3(a), the Tau Ceti citation of §1.1(d), `Suggested.lean`; reviewed above (S01 is in §5.11(g)).

Source independence: 13 passages compared with 4 sources (GN: proofs of Theorems 8.11, 8.21, 8.26 and 8.28 and the definition of proper on p. 48, beside 2.3(b), 4.9(a), 3.4(c), 4.9(c) and 1.14; DGL: proofs of Propositions 2.41, 2.66, 2.67 and Theorem 2.78, beside 1.2(d), 3.4(a)–(b) and 4.7; ADH: Lemmas 3.5.10–3.5.11 with their proofs beside 0.13(a)–(b); OAI26lib REval.lean beside the docstrings of the Layer 5 theorems), none shared: the routes give the sources' arguments in other words, runs of at most five common words; largest share GN by citation groups, 19 of 38 (DGL 16, ADH 3), and DGL by numbered items, 37 of 66; contents compared with GN §8 (8.1–8.5) and DGL Chapter 2 (sections 1 and 4–9): independent (both sources put the standard part first and the roadmap last; GN puts saturation before overflow; Layer 3 merges DGL's sections 6 and 7 in the reverse order; 0.13, §1.1(d)–(e), 1.14, 3.6, 4.8, 5.11, 5.12 and 5.15 match no section of either; the order of Layers 1 to 4 is forced by the *Needs:* lines of 2.3, 3.4, 3.5 and 4.7).

Research link: Layers 1–4 are the ultrapower framework of nonstandard methods in combinatorial number theory (Di Nasso, Goldbring and Lupini, 2018, Chapter 2, read); Layer 5 and §1.1(d)–(e) are the classical counterparts of the hyperfinite arguments of the OpenAI formal library (2026) toward statements on elliptic L-functions and ranks. Rests on the README Summary and on both sources.

Scope: POSSIBLY OUT OF SCOPE — the published-mathematics test fails for part of the headlines. Field: mathematical logic. Łoś, properness, overspill, saturation: DGL (arXiv:1709.04076v2 read; its Springer volume not opened) and GN (unrefereed notes). §5.11(a)–(e): OpenAI's formal library (REval.lean, HMeasure.lean, opened), covered by the maintainers' decision 1. §5.11(f) and §1.1(e), three Lean targets, cite no source; no cached file of that library's NSA folder states null sets. 0.13: ADH, Princeton 2017 (arXiv v7 read). No author match.

## Not verifiable

- The Springer edition of DGL (Lecture Notes in Mathematics 2239) and the Princeton edition of ADH: not held; the README cites the arXiv versions, whose numbers and printed pages were verified.
- What the Downstream consumers section says of the planned roadmaps: none has a README; that they exist as filed targets on the board was confirmed, what they cite was not reopened in this pass.
- Whether the universe of the planned HyperfiniteLengthCategories is an elementary substructure of some *𝔉 containing d(𝔉), as line 475 says: its text is not written.
- The OAI26lib declarations of Runtime.lean, Internal.lean, StrongSat.lean, Extrema.lean and StdPart.lean were not reopened in this pass; those of Saturation.lean, REval.lean, HMeasure.lean, Boot.lean (`G`) and Hull.lean (`Stage.sequence_bound`) were.
- Elaboration: no Lean was run; the elaborated types compared are those produced for this head. Natural-language library search was unavailable; duplication was checked by grep on the pinned sources.

## Source issues

- **Gap** in GN at Theorem 8.21, printed page 52: the source says every map from a small subset of an internal set A into an internal set B extends to an internal map A → B; it should be assumed that B is nonempty or A is empty; affects a stated result.
- **Misprint** in GN at Theorem 8.11, printed page 50: the source says the variables of the power-set sort are y_1 to y_m; it should be y_1 to y_n, as the displayed formula has; affects nothing.
- **Misprint** in DGL at Proposition 2.67(2), printed page 19: the source says "then then" before the conclusion; it should be a single "then"; affects nothing.

## For the human reviewers

- **Scope.** §5.11(f)–(g) (null sets at a convex subring) and §1.1(e) (products of ultrafilters along a well-order), three targets of `Suggested.lean`, cite no source; the README calls them its own (lines 93 and 408).
- **Scope.** GN is a set of lecture notes on its author's page, not refereed; DGL was read as arXiv:1709.04076v2, and its Springer edition was not opened.
- **Ownership.** §0.13 states convex subrings of ordered fields here because ValuationsOfOrderedFields is a filed target outside the merge order; when it is placed, one of the two must cite the other.
- **Licence.** OAI26lib is cited by file and declaration from a public repository under the Apache License 2.0 (as the README states); no declaration of `Suggested.lean` shares a name and statement with it.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "6866b3da10834b01b7828f8f059d02a8762532c6", "job": "RT-NonstandardExtensionsAndTransfer~2a", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-l"} -->
