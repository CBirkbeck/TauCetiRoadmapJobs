<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/47424#issuecomment-8111145364 -->
Red team round 1 pass a (claude) of f59a6b0

Verdict: needs_changes

**Source independence:** 15 passages compared with 2 sources, none shared (longest run in common: seven words describing the hypothesis of Definition 3.59, OAI26BSD line 3649); largest share OAI26lib, 31 of 46 locators; contents compared with OAI26lib through the file paths the README names (Layers 1–4 each draw on several of its folders; Layers 5 and 6 each on one): independent. Its folder listing as a whole was not read.

**Research link:** The vocabulary and the rendering contract are those of OpenAI's 2026 preprint on the Birch and Swinnerton-Dyer conjecture (Definitions 3.58–3.79, Theorem 3.75) and its Lean library; Layer 0 is the ordered-field form of barycentres and proximal maps in CAT(0) spaces (CATZeroSpaces §§3.2, 3.4). Rests on the README and OAI26BSD §§3.6–3.7.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for OAI26lib and OAI26BSD (openai/math, 2026, unrefereed; read here). Field: mathematics. No cited author matches the pull request's author. Layer 0 and the two additions generalise the library's statements; see below.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P1) The section added to CATZeroSpaces cites, for its second statement, a section of CATZeroSpaces Layer 1 that is neither on main nor in any open pull request

   An implementer who opens CATZeroSpaces to prove `penalisedBarycentre_dist_le` finds nothing behind the input of its route. The unit `additions/penalised-barycentres-ordered-field.md` bounds each bracket by "Reshetnyak's inequality for `d` … (the section on metrics with values in an ordered field at the end of Layer 1, its clause (ii))", and its needs line reads "Layer 1 (its section on metrics with values in an ordered field, clause (ii))". CATZeroSpaces on main has, in Layer 1, the sections 1.1, 1.2 and 1.3 only, and its §1.3 states Reshetnyak's inequality for real pseudometric spaces. No open pull request adds the cited section; the two packages that add a §1.4 to that layer (ArithmeticTensorProductFormulaPartV, ExtractionOfGaussianFlagsPartIII) add averaged quadrilateral inequalities. The section is a planned addition of HyperfiniteLengthCategoriesPartVI, which is an accepted design with no package: `packages/HyperfiniteLengthCategoriesPartVI/design/plan.json` lists it as the entry `ordered-field-reshetnyak-quadrilateral`, and that folder has no README, no `additions.json` and no unit. The package's own report says so and relies on the merge order; but a unit is applied to the supplier as it is on main, a design is not yet text, and the unit as written carries a citation by description that no heading answers. The README repeats the claim in the present tense in three places: "the section on metrics with values in an ordered field that HyperfiniteLengthCategoriesPartVI adds at the end of CATZeroSpaces Layer 1" (Scope and ownership, line 660; Exact supplier contracts, line 719), and through 0.23(b), which calls the triangle and CAT(0) hypotheses sufficient for conclusion (ii).

   The smallest repair makes the unit rest on its own hypotheses, which suffice. In the route of the second statement, replace the citation by the derivation, which uses the hypothesis on the points, the triangle inequality and field arithmetic only. For four points write dᵢⱼ = d(xᵢ, xⱼ); the unit uses (x₁, x₂, x₃, x₄) = (b′, b, xᵢ, x′ᵢ). If d₁₂, d₃₄ > 0 put η = d₁₂/(d₁₂ + d₃₄) and q = p_η(x₂, x₄). Then d₁₃² ≤ (d(x₁, q) + d(q, x₃))² ≤ d(x₁, q)²/η + d(q, x₃)²/(1 − η), and the hypothesis at z = x₁ and at z = x₃ gives d₁₃² ≤ ((1 − η)/η)d₁₂² + d₁₄² + d₂₃² + (η/(1 − η))d₃₄² − d₂₄² = d₁₄² + d₂₃² − d₂₄² + 2d₁₂d₃₄. If d₁₂ = 0 or d₃₄ = 0 the triangle inequality gives d₁₃ = d₂₃ and d₁₄ = d₂₄, or d₁₃ = d₁₄ and d₂₃ = d₂₄, and the inequality is an equality. I recomputed this: with this η both cross terms equal d₁₂d₃₄ and the coefficients of d₂₄² add to 1. The needs line then reads "Mathlib `le_of_forall_pos_le_add`" (and 1.3 for the comparison at K = ℝ, if wanted). In the README, the two sentences become "its design plans" or are dropped, and the third bullet of the CATZeroSpaces contract goes. The other repair, equally sound, is to write the Layer 1 section in this package as a further addition (the next free id of Layer 1 on main is 1.4) and cite it by id; HyperfiniteLengthCategoriesPartVI then cites it instead of adding it. The first statement of the unit (`penalisedBarycentre_gap`) does not depend on any of this and stands.

**Summary.** One finding (P1), two small corrections and one format note. The finding is in the section the package adds to CATZeroSpaces: its second statement rests on a section of CATZeroSpaces that exists nowhere yet. Everything else that was computed or opened held: the routes and Checks of Layer 0, the section added to GraphConnectivityAndFlows, the 23 Lean declarations against the README, every supplier id, the manuscript locators and eight files of the formal library.

## C01 — `PairLawCone.IsStableUpdate.norm_le` follows from two fields of the definition in one step

In `Suggested.lean` (line 282) the statement norm U(X) ≤ Σᵢ wᵢ norm Xᵢ is the field `dist_le` at the constant family `C.zero`, rewritten by the field `map_zero`: `C.norm X` is `C.dist X C.zero` by definition (line 181), so `simpa [norm, hU.map_zero] using hU.dist_le X fun _ => C.zero` closes it, and the hypothesis `hw` is not used. As an acceptance test it asks an implementer for nothing. Delete it from `Suggested.lean` (and from the list in the module docstring and in the "Formal statements" bullet); the README keeps the statement in 0.22(a), where its route says exactly this ("norm U X = d(U X, U 0)").

## C02 — The route of the zero-loss clause of 2.6(c) applies 0.22(b), which is stated for two indices, to three

2.6(c) asserts prox₀(two(t), X) = seg(X₁, X₂, res t) for X : Pin → Pt(V), and its route (line 328) says "0.22(b) with τ = res t". 0.22(b) (line 144) begins "Let ι = {1, 2} … and w = (1 − τ, τ)", so as stated it does not cover the index type Pin with the weights (1 − τ, τ, 0). The gap is one line: a weight 0 removes its term from fid, so fid(two(t), X, Y) is the two-point fidelity of (X₁, X₂). Either add that sentence to the route of 2.6(c), or state 0.22(b) for a finite ι and weights w_j = 1 − τ, w_k = τ, zero elsewhere; its route is unchanged (I checked: the only use of the weights is 2·fid(w, X, Y) = (1 − τ)d(Y, X_j)² + τ·d(Y, X_k)²).

## N01 — Spelling of the two added Lean names

`penalisedBarycentre_gap` and `penalisedBarycentre_dist_le` (`additions/penalised-barycentres-ordered-field.lean`) would stand in a file whose other names, like Tau Ceti's, write `Barycenter` (`exists_isFrechetBarycenter_two`, `TauCeti.IsFrechetBarycenter`). `penalizedBarycenter_gap` and `penalizedBarycenter_dist_le` would match; the unit's prose may keep the README's spelling.

## Supplier citations of the changed sections

Every section is new. The HyperfiniteLengthCategories family has no README on main or in a pull request: its six parts are accepted designs on the board (`packages/<Name>/design/README.md`), earlier in the merge order, and the rows below were read there. The other open roadmaps were read at their heads.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.19 | HyperfiniteLengthCategoriesPartVI §§0.17, 0.18, 0.19 | yes | yes | joint calculus, d = 0 iff equal, CAT(0) in (d), sorting in (e), superadditivity in (a) |
| 0.20 | HyperfiniteLengthCategoriesPartVI §§0.17, 0.18, 0.20 | yes | yes | shift rules of owe in 0.18(d), segment and sorting rules in 0.20(a) |
| 0.21 | HyperfiniteLengthCategoriesPartVI §§0.17, 0.18, 0.19 | yes | yes | four-point estimate (b), CAT(0) (d), sorting (e), shift formula (a) |
| 0.22 | HyperfiniteLengthCategoriesPartVI §§0.18, 0.19, 0.20 | yes | yes | d(seg, X) = t·d in 0.19(d); bounds of owe and tail in 0.20(a) |
| 0.23 | HyperfiniteLengthCategoriesPartVI §0.19 | yes | yes | pseudometric (c), CAT(0) (d) |
| 0.23 | CATZeroSpaces Layer 3 (§3.5, added) | as a unit of the package | yes for (i); (ii) see R01 | hypotheses of the unit are those 0.23(b) lists |
| 0.23 | GraphConnectivityAndFlows Layer 4 (§4.5, added) | as a unit of the package | yes | exchange hypothesis and both conclusions |
| 1.1 | HyperfiniteLengthCategories §§3.8, 4.9, 4.13 | yes | yes | probes of level 3; spaces and plots; extension of sequences, [H] testable in 4.13(b) |
| 1.1 | HyperfiniteLengthCategoriesPartII §1.2 | yes | yes | moderate elements in (d) |
| 1.1 | HyperfiniteLengthCategoriesPartV §§2.5, 2.7, 2.8, 3.11, 3.12 | yes | yes | penalties 2.5(c); kernels 3.11(a); rich spaces 3.12(a) |
| 1.1 | HyperfiniteLengthCategoriesPartVI §§1.1, 1.2 | yes | yes | axiom (R); box over testable types in 1.2(a) |
| 1.2 | HyperfiniteLengthCategories §4.9; PartV §§3.11, 3.12; PartVI §§1.1, 1.2 | yes | yes | Check uses PartVI §2.5(f), found |
| 2.3 | HyperfiniteLengthCategories §§2.4, 2.5; PartII §§1.1, 2.6 | yes | yes | transfer; res on moderate elements |
| 2.4 | HyperfiniteLengthCategories §4.11; PartV §§2.5, 2.8, 3.11; PartVI §1.1 | yes | yes | Check uses PartVI §2.5(d), found |
| 2.5 | HyperfiniteLengthCategoriesPartVI §§1.1, 1.2 | yes | yes | legality of the derived operations |
| 2.6 | HyperfiniteLengthCategoriesPartV §§2.7, 2.8, 3.11, 3.13 | yes | yes | minima of penalty-like payoffs on stocked families in 3.13(c); retracts of minted families in 3.13(a) |
| 2.6 | HyperfiniteLengthCategoriesPartVI §§1.2, 1.3, 2.5, 2.6 | yes | yes | detectable in 1.3(d); clip in 2.5(e), 2.6(e) |
| 3.7 | HyperfiniteLengthCategoriesPartIII §§2.4, 3.9; PartIV §§1.1, 1.2, 1.4; PartV §3.14; PartVI §1.3 | yes | yes | D = 0 iff ≤ in 3.9(c); span in 1.4(a); full stock in 3.14(c) |
| 3.8 | ExtractionOfGaussianFlags §3.10 | yes | yes | cells and masses (a), cross over cells (b), meshes (d) |
| 3.8 | HyperfiniteLengthCategoriesPartIII §§2.8, 3.12, 3.14; PartIV §§1.2, 2.5, 2.6, 2.7 | yes | yes | monotonicity of D in 2.8(a); pulses 2.5(e); formula on [a, b] in 2.6(a) |
| 3.9 | ExtractionOfGaussianFlags §3.10 | yes | yes | steps (b), rounding (c) |
| 3.9 | HyperfiniteLengthCategoriesPartV §§3.11, 3.12, 3.13, 3.14, 4.16 | yes | yes | 3.13 is headed "Token racks"; a token mint is defined in its (a) |
| 3.10 | ExtractionOfGaussianFlags §3.10 | yes | yes | shift bounds of rounding for grains fine at d in (c); mesh(a, b, d) in (d) |
| 3.10 | HyperfiniteLengthCategoriesPartII §1.2; PartIV §4.12; PartV §3.13; PartVI §3.9 | yes | yes | projection onto boxed points in 3.9(c), rich lifts in 3.9(a) |
| 4.11 | RestrictionSpacesOfStations §§2.8, 2.9 | yes | yes | Galois connection 2.8(c), commutation with maps 2.8(e), free bars and the classical half |
| 4.11 | HyperfiniteLengthCategoriesPartIII §§3.10, 4.15, 4.16, 4.17 | yes | yes | dim of products 3.10(b), 4.17(c) |
| 4.12 | RestrictionSpacesOfStationsPartII §§1.4, 3.16 | yes | yes | chassis, height, red₂; factories in 3.16(a) |
| 4.12 | RestrictionSpacesOfStationsPartIII §2.7 | yes | yes | grid actions in (c) |
| 4.12 | HyperfiniteLengthCategoriesPartII §§1.1, 1.2, 5.14; PartV §§2.5, 3.11–3.14 | yes | yes | horizon in 1.2(a) |
| 5.13 | HyperfiniteLengthCategoriesPartII §1.1; PartIII §§1.1, 3.9, 3.12, 3.13, 4.15, 4.16 | yes | yes | precisions (scale ≤ G with a unit); block maps in 4.15 |
| 5.14 | HyperfiniteLengthCategoriesPartIII §§3.10–3.14 | yes | yes | dim vert R + dim dom R = dim R in 3.11(b) |
| 5.15 | RestrictionSpacesOfStations §§1.7, 2.8 | yes | yes | settings in 1.7(c): only r < h < G and G ≤ sharp involve G; fitting in (d) involves u |
| 5.15 | RestrictionSpacesOfStationsPartII §§1.4, 2.7, 5.19 | yes | yes | the 22 operations are those of 2.7 and proj of 1.4(b); onDouble in 5.19(b) |
| 5.15 | HyperfiniteLengthCategoriesPartIII §§3.9, 3.14 | yes | yes | |
| 5.16 | GlobalAndLocalRegisters §4.12 | yes | yes | cold compiler with A in (d), pairing in (f) |
| 5.16 | RestrictionSpacesOfStationsPartII §§1.1, 3.13, 3.16 | yes | yes | "wide" involves u, bar and roomy, not G; PricePage in 3.13(c) |
| 5.16 | RestrictionSpacesOfStationsPartIII §§2.7, 2.9, 2.10, 2.11 | yes | yes | "bought at c" in 2.9(b); limit and MeshSale in 2.11(d) |
| 5.16 | HyperfiniteLengthCategoriesPartII §§1.1, 1.2, 5.14; PartIII §3.10; PartV §1.1 | yes | yes | low and thin in PartV §1.1(c) |
| 6.17 | RestrictionSpacesOfStationsPartII §3.13 | yes | yes | PricePage, for plain plates |
| 6.18 | ExtractionOfGaussianFlags §§2.6, 2.9 | yes | yes | lanes = Slack_690000000 in its Conventions; books in 2.9(b) |
| 6.18 | RestrictionSpacesOfStationsPartIII §§2.10, 2.11 | yes | yes | clause (5) of GoodCut is dim restrict(U, x) = mass(U)·res x |
| CATZeroSpaces 3.5 (added) | CATZeroSpaces Layer 1, section on metrics with values in an ordered field | no | — | R01 |
| GraphConnectivityAndFlows 4.5 (added) | GraphConnectivityAndFlows §4.1 | yes | yes | sublattice of minimisers; `TauCeti.IsSubmodular.isMinOn_sup_inf` at the pin |

## Declarations of Suggested.lean

All 23 carry their binders explicitly or through the `variable` line of the namespace `PairLawCone` (`K`, `Field`, `LinearOrder`, `IsStrictOrderedRing`, `P`, `Lattice`, `Add`, `SMul`); I compared each elaborated type with the README and none lost a binder.

| declaration | kind | context it needs | README | agrees |
| --- | --- | --- | --- | --- |
| `JointLaw` | structure | ordered field, lattice with + and • | PartVI §0.17 (i)–(iii), 16 laws | yes |
| `PairLawCone` | structure | same | PartVI §0.17 (J), (A), (S), (O), √ as data | yes |
| `seg` | def | field, order, +, • | clamped τ | yes |
| `IsWeights` | def | field, order, `Fintype ι` | wᵢ ≥ 0, Σ = 1 | yes |
| `zero`, `tr`, `shift`, `dist`, `norm`, `owe` | defs | cone `C` | derived operations | yes |
| `fid` | def | cone, `Fintype ι` | 0.21 | yes |
| `IsTariff` | structure | cone | 0.21(b), five clauses | yes |
| `IsBest` | def | cone, weights | 0.21(c) | yes |
| `IsStableUpdate` | structure | cone, weights | 0.22, four clauses | yes |
| `IsBest.gap`, `.unique`, `.tr_eq`, `.dist_le`, `.le_of_forall_le` | theorems | `IsTariff`, `IsWeights` | 0.21(c) | yes |
| `isStableUpdate_of_isBest` | theorem | `IsTariff`, `IsWeights` | 0.22(a) | yes |
| `IsStableUpdate.shift_eq`, `.owe_le` | theorems | `IsWeights`, `IsStableUpdate` | 0.22(a) | yes |
| `IsStableUpdate.norm_le` | theorem | same | 0.22(a) | yes; C01 |

Headline theorems of the README: best points in a pair-law cone (stated: the five clauses of 0.21(c)); the proximal point 2.6(c), box stock of views 3.10(c) and the rendering contract 6.17 (not statable; the module docstring names each with the carriers it lacks, and none of those carriers is in Mathlib or Tau Ceti at the pins).

## Adversarial pass

| statement | instance | values computed | result |
| --- | --- | --- | --- |
| 0.19(a) segment | X = 0, Y = 2, t = 1/2, Z = −1 | d(X, Z) = 1 ≤ 1, d(Y, Z) = 3 > 1; bound t(1 − t)D²(t + (1 − t) − 1) = 0 | holds; both bounds needed |
| 0.19(a) Pythagoras | weights (1, 2), X = (1, 0), Y = (0, 3) | 18 + 1 = 19 = d(X, Y)²; 1 + 18 = 19 | holds |
| 0.19(a) chain | (0, 1, 2) and (0, 2, 1) | 1 + 1 ≤ 4; 4 + 1 > 1 | order needed |
| 0.19(b) action | a ≥ 0 | 2a²norm(X)² − 2a·a·π(X, X) = 0 | holds |
| 0.19(b) joins | b = fX ⊔ fY | d(X, Y)² + 2d(b, f(X ⊔ Y))² ≤ d(X, Y)² | holds |
| 0.19(b) monotone | reflection in n = (1, 1, −2) | R(0, 0, 1) = (2/3, 2/3, −1/3), not ≥ 0 | hypothesis needed |
| 0.20(a) clip | φ = 1 on 0 < |u| ≤ 1 | f(1, 0) = 1 > 0 = f(3, 0) | submodularity needed |
| 0.20(b) owe(i, a) | X = 0, b = min(a, 0) | max(b, 0)·m = 0 | zero at 0 |
| 0.21(c) gap | t ∈ (0, 1) | c + F(Y) + D²/2 ≤ e + F(Z) + tD²/2; lemma with k = D²/2 | holds |
| 0.21(c) trace | a = ±1 | 0 ≤ a(tr Y − E_w tr X) both signs | equality |
| 0.21(c) contraction | D = 0 and D > 0 | D² ≤ D·E_w d | holds, right side ≥ 0 |
| 0.21 Check | weights (1/2, 1/4, 1/4), inputs (0, 4, 8) and (0, 4, 12) | means 3 and 4; 1 = (1/4)·4 | equality |
| 0.21 Check soft threshold | L = |x₁ − x₂|/4, X₁ = (1, −1) | u = 1/2, value 3/8; 1/2 at X₁ and at 0; gap 3/8 + 1/8 = 1/2 | holds |
| 0.21 Check order | X′₁ = (1, 0) | s = 1/2, u = 0; d² = 1/2 = 1/2 | Y ≤ Y′ |
| 0.21 weights | (1, 1) on (0, 2) | Σ wᵢ tr Xᵢ = 2 ≠ 1 | Σ = 1 needed |
| 0.22(a) shift | aᵢ ≥ 0 | d² − 2E²m + E²m = d² − E²m ≤ 0 | holds; uses neither wᵢ ≥ 0 nor Σ = 1 |
| 0.22(b) | τ = 1/2, X = (0, 2) | fid = 1/2 = (1/2)(1/2)·4/2 | holds |
| 0.23(c) | Y = (1/2, −1/2), Z = (1/2, 1/2) | meet = Y, join = Z | holds |
| CATZeroSpaces 3.5 (i) | ℝ, weights (1/2, 1/2), x = (0, 2) | 1/2 + (y − 1)²/2 = ((y − 1)² + 1)/2 | equality |
| CATZeroSpaces 3.5 (i) against §3.2 | t = 1/2 | −W·d²/8 = −(c/4)d², c = W/2 | consistent |
| CATZeroSpaces 3.5 (ii) | weights (1, 1), x = (0, 2), x′ = (0, 4) | 2·1 ≤ 0 + 2 | equality |
| GraphConnectivityAndFlows 4.5 | f = (x − θ)² on {0, 1}² | 0 ≤ 2; minimisers 0, 1 | holds |
| 4.5 negative | f = −(x − θ)² | 0 > −2; minimisers 1, 0 | fails, as said |
| 4.5 special case | θμ − w | (θ′ − θ)(μ(a ⊔ b) − μ(b)) − defect ≤ 0 | holds |
| 4.5 route | L × {0 < 1}, four cases of indices | each is the hypothesis at (θ, θ), (θ′, θ′), (θ, θ′) or the last with a, b exchanged | F submodular |
| 2.6 Check | weight 1, Xₚ = c(0), Y = c(3) | 1/2 ≤ 9/2; with Xₚ = c(3): 0 → 2 | box needed |
| 3.7 Check | s = {0, 1} | ⊤ for t ≤ 0, u(1) on (0, 1], ⊥ after | holds |
| 3.8(a) | δ < 0; δ > 0; t outside (lo, hi]; no cell | δh ≤ 0 ≤ cross; δh ≤ mass·h; 0 ≤ cross | holds in all four |
| 3.8(c) | a = 1/2, b = 1; a = 0 | (1/2)D ≤ D; D(X₁, ⊤) = 0 | holds |
| 3.10(c) | mesh(−b′, b′, 1/v(G)), b′ = 0 | widths in [min(2b′, 1/(2v(G))), 1/v(G)]; grain {0}, only the point 0 | holds |
| 4.11 Check | ℤ/p ⊕ ℤ/p² | dim ρ₁ = 1; (3, 1) gives 2, (1, 3) gives 0; increments 2, 1, 0 | holds |
| 4.12 Check | v(G) = √(log H) | v(G)³ = (log H)^(3/2) > log H | not a pocket scale |
| 5.13 Check | unit 2, x = res 4, y = res 2 | val(x/2) = 2; 4 − 2 not tiny | Span, not Fix |
| 5.15 Check | drop(L) | r < h < L ≤ G ≤ sharp; fitting at u | station parameters |
| 5.16(d) | L = SlackS_600000000 | ≤ₐ at v(L) and at Slack_600000000 agree; max(a − c, 0) ≤ max(a − b, 0) + max(b − c, 0): 1 ≤ 2 | holds |
| 6.17 | library statement | ∀ z, scope, ask: pocket → ∃ outcome, ∀ price page, anchorage of its factory | same statement |

## Verified sound

- Read: README (733 lines), `Suggested.lean` (288 lines, 23 declarations), both units and the Lean of the first, the filed text (18 sections and the two additions A1, A2).
- Targets: 23 sections; every route of Layer 0 recomputed line by line; 28 Checks evaluated (table above), none false or vacuous.
- Locators: 15 of OAI26BSD (Definitions 3.58, 3.59, 3.63, 3.64, 3.69, 3.71, 3.74, 3.76–3.79, Theorem 3.75, §§3.6.2.5, 3.7.3.2), all at the printed pages given. OAI26lib: Desk/Luxury (the statement of 6.17), Desk/Premium (`luxury`, a closed term over `Low.solve`), Flags/Tariff (fid, Tariff, Best and its seven laws, Stable, of_best), NSA/Pocket, Rectangle/Port (Anchorage, Station and its four consequences), Desk/Album, Low/Result (Ask, Outcome, factory, meshSale: field by field as 5.16), Low/Render (Scope, drop, KitParts, Gentle, Render).
- Pinned declarations opened: `TauCeti.IsSubmodular`, `TauCeti.IsSubmodular.isMinOn_sup_inf`, `TauCeti.IsSubmodular.isSublattice_minimizers` (the route of §4.5 meets every hypothesis, the meet lying in s and the join in t); `le_of_forall_pos_le_add`; `Convexity.StdSimplex`; `IsometryEquiv.toRealLinearIsometryEquivOfMapZero`; `TauCeti.moreauYosidaResolvent` and the two `TauCeti.PenalizedConvex` lemmas.
- Additions: ids 3.5 and 4.5 are free on main and nothing on main cites them; neither statement is stated on main, in an open pull request or at the pins (searched by object: penalised barycentres, monotone minimisers, increasing differences). GraphConnectivityAndFlows' Lean file has no Layer 4 declarations, so §4.5 needs none. VerticalFluxReductionPartII's design also plans a §4.5 there; it is later, and the second to merge renumbers its addition and its citations.
- Duplication: Layer 0 is not in Mathlib or Tau Ceti; `JointLaw` and `PairLawCone` restate HyperfiniteLengthCategoriesPartVI §0.17 clause for clause in this roadmap's namespace, and the README and the docstring name the owner.
- Policy: no `set_option`, no `lemma`, no sorry'd data, no pull-request numbers or process words in the README, the Lean file or the units; the pull request changes only the package folder.
- Dependency check: `depcheck: 165 roadmaps, 941 edges, 0 problem(s)`.
- Section check: `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ExtractionOfGaussianFlags (#9330 at 33b19a5); RestrictionSpacesOfStations (#9131 at cbeab32); RestrictionSpacesOfStationsPartII (#9230 at c369113); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea); GlobalAndLocalRegisters (#9167 at 6b5bb27)` and `sections: 0 finding(s)`.
- Filed text: 18 sections compared (board issue 42327, §§1–18, with A1 and A2 of its §5); departures: none. Renamings (Pin = {1, 2, 3}, δ, ε, σ, α, resX, proj, lw) are declared in the Conventions; A1 is carried as CATZeroSpaces §3.5 and A2 as GraphConnectivityAndFlows §4.5; every status is as filed.

Source independence: 15 passages compared with 2 sources, none shared (longest run in common: seven words describing the hypothesis of Definition 3.59, OAI26BSD line 3649); largest share OAI26lib, 31 of 46 locators; contents compared with OAI26lib through the file paths the README names (Layers 1–4 each draw on several of its folders; Layers 5 and 6 each on one): independent. Its folder listing as a whole was not read.

Research link: The vocabulary and the rendering contract are those of OpenAI's 2026 preprint on the Birch and Swinnerton-Dyer conjecture (Definitions 3.58–3.79, Theorem 3.75) and its Lean library; Layer 0 is the ordered-field form of barycentres and proximal maps in CAT(0) spaces (CATZeroSpaces §§3.2, 3.4). Rests on the README and OAI26BSD §§3.6–3.7.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for OAI26lib and OAI26BSD (openai/math, 2026, unrefereed; read here). Field: mathematics. No cited author matches the pull request's author. Layer 0 and the two additions generalise the library's statements; see below.

## Not verifiable

- The six parts of HyperfiniteLengthCategories exist only as accepted designs; the ids cited were found there, and may move when those parts are packaged.
- The truth of the statements of Layers 1–6 beyond their routes: they rest on the suppliers' sections and on library files I read as text; nothing was built. The chain below `Low.solve` (ER/Low/Final.lean) was not opened.
- The 23 library files not listed above (Rich/Club, Plots, Gates, Box, Stock, TupleMint, Round; Flags/Iso, Loss, Prox, GridCompact, Extract, ViewCompact; Dynamo/Weights; HX/Compact, RollPi, BarProduct; Rectangle/Solvent; Low/Tune, Portal, Frames, Twin; Rebase/Raw): their declaration names were not checked one by one.
- Whether HyperfiniteLengthCategoriesPartVI's own Lean file will declare the pair-law cone with the same fields: it has no file yet.

## Source issues

- none

## For the human reviewers

- Scope: Layer 0 (0.19–0.23, over any ordered field with square roots and finitely many weights) and both added sections have no source but the routes written in the package; README 0.23 says the library states them for no general K. Whether decision 1 covers them is yours.
- Licence: `IsTariff`, `IsBest` and `IsStableUpdate` in `Suggested.lean` have the fields of Tariff, Best and Stable in openai/math, lean/OAI/NumberTheory/RankCircuits/Flags/Tariff.lean, read over K with other names. The filed text gives Apache-2.0; I did not open the licence file.
- Not tested: OAI26lib has the largest share of locators; its folder listing was not read as a whole, so the arrangement was compared through the 31 file paths the README names.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "f59a6b011efa8ab8cd199766bc3561178ac926f6", "job": "RT-RestrictionToSynchronizedIntervals~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
