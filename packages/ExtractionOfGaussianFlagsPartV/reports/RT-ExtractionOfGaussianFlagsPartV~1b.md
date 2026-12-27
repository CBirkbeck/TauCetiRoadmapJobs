<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/47465#issuecomment-8112289336 -->
Red team round 1 pass b (claude) of 140b771

Verdict: accepted

**Source independence:** 11 passages compared with 4 sources, none shared; largest share OAI26lib, 26 of 43 source citations; contents compared with OAI26lib: independent.

**Research link:** The four headlines are tools of the proof of the extraction theorem for Gaussian flags (OAI26TSF Theorem 13.5, OpenAI 2026), which the README's Summary names as an input of finiteness of Tate–Shafarevich groups and of two statements on elliptic L-functions; 4.24 is one step of Lindeberg's replacement (Chatterjee 2006, Theorem 1.1). Rests on the README and on the sources read.

**Scope:** in scope by a maintainers' decision — decision 1 (roadmaps whose headline targets and central notions are carried by one of two formal Lean developments) meets the tests of published mathematics, personal mathematics, and importance and fit: all four headlines are declarations of OAI26lib (openai/math, read at commit 25d68c0). Field: mathematics (permutation networks, modular lattices, probability). Cha06 (Ann. Probab. 34, 2006) is compared only.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding (P1 or P2). Two small corrections and two format notes, none blocking. Every statement of the README was compared with the signature of the library declaration behind it, every Check was recomputed, the three statements written here (2.5(b), 2.7(d), the unit added to RandomMatrices) were rederived, and every supplier citation was opened at the supplier's current text.

## C01 — The sentence on locators places every declaration name in one namespace, and most of them sit one level lower

A reader who takes the Conventions at their word ("declaration names in plain type relative to the namespace OAI.NumberTheory.RankCircuits.XTR", in the bullet on statuses, line 60) and searches for `OAI.NumberTheory.RankCircuits.XTR.Stable.rank` or `…XTR.Ray.chain` finds nothing. The files of Dither/ open the namespace `…XTR.Dither` (so `Stable.rank` of Dither/Rank.lean is `…XTR.Dither.Stable.rank`), the files of Lab/ and Lookup/Activate.lean open `…XTR.Lab` (`Ray.chain`, `Cable`, `Bay.Wave.energy`), Lookup/Local.lean and the finite half of Lookup/Rep.lean open `…XTR.Local` (`small_menu`, `echo_at`), and the other files of Lookup/ open `…XTR.Lookup`, several with a further namespace named after the file (`Factors`, `Bisect`, `Partition`, `Line`). Only the internal half of Rep.lean (`Scripts`, `scripts`) is directly under `…XTR`.

The smallest change: "relative to the namespace its file opens, which is OAI.NumberTheory.RankCircuits.XTR followed by Lookup, Local, Dither or Lab (Taylor.lean: OAI.NumberTheory.RankCircuits.Normal)".

## C02 — One clause of 2.6(a) is not a declaration of the library, although the Conventions say every numbered statement outside 2.5(b) and 2.7(d) restates one

The Conventions (line 60) say that every numbered statement of 1.1–4.24 except 2.5(b) and 2.7(d) "restates a declaration with a closed term" of the library. In 2.6(a) (line 189) the clause prof(X, 0) = 0 has no such declaration: Dither/Corner.lean states the increment (`jump`), the value at m (`final_rank`) and `fan_last`, and neither it nor Dither/Rank.lean has a statement about `through X 0`; the filed text (board issue 42167, §6(a)) does not have the clause either. The clause is true (fill(0) = ⊤ and D(X, ⊤) = dim X − dim X = 0, as the route says) and the route of 2.7(b) uses it only through r ≥ 0, so nothing depends on the attribution.

The smallest change: in the Status line of 2.6, "T1; the clause prof(X, 0) = 0 of (a) is written here", or the same words in the list of exceptions of the Conventions.

## N01 — The citations of the five HyperfiniteLengthCategories roadmaps on the lines of needs carry no section sign

The lines of needs and the Dependencies cite these five suppliers as "HyperfiniteLengthCategoriesPartII 4.12" (one full name before every id, as the Conventions explain, line 30). The merge-order check reads these edges: with HyperfiniteLengthCategories, its Part II and its Part VI moved to the end of a copy of the merge order it answers with a `moved:` line naming all three. The check of sections does not resolve an unsigned id, so the ids themselves are checked by no tool; I checked all 35 by hand (table below). When those five roadmaps are in the content repository (on main or as open pull requests), write the ids with their signs (`HyperfiniteLengthCategoriesPartII §4.12`) so that the tools check them; ExtractionOfGaussianFlagsPartIV already writes its Dependencies that way.

## N02 — Four lines of needs leave out a section whose notions the statement uses directly

3.18 defines wires by whole rays and bends them by tame whole curves (3.14) and builds a calibrated system (3.13), and lists §§3.12, 3.15 and 3.16; 3.20 uses beams and opposed pairs (3.13) and lists 3.14–3.19; 3.21 uses high(R, k) (3.15) and wholeness (3.14) and lists §§3.12, 3.13, 3.16, 3.18–3.20; 3.22 uses wholeness (3.14) and lists none of 3.13–3.14. Each missing section is a need of a listed one, so no order changes and no cycle appears; the lines are the filed ones. Adding the sections would let a reader see the direct uses.

## Verified sound

### Gates

The direction check, run as the brief gives it: `depcheck: 169 roadmaps, 960 edges, 0 problem(s)`, no UPWARD, CYCLE or `moved:` line for this roadmap.

The check of sections: `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ControlledPermutationNetworks (pull request 8661 at 43db53a); ContinuousRankLatticesAndFiltrationsPartIII (pull request 7443 at 941929c); ExtractionOfGaussianFlagsPartIV (pull request 9337 at 82f4fb3); ExtractionOfGaussianFlags (pull request 9330 at 33b19a5)` and `sections: 0 finding(s) against feeef11a0d72`.

### Counts

- Declarations read: 14 of 14 (8 definitions, 6 theorems), each against its elaborated type and its README statement. No `set_option`, no `lemma`, no sorry'd data, no `True` placeholder; imports are five Mathlib modules.
- Targets read: 24 sections of 24 (1.1–1.4, 2.5–2.9, 3.10–3.23, 4.24), with every clause, route and Check; and the unit added to RandomMatrices.
- Locators verified: every declaration name on the 24 Locator lines against the cached text of its file (41 files of OAI26lib; a script matched each name to a declaration, none missing, no `sorry` and no `axiom` in any of the files); OAI26TSF Theorem 13.5 (p. 350), §13.2.2 and Definition 13.10 (p. 354), §13.2.6 (p. 365), Definition 13.14 (p. 367), §13.2.7 (p. 371), §13.2.9 (p. 379); OAI26BSD Definition 4.46 and Lemma 4.47 (p. 173); Cha06 Theorem 1.1. All bear what the README says of them.
- Library signatures compared with README clauses: all declarations of Lookup/{Local, Rep, Activate, Compile, Factors}, Dither/{Cone, Corner, Rank, Send, Fix, Codec}, Lab/{Metric, Bay, Wall, Bend, Integer, Reel, Bits, Horn, Fold, Tail, Chord, Cable, Cost, Lift, Glass, Parse, Room, Green, Tray, Slice, Projector, Project} and Taylor.lean, hypothesis by hypothesis (whole against integral, tame against gentle, the sign and moderateness conditions, twins against wires in `Twin.horn`). No clause weaker or stronger than its declaration.
- Checks tested: 51 of 51 in the README and 3 of 3 in the added unit, each recomputed (values in the table below).
- Sibling citations checked: 113 items on lines of needs (57 distinct sections of 10 roadmaps) and 3 of the added unit; table below. The 18 pinned Mathlib names and 3 Tau Ceti names of the contracts exist at the pins in the files named (`Finset.sum_range_sub` is made by `to_additive` from `Finset.prod_range_div`).
- Pinned duplicates: none. `TauCeti.Probability.abs_integral_pi_sub_integral_pi_le` is for product measures; `TauCeti.RankDegree.Semistable` has an ℕ-valued rank and no additive error; neither pin has a replacement inequality for martingale differences.
- Ownership against open work: SamplingFromExpandingNetsPartII (closest by vocabulary after the family) defines a ray as a pair of meters and cites none of the files of Lab/; ExtractionOfGaussianFlagsPartVI cites this roadmap at 1.4, 2.5, 2.9, 3.10–3.14, 3.16–3.23 and 4.24, all existing, and restates none. No second owner found. The definitions `owe` and `hingeSq` of the Lean file are the functions ExtractionOfGaussianFlags §1.2 names `gaussOwe` and `gaussTail` (squared), under other names, as a file that may import no other roadmap must.
- Supplier addition: RandomMatrices on main ends its Layer 2 at 2.6, whose form (a heading, a paragraph ending in `*Needs:*`, then Checks) the unit takes; 2.7 is free and follows no bare section sign there; MartingaleCentralLimitTheorem §1.1 is on main and neither it nor its supplier cites RandomMatrices, so no cycle arises. The unit has no record line and no gap.

### Headline theorems and padding

Headlines of the README: the short menu (1.3), the rank of a random 0/1 map (2.7(b), with 2.7(d)), the wall (3.12(a)), the one-step Gaussian expansions (4.24). Stated: 1.3 as `short_menu`; 2.7(d) as `expected_rank_zeroOneMap` and `expected_cost_zeroOneMap`; 4.24 as `hingeSq_expansion`, `hingeSq_heat`, `hingeSq_heat_step`. Named as not statable, with the missing carriers: 2.7(b) at a scale and 3.12(a). No statable headline is absent. One-tactic probe, by reading: none of the six theorems follows from a definition or from one library lemma (the shortest, `hingeSq_heat`, needs the convolution of two scaled Gaussians and Fubini; the library proves it in fifteen lines); the eight definitions are each used by a stated theorem. No padding.

### Declarations of Suggested.lean

| declaration | context | compared with | instances and values | result |
| --- | --- | --- | --- | --- |
| `hlength` | none | 1.2 | (2, 3) ↦ 4·3·3·5 = 180; (0, n) ↦ 4n; (m, 0) ↦ 0 | agrees |
| `DescendsTo` | `W : Type*` | 1.3, ControlledPermutationNetworks §1.4 | CNOT of bit 1 by bit 2: to {2} true, to {1} false (00, 01 ↦ 00, 11); s = ∅ true for every g | agrees |
| `short_menu` | `Fintype I`, `Fintype U` in the signature | 1.3; library `small_menu` | I empty: L = 0, Γ = {1}, both sides x u; m = 0 forces ℱ empty or I empty; `Function.extend e (g (x ∘ e)) x` is g(x∘e)(i) at e i and x elsewhere; `(List.ofFn w).prod` is w₀⋯w_(L−1), last factor first | true as typed, same generality |
| `zeroOneMap` | semiring, module | 2.7(d) | c = r = 1: A = 1 gives the identity, A = 0 gives 0 | agrees |
| `SemistableAt` | `Fintype Ω` | 2.7(d) | Z = ⊥ forces ε ≥ 0; two axes of k²: 1 ≥ 1 and means 0, 1/2, 0, 1 against 0, 1/2, 1/2, 1 at ε = 0; T ≡ ⊤ needs ε ≥ dim V/2 | agrees |
| `cost` | division ring | 2.7 | identity on V, U: dim V − dim U | agrees |
| `expected_rank_zeroOneMap` | `FiniteDimensional`, `Fintype Ω`, `Nonempty Ω`, `1 ≤ b`, `m = b + b²` all in the signature | 2.7(d) | dim V = 0: 0 ≥ −4mε; two axes at b = 4: mean ≤ 37.49 against the bound 8; ε < 0 vacuous | true by the route (rederived) |
| `expected_cost_zeroOneMap` | same | 2.7(d) | 2m(d/2 + ε) + md − 2(m(d − 4ε) − 4bd) = 8bd + 10mε | true by the route |
| `owe`, `hingeSq`, `gaussWeight` | none | 4.24, ExtractionOfGaussianFlags §1.2 | x = 0: |s|/√(2π), s²/2, 1/2; closed form (s² + x²)Φ(x/s) + sxϕ(x/s), 0.78794 at (1, 0.3) | agree |
| `hingeSq_expansion` | `0 < s` | 4.24(a); library `taylor` | pointwise remainder 0 unless |a| < |y|, then in [−y², y²]; strip probability ≤ 2|y|/(s√(2π)); s = 1, x = 10, y = 0.1: left side < 10⁻¹², bound 0.002 | true |
| `hingeSq_heat` | all real s, t, u | 4.24(b); library `combo` | s = 0: max(x + tZ, 0)² averaged is φ_t; t = 0: identity; u < 0 by symmetry of Z | true |
| `hingeSq_heat_step` | `0 < s` | 4.24(c); library `heat` | x = 0: left side 0; constant 2·1.59577 = 3.19154 | true |

### Statements of the README (the adversarial pass)

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| 1.1 | n = 0; 3-cycle on {1, 2, 3} | one layer has order ≤ 2; (1 3)(1 2) sends 1 ↦ 2 ↦ 3 ↦ 1; 2n = 4 ≥ 2 | holds | none |
| 1.2 | n = 0; m = 0; (m, n) = (2, 3) | empty word; 4n layers of length 1; 75 and 150 ≤ 180 | holds | none |
| 1.3 | I empty; descent dropped (CNOT, s = {1}); relabelling by the 3-cycle | x(u) = x(u); value depends on x(e(2)) ∉ r; the 1 lands at σ(1) = 2 | holds; both hypotheses needed | none |
| 1.4 | I empty; echo of the NOT on two rows | L = 0; bits u₀, u₁ changed, rows disjoint | holds | none |
| 2.5(a), (b) | r = iΔ, b = 4; r ≡ 0; b = 1, 2, 3; column range | 4Δ ≤ 20Δ; step fails as Δ/2 ≤ 0 is false, conclusion (b² − 3b)Δ ≤ 0 false at b = 4; bounds −2Δ, −2Δ, 0; largest column 2b² + b − 1 < 2m | holds; (b) needs r(m, j) ≤ r(m, 2m) only for j ≤ 2m, as stated | none |
| 2.6 | dim V = 1, m = 2, X the second row | prof = 0, 0, 1; slab = ⊥, V; the other direction of fill gives 1, ·, 0 | holds | C02 (attribution of one clause) |
| 2.7(a)–(c) | T ≡ ⊤, T ≡ ⊥, dim V = 0 | ε ≥ dim V/2 forced; bound negative; 0 ≥ −4Mε | holds | none |
| 2.7(d) | two axes, b = 4 and 16 | 2m − m·C(2m, m)/4^m: 40 − 2.507 = 37.49; deficit 9.30 against √(272/π) = 9.30 | holds; the order b of the loss is attained | none |
| 2.8 | f = id; s = (⊥, ⊥), A = U = ⊤, B = Y = ⊥ on dim 2 | cost(id, U) = dim V − dim U; 2 ≤ 0 + 0 + 2 | holds, second cost needed | none |
| 2.9 | inverted key; deal(T, T) | c + (2m − c) = 2M; both coordinates uniform | holds | none |
| 3.10 | dims 1 and 3, a = (⊤, ⊥) | mass 2; dim a = (1/2)/2 = 1/4, not 1/2 | holds | none |
| 3.11 | three lines in a plane; const_c; bit(ℓ₁) | 0 + 0 < 1/2; (res c)² = (res c)²; 1/4 < 1/2 | holds | none |
| 3.12 | two lines; three lines; dim a =ₐ 1 | leak 1/2 with equal dimensions; (x ⊔ b) ⊓ a = ℓ₁ ≠ ⊥ = x ⊓ a; wall a = ⊤ with a ≠ ⊤ | holds; (c) rederived from the modular law | none |
| 3.13 | empty system; const_c, const_(−c); (0, 0) | every mild ray calibrated; res(c)·tr Z − res(c)·tr Z = 0; beam | holds | none |
| 3.14 | f = id, f = 2x, f = x³ at r = 1 | rest = 0; pair doubles; b = 3, g = −1, 0, 1 at −1, 0, 1 and g(1/2) = 1, slope ≤ 6; 3d² + 3d + 1 > d | holds | none |
| 3.15 | r = 1, x = 0; Y = X, j = i; non-integer c | 1/2 − 1/2 = 0; energy 1/4; const_(1/2) against const_(−1/2), d2 = 1 | holds; integrality needed for the flip | none |
| 3.16 | constants 1, 2, 3; (0, 0) | Horn(1, 2, 3) holds, Horn(1, 2, 2) fails at (1, 2) | holds | none |
| 3.17 | g = (1 2), h = (2 3) | gh(1) = 2; the other order reads X(3) | holds | none |
| 3.18 | identity cable; the cable linking ℓ₁ to ℓ₁ and ℓ₂ | Go carried (only ⊤, ⊥ complemented among linked cuts); Horn(0, bit ℓ₁, bit ℓ₂) fails at (0, 1) with no twin over bit ℓ₁ | holds as stated with twins; fails with wires only | none |
| 3.19 | show = id | sh(X) = X (equal integer cuts) | holds | none |
| 3.20 | three lines, c = ⊤ and c = ⊥; f = id | join ⊤, bad 0; join ℓ₂, bad 1; max(x, 0)² + max(−x, 0)² = x²; bad ≤ 2 + 2 + 1 times dim V; (c) rederived both ways | holds | none |
| 3.21 | s = (⊥, ⊤); slice | share 1; share = width | holds | none |
| 3.22 | b = 4; complements; a = b = ⊤ | B/M = 1/5, 32B/M = 32/5; δ = (32B + 20Mε)·dim V; Half at ε = 0; ε ≥ 1 needed | holds | none |
| 3.23 | s = ∅ | echo fixes the columns of r | holds | none |
| 4.24 | x = 0; s = 1, x = 10, y = 0.1; wrong weight | remainder 0; < 10⁻¹² against 0.0100 > 0.002; E|Z|³ = 2√(2/π) | holds | none |
| RandomMatrices §2.7 (added) | n = 1 Gaussian; φ = x²; Rademacher with cos | 0; right side 0 as κ = 0; |cos 1 − e^(−1/2)| = 0.0662 ≤ (1 + 1.5958)/6 = 0.4326; Taylor remainder ≤ min(αy², κ|y|³/6) | holds; route complete | none |
| 4.24, comparison with Cha06 | Theorem 1.1 with f = φ(Σx_j) | A_j = B_j = 0 by the tower property; remaining term (n/6)·L₃·M₃ | the sentence is right | none |

### Citations of other roadmaps on the lines of needs

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | ControlledPermutationNetworks §5.1 | yes (open pull request, head 43db53a) | yes | halving; used through 5.3 |
| 1.1 | ControlledPermutationNetworks §5.3 | yes (open pull request, head 43db53a) | yes | depth 2n − 1 for n ≥ 1 and |X| ≤ 2^n |
| 1.1 | ControlledPermutationNetworks §5.7 | yes (open pull request, head 43db53a) | yes | homomorphisms φ_i from 𝔽₂^A, trivial factors inserted at will |
| 1.1 | ControlledPermutationNetworks §5.8 | yes (open pull request, head 43db53a) | yes | depth 2n − 1 keeping κ; 2(2n − 1) groups respecting the fibres |
| 1.2 | ControlledPermutationNetworks §2.3 | yes (open pull request, head 43db53a) | yes | controlled permutations ctl(q) and moves of the auxiliary set S |
| 1.2 | ControlledPermutationNetworks §6.1 | yes (open pull request, head 43db53a) | yes | words; a word of length L is one of every L′ ≥ L; one fixed sequence with subsequences |
| 1.2 | ControlledPermutationNetworks §6.2 | yes (open pull request, head 43db53a) | yes | an additive layer compiles in length r(2m + 1) with q(s) in its image |
| 1.2 | ControlledPermutationNetworks §7.2 | yes (open pull request, head 43db53a) | yes | the (m, m + 1)-decoder for |A| ≤ 2^m and 2^(m(m+1)) dividing |S| |
| 1.2 | ControlledPermutationNetworks §7.3 | yes (open pull request, head 43db53a) | yes | lengths (2n − 1)(m + 1)(2m + 1) and twice that, n ≥ 1 |
| 1.3 | ControlledPermutationNetworks §1.1 | yes (open pull request, head 43db53a) | yes | maps acting within a set and their extension |
| 1.3 | ControlledPermutationNetworks §1.3 | yes (open pull request, head 43db53a) | yes | copy e_*(g) and σ♯x = x∘σ⁻¹, as 1.3 writes them |
| 1.3 | ControlledPermutationNetworks §1.4 | yes (open pull request, head 43db53a) | yes | descent to s with the same "exactly when"; the action g_s |
| 1.3 | ControlledPermutationNetworks §6.1 | yes (open pull request, head 43db53a) | yes | words; a word of length L is one of every L′ ≥ L; one fixed sequence with subsequences |
| 1.3 | ControlledPermutationNetworks §7.4 | yes (open pull request, head 43db53a) | yes | the fixed sequence on D ∪ I (|I| ≥ 1); the route of 1.3 goes through 1.2(b) and §6.1 |
| 1.4 | HyperfiniteLengthCategories 2.5 | yes (accepted board design) | yes | transfer |
| 1.4 | HyperfiniteLengthCategories 3.6 | yes (accepted board design) | yes | internal maps, predicates, finiteness |
| 1.4 | HyperfiniteLengthCategoriesPartII 5.14 | yes (accepted board design) | yes | (f): internal permutations |
| 1.4 | HyperfiniteLengthCategoriesPartVI 4.13 | yes (accepted board design) | yes | four-point estimate; packets, tapes, menus; Check values 0, 0, 1 before normalising |
| 2.5 | HyperfiniteLengthCategories 4.9 | yes (accepted board design) | yes | legal elements |
| 2.5 | HyperfiniteLengthCategories 4.10 | yes (accepted board design) | yes | legality on internal types |
| 2.5 | HyperfiniteLengthCategories 4.11 | yes (accepted board design) | yes | closure rules of legality |
| 2.5 | HyperfiniteLengthCategoriesPartII 2.6 | yes (accepted board design) | yes | R_G, val, res |
| 2.5 | HyperfiniteLengthCategoriesPartII 2.7 | yes (accepted board design) | yes | legal residue families, small types |
| 2.5 | HyperfiniteLengthCategoriesPartII 4.12 | yes (accepted board design) | yes | residue sums and averages, (b) and (d) |
| 2.5 | HyperfiniteLengthCategoriesPartII 4.13 | yes (accepted board design) | yes | telescoping |
| 2.6 | HyperfiniteLengthCategoriesPartIII 2.7 | yes (accepted board design) | yes | rank–nullity and the modular law |
| 2.6 | HyperfiniteLengthCategoriesPartIII 2.8 | yes (accepted board design) | yes | leakage |
| 2.6 | HyperfiniteLengthCategoriesPartIII 3.9 | yes (accepted board design) | yes | objects and subobjects |
| 2.6 | HyperfiniteLengthCategoriesPartIII 3.12 | yes (accepted board design) | yes | maps, images, preimages, kernels |
| 2.6 | HyperfiniteLengthCategoriesPartIII 4.15 | yes (accepted board design) | yes | hyperfinite products |
| 2.6 | HyperfiniteLengthCategoriesPartIII 4.16 | yes (accepted board design) | yes | the codiagonal and joins |
| 2.6 | HyperfiniteLengthCategoriesPartIII 4.17 | yes (accepted board design) | yes | dimension of a product; (e) D(⋁U, W) ≤ Σ D(U_i, W) |
| 2.7 | HyperfiniteLengthCategories 3.6 | yes (accepted board design) | yes | internal maps, predicates, finiteness |
| 2.7 | HyperfiniteLengthCategories 3.8 | yes (accepted board design) | yes | testable index types |
| 2.7 | HyperfiniteLengthCategories 4.9 | yes (accepted board design) | yes | legal elements |
| 2.7 | HyperfiniteLengthCategories 4.10 | yes (accepted board design) | yes | legality on internal types |
| 2.7 | HyperfiniteLengthCategories 4.11 | yes (accepted board design) | yes | closure rules of legality |
| 2.7 | HyperfiniteLengthCategoriesPartII 4.12 | yes (accepted board design) | yes | residue sums and averages, (b) and (d) |
| 2.7 | HyperfiniteLengthCategoriesPartIII 2.7 | yes (accepted board design) | yes | rank–nullity and the modular law |
| 2.7 | HyperfiniteLengthCategoriesPartIII 3.9 | yes (accepted board design) | yes | objects and subobjects |
| 2.7 | HyperfiniteLengthCategoriesPartIII 4.17 | yes (accepted board design) | yes | dimension of a product; (e) D(⋁U, W) ≤ Σ D(U_i, W) |
| 2.8 | HyperfiniteLengthCategoriesPartIII 2.8 | yes (accepted board design) | yes | leakage |
| 2.8 | HyperfiniteLengthCategoriesPartIII 3.9 | yes (accepted board design) | yes | objects and subobjects |
| 2.8 | HyperfiniteLengthCategoriesPartIII 3.12 | yes (accepted board design) | yes | maps, images, preimages, kernels |
| 2.8 | HyperfiniteLengthCategoriesPartIII 3.14 | yes (accepted board design) | yes | subobjects as objects, quotients |
| 2.8 | HyperfiniteLengthCategoriesPartVI 4.14 | yes (accepted board design) | yes | (a): up(down U) = (U ⊓ hi) ⊔ lo, D(down A, down B) ≤ D(A, B) |
| 2.9 | HyperfiniteLengthCategories 3.6 | yes (accepted board design) | yes | internal maps, predicates, finiteness |
| 2.9 | HyperfiniteLengthCategories 3.8 | yes (accepted board design) | yes | testable index types |
| 2.9 | HyperfiniteLengthCategories 4.9 | yes (accepted board design) | yes | legal elements |
| 2.9 | HyperfiniteLengthCategories 4.10 | yes (accepted board design) | yes | legality on internal types |
| 2.9 | HyperfiniteLengthCategories 4.11 | yes (accepted board design) | yes | closure rules of legality |
| 2.9 | HyperfiniteLengthCategoriesPartII 3.8 | yes (accepted board design) | yes | (e): a legal function on a nonempty testable type attains its extrema |
| 2.9 | HyperfiniteLengthCategoriesPartII 4.12 | yes (accepted board design) | yes | residue sums and averages, (b) and (d) |
| 2.9 | HyperfiniteLengthCategoriesPartIII 4.17 | yes (accepted board design) | yes | dimension of a product; (e) D(⋁U, W) ≤ Σ D(U_i, W) |
| 2.9 | HyperfiniteLengthCategoriesPartVI 4.14 | yes (accepted board design) | yes | (a): up(down U) = (U ⊓ hi) ⊔ lo, D(down A, down B) ≤ D(A, B) |
| 3.10 | HyperfiniteLengthCategories 3.6 | yes (accepted board design) | yes | internal maps, predicates, finiteness |
| 3.10 | HyperfiniteLengthCategories 3.8 | yes (accepted board design) | yes | testable index types |
| 3.10 | HyperfiniteLengthCategories 4.9 | yes (accepted board design) | yes | legal elements |
| 3.10 | HyperfiniteLengthCategories 4.10 | yes (accepted board design) | yes | legality on internal types |
| 3.10 | HyperfiniteLengthCategories 4.11 | yes (accepted board design) | yes | closure rules of legality |
| 3.10 | HyperfiniteLengthCategoriesPartII 4.12 | yes (accepted board design) | yes | residue sums and averages, (b) and (d) |
| 3.10 | HyperfiniteLengthCategoriesPartIV 1.2 | yes (accepted board design) | yes | flags |
| 3.10 | HyperfiniteLengthCategoriesPartIV 1.3 | yes (accepted board design) | yes | the lattice of flags and indicators |
| 3.10 | HyperfiniteLengthCategoriesPartIV 1.4 | yes (accepted board design) | yes | (c) rescoring, (d) X + Y, shift, scale |
| 3.10 | HyperfiniteLengthCategoriesPartIV 2.7 | yes (accepted board design) | yes | tr and over |
| 3.10 | HyperfiniteLengthCategoriesPartIV 3.9 | yes (accepted board design) | yes | the joint frame |
| 3.10 | HyperfiniteLengthCategoriesPartIV 3.10 | yes (accepted board design) | yes | the pairing |
| 3.10 | HyperfiniteLengthCategoriesPartVI 2.7 | yes (accepted board design) | yes | (c): hinge functionals dominated by distances |
| 3.10 | HyperfiniteLengthCategoriesPartVI 3.10 | yes (accepted board design) | yes | d, owe and tail of flags |
| 3.10 | HyperfiniteLengthCategoriesPartVI 4.13 | yes (accepted board design) | yes | four-point estimate; packets, tapes, menus; Check values 0, 0, 1 before normalising |
| 3.11 | HyperfiniteLengthCategoriesPartII 1.1 | yes (accepted board design) | yes | (b): the laws of ≼, ≺, ≤ₐ, =ₐ |
| 3.11 | HyperfiniteLengthCategoriesPartII 2.6 | yes (accepted board design) | yes | R_G, val, res |
| 3.11 | HyperfiniteLengthCategoriesPartII 4.12 | yes (accepted board design) | yes | residue sums and averages, (b) and (d) |
| 3.11 | HyperfiniteLengthCategoriesPartII 4.13 | yes (accepted board design) | yes | telescoping |
| 3.11 | HyperfiniteLengthCategoriesPartIV 3.9 | yes (accepted board design) | yes | the joint frame |
| 3.11 | HyperfiniteLengthCategoriesPartIV 3.10 | yes (accepted board design) | yes | the pairing |
| 3.11 | HyperfiniteLengthCategoriesPartIV 3.11 | yes (accepted board design) | yes | cone identities of the pairing |
| 3.11 | HyperfiniteLengthCategoriesPartVI 2.6 | yes (accepted board design) | yes | (c): d(X + Z, Y + Z) ≤ d(X, Y) and the triangle inequality |
| 3.11 | HyperfiniteLengthCategoriesPartVI 2.7 | yes (accepted board design) | yes | (c): hinge functionals dominated by distances |
| 3.11 | HyperfiniteLengthCategoriesPartVI 3.10 | yes (accepted board design) | yes | d, owe and tail of flags |
| 3.11 | HyperfiniteLengthCategoriesPartVI 4.13 | yes (accepted board design) | yes | four-point estimate; packets, tapes, menus; Check values 0, 0, 1 before normalising |
| 3.12 | ExtractionOfGaussianFlagsPartIV §0.21 | yes (open pull request, head 82f4fb3) | yes | clauses (ii) and (iii) as the contract quotes them; q carries ⊥ and ⊤ |
| 3.12 | ContinuousRankLatticesAndFiltrationsPartIII §2.1 | yes (open pull request, head 941929c) | yes | relative rank rel and its laws |
| 3.12 | ContinuousRankLatticesAndFiltrationsPartIII §2.2 | yes (open pull request, head 941929c) | yes | rd and the sorting inequality (e), from which the subadditivity follows as rd ≥ 0 |
| 3.12 | ContinuousRankLatticesAndFiltrationsPartIII §3.1 | yes (open pull request, head 941929c) | yes | clause (a), equal values under ≤ |
| 3.12 | ContinuousRankLatticesAndFiltrationsPartIII §3.2 | yes (open pull request, head 941929c) | yes | modularity from a strictly increasing valuation |
| 3.12 | HyperfiniteLengthCategoriesPartII 1.1 | yes (accepted board design) | yes | (b): the laws of ≼, ≺, ≤ₐ, =ₐ |
| 3.12 | HyperfiniteLengthCategoriesPartIII 0.21 | yes (accepted board design) | yes | the laws of ContinuousRankLatticesAndFiltrationsPartIII §§2.1, 2.2, 3.1(a)–(b), 3.2 with values in an ordered group |
| 3.12 | HyperfiniteLengthCategoriesPartIII 2.7 | yes (accepted board design) | yes | rank–nullity and the modular law |
| 3.12 | HyperfiniteLengthCategoriesPartIII 2.8 | yes (accepted board design) | yes | leakage |
| 3.14 | HyperfiniteLengthCategoriesPartIV 1.4 | yes (accepted board design) | yes | (c) rescoring, (d) X + Y, shift, scale |
| 3.14 | HyperfiniteLengthCategoriesPartVI 4.12 | yes (accepted board design) | yes | (a) step families, (b) sums of integral flags, ZSeg |
| 3.15 | HyperfiniteLengthCategoriesPartII 4.13 | yes (accepted board design) | yes | telescoping |
| 3.15 | HyperfiniteLengthCategoriesPartIV 1.4 | yes (accepted board design) | yes | (c) rescoring, (d) X + Y, shift, scale |
| 3.15 | HyperfiniteLengthCategoriesPartIV 2.7 | yes (accepted board design) | yes | tr and over |
| 3.15 | HyperfiniteLengthCategoriesPartIV 3.9 | yes (accepted board design) | yes | the joint frame |
| 3.16 | HyperfiniteLengthCategoriesPartII 4.12 | yes (accepted board design) | yes | residue sums and averages, (b) and (d) |
| 3.16 | HyperfiniteLengthCategoriesPartII 4.13 | yes (accepted board design) | yes | telescoping |
| 3.16 | HyperfiniteLengthCategoriesPartIII 4.17 | yes (accepted board design) | yes | dimension of a product; (e) D(⋁U, W) ≤ Σ D(U_i, W) |
| 3.16 | HyperfiniteLengthCategoriesPartIV 1.4 | yes (accepted board design) | yes | (c) rescoring, (d) X + Y, shift, scale |
| 3.16 | HyperfiniteLengthCategoriesPartVI 4.12 | yes (accepted board design) | yes | (a) step families, (b) sums of integral flags, ZSeg |
| 3.17 | HyperfiniteLengthCategoriesPartII 4.12 | yes (accepted board design) | yes | residue sums and averages, (b) and (d) |
| 3.17 | HyperfiniteLengthCategoriesPartII 5.14 | yes (accepted board design) | yes | (f): internal permutations |
| 3.18 | HyperfiniteLengthCategoriesPartII 1.1 | yes (accepted board design) | yes | (b): the laws of ≼, ≺, ≤ₐ, =ₐ |
| 3.19 | HyperfiniteLengthCategoriesPartVI 4.12 | yes (accepted board design) | yes | (a) step families, (b) sums of integral flags, ZSeg |
| 3.20 | ExtractionOfGaussianFlags §2.7 | yes (open pull request, head 33b19a5) | yes | (d) apart, bad, flag transfers; (g)(i), (ii); Check values bad = 0 and 1 on three lines |
| 3.20 | HyperfiniteLengthCategoriesPartII 4.13 | yes (accepted board design) | yes | telescoping |
| 3.21 | HyperfiniteLengthCategoriesPartVI 4.14 | yes (accepted board design) | yes | (a): up(down U) = (U ⊓ hi) ⊔ lo, D(down A, down B) ≤ D(A, B) |
| 3.23 | HyperfiniteLengthCategories 3.6 | yes (accepted board design) | yes | internal maps, predicates, finiteness |
| 3.23 | HyperfiniteLengthCategories 3.8 | yes (accepted board design) | yes | testable index types |
| 3.23 | HyperfiniteLengthCategoriesPartVI 4.13 | yes (accepted board design) | yes | four-point estimate; packets, tapes, menus; Check values 0, 0, 1 before normalising |
| 4.24 | ExtractionOfGaussianFlags §1.2 | yes (open pull request, head 33b19a5) | yes | owe, tail; (d) gives owe(σ, 0) = |σ|/√(2π) and tail(σ, 0)² = σ²/2 |
| 4.24 | StandardDistributions §1.10 | yes (main) | yes | E|X − m|ⁿ = (2v)^(n/2)Γ((n + 1)/2)/√π; 2√(2/π) at n = 3, v = 1 |
| RandomMatrices §2.7 (the added unit) | RandomMatrices §0.1 | yes (main) | yes | product extensions: new coordinates independent of the old ones |
| RandomMatrices §2.7 (the added unit) | RandomMatrices §2.5 | yes (main) | yes | the replacement for independent coordinates, of which the unit is the analogue; the route itself uses Taylor's formula directly |
| RandomMatrices §2.7 (the added unit) | MartingaleCentralLimitTheorem §1.1 | yes (main) | yes | martingale difference arrays, with the index of the σ-algebras shifted by one as the unit says |

The five HyperfiniteLengthCategories roadmaps are accepted designs on the board, neither on main nor open pull requests; they stand before this roadmap in the merge order, and each cited id is a heading of the design with the subject the Conventions give it.

### Copyright, licences and scope

Wording: 11 passages compared with 4 sources (the docstrings of `small_menu`, `taylor`, `heat`, `cone`, `Scripts` and `Stable.rank` in OAI26lib; OAI26TSF §13.2.2, Definition 13.14 and §13.2.9; OAI26BSD Definition 4.46 with Lemma 4.47; Cha06 Theorem 1.1), and a search of the README, the Lean file and the added unit for runs of seven words shared with the 41 cached library files, the two manuscripts and Cha06: the only shared runs are formulas and the titles of the manuscripts. The longest shared run of prose is six words, in the description of the labels of OAI26TSF Definition 13.14 (OAI26TSF line 18321), a list of hypotheses.

Arrangement: OAI26lib has the largest share. Its folders Lookup/, Dither/, Lab/ and the file Taylor.lean hold the subjects of Layers 1 to 4, but the sections do not follow its files: 3.11 draws on five files of two folders, 3.12 on four, 3.23 and 3.11(f) on Lookup/Activate.lean, 1.2(a) is a citation, and 2.5(b), 2.7(d) are not in it. The four layers are the four independent subjects the filed text names; among them only 1.4 → 3.23 and 2.9 → 3.22 are forced by the lines of needs.

Reuse: no table, figure or list is taken over. See the last section for the Lean statement of 1.3.

Source independence: 11 passages compared with 4 sources, none shared; largest share OAI26lib, 26 of 43 source citations; contents compared with OAI26lib: independent.

Research link: The four headlines are tools of the proof of the extraction theorem for Gaussian flags (OAI26TSF Theorem 13.5, OpenAI 2026), which the README's Summary names as an input of finiteness of Tate–Shafarevich groups and of two statements on elliptic L-functions; 4.24 is one step of Lindeberg's replacement (Chatterjee 2006, Theorem 1.1). Rests on the README and on the sources read.

Scope: in scope by a maintainers' decision — decision 1 (roadmaps whose headline targets and central notions are carried by one of two formal Lean developments) meets the tests of published mathematics, personal mathematics, and importance and fit: all four headlines are declarations of OAI26lib (openai/math, read at commit 25d68c0). Field: mathematics (permutation networks, modular lattices, probability). Cha06 (Ann. Probab. 34, 2006) is compared only.

### Filed text

Filed text: 25 sections compared (§§1–25 of board issue 42167, with its preamble and conventions); departures: none.

The corrections of the design round are carried: 3.18(a) states the Horn clause for two twins and a wire, as the filed §18 has it, and the Comparison of 4.24 gives the third derivative 2ϕ(x/s)/s. The filed addition to RandomMatrices is the unit §2.7 with the filed statement and route (the constants M, K written α, κ). Citations follow the filed ones to the ids the board gave those texts (Part IV §12 to ExtractionOfGaussianFlagsPartIV §0.21, checked there). Beyond the filed text, and reviewed above: 2.5(b), 2.7(d), the Checks, the clause prof(X, 0) = 0, the value c₃ = 4√(2/π), and the comparison with Cha06.

## Not verifiable

- That the cited library files compile: they were read as text; nothing was built, as the brief requires.
- The numerical claim of the last Check of 4.24 that (b) holds to 10⁻⁷ at five sample points was not recomputed by quadrature; (b) itself is the library's `combo` and the closed form was rederived.
- The five HyperfiniteLengthCategories suppliers were read as accepted designs; their packages do not exist yet, so the ids cited are those the designs give.

## Source issues

- none

## For the human reviewers

- **Licence.** `short_menu` in `packages/ExtractionOfGaussianFlagsPartV/Suggested.lean` has the statement and most binder names (e, r, s, σ, w, x, u, m) of `small_menu` in openai/math, lean/OAI/NumberTheory/EllipticRank/XTR/Lookup/Local.lean; the manifest records that repository as Apache-2.0.
- **Licence.** `hingeSq_expansion` and `hingeSq_heat_step` have the statements of `taylor` and `heat` in the same repository, file lean/OAI/NumberTheory/EllipticRank/XTR/Taylor.lean, under other names.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "140b77191845cf807686d7bcd216b85cc7ba8db0", "job": "RT-ExtractionOfGaussianFlagsPartV~1b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
