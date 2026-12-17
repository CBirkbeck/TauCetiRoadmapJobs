# FIX-DESIGN-ContinuousRankLatticesAndFiltrationsPartII~2

Repair of the review REV-DESIGN-ContinuousRankLatticesAndFiltrationsPartII (head ab2f966): 2 findings, 5 small corrections and 2 format notes. All of them were checked and applied, none disputed. The edited files are `packages/ContinuousRankLatticesAndFiltrationsPartII/design/README.md`, `design/plan.json` and `sources.toml`. There is no `Suggested.lean` at the design stage, so nothing was elaborated and no `#check` comparison applies.

## F01 (P2) — applied

Summary: "equality holds at every value of h" → "every value of h lies in P, and equality holds there". 10.3 gains the Check "The values must lie in P" with the reviewer's instance (P = {0, K²}: h = const_0; h′ meets the rest, ‖h′‖ = 2), and plan test `values_in_P`. 10.3 itself already had the clause.

## Evidence for F01

The reviewer's instance was recomputed with the base's definitions (base Layer 8: ID_deg(z) = ∫_(a>0) deg(z_a) da + ∫_(a≤0) (deg(z_a) − deg(⊤)) da; base 8.1(b): ⟨1_S, x⟩ = ∫ (val(S ⊓ x_a) − [a ≤ 0]·val(S)) da).

- On P = {0, K²}, deg is supermodular (a chain) and closed (rd takes values in (1/2)ℕ).
- The finite-step filtrations with values in P are the const_c, and ID_deg(const_c) = c·deg(K²) = 0 for either sign of c. So B = 0 is admissible.
- The greatest maximisers of F_a on P are K² for a ≤ 0 and 0 for a > 0. So h = const_0 and ‖h‖ = 0.
- h′ = (K² on a ≤ −2, ℓ₀ on (−2, 2], 0 above) satisfies the following:
  - ⟨1_0, h′⟩ = 0 and ⟨1_(K²), h′⟩ = m(h′) = 0;
  - ⟨1_(ℓ₀), h′⟩ = ∫_0^2 (1/2) da = 1 = deg(ℓ₀).
  
  So h′ meets the Summary's old three conditions, and only its value ℓ₀ ∉ P excludes it.

Pattern sweep: the 10.3 statement, the 10.3 plan statement and 10.4 (finite degree of every h_a, so h_a ∈ P) already carry the clause. The Summary was the only place without it.

## F02 (P2) — applied

6.1(b) is now stated on the rescaled space of LengthSpacesAndPointedLimitsDictionary 2.1, taking completeness from 2.1 there. Updated: the *Needs:* line of 6.1, the Layer 6 Dependencies, a new `### From TauCetiRoadmap.LengthSpacesAndPointedLimitsDictionary`, the Scope ("the CAT(0) property of rescaled spaces", a "stated elsewhere" entry), the neighbour bullet and the plan.

## Evidence for F02

LengthSpacesAndPointedLimitsDictionary is a new roadmap in an open pull request. It is in the merge order before this roadmap (line 485 of the board's order). Its §2.1, read at the pull request's head, defines the rescaled space of a metric space X for c > 0 with metric c·d. It proves there that the identification is a dilation of ratio c, and that the rescaled space is proper, complete or a length space exactly when X is. Its Scope lists rescaled spaces among what it owns.

The route of 6.1(b) now uses only the dilation and the completeness statement of 2.1. 6.2 and 6.3 scale distances by abs(s_i) inside the ultralimit and form no rescaled space, so they are unchanged. The Summary's list of what the roadmap builds on gains a one-line entry for this supplier.

## C01 (small correction) — applied

Summary, "Three inequalities": the inductive-means bullet now begins "In a Hadamard space"; the three-sets bullet now reads "In a Hadamard space, d(y, C)² ≤ d(y, A)² + d(y, B)² for closed convex nonempty A and B, whenever …". These are the hypotheses of 5.2 and 5.3.

## C02 (small correction) — applied

Conventions, Sources: "reuse none of its identifiers" → "The terms geodesic point, box sum (with its symbol ⊞) and opposite are the source's. None of its machine-made theorem names is used …". The same false sentence in the AAC26 `version_note` of `sources.toml` was corrected the same way. The cached RadialMetricAction.lean defines `box` with the infix `⊞₂` (AAC26 line 27–28).

## C03 (small correction) — applied

4.4 Checks: "Every convex cone containing 0 is flat". The Check now adds the open half-line (0, ∞) as a Mathlib `ConvexCone` that is not flat. The pinned `ConvexCone` (`Mathlib/Geometry/Convex/Cone/Basic.lean`, line 59) asks only `0 < c` in `smul_mem'`. `ConvexCone` was added to the Mathlib contracts and the plan test `convex_cone` was updated.

## C04 (small correction) — applied

1.1(b) now names Tau Ceti `TauCeti.IsGeodesicSegment.eqOn_of_isCATZeroSpace` (`TauCeti/Topology/MetricSpace/CATZero/Geodesic.lean`, line 81, opened at the pin) as the uniqueness of geodesic segments that (b) links to (a). The declaration was also added to the *Needs:* line, the route remark, the "From Tau Ceti" contracts, the Scope's Tau Ceti list and the plan prerequisites of 1.1. 2.1(a) keeps its citation of 1.1(b).

## C05 (small correction) — applied

6.2(b): "X_𝒰 is complete if 𝒰 is countably incomplete (not a Mathlib `CountableInterFilter`), or if X_i is complete on a member of 𝒰". The route intersects B_n with U_n (empty intersection) or with A. New Check: the ultrapower of ℚ along a nonprincipal 𝒰 on ℕ is ℝ (KL97, Lemma 2.4.2). Plan, Mathlib contract, Examples, Scope, KL97 entry updated.

## Evidence for C05

KL97, Lemma 2.4.2 (printed p. 132, KL97 lines 661–666) states completeness for an arbitrary sequence of pointed metric spaces along a nonprincipal ultrafilter on ℕ. In the route, once n(i) < ∞ for every i, no limit in X_i is taken: abs(s_i)·d(u^n_i, v_i) ≤ Σ_(k=n)^(n(i)−1) 2^(−k) < 2^(1−n) on B_n.

A countably complete ultrafilter (every principal one) still needs complete factors, by the principal Check. That Check now says which case it tests. `CountableInterFilter` is at `Mathlib/Order/Filter/CountableInter.lean`, line 46. For an ultrafilter, failing it is equivalent to some sequence of members having empty intersection: intersect with the complement of the bad intersection.

## N01 (format note) — applied

Process wording replaced:

- "Numbering of the filed statement" → "The numbering §§15–22" (column "§§15–22");
- "The filed family form" → "The family form";
- "the filed §18(a)" → "§18(a) in the numbering §§15–22".

The "parent design … merge order" sentence was deleted from the contracts; in the plan's supplier `what` it became "The base roadmap: …".

## N02 (format note) — applied

10.3 keeps 10.1 in its *Needs:* line and now says what it adds, as a route bullet. For any h with the first two properties, 10.1 gives F_a(S) ≤ ⟨1_S, h⟩ − a·val(S) ≤ F_a(h_a) on P. Its equality case puts every maximiser below h_a. So h_a is the greatest maximiser of 10.2, which proves uniqueness a second time.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 6.1 | CATZeroSpaces 6.1 | yes (main) | yes | binary L² products and the convex-subset remark |
| 6.1 | LengthSpacesAndPointedLimitsDictionary 2.1 | yes (open pull request head) | yes | the rescaled space with metric c·d for c > 0, the identification a dilation of ratio c, and complete exactly when X is |
| 6.2 (Check) | ContinuousRankLatticesAndFiltrations 11.4 | yes (board main, accepted design) | yes | ultraproducts of continuous rank lattices with bounded total ranks |
| 10.3 | ContinuousRankLatticesAndFiltrations 1.3 | yes | yes | rd-limits of directed joins and codirected meets |
| 10.3 | ContinuousRankLatticesAndFiltrations 3.1 | yes | yes | conditions (5)–(6) of L² filtrations |
| 10.3 | ContinuousRankLatticesAndFiltrations 3.2 | yes | yes | finite-step filtrations, const_c |
| 10.3 | ContinuousRankLatticesAndFiltrations 8.1 | yes | yes | layer-cake identity (b) and the Hölder bound (c), and the Layer 8 definition of ID_deg used in the new Check |
| Scope | LengthSpacesAndPointedLimitsDictionary 2.1 | yes | yes | rescaled spaces and their completeness |
| Scope | ContinuousRankLatticesAndFiltrations 4.4 | yes | yes | joint measures of reparametrised filtrations |

The base was read at board main (`packages/ContinuousRankLatticesAndFiltrations/design/README.md`, the accepted design). Every cited section is there with the subject named.

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Summary, canonical filtration (new clause) | P = {0, K²} with the rank-two deg; P = L with the same deg | P = {0, K²}: h = const_0, ‖h‖ = 0 = least B, and h′ is excluded by ℓ₀ ∉ P. P = L: h = h′, ‖h′‖ = 2, m = 0 | true with the clause | Summary + Check + plan test |
| Summary, inductive means | ℝ, z = (0, 1), weights 1/2 | V = 1/4, average d(m_1, b)² = 1/8 = V/2 | true in a Hadamard space | hypothesis added |
| Summary, three sets | axes of ℝ², y = (a, e), C = {0} | a² + e² on both sides | true for closed convex nonempty A, B | hypotheses added |
| Conventions, Sources | AAC26 RadialMetricAction.lean | `box`, `⊞₂` (lines 27–28) and `IsOpposite` in L2Filtrations (cached file, line 42) | old sentence false | reworded |
| 4.4 Check | [0, ∞) ⊆ ℝ; (0, ∞) ⊆ ℝ | [0, ∞): contains 0, xy additive, flat. (0, ∞): a `ConvexCone` (0 < c), lacks 0, not flat | true with "containing 0" | Check reworded |
| 1.1(b) | ℝ², the tripod; circle of length 4 (non-CAT(0)) | unique segments in ℝ² and the tripod. Circle: two segments from 0 to 2, 2 apart at time 1/2, so the CAT(0) hypothesis of the declaration is needed | true | declaration cited |
| 6.1(b) on the carrier | c = 1; c = 2 on ℝ; CN inequality | identity; x ↦ 2x is an isometry onto ℝ. Both sides of CN scale by c², and segments correspond under the dilation | true | carrier from 2.1 |
| 6.2(b), countably incomplete case | X_i = ℚ, s_i = 1, nonprincipal 𝒰 on ℕ | ρ(x, y) = abs(𝒰-lim x_i − 𝒰-lim y_i), onto ℝ, so complete | true | new first case and Check |
| 6.2(b), complete-factors case | principal 𝒰 at i₀ with X_(i₀) = ℚ; s_i = 0 on a member | ℚ (incomplete, countably complete 𝒰), so the case needs complete factors; one point | true | Check now names the case |
| 6.2(b) route | n(i) finite: bound Σ_(k=n)^(n(i)−1) 2^(−k) < 2^(1−n); n(i) = ∞ only on A | v admissible: abs(s_i)·d(u^0_i, v_i) ≤ 2 for every i (B_0 = I) | complete | B_n ∩ U_n or B_n ∩ A |
| 6.2(b), "every nonprincipal ultrafilter on a countable set" | I = ℕ | U_n = {i ≥ n} are cofinite, so in 𝒰, with empty intersection | true | stated |
| 10.3, route via 10.1 | rank-two example at a = 0 | ⟨1_S, h⟩ at 0, ℓ₀, ℓ, K² is 0, 1, −1, 0 = deg, so the maximiser of F_0 is ℓ₀ = h_0 | true | route bullet |
| 10.3, route via 10.1 | P = {0, K²} with h′ | h′_0 = ℓ₀ ∉ P violates property 2, and the bullet's step F_a(h_a) ≤ f(a) needs h_a ∈ P | consistent | none |
| 10.3 new Check | ID_deg(const_c) for c > 0 and c < 0 | c·deg(K²) and −abs(c)·deg(⊤) = c·deg(K²), both 0 | true | Check added |

## Gate (dependency check)

As run after the edits, on the branch's merge order:

    candidate: ContinuousRankLatticesAndFiltrationsPartII is not in the merge order yet; checked as if placed after LengthSpacesAndPointedLimitsDictionary (the intake inserts it when its design is accepted)
    depcheck: 39 roadmaps, 137 edges, 0 problem(s)

No UPWARD or CYCLE line. The unedited head gave 136 edges, placed after ArithmeticTensorPrices. The one new edge is to LengthSpacesAndPointedLimitsDictionary (F02).

On a scratch copy of the board main's merge order, which now lists ContinuousRankLatticesAndFiltrations (line 6), the same command gives `39 roadmaps, 138 edges, 0 problem(s)`, placed after LengthSpacesAndPointedLimitsDictionary.

## Other checks

- `design.validate_plan`: `[]`; summary: 10 layers, 30 targets, 99 tests (2 added: `incomplete_factors` in 6.2, `values_in_P` in 10.3), 0 gaps.
- `roadmaps resolve` on the README: no cross-roadmap citation and no Lean name found nowhere. The three library names it could not check (`CountableInterFilter`, `ConvexCone`, `TauCeti.IsGeodesicSegment.eqOn_of_isCATZeroSpace`) were opened at the pins (files and lines above).
- Suggested.lean: none at the design stage. No elaboration was run and no `#check` comparison applies.
- Ownership: the rescaled carrier is LengthSpacesAndPointedLimitsDictionary's (F02). A grep of main and the open heads for ultralimit completeness found no other owner; the other "ultralimit" hits are operator-algebra ultrapower norms. No addition to a supplier was made (`additions.json` unchanged: none).
- Sources: no new source; KL97 now also cited for 6.2 (`cited_for` and `version_note` updated).

## For the maintainer

- This roadmap now cites LengthSpacesAndPointedLimitsDictionary §2.1. That roadmap is still an open pull request, earlier in the merge order. It should reach main first, and a renumbering of its 2.1 would move this citation.
- The base ContinuousRankLatticesAndFiltrations has been accepted and inserted in the board main's merge order since the review. Its sections cited here were rechecked against the accepted design.
- No name that other roadmaps cite changed. 6.2(b) is strictly more general than before, and 6.3 still uses only its complete-factors case.
