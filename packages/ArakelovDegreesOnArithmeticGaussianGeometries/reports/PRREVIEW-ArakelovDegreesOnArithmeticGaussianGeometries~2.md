# Review of ArakelovDegreesOnArithmeticGaussianGeometries (pull request #7270 at de0636e)
**Verdict:** accepted

**Summary.** Accepted: this second full review of the same head again found no false, unsupported or unowned statement. I recomputed every section by hand (the cocycle identity, the elimination maps, the line estimate, the chain formulas, the amplification iteration, both separation theorems), read the sampled sections against the AAC26 files, and resolved every supplier citation. The previous review had no findings; its three small corrections, all to the pull request's description, stand unrepaired because neither the folder nor the description has changed. There are no format notes. Two facts are left for the human reviewers: a supplier that is not yet in the repository, and the closeness of two Lean statements to the Apache-2.0 source.

## C01 — The description says every roadmap it does not list is on main or a consumer, but one supplier is neither

The description says: "Roadmaps on main are cited by name; everything else named in the README is a consumer, not a prerequisite." A reader would merge this roadmap once the listed pull requests are in. The README cites ArithmeticGaussianGeometries as a supplier: §2.1 for saturated realisations (Conventions and Layer 1), and §1.2(c) for the truncation identity in the Checks of 3.1. That roadmap is not on main and is not among the listed pull requests; it exists as an accepted design on the board (`packages/ArithmeticGaussianGeometries/design/README.md`), where §2.1(a), (d), (e) and §1.2(c) state what is used.

A sentence that would be right: "Besides the pull requests below, the README cites ArithmeticGaussianGeometries (§§1.2 and 2.1), which is not yet on main or in an open pull request and must merge first."

## C02 — Two sentences of the description announce lists that do not follow

"An Arakelov degree is a real function on the step-generated subspaces of every power W^ι with these properties:" and "Dependencies (the roadmaps the README cites by name and section, and what they in turn need; the Lean imports none of them)." are each followed directly by unrelated text. Either add the lists (the clauses (D1)–(D8) of README 2.1; the suppliers of the README's supplier contracts), or end the two sentences where they stand.

## C03 — The summary block gives Layer 1 a wider generality than the README states

The summary block says "The defect calculus holds for every saturated realisation over a commutative ring". The README states 1.1 for a finite-mass system of any mass, but 1.2 and 1.3 only at mass 1 (opening of Layer 1; the Generality bullet of the Conventions). For 1.3 the restriction is needed: its route uses r(M_u⁻¹B) = o^ι ∩ M_u⁻¹r(B), and at mass m < 1 the local rank of r(W^ι) is card(ι)·m < card(ι), so r(W^ι) ≠ o^ι.

A sentence that would be right: "The defect calculus holds for every saturated realisation over a commutative ring, of a mass-one system for its split-map, join and elimination laws."

## Questions for the author

- Does 1.2 need mass 1? Its route uses the cocycle identity (any mass), ArithmeticGaussianGeometriesPartII §3.1(b) and §3.2(a), and (R2). At that roadmap's head, the route of §3.1(b) rests on r(tS) = sat(t·r(S)) and on LatticeSystemsWithRealScalingAndPlaces §13.3(c), and neither mentions the mass. If so, 1.2 could be stated for every mass, as 1.1 is. I did not open §13.3(c), and the supplier's Layer 3 fixes mass 1 throughout, so I cannot say that it is mass-free.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1(b) cocycle (headline) | t = diag(1, ℓ), s = (1 0), S = W²; s = 0; scalars q, q′ | 0 + 1 = 0 + 1; ldef(t, S) both sides; (v(q) + v(q′))·rank S both sides | holds; rederived from (R4), axioms (ii)–(iv), kernel law, nothing subtracted | none |
| 1.1(a) restriction | S ⊆ ker(t − t′) | tS = t′S and t·r(S) = t′·r(S) by the kernel law | holds | none |
| 1.2(a), (b) | F = (ℓ), t = 1; S = W ⊕ 0, S′ = (1, ℓ)W | rank S against 0; r(S) + r(S′) = o ⊕ ℓo, jdef = 1 | holds; E(S ∩ ker t) = ES ∩ ker(tE′) checked | none |
| 1.3(a)–(c) | κ = ∅; ι = {1, 2}, u = (q), S = W ⊕ 0 | 0 = 0; rel(o², o ⊕ qo) = v(q) = rel(o, qo) | holds; both identities in T and the transport rederived | none |
| 1.4 | (q, 1)ᵀ on W; pr on (q, 1)W | 0; log abs(q) + 0 = gdef(pr, vW) + 0 | holds | none |
| 2.1 (D1)–(D8) | zero family at (5, 1)W; g = [[q, −1], [0, q]], q ≥ 7 | (D8): 0 ≥ log(5/4) false; (D7): 0 ≥ log(q/6) false | Checks true; eight clauses match AAC26 LSD/ArakelovDegree.lean | none |
| 2.2 | ι = ∅; W and 0 | 2·deg = deg; (D2), (D6) with h(1) = h(0) = 0 give 0 | holds | none |
| 2.3 lines (headline) | n = 1; (0, 1); (3, 4); (q, 1) | [−log 2, log 2] ∋ 0; [−log 2, 2 log 2] ∋ 0; [−4 log 2, 0]; −log abs(q) ± 2 log 2 | holds; gdef(pr, uW) = log m − log d rederived | none |
| 3.1 chains | one coordinate; W ⊕ U with v = (q) | (0, a·u − log(1 + c)); X = (1 − u)·log abs(q), y = a₁u + a₂ − log 2 | matches AAC26 MDD/Count.lean | none |
| 3.2 unfolding | same two chains | y = a₁ + a₂ − a₁(1 − u) − log 2; recursion a_k − a_k(rank M_vS + 1 − rank S) | agrees with 3.1; matches MDD/Index.lean | none |
| 3.3 entropy | v = (q); v = (1 1), u = 0; row with n_j = 0 | h(u) + (1 − u) log abs(q) both sides; log 2 = log 2; η(1) = 0 ≤ log c_j | holds; matches MDD/RelBound.lean | none |
| 3.4 chain bound | two coordinates | (1 − u)(log abs(q) − a₁ + a₂) ≤ log 2 + h(u), left side ≤ 0 | holds | none |
| 3.5 cut and image | g = (q), S = W; S₁ ⊕ S₂ | X′ = log abs(q), y′ = −log 2; gdef(pr, S) = 0 | holds; cocycle step of (a) rederived in [0, ∞] | none |
| 4.1 induction | G(x, z) = (tx − z, x); diagonal (1, 1)W | flat G(S ⊕ S′) = S ∩ t⁻¹S′; relabelled-product property fails on the diagonal | holds | none |
| 4.2 domination | (d) composed | d = E(U, a⁰) + rΣrank U_i − (B + r·rank S + cost g) | constant of (d) confirmed; matches MDD/Bound.lean | none |
| 4.3 finiteness (headline) | Q = [t; 1]S; a column v | gdef(t, S) ≤ gdef(pr, Q) ≤ X < ∞; log d | holds | none |
| 5.1 (headline) | ℤ with ℕ(1, 0) + ℕ(−1, −1); ℤ/2; drop (H1); drop (H2) | c ∈ [0, 1]; f = 0; no f; no f | holds; maximal-submonoid argument rederived | none |
| 5.2 (headline) | one basis element; swap on {b₁, b₂} | [x, −y] nonempty iff x + y ≤ 0; solutions [0, 1]², invariant (½, ½) | holds; trace kills H_s | none |
| 6.1, 6.2 | (q, 1)ᵀ on W; (g, R) and (R′g, R′R) | −log abs(q) − 2 log 2; value unchanged | six kinds match LSD/FinsuppLinearCombinationsInCompletion.lean | none |
| 6.3 amplification | Step A; Step B at k + 1; scalar on a step; a line | (α − r)N·rank S + q(s − NH) + (q + 1)NG; excess L^k·H ≥ 0; −log 2; −2 log 2 | holds; Step B needs no sign of val | none |
| 6.4 consistency | cut + add on W ⊕ W; line combination | c = 0 with γ = −2 log 2; γ = −4 log 2 | holds | none |
| 7.1 existence (headline) | (Sp) at L_q without each kind | rank sums ≥ 0 against −1, ≤ 0 against 1; N ≤ 0 against N(L_q) = 1 | holds | none |
| 7.2 (headline) | binary model against binary seed model | same data and five clauses at the two suppliers' heads | chain ends at ArithmeticGaussianGeometriesPartII §6.2(c), same universes in Lean | none |
| 7.3 convexity (headline) | (D1) false; zero family; L_5 | empty set is convex and closed; 0 excluded; deg(L_5) ≤ log(4/5) | holds on any data | none |
| C03: 1.3 below mass 1 | mass m < 1 | lr(r(W^ι)) = card(ι)·m < card(ι) = lr(o^ι) | mass 1 needed in 1.3 | description only |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1, 1.2, 1.3 | ArithmeticGaussianGeometriesPartII §1.1 | yes (open head ebe5873) | yes | (a): a system read over A |
| 1.1, 1.3 | ArithmeticGaussianGeometriesPartII Layer 3 | yes | yes | ldef_r(t, S) = rel_T(r(tS), t·r(S)); the layer fixes mass 1, 1.1 restates the formula |
| 1.2 | ArithmeticGaussianGeometriesPartII §3.1 | yes | yes | (b) split images |
| 1.2, 1.4 | ArithmeticGaussianGeometriesPartII §3.2 | yes | yes | (a), (c), (d), (e) |
| 1.4, 2.1, 3.1, 3.4 | ArithmeticGaussianGeometriesPartII §5.1 | yes | yes | (A5), (A13), (A14), gdef |
| 1.4, 2.1, 2.3, 6.2 | ArithmeticGaussianGeometriesPartII §5.3 | yes | yes | (a) product formula |
| 7.2 | ArithmeticGaussianGeometriesPartII §6.2 | yes | yes | (c) from a binary seed model |
| 2.1, 6.1 | ArithmeticGaussianGeometriesPartII Conventions | yes | yes | every coordinate alphabet |
| 1.1, 1.2, 1.3 | ArithmeticGaussianGeometries §2.1 | board design only | yes | (a), (d), (e) |
| 3.1 (Check) | ArithmeticGaussianGeometries §1.2 | board design only | yes | (c) truncation identity |
| 1.1 | LatticeSystemsWithRealScalingAndPlaces §3.1 | yes (open head 48696c9) | yes | complete strict measured systems |
| 1.1, 1.3 | LatticeSystemsWithRealScalingAndPlaces §3.3 | yes | yes | (a), in [0, ∞] |
| 1.3 | LatticeSystemsWithRealScalingAndPlaces §4.1 | yes | yes | (C1) |
| 1.1, 1.2, 1.3 (Checks) | LatticeSystemsWithRealScalingAndPlaces §7.2 | yes | yes | rel(o^ι, p·o^ι) = v(det p) |
| 1.1, 1.3 | ContinuousRankLatticesAndFiltrations §10.1 | yes (open head 6bd1b31) | yes | axioms (ii), (iii) |
| 1.3, 3.1, 3.2, 3.5, 6.2, 6.3, 7.1 (Check) | ContinuousRankLatticesAndFiltrations §10.2 | yes | yes | rank–nullity |
| 1.3, 2.1, 2.2, 2.3, 3.2, 3.5, 4.1, 4.2, 6.1, 6.3 | ContinuousRankLatticesAndFiltrations §9.2 | yes | yes | sums, products, column images |
| 4.1 | ContinuousRankLatticesAndFiltrations §9.1 | yes | yes | submodule systems |
| 2.1, 6.1 | ContinuousRankLatticesAndFiltrations §9.3 | yes | yes | morphisms |
| 2.1, 4.1, 4.2, 4.3, 6.1 | ContinuousRankLatticesAndFiltrations §9.4 | yes | yes | least family, itself a system |
| 2.1, 6.1 | ContinuousRankLatticesAndFiltrations §12.1 | yes | yes | rank-preserving actions |
| 7.2 | ContinuousRankLatticesAndFiltrations §13.3 | yes | yes | independent families |
| 7.1 | EntropyProfilesAndGaussianModels §2.2 | yes (open head e54258b) | yes | (c) |
| 2.1, 6.1 | EntropyProfilesAndGaussianModels §4.4 | yes | yes | 𝒢 preserves finite support |
| 3.3, 3.4 | EntropyProfilesAndGaussianModels §8.2 | yes | yes | row allocations, E(v, w) |
| 2.2, 4.1, 4.2, 6.3 | EntropyProfilesAndGaussianModels §8.5 | yes | yes | finitely supported filtrations |
| 2.2, 4.1, 4.2, 6.3 | EntropyProfilesAndGaussianModels §10.3 | yes | yes | F(zero) = const_0 |
| 7.2 | EntropyProfilesAndGaussianModelsPartII §3.1 | yes (open head 7cc4237) | yes | binary = seed on the binary alphabet |
| 2.1, 6.1 | EntropyProfilesAndGaussianModelsPartII §5.1 | yes | yes | (equivariance), (chain) |
| 2.1, 6.1 | EntropyProfilesAndGaussianModelsPartII §5.2 | yes | yes | step family, mixed alphabet |
| 2.1 (Check), 2.2, 3.4 (Check), 4.1, 4.2, 6.1 (Check), 6.3, 7.1 (Check) | EntropyProfilesAndGaussianModelsPartII §5.3 | yes | yes | F(zero) = const_0 |
| 7.2 | GaussianModelsFromPlanarPricesPartII §5.2 | yes (open head 48076e1) | yes | four model clauses |
| 7.2 | GaussianModelsFromPlanarPricesPartII §11.2 | yes | yes | binary models |
| 7.2 | GaussianModelsFromPlanarPricesPartII §11.3 | yes | yes | one exists |

- Downstream use: existence 7.1 (every roadmap under Downstream consumers), 6 clauses: coordinate alphabet → EntropyProfilesAndGaussianModels §1.1, `Alphabet`; arithmetic Gaussian geometry → ArithmeticGaussianGeometriesPartII §5.1, `Alphabet.IsArithmeticGaussianGeometry`; step family → ContinuousRankLatticesAndFiltrations §9.4, `generatedFamily`, `Alphabet.stepSet`; gdef → 1.4, `totalImageDefect`; (D1)–(D8) → 2.1, `Alphabet.IsArithmeticGaussianGeometry.IsArakelovDegree`; existence → 4.1, 4.3, 5.2, 6.4.
- Downstream use: unconditional existence 7.2, 3 clauses: mixed alphabet → EntropyProfilesAndGaussianModels §1.1, `Alphabet.mixed`; a geometry → GaussianModelsFromPlanarPricesPartII §11.3 with ArithmeticGaussianGeometriesPartII §6.2(c); a degree → 7.1. Both statements are in Suggested.lean and elaborate.
- Previous review: no findings to repair; its small corrections C01–C03 are raised again unchanged, since the folder and the description are unchanged.
- Source locators checked against the text: 2.1, 1.1, 1.2, 1.4, 2.2, 2.3, 3.1, 3.2, 3.3, 3.4, 3.5(a), 4.2, 4.3, 5.1, 5.2, 6.1, 6.3 and 7.1 in 19 AAC26 files at commit 91ea0fd (for example AAC26 RedBound.lean line 118, Count.lean lines 25–33, RelBound.lean line 125, Bound.lean lines 64–70, GramEqDet.lean line 157, MvPolynomial.lean lines 38 and 78); 7.3 has no source, as stated.
- Library declarations opened at the pins: 13 Mathlib names in the stated files (among them `Real.binEntropy_le_log_two`, `zorn_le_nonempty₀`, `Finset.gcd_eq_sum_mul`, `tsum_add`, `tsum_eq_iSup_sum`, `riesz_extension`) and Tau Ceti `TauCeti.gcd_mul_height2_intCast`, `TauCeti.height2`, `TauCeti.arakelovLogHeight`; no Tau Ceti file has submodule systems or saturated realisations.
- The 63 supplier definitions restated in Suggested.lean have the bodies of the ArithmeticGaussianGeometriesPartII companion file at its head; that file declares no image defect, so `imageDefect`, `totalImageDefect` and the degree predicate have one declaration.
- Elaboration: Suggested.lean elaborates with eight `sorry` warnings and nothing else; no `set_option`, no sorry'd data, no `variable` block. One-tactic probe (`simp`, `rfl`, `infer_instance`, `aesop` in place of each `sorry`): none of the eight closes.
- Automatic checks: all passed. Dependency check: `depcheck: 47 roadmaps, 160 edges, 0 problem(s)`. No change outside the folder; metadata `topic = "math.NT"`, `core = true`.
- Overlap check: read ArithmeticGaussianGeometriesPartII, EntropyProfilesAndGaussianModelsPartII, GaussianModelsFromPlanarPricesPartII, EntropyProfilesAndGaussianModels, LatticeSystemsWithRealScalingAndPlaces (no roadmap on main is listed); shared: the image defect and gdef, owned by ArithmeticGaussianGeometriesPartII (Layer 3, §5.1) and cited here; nothing else shared.

Source independence: 16 passages compared with 1 source (19 AAC26 files, Lean code without prose), none shared beyond formulas the mathematics forces; largest share AAC26, all 25 locator groups; contents compared with AAC26's folders MDD, LSD and SRI: independent, each layer draws on files of several folders in the order its dependencies force.

Research link: Layers 2, 6 and 7 are the Arakelov-degree framework of the Alpöge–Anonymous–Claude Lean development (2026, project 11: abc, Roth, subspace theorem, class groups), whose LSD/NonemptyArakelovDegree.lean proves existence and MDD/AddBound.lean the degree-defect bounds; the README names its planned consumers. Rests on the README and the files read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics and importance for AAC26 (GitHub, commit 91ea0fd, 29 files read), which carries (D1)–(D8), elimination chains, domination, the cocycle identity, finiteness, both separation theorems and existence; 2.3 and 7.3 are short consequences of those clauses. Field: mathematics. No source author matches the pull request's author.

## Not verifiable

- ArithmeticGaussianGeometries §§1.2 and 2.1: no README of that roadmap is on main or at an open pull-request head; the citations were checked against its accepted design on the board, whose numbering may still change.
- LatticeSystemsWithRealScalingAndPlaces §13.3(c), on which ArithmeticGaussianGeometriesPartII §3.1(b) and so 1.2 rest, was not opened.
- AAC26 files cited for 3.5(b), 4.1, 6.2 and 6.4 (EvalDistinctElim, SubHI, SubTopSumPermData, WordOneLe, GrothendieckAddGroupSuccNsmul and the Step A helper files) were not reread this round; those sections were recomputed by hand only.

## Source issues

- none

## For the human reviewers

- ArithmeticGaussianGeometries, cited for §§1.2 and 2.1 (README Conventions, Layer 1, Checks of 3.1), is not on main and has no open pull request; it is a board package with an accepted design.
- Licence: fields of `IsArakelovDegree` (largest-entry and row-cost expressions) and the hypotheses of `exists_invariant_le_of_locallyFinite` (binders `hG`, `c`, `hc`, `γ`, `hγ`) closely follow AAC26 LSD/ArakelovDegree.lean and LSD/GramEqDet.lean (Apache-2.0); declaration names differ.
