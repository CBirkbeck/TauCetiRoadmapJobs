<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/47465#issuecomment-8113825790 -->
Red team round 2 pass b (claude) of c62f904

Verdict: accepted

**Source independence:** 9 passages compared with 4 sources, and a seven-word scan against 44 texts, none shared beyond formulas and titles; largest share OAI26lib, 24 of 32 section-level source citations; contents compared with OAI26lib (folders, no table of contents) and OAI26TSF §13.2: independent.

**Research link:** the layers are tools of the proof of the extraction theorem for Gaussian flags (OAI26TSF Theorem 13.5, OpenAI 2026), which the README's Summary names as an input of Tate–Shafarevich finiteness and of two statements on elliptic L-functions; 4.24 is one step of a Lindeberg replacement (Chatterjee 2006, Theorem 1.1). Rests on the README and the sources read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics, and importance and fit for the OpenAI collection, whose files Lookup/Local, Dither/Rank, Lab/Wall and Taylor (read at commit 25d68c0) carry 1.3, 2.7(b), 3.12 and 4.24. Field: mathematics (permutation networks, modular lattices, probability). Cha06 (Ann. Probab. 34, 2006) is compared only.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Round 2. Every remark of the two round-1 passes is repaired at this head, or was declined for a reason that holds, and no repair introduced an error. The full pass was run again on all 703 lines of the README, the 14 declarations of `Suggested.lean` and the unit added to RandomMatrices: no finding (P1 or P2); one small correction and two format notes, none blocking.

## Earlier remarks at this head

| round-1 remark | status | repaired passage | witness |
| --- | --- | --- | --- |
| a/C01 (locator "the declaration of rd") | repaired | 3.12 locator: "LB/Projector.lean (Cut.gap, Cut.gap_nonneg, Cut.gap_inf, Cut.gap_sup, Cut.gap_wall)"; 3.22 locator ends "wall_pull, Cut.gap"; table row "the rank distance leak(a, b) + leak(b, a) of dim (3.12) \| rd \| gap" | all five names are declarations of Lab/Projector.lean inside `namespace Cut` (OAI26lib, file read) |
| a/C02 (the RandomMatrices unit at the generality of its route) | repaired | unit: "\|E φ(S) − E φ(sZ)\| ≤ (α/2) ∑ⱼ E\|vⱼ − σⱼ²\| + ∑ⱼ E min(α ξⱼ², κ\|ξⱼ\|³/6) + ∑ⱼ E min(α σⱼ² Z², κ σⱼ³ \|Z\|³/6)", then "In particular, when the conditional variances are constant … the first sum vanishes" | route redone (below); ξ₁ a sign, σ₁ = 0, φ = x²: 1 ≤ 1 + 0 + 0; the filed constant-variance statement stays as the case vⱼ = σⱼ² |
| a/N01 and b/C01 (namespace of the library's names) | repaired | Conventions: "relative to the namespace in which their file declares them: OAI.NumberTheory.RankCircuits.XTR.Dither for the files of DI; XTR.Lab for those of LB and for LK/Activate.lean; XTR.Local for LK/Local.lean and the echoes of LK/Rep.lean; XTR.Lookup for the other files of LK; XTR itself for the structure Lab … ; and OAI.NumberTheory.RankCircuits.Normal for Taylor.lean" | the `namespace` lines of the 41 cited files, read one by one, agree with every clause |
| a/N02 (needs items named by no route) | repaired | 1.1: "built by the halving of ControlledPermutationNetworks §5.1"; 1.3: "for \|I\| ≥ 1, ControlledPermutationNetworks §7.4 states this fixed sequence, of length (2\|I\| − 1)(m + 1)(2m + 1) ≤ L before padding"; 3.12: "clause (iii) gives modularity, there by ContinuousRankLatticesAndFiltrationsPartIII §3.2 and … §3.1(a)" | ControlledPermutationNetworks §7.4 at its open head has the addresses ℱ × {subsets of I}, π = g_s or 1, and that length; ExtractionOfGaussianFlagsPartIV §0.21 routes modularity through §3.2, whose own route ends with §3.1(a) |
| a/N03 (one function, two Lean names) | repaired | docstrings of `owe` ("names it `gaussOwe`") and `hingeSq` ("the square of `gaussTail`") | both are definitions of `TauCetiRoadmap/ExtractionOfGaussianFlags/Suggested.lean` at its open head, with the bodies of `owe` and of √`hingeSq` |
| a/N04 ("written with this roadmap") | repaired | Scope: "is a section of RandomMatrices, at the end of that roadmap's Layer 2; RandomMatrices owns it" | the process words are gone |
| b/C02 (prof(X, 0) = 0 is no library declaration) | repaired | Conventions: "except 2.5(b), 2.7(d) and the clause prof(X, 0) = 0 of 2.6(a)"; 2.6 Status: "T1; the clause prof(X, 0) = 0 of (a) written here"; locator now names jump, final_rank, fan_last | the three names are declarations of Dither/Corner.lean; fill(0) = ⊤ gives D(X, ⊤) = dim X − dim X = 0 |
| b/N01 (unsigned ids for the five HyperfiniteLengthCategories roadmaps) | declined by the repair; the reason holds | Conventions, "Citations of the family's suppliers", unchanged | on a copy with the signs written, the check of sections answers "no roadmap has that name" for 91 citations; a bare id after the name of a roadmap it can read is read as a signed one (a deliberately wrong bare id of ControlledPermutationNetworks was reported "not in the README"), so the ids will be checked as soon as those roadmaps are in the repository. Not raised again |
| b/N02 (direct uses missing from four needs lines) | repaired | 3.18: "§§3.12, 3.13, 3.14, 3.15 and 3.16"; 3.20 adds 3.13; 3.21 adds 3.14 and 3.15; 3.22 adds 3.14; the Dependencies bullets follow | all earlier sections of Layer 3; the check of sections reports no cycle |

New text the repairs brought in, each recomputed: the general inequality of the unit and its Check "the first sum is needed"; the clause of the 4.24 Comparison bounding the second-moment term of [Cha06, Theorem 1.1] by the first sum (conditional Jensen, E\|E[vⱼ − σⱼ² \| ξ₁, …, ξⱼ₋₁]\| ≤ E\|vⱼ − σⱼ²\|, and sup\|φ″\| ≤ α); the three route clauses; the table row. None is false.

There are no findings.

## C01 — The route of 3.11(e) cites, for an inequality between flags, the clause that states it for points of the cone

A reader who follows the pointer in the route of 3.11(e) (line 317, "d(X + Z, Y + Z) ≤ d(X, Y) pointwise (HyperfiniteLengthCategoriesPartVI §2.6(c))") finds the inequality for points of the pair-law cone Pt(V), not for flags: §2.6 of that roadmap's accepted design is routed "for the pair-law cone Pt(V)", and the distance of two flags is defined later, in its §3.10, as that of their fine points. The flag form is clause (a) of its §4.13, d(X + Z, Y + W) ≤ d(X, Y) + d(Z, W), taken at W = Z with d(Z, Z) = 0, and that is the clause the filed text cites here (§11(e) of board issue 42167: "HLC Part VI §13(a)"). Nothing is false, since §§2.6, 3.10 and 4.13 are all on the needs line of 3.11 and fine points commute with + (§3.10(a)). The smallest change: cite §4.13(a) as filed, or add "through the fine points of §3.10(a)".

## N01 — The RandomMatrices contract says its §2.5 is compared at 4.24, and 4.24 does not name it

The last sentence of the contract "From TauCetiRoadmap.RandomMatrices" (line 692) says §2.5 is compared at 4.24; the Comparison of 4.24 names RandomMatrices §2.7 and the Tau Ceti declaration for independent coordinates, never §2.5, and the list "Compared only" (line 696) has §§2.7 and 10.1 alone. Name §2.5 beside the Tau Ceti declaration in 4.24, or drop the clause.

## N02 — `IsCompl` is listed under a file that does not declare it

The Mathlib contract (line 642) gives `IsCompl` on the line of `Mathlib/Order/ModularLattice.lean`; at the pin it is declared in `Mathlib/Order/Disjoint.lean`. Name that file, or separate the item.

## Verified sound

### Gates

The direction check, as given: `depcheck: 168 roadmaps, 953 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. With HyperfiniteLengthCategoriesPartVI moved to the end of a copy of the merge order it answers with a `moved:` line for that supplier, so the edges to the five design-stage suppliers are read.

The check of sections, as given: `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ControlledPermutationNetworks (pull request 8661 at 43db53a); ContinuousRankLatticesAndFiltrationsPartIII (pull request 7443 at 941929c); ExtractionOfGaussianFlagsPartIV (pull request 9337 at 82f4fb3); ExtractionOfGaussianFlags (pull request 9330 at 33b19a5)` and `sections: 0 finding(s) against 41ded93226f8 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.

### Counts

- Declarations read: 14 of 14 (8 definitions, 6 theorems), each against its elaborated type and its README statement. The file has no `variable` line: every binder stands in its declaration's own signature, so none can be lost. No `set_option`, no `lemma`, no sorry'd data, no placeholder; five Mathlib imports by module. No Lean was run (read-only pass); nothing in the file changed in substance since the elaboration the repair reports (two docstrings).
- Targets read: 24 sections of 24 with every clause, route and Check, the Conventions, the contracts, and the added unit.
- Locators verified: 207 declaration names on the 24 Locator lines, each matched to a declaration of its file among the 41 cited files of OAI26lib (none missing; no `sorry` and no `axiom` in any of the 41); signatures compared with the README for small_menu, Pres, move, localize, length, cone, Stable, Stable.rank, Stable.cost_bound, taylor, combo, heat, taylorC, curve, wall_le, wall_dim_le, wall_eq_iff, wall_eq_bot, wall_eq_top (hypotheses and constants agree; `length m n = (4n)((m + 1)(m + 1 + m))` is hlength). OAI26TSF Theorem 13.5 (p. 350; OAI26TSF line 17455), §13.2.2 and Definition 13.10 (p. 354), §13.2.6 (p. 365), Definition 13.14 (p. 367), §13.2.7 (p. 371), §13.2.9 (p. 379); OAI26BSD Definition 4.46 and Lemma 4.47 (p. 173); Cha06 Theorem 1.1 (Cha06 lines 56–67). All at the places the README gives.
- Checks tested: 51 of the README and 4 of the unit, recomputed (values below).
- Sibling citations checked: 113 items on lines of needs and 3 of the unit (table below); and the compared sections ContinuousRankLatticesAndFiltrationsPartII §4.5, ContinuousRankLatticesAndFiltrationsPartIII §3.3, RandomMatrices §§2.5 and 10.1 exist with the subjects given.
- Pinned names: 18 Mathlib names and 3 Tau Ceti names of the contracts, all present at the pins, 17 of the Mathlib names in the files the contracts give and one in another file (N02) (`Finset.sum_range_sub` is the additive form of `Finset.prod_range_div`, same file; `TauCeti.RankDegree` has an ℕ-valued strictly monotone modular rank and a supermodular degree, and `Semistable a b` is the slope condition the Comparison of 2.7 unfolds).
- Pinned duplicates: none. `TauCeti.Probability.abs_integral_pi_sub_integral_pi_le` is for product measures; the Tau Ceti files under Probability/Martingale and Probability/CentralLimitTheorem prove convergences in law and the control of row maxima, and none compares a row of martingale differences with Gaussians by a finite bound; MartingaleCentralLimitTheorem (main) states convergences in law and no finite replacement bound.
- Ownership against open work: ExtractionOfGaussianFlagsPartVI at its open head cites this roadmap at 1.4, 2.5, 2.9, 3.10–3.14, 3.16–3.23 and 4.24, all present under those ids, restates none, and names the martingale replacement as a comparison; ControlledPermutationNetworks §7.4 owns the fixed sequence on D ∪ I and names 1.3 as its form inside a larger set. No declaration of `Suggested.lean` has the fully qualified name of a declaration of a readable roadmap.
- Supplier addition: RandomMatrices on main ends its Layer 2 at `### 2.6` (a paragraph ending in `*Needs:*`, then Checks), the form the unit takes; 2.7 is free, and "2.7" occurs in that README only after the source keys T and V. MartingaleCentralLimitTheorem and its one roadmap supplier cite RandomMatrices nowhere, so the new edge closes no cycle. RandomMatrices' `Suggested.lean` has no declaration for §2.5, so none is owed. The unit has no record line, no gap and no source line; its statement follows from its route.
- Policy: the change is the package's folder and the one unit; no machine path, pull-request number, process narrative, `gap:` token or "must provide" line in the README, the Lean file, the unit or the manifest.

### Headline theorems and padding

Headlines of the README: the short menu (1.3); the rank and cost of a random 0/1 map (2.7(b), (c), general form 2.7(d)); the wall (3.12(a)); the one-step Gaussian expansions (4.24). Stated: 1.3, 2.7(d), 4.24(a)–(c). Named in the module docstring as not statable, with the carriers missing: 2.7(b) at a scale and 3.12(a); neither pinned library has internal types, scales, R_G, length categories or flags. No statable headline is absent. By reading: none of the six theorems follows from a definition or one library lemma, and each of the eight definitions has a real body and occurs in a stated theorem. No padding.

| declaration | context | compared with | instances and values | result |
| --- | --- | --- | --- | --- |
| `hlength` | none | 1.2 | (2, 3) ↦ 4·3·3·5 = 180; (0, n) ↦ 4n; (m, 0) ↦ 0; (1, 1) ↦ 24 | agrees |
| `DescendsTo` | `{W : Type*}` | 1.3; ControlledPermutationNetworks §1.4 | CNOT of bit 1 by bit 2: s = {1} fails (00, 01 ↦ 00, 11), s = {2} holds; s = ∅ holds for every g | agrees |
| `short_menu` | `[Fintype I] [Fintype U]` in the signature | 1.3; library small_menu | I empty: L = 0, empty product, both sides x u; m = 0 with I nonempty forces ℱ empty; free places for σ: \|r\| − \|s\| ≥ m(m + 1) + \|I\| − \|s\|; `Function.extend e (g (x ∘ e)) x` is g(x∘e)(i) at e i and x elsewhere; `(List.ofFn w).prod` is w₀⋯w_(L−1), last factor first (and the statement is invariant under reversing w) | true as typed, at the README's generality |
| `zeroOneMap` | semiring, module, `{c r : ℕ}` | 2.7(d) | row i of the image is the sum of v_j over j with A j i | agrees |
| `SemistableAt` | division ring, `[Fintype Ω]` | 2.7(d) | Z = ⊥ forces ε ≥ 0 (Ω nonempty in the theorems); two axes of k² at ε = 0: 1 ≥ 1, means 0, 1/2, 0, 1 against 0, 1/2, 1/2, 1 | agrees |
| `cost` | division ring, two modules | 2.7 | identity on V at U: dim V − dim U; target V^m has finrank m·dim V | agrees |
| `expected_rank_zeroOneMap` | `FiniteDimensional`, `Fintype Ω`, `Nonempty Ω`, `1 ≤ b`, `m = b + b²` all present | 2.7(d) | dim V = 0: −4mε ≤ 0; dim V = 1, T = (⊤, ⊥) at ε = 0: bound b² − 3b against a mean of order m − b/(2√π); two axes at b = 4: 8 ≤ 37.49 | true by the route, redone |
| `expected_cost_zeroOneMap` | same | 2.7(d) | 2m(d/2 + ε) + md − 2(m(d − 4ε) − 4bd) = 8bd + 10mε | follows |
| `owe`, `hingeSq`, `gaussWeight` | none | 4.24; ExtractionOfGaussianFlags §1.2 | at x = 0: \|s\|/√(2π), s²/2, 1/2; φ₁(0.3) = 1.09·0.617911 + 0.3·0.381388 = 0.78794 | agree |
| `hingeSq_expansion` | `0 < s` | 4.24(a); library taylor | pointwise remainder: 0 if a, a + y have one sign; −(a + y)² or (a + y)² otherwise, of modulus < y², only when \|a\| < \|y\|; P(\|sZ + x\| < \|y\|) ≤ 2\|y\|/(s√(2π)) | true |
| `hingeSq_heat` | all real s, t, u | 4.24(b); library combo | s = 0, t = 0, u < 0 covered: both sides depend on s², t², u² only | true |
| `hingeSq_heat_step` | `0 < s` | 4.24(c); library heat | first-order term 2t·E Z·owe = 0, second w·t²·E Z² = w·t², remainder ≤ 2(\|t\|/s)t²E\|Z\|³; x = 0 gives 0 | true |

### The adversarial pass

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| Words (Conventions) | NOT of bit 1, CNOT of bit 2 by bit 1, on 00 | gh ↦ 10, hg ↦ 11 | as stated | none |
| Precisions | terms 1/n over [n] | sum 1 with each term p-tiny | hypothesis needed, as stated | none |
| 1.1 | 3-cycle; fibres {1, 2}, {3, 4}; n = 0 | (1 3)(1 2): 1 ↦ 2, 2 ↦ 3, 3 ↦ 1; f(δ)² = f(0) = 1; (1 3)(2 4) respects, does not keep | true | none |
| 1.2 | m = 0; n = 0; (m, n) = (2, 3) | 4n; empty word; 75 and 150 ≤ 180 | true | none |
| 1.3 | I empty; σ = (1 2 3) on e₁; CNOT at s = {1}; u ∈ r off e(I) | x(u) = x(u); σ♯e₁ = e₂; value depends on x(e(2)) ∉ r; three cases all fixed by the word | true; route complete; the supplier's §6.1 gives one sequence with subsequences omitting only scratch moves | none |
| 1.4 | NOT on two rows; \|I\|ₕ = 0 | two disjoint flips; empty word | transfers of 1.2, 1.3 | none |
| 2.5(a), (b) | route redone; r = iΔ; r ≡ 0; b = 1, …, 4 | two steps added: Δ − 2η ≤ [r(b+i+1, 2i+j+2) − r(b+i, 2i+j)] + v(j+2) + v(j+1)/2 − (3/2)v(j) = … + w(j+1) − w(j); largest column 2b² + b − 2 < 2m; (b + b²)(Δ − 2η) − 4bΔ = b²(Δ − 2η) − 3bΔ − 2bη; (b² − 3b)Δ = −2Δ, −2Δ, 0, 4Δ | true | none |
| 2.6 | dim V = 1, m = 2, X the second row; (b), (c) redone | prof = 0, 0, 1; slab = ⊥, V; increment = dim V − [dim(X ⊔ fill(i)) − dim(X ⊔ fill(i+1))] = dim slab; col(A, j) − col(A⟨i, j⟩, j) = ±single_i | true | none |
| 2.7(a)–(d) | Z = ⊥, ⊤; two axes; step of 2.5 from 2.6(c) | ε ≥ 0; 20·C(40, 20)/4²⁰ = 2.507; step with Δ = dim V, η = 2ε after averaging over A (the flip is a bijection) and resampling x_j | true over a division ring | none |
| 2.8 | f = id; dim 2, s = (⊥, ⊥) | cost(id, U) = dim V − dim U; (d) reads 2 ≤ 0 + 0 + 2; (c): dim(A ⊔ B) ≤ dim(U ⊓ ker f) + D(fA, fB) + dim B | true | none |
| 2.9 | invert; choice of y | counts c and 2m − c; avg_y(d(y) + d(invert y)) ≤ 4β with d ≥ 0 | true | none |
| 3.10 | dims 1 and 3 | mass 2; (1/2)/2 = 1/4, not 1/2 | true | none |
| 3.11 | three lines; const_c; chain | bit ℓ₁ + bit ℓ₂ = const_1 (cuts V, V, 0); 0 + 0 < 1/2; (1/2)² < 1/2; c(n) − c(0) = d/(1 + d), d/(1 + d)² ≤ 1/4 | true; C01 on one pointer | C01 |
| 3.12 | two lines; three lines; (b), (c) redone | leak 1/2; (x ⊔ b) ⊓ a = ℓ₁ ≠ ⊥; leak(c, (c⊓a) ⊔ (c⊓b)) = dim c − dim(c⊓a) − dim(c⊓b) + dim(c⊓a⊓b); (p ⊔ a) ⊓ (q ⊔ a) = a ⊔ (p ⊓ (q ⊔ a)) ≤ a ⊔ (p ⊓ q) for p, q ≤ b | true; the case Λ = R_G, N = p-tiny, val = dim of the supplier's quotient | none |
| 3.13 | empty system; const_c, const_(−c) | res(c)·tr Z − res(c)·tr Z = 0 | true | none |
| 3.14 | f = id, 2x, x³ at r = 1 | rest = 0; b = 3, g(0) = 0, g(1/2) = min(1, 3) = 1, g(1) = min(3, 1) = 1; 3d² + 3d + 1 > d | true | none |
| 3.15 | integer x; Y = X; non-integer c | [(x + r) − (r − x)]/2 = x; 1/4; 1/2 against −1/2 | true | none |
| 3.16 | constants 1, 2, 3; zero wave | ⊤ ⊓ ⊤ ≰ ⊥ at (1, 2) | true | none |
| 3.17 | g = (1 2), h = (2 3) | X(g(h(1))) = X(2); X(h(g(1))) = X(3) | true | none |
| 3.18 | identity cable; ℓ₁ linked to ℓ₁ and ℓ₂ | complemented linked cuts are ⊤, ⊥ only, so Go is carried; Horn(0, bit ℓ₁, bit ℓ₂) fails at (0, 1) | consistent with (a) | none |
| 3.19 | show = id; show(⊥) | leak(show ⊤, show ⊥) ≤ 1 − dim show ⊥, so dim show ⊥ ≤ₐ 0 | true | none |
| 3.20 | (c) both ways; three lines; f = id | a = e ⊔ (a ⊓ a′) = e; a ⊓ b = (a⊓b⊓c) ⊔ (b ⊓ a ⊓ b′); joins ⊤ and ℓ₂; bad = 0 and 1 as in the supplier's Checks; max(x, 0)² + max(−x, 0)² = x² | true (apart ≤ dim V, so bad ≤ 3·dim V; the stated 5·dim V holds) | none |
| 3.21 | full tray; slice | share 1; share = width | true | none |
| 3.22 | b = 4; complements; ⊤, ⊤ | B/M = 1/5; 4(8B·d + 10M·εd/2) = (32B + 20Mε)d; Half(⊤, ⊤, ε) needs ε ≥ 1 | true | none |
| 3.23 | s = ∅; s ≠ ∅ | echo fixes r; \|r\| ≥ n ≥ m(m + 1) + \|I\|ₕ | true | none |
| 4.24 | x = 0; (1, 10, 0.1); c₃ | 0; 103.01 − 101 − 2 − 0.01 = 0 against 0.0100 > 0.002 with the reversed weight; 2·1.59577 = 3.19154 | true | none |
| 4.24, Comparison with Cha06 | f = φ(Σ x_j) in Theorem 1.1 | A_j = 0; B_j ≤ E\|vⱼ − σⱼ²\|; third term (n/6)·L₃·M₃ with M₃ ≥ max_j(E\|ξ_j\|³ + σ_j³E\|Z\|³) | sentence right | none |
| RandomMatrices §2.7 (added unit) | route redone; φ = x²; sign with cos; sign with σ = 0 | remainders 2α·y²/2 and κ\|y\|³/6; first-order terms 0; second-order difference ½E[hⱼ″(Sⱼ₋₁)(vⱼ − σⱼ²)]; 0 = 0; 0.0662 ≤ 0.4326; 1 ≤ 1 | true | none |

### Citations of other roadmaps on the lines of needs

"Accepted board design" means the design of that roadmap accepted on the board, the only text of it there is (see Not verifiable). "Clauses read" means the clauses the routes name were read this round; "heading and subject" that the section exists under that id with the subject the README gives it.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | ControlledPermutationNetworks §5.1 | yes (open head 43db53a) | yes | heading and subject; Halving a permutation of Y × 𝔽₂ |
| 1.1 | ControlledPermutationNetworks §5.3 | yes (open head 43db53a) | yes | heading and subject; Rearrangeable networks of depth 2n − 1 |
| 1.1 | ControlledPermutationNetworks §5.7 | yes (open head 43db53a) | yes | heading and subject; Factorisations additive in an address |
| 1.1 | ControlledPermutationNetworks §5.8 | yes (open head 43db53a) | yes | heading and subject; Partitions |
| 1.2 | ControlledPermutationNetworks §2.3 | yes (open head 43db53a) | yes | heading and subject; Controlled permutations and scratch moves |
| 1.2 | ControlledPermutationNetworks §6.1 | yes (open head 43db53a) | yes | clauses read; Gate families and words |
| 1.2 | ControlledPermutationNetworks §6.2 | yes (open head 43db53a) | yes | clauses read; Decoders and the compilation of an additive layer |
| 1.2 | ControlledPermutationNetworks §7.2 | yes (open head 43db53a) | yes | heading and subject; The decoder over the field with 2^(m+1) elements |
| 1.2 | ControlledPermutationNetworks §7.3 | yes (open head 43db53a) | yes | clauses read; Tables of permutations |
| 1.3 | ControlledPermutationNetworks §1.1 | yes (open head 43db53a) | yes | heading and subject; Maps acting within a set; extension |
| 1.3 | ControlledPermutationNetworks §1.3 | yes (open head 43db53a) | yes | clauses read; Copies along injections and relabellings |
| 1.3 | ControlledPermutationNetworks §1.4 | yes (open head 43db53a) | yes | clauses read; Descent to a finite set |
| 1.3 | ControlledPermutationNetworks §6.1 | yes (open head 43db53a) | yes | clauses read; Gate families and words |
| 1.3 | ControlledPermutationNetworks §7.4 | yes (open head 43db53a) | yes | clauses read; A fixed sequence for a finite set of bit permutations |
| 1.4 | HyperfiniteLengthCategories 2.5 | yes (accepted board design) | yes | heading and subject; Transfer and the quotation |
| 1.4 | HyperfiniteLengthCategories 3.6 | yes (accepted board design) | yes | heading and subject; Internal maps, predicates, finiteness, the index |
| 1.4 | HyperfiniteLengthCategoriesPartII 5.14 | yes (accepted board design) | yes | heading and subject; The collection's sequences of scales; internal permutations |
| 1.4 | HyperfiniteLengthCategoriesPartVI 4.13 | yes (accepted board design) | yes | clauses read; Midpoints, quadrilateral gaps, rectangles, tapes |
| 2.5 | HyperfiniteLengthCategories 4.9 | yes (accepted board design) | yes | heading and subject; Spaces, laws, plots, legal elements |
| 2.5 | HyperfiniteLengthCategories 4.10 | yes (accepted board design) | yes | heading and subject; Legality on internal types |
| 2.5 | HyperfiniteLengthCategories 4.11 | yes (accepted board design) | yes | heading and subject; Closure rules of legality |
| 2.5 | HyperfiniteLengthCategoriesPartII 2.6 | yes (accepted board design) | yes | heading and subject; The residue field and the residue map |
| 2.5 | HyperfiniteLengthCategoriesPartII 2.7 | yes (accepted board design) | yes | heading and subject; Legal residue families; small types |
| 2.5 | HyperfiniteLengthCategoriesPartII 4.12 | yes (accepted board design) | yes | clauses read; Residue sums and averages at a scale |
| 2.5 | HyperfiniteLengthCategoriesPartII 4.13 | yes (accepted board design) | yes | heading and subject; Telescoping over internal subsets |
| 2.6 | HyperfiniteLengthCategoriesPartIII 2.7 | yes (accepted board design) | yes | heading and subject; Detection, length, rank–nullity and modularity for zones |
| 2.6 | HyperfiniteLengthCategoriesPartIII 2.8 | yes (accepted board design) | yes | heading and subject; Leakage of zones |
| 2.6 | HyperfiniteLengthCategoriesPartIII 3.9 | yes (accepted board design) | yes | heading and subject; Objects, elements and subobjects |
| 2.6 | HyperfiniteLengthCategoriesPartIII 3.12 | yes (accepted board design) | yes | heading and subject; Maps, images and kernels |
| 2.6 | HyperfiniteLengthCategoriesPartIII 4.15 | yes (accepted board design) | yes | heading and subject; Hyperfinite products and meets |
| 2.6 | HyperfiniteLengthCategoriesPartIII 4.16 | yes (accepted board design) | yes | heading and subject; Codiagonal, hyperfinite sums and joins |
| 2.6 | HyperfiniteLengthCategoriesPartIII 4.17 | yes (accepted board design) | yes | clauses read; Weights and the dimension of a hyperfinite product |
| 2.7 | HyperfiniteLengthCategories 3.6 | yes (accepted board design) | yes | heading and subject; Internal maps, predicates, finiteness, the index |
| 2.7 | HyperfiniteLengthCategories 3.8 | yes (accepted board design) | yes | heading and subject; The horizon and testable index types |
| 2.7 | HyperfiniteLengthCategories 4.9 | yes (accepted board design) | yes | heading and subject; Spaces, laws, plots, legal elements |
| 2.7 | HyperfiniteLengthCategories 4.10 | yes (accepted board design) | yes | heading and subject; Legality on internal types |
| 2.7 | HyperfiniteLengthCategories 4.11 | yes (accepted board design) | yes | heading and subject; Closure rules of legality |
| 2.7 | HyperfiniteLengthCategoriesPartII 4.12 | yes (accepted board design) | yes | clauses read; Residue sums and averages at a scale |
| 2.7 | HyperfiniteLengthCategoriesPartIII 2.7 | yes (accepted board design) | yes | heading and subject; Detection, length, rank–nullity and modularity for zones |
| 2.7 | HyperfiniteLengthCategoriesPartIII 3.9 | yes (accepted board design) | yes | heading and subject; Objects, elements and subobjects |
| 2.7 | HyperfiniteLengthCategoriesPartIII 4.17 | yes (accepted board design) | yes | clauses read; Weights and the dimension of a hyperfinite product |
| 2.8 | HyperfiniteLengthCategoriesPartIII 2.8 | yes (accepted board design) | yes | heading and subject; Leakage of zones |
| 2.8 | HyperfiniteLengthCategoriesPartIII 3.9 | yes (accepted board design) | yes | heading and subject; Objects, elements and subobjects |
| 2.8 | HyperfiniteLengthCategoriesPartIII 3.12 | yes (accepted board design) | yes | heading and subject; Maps, images and kernels |
| 2.8 | HyperfiniteLengthCategoriesPartIII 3.14 | yes (accepted board design) | yes | heading and subject; Subobjects as objects, quotients, leakage of subobjects |
| 2.8 | HyperfiniteLengthCategoriesPartVI 4.14 | yes (accepted board design) | yes | clauses read; Sectors and induced flags |
| 2.9 | HyperfiniteLengthCategories 3.6 | yes (accepted board design) | yes | heading and subject; Internal maps, predicates, finiteness, the index |
| 2.9 | HyperfiniteLengthCategories 3.8 | yes (accepted board design) | yes | heading and subject; The horizon and testable index types |
| 2.9 | HyperfiniteLengthCategories 4.9 | yes (accepted board design) | yes | heading and subject; Spaces, laws, plots, legal elements |
| 2.9 | HyperfiniteLengthCategories 4.10 | yes (accepted board design) | yes | heading and subject; Legality on internal types |
| 2.9 | HyperfiniteLengthCategories 4.11 | yes (accepted board design) | yes | heading and subject; Closure rules of legality |
| 2.9 | HyperfiniteLengthCategoriesPartII 3.8 | yes (accepted board design) | yes | clauses read; Extrema of legal families |
| 2.9 | HyperfiniteLengthCategoriesPartII 4.12 | yes (accepted board design) | yes | clauses read; Residue sums and averages at a scale |
| 2.9 | HyperfiniteLengthCategoriesPartIII 4.17 | yes (accepted board design) | yes | clauses read; Weights and the dimension of a hyperfinite product |
| 2.9 | HyperfiniteLengthCategoriesPartVI 4.14 | yes (accepted board design) | yes | clauses read; Sectors and induced flags |
| 3.10 | HyperfiniteLengthCategories 3.6 | yes (accepted board design) | yes | heading and subject; Internal maps, predicates, finiteness, the index |
| 3.10 | HyperfiniteLengthCategories 3.8 | yes (accepted board design) | yes | heading and subject; The horizon and testable index types |
| 3.10 | HyperfiniteLengthCategories 4.9 | yes (accepted board design) | yes | heading and subject; Spaces, laws, plots, legal elements |
| 3.10 | HyperfiniteLengthCategories 4.10 | yes (accepted board design) | yes | heading and subject; Legality on internal types |
| 3.10 | HyperfiniteLengthCategories 4.11 | yes (accepted board design) | yes | heading and subject; Closure rules of legality |
| 3.10 | HyperfiniteLengthCategoriesPartII 4.12 | yes (accepted board design) | yes | clauses read; Residue sums and averages at a scale |
| 3.10 | HyperfiniteLengthCategoriesPartIV 1.2 | yes (accepted board design) | yes | heading and subject; Flags |
| 3.10 | HyperfiniteLengthCategoriesPartIV 1.3 | yes (accepted board design) | yes | heading and subject; Cutwise operations, the lattice of flags and indicators |
| 3.10 | HyperfiniteLengthCategoriesPartIV 1.4 | yes (accepted board design) | yes | clauses read; Combining scores, the cone operations and moves |
| 3.10 | HyperfiniteLengthCategoriesPartIV 2.7 | yes (accepted board design) | yes | heading and subject; Trace, distances and leakage |
| 3.10 | HyperfiniteLengthCategoriesPartIV 3.9 | yes (accepted board design) | yes | heading and subject; The joint frame of two flags |
| 3.10 | HyperfiniteLengthCategoriesPartIV 3.10 | yes (accepted board design) | yes | heading and subject; Supermodular lifts, moments and the pairing |
| 3.10 | HyperfiniteLengthCategoriesPartVI 2.7 | yes (accepted board design) | yes | clauses read; Hinge functionals; domination of distances |
| 3.10 | HyperfiniteLengthCategoriesPartVI 3.10 | yes (accepted board design) | yes | clauses read; Volume views; fine and unit points of a flag |
| 3.10 | HyperfiniteLengthCategoriesPartVI 4.13 | yes (accepted board design) | yes | clauses read; Midpoints, quadrilateral gaps, rectangles, tapes |
| 3.11 | HyperfiniteLengthCategoriesPartII 1.1 | yes (accepted board design) | yes | clauses read; Laws of orders of magnitude |
| 3.11 | HyperfiniteLengthCategoriesPartII 2.6 | yes (accepted board design) | yes | heading and subject; The residue field and the residue map |
| 3.11 | HyperfiniteLengthCategoriesPartII 4.12 | yes (accepted board design) | yes | clauses read; Residue sums and averages at a scale |
| 3.11 | HyperfiniteLengthCategoriesPartII 4.13 | yes (accepted board design) | yes | heading and subject; Telescoping over internal subsets |
| 3.11 | HyperfiniteLengthCategoriesPartIV 3.9 | yes (accepted board design) | yes | heading and subject; The joint frame of two flags |
| 3.11 | HyperfiniteLengthCategoriesPartIV 3.10 | yes (accepted board design) | yes | heading and subject; Supermodular lifts, moments and the pairing |
| 3.11 | HyperfiniteLengthCategoriesPartIV 3.11 | yes (accepted board design) | yes | heading and subject; Cone identities, bounds and filtered maps |
| 3.11 | HyperfiniteLengthCategoriesPartVI 2.6 | yes (accepted board design) | yes | clauses read; The metric, the four-point estimate and the CAT(0) inequality |
| 3.11 | HyperfiniteLengthCategoriesPartVI 2.7 | yes (accepted board design) | yes | clauses read; Hinge functionals; domination of distances |
| 3.11 | HyperfiniteLengthCategoriesPartVI 3.10 | yes (accepted board design) | yes | clauses read; Volume views; fine and unit points of a flag |
| 3.11 | HyperfiniteLengthCategoriesPartVI 4.13 | yes (accepted board design) | yes | clauses read; Midpoints, quadrilateral gaps, rectangles, tapes |
| 3.12 | ExtractionOfGaussianFlagsPartIV §0.21 | yes (open head 82f4fb3) | yes | clauses read; The quotient of a lattice by an isotone valuation modulo a convex subg |
| 3.12 | ContinuousRankLatticesAndFiltrationsPartIII §2.1 | yes (open head 941929c) | yes | clauses read; Relative ranks |
| 3.12 | ContinuousRankLatticesAndFiltrationsPartIII §2.2 | yes (open head 941929c) | yes | clauses read; The rank pseudometric |
| 3.12 | ContinuousRankLatticesAndFiltrationsPartIII §3.1 | yes (open head 941929c) | yes | clauses read; Metric lattices |
| 3.12 | ContinuousRankLatticesAndFiltrationsPartIII §3.2 | yes (open head 941929c) | yes | clauses read; Modularity |
| 3.12 | HyperfiniteLengthCategoriesPartII 1.1 | yes (accepted board design) | yes | clauses read; Laws of orders of magnitude |
| 3.12 | HyperfiniteLengthCategoriesPartIII 0.21 | yes (accepted board design) | yes | heading and subject; Isotone and positive valuations with values in an ordered abelian grou |
| 3.12 | HyperfiniteLengthCategoriesPartIII 2.7 | yes (accepted board design) | yes | heading and subject; Detection, length, rank–nullity and modularity for zones |
| 3.12 | HyperfiniteLengthCategoriesPartIII 2.8 | yes (accepted board design) | yes | heading and subject; Leakage of zones |
| 3.14 | HyperfiniteLengthCategoriesPartIV 1.4 | yes (accepted board design) | yes | clauses read; Combining scores, the cone operations and moves |
| 3.14 | HyperfiniteLengthCategoriesPartVI 4.12 | yes (accepted board design) | yes | clauses read; Integral flags |
| 3.15 | HyperfiniteLengthCategoriesPartII 4.13 | yes (accepted board design) | yes | heading and subject; Telescoping over internal subsets |
| 3.15 | HyperfiniteLengthCategoriesPartIV 1.4 | yes (accepted board design) | yes | clauses read; Combining scores, the cone operations and moves |
| 3.15 | HyperfiniteLengthCategoriesPartIV 2.7 | yes (accepted board design) | yes | heading and subject; Trace, distances and leakage |
| 3.15 | HyperfiniteLengthCategoriesPartIV 3.9 | yes (accepted board design) | yes | heading and subject; The joint frame of two flags |
| 3.16 | HyperfiniteLengthCategoriesPartII 4.12 | yes (accepted board design) | yes | clauses read; Residue sums and averages at a scale |
| 3.16 | HyperfiniteLengthCategoriesPartII 4.13 | yes (accepted board design) | yes | heading and subject; Telescoping over internal subsets |
| 3.16 | HyperfiniteLengthCategoriesPartIII 4.17 | yes (accepted board design) | yes | clauses read; Weights and the dimension of a hyperfinite product |
| 3.16 | HyperfiniteLengthCategoriesPartIV 1.4 | yes (accepted board design) | yes | clauses read; Combining scores, the cone operations and moves |
| 3.16 | HyperfiniteLengthCategoriesPartVI 4.12 | yes (accepted board design) | yes | clauses read; Integral flags |
| 3.17 | HyperfiniteLengthCategoriesPartII 4.12 | yes (accepted board design) | yes | clauses read; Residue sums and averages at a scale |
| 3.17 | HyperfiniteLengthCategoriesPartII 5.14 | yes (accepted board design) | yes | heading and subject; The collection's sequences of scales; internal permutations |
| 3.18 | HyperfiniteLengthCategoriesPartII 1.1 | yes (accepted board design) | yes | clauses read; Laws of orders of magnitude |
| 3.19 | HyperfiniteLengthCategoriesPartVI 4.12 | yes (accepted board design) | yes | clauses read; Integral flags |
| 3.20 | ExtractionOfGaussianFlags §2.7 | yes (open head 33b19a5) | yes | clauses read; The statements of the two halves |
| 3.20 | HyperfiniteLengthCategoriesPartII 4.13 | yes (accepted board design) | yes | heading and subject; Telescoping over internal subsets |
| 3.21 | HyperfiniteLengthCategoriesPartVI 4.14 | yes (accepted board design) | yes | clauses read; Sectors and induced flags |
| 3.23 | HyperfiniteLengthCategories 3.6 | yes (accepted board design) | yes | heading and subject; Internal maps, predicates, finiteness, the index |
| 3.23 | HyperfiniteLengthCategories 3.8 | yes (accepted board design) | yes | heading and subject; The horizon and testable index types |
| 3.23 | HyperfiniteLengthCategoriesPartVI 4.13 | yes (accepted board design) | yes | clauses read; Midpoints, quadrilateral gaps, rectangles, tapes |
| 4.24 | ExtractionOfGaussianFlags §1.2 | yes (open head 33b19a5) | yes | clauses read; Gaussian hinge moments and their residues at a scale |
| 4.24 | StandardDistributions §1.10 | yes (main) | yes | clauses read; Real Gaussian |
| RandomMatrices §2.7 (added unit) | RandomMatrices §0.1 | yes (main) | yes | clauses read; product extensions, the new coordinate independent of the old objects |
| RandomMatrices §2.7 (added unit) | RandomMatrices §2.5 | yes (main) | yes | clauses read; the replacement for independent coordinates, named as the analogue; the route itself uses Taylor's formula |
| RandomMatrices §2.7 (added unit) | MartingaleCentralLimitTheorem §1.1 | yes (main) | yes | clauses read; martingale difference arrays, the σ-algebra index shifted by one as the unit says |

### Copyright, licences and scope

Wording: the README, the Lean file and the unit were scanned for runs of seven words shared with the 41 library files, the two manuscripts and Cha06; the only shared runs are the titles of the two manuscripts, one file path and one import line. Read side by side: Cha06 Theorem 1.1 with the Comparison of 4.24; OAI26TSF §13.2.7 (opening, OAI26TSF lines 18490–18500) with the Comparisons of 2.5 and 2.9; OAI26TSF Definition 13.14 (line 18321) with that of 3.13; OAI26BSD Definition 4.46 and Lemma 4.47 (lines 8563–8568) with that of 1.3; the library's small_menu, cone, Stable with Stable.rank, taylor with heat, and wall_eq_iff with their README statements (formulas and hypotheses only, which the mathematics forces).

Arrangement: OAI26lib has the largest share. It is a library with folders and no table of contents; Layers 1 to 4 hold the subjects of its folders Lookup, Dither, Lab and its file Taylor.lean, as the filed text fixes them, while the sections do not follow its files (3.11 draws on five files of two folders, 3.11(f) and 3.23 on Lookup/Activate.lean, 1.2(a) is a citation, 2.5(b) and 2.7(d) are not in it). Against OAI26TSF §13.2, its subsections 13.2.2, 13.2.6, 13.2.7, 13.2.9 (pp. 354, 365, 371, 379) meet Layers 1, 3, 2, 4: not in order.

Reuse: no table, figure or list is taken over. The Lean statements close to the library's are reported in the last section.

Source independence: 9 passages compared with 4 sources, and a seven-word scan against 44 texts, none shared beyond formulas and titles; largest share OAI26lib, 24 of 32 section-level source citations; contents compared with OAI26lib (folders, no table of contents) and OAI26TSF §13.2: independent.

Research link: the layers are tools of the proof of the extraction theorem for Gaussian flags (OAI26TSF Theorem 13.5, OpenAI 2026), which the README's Summary names as an input of Tate–Shafarevich finiteness and of two statements on elliptic L-functions; 4.24 is one step of a Lindeberg replacement (Chatterjee 2006, Theorem 1.1). Rests on the README and the sources read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics, and importance and fit for the OpenAI collection, whose files Lookup/Local, Dither/Rank, Lab/Wall and Taylor (read at commit 25d68c0) carry 1.3, 2.7(b), 3.12 and 4.24. Field: mathematics (permutation networks, modular lattices, probability). Cha06 (Ann. Probab. 34, 2006) is compared only.

Filed text: 25 sections compared (§§1–25 of board issue 42167, with its scope, statuses, conventions and end goal); departures: none.

How they are carried, rechecked this round: §§1–24 are 1.1–4.24 with every clause letter, hypothesis and constant; §25 is the Comparison paragraphs of 1.1, 1.3, 2.5, 2.9, 3.13 and 4.24; the addition filed at §24 is the unit RandomMatrices §2.7, the filed constant-variance statement and its third-moment form kept as the case vⱼ = σⱼ² of the inequality stated before them, and the filed need of MartingaleCentralLimitTheorem §1.1 stands on the unit's needs line, where it is used; "Part IV §12" is ExtractionOfGaussianFlagsPartIV §0.21, where that text now stands; the statuses and the end goal of the Summary are the filed ones.

## Not verifiable

- The 91 citations of HyperfiniteLengthCategories and its Parts II, III, IV and VI. These five roadmaps stand earlier in the merge order and exist as accepted designs on the board, neither on main nor in an open pull request nor packaged. Every cited id is a heading of its design with the subject given (table above), and the clauses the routes name were read in 11 of the 35 distinct sections; a design's ids can still move when it is packaged, and no tool reads these ids until then.
- That `Suggested.lean` and the 41 library files compile: nothing was built in this pass. The statements of 1.4 and of Layers 2 and 3 at a scale cannot be elaborated at the pins; they are true as far as their routes go from the cited clauses.
- The numerical claim of the last Check of 4.24 that (b) holds to 10⁻⁷ at twelve sample points was not recomputed by quadrature; (b) was rederived and the closed form checked at (1, 0.3).

## Source issues

- none

## For the human reviewers

- **Licence.** `short_menu` has the statement and binder names (e, r, s, σ, w, x, u) of small_menu in openai/math, lean/OAI/NumberTheory/EllipticRank/XTR/Lookup/Local.lean; `hingeSq_expansion` and `hingeSq_heat_step` the statements of taylor and heat in XTR/Taylor.lean. The manifest records Apache-2.0.
- **Not tested.** Five suppliers on the needs lines (HyperfiniteLengthCategories and Parts II, III, IV, VI) exist only as accepted designs on the board; 91 cited ids were checked against those designs, not against packaged or merged text.
- The four layers take the library's folders Lookup, Dither, Lab and its file Taylor.lean, as the filed text (board issue 42167) fixes them; whether a library's folder layout counts as a source's arrangement is yours to decide.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "c62f9042e3c8deb849697077fb6ac857ac6b7767", "job": "RT-ExtractionOfGaussianFlagsPartV~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x66"} -->
