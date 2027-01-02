<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/50483#issuecomment-8309883214 -->
Review (claude) of ec3e744

Verdict: needs_changes

> [!WARNING]
> **Possibly out of scope.** Published mathematics fails for one headline. Field: mathematics. Central notions and the Refinement, Bounded tests and Intermediate points headlines are carried by the OpenAI collection's Lean library (openai/math, unrefereed; maintainers' decision 1 covers them). The Extension headline 4.8(c) is carried by neither development (README: "the collection has no file for this section") and cites no refereed source; Mathlib's `MeasureTheory.AddContent.supClosure` is its additive set analogue. No cited author matches the pull request's author.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 21 passages compared with 3 sources; shared wording in 5 passages of 7.18 (R02), none elsewhere; largest share OAI26lib, 16 of 26 locators; contents compared with OAI26lib (the ten files of its folder): independent, 18 sections in 7 layers against 10 files, two sections with no file, and the order of Layers 1, 3, 4, 5 forced by the needs of 3.6 (1.2, 2.4), 4.9 (3.7, 4.8) and 5.11 (4.9, 5.10).

**Research link:** the placement space, frequency measures, cells, projections and algebras are those of OpenAI, *The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers* (2026), §3.1 and §3.4.9, used again in OpenAI, *Artin holomorphy and positive interpolation* (2026), Definitions 3.10–3.11; rests on README 7.18 and both texts, which I read.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The comparison in 6.15 says the CN inequality bounds D_t "in the opposite direction", but it bounds D_t from below, as 6.15(b) does

   A reader who takes the sentence at its word expects an upper bound on D_t from ArithmeticTensorProductFormulaPartII and would conclude that D_t is pinched between 0 and something, which is not what that roadmap states.

   In the Comparison paragraph of 6.15 (line 425) the design writes that the CN inequality of ArithmeticTensorProductFormulaPartII §4.6 "bounds D_t in the opposite direction for the pair distance of a price". That section, read at the head of its open pull request, states: if m is at fraction t between a and b, then `d(m, z)² ≤ (1 − t)·d(a, z)² + t·d(b, z)² − t(1 − t)·d(a, b)²` for every z. The right side is D_t of 6.15(b) for the triple (a, b, z), so the inequality reads `D_t ≥ d(m, z)²`: a lower bound on D_t, in the same direction as `D_t ≥ 0`, and sharper. On the line with a = 0, b = 2, t = 1/4, m = 1/2, z = 1: D_t = 3/4 + 1/4 − 3/4 = 1/4 and d(m, z)² = 1/4, so CN holds with equality, as Stewart's identity of 6.15(b) predicts.

   Smallest change: replace "bounds D_t in the opposite direction for the pair distance of a price" by "sharpens D_t ≥ 0 to D_t ≥ d(m, z)² for a point m at fraction t, for the pair distance of a price". Tested on the instance above: 1/4 ≥ 1/4.

2. **F02** (P2) Four bullets of 7.18 reproduce the manuscripts' sentences nearly word for word

   The roadmap is published under the project's licence and states its sources' content in its own words; the filed text did so for these passages, and the design moved closer to the manuscripts' wording than the filed text was.

   What I compared, in 7.18 (lines 494–498):

   - *Projections*, last sentence (line 498) against OAI26RHE lines 9587–9588 (p. 186): 11 consecutive words shared, then 5 more after one inserted article (16 of 17 words in the source's order).
   - *Values* (line 497) against OAI26RHE lines 9543–9546: runs of 5, 6 and 8 consecutive words, in the source's clause order, with only the algebra's letter and two articles removed between them.
   - *Boxes* (line 496) against OAI26AHP line 581: 9 consecutive words.
   - *Placement* (line 494) against OAI26RHE lines 5708–5713: two runs of 8 consecutive words, and the sentence follows the definition clause by clause.

   The standard names (a Banach algebra, a power-multiplicative norm) are forced; the sentences around them are not, as the filed text's own wording of the same four items shows.

   Smallest change: rewrite the four sentences. For instance:

   - *Placement.* "OAI26RHE Definition 3.1 (p. 113) multiplies a Euclidean space of dimension at least 1 by a countable family of tripods, a point having all but finitely many of its tripod coordinates at the origin, with the ℓ² product distance; an apartment uses a pair of rays in finitely many tripods and the origin in the others, and any two points share one."
   - *Boxes.* "OAI26AHP Definition 3.10 (p. 11) requires the symbol of a packet to be a nonempty tuple of elements of the ring of integers whose coordinates in a basis lie in a box; 2.5 gives the box."
   - *Values.* "OAI26RHE §3.4.9.1 (p. 186) attaches to a finite place and a centre a complete ultrametric commutative ℂ_p-algebra with 1 whose norm is power-multiplicative and restricts to the absolute value of ℂ_p, with an algebra map from the ℂ_p-valued functions held at the centre that does not increase the sup norm."
   - *Projections*, last sentence. "After that definition the manuscript evaluates the words of 5.13 whose outermost operation is the projection to a cell not containing the origin."

3. **F03** (P2) The section planned for ContinuumRandomTrees restates the lines of a wedge of half-lines, which ArithmeticTensorProductFormulaPartX §3.1 states and which 1.1(b) already cites from there

   Two roadmaps would state the same clause about the same object, and the supplier would receive a sentence shaped by this roadmap that this roadmap does not even use.

   The contract entry for ContinuumRandomTrees §1.6 (line 602) ends: in a wedge of at least two copies of ([0, ∞), 0), for i ≠ j the map ℝ → wedge is an isometric embedding, and any two points lie in one such image. The plan's `gaps` entry `metric-wedge` repeats it ("the two-leg lines are isometric embeddings and any two points lie on one"). ArithmeticTensorProductFormulaPartX §3.1(i), at the head of its open pull request, proves exactly this for the star on a set ρ, which is the wedge of rays indexed by ρ: for δ ≠ δ′, line_(δ,δ′) is an isometric embedding of ℝ with value the origin at 0, and if ρ has at least two elements any two points lie on one such line. The design's own 1.1(b) and its Route take the clause from that section ("(a) and (b) are ArithmeticTensorProductFormulaPartX §3.1 (clause (i) and its API)"), and the contract under "From TauCetiRoadmap.ArithmeticTensorProductFormulaPartX" lists it. The filed clause is therefore carried, as a citation.

   Smallest change: delete that last sentence from the statement of the planned section in the contract entry, and the matching clause from the `detail` of the plan's `metric-wedge` entry. The planned section keeps the metric wedge of pointed metric spaces, the isometric summands and "a wedge of real trees is a real tree", which nothing else states in that generality and which is what 1.1(a) uses.

4. **F04** (P2) 6.15(b) restricts to 0 ≤ t ≤ 1 a clause the filed text states for every t

   The filed text (§15(b), board issue 50379) says that in a real inner product space D_t = ‖(1 − t)·x + t·y − z‖² for every t, "so a t-intermediate z equals (1 − t)·x + t·y". The design (line 413) writes "so for 0 ≤ t ≤ 1 a t-intermediate point z equals (1 − t)·x + t·y". The unrestricted clause is true: for every real t a t-intermediate point has D_t = (1 − t)·t²c² + t·(1 − t)²c² − t(1 − t)c² = 0 with c = d(x, y), as the design's own first sentence of (b) says, and then the identity gives z = (1 − t)·x + t·y. (For t outside [0, 1] it forces x = y = z: with t = 2, d(y, z) = −d(x, y) gives x = y, and z = −x + 2x = x.) The restriction loses nothing of substance, but it is a narrowing of a filed clause.

   Smallest change: delete "for 0 ≤ t ≤ 1" from that sentence. The second Check of 6.15 (t = 2, z = 2, which has D_2 = 0 without being 2-intermediate) stays true: it concerns the converse.

**Summary.** Possibly out of scope: the Extension headline (4.8(c)) is carried by neither formal development and cites no refereed source. The design needs changes: four findings, all P2 and each repaired by changing a sentence or two, and no stated result was found false when the eighteen sections were recomputed. A comparison sentence in 6.15 states the direction of an inequality wrongly, four bullets of 7.18 reproduce the manuscripts' wording, the planned ContinuumRandomTrees section restates a clause that ArithmeticTensorProductFormulaPartX §3.1 already states, and one filed clause of §15(b) is narrowed. There are four small corrections and two format notes.

## C01 — 2.3(d) names LowRankRandomizedAndTensorApproximation §3.1, and its needs line does not

The statement of 2.3(d) defines w through "the Gaussian width of LowRankRandomizedAndTensorApproximation §3.1", and the filed needs line of §3 lists that section for (d). The needs line of 2.3 (line 99) and the Dependencies paragraph of Layer 2 (line 159) list only ArithmeticTensorProductFormula §1.1. Add `LowRankRandomizedAndTensorApproximation §3.1` to both, or drop the name from the statement and leave it to the contract entry, which already says "through ArithmeticTensorProductFormula §1.1".

## C02 — The expected id StandardDistributions §11.7 skips §11.6, which is free on main

Layer 11 of StandardDistributions on main ends at §11.5. The Conventions (line 27), 2.3(g) and the contract cite the planned section as §11.7, because an open revision adds a §11.6. A planned section takes the next free id of the supplier on main, and when two changes add the same id the second to merge renumbers. Either cite the planned section by layer and description throughout, as the needs line of 2.3 already does, or say once that the id is an expectation that follows main.

## C03 — The needs lines of 6.15, 6.16 and 6.17 name PlacedFormatsAndFrequencyMeasures without section ids

Each of the three lines ends "and the sections of PlacedFormatsAndFrequencyMeasures that the Dependencies of this layer list for this section" (lines 421, 446, 471). A needs line is read item by item, and this one sends its reader to another paragraph. The ids are known and correct (checked below): 6.15 uses §2.6; 6.16 uses §§3.7, 3.8, 3.9 and 4.12; 6.17 uses §§1.2, 1.3, 2.5, 2.6, 3.8, 3.9, 3.10 and 3.11. Write them on the needs lines as `PlacedFormatsAndFrequencyMeasures §§…` once the first part can be cited there.

## C04 — The planned ContinuumRandomTrees section has two neighbours the design does not mention

First, a Check of ContinuumRandomTrees §1.1 on main already says that every nonempty closed interval of ℝ is a real tree; the planned section's sentence "Every nonempty closed interval of ℝ, bounded or not, is a real tree" adds only the unbounded case, and could say so ("half-lines and ℝ are real trees; bounded closed intervals are in §1.1"). Second, the open pull request that adds ArithmeticTensorProductFormulaPartX also revises CATZeroSpaces with a §6.4 that proves that a wedge of rays is a complete real tree. The planned wedge of real trees contains that statement. The design's author knew of it and rightly did not cite a revision; a sentence in Scope and ownership saying how the two relate would spare the next reader the search.

## N01 — Process words in the Conventions

"It is a board design with no pull request yet" (line 22) describes a state of the project, not the mathematics; it will be out of date when the first part is merged.

## N02 — One letter for two things in a Check of 5.13

In "the atoms x, y with values p and p have p(x) = p(y) = log p" (line 369), p is the prime and also the function p : α → ℝ of 5.13(b). Another letter for one of them would help.

## Questions for the author

- 4.8 has no source locator (the filed text gives "general argument above"). Is there a refereed text you would cite for the extension of a multiplicative, additive map from a generating meet-semilattice of a Boolean algebra? I did not open one, so I ask and require nothing.
- OAI26RHE Definition 3.57: the text extraction prints the factor of ν_t as "2t" with the fraction bar lost. The design, the filed text and ArithmeticTensorProductFormulaPartII §1.1 all read 2/t, and the library's `nu` has `2/t`. I could not confirm the printed form from the extraction alone.

## Verified sound

**Principles.** No route-specific shortcut, no re-planned roadmap, no algorithm, no Lean file at this stage (so no `sorry`'d data and no `set_option`), no machine path, no pull-request number in the README. The layers are the filed text's own. General forms are stated where the collection fixes ℝ⁴ × T⁷ (2.5(e), 3.6(f), 3.7(e), 4.9(h)).

**Dependency check** (output):

    candidate: PlacedFormatsAndFrequencyMeasuresPartII is not in the merge order yet; checked as if placed after ArithmeticTensorProductFormulaPartX (the intake inserts it when its design is accepted)
    depcheck: 158 roadmaps, 1116 edges, 0 problem(s)

**Section check** (output):

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ArithmeticTensorProductFormulaPartX; ArithmeticTensorProductFormula; ArithmeticTensorProductFormulaPartII; PressureLawsAndTaggedPackets
    sections: 0 finding(s) (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

No UPWARD or CYCLE line. None of the roadmaps that may never be cited is cited.

**Adversarial pass.** Values computed by me.

| Statement | Instances tried | Values on each side | Result | Change |
|---|---|---|---|---|
| 1.1(b) reversal, six lines | L = (0, 1), x = 1 | L̄(1) = ray_1(1) = L(−1); 3·2 = 6 lines | true | none |
| 1.1(b) δ_t(L(x)) = L(tx) | t = −1, L = (0, 1), x = 1 | left: ray_0(−1) = 0; right: L(−1) = (1, 1) | fails for t < 0; stated for t ≥ 0 | none |
| 1.1(d)(1) | three tips in X(ℝ, {∗}) | pairwise distance 2; no three reals pairwise at distance 2 | pairs only, as stated | none |
| 1.1(d)(2) | B = ℝ, page (0, 1), points (0, 2), (0, −1) | image distance 2 + 1 = 3 = \|2 − (−1)\| | true | none |
| 1.2(c) | ι_E; ℓ_e with A = (s, a) | ι_E ι_E†(q₀, v) = (q₀, 0) ≠ (q₀, v) for v ≠ 0; s⟨e, q⟩ + a on both sides | left inverse only; identity holds | none |
| 2.3(g) π_V = SL(0, id) | V = ℝ, u = 1; general u | ∫₀^∞ r e^(−r²/2) e^(−r²u²/2) dr = 1/(1 + u²), 1/2 at u = 1; exponential radius: 1.648721·2.506628·0.158655 ≈ 0.6557 | Rayleigh gives Laplace | none |
| 2.3(b) against ArithmeticTensorProductFormulaPartII §1.1 | V = ℝ, a = t = 1; t = 0, −1 | (2/t)·Σ_(n≥1) e^(−na/t)/2 = q/(t(1 − q)) = 0.367879/0.632121 ≈ 0.5820; ρ_t = max(2/t, 0)·Σ law(tR/n) there, 0 for t ≤ 0; library `nu` has `ofReal (2/t)` | agree | none |
| 2.3(c) | tails; unit half-line | √(2π)·Leb{r : 1/r > x} = √(2π)/x = ρ_∞((x, ∞)); Λ({z > 1}) = √(2π)·E G⁺ = √(2π)/√(2π) = 1 | agree | none |
| 2.3(c) unused Deduction | general u; u = 0 | τ = ‖g‖/r gives ‖g‖τ⁻²dτ; √(2π)·(π/2)·‖u‖·√(2/π) = π‖u‖; 0 at u = 0 | true | none |
| 2.3(f) | hypotheses of `MeasureTheory.eq_measure_univ_smul_map_smul_const` | needs `IsMulRightInvariant`, a probability, `MeasurableSMul₂`, `IsPretransitive`, ν s-finite; `TauCeti.haarProb` has instances for the first two | covers the statement | none |
| Planned SL(m, S) | q = ⟨u, Su⟩; θ with ⟨θ, Sθ⟩ = 0 | ∫₀^∞ e^(−vq/2) e^(−v/2)/2 dv = 1/(1 + q); covariance E v·S = 2S; projection 1/(1 + t²⟨θ, Sθ⟩), Laplace of scale ⟨θ, Sθ⟩^(1/2), Dirac at ⟨θ, m⟩ when 0 | true | none |
| 2.4 | I = (1, 2); x = 1/4, −1/4, −1/2, 1 | 1/2 and log 2 ≈ 0.6931; (3/4, 9/4); (5/4, 7/4); formula gives (3/2, 3/2) and (0, 3), so I[x] = I | true | none |
| 2.5(b), (c) | ℤ[i], n = 2; n = 0 | {0, 1, i, 1 + i}, 4 = 2²; Box_0 = ∅, 0² = 0 | true | none |
| 2.5(e) count | ι = ∅, n = 0 | Box_0 = M = {0}, one element; 0⁰ = 1 | true | none |
| 2.5(d) | trace on ℤ[i]; n = 0 | C = max(0, 2, 0) = 2; 2a ≤ 2(n − 1) ≤ 2n; empty box at n = 0 | true | none |
| 3.6(c) | {h_e < 0} | 0 ∉ it, −s·ι_E(e) ∈ it for s > 0 | not a cell | none |
| 3.6(d) | t = −1; t = 0; (st)∗ with s = 0 | (−1)∗cut(x, b) = cut(−x, b); 0∗cut(x, 1) = E, 0∗cut(x, −1) = ∅; (0·t)⁻¹ = 0 = 0⁻¹t⁻¹ | true | none |
| 3.6 comparison with PressureLawsAndTaggedPackets §1.1 | {⟨e, ·⟩ > 1, ⟨f, ·⟩ < 0} | cut by (−e, −1) then by (f, 0), legal there since 0 ∉ U; here the facet in {⟨f, ·⟩ = 0} would lie in a hyperplane with b_k ≠ 0 | strict in dimension ≥ 2 | none |
| 3.7(b) | partition of S ∋ 0 | 0 ∈ cl U_i gives b_k ≥ 0, so b_k > 0, so 0 ∈ U_i | true | none |
| 3.7(c) at t = 0 | partition of E; of S ∌ 0 | one member ↦ E, the others ↦ ∅; all ↦ ∅, a partition of ∅ | true | none |
| 3.7(d) | f_k = 0 with c_k = 0, 1; n = 0 | level set W (not null), ∅; one region W | as stated | none |
| 4.8 equivalence | constant e ≡ 1, R ≠ 0 | e(aᶜ) = 1 ≠ 0 = 1 − e(a) | excluded | none |
| 4.8(c) | two decompositions; noncommutative R; ⊤ = ⊥ | Σ_i e₀(U_i) = Σ_(i,j) e₀(U_i ⊓ V_j) = Σ_j e₀(V_j); products need no commutativity; e₀(⊤) = 1 and e₀(⊥) = 0 force R = 0 | true | none |
| 4.8 Check | P = rows (1, 1), (0, 0) | P² = P; P(1 − P) = 0 | true | none |
| 4.9(c) | s = ∅ in (P4) | empty product 1, empty sum 0: π_U(1) ≠ 0 forces 0 ∈ U | true | none |
| 4.9(d) | p = π^P_(cut(d,b)), q = π^Q_(cut(e,b)) | (P5) at (Q, P, e, d): pq = q; at (Q, P, −e, −d) with 1 − p, 1 − q: pq = p | p = q | none |
| 4.9 point model | (P5), b = 0 and b < 0 | 0 ∈ cut(x, b) iff b ≥ 0, whatever x | a system | none |
| 4.9(g) | (P4), (P5) after f_j | w_j∗cut(e, b) = cut(e, w_j b); q_i ↦ w_j⁻¹q_i | true | none |
| 5.10(a) | N(x) = 0; N(x) < 0 | level 0 since 0 ≤ 1; converse fails for N(x) < 0, which the hypothesis N(x) ≥ 0 excludes | true | none |
| 5.10(c) roots | K[ε]/(ε²) | ε² = 0 in every level, ‖ε‖ = 1 > e^(−1) | power-multiplicativity needed | none |
| 5.11(c) | `contraction_of_isPowMul` | hypotheses: bounded ring homomorphism, `IsPowMul` on the target; K^L has the sup norm | applies | none |
| 5.12 | identity transport; diagonal at h = −1 | loss: b − h ≤ b for h ≥ 0; (1, 1) ∈ R_(−1), 1 ∉ 𝔽_1 | as stated | none |
| 5.13(b), (c) | ℚ_p, p odd, atoms of value p; an atom f with f ∘ s = 0 | x + y: λ = log p, ‖2p‖ = 1/p; x·y: λ = 2 log p, ‖p²‖ = p⁻²; p(f) = 0 and e(0) = 0 ∈ 𝔽_0 | true | none |
| 5.14(d) | point model, q ≠ 0 | cut(−q, −‖q‖²/2) contains q (‖q‖² > ‖q‖²/2), not 0: n_q = 0 | true | none |
| 6.15(b) | a = d(x, z), b = d(y, z), c = d(x, y); line x = 0, y = 2, t = 1/4 | difference of the two sides 2t(1 − t)c(a + b − c) ≥ 0; z = 1/2: D = 3/16 + 9/16 − 12/16 = 0; z = 1: D = 1/4 = (1/2 − 1)² | true | R04 |
| 6.15(b) Check | t = 2, x = 0, y = 1, z = 2 | D_2 = −4 + 2 + 2 = 0, d(y, z) = 1 ≠ −1 | true | none |
| 6.15(c) | ℓ^∞: (0,0), (2,0), (1,1); ℓ¹: (0,0), (1,1), (1,0) | midpoints with a coordinate that is not one | 1 < p < ∞ needed | none |
| 6.15 comparison | a = 0, b = 2, t = 1/4, m = 1/2, z = 1 | CN: d(m, z)² = 1/4 ≤ D_t = 1/4 | a lower bound | R01 |
| 6.16(d) | att(d, s′) ∘ att(c, s) | sh_d s′^* sh_c s^* = sh_(c+d) (s ∘ s′)^* by PlacedFormatsAndFrequencyMeasures §3.8(b) | true | none |
| 7.18 Deduction | k = 2, s = 1 in `TauCeti.Probability.integral_id_chiMeasure` | √2·Γ(3/2)/Γ(1) = √(π/2); 2·√(π/2) = √(2π) | true | none |

**Library declarations opened at the pins.** Every Mathlib and Tau Ceti name of the README resolves. Opened for their hypotheses: Mathlib `contraction_of_isPowMul` (Analysis/Normed/Unbundled/IsPowMulFaithful), `Isometry.piMap`, `Isometry.prodMap` (Topology/MetricSpace/Isometry), `Isometry.withLpProdMap` (Analysis/Normed/Lp/ProdLp), `MeasureTheory.AddContent.supClosure` (MeasureTheory/Measure/AddContent), `NumberField.RingOfIntegers.rank` (NumberTheory/NumberField/Basic), `ZMod.val_intCast`, `Preorder.lift`, the Boolean algebra of Algebra/Order/Ring/Idempotent; Tau Ceti `MeasureTheory.eq_measure_univ_smul_map_smul_const` (MeasureTheory/Group/Action), `TauCeti.haarProb` with its probability, Haar and right-invariance instances (RepresentationTheory/Compact/Haar), `TauCeti.Probability.stdGaussian_map_norm`, `integral_id_chiMeasure`, `charFun_laplaceMeasure`, `stdGaussian_map_sphereDirection_prod_norm`, `Matrix.lipschitzWith_linfty_opNNNorm_mulVec_add`, `TauCeti.ProjValMeasure`, `TauCeti.Probability.chiSquaredMeasure`.

**Sources: the sample.** All fifteen sampled targets. Every declaration name on the sixteen OAI26lib lines exists in the file named (ten files, read in the sources cache). Read in full: `Prism` (its five fields are (P1)–(P5), OAI26lib Prism lines 24–37), `mapOrZero`, `packet`, `nu`, `Lam` (FrequencyDefs lines 28–98; the body of `mapOrZero` is Mathlib's `Measure.map`), and the docstrings of Cell, HBand, BandAlg, Listener and Reel. Manuscript locators: OAI26RHE Definitions 3.1 (p. 113), 3.4 (p. 114), 3.57 (p. 178), §3.4.9.1 and Definition 3.63 (p. 186); OAI26AHP the paragraph before Definition 3.6 (p. 10), Definitions 3.10 (p. 11) and 3.11 (pp. 11–12), reference [26] (p. 34): all present at the printed pages, and each supports what 7.18 and 3.6 report of it. The author flagged no locator as unverified.

**Cross-roadmap citations resolved.** ArithmeticTensorProductFormulaPartX §3.1 (star, rays, scaling for every real t, lines, clause (i), the two API identities); ArithmeticTensorProductFormulaPartII §§1.1, 1.4(g), 1.5(e), 4.6; ArithmeticTensorProductFormula §1.1; PressureLawsAndTaggedPackets Conventions and §§1.1–1.4; PressureLawsAndTaggedPacketsPartIV §2.2: each at the head of its open pull request. On main: ContinuumRandomTrees §1.1 and Layer 1 (ends at §1.5); StandardDistributions §§3.1, 11.1 and Layer 11 (ends at §11.5); LowRankRandomizedAndTensorApproximation §3.1; LengthSpacesAndPointedLimitsDictionary §1.7 (both forms of countable incompleteness). PlacedFormatsAndFrequencyMeasures §§1.2(f), 1.3(b), 2.5, 2.6(a)–(d), 3.8(b), (c), 3.9(a)–(e), 3.10, 3.11(a)–(d), 4.12(b), (d): each exists with the content cited, in the design on its board branch.

**Planned additions.** `metric-wedge`: supplier on main, Layer 1 exists, general hypotheses (any family of pointed metric spaces), not stated elsewhere except the clause of R03; listed under its supplier. `symmetric-multivariate-laplace`: supplier on main, Layer 11 exists, stated with the data of §11.1, searched by object in the roadmaps and the pinned libraries and found nowhere (the Gaussian scale mixtures an open revision adds as §11.6 do not state it); listed under its supplier; id remark C02.

**Duplication audit.** Searched by object: idempotent-valued measures, cell projection systems, band algebras, chamber decompositions, metric wedges, multivariate Laplace laws. PressureLawsAndTaggedPackets §§1.1–1.3 own a different family of cells (the comparison of 3.6 is strict), signal models and symbols; the design compares and does not restate. Λ is owned by PressureLawsAndTaggedPackets §1.2 and ν_t by ArithmeticTensorProductFormulaPartII §1.1, and both are cited. Uniqueness of invariant measures is cited from Tau Ceti.

Overlap check: read ArithmeticTensorProductFormulaPartX, ArithmeticTensorProductFormulaPartII, ArithmeticTensorProductFormula, PressureLawsAndTaggedPacketsPartII, PressureLawsAndTaggedPacketsPartIV, CATZeroSpacesPartII, FubiniStudyMeasure; shared: the tripod and its lines (owner ArithmeticTensorProductFormulaPartX §3.1, cited; the planned section restates one clause, R03), ν_t and Λ (owner ArithmeticTensorProductFormulaPartII §1.1, cited), the width (owner ArithmeticTensorProductFormula §1.1, cited); nothing else shared.

**Downstream use.**

- Downstream use: a cell projection system on a commutative ring (4.9(a); from the filed "Why it matters" and the consumers), 7 clauses: commutative ring → Mathlib; page → 1.1(c), 1.2(a); cell → 3.6(a); additive maps → Mathlib; partition in (P3) → 3.7(a); sums in E and products in (P4) → Mathlib; placement map and cuts in (P5) → 1.1(c), 3.6(b).
- Downstream use: bounded tests (5.13(c); headline), 6 clauses: nontrivially normed field → Mathlib; band algebra → 5.11(a) over 4.9; test word → 5.13(a) over Mathlib first-order terms; K-algebra homomorphism K^L → A → Mathlib; value of a word → 5.13(a); level 𝔽_b → 5.10(a).
- Downstream use: the laws handed to PlacedFormatsAndFrequencyMeasuresPartIII (plan `consumers`), 4 clauses: π_V → 2.3(a) over Mathlib `ProbabilityTheory.stdGaussian` and Tau Ceti `TauCeti.Probability.chiMeasure`; ν_t and Λ → ArithmeticTensorProductFormulaPartII §1.1; pairs → 1.2(b); adjoints → 1.2(c) over Mathlib.

**Filed text.** Compared section by section with the filed text of board issue 50379.

| Filed section | In the design | Result |
|---|---|---|
| §1 | 1.1 | (a), (b) cited: ArithmeticTensorProductFormulaPartX §3.1 (same tripod, δ_t and lines); (c)–(e) same; general result planned as a ContinuumRandomTrees section (R03 on one clause) |
| §2 | 1.2 | same |
| §3 | 2.3 | (a) same; (b), (c) cited: ArithmeticTensorProductFormulaPartII §1.1, with the filed formulas kept as Deductions and recorded as the library's definitions; (d) cited: ArithmeticTensorProductFormula §1.1 (C01); (e) reworded, the filed parenthesis on a Dirac mass left out (the value is 0); (f) cited: Tau Ceti; Deductions as (g) |
| §§4, 5 | 2.4, 2.5 | same; general form 2.5(e) added |
| §§6, 7 | 3.6, 3.7 | same; general forms added |
| §§8, 9 | 4.8, 4.9 | same; 4.9(h) added |
| §§10–14 | 5.10–5.14 | same |
| §15 | 6.15 | same except (b): R04 |
| §§16, 17 | 6.16, 6.17 | same |
| §18 | 7.18 | reworded, with printed pages (R02 on wording) |

Statuses are carried as filed. The end goal of the filed "Why it matters" opens the Summary.

Filed text: 18 sections compared; departures: R04.

**Copyright and scope lines.**

Source independence: 21 passages compared with 3 sources; shared wording in 5 passages of 7.18 (R02), none elsewhere; largest share OAI26lib, 16 of 26 locators; contents compared with OAI26lib (the ten files of its folder): independent, 18 sections in 7 layers against 10 files, two sections with no file, and the order of Layers 1, 3, 4, 5 forced by the needs of 3.6 (1.2, 2.4), 4.9 (3.7, 4.8) and 5.11 (4.9, 5.10).

Research link: the placement space, frequency measures, cells, projections and algebras are those of OpenAI, *The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers* (2026), §3.1 and §3.4.9, used again in OpenAI, *Artin holomorphy and positive interpolation* (2026), Definitions 3.10–3.11; rests on README 7.18 and both texts, which I read.

Scope: POSSIBLY OUT OF SCOPE — published mathematics fails for one headline. Field: mathematics. Central notions and the Refinement, Bounded tests and Intermediate points headlines are carried by the OpenAI collection's Lean library (openai/math, unrefereed; maintainers' decision 1 covers them). The Extension headline 4.8(c) is carried by neither development (README: "the collection has no file for this section") and cites no refereed source; Mathlib's `MeasureTheory.AddContent.supClosure` is its additive set analogue. No cited author matches the pull request's author.

## Not verifiable

- Elaboration: not available (this lane does not elaborate); a design has no Lean file, so nothing was elaborated and no one-tactic probe was run.
- PlacedFormatsAndFrequencyMeasures was read as a design on its board branch; it is neither on main nor an open pull request, so its ids may still change.
- The consumers PlacedFormatsAndFrequencyMeasuresPartIII and SpectralGatesAndWittVectorTests are not roadmaps I could read; what they use was taken from the plan's `consumers`.
- The printed factor of ν_t in OAI26RHE Definition 3.57 (see the questions).
- Ownership against open pull requests was checked with the search over their heads, not by reading every one.

## Source issues

- none

## Beyond the filed text

General forms 2.5(e), 3.6(f), 3.7(e), 4.9(h); the Comparisons of 2.4, 3.6, 5.10, 5.11, 5.13, 5.14, 6.15, 6.16; the Checks; the citations of ArithmeticTensorProductFormulaPartX, PartII and ArithmeticTensorProductFormula and of LengthSpacesAndPointedLimitsDictionary §1.7; the sentence on closed intervals in the planned ContinuumRandomTrees section.

## For the human reviewers

- Scope: the Extension headline 4.8(c) and the two planned supplier sections (metric wedge, symmetric multivariate Laplace law) are general statements with no source cited; the README says the collection has no file for 4.8.
- Scope: all three cited sources are machine-written and unrefereed (README Conventions, `sources.toml` venues); decision 1 of the maintainers covers what the collection carries.
- Licence: the sources are from openai/math, whose LICENSE is Apache 2.0 with an unfilled copyright line (as the filed text records); 7.18 currently has near-verbatim sentences from the two manuscripts (R02).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "ec3e7447c74d55cc55c708b54d6bfd017a72e289", "job": "REV-DESIGN-PlacedFormatsAndFrequencyMeasuresPartII", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x29"} -->
