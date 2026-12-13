# Review of ConsecutiveCubeLayers (pull request #5533 at 4a62c32)

**Verdict:** accepted

**Summary.** Accepted: no finding, no small correction and no format note. Every statement of the four layers was recomputed and holds (the profile bound of 1.2, the split and block identities of Layer 2, the second-derivative formula and crossing inequality of 3.1, the split inequality of 3.2, both estimates of Layer 4), and the square case agrees with the leading term of Axenovich–Sagdeev's bound. Both findings of the previous review are repaired. The main source [H] and the archive [L] still could not be read, so their locators are unchecked; that, and the standing of a single-author preprint as the only source of the headline limit, is left to the human reviewers.

## Verified sound

Previous findings, at this head:

- R01 (no `Suggested.lean`): repaired. `TauCetiRoadmap/ConsecutiveCubeLayers/Suggested.lean` exists, in `namespace TauCetiRoadmap.ConsecutiveCubeLayers`, with a docstring on each of its 16 declarations and the binders of `bounded` and `layered_iff_bounded` in their own signatures (`[Fintype I] [Fintype J]`); it elaborates with six `sorry` warnings and nothing else.
- R02 (`recognize`, `set_option`): repaired. Neither `recognize` nor `recognize_correct` remains, the file has no `set_option`, and 1.2 now states the consequence in prose: "this equivalence makes `Layered g` decidable. Only finitely many pairs of labellings on the bounded cube need to be considered."
- C01: repaired ("[AS, §2]" in 2.2, and the reference entry gives "§2, p. 2, the displayed inequality before (1)", which is where it is). N01 (TeX), N02 (roadmap names), N03 (universes, process wording): repaired.

No section cites another roadmap in a `*Needs:*` line (Mathlib and Tau Ceti only), so there is no table of supplier citations. The two roadmaps named in the scope section, `SymmetricChainDecompositions` and `EntropyAndSourceCoding`, are on main and are not suppliers.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 `Represents`, `Layered`; common upper neighbour; Check | K₂,₂; 3×3 with i≠j; empty I and J; infinite I | two k-sets: union ≥ k+1, so ≤ 1 common neighbour; {i} ⊆ {1,2,3}∖{j} iff i≠j; d=0,k=0 for empty parts; infinite I never layered | C₄ fails, C₆ holds | none |
| 1.2 `layered_iff_bounded` | profile image; edge; nonedge; I=∅; J=∅ | image a′ᵢ = occurring profiles true at i, size r ≤ s; edge adds one profile false at i; pads s−r = (s+1)−(r+1); s+(s+1) = 2s+1 | true both ways | none |
| 1.2 decidability, Check | empty relation; 1×1 | m singletons and n pairs on disjoint supports: 0 inclusions; ∅ ⊆ {1}; {1} ⊄ {2,3} | true | none |
| 2.1 `attainable`, `D`, `isGreatest_edges`; Check | m=0; n=0; (2,2) | 0 attainable for all m,n (k=1); bound mn; {1},{2} vs {1,2},{2,3}: 3 edges; 4 excluded by 1.1 | D(2,2)=3; `findGreatest` on [0,mn] is the maximum | none |
| 2.2 split | edge a ⊂ b, x = b∖a; A₁=∅ | A₁→B₀: none; A₀→B₁: b = a∪{x}, matching ≤ min(m₀,n₁); child 0 lacks b, child 1 lacks a | true; agrees with [AS] §2 | none |
| 2.3 unions, packing, block; Check | marker per copy; D(1,0)=0; d=4,k=2 | lower set of copy 1 holds marker 1, upper set of copy 2 does not; u=3, v=3, z=6=kv=(d−k)u; u/B=k/d | superadditive, monotone; six-cycle | none |
| 3.1 `rate`, `F`, `concave_F` | x→0; x=1/2; endpoints in Lean | R ≤ (1−x)/(−ln x) → 0; numerator factors as (h+(1−x)(a−b))(h−x(a−b)) = ab, so R″=(h−2ab)/h³; xa<ab, (1−x)b<ab; 0/0=0 | concave on [0,1]; F(1/2)=1/4 | none |
| 3.1 `crossing` | t=0, 1−q, 1; q=0, 1 | left = tq iff t ≤ 1−q; at t=1−q both sides q(1−q); at t=0,1 both 0; q∈{0,1}: 0 ≤ 0 | true | none |
| 3.2 split inequality | X,Y>0 real (also <1); \|s\|≤δ; \|s\|>δ | gap ≥ εt(1−t)s²·ln N; crossing = min(tp,(1−t)(1−p))+t(1−t)s; t(1−t)δ ≤ (ε/2)h(t); 2t(1−t) ≥ min(t,1−t) | true with C=2/(εδ²) | none |
| 4.1 upper estimate | N<exp C; D=0; children | mn ≤ N²/4 ≤ cN with c=exp C; X,Y ≥ 1 and < N; n₁ = Y(1−b); (Xa+Yb)/N = m/N | true | none |
| 4.2 lower estimate | m=0; rounding; limit | jz ≥ ((N/B)μ−1)·k(1−a)B = (μ−B/N)·Nk(1−a); m=0: right side ≤ 0 = D; d/L→c, c·h(q)<1 so error → 0 | liminf ≥ q(1−q)c | none |
| 4.3 `density`, `square`; Check | q=1/2; N=0 junk | q(1−q)/H₂(q) = ln 2·R(q) = F(q); 1/4 over 2m·log₂(2m), 1/2 over m·log₂ m; [AS] Theorem 1.1 has ¼·t·log t at t=2m | README = Lean; consistent with [AS] | none |
| Tau Ceti bound (4.2) | k>n | `(n.choose k : ℝ) ≤ exp (n * binEntropy (k / n))`, no hypothesis; left side 0 when k>n | as used | none |

- Source locators checked against the text: 1 of 17 ([AS] §2, printed p. 2, the inequality before (1); AS line 67). The scope sentences on [AS] (maximum over the split at fixed total, AS line 9) and [AMW] (layered means a subgraph of an edge layer, not induced; AMW lines 15, 58–60) agree with the texts. 11 locators into [H] and 5 into [L] not readable.
- Library declarations opened at the pin: 20 Mathlib names of the supplier contracts, all found (`Set.Sized` in `Mathlib/Data/Finset/Slice.lean`, `Finset.mem_powersetCard`, `Finset.card_powersetCard`, `Finset.disjSum`, `Nat.findGreatest_is_greatest`, `Nat.findGreatest_of_ne_zero`, the three `Nat.choose` lemmas, the five `Real.binEntropy` lemmas, the three limits, `Real.logb`); `TauCeti.choose_le_exp_mul_binEntropy` in `TauCeti/Analysis/SpecialFunctions/BinaryEntropy.lean`.
- Cross-roadmap citations resolved: 2 (scope section only; both on main, neither a supplier).
- Dependency check: `depcheck: 36 roadmaps, 147 edges, 0 problem(s)`; no UPWARD or CYCLE line. The roadmap is last in the merge order and names no roadmap as supplier.
- Elaboration: `Suggested.lean` elaborates with six `sorry` warnings. The elaborated types of all 16 declarations were compared with the README statements: no binder lost, generality equal (finite parts for `bounded` and `layered_iff_bounded`; `t, q ∈ [0,1]` for `crossing`; an arbitrary filter for `density`).
- One-tactic probe on a copy: none of the six theorems closes by `rfl`, `simp`, `simp` with the definitions unfolded, `infer_instance`, `decide` or `exact?`. No padding.
- Automatic checks: all passed. Changes outside the folder: none.
- Downstream use: the limit of `D(m,n)/(N log₂ N)` (README summary; [H] Theorem 3.1 as the README gives it), 5 clauses: D → 2.1 `D`; F → 3.1 `F`; N → ∞ and m/N → q along a filter → `size`, `propn`, Mathlib `Filter.Tendsto`; q ∈ (0,1) → hypothesis; base-2 logarithm → Mathlib `Real.logb`. Stated as `density`.
- Downstream use: recognition of a finite bipartite relation as a whole incidence relation (README summary), 3 clauses: the relation and its labellings → 1.1 `Represents`, `Layered`; the bound → 1.2 `bounded`, `layered_iff_bounded`; decidability → Mathlib decidable quantification over finite function spaces (1.2, prose). Stated.

Overlap check: read ProductsOfSubspaces, TameSzpiro, RadicalPairs, RateDistortionTheory, PrimeProductIntervals, ChannelCoding, and also SymmetricChainDecompositions and DifferentialPosets; nothing shared (the information-theory roadmaps consume Mathlib's `Real.binEntropy` as this one does; DifferentialPosets treats the spectrum of two consecutive levels, not induced subfamilies; no roadmap or pinned library file states the layered property or this maximum).

Source independence: 7 passages compared with 2 sources ([AS] §§1–3, [AMW] abstract and §1), none shared beyond the forced three-word phrase on the matching; largest share [H], 11 of 17 locators; contents not compared with [H], whose text could not be read.

Research link: the headline limit refines, for a prescribed ratio of the two parts, the bounds of Axenovich–Sagdeev (2026) on the largest number of edges induced by t vertices in two layers of a hypercube, within the layered-graph and Turán-density questions of Axenovich–Martin–Winter (2024); rests on [AS] and [AMW] as read and on the README's scope section.

## Not verifiable

- [H] (Henriksson, Zenodo record v2): Theorem 1.1(2), Corollary 2.1, §3, Lemma 3.2, Theorem 3.1 and its proof, and the proof of Theorem 1.1, cited in 1.1, 1.2, 2.1, 2.2, 2.3, 3.1, 3.2, 4.1, 4.2, 4.3. The record's host is in no licence class the sources service accepts; no other copy was sought.
- [L] (the Lean archive and its port): `Cube.lean`, `Families.lean`, `Lower.lean`, cited in 1.2, 2.1, 2.3, 4.2. Same host; the port's repository was refused as an author's page because its address names no author.
- The journal data of [AMW] (*Annals of Combinatorics* 28, 1257–1283): the arXiv text read does not carry it.

## Source issues

- none

## For the human reviewers

- **Scope.** The headline limit is stated only in [H], a single-author Zenodo preprint of 12 December 2026 that, by the README's reference entry, credits an AI model for the main contributions to the proof. No refereed source states it; [AS] (arXiv, 2026) has the bound without a prescribed ratio.
- **Licence.** `Suggested.lean` shares at least the name `layered_iff_bounded` with the archive [L] (by the README, 1.2), which the README says is CC BY 4.0 and by the pull request's author; neither the archive nor its licence could be read.
- **Not tested.** [H] has 11 of the 17 locators and could not be read: wording and arrangement were not compared with it.
