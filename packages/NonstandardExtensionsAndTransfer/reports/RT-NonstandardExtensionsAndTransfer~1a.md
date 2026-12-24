<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44570#issuecomment-8026877268 -->
Red team round 1 pass a (claude) of 942c40e

Verdict: accepted

> [!WARNING]
> **Possibly out of scope.** The published-mathematics test fails for part of the headlines. Field: mathematical logic, nonstandard analysis. Łoś, properness, overspill and saturation are in DGL (arXiv:1709.04076v2 read; the Springer Lecture Notes volume the manifest names was not opened) and GN (unrefereed notes). §5.11(a)–(e) is carried by OpenAI's formal library (HMeasure.lean, REval.lean, opened), which the maintainers' decision 1 covers. §5.11(f)–(g) and §1.1(e), three Lean targets, cite no source. No cited author matches the pull request's author.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 12 passages compared with 3 sources (DGL Propositions 2.47, 2.50, 2.66, 2.67 and Definition 2.64 with their proofs; GN Lemma 8.6, Theorems 8.11, 8.21, 8.27, 8.28 and p. 48; ADH Lemmas 3.5.10–3.5.11), none shared beyond formulas and runs of five words; largest share DGL, 35 of 63 printed locators; contents compared with DGL Chapter 2 (sections 1–9) and GN §8: independent (the standard part comes last here and first in DGL, overspill precedes hyperfinite sets here and follows them there, and Layers 0, the many-sorted 1.1, 1.14, 5.11, 5.12 and 5.15 have no counterpart; the order of Layers 1–4 is forced by the needs of 2.3 on 1.2, of 3.4–3.6 on 2.3 and of 4.7–4.9 on 2.3 and 3.5).

**Research link:** Layers 1–4 are the ultrapower framework that Di Nasso, Goldbring and Lupini (2018) use for Ramsey theory and combinatorial number theory, and §5.12 is their density δ(A, I); the planned HyperfiniteLengthCategories family, built on OpenAI's formal library (2026), takes Layers 1–5. Rests on the README and on DGL's Introduction.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Possibly out of scope: the null-set laws of §5.11(f)–(g) and the product of ultrafilters of §1.1(e) are stated with no refereed source, and no formal development is cited for them. No finding (P1 or P2) survived verification; four small corrections and two format notes, none blocking. Every statement of the README and every declaration of `Suggested.lean` was read and recomputed on the instances in the table below; every sibling citation, every pinned declaration and every printed locator was opened.

## C01 — The list of consumers names Part IV of HyperfiniteLengthCategories, which does not cite this roadmap, and speaks of all consumers as existing roadmaps

A reader of "Downstream consumers" (line 473) is told that HyperfiniteLengthCategories "Parts I–VI", SimultaneousNearMinimizers and VerticalFluxReductionPartII cite this roadmap by section and clause. The filed texts of those targets on the board bear this out for Parts I, II, III, V and VI, for SimultaneousNearMinimizers (§7(a)) and for VerticalFluxReductionPartII (§8); the filed text of Part IV does not name this roadmap at all, and the second bullet of the same section already lists only Parts II, III, V and VI. None of these roadmaps is on main, in an open pull request or written as a package: each exists as a filed target only, so "cite", "works in" and "state counterparts" describe plans.

Smallest change: write "Parts I–III, V and VI" in the first sentence, and say once that these roadmaps are planned ("are planned to cite").

## C02 — Section 0.13 says to which subject its facts belong, but not to which roadmap and layer

The opening of Layer 0 (line 36) and the scope paragraph (line 481) say that the facts on convex subrings "belong to the valuation theory of ordered fields, with its convex valuation rings". A reader cannot tell from this where the section is meant to move: the filed text (Scope, board issue 41519) names the roadmap, ValuationsOfOrderedFields, which today exists only as a filed target. Smallest change: one clause saying that the section belongs in the planned roadmap on the valuations of ordered fields, in its layer on convex valuation rings, and that this roadmap states it meanwhile because that one is not yet in the tree.

## C03 — "Proper exactly when its sort ℕ has an element outside e(ℕ)" in §1.14(d) is the definition of proper

§1.14 defines an extension to be proper when *ℕ ≠ e(ℕ) (line 132). The clause of (d) at line 140, repeated at the end of §5.15(d) (line 449), says that the substructure (N, e) is proper exactly when its sort ℕ has an element outside e(ℕ): this is that definition read for N, so as a target it asks an implementer for nothing. If the point is that properness of N is not inherited from 𝔐 (the diagonal image inside a proper ultrapower is not proper, as the Layer 1 example says), say that instead; otherwise mark the clause as a remark.

## C04 — Two hypotheses of `Suggested.lean` are used by no statement

`hX : (hyperfiniteSet U S).Nonempty` in the five theorems of Layer 5, and `[Infinite K]` in `nonempty_iInter_of_isGood`, are not needed for the statements to hold. For X = ∅ every `hsum` is 0, and the five conclusions read |0| ≤ C·0 and 0 = st a·0 + st b·0; 0 ≤ 0; 0² ≤ 0·0; 0 ≤ 0; and ν = the germ of ∅ with 0 ∈ `A.nonunits`. For finite K the conclusion of `nonempty_iInter_of_isGood` is `hfip` at `s = Finset.univ`. The README's §5.11 does assume X nonempty (the average needs it) and §4.8 an infinite κ, so the Lean statements are at the README's generality and nothing is false; the hypotheses could be dropped, or kept with a word in the docstring that they follow the README.

## N01 — The printed-source sentence of §3.4 does not say which clauses come from which source

Line 217 gives "(a)–(d) are DGL, Propositions 2.66 and 2.67, and GN, Theorems 8.24–8.27". DGL has (a) and (b) only; (c), (d) are GN's (internal induction 8.26, overflow and underflow in *ℝ 8.24–8.25, prolongation 8.27). "(a)–(b) are DGL …; (c)–(d) are GN …" would let a reader find each.

## N02 — "Hull.lean, declaration sequence_bound" is `Stage.sequence_bound` when used from another file

Line 32. In the cited file the declaration is `sequence_bound` inside a namespace `Stage`; Saturation.lean calls it `Stage.sequence_bound` (OAI26lib line 27 of that file). Giving the qualified name lets a reader search for it.

## Verified sound

Counts: 16 declarations read (6 definitions, 10 theorems), 15 sections with 65 lettered clauses read, 63 printed locators verified against the texts (DGL 35, GN 25, ADH 3) and 38 formal-library declarations of OAI26lib opened in their 10 files, 38 Checks and 10 examples evaluated, 11 sibling citations checked, 61 pinned Mathlib and Tau Ceti declarations and 14 file paths opened at the pins.

### The adversarial pass

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Conventions: finite, infinitesimal, st | K = *ℝ on ℕ, x = [2 + 1/(i+1)], [i], [1/(i+1)], 0 | mk order at the pin: mk a ≤ mk b iff \|b\| ≤ n\|a\|, so mk x ≥ 0 iff \|x\| ≤ n; `stdPart` is `if 0 ≤ mk x then … else 0`: st = 2, 0 (infinite), 0, 0 | agrees | none |
| §0.13(a) convex iff [0,1] ⊆ A; valuation ring | A = ℤ_(2) ⊂ ℚ; A = finite elements of ℝ(t); A = K | 1/2 ∈ [0,1] ∖ ℤ_(2), not convex; x ∉ A gives \|x\| > 1, \|x⁻¹\| < 1; K: trivially | agrees | none |
| §0.13(b) m_A ⊆ (−1,1), convex | ℤ_(p): p ∈ m, p ≥ 1 (so not convex, the Check); finite elements: m = infinitesimals; A = K: m = {0} | (−1,1) contains each | agrees | none |
| §0.13(c) order of k_A | ℝ(t), 0 < t < r: x = −t, y = 0 | −t ≤ 0 so π(−t) ≤ π(0); 0 − (−t) = t ∈ m so π(0) ≤ π(−t): π(−t) = 0; "π(x) > 0 iff x > 0, x ∉ m": −t fails both | agrees | none |
| §0.13(d) A ⊆ A′ ⇒ m_(A′) ⊆ m_A | finite ⊆ ℝ(t) | {0} ⊆ infinitesimals | agrees | none |
| §0.13(e) | K = ℝ, j = id; K = *ℝ | `ofArchimedean_stdPart`: ofArchimedean j (st x) = residue of x, so onto; injective by `ofArchimedean_injective` | agrees | none |
| P_g, \|g\| ≥ 2 | g = 2 in ℚ; g = t in ℝ(t), t > ℝ; g = 1 + ε (excluded) | P_2 = ℚ; P_t = ℝ(t); for 1 + ε: 1 + 1 = 2 > (1+ε)ⁿ for all n, not a ring: the bound \|g\| ≥ 2 is needed and is there | agrees | none |
| §1.1(a) Łoś, many-sorted | one-point I; cofinite filter on (ℕ, even); empty carrier; countably many sorts with U on ℕ | M^U = M; "v is not even" fails at [i ↦ i] and so does "v is even"; no families; the ultrapower of the disjoint union has germs in no sort (i ↦ an element of sort i), which the sort predicates exclude, and relativised formulas do not see | agrees; the route's substructure step is needed and is there | none |
| §1.1(c) | U principal at i₀ | [x] = d(x(i₀)) | agrees | none |
| §1.1(d) image ultrafilters, directed unions | I′ a point; p = id; family {p, q} with h = (p, q) | p_*U principal, embedding = d; identity; N_p, N_q ⊆ N_h since [y∘p] = [(y∘π₁)∘h] | agrees | none |
| §1.1(e) and `exists_ultrafilter_wellOrderedProduct` | C = ∅; C = {0}; C = {0 < 1}, W₀ = W₁ = W on ℕ not principal; C = ω + 1 with p depending on infinitely many coordinates | product a point, statement empty; V = W₀ (p(a, x) constant in x); P = "x(0) > x(1)": for every a₂, {a₁ > a₂} ∈ W, so V-most, and "x(0) < x(1)" fails; limit stage: route (i)–(iii) recomputed, the tail {c″ : c ≤ c″ < c′} is a member of the tail filter | agrees with the Check and the Lean binder order | none |
| §1.2(b),(c) | A finite; S = ∅, S = A; [S] ≠ [T] | *∅ = ∅, *A = *A; x(i) in the symmetric difference gives [x] in exactly one of ext[S], ext[T] | agrees | none |
| §1.2(d) and `const_surjective_nat_iff` | U principal; U on ℕ not principal; A finite; A infinite | onto, and `CountableInterFilter` holds; [i ↦ i] ≠ *n, and it does not hold; one of k sets lies in U, onto; [ι∘n] ≠ *a | agrees | none |
| §1.2(e) | U = hyperfilter ℕ | `Hyperreal` is defined at the pin as that germ type | agrees | none |
| §1.14(a)–(d) | identity of 𝔉; ultrapower; diagonal image in a proper ultrapower | not proper, internal = all subsets, hyperfinite = finite; §1.2; elementary substructure, not proper | agrees (C03 on the last clause) | none |
| §2.3(a) | S(i) = ∅ on a member of U; T ⊆ B with B nonempty | [S] = ∅; total extension exists | agrees | none |
| §2.3(c) internal choice | R = X × Y, Y = ∅ ≠ X; X = ∅ | hypothesis fails; empty map | agrees | none |
| §2.3(d),(e) | U principal; U on ℕ not principal | every set internal, (e) fails, as the Check says; ℕ bounded by N with no greatest element; a supremum s > 0 of the infinitesimals is either infinitesimal, and then 2s is a larger one, or not, and then s/2 is a smaller upper bound | agrees | none |
| §3.4(a) and `overspill` | U principal, B = ℕ; B = {M ≤ N} | hypothesis `hU` fails; N itself works | agrees | none |
| §3.4(b) | B = ∅; B = *ℕ ∖ ℕ (external) | hypothesis fails since infinite N exist; not internal | agrees | none |
| §3.4(c) | B = ℕ | external, B ≠ *ℕ | agrees | none |
| §3.4(d) | A = {−N}; s(n) = n/N | A ⊄ {x > 0} is excluded, and without it (−N < every N′) A has no finite element: the positivity is needed and is there; s(n) infinitesimal up to ⌊√N⌋ | agrees | none |
| §3.4(e) | U principal, X = ℕ, F(n) = n | all values finite, no bound: needs countable incompleteness, which is the section's standing hypothesis | agrees | none |
| §3.5(a)–(c) | X = ∅; X = {N, …, M}; *S with S infinite, U principal | \|∅\| = 0; M − N + 1 (no truncated subtraction since N ≤ M); *S = S infinite, not hyperfinite | agrees | none |
| §3.5(d),(e) | X = ∅; F unbounded | void; hypothesis fails | agrees | none |
| §3.6(a)–(c) and `hsum` | N = 3, g(n) = n²; X = {1,…,N}, F = n/N; X = ∅ | 1 + 3 + 5 = 9 = 3²; N(N+1)/2 / N² = (N+1)/(2N); 0 | agrees | none |
| §3.6(b) Cauchy–Schwarz route | r = wFG, f = wF², g = wG² | r² = w²F²G² = fg, f, g ≥ 0: the hypotheses of `Finset.sum_sq_le_sum_mul_sum_of_sq_le_mul` (commutative semiring, linear order, strict ordered ring) | agrees | none |
| §3.6(d) | M = ℕ, F = 1 | Σ_X 1 = \|X\| | agrees | none |
| §4.7(a),(b) and `countable_saturation` | U principal, X_n = {m ≥ n}; A = ∅; X_n = {0 < x < 1/n} | finite intersections nonempty, intersection empty, and `hU` fails; `hfip` fails; a positive infinitesimal | agrees | none |
| §4.7(c) | (A, P(A), E_A), two sorts | finite language, so Keisler's hypothesis (countably many symbols, SaturationAndQuantifierElimination §0.4) holds; the realising element lies in sort A | agrees | none |
| §4.8 goodness and `IsGood` | f(∅) ≠ I; κ ≤ κ′ | conditions only for k ≥ 1 (`s.Nonempty` in Lean), so f(∅) is free, and replacing G_α by G_α ∩ f(∅) gives the usual multiplicative refinement; f(s ∩ κ) | agrees with the standard notion | none |
| §4.8(a) and `nonempty_iInter_of_isGood` | empty family; A = ∅; route with f(s) = J_(#s) ∩ {…} | *A; `hfip` at s = ∅ fails; f antitone, s_i finite because i ∉ J_k for some k | agrees | none |
| §4.8(b) | U on ℕ not principal, X = *ℕ, κ = 𝔠 | #*ℕ ≤ 𝔠; the sets *ℕ ∖ {x} have empty intersection | agrees | none |
| §4.9(a)–(d) | X₀ = ∅ with Y = ∅ ≠ X; X₀ = ∅ = X; N_m = N − m | no map at all (the stated condition excludes it); empty map; N′ = ⌊N/2⌋ is infinite and ≤ N − m | agrees | none |
| §5.10(a)–(d) | x = ε > 0 infinitesimal; U principal, X = ℕ, F(n) = −1/(n+1); X = {1,…,N}, F = n/N | st ε = st 0 with ε > 0; sup 0 not attained; st F(N) = 1 | agrees | none |
| §5.11(a)–(c) and the three `stdPart_hsum_*` | w = 1, F = 1/N on {1,…,N}; w = 1/N, F(1) = N; U principal; X = ∅ | I(F) = 1 with st F = 0, and `hm` fails (mass N); I(F) = 1 with st F = 0 everywhere, and `hF` fails; finite sums; all sums 0 | agrees; both hypotheses are needed and present | none |
| §5.11(e) monotonicity route | k_A with c = π m(w) = 0 and c > 0 | a ≤ b + δc for all δ > 0: c = 0 gives a ≤ b; c > 0, δ = (a − b)/(2c) | agrees | none |
| §5.11(f)(1) and `residue_hsum_le_of_null` | A = ⊤; A = finite elements, N = {1}, w = 1/N | nonunits = {0}: I(1_N) = 0 forces w = 0 on N, conclusion I(F) ≤ I(G); \|I(F′) − I(F)\| ≤ 2C/N | agrees | none |
| §5.11(f)(2) and `exists_null_of_hsum_mem_nonunits` | c = 0; c > 0 with b = √c; A = ⊤ | N = {F > 0}, I(1_N) = 0; b·I(1_N) ≤ b², I(1_N) ≤ b ∈ m_A; F = 0 off N | agrees | none |
| §5.11(f)(4) and its Check | A = finite ⊂ A′ = P_N, the point {1}, w = 1/N | 1/N ∈ m_A; 1/N is a unit of P_N: null at A, not at A′ | agrees | none |
| §5.11(g) | K = ℚ | the square root is the only use of ℝ; the statement claims (f)(2)–(3) only when positive elements are squares | agrees | none |
| §5.12(a)–(c) | X finite; evens in {1,…,N}; a point | #(A ∩ X)/#X; ⌊N/2⌋/N within 1/N of 1/2; 1/N | agrees | none |
| §5.15(a)–(d) | identity of 𝔉; ℵ₁-saturated extension | (a) holds as finite statements, §3.4(a) fails for B = ℕ; the sets {m ≥ n} give an element outside e(ℕ), so saturation implies properness and (c) is consistent with (b) | agrees | none |
| definitions `internalSet`, `IsInternal`, `hyperfiniteSet`, `internalApply` | σ = germ of constants; S = germ of ∅ | *S; ∅ | real bodies, the intended objects | none |

Lean against README: the elaborated type of each of the 16 declarations, as elaborated at this head, was compared with its README statement, binder by binder; none lost a hypothesis and nothing changed; the countable incompleteness is `¬ CountableInterFilter`, `a • F` resolves to the pointwise action of germs, and `A.nonunits` is the set of x with valuation below 1, the maximal ideal of A as a subset of *ℝ. I ran no Lean myself (this pass is read-only). Padding: none; each theorem is a stated headline or a clause of one, and none follows from one library lemma. Headlines not stated (many-sorted Łoś, transfer, the internal definition principle, extensions in general) are named in the module docstring with the missing carrier, and I agree that Mathlib at the pin has one-sorted syntax only.

Ownership: searched the roadmaps on main and the open heads for overspill, hyperfinite sets, internal sets, Loeb measures, good ultrafilters and nonstandard extensions: no other owner. The pinned Mathlib and Tau Ceti have none of the 10 theorems; Mathlib has germs, `Hyperreal`, the one-sorted Łoś theorem and the standard part, all cited.

### Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | LengthSpacesAndPointedLimitsDictionary §1.7 | yes | yes | the three forms of countable incompleteness, in its paragraph on countably incomplete ultrafilters, with the route |
| 4.7 | MetricUltraproductsOfNormedRings §5.1 | yes | yes | stated for every filter with n tending to infinity, nonempty X_i, P_m(i) decreasing |
| 4.7 | LengthSpacesAndPointedLimitsDictionary §1.7 | yes | yes | n : I → ℕ tending to infinity |
| 4.7 | SaturationAndQuantifierElimination §0.4 | yes | yes | comparison only; Keisler's theorem for countably many symbols |
| 4.7 | MetricUltraproductsOfNormedRings §5.3 | yes | yes | comparison only |
| 4.8 | LengthSpacesAndPointedLimitsDictionary §1.7 | yes | yes | a sequence of members with empty intersection |
| 5.10 | MetricUltraproductsOfNormedRings §3.1 | yes | yes | one limit of a real family bounded for U-most i |
| 5.10 | MetricUltraproductsOfNormedRings §3.5 | yes | yes | bounded for U-most i; class 0 exactly when the norm is 0 for U-most i |
| 5.10 | MetricUltraproductsOfNormedRings §3.6 | yes | yes | comparison only; its Check on `Filter.hyperfilter ℕ` |
| Scope | SaturationAndQuantifierElimination §§0.3–0.4 | yes | yes | compared, not used |
| Scope | MeasurableCardinalsAndUltrapowers §2.1 and Layer 4 | yes | yes | compared, not used |

Neither open supplier cites this roadmap; both stand before it in the merge order. The dependency check and the section check, run on this head:

```
depcheck: 111 roadmaps, 506 edges, 0 problem(s)
sections: 0 finding(s) (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Supplier addition: the plan's one entry (convex subrings of ordered fields) is written as §0.13 of this roadmap, with a record and no unit, as the rule for a supplier that is not on main requires; no gap is left. Its statement was reviewed above as a statement: it is at the generality of an arbitrary ordered field, Mathlib has only the ring of finite elements, and no roadmap in the tree states it.

Filed text: 12 sections compared; departures: none. The citations of ValuationsOfOrderedFields (a filed target, not in the tree) are carried as Mathlib's declarations (§2 of that text) and as §0.13 here (§§3, 5(a)); those of MetricUltraproductsOfNormedRings "§6", "§6(b)", "§3", "§7" follow that text to LengthSpacesAndPointedLimitsDictionary §1.7 and to its §§5.1, 3.1 and 3.5, 5.3; the property (S) of filed §7(c) is carried as the statement on polynomial sign conditions. Beyond the filed text: §0.13, §§1.14 and 5.15, §3.6(d), §5.11(g), the Tau Ceti citation in §1.1(d), `Suggested.lean`; each was reviewed above.

Source independence: 12 passages compared with 3 sources (DGL Propositions 2.47, 2.50, 2.66, 2.67 and Definition 2.64 with their proofs; GN Lemma 8.6, Theorems 8.11, 8.21, 8.27, 8.28 and p. 48; ADH Lemmas 3.5.10–3.5.11), none shared beyond formulas and runs of five words; largest share DGL, 35 of 63 printed locators; contents compared with DGL Chapter 2 (sections 1–9) and GN §8: independent (the standard part comes last here and first in DGL, overspill precedes hyperfinite sets here and follows them there, and Layers 0, the many-sorted 1.1, 1.14, 5.11, 5.12 and 5.15 have no counterpart; the order of Layers 1–4 is forced by the needs of 2.3 on 1.2, of 3.4–3.6 on 2.3 and of 4.7–4.9 on 2.3 and 3.5).

Research link: Layers 1–4 are the ultrapower framework that Di Nasso, Goldbring and Lupini (2018) use for Ramsey theory and combinatorial number theory, and §5.12 is their density δ(A, I); the planned HyperfiniteLengthCategories family, built on OpenAI's formal library (2026), takes Layers 1–5. Rests on the README and on DGL's Introduction.

Scope: POSSIBLY OUT OF SCOPE — the published-mathematics test fails for part of the headlines. Field: mathematical logic, nonstandard analysis. Łoś, properness, overspill and saturation are in DGL (arXiv:1709.04076v2 read; the Springer Lecture Notes volume the manifest names was not opened) and GN (unrefereed notes). §5.11(a)–(e) is carried by OpenAI's formal library (HMeasure.lean, REval.lean, opened), which the maintainers' decision 1 covers. §5.11(f)–(g) and §1.1(e), three Lean targets, cite no source. No cited author matches the pull request's author.

## Not verifiable

- The Springer edition of DGL (Lecture Notes in Mathematics 2239) and the Princeton edition of ADH: not held; the README cites the arXiv versions, whose numbers and printed pages I verified.
- The consumers named under "Downstream consumers": no README exists for any of them, so what they "work in" and "state" was checked against their filed targets on the board only (C01).
- Whether the universe of the planned HyperfiniteLengthCategories is an elementary substructure of some *𝔉 containing d(𝔉), as line 475 says: its text is not written.
- Elaboration: I ran no Lean; the elaborated types I compared are those produced for this head before the pass.
- Library near-matches by natural-language search were not available (the search service returned an error); duplication was checked by grep on the pinned sources for the objects.

## Source issues

- **Gap** in GN at Theorem 8.21, printed page 52: the source says every map from a small subset of an internal set A to an internal set B extends internally, with no condition on B; it should be assume B nonempty or A empty, since for an empty subset and B empty no map from a nonempty A exists; affects a stated result.
- **Misprint** in GN at Theorem 8.11, printed page 50: the source says the variables of the power-set sort are y_1 to y_m; it should be y_1 to y_n, as the parameters A_1 to A_n show; affects nothing.
- **Misprint** in DGL at Notation and Conventions, printed page iv: the source says Fin(S) is the set of F contained in X with X finite; it should be the set of F contained in S with F finite; affects nothing.
- **Misprint** in DGL at Proposition 2.75, proof, printed page 21: the source says the family X_a consists of the finite Y with a in X; it should be with a in Y; affects the proof.
- **Misprint** in DGL at Proposition 2.47, proof of (1), printed page 16: the source says the union is the set of t with t in A or x in B; it should be t in B; affects nothing.

## For the human reviewers

- **Scope.** §5.11(f)–(g) (null sets at a convex subring) and §1.1(e) (products of ultrafilters along a well-order) cite no source: the README calls them its own (lines 93 and 408); the ten files of OAI26lib it cites contain no null-set statement.
- **Scope.** GN is a set of lecture notes on its author's page, not refereed; DGL was read as arXiv:1709.04076v2, and its Springer edition was not opened.
- **Licence.** OAI26lib is cited by file and declaration from a public repository under the Apache License 2.0 (as the README states); no declaration of `Suggested.lean` shares a name and statement with it (its `overspill` and `saturation` are stated for its own types).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "942c40ece69e7de84b75812aa961d9206e2e108e", "job": "RT-NonstandardExtensionsAndTransfer~1a", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-l"} -->
