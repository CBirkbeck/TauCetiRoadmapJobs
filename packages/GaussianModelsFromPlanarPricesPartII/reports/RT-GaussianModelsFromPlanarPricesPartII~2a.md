<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/38356#issuecomment-7845816420 -->
Red team round 2 pass a (claude) of 186f855

Verdict: accepted

**Source independence:** 25 passages compared with 1 source (20 statements at their locators and 5 docstrings of the Lean file, against Lean code that carries no prose), none shared; largest share AAC26, 31 of 31 locators; contents compared with the folder tree of AAC26: independent (11 layers against 8 folders, no one-to-one run: Layer 1 draws on TF and GM, Layer 6 on GM, TF, PT and CH, Layer 11 on UL, PV, GM and GGE).

**Research link:** the headline targets are the realisation, product-formula and binary-model steps of the Alpöge–Anonymous–Claude Lean development (Alpöge; readable edition Sutherland, 2026), and supply the hypothesis of the chain from binary models to Gaussian geometries in EntropyProfilesAndGaussianModelsPartII and ArithmeticGaussianGeometriesPartII; rests on the README's consumers section and the AAC26 files read. No refereed article states them.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics test: AAC26 (GitHub AndrewVSutherland/alpoge-anon-claude, commit 91ea0fd, unrefereed) carries all five headlines, each opened in its file. Field: pure mathematics. Personal: the source's authors, Alpöge and Sutherland, are not the pull request's author. Fit: built on Mathlib's Gaussian laws and Hahn–Banach through five roadmaps.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding. All seven remarks of round 1 are repaired at this head, and no repair introduced an error. The full pass was run again: 31 sections and 60 declarations read, every supplier citation resolved at the suppliers' current heads, 25 files of the source opened. Four small corrections and one format note, none blocking: three needs lines omit a section whose definition the statement uses; one hypothesis of 9.3 follows from the other; one consumer is called planned although it is an open roadmap; the routes of 10.2 and 10.3 read as circular although they are not.

## Round 1: the earlier remarks at this head

| remark of round 1 | status | witness at this head |
| --- | --- | --- |
| pass b, F01 (P2): the route of 4.1 took the triangular inequality of (block) from the sum bound | repaired | Step 1 of 4.1 now reads "(block) in three parts": e(t) + e(t′) ≤ e(diag(t, t′)) "exactly, by the block bound (base 8.5(c)) at G = s on the two index legs"; e(diag(t, t′)) ≤ e(t) + e(t′) "up to the factor 2^(4ρ/s), by the sum bound (base 8.5(a)) at G = s + 4ρ"; e(diag(t, t′)) ≤ e([[t, w], [0, t′]]) "exactly, by the local degeneration of degree 1 at the two index legs (base 8.1)". Recomputed below; it is the split of AAC26 PT/ScalarColumnImage2.lean lines 103–124 and 162–178. |
| pass a, C01: existence of Euclidean Gaussian functionals stated without its ring | repaired | 1.2: "Over every field K that carries a flat, ℚ among them (base 3.5, 6.5), Euclidean Gaussian functionals over K on every Euclidean space ℝ^q with q ≥ 1 exist"; ℝ^0 by pull-back; "Over the zero ring there is none". |
| pass a, C02: the locator of 1.1 named the wrong file for the definition of the step | repaired | 1.1: "AAC26, TF/TagPreorder.lean (the step of a ray, as a greatest lower bound); GM/Step.lean (its two bounds and its relative size at ξ = 0)". The definition is at AAC26 TF/TagPreorder.lean lines 167–168, the bounds at GM/Step.lean lines 41–47. |
| pass a, C03: 4.3 used d_I, common chains and the Gram chain without naming their sections | repaired | Needs line of 4.3: "EntropyProfilesAndGaussianModels §§4.1, 4.3, 5.3 and 5.6"; the Conventions name "the profile distance d_I(x, x′)"; step 1 says "the comparison of steps 2 and 3 of 4.4" and lists its inputs. The Layer 4 Dependencies paragraph agrees. |
| pass a, C04: val(1; y) = 0 attributed to (const) | repaired | Route of 9.2(a): "Z = 1, of value 0 (base 2.1, API)". |
| pass a, N01: two definitions listed under the wrong supplier | repaired | Conventions and the module docstring list `IsSquareIntegrableFiltration` and `supConv` with ContinuousRankLatticesAndFiltrations. |
| pass b, C01: step 1 of 3.2 divided by Σ_ℓ w_ℓ | repaired | 3.2: "Let X be the set of (x, r) ∈ M × ℝ with (x, (Σ_ℓ w_ℓ)·r) ∈ B and q_ℓ(x) ≤ r for every ℓ"; "For L empty, X is the set of (x, r) with (x, 0) ∈ B, and the conclusion of the theorem is (H1)". This is the set of AAC26 UL/AddSubmonoid.lean lines 70–75. |

The question of pass b (which log-convexity gives the inclusion of step 5 of 1.3) is still open in the text; that step is marked as outlined and as the source's, and the statement 1.3(b) agrees with the source's theorem (AAC26 TF/GaussianRealReal.lean lines 36–38), so it is not a remark here.

No finding (S).

## C01 — Three needs lines omit a section whose definition the statement uses

The needs lines are what orders the build, so a reader who orders the sections by them places Layer 5 before the definition it is stated with, and 6.3 before the object it constructs.

- 5.1 and 5.2 are stated for a tag functional "with the exponential shift law and (D) (4.4)", and the route of 5.1 opens with "(chain) with x₀ = x₁ = x is a Gaussian chart"; (move), (chain) and (add) are defined in 4.4. Neither needs line (lines 362 and 386), nor the Dependencies paragraph of Layer 5, lists 4.4.
- 6.3 proves that r "has a product enlargement over (I, I′)", which 6.2 defines from the step-label enlargements of 6.1. Its needs line (line 458) lists 4.1, 4.3, 4.4 and the base only.
- The route of 9.1(b) uses val(T^⊗n; y) = n·val(T; y) "(base 2.3(a))"; the needs line of 9.1 (line 637) lists GaussianModelsFromPlanarPrices §§1.1 and 2.1.

Add 4.4 to the needs lines of 5.1 and 5.2 (only its definition of (D) is used, so Layer 5 still involves no flat, as the Conventions say), 6.2 to that of 6.3, and GaussianModelsFromPlanarPrices §2.3 to that of 9.1, and the same in the three Dependencies paragraphs. No cycle arises: 4.4 needs 1.4, 4.2 and 4.3, and 6.2 needs 6.1.

## C02 — In 9.3 the hypothesis δ(y) ≤ G follows from the hypothesis on equality products

9.3 assumes "δ(y) ≤ G and val(Z; y) ≤ reg_ℓ(Z) for every equality product Z on V", and its first Check ("Where δ(y) ≤ G enters … so G must be at least 1") presents the first as a separate requirement. It is a consequence of the second. Take Z = Δ_V(2): val(Z; y) = δ(y)·log 2 by the definition of the shared bit (base 2.1); and Z is the sum of the two tensors with a single entry 1, each a restriction of the tensor 1 and so of value 0, which with exponents 0 gives soft_ℓ(Z) ≤ G·log 2, hence reg_ℓ(Z) ≤ G·log 2. So δ(y)·log 2 ≤ G·log 2. The third Check of 9.1 is the contrapositive (G = 1/2 < 1 = δ(y), and the hypothesis fails). The source carries both hypotheses as section variables (AAC26 PV/VleftIdentityLeRfl2.lean line 25), which is where the pair comes from.

Would you either drop "δ(y) ≤ G" from 9.3, or keep it and say in the Check that it is implied by the hypothesis at Z = Δ_V(2)? Nothing else changes: 10.2 has W(y) ≤ G as a genuine hypothesis, from which it derives the other.

## C03 — ArithmeticGaussianGeometriesPartII is called a planned roadmap, and it is an open one

In "Downstream consumers" (line 828) and under "Not in this roadmap" (line 860) the README calls ArithmeticGaussianGeometriesPartII planned. It is an open roadmap pull request: its README states the chain from a binary seed model to an arithmetic Gaussian geometry (its 6.2(c)) and names this roadmap as the one that constructs the binary model. A reader who takes "planned" at its word does not look for the consumer's actual statement. Say "ArithmeticGaussianGeometriesPartII takes the existence of a binary model (11.3) as the hypothesis of its 6.2(c)" or simply drop "a planned roadmap" there. The other two consumers named are neither on main, nor open, nor on the board, and "planned" is right for them.

## C04 — The route of 10.2 calls itself a case of the argument of 10.3, which needs 10.2

10.3 lists 10.2 among its needs and uses it in step 1 for the finiteness of the smoothed values, while the route detail of 10.2 (line 719) says it "is the case of the one-letter tensor and S = {ℓ} of the argument of 10.3". Read together the two look circular, and an implementer cannot tell which to prove first. They are not circular: the common input is the key lemma of step 3 of 10.3 for given equality products Z_ℓ, which uses no finiteness of smoothed values. In the source the lemma with given equality products comes first (AAC26 PV/VleftIdentityLeRfl.lean lines 18–24), 10.2 is deduced from it at the all-ones tensor (lines 38–51), and 10.3 from it by choosing near-optimal products (lines 53–74). One sentence in the route detail of 10.2 would settle it: "the bound of step 3 of 10.3 for given equality products Z_ℓ does not use 10.2; 10.2 is its case T = 1, S = {ℓ}, and 10.3 follows from both".

## N01 — Three Checks use a supplier section that neither the needs line nor the Dependencies paragraph marks as used by a Check only

The Check of 1.1 uses RealisationOfMatrixRankFunctionals §7.6 (Checks), the first Check of 4.3 the first Check of GaussianModelsFromPlanarPrices §8.3, and the first Check of 10.2 (const) of GaussianModelsFromPlanarPrices §2.1. Layers 5, 6, 7 and 9 end their Dependencies paragraph with such a sentence; Layers 1, 4 and 10 would take one each.

## Supplier citations

Every needs line cites its suppliers with the full name and a section sign. The four suppliers that are open pull requests were read at their heads; none of their folders has changed since round 1. GaussianModelsFromPlanarPrices is still an accepted design on the board with no package text, and its citations were read in `packages/GaussianModelsFromPlanarPrices/design/README.md`, all 992 lines. "Found" means the heading exists under that number.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | RealisationOfMatrixRankFunctionals §8.3 | yes | yes | complete strict measured system, monotone U and K, rel(q[U∘a], p⁻¹(1[K∘b])) = N(b, a, pq), over every commutative ring |
| 1.1 | ContinuousRankLatticesAndFiltrations §§1.3, 10.1, 10.3, 12.3 | yes | yes | 1.3(d) complete lattice; axiom (iv); 12.3: sub-quotient of a strict complete system with rel(A, B) < ∞, finite mass of the ambient not assumed |
| 1.2 | RealisationOfMatrixRankFunctionals §§7.1, 7.2, 7.6, 8.3 | yes | yes | (zero); pull-back along monotone maps; N′(b, a, m) = N(−a, −b, mᵀ) keeps the shift law |
| 1.3 | RealisationOfMatrixRankFunctionals §§8.2, 8.3 | yes | yes | first Check of 8.2: rel(Σ_i U(a_i), ⋂_k K(b_k)) = N(b, a, J) |
| 1.3 | ContinuousRankLatticesAndFiltrations §§1.3, 4.1, 4.2, 10.3, 12.3 | yes | yes | survival functions; one measure with ν(Q(a, b)) = val(x_a ⊓ y_b) |
| 1.3 | EntropyProfilesAndGaussianModels §10.1 | yes | yes | γ_(p,q,r) with the same three conditions on p, q, r |
| 1.4 | RealisationOfMatrixRankFunctionals §8.3 | yes | yes | |
| 4.1 | GaussianModelsFromPlanarPrices §§3.4, 7.4, 8.1–8.6 | yes (design) | yes | 7.4(b), (c); 8.1 local degeneration of degree e; 8.5(a) needs W(y) ≤ G; 8.5(b); 8.5(c) needs 0 < G ≤ W(y restricted to S) |
| 4.1 | RealisationOfMatrixRankFunctionals §§7.1, 7.2, 7.4, 7.6 | yes | yes | (block) as an equality and an inequality; entry bound; ultralimit under a bound on the 1 × 1 values |
| 4.2 | GaussianModelsFromPlanarPrices §§8.2, 8.3, 8.6(a), 9.5 | yes (design) | yes | positions and constant of P_j(ξ) affine in ξ |
| 4.3 | GaussianModelsFromPlanarPrices §§7.4(a), 8.1, 8.5(b), 9.1–9.4 | yes (design) | yes | 9.3 needs Y_0 ≤ π_I |
| 4.3 | RealisationOfMatrixRankFunctionals §7.4 | yes | yes | |
| 4.3 | EntropyProfilesAndGaussianModels §§4.1, 4.3, 5.3, 5.6 | yes | yes | common chains; a filtration on I is one on every finite I′ ⊇ I; d_I and 5.3(b); Gram formula with e_i > 0 |
| 4.4 | GaussianModelsFromPlanarPrices §§7.4(a), 8.1, 8.2, 8.5(b), 9.1–9.5 | yes (design) | yes | |
| 4.4 | EntropyProfilesAndGaussianModels §§1.3, 2.1, 4.4, 5.3–5.6 | yes | yes | 1.3(b); 𝒢 preserves finite support and nonnegativity |
| 5.1 | RealisationOfMatrixRankFunctionals §§4.1, 4.2 | yes | yes | read preserves rel, sums and intersections on the interval |
| 5.1 | ContinuousRankLatticesAndFiltrations §§1.3, 3.1, 10.3, 12.3 | yes | yes | conditions (1)–(6) of an L² filtration |
| 5.1 | EntropyProfilesAndGaussianModels §§4.3, 5.4, 5.5 | yes | yes | ‖x‖ = 0 iff x = zero |
| 5.2 | RealisationOfMatrixRankFunctionals §§1.3, 2.3, 3.1, 4.2, 8.3 | yes | yes | 3.1 is stated in a finite-mass system; used on the sub-quotient |
| 5.2 | ContinuousRankLatticesAndFiltrations §§4.2, 10.1, 13.3 | yes | yes | independence is of the generated families |
| 5.2 | ContinuousRankLatticesAndFiltrationsPartII §§4.2(f), 7.2 | yes | yes | criterion ‖w‖ ≤ ‖x ⊞ y‖ and ‖x ⊞ y‖² ≤ ⟨w, x⟩ + ⟨w, y⟩; x ⊞ y = x ∗ y |
| 5.2 | EntropyProfilesAndGaussianModels §§10.1, 10.2 | yes | yes | quadrant ranks give the pairings pq, p², q² + r² |
| 6.1 | RealisationOfMatrixRankFunctionals §§7.1, 7.6 | yes | yes | |
| 6.1 | EntropyProfilesAndGaussianModels §§4.1, 5.4 | yes | yes | |
| 6.3 | GaussianModelsFromPlanarPrices §§3.3, 8.1–8.6, 9.2–9.5 | yes (design) | yes | mirror flat; homogeneity 8.6(b); see C01 for 6.2 |
| 6.4 | RealisationOfMatrixRankFunctionals §§4.2, 8.3 | yes | yes | |
| 6.4 | ContinuousRankLatticesAndFiltrations §§9.2, 9.4, 13.3 | yes | yes | normal form 9.4(a); 13.3(a), (b) |
| 7.1 | RealisationOfMatrixRankFunctionals §§1.3, 4.2, 8.3 | yes | yes | |
| 7.1 | ContinuousRankLatticesAndFiltrations §10.2 | yes | yes | rank(W^ι) = card ι·mass; rank–nullity; modularity |
| 7.1 | EntropyProfilesAndGaussianModels §§8.1, 9.1, 9.2 | yes | yes | |
| 7.2 | EntropyProfilesAndGaussianModels §§9.1, 9.2 | yes | yes | column filtration L² of total rank card ρ under unit columns |
| 7.2 | ContinuousRankLatticesAndFiltrations §§3.1, 10.2 | yes | yes | condition (6) |
| 7.3 | GaussianModelsFromPlanarPrices §§7.1, 7.2, 7.4, 8.1, 8.3, 8.6(b), 9.1, 9.2 | yes (design) | yes | 7.2(c); 9.2 cost and family of a path |
| 8.1 | GaussianModelsFromPlanarPrices §§7.1, 7.2, 9.1, 9.2 | yes (design) | yes | |
| 8.1 | EntropyProfilesAndGaussianModels §§8.1, 9.1 | yes | yes | icr = 0 for ρ empty |
| 8.2 | RealisationOfMatrixRankFunctionals §8.3 | yes | yes | |
| 9.1 | GaussianModelsFromPlanarPrices §§1.1, 2.1 | yes (design) | yes | Δ_∅(M) is the tensor 1; val ≥ 0, val(c·T) = val(T); see C01 for §2.3(a) |
| 9.2 | GaussianModelsFromPlanarPrices §§1.1, 2.1 | yes (design) | yes | API of 2.1: val(1; y) = 0 |
| 9.3 | GaussianModelsFromPlanarPrices §§2.3, 7.1 | yes (design) | yes | the six laws of a leg valuation, (pow) for n ∈ ℕ |
| 10.1 | GaussianModelsFromPlanarPrices §§1.1, 2.1, 3.1, 4.2, 4.3 | yes (design) | yes | translation invariance of flats |
| 10.2 | GaussianModelsFromPlanarPrices §§2.3(f), 3.1, 3.2, 4.3, 6.1–6.3, 8.4(b) | yes (design) | yes | 6.3 does not use clause (v) |
| 10.3 | GaussianModelsFromPlanarPrices §§2.3(f), 3.1, 3.2, 4.3, 6.1–6.3, 8.4(b) | yes (design) | yes | |
| 11.1 | GaussianModelsFromPlanarPrices §§4.3, 6.2, 7.1, 7.2 | yes (design) | yes | (ii) and (iii) of 6.2 give homogeneity of F |
| 11.1 | EntropyProfilesAndGaussianModels §§8.2–8.4, 9.6, 10.3 | yes | yes | (prime), (le), (star); icr_F additive on admissible systems |
| 11.2 | GaussianModelsFromPlanarPrices §6.2 | yes (design) | yes | |
| 11.2 | EntropyProfilesAndGaussianModels §§8.1, 8.4, 9.1 | yes | yes | PD required at primes only |
| 11.3 | GaussianModelsFromPlanarPrices §6.5 | yes (design) | yes | "a Liouville flat certificate exists" |

Dependency check on the package as it stands: `depcheck: 43 roadmaps, 150 edges, 0 problem(s)`. No UPWARD, CYCLE or `moved:` line. The package adds nothing to a supplier (`additions.json` holds no addition) and declares no gap.

## The adversarial pass

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1 step of a ray | points with N = ∫∫ rank·e^(x−y); b > 0 and b ≤ 0 | members of size e^(c − y·b); b > 0: infimum 0, step = K(r₀, 0) by strictness; b ≤ 0: step = Y_0 of size e^c | holds | none |
| 1.2, (a)–(c) | heights (0, 1) and (1, 0); zero ring; ℝ^0; transposition | e and e^(−1); (1) = 0 gives pair value 0 < 1; pull-back value exp(0) = 1; N′ pair value exp(‖ζ − ξ‖²/2) | holds | none |
| 1.2(i) in Lean, real powers at 0 | θ = 1 with N(ξ-tag) = 0 | right side 0⁰·N(ξ′-tag) = N(ξ′-tag) | no conflict with the junk value | none |
| 1.3(a), `exists_isRayStep_rel_eq` | model {x ≤ h + ⟨ξ, z⟩}, {y < d + ⟨ζ, z⟩} with law γ(dz)·e^(x−y) dx dy; ξ = 0; ‖ξ‖ = 1, b = 1 | pair value e^(c − d + ‖ξ − ζ‖²/2); step = {x ≤ 0, ⟨ξ, z⟩ ≥ b} ∪ K of size P(‖ξ‖Z ≥ b); 1 and 0 at ξ = 0; 0.1587 < e^(−1/2) = 0.6065 | holds | none |
| 1.3(b), `rel_inf_eq_of_isRayStep` | orthonormal; η = −ξ; η = ξ; ξ = 0 (p = 0) | 1/4; 0; 1/2; [a ≤ 0]·tail(‖η‖, b) on both sides | holds; the value depends on p², pq, q² + r² only | none |
| 1.3(c) | ξ = 0; ‖ξ‖ = 1, β = β′ = 0 | e^(max(β, β′)); 1/2 + e^(1/2)·Φ(1) = 0.5 + 1.6487·0.8413 = 1.887 | holds | none |
| 1.4 | y = 0; height c in the model; x₁ = D₂x₀ | e^(c − d); e^c·P(⟨ξ, z⟩ ≥ b); forces ξ₁ = 2ξ₀, consistent with Γ | holds | none |
| 2.1 | f = m·[β < c]; f = (m/2)·[β < 0] | V(a) = m·e^(ac), both sides m·c; −m·L·log 2 → −∞ with m − f not integrable | holds | none |
| 3.1 | q(0); n = 3 ≤ 4; max on ℕ²; min(n, 1) | 0; 4q(a) ≤ q(3a) + q(a); (1, 1) ≤ 0 within 1 exactly; q(2) = 1 ≠ 2 | holds | none |
| 3.2, `exists_addMonoidHom_of_sandwich` | L = ∅; ℕ with q(n) = −n; ℕ² with max and the averaging B; ℕ with B from (1, 2) | conclusion is (H1); (H2) forces (d, −d) ∈ B for some d ≥ a and Δ = q; Δ = (a₁ + a₂)/2 unique; conclusion 2 ≤ 1 fails with (H1) false | holds; same hypotheses as AAC26 UL/AddSubmonoid.lean lines 99–103 | none |
| 3.2 step 1 after its repair | (x, r) ∈ X; q̃ doubling | (Σw)·r ≤ Σ w_ℓ q_ℓ(x) ≤ (Σw)·r gives q_ℓ(x) = r; q(2a + x) − r ≥ 2q(a + x) − 2r | holds for every L | none |
| 4.1 (block) after its repair | t = t′ = w = (1) on points; ρ = 0.01, s = 1 | 1 + 1 ≤ 2; W ≤ s + πρ = 1.0314 ≤ 1.04, factor 2^0.04 = 1.028; [[X, X²], [0, X]] has coefficient I₂ at X and 0 at X⁰ | holds | none |
| 4.1 (col) factor | one index leg, positions within ρ | W rises from 0 to at most πρ (half the perimeter of a disc of radius ρ) | holds | none |
| 4.2 | ζ = ξ; q = 1, ξ − ζ = 1 | 1; e^(1/2) = 1.6487 | holds | none |
| 4.3, 4.4 | zero path; x₀ = x₁ = x; x = F(π_({0})), x′ = zero | r = 1; Φ = −2c_j(x) + Σ_r ξ_r·w_j·log n_r = 0 since 2c_j(x) = w_j·Σ_r ξ_r·log n_r; d_I² = log 2 and limit 2^(1/2) = 1.414 | holds | none |
| 4.4 (add) | x′ = zero | Γ = ((α, 0, α), (0, 0, 0), (α, 0, α)), so ξ₂ = 0 and ξ₃ = ξ₁ | consistent | none |
| 5.1 | F(π_({0})); zero | ranks 1/2 at 0 and P(Z ≥ 1) = 0.1587 at (log 2)^(1/2) = 0.833; const_0 | holds | none |
| 5.2, `SatisfiesModelClauses` | Θ = const_0; (add) criterion; x on I and x′ on I′ against (normal) | fails (normal): rank 1 against 1/2; ‖Θx ∗ Θx′‖² = α + β = ⟨w, Θx⟩ + ⟨w, Θx′⟩; π_I and π_(I′) incomparable, so no common chain and no clash of 1/4 with the chain law | holds | none |
| 6.1 | I = ∅; a = c₀, v = (1); a = u(x, b) of mass τ | card ρ; e^c = (e^c − 1)·1 + 1; e^c·τ + 1 − τ = (e^c − 1)·τ + 1 | consistent | none |
| 6.3, 6.4 | ‖x‖ = 1, b = 0, Ξ = 4; one coordinate | ⌊e⁸/4⌋ = 745; tail·tail, 1/4 at a = b = 0 | holds | none |
| 7.1 | Id(zero, (β)); one column (x, β₁) | e^(aβ) both sides; e^(aβ₁ + a²‖x‖²/2) both sides | holds | none |
| 7.2, 7.3, 8.1 together | Id(zero, (β)), I = ∅ | L·(β/L) = β; Ψ − L·log 1 = β; card ρ·(Ψ − L·(log 1 + log 1)) = β = icr | the three normalisations agree | none |
| 9.1 | T = (n); 2 = 1 + 1 at ℓ = 2; Z_M at δ = 1, G = 1/2 | −v_ℓ(n); G·log 2 > −1; ≤ −(log M)/2 | holds | none |
| 9.2 | (12) at ℓ = 2; (24); (1/ℓ) | −2; −3; 1 > 0 | holds | none |
| 9.3 | Z = Δ_V(2); (eq) both ways | δ(y)·log 2 ≤ reg ≤ G·log 2; ≥ by absorbing Δ_S(M) into Z, ≤ by 9.2(d) and (b) | holds; first hypothesis implied | C02 |
| 10.1 | one-leg all-ones tensor; one-point B | rate log q exactly; every rate | holds | none |
| 10.2 | constant y; Δ_V(2) at distance 1; I₂ − ℓ^m·X with X ℓ-integral | 0 ≤ 0; log 2 attained; determinant ≡ 1 mod ℓ, so rank 2 and no gain | holds | none |
| 10.3 | T = (n); T = n·Δ_V(q) at distance 1; (1, 2) on one leg; A larger than the support | Σ v_ℓ(n)·log ℓ ≤ log abs(n) with equality; defect v_ℓ(n) and spreading at rate log q; 0 ≤ log 2; forces j ≥ log q | holds; same hypotheses as AAC26 PV/VleftIdentityLeRfl.lean lines 53–58 | none |
| 11.1, 11.2, `IsBinaryModel` | Δ_ℓ = icr; ((1 1), (0, 0)) and ((ℓ 1), (1, 0)) | icr = 0 and 1, so (prime) fails; star at the second: log ℓ·(1 − Δ_ℓ) ≤ log ℓ + ε gives Δ_ℓ = 0 at both | consistent | none |
| 11.3, `exists_isBinaryModel` | junk values | icr = 0 with no rows; Θ free off nonnegative filtrations | no clause unsatisfiable through a junk value | none |

## Declarations of Suggested.lean

The file has no `variable` and no `include` line, so every binder is in the declaration's own signature. I ran no Lean; the elaborated types of the 60 named declarations at this head were compared with the README statements, and none has lost a binder. The table counts the two anonymous instances as well, so its groups add to 62.

| declarations | README | context | agreement |
| --- | --- | --- | --- |
| `IsSquareIntegrableFiltration`, `supConv`, `matrixAct`, `IsSubmoduleSystem`, `IsMeasuredSystem`, `IsStrictCompleteSystem`, `IsFiniteMassSystem`, `IsLabelIncreasing`, `colSpan`, `IsTwoSidedFunctional` (10) | Conventions | `[CommRing R] [AddCommGroup W] [Module R W]`, or `[CompleteLattice L]` | conditions (1)–(6), axioms (i)–(iv), (zero), (col), (row), (block) as the suppliers state them |
| `Alphabet` with its `NeZero` instance, `Space`, `Block`, `zeroExtend`, `agreeOn`, `agreeOff`, `fullEntropy`, `traceEntropy`, `IsPartitionFiltration`, `IsOnCommonChain`, `pathSum`, `IsRenamingOn`, `profileQuantile`, `profilePairing`; `DistOneCoord`, `oneCoordRank`, `rectangleProduct`, `AreIndependentClasses`, `HasUnitColumns`, `colRankIntegral`, `Alphabet.IsGaussianOnChains` (22) | Conventions | explicit | (i)–(vii) of a filtration; chain law with p² , pq, q² + r² |
| `Alphabet.binary`, `pathTransport`, `IsFiniteRenaming`, `IsFinitelySupported`, `IsNonnegFiltration`, `ColumnMap`, `IsAdmissibleSystem`, `upperBlockMatrix`, `columnScaled`, `SatisfiesColumnAxioms`, `IsRowAllocationOf`, `allocationEntropy`, `SatisfiesPrimeDefect`, `colRankMap`, `generatedFamily`, `stepSet` (16) | Conventions | explicit | the seven column axioms and (prime), (le), (star) of EntropyProfilesAndGaussianModels 8.3, 8.4, with admissibility where it asks it |
| `HeightTag`, its `Preorder` instance, `IsTwoSidedRealisation` (3) | Conventions | `[CommRing R] [Preorder P] [Preorder Q]` | the conclusion of RealisationOfMatrixRankFunctionals 8.3 |
| `IsEuclideanGaussianFunctional`, `gaussianTail`, `IsRayStep` (3) | 1.2, Conventions, 1.1 | real inner product space; `IsRayStep` on a real vector space | (i)–(iii) with the shift law; tail(0, b) = [b ≤ 0]; the step at c = 0, r₀ = 0 |
| `IsEuclideanGaussianFunctional.exists_isRayStep_rel_eq`, `.rel_inf_eq_of_isRayStep` (2) | 1.3(a), (b) | every commutative ring, every realisation | same generality |
| `IsSubadditiveDoubling`, `LeWithin`, `exists_addMonoidHom_of_sandwich` (3) | 3.1, 3.2 | `[AddCommMonoid M] [Fintype L]` | (H1), (H2), both conclusions |
| `SatisfiesModelClauses`, `IsBinaryModel`, `exists_isBinaryModel` (3) | 5.2, 11.2, 11.3 | R commutative in 5.2, ℚ in 11.2 | four clauses, mass one, L² for every path; prime defect |

Headline theorems of the README: Gaussian functionals (1.3), stated; the realisation theorem (8.2), named in the module docstring as not statable; the product-formula inequality (10.3), named as not statable; the sandwich theorem (3.2), stated; binary models (11.1–11.3), with 11.3 stated and 11.1, 11.2 named as not statable. Both reasons hold at the pin: `TauCeti/LinearAlgebra/CoordTensor/Basic.lean` has sums, Kronecker products and restriction on a fixed leg type, its Kronecker product reads a pair of letters as one index, and the folder has neither a grouping of legs nor type classes of powers. No declaration is padding: each definition is used by one of the four theorems, and none of the four follows from the library in one step.

## Verified sound

- Declarations read: 60 of 60. No `set_option`, no `lemma`, no sorry'd data, no placeholder; the four `sorry`s are the bodies of the four theorems.
- Targets read: 31 of 31 sections, with the Conventions, consumers, scope and contracts.
- Locators: 31 locator lines, all of AAC26. 25 files opened in this pass: the 14 whose statements I compared line by line (TF/TagPreorder.lean, TF/GaussianRealReal.lean, TF/TagMatrixIccData.lean, PT/ScalarColumnImage2.lean, UL/AddSubmonoid.lean, GM/TendstoGtLog.lean, GM/BinaryGaussianModel.lean, FE/Local.lean, PV/SInfIntegral.lean, PV/VleftIdentityLeRfl.lean, PV/VleftIdentityLeRfl2.lean, CH/EquivPermRangeChainData.lean, UL/ExistsPrimeFunctionalsOfFlatRealization.lean, GGE/Diophantine/BinaryGaussianModel.lean) and 11 whose declarations I read against what the locator says of them (GM/Step.lean, GM/AevalIff.lean, GM/AevalIff2.lean, TF/BelowKillAckMembershipKillData.lean, FE/TendstoBound.lean, FE/TagMove.lean, FE/HyperfilterLeAtTopFinSumFinEquiv.lean, FE/TagKroneckerMap.lean, FE/MoveHcolsMatrix.lean, FE/FlatEvaluationComparison.lean, UL/GrothendieckAddGroupAddSubmonoid.lean). Each holds what its locator says. The clause (link) of 8.1 is the field of the source's structure, with the same filter and the same normalisation (AAC26 FE/Local.lean lines 44–48 and 64–67); soft, regularised and smoothed values are the three infima of AAC26 PV/SInfIntegral.lean lines 18–34, whose equality tensors keep the full alphabet at the legs outside S, a form equivalent to that of the base by integer restrictions both ways.
- Checks tested: 65 of 65 read against their statements; those with a value recomputed (table above). None false, none vacuous.
- Sibling citations checked: 47 rows above, covering every needs line that cites another roadmap, and the prose citations of the Conventions (EntropyProfilesAndGaussianModels 1.1, 2.1, 4.1–4.3, 5.3, 5.4; ContinuousRankLatticesAndFiltrations 3.1, 3.2, 4.2, 7.1, 9.1, 10.1, 10.2, 13.3; RealisationOfMatrixRankFunctionals 1.3, 7.1, 7.6, 8.2, 8.3).
- Pinned declarations: `Nat.hyperfilter_le_atTop` and `Filter.hyperfilter` (`Order/Filter/Ultrafilter/Basic.lean`), `Filter.curry` (`Order/Filter/Defs.lean`), `Filter.eventually_curry_iff`, `Filter.curry_le_prod`, `MeasureTheory.Measure.ext_of_complexMGF_eq`, `ProbabilityTheory.eqOn_complexMGF_of_mgf`, `ProbabilityTheory.measure_ge_le_exp_mul_mgf`, `ProbabilityTheory.mgf_gaussianReal`, `ProbabilityTheory.multivariateGaussian`, `exists_extension_of_le_sublinear`, `Algebra.GrothendieckAddGroup` (the additive form in `GroupTheory/MonoidLocalization/GrothendieckGroup.lean`), `Subadditive.tendsto_lim`, `MeasureTheory.tendsto_integral_filter_of_dominated_convergence`, `padicValRat.mul`, `Matrix.kroneckerMap`, `Real.negMulLog`, `ProbabilityTheory.uniformOn`, `TauCeti.softMaximum` (log of the partition sum divided by the scale), `TauCeti.sup'_le_softMaximum`, `TauCeti.labelEntropy`: each exists in the file the contracts name.
- Ownership: searched the roadmaps on main, the 416 open roadmap pull requests and the board's packages for Euclidean Gaussian functionals, Gaussian charts, subadditive doubling functionals, limit functionals, step-label enlargements and the four theorem names. None states them; RealisationOfMatrixRankFunctionals lists Euclidean tag functionals, Gaussian charts and the reading off of filtrations as left to another roadmap. No declaration has the fully qualified name of a declaration of another roadmap. Neither pinned library has the sandwich theorem: `TauCeti/Analysis/Convex/Cone/Extension.lean` has three Hahn–Banach variants on real vector spaces and nothing on monoids.
- Policy: the change is the package folder and its reports; `theorem` throughout; every target has a locator; no pull-request number, process word or machine path in the README or the Lean file.

## Not verifiable

- GaussianModelsFromPlanarPrices has no package text: the 16 rows marked "design" rest on its accepted design, whose numbering may still change before it is ported.
- The steps the routes mark as outlined and as the source's (in 1.3, 1.4, 3.2, 4.1 for (col) and (row), 4.3, 4.4, 5.2, 6.3, 6.4, 7.1, 7.3, 9.3, 10.2, 10.3, 11.1): I compared the statements they lead to with the source's theorems, not the proofs.
- The statements over every commutative ring (Layers 1 and 5, 6.1, 6.2, 6.4, 7.1, 7.2) and over every field (Layer 4) extend statements the source proves over ℚ; the routes I could follow divide by no scalar, but the source's proofs were not checked for it.
- Elaboration was not run in this pass; the comparison of signatures rests on the elaborated types produced for this head.
- Library near-matches were searched by tool for 20 of the 60 declarations only; for the four theorems and their carriers I searched the pins by object myself.

## Source issues

- none

Source independence: 25 passages compared with 1 source (20 statements at their locators and 5 docstrings of the Lean file, against Lean code that carries no prose), none shared; largest share AAC26, 31 of 31 locators; contents compared with the folder tree of AAC26: independent (11 layers against 8 folders, no one-to-one run: Layer 1 draws on TF and GM, Layer 6 on GM, TF, PT and CH, Layer 11 on UL, PV, GM and GGE).

Research link: the headline targets are the realisation, product-formula and binary-model steps of the Alpöge–Anonymous–Claude Lean development (Alpöge; readable edition Sutherland, 2026), and supply the hypothesis of the chain from binary models to Gaussian geometries in EntropyProfilesAndGaussianModelsPartII and ArithmeticGaussianGeometriesPartII; rests on the README's consumers section and the AAC26 files read. No refereed article states them.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics test: AAC26 (GitHub AndrewVSutherland/alpoge-anon-claude, commit 91ea0fd, unrefereed) carries all five headlines, each opened in its file. Field: pure mathematics. Personal: the source's authors, Alpöge and Sutherland, are not the pull request's author. Fit: built on Mathlib's Gaussian laws and Hahn–Banach through five roadmaps.

## For the human reviewers

- **Licence.** Four statements of `Suggested.lean` agree with AAC26 (Apache-2.0) up to identifiers: the sandwich theorem (UL/AddSubmonoid.lean line 99), the two log-convexity fields (TF/TagMatrixIccData.lean lines 21–28), `gaussianTail`, the two-step law. `sources.toml` says no line is reused.
- **Ownership.** The model clauses and binary models are stated here (5.2, 11.2) and in EntropyProfilesAndGaussianModelsPartII 3.1, an open roadmap later in the merge order, with the same Lean bodies; an earlier round recorded it as not repairable from this package.
- **Not tested.** The base roadmap GaussianModelsFromPlanarPrices is an accepted design on the board with no package text; every citation of it was read in that design.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "186f855efad4e5ad0a8c555cf2c536b121ed3fca", "job": "RT-GaussianModelsFromPlanarPricesPartII~2a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
