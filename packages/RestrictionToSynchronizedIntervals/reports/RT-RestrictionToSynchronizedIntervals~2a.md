<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/47424#issuecomment-8112669423 -->
Red team round 2 pass a (claude) of 7b5e47a

Verdict: accepted

**Source independence:** 16 passages compared with 2 sources (OAI26BSD at nine places, OAI26lib in seven files), none shared; the longest runs in common are seven words of technical vocabulary (6.17 against OAI26BSD line 4741; 6.18 against OAI26BSD lines 4292–4293); largest share OAI26lib, 23 of 37 locators; contents compared with OAI26lib (a file tree with no table of contents: Layers 1–4 each draw on several of its folders, Layer 5 on six files of one folder, Layer 6 on two of another) and with OAI26BSD §§3.6–3.7 (albums, 6.18, stand last here and before rewards there): independent. The order of the layers is forced by the needs of 1.2, 2.4, 2.6, 3.10, 4.12, 5.16 and 6.17.

**Research link:** The roadmap states the vocabulary (stations, portals, renders) and one hypothesis, the rendering contract, of the arrangement theorem that OpenAI (2026), *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ*, uses for zeros and ranks of elliptic L-functions. Rests on the README Summary, OAI26BSD Theorem 3.75 and OAI26lib Desk/Luxury.lean, all read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics and importance for OAI26lib (openai/math, unrefereed), which carries tariffs, best points, proximal points, box stock of views and the contract (five of its files opened). Field: mathematics. No source author is the pull request's author. Layer 0 restates them over an ordered field.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding. Every finding and remark of round 1 is repaired at this head, and no repair introduced an error. Three small corrections and one format note, none blocking. I read every line of `README.md`, `Suggested.lean`, both supplier units and the filed text; recomputed every route and Check of Layer 0 and of both units; opened the manuscript at its fourteen locators and ten files of the formal library; and resolved every supplier id against the supplier's text.

Source independence: 16 passages compared with 2 sources (OAI26BSD at nine places, OAI26lib in seven files), none shared; the longest runs in common are seven words of technical vocabulary (6.17 against OAI26BSD line 4741; 6.18 against OAI26BSD lines 4292–4293); largest share OAI26lib, 23 of 37 locators; contents compared with OAI26lib (a file tree with no table of contents: Layers 1–4 each draw on several of its folders, Layer 5 on six files of one folder, Layer 6 on two of another) and with OAI26BSD §§3.6–3.7 (albums, 6.18, stand last here and before rewards there): independent. The order of the layers is forced by the needs of 1.2, 2.4, 2.6, 3.10, 4.12, 5.16 and 6.17.

Research link: The roadmap states the vocabulary (stations, portals, renders) and one hypothesis, the rendering contract, of the arrangement theorem that OpenAI (2026), *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ*, uses for zeros and ranks of elliptic L-functions. Rests on the README Summary, OAI26BSD Theorem 3.75 and OAI26lib Desk/Luxury.lean, all read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics and importance for OAI26lib (openai/math, unrefereed), which carries tariffs, best points, proximal points, box stock of views and the contract (five of its files opened). Field: mathematics. No source author is the pull request's author. Layer 0 restates them over an ordered field.

## Round 1: each earlier remark at this head

| Round 1 remark | State | Witness at this head |
| --- | --- | --- |
| Pass a, F01 (P1), and pass b, C02: the unit for CATZeroSpaces cited a Layer 1 section that no text has | repaired | The unit's route now reads "by Reshetnyak's inequality for `d` at `(a₁, a₂, a₃, a₄) = (b', b, xᵢ, x'ᵢ)`, which the hypothesis on the points and the triangle inequality give", followed by the derivation, and its needs line is "Mathlib `le_of_forall_pos_le_add`". Scope and ownership says "The route of the first derives Reshetnyak's inequality for such pseudometrics from the CAT(0) inequality at their points and the triangle inequality"; the third bullet of the CATZeroSpaces contract is gone. I recomputed the derivation (table below): no new error. |
| Passes a and b, C01: `PairLawCone.IsStableUpdate.norm_le` is one step | repaired | `Suggested.lean` declares neither `norm_le` nor `PairLawCone.norm`; 0.22(a) keeps "norm U(X) ≤ E_w(i ↦ norm X_i)" in prose; the bullet "Formal statements" lists "the stability, shift and owe laws of 0.22(a)". |
| Pass a, C02: 0.22(b) applied to three indices | repaired | Route of 2.6(c): "a weight 0 removes its term from fid, so fid(two(t), X, ·) is the fidelity of (X_1, X_2) with the weights (1 − τ, τ), and 0.22(b) for (X_1, X_2) gives that (seg(X_1, X_2, τ), 0) is best for the zero tariff." |
| Pass a, N01: spelling of the two added names | repaired | `penalizedBarycenter_gap`, `penalizedBarycenter_dist_le` in the unit and in its Lean file. |
| Pass b, C03: the comparison of 2.5 without the section | repaired | "plans to add at the end of GraphConnectivityAndFlows Layer 4 and applies in VerticalFluxReductionPartII §4.12". That section exists in the accepted design of VerticalFluxReductionPartII ("Tilted potentials on sectors and their peaks") and applies clauses (i) and (ii′) of its planned addition. It is a comparison, and the direction check below shows no edge. |
| Pass b, C04: two additions with the id 4.5 in GraphConnectivityAndFlows | settled as not actionable; the reason holds | VerticalFluxReductionPartII stands after this roadmap in the merge order and is a design, so its addition is the second to be applied. Not raised again. |
| Pass b, N01: the needs line of 0.23 | repaired, in another form | "CATZeroSpaces Layer 3 (its section 3.5 on penalised barycentres …, which this roadmap adds at the end of that layer); GraphConnectivityAndFlows Layer 4 (its section 4.5 on monotone minimisers, …)". The layer carries the edge; the line takes the form `CATZeroSpaces §3.5; GraphConnectivityAndFlows §4.5` once the units are in the suppliers. |
| Pass b, N02: the Dependencies of 1.1 | repaired | "HyperfiniteLengthCategoriesPartII §§1.2 and 2.6". The same omission remains in other layers (N01 below). |
| Pass b, N03: form of the two units | repaired | The two "Prove" statements of the CATZeroSpaces unit are paragraphs; in the GraphConnectivityAndFlows unit the needs line stands before the Checks. |
| Pass b, question on the token mint of 3.9(a) | answered: the two definitions agree | HyperfiniteLengthCategoriesPartV §3.13(a) asks for surjections get(i). From 3.9(a): a point y of α_i is a family over the one-point probe, rich by the first clause, hence get(i)(t) by the lifting clause, so get(i) is onto. Conversely a rack gives y = get(i)(t₀), and the constant token family is rich. |

## C01 — The Check of 5.15 says the fitting conditions involve "u, the kit and the field only", and they also involve the menu of primes

A reader who checks that drop(L) is again station parameters against RestrictionSpacesOfStations §1.7(d) finds a fourth ingredient there: ambient data and settings fit when log dg, rd and the cost of the kit are moderate at u "and every p with Ram(p) lies in primes". The conclusion of the Check stands, since drop(L) changes G alone and the set of primes is among "all other data unchanged" (5.15(a)); I also checked that no clause of §1.7(c) other than r < h < G ≤ sharp names G. In the Check of 5.15 (line 562), write "involve u, the kit, the field and the menu of primes only".

## C02 — The hypothesis `hw` of `PairLawCone.IsStableUpdate.shift_eq` and of `PairLawCone.IsStableUpdate.owe_le` is used by neither route

The route of 0.22(a) for shifts uses the four clauses of a stable update, d(X_i, shift(X_i, a_i)) = a_i·√m for a_i ≥ 0 and tr shift(X, a) = tr X + a·m; no step uses w_i ≥ 0 or Σ_i w_i = 1 (the bound d(U X, U X″) ≤ (E_w a)·√m forces (E_w a)·√m ≥ 0 by itself). The route for owe uses monotonicity, the shift law and the trace clause only. An instance without normalisation: in the one-point model with ι = {1} and w = (2), U(X) = 2X_1 satisfies the four clauses, and U(X_1 + a) = 2X_1 + 2a = shift(U(X), 2a). So an implementer meets an unused hypothesis in both statements (`Suggested.lean`, lines 266–275). It is harmless, and it matches the standing "w weights on ι" of 0.22; the constants clause U(i ↦ c(b)) = c(b), which is not stated in Lean, is the one that needs Σ_i w_i = 1. Either keep `hw` as the README's standing hypothesis or drop it from these two; I would keep it and say in 0.22(a) which clauses use the normalisation.

## C03 — Conventions name "the album of a signal" of InterpolationAtRetainedPlacesPartIII §4.17, where album(b) is defined for a label b

In "Words with two meanings" (line 38) the homonym is attributed as "the album of a signal". InterpolationAtRetainedPlacesPartIII §4.17(a) defines album(b)(a) = replay(lead(a) b) for a label b of Pair(r) and a path a; signals enter only in its §4.18(b), as album(p.signal u). A reader who looks for an album of a signal in §4.17 finds the album of a label. Write "the album of a label of InterpolationAtRetainedPlacesPartIII §4.17".

## N01 — The Dependencies of Layers 3 and 5 omit HyperfiniteLengthCategoriesPartII §2.6 for sections that use res and val

3.8 uses res d, res(lo s) and res(hi s); 3.10 uses res_g and val; 5.13 defines Span_σ and Fix through val on R_G and R_L. Their lines list no section of HyperfiniteLengthCategoriesPartII (3.8), §1.2 only (3.10) and §1.1 only (5.13). It is the point round 1 made for 1.1; add §2.6 to these three lines.

## Supplier citations of the changed sections

Every section is new, so every needs line is listed. The parts of HyperfiniteLengthCategories are accepted designs earlier in the merge order; ExtractionOfGaussianFlags, the three parts of RestrictionSpacesOfStations and GlobalAndLocalRegisters were read at the heads of their open pull requests; CATZeroSpaces and GraphConnectivityAndFlows on main.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.19 | HyperfiniteLengthCategoriesPartVI §§0.17, 0.18, 0.19 | yes | yes: joint law and its calculus (0.17(b)); d = 0 iff equal, norms and pairing (0.18(a)); owe vanishes exactly below (0.18(d)); action (0.18(c)); shift, sums, superadditivity (0.19(a)); CAT(0) (0.19(d)); sorting (0.19(e)) | each clause opened |
| 0.20 | HyperfiniteLengthCategoriesPartVI §§0.17, 0.18, 0.20 | yes | yes: shift(0, a) = c(a) (0.18(b)); shift rules and owe(X, X, a) = max(a, 0)·m (0.18(d)); segment and sorting rules of owe (0.20(a)) | |
| 0.21 | HyperfiniteLengthCategoriesPartVI §§0.17, 0.18, 0.19 | yes | yes: CAT(0), shift formula, four-point estimate in its second form, sorting | |
| 0.22 | HyperfiniteLengthCategoriesPartVI §§0.18, 0.19, 0.20 | yes | yes: tr shift (0.18(c)); d of a shift (0.19(a)); distances along a segment (0.19(d)); the bound of owe and tail (0.20(a)) | |
| 0.23 | CATZeroSpaces Layer 3, its section 3.5 | the unit this package adds; 3.5 is free on main (Layer 3 ends at 3.4) | yes: (i) and (ii) with W = 1 | |
| 0.23 | GraphConnectivityAndFlows Layer 4, its section 4.5 | the unit this package adds; 4.5 is free on main (Layer 4 ends at 4.4) | yes: both clauses | |
| 0.23 | HyperfiniteLengthCategoriesPartVI §0.19 | yes | yes: d is a K-valued metric (0.19(c)), CAT(0) (0.19(d)) | |
| 1.1 | HyperfiniteLengthCategories §§3.8, 4.9, 4.13 | yes | yes: probes and testable types; spaces and plots; extension of sequences and the hypernaturals below the horizon | |
| 1.1 | HyperfiniteLengthCategoriesPartII §§1.2, 2.6 | yes | yes: scales, moderate elements; R_g, val, res | |
| 1.1 | HyperfiniteLengthCategoriesPartV §§2.5, 2.7, 2.8, 3.11, 3.12 | yes | yes: penalties and two-way families, their arithmetic, kernels and petit families, rich spaces (3.12(a): pullback and splitting) | a club adds the families over empty types |
| 1.1 | HyperfiniteLengthCategoriesPartVI §§1.1, 1.2 | yes | yes: arenas with (B) and (R); (B) for testable types (1.2(a)) | |
| 1.2 | HyperfiniteLengthCategories §4.9; PartV §§3.11, 3.12; PartVI §§1.1, 1.2 | yes | yes: "Each object V of an arena at g gives the pair-law cone (Pt(V), m(V), c_V, π) over R_g" (PartVI §1.1) | |
| 2.3 | HyperfiniteLengthCategories §§2.4, 2.5; PartII §§1.1, 2.6 | yes | yes: internal types, transfer; ≤ₐ, =ₐ; res | |
| 2.4 | HyperfiniteLengthCategories §4.11; PartV §§2.5, 2.8, 3.11; PartVI §1.1 | yes | yes | |
| 2.5 | HyperfiniteLengthCategoriesPartVI §§1.1, 1.2 | yes | yes: the derived operations are legal (1.2) | |
| 2.6 | HyperfiniteLengthCategoriesPartV §§2.7, 2.8, 3.11, 3.13 | yes | yes: minted and stocked families, retracts (3.13(a)); penalty-like payoffs (3.13(b)); legal minima over a stocked family, testable index (3.13(c)) | |
| 2.6 | HyperfiniteLengthCategoriesPartVI §§1.2, 1.3, 2.5, 2.6 | yes | yes: detectable families (1.3(d)), extrema (1.3(c)) | |
| 3.7 | HyperfiniteLengthCategoriesPartIII §§2.4, 3.9; PartIV §§1.1, 1.2, 1.4; PartV §3.14; PartVI §1.3 | yes | yes: D(U, V) = 0 iff U ≤ V (PartIII §3.9(c)); full stock (PartV §3.14(c)) | |
| 3.8 | ExtractionOfGaussianFlags §3.10 | yes | yes: cells and masses (a); cross as a sum over cells with boundary terms res(lo s)·h(⊤, ⊤) − res(hi s)·h(⊥, ⊥), which the hypotheses of 3.8(a) make 0 (b); meshes (d) | |
| 3.8 | HyperfiniteLengthCategoriesPartIII §§2.8, 3.12, 3.14; PartIV §§1.2, 2.5, 2.6, 2.7 | yes | yes | |
| 3.9 | ExtractionOfGaussianFlags §3.10; HyperfiniteLengthCategoriesPartV §§3.11–3.14, 4.16 | yes | yes: token racks and mints (3.13(a)), tuple space (3.12(b)), rich flags (4.16) | |
| 3.10 | ExtractionOfGaussianFlags §3.10 | yes | yes: shift(X, −d) ≤ round(X, p) ≤ shift(X, d) for X within [lo s, hi s] on a grain fine at d (c); mesh(a, b, d) has mesh (a, b, min(b − a, d/2), d) (d) | |
| 3.10 | HyperfiniteLengthCategoriesPartII §1.2; PartIV §4.12; PartV §3.13; PartVI §3.9 | yes | yes | |
| 4.11 | RestrictionSpacesOfStations §§2.8, 2.9 | yes | yes: Free(U, B, m) means B ≥ 0 and dim ρ_t(U) = (B − t⁺)⁺·m for every t | |
| 4.11 | HyperfiniteLengthCategoriesPartIII §§3.10, 4.15, 4.16, 4.17 | yes | yes | |
| 4.12 | RestrictionSpacesOfStationsPartII §§1.4, 3.16 | yes | yes: motors, chassis, liners (1.4(a), (b)); Pages, trials, factories (3.16(a)) | |
| 4.12 | RestrictionSpacesOfStationsPartIII §2.7 | yes | yes: grid actions (c) | |
| 4.12 | HyperfiniteLengthCategoriesPartII §§1.1, 1.2, 5.14; PartV §§2.5, 3.11–3.14 | yes | yes | |
| 5.13 | HyperfiniteLengthCategoriesPartII §1.1; PartIII §§1.1, 3.9, 3.12, 3.13, 4.15, 4.16 | yes | yes: a precision is a scale ≤ G with a unit > 0, and ⊤ = (G, 1) (PartIII §1.1(a)); elements at a precision (3.9(a)) | |
| 5.14 | HyperfiniteLengthCategoriesPartIII §§3.10–3.14 | yes | yes | |
| 5.15 | RestrictionSpacesOfStations §§1.7, 2.8 | yes | yes | C01 |
| 5.15 | RestrictionSpacesOfStationsPartII §§1.4, 2.7, 5.19 | yes | yes: resX(s, t) is its name for the restriction of cold slots (2.7); onDouble(p, U) is the hull of red₂(p, zone of U) in V₂(x, p) (5.19(b)) | |
| 5.15 | HyperfiniteLengthCategoriesPartIII §§3.9, 3.14 | yes | yes | |
| 5.16 | GlobalAndLocalRegisters §4.12 | yes | yes: cold compilers with A ∈ ℝˢ, A > 0 (d); compiler pairings for (C, H, red, ht) (f) | |
| 5.16 | RestrictionSpacesOfStationsPartII §§1.1, 3.13, 3.16 | yes | yes: PricePage is a property of plain plates (3.13(c)) | |
| 5.16 | RestrictionSpacesOfStationsPartIII §§2.7, 2.9, 2.10, 2.11 | yes | yes: Bounded (2.11(c)); MeshSale compares val(height(MM)/unit) with limit(c) at Slack_600000000 (2.11(d)) | |
| 5.16 | HyperfiniteLengthCategoriesPartII §§1.1, 1.2, 5.14; PartIII §3.10; PartV §1.1 | yes | yes | |
| 6.17 | RestrictionSpacesOfStationsPartII §3.13 | yes | yes | |
| 6.18 | ExtractionOfGaussianFlags §§2.6, 2.9 | yes | yes: lanes = Slack_690000000 (its Conventions); concerts and books (2.9) | |
| 6.18 | RestrictionSpacesOfStationsPartIII §§2.10, 2.11 | yes | yes: mass(U) = dim restrict(U, 1) (2.10); clause (5) of a good cut is dim restrict(U, x) = mass(U)·res x (2.11(a)) | |
| CATZeroSpaces 3.5 (unit) | Mathlib `le_of_forall_pos_le_add` | yes, the additive form of `le_of_forall_one_lt_le_mul`, Mathlib/Algebra/Order/Monoid/Unbundled/ExistsOfLE.lean | yes | the only need; 1.3, 3.2 and 3.4 are compared |
| GraphConnectivityAndFlows 4.5 (unit) | §4.1; Tau Ceti `TauCeti.IsSubmodular`, `TauCeti.IsSubmodular.isMinOn_sup_inf` | yes, on main and at the pin (TauCeti/Order/Lattice/Submodular.lean) | yes: the lemma asks `IsMinOn f s a`, `IsMinOn f t b`, a ⊔ b ∈ t and a ⊓ b ∈ s, over an addition that preserves and reflects ≤ | an ordered cancellative commutative monoid has these |

## Declarations of Suggested.lean

All 21 stand in `namespace TauCetiRoadmap.RestrictionToSynchronizedIntervals`; from `IsWeights` on, in `namespace PairLawCone` under `variable {K} [Field K] [LinearOrder K] [IsStrictOrderedRing K] {P} [Lattice P] [Add P] [SMul K P]`. I compared each elaborated type the worker recorded with its README statement; none has lost a binder, and no name is declared by another roadmap I can read.

| Declaration | README | Compared | Result |
| --- | --- | --- | --- |
| `JointLaw` (structure, 3 data fields and 16 laws) | HyperfiniteLengthCategoriesPartVI §0.17, (i)–(iii) | field by field: AE closed under truth and modus ponens; X, Y, c(t) represented; ⊓, ⊔, +, t• as min, max, +, max(t, 0)·; order as AE order; π, m as integrals; additive, homogeneous, monotone, strict | agrees |
| `PairLawCone` | PartVI §0.17, (J), (A), (S), (O), with √ as data | √x ≥ 0 and (√x)² = max(x, 0); `joint` is `Nonempty (JointLaw …)` | agrees |
| `seg` | PartVI §0.17 | (1 − τ)•X + τ•Y with τ = min(max(t, 0), 1); at t = 2, τ = 1 | agrees |
| `IsWeights` | Conventions, Notation | w_i ≥ 0 and Σ w_i = 1; empty ι has sum 0 ≠ 1, so no weights | agrees |
| `zero`, `tr`, `shift`, `dist`, `owe` | PartVI §0.17 | c(0); π(X, c(1)); X + c(a); √(π(X, X) + π(Y, Y) − 2π(X, Y)); tr(shift(X, a) ⊔ Y) − tr Y, which is 2 at the witness of PartVI §0.17 (X = (1, 0), Y = (0, 3), weights (1, 2), a = 1) | agree |
| `fid` | 0.21 | (Σ w_i·d(Y, X_i)²)/2 | agrees |
| `IsTariff` | 0.21(b) | five clauses; `seg` under 0 ≤ t ≤ 1 | agrees |
| `IsBest` | 0.21(c) | rate(Y, c) and c + fid(Y) ≤ e + fid(Z) whenever rate(Z, e) | agrees |
| `IsStableUpdate` | 0.22 | four clauses | agrees |
| `IsBest.gap` | 0.21(c) (gap) | needs `hw`: with w = (1/2) on one input 0 in the one-point model and the zero tariff, Y = 0 is best and the claim at Z would read Z²/2 ≤ Z²/4 | true as typed |
| `IsBest.unique` | (unique) | Z = Y ∧ e = c | true as typed |
| `IsBest.tr_eq` | (trace) | weights (1, 1) on (0, 2): tr Y = 1 ≠ 2, so `hw` is needed | true as typed |
| `IsBest.dist_le` | (contraction) | equality 1 = (1/4)·4 at the first Check of 0.21 | true as typed |
| `IsBest.le_of_forall_le` | (order) | Y = (1/2, −1/2) ≤ (1/2, 1/2) at the fourth Check of 0.21 | true as typed |
| `isStableUpdate_of_isBest` | 0.22(a) | four clauses from (unique) with the best (0, 0), (trace), (order), (contraction) | true as typed |
| `IsStableUpdate.shift_eq` | 0.22(a) | means: U(X + a) = shift(U X, E_w a) | true as typed; C02 |
| `IsStableUpdate.owe_le` | 0.22(a) | route recomputed | true as typed; C02 |

One-tactic probe: none of the eight theorems is a library lemma, a field of a structure or an unfolding. `isStableUpdate_of_isBest` assembles four of the others and needs the best point (0, 0) of the zero family, which is not stated in Lean; it is the bridge between 0.21 and 0.22 and I leave it.

Headline theorems of the README: best points in a pair-law cone (0.21(c)), stated; the proximal point (2.6(c)), box stock of views (3.10(c)) and the rendering contract (6.17), each named in the module docstring as not statable, with the carriers that are missing. Neither pinned library has arenas, length categories, flags or plates (grep of both for the structures; no hit), so that is right.

## The targets of the README

| Target | Instances and values | Result |
| --- | --- | --- |
| 0.19(a), uniqueness of segment points | d(S, Z)² ≤ (1 − t)t²D² + t(1 − t)²D² − t(1 − t)D² = 0; at D = 0, Z = X. Check: Z = −1, d(Y, Z) = 3 > 1 | holds |
| 0.19(a), Pythagoras and the chain | weights (1, 2), X = (1, 0), Y = (0, 3): 18 + 1 = 19 = 1 + 18; chain 1 + 1 ≤ 4; unordered 5 > 1 | holds |
| 0.19(b), embeddings | action: 2a²norm(X)² − 2a·π(a•X, X) = 0; sums: 2N − 2N with N = norm(X)² + norm(Y)² + 2π(X, Y); joins: 2d(b, f(X ⊔ Y))² ≤ 0; r with f∘r = id. Reflection in n = (1, 1, −2): R(0, 0, 1) = (2/3, 2/3, −1/3) | holds |
| 0.20(a), (b) | clip with a < 0 gives c(a), value 0; owe(0, 0, min(a, 0)) = 0, and a·m ≠ 0 for a > 0; φ-example: f((1, 0)) = 1 > 0 = f((3, 0)) | holds |
| 0.21(a)–(c) | lemma: |k|·t < a − b at t = (a − b)/(a − b + |k| + 1); trace: 0 ≤ a(tr Y − E_w tr X) at a = ±1; soft thresholding: objective |u|/2 + (s² + (u − 1)²)/2, least 3/8 at u = 1/2; means 3 and 4 | holds |
| 0.22(a), (b) | d(shift(U X, E_w a), U X″)² = d(U X, U X″)² − (E_w a)²m ≤ 0; general a through a_i + |a_i|; two points: 2·fid(S) = τ(1 − τ)D² | holds |
| 0.23(a)–(c) | (b): W = 1 gives (gap), (contraction); (c): the exchange inequality is submodularity of L plus sorting at (Y, Z, X_i, X′_i) | holds |
| 1.1, 1.2 | least club; "constant" fails splitting at x = (0, 1); weight 0 gives one point | holds |
| 2.3 | w = (ε, 1 − ε, 0): E_w f = f(2); two(1) = (0, 1, 0) | holds |
| 2.4, 2.5 | by 0.20–0.22 on Pt(V); owe(X, X, min(a, 0)) = 0 | holds |
| 2.6 | clip: 1/2 ≤ 9/2 with boxed inputs, 0 → 2 without; zero loss through the zero weight | holds |
| 3.7 | D(⊥, ⊤) = 0 − 0; repair on {0, 1}: ⊤, u(1), ⊥ | holds |
| 3.8 | no cell: both sides 0 for every δ; δ < 0: δ·h ≤ 0 ≤ cross; (c) at a ≥ b: 0 ≤ over; mesh(−b, b, 1/v(G)) has least width min(2b, 1/(2v(G))) | holds |
| 3.9, 3.10 | b′ = 0: the grain {0}, one flag, one point of box 0; 1/v(G) is g-tiny for g < G and G-moderate | holds |
| 4.11 | (ℤ/p³)²: 2(3 − t); ℤ/p ⊕ ℤ/p²: lengths 3, 1, 0, matched at integer times by (B, m) = (3/2, 2) as the Check says | holds |
| 4.12 | v(G) = √(log H): v(G)³ > log H; log H = exp(v(G)) | holds |
| 5.13–5.16 | unit 2: val(4/2) = 2; identity portal: obs = (G, 1) = ⊤; max(3 − 2, 0) = 1 ≤ 2 + 0 | holds |
| 6.17 | against the library's statement (OAI26lib lines 18–20): every ask at a pocket scale has an outcome o with an anchorage of o.factory p for every proof p of the price page | agrees |
| 6.18 | against the library's structure (Desk/Album.lean): book on V(1), legal side, good cuts, restrict(side, 1) = the cut at a | agrees |

## Adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| CATZeroSpaces 3.5, first statement | W = 0; ι empty; ℝ, w = (1/2, 1/2), x = (0, 2) | W = 0: L(b) ≤ L(y); ℝ: 1/2 + (y − 1)²/2 = (y² + (y − 2)²)/4 | true | none |
| CATZeroSpaces 3.5, Reshetnyak step | d₁₂ = 0; d₃₄ = 0; (0, 1, 3, 2) on ℝ | u²/η + v²/(1 − η) − (u + v)² = (u(1 − η) − vη)²/(η(1 − η)); with η = d₁₂/(d₁₂ + d₃₄) the two outer terms are d₁₂d₃₄ each; 9 + 1 = 4 + 4 + 2 | true | none |
| CATZeroSpaces 3.5, second statement | weights (1, 1), x = (0, 2), x′ = (0, 4); d(b, b′) = 0 | 2·1 ≤ 0 + 2; 0 ≤ Σ ≥ 0 | true | none |
| GraphConnectivityAndFlows 4.5, F on L × {0 < 1} | the four pairs of levels | (0, 0): hypothesis at (θ, θ); (1, 1): at (θ′, θ′); (0, 1): at (θ, θ′); (1, 0): the same with a, b exchanged, f(b ⊓ a, θ) + f(b ⊔ a, θ′) ≤ f(b, θ) + f(a, θ′) | F is submodular | none |
| GraphConnectivityAndFlows 4.5, tilted example | f(a, θ) = θμ(a) − w(a) | left minus right = (θ′ − θ)(μ(a ⊔ b) − μ(b)) − (w(a ⊓ b) + w(a ⊔ b) − w(a) − w(b)), both terms ≤ 0 for θ′ ≤ θ | hypothesis holds | none |
| GraphConnectivityAndFlows 4.5, Checks | (x − θ)² and its negative on {0 < 1}; f = 0 | 0 ≤ 2; 0 > −2 with minimisers 1 at θ = 0 and 0 at θ = 1; 1 ≰ 0 without uniqueness | as stated | none |
| 0.21(c) (gap), weights not normalised | w = (1/2), one input 0, zero tariff, one-point model | Z²/2 ≤ Z²/4 fails for Z ≠ 0 | Σ w_i = 1 is needed, and is assumed | none |
| 0.22(a), shift law | w = (2), U(X) = 2X_1 | U(X_1 + a) = shift(U X, 2a) | holds without normalisation | C02 |
| 0.19(b), r with f∘r = id | d(rX, rY) = d(frX, frY); order reflected by f; f(r c(a)) = f(c(a)) | r is an embedding | true | none |
| 3.8(a), sign of δ and the empty grain | δ = −1; s = {a} | −h ≤ 0 ≤ cross; h(⊤, ⊤) = h(⊥, ⊥) = 0 | true | none |
| 3.9(a) against PartV §3.13(a) | the one-point probe | surjectivity from the first and third clauses; conversely from a constant token | the definitions agree | none |
| 5.15, drop(L) | the clauses of RestrictionSpacesOfStations §1.7(c), (d) | G occurs in r < h < G ≤ sharp only; fitting names u, the kit, the field and primes | drop(L) is station parameters | C01 |
| 5.16(d) | unit(z′) = 1; L = SlackS_600000000 | val(height_z′) ≤ₐ val(height_z/unit(z)) ≤ₐ limit(c), one relation at v(L) ~ Slack_600000000 | as the library proves it (Low/Result.lean, meshSale) | none |
| 6.17, the conditional clause | an outcome whose plates fail the price page | the conclusion quantifies over proofs of the price page, so it is empty there | as stated | none |
| Comparison of 0.23 with the resolvent | τ = 1, m = 0 in `TauCeti.PenalizedConvex.apply_add_le_of_mem_moreauYosidaResolvent` | φ y + d(x, y)²/2 + d(y, v)²/2 ≤ φ v + d(x, v)²/2, which is (gap) | as stated | none |

## Checks run

Direction check:

    depcheck: 169 roadmaps, 961 edges, 0 problem(s)

Section check:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ExtractionOfGaussianFlags (#9330 at 33b19a5); RestrictionSpacesOfStations (#9131 at cbeab32); RestrictionSpacesOfStationsPartII (#9230 at c369113); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea); GlobalAndLocalRegisters (#9167 at 6b5bb27)
    sections: 0 finding(s) against feeef11a0d72 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

I ran no Lean: the elaborated types are the worker's, compared by reading.

## Verified sound

- Declarations read: 21 of `Suggested.lean` and 2 of the CATZeroSpaces unit, each against its prose statement. No `sorry` in a definition, no `set_option`, no `lemma`, no import of another roadmap.
- Targets read: 23 sections (0.19–0.23, 1.1–1.2, 2.3–2.6, 3.7–3.10, 4.11–4.12, 5.13–5.16, 6.17–6.18) and the 2 added sections.
- Checks tested: 38 in the README and 7 in the two units, each recomputed; none false, none vacuous.
- Locators verified: the 14 numbered items of OAI26BSD, each at the printed page the README gives (pp. 74, 75, 81, 87, 91, 92, 94, 95, 96, 97, 98, 100); ten files of OAI26lib (Desk/Luxury, Desk/Premium, Desk/Album, Low/Result, Low/Tune, Low/Portal, Flags/Tariff, Flags/Prox, Rectangle/Port, NSA/Pocket), whose declarations are those the Locators name.
- Statuses: the term of the contract is `luxury : Luxury` in Desk/Premium.lean, proved there from a statement of Low/Final.lean; 6.17 says "proved outside this roadmap", as filed.
- Sibling citations checked: 42 rows above, and the homonyms of the Conventions (InterpolationAtRetainedPlacesPartIV §5.23(b), club(p); ExtractionOfGaussianFlagsPartII §5.19, tariff(x) = fineRate·(5x − x²); RestrictionSpacesOfStationsPartII §2.7, resX).
- Pinned declarations opened: `le_of_forall_pos_le_add`, `Convexity.StdSimplex`, `IsometryEquiv.toRealLinearIsometryEquivOfMapZero`, `TauCeti.IsSubmodular`, `TauCeti.IsSubmodular.isMinOn_sup_inf`, `TauCeti.IsSubmodular.isSublattice_minimizers`, `TauCeti.moreauYosidaResolvent`, `TauCeti.PenalizedConvex.apply_add_le_of_mem_moreauYosidaResolvent`, `TauCeti.PenalizedConvex.subsingleton_moreauYosidaResolvent`, each in the file the README names.
- Ownership: no roadmap on main, open pull request or board package declares `PairLawCone` or `JointLaw`, states penalised barycentres over an ordered field, or states monotone minimisers of a parametrised submodular function (the one hit for "monotone minimizers", in MinimalConesAndBernsteinProblem, is about minimal graphs). The other packages that add to CATZeroSpaces add 1.4, 5.3, 6.4 and 6.5, not 3.5.
- Supplier additions: both units stand at the end of their layer with the next free id, in the form of the layer's last unit, with a needs line, no record line, no gap and no source line; the route of each derives its statement. The declarations of the CATZeroSpaces unit carry fully qualified names and open no namespace. GraphConnectivityAndFlows states no signature for its Layer 4, and the unit adds none.
- Policy: the pull request changes the package's folder only; no pull-request number, process word, machine path or extraction line in the README, the Lean file or the units.
- Later parts: RestrictionToSynchronizedIntervalsPartII to PartVIII and InternalWeakCurves are filed targets with no text; the README calls them planned and names no section of theirs, and I checked its consumer lines for PartII and InternalWeakCurvesPartII against those targets.
- Filed text: 18 sections compared, with the additions A1 and A2 of its §5 (board issue 42327); departures: none. The renamings (Pin = {1, 2, 3}, δ, ε, σ, α, β, γ, lw, resX, proj) are declared and change no statement; every status is as filed; the route of A1(ii) is as corrected after round 1, pass a, F01; the filed pointers to §14(b) of Part II and §§20–21 of Part VIII are carried by the names of those planned roadmaps, which have no sections to cite yet.

## Not verifiable

- That `Suggested.lean` and the CATZeroSpaces unit elaborate: this pass runs no Lean. The repair report records both as elaborated, and the recorded types are consistent with the file.
- Twenty-one of the thirty-one files of OAI26lib that the Locators name were not opened in this pass; for those the statements were checked for internal consistency and against the suppliers only.
- The statement `Low.solve` of Low/Final.lean, from which the library's term of the contract is built, was not opened; 6.17 gives no route and does not depend on it.

## Source issues

- none

## For the human reviewers

- Licence: `Suggested.lean` restates, over an ordered field and finite weights, the structures `Tariff`, `Best`, `Stable` and the theorems `gap`, `unique` of OAI26lib RC/Flags/Tariff.lean (field names `nonneg`, `zero`, `shift`, `seg` agree; statements generalised). The manifest records Apache-2.0.
- Licence: both sources are machine-written texts of one repository, recorded with licence class `author-page`; the filed text says its LICENSE leaves the copyright placeholder unfilled.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "7b5e47a3a6f7dda895971a6e31268446b43ce205", "job": "RT-RestrictionToSynchronizedIntervals~2a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x70"} -->
