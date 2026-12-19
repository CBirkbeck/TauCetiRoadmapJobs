# Review of ArakelovDegreesOnArithmeticGaussianGeometries (pull request #7270 at de0636e)
**Verdict:** accepted

**Summary.** Accepted. The checks found no false, unsupported or unowned statement. I recomputed the cocycle identity, the line estimate, the elimination-chain formulas, the amplification lemma and both separation theorems by hand. The definition (D1)–(D8) and every sampled locator agree with the AAC26 files, and every supplier citation resolves. There are three small corrections, all to the pull request's description and none blocking, and no format notes. One fact is left for the human reviewers: the supplier ArithmeticGaussianGeometries is not yet in the repository.

## C01 — The description says that every roadmap it does not list is on main or is a consumer, but the README has a supplier that is neither

The description says: "Roadmaps on main are cited by name; everything else named in the README is a consumer, not a prerequisite." A reader of it would merge this roadmap once the pull requests in the merge-order paragraph are in. But the README cites ArithmeticGaussianGeometries as a supplier: §2.1 for saturated realisations throughout Layer 1 and the Conventions, and §1.2(c) for the truncation identity in the Checks of 3.1. That roadmap is not on main and is not among the listed pull requests. A sentence that would be right: "Besides the pull requests below, the README cites ArithmeticGaussianGeometries (§§1.2, 2.1), which is not yet on main or in an open pull request and must merge first."

## C02 — Two sentences of the description introduce lists that are not there

"Dependencies (the roadmaps the README cites by name and section, and what they in turn need; the Lean imports none of them)." and "An Arakelov degree is a real function on the step-generated subspaces of every power W^ι with these properties:" are each followed directly by unrelated text. Either add the lists (the clauses (D1)–(D8) of README 2.1, and the suppliers of the README's supplier contracts), or end the two sentences where they stand.

## C03 — The summary block gives Layer 1 a wider generality than the README states

The summary block says "The defect calculus holds for every saturated realisation over a commutative ring". The README states 1.1 for every saturated realisation of a finite-mass system, but 1.2 and 1.3 only for a system of mass 1 (the opening of Layer 1, and the Generality bullet of the Conventions). 1.3 genuinely needs mass 1: its route uses r(W^ι) = o^ι from ArithmeticGaussianGeometries §2.1(d). A sentence that would be right: "The defect calculus holds for every saturated realisation over a commutative ring, of a mass-one system for its split-map, join and elimination laws."

## Questions for the author

- Does 1.2 need mass 1? Its route uses the cocycle identity, ArithmeticGaussianGeometriesPartII §3.1(b) and §3.2(a), and (R2). Neither §3.1(b) nor §3.2(a) seems to use the mass: §3.1(b) rests on ArithmeticGaussianGeometries §2.1(a) and LatticeSystemsWithRealScalingAndPlaces §13.3(c). If so, would you state 1.2 for every mass, as 1.1 is? I did not open LatticeSystemsWithRealScalingAndPlaces §13.3(c), so I cannot say that it is mass-free.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1(b) cocycle (headline) | t = diag(1, ℓ), s = (1 0), S = W² at mass 1; s = 0; mass 0 | 0 + 1 = 0 + 1 (rel(o², o ⊕ ℓo) = v_ℓ(ℓ) = 1); s = 0: ldef(t, S) on both sides; mass 0: 0 = 0 | holds; route rederived from (R4), axiom (iii), nested rank–nullity, kernel law | none |
| 1.2(a), (b) | F = (ℓ), t = 1; S = W ⊕ 0, S′ = (1, ℓ)·W; the transposition | ldef(ℓ, S) = rank S ≠ 0 = ldef(1, S); jdef = rel(o², o ⊕ ℓo) = 1; diag(ℓ, 1) and diag(1, ℓ) both 1 | holds; left inverse over A is needed | none |
| 1.3(a)–(c) | κ = ∅; ι = {1, 2}, u = (q), S = W ⊕ 0 | both sides 0; both sides v(q): rel(o², o ⊕ qo) = rel(o, qo) | holds; both identities in T rederived | none |
| 1.4 | jdef(W ⊕ 0, (1, ℓ)W); gdef(pr, (q, 1)W) | Σ_p log p·v_p(ℓ) = log ℓ; cocycle: log abs(q) + 0 = gdef(pr, ·) + 0 | holds | none |
| 2.1 (D1)–(D8) | zero family at (5, 1)W; (D7) at q = 7, g = [[7, −1], [0, 7]]; c·rank | (D8) would need 0 ≥ log(5/4); (D7) would need 0 ≥ log(7/6); (D2), (D6) at W force c = 0 | clauses match AAC26's eight fields; Checks true | none |
| 2.2 | ι empty; U of rank 1/2 | 2·deg = deg gives 0; deg(U) ∈ [−log 2, 0] | holds | none |
| 2.3 lines (headline) | n = 1; (3, 4); (q, 1); e₁; (0, 1) | n = 1: [−log 2, log 2] ∋ 0; (3, 4): [−4 log 2, 0], H = log 5 ∈ [log 4, log 4 + ½ log 2] | holds; route gives gdef(pr, uW) = log m − log d | none |
| 3.1 chains | one coordinate; W ⊕ U with v = (q) | y = a_k·u − log(1 + c_k); X = (1 − u)·log abs(q), y = a₁u + a₂ − log 2 | matches AAC26 Count.lean (E0), (E1), (a)–(c); Matrix2.lean (d) | none |
| 3.2 unfolding | the two-coordinate chain | v = [[1, 0], [q, 1]]: X = (1 − u)·log abs(q), y = a₁ + a₂ − a₁(1 − u) − log 2 | agrees; y-recursion rederived; AAC26 Index.lean same formulas | none |
| 3.3 entropy | v = (q); v = (1 1), u = 0 | h(u) + (1 − u)·log abs(q) on both sides; E = log 2 = right side | holds | none |
| 3.4 chain bound | one and two coordinates | a·u − log(1 + c) ≤ a·u + h(u); (1 − u)(log abs(q) − a₁ + a₂) ≤ log 2 + h(u) | holds; AAC26 logBound_24 identical | none |
| 3.5 cut and image | S₁ ⊕ S₂; g = (q) on W | gdef(pr, S) = 0; direct chain X′ = log abs(q), y′ = −log 2 | matches ToFunElim2.lean and Matrix2.lean statements | none |
| 4.1 induction | P = relabelled product; diagonal (1, 1)·W | P fails on the diagonal when W ≠ 0 | holds; AAC26 closedSub has the same five clauses, same matrix G | none |
| 4.2 domination | U by itself; g = (q) on W | least constant h(rank U); constant log abs(q) + log 2 | (d) constant B + r·rank S + cost(g) recomputed from AAC26 Bound.lean | none |
| 4.3 finiteness (headline) | nonzero column v; m = 0 | gdef(v, W) = log d < ∞ | matches Bound.lean bound and its finiteness theorem | none |
| 5.1 (headline) | ℤ, ℕ(1, 0) + ℕ(−1, −1); ℤ/2; drop (H1); drop (H2) | f = c·n, c ∈ [0, 1]; f = 0; no f; no f | holds; route rederived; same generality as AddSubmonoidMaximal.lean | none |
| 5.2 (headline) | trivial G; one basis element; swap on {b₁, b₂} | f(b) ∈ [x, −y] iff x + y ≤ 0; solutions [0, 1]², invariant (½, ½) | holds; trace argument checked; GramEqDet.lean same hypotheses | none |
| 6.1 inequalities | balanced pair; [W ⊕ 0] against [(1, 1)·W] | sum (0, 0); classes distinct | six kinds match AAC26's inductive family; dictionary rederived | none |
| 6.2 composites | (q, 1)ᵀ on W; (g, R) against (2g, 2R) | value −log abs(q) − 2 log 2; both values shift by log 2 and cancel | holds | none |
| 6.3 amplification | U with (q); line (q, 1)ᵀ; Step B induction | −log 2 ≤ 0; −2 log 2 ≤ 0; obtained minus claimed = L^k·H ≥ 0 | holds; Step A equals AAC26 inlBound; Step B needs no sign of val | none |
| 6.4 consistency | step + neg; cut + add on W ⊕ W; line combination | γ = −h, −2 log 2, −4 log 2 | holds; k-fold cancellation rederived | none |
| 7.1 existence (headline) | (Sp) at L_q, dropping each kind | rank and N(L_q) = 1 obstruct each drop; N(flat) + N(pr) ≤ N(S) | holds; source NonemptyArakelovDegree.lean, same degree off the family | none |
| 7.2 (headline) | GaussianModelsFromPlanarPricesPartII §11.2 against EntropyProfilesAndGaussianModelsPartII §3.1 | same data, same five clauses on nonnegative filtrations | chain ends at ArithmeticGaussianGeometriesPartII §6.2(c) | none |
| 7.3 convexity (headline) | zero family; L_5; scaling by c < 1 | 0 not a degree; deg(L_5) ≤ log(4/5); c·deg leaves the 2.3 interval | holds on any data: linear constraints, product topology | none |
| C03: 1.3 at mass < 1 | r(W^ι) at mass m | lr(r(W^ι)) = card ι·m < card ι = lr(o^ι), so r(W^ι) ≠ o^ι | mass 1 needed for 1.3 | description only |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1, 1.2, 1.3 | ArithmeticGaussianGeometriesPartII §1.1 | yes (PR head) | yes | 1.1(a): a system read over A is a finite-mass system |
| 1.1, 1.3 | ArithmeticGaussianGeometriesPartII Layer 3 | yes | yes | ldef_r(t, S) = rel_T(r(tS), t·r(S)) |
| 1.2 | ArithmeticGaussianGeometriesPartII §3.1 | yes | yes | (b): r(tS) = t·r(S) when st = 1 over A |
| 1.2, 1.4 | ArithmeticGaussianGeometriesPartII §3.2 | yes | yes | (a) left inverses, (c) direct sums, (d) invariance, (e) scalars |
| 1.4, 2.1, 3.1, 3.4 | ArithmeticGaussianGeometriesPartII §5.1 | yes | yes | (A5), (A13), (A14), gdef |
| 1.4, 2.1, 2.3, 6.2 | ArithmeticGaussianGeometriesPartII §5.3 | yes | yes | (a): gdef(q·t, S) = gdef(t, S) + rank(tS)·log abs(q) |
| 7.2 | ArithmeticGaussianGeometriesPartII §6.2 | yes | yes | (c): a geometry from a binary seed model, mixed alphabet |
| 2.1, 6.1 | ArithmeticGaussianGeometriesPartII Conventions | yes | yes | Gaussian geometries on every coordinate alphabet |
| 1.1, 1.2, 1.3 | ArithmeticGaussianGeometries §2.1 | board design only | yes | (a) r(0) = 0, kernel law; (d) mass-1 preimages; (e) mass ≤ 1 |
| 3.1 (Check) | ArithmeticGaussianGeometries §1.2 | board design only | yes | (c): rel(S′, trunc_φ S) = φ·(lr S′ − lr S) |
| 1.1 | LatticeSystemsWithRealScalingAndPlaces §3.1 | yes (PR head) | yes | closed systems are complete strict measured systems |
| 1.1, 1.3 | LatticeSystemsWithRealScalingAndPlaces §3.3 | yes | yes | (a) nested rank–nullity for D ⊆ Y |
| 1.3 | LatticeSystemsWithRealScalingAndPlaces §4.1 | yes | yes | (C1) closure of preimages and images |
| 1.1, 1.2, 1.3 (Checks) | LatticeSystemsWithRealScalingAndPlaces §7.2 | yes | yes | rel(o^ι, p·o^ι) = v(det p) |
| 1.1, 1.3 | ContinuousRankLatticesAndFiltrations §10.1 | yes (PR head) | yes | axioms (ii), (iii) |
| 1.3, 3.1, 3.2, 3.5, 6.2, 6.3, 7.1 (Check) | ContinuousRankLatticesAndFiltrations §10.2 | yes | yes | rank–nullity |
| 1.3, 2.1, 2.2, 2.3, 3.2, 3.5, 4.1, 4.2, 6.1, 6.3 | ContinuousRankLatticesAndFiltrations §9.2 | yes | yes | direct sums, products, column images |
| 4.1 | ContinuousRankLatticesAndFiltrations §9.1 | yes | yes | submodule systems |
| 2.1, 6.1 | ContinuousRankLatticesAndFiltrations §9.3 | yes | yes | morphisms commute with matrices |
| 2.1, 4.1, 4.2, 4.3, 6.1 | ContinuousRankLatticesAndFiltrations §9.4 | yes | yes | least family closed under ∩, +, images, preimages |
| 2.1, 6.1 | ContinuousRankLatticesAndFiltrations §12.1 | yes | yes | rank-preserving actions |
| 7.2 | ContinuousRankLatticesAndFiltrations §13.3 | yes | yes | independence of generated families |
| 7.1 | EntropyProfilesAndGaussianModels §2.2 | yes (PR head) | yes | (c): 𝒢 locally finite |
| 2.1, 6.1 | EntropyProfilesAndGaussianModels §4.4 | yes | yes | 𝒢 preserves finite support |
| 3.3, 3.4 | EntropyProfilesAndGaussianModels §8.2 | yes | yes | row allocations, E(v, w) |
| 2.2, 4.1, 4.2, 6.3 | EntropyProfilesAndGaussianModels §8.5 | yes | yes | finitely supported filtrations satisfy the closure conditions |
| 2.2, 4.1, 4.2, 6.3 | EntropyProfilesAndGaussianModels §10.3 | yes | yes | F(zero) = const_0 |
| 7.2 | EntropyProfilesAndGaussianModelsPartII §3.1 | yes (PR head) | yes | seed and binary models |
| 2.1, 6.1 | EntropyProfilesAndGaussianModelsPartII §5.1 | yes | yes | Gaussian geometries, (equivariance), (chain) |
| 2.1, 6.1 | EntropyProfilesAndGaussianModelsPartII §5.2 | yes | yes | action on the step family, mixed alphabet |
| 2.1 (Check), 2.2, 3.4 (Check), 4.1, 4.2, 6.1 (Check), 6.3, 7.1 (Check) | EntropyProfilesAndGaussianModelsPartII §5.3 | yes | yes | F(zero) = const_0 on the mixed alphabet |
| 7.2 | GaussianModelsFromPlanarPricesPartII §5.2 | yes (PR head) | yes | (move), (normal), (add), (prod) |
| 7.2 | GaussianModelsFromPlanarPricesPartII §11.2 | yes | yes | binary models |
| 7.2 | GaussianModelsFromPlanarPricesPartII §11.3 | yes | yes | a binary model exists |

- Downstream use: existence 7.1 (used by every consumer in Downstream consumers), 6 clauses: coordinate alphabet → EntropyProfilesAndGaussianModels §1.1, `Alphabet`; arithmetic Gaussian geometry → ArithmeticGaussianGeometriesPartII §5.1, `Alphabet.IsArithmeticGaussianGeometry`; step family → ContinuousRankLatticesAndFiltrations §9.4 and the Conventions, `generatedFamily`, `Alphabet.stepSet`; gdef → 1.4, `totalImageDefect`; (D1)–(D8) → 2.1, `Alphabet.IsArithmeticGaussianGeometry.IsArakelovDegree`; existence → 5.2, 6.4, 4.1, 4.3.
- Downstream use: unconditional existence 7.2, 3 clauses: mixed alphabet → EntropyProfilesAndGaussianModels §1.1, `Alphabet.mixed`; a geometry → GaussianModelsFromPlanarPricesPartII §11.3 and ArithmeticGaussianGeometriesPartII §6.2(c); a degree → 7.1. Both statements elaborate as stated in Suggested.lean.
- Locators checked against the source text: every sampled target (2.1, 3.1, 3.2, 3.4, 3.5, 4.1, 4.2, 5.1, 6.1–6.4, 7.1, 7.2) and 1.1, 2.2, 2.3, 4.3, 5.2, in 29 files of AAC26 at commit 91ea0fd; 7.3 has no source, as stated.
- Library declarations opened at the pins: 14 Mathlib declarations in their stated files (BinaryEntropy, NegMulLog, Jensen, Zorn, GrothendieckGroup, MonoidLocalization/Basic, PrincipalIdealDomain, Order/Ring/Pow, InfiniteSum/Order, Fintype/Option, Convex/Cone/Extension), and Tau Ceti `TauCeti.height2`, `TauCeti.arakelovMulHeight`, `TauCeti.arakelovLogHeight`, `TauCeti.gcd_mul_height2_intCast`, `TauCeti.labelEntropy`.
- Cross-roadmap citations resolved: 34 cited sections in 7 roadmaps (6 at their open heads, ArithmeticGaussianGeometries in its board design); ArakelovGeometryAndAbelianHeights §1.3 on main.
- The 62 restated supplier definitions of Suggested.lean are identical to those of the ArithmeticGaussianGeometriesPartII companion file at its head, under this roadmap's namespace.
- Duplication: no Mathlib or Tau Ceti declaration states a target; no other roadmap, open or on main, owns image defects, Arakelov degrees in this sense, chains or the separation theorems.
- Elaboration: `Suggested.lean` elaborates against the pins with eight `sorry` warnings only. It has no `set_option`, no sorry'd data, no `lemma`, and no section binder was lost: there is no `variable` block, and every binder is in the signature.
- Dependency check: `depcheck: 47 roadmaps, 160 edges, 0 problem(s)`; no change outside the folder; metadata `topic = "math.NT"`, `core = true`.
- Overlap check: read ArithmeticGaussianGeometriesPartII, EntropyProfilesAndGaussianModelsPartII, GaussianModelsFromPlanarPricesPartII, EntropyProfilesAndGaussianModels and LatticeSystemsWithRealScalingAndPlaces (no roadmap on main appears in the lists). Shared: the image defect and gdef, owned by ArithmeticGaussianGeometriesPartII (Layer 3, §5.1) and cited here; 1.1–1.3 are new laws stated here in sections of their own. The separation theorem 5.1 and the sandwich theorem of GaussianModelsFromPlanarPricesPartII §3.2 are distinct statements, and the README draws the boundary.

Source independence: 20 passages compared with 1 source (29 AAC26 files, Lean code without prose, Apache-2.0), none shared beyond formulas the mathematics forces (the prime sum, the largest entry, the row-support cost); no declaration name of Suggested.lean occurs in AAC26; largest share AAC26, 25 of 25 locator groups (46 file locators); contents compared with AAC26's folders MDD, LSD and SRI: independent, each layer draws on files of several folders in dependency order.

Research link: Layers 2, 6 and 7 are the Arakelov-degree framework of the Alpöge–Anonymous–Claude Lean development (2026, project 11: abc, Roth, subspace theorem, class groups), whose LSD/NonemptyArakelovDegree.lean proves existence and MDD/AddBound.lean the degree-defect bounds; the README names its planned consumers (prime-power filtrations, Frobenius prime sums). Rests on the README and the files read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics and importance for AAC26 (GitHub, commit 91ea0fd, 29 files read), which carries (D1)–(D8), elimination chains, domination, the cocycle identity, finiteness, both separation theorems and existence; 2.3 and 7.3 are short consequences of those clauses. Field: mathematics. No source author matches the pull request's author.

## Not verifiable

- ArithmeticGaussianGeometries §§1.2 and 2.1 exist only in that roadmap's accepted board design; no README of it is on main or at an open pull-request head, so the citations were checked against the design.
- LatticeSystemsWithRealScalingAndPlaces §13.3(c), used by ArithmeticGaussianGeometriesPartII §3.1(b), on which 1.2 rests, was not opened.

## Source issues

- none

## For the human reviewers

- ArithmeticGaussianGeometries, cited for §§1.2 and 2.1 (Layer 1, Checks of 3.1), is not on main and has no open pull request; it is a board package still under review, so this roadmap cannot merge before it.
