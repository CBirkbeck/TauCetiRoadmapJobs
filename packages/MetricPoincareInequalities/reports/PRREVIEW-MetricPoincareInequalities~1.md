# Review of MetricPoincareInequalities (pull request #8467 at 5a4b1f1)
**Verdict:** accepted

**Summary.** Possibly out of scope: two Summary headlines (2.6(b), 3.9(c)) have no refereed source; only special forms in the OpenAI collection, which decision 1 may not cover. Accepted: there is no finding. Every statement and Check I recomputed holds, and the sampled locators in MN14, MNB, NS and KT match the arXiv texts. The numerical Checks of 4.11 also reproduce exactly, including the eight-vertex example on which MN14's balanced-product constant 6 fails (listed under Source issues). There are three small corrections and no format notes: a completion argument that ContinuousRankLatticesAndFiltrationsPartII §1.2 already states, the definition of status T1, and the description's dependency paragraph. The scope question is left to a human.

## C01 — The paragraph of 3.10 on CN targets through their completion proves again the dense criterion of ContinuousRankLatticesAndFiltrationsPartII §1.2

As written, the step "the completion of a CN space is CAT(0)" is stated and proved in two roadmaps, and neither one cites the other. ContinuousRankLatticesAndFiltrationsPartII §1.2 is an open roadmap that comes earlier in the merge order. It states: if X is complete, D ⊆ X is dense, and every pair of points of D has a point satisfying the CN inequality at every z ∈ D, then X is a Hadamard space. Its route bounds d(m_n, m_k)² by exactly the expression the README writes at line 838. With D the image of X in X̂, that section gives "X̂ is CAT(0)" (lines 835–842).

Either of these would fix it. One is to cite that section for the step; it is earlier in the merge order, so the citation is allowed and becomes a dependency. The other is to keep the argument and add one sentence to Scope and ownership saying it is the case D = X of ContinuousRankLatticesAndFiltrationsPartII §1.2.

## C02 — The description's dependency paragraph names no dependency and misdescribes one roadmap it names

The paragraph that opens "Dependencies (the roadmaps the README cites by name and section, and what they in turn need; the Lean imports none of them)." lists no roadmap. Its sentence "everything else named in the README is a consumer, not a prerequisite" does not hold for HarmonicMapsDictionary. That is an open roadmap, and the README names it in Scope and ownership only as another setting, not compared. A text that would be right: "It cites MarkovChainMixing, ComparisonOfMarkovChains, ExpanderConstructions and CATZeroSpaces, all on main. ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness are named as end goals. OptimalTransport, ExpanderGraphs and HarmonicMapsDictionary are named for comparison only."

## C03 — Status T1 is defined by "earlier sections", but 1.2 is T1 and its route uses the later section 1.3

The Conventions (lines 54–55) call a route T1 when it is complete from the libraries, cited sections of other roadmaps "and earlier sections". The route of 1.2(b) uses 1.3(a), the isometry bound, and the *Needs:* line of 1.2 (line 314) lists §1.3. There is no cycle, because 1.3 does not need 1.2, but a reader who schedules by status will look for 1.2's inputs in Layer 1 before 1.2 and not find them. Replacing "earlier sections" with "the sections its *Needs:* line cites" would make the definition match.

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| 1.1(a) γ_p | Π on two states; identity I; one state | Π: E = Var, γ = 1 (½-normalised: 2); I: E = 0 < d²/2, γ = ∞; one state: 0 | holds | none |
| 1.1(b) γ⁺ ≥ γ | swap S, f = (a,b), g = (b,a) | E⁺ = 0, Var⁺ = d²/2, so γ⁺ = ∞; γ_2 = 1/2 | holds | none |
| 1.1(d) γ⁺ ∈ {0} ∪ [1, ∞] | constant maps a, b; K ≡ 0 | both sides K(a,b), so γ⁺ ≥ 1; K ≡ 0 gives 0 | holds | none |
| 1.1 transpositions Check | n = 3, f = (0,0,1) | P(x,y) = 1/3 off-diagonal; Var = 4/9 = E; γ = (n−1)/2 = 1 | holds | none |
| 1.2(a) γ_2 = 1/gap (Lean, `[Nontrivial V]`) | 6-cycle walk of MarkovChainMixing §2.4; one state | gap of symmetrisation 1/4, γ = 4; energies 1/6 and 5/2 for both chains; one state: 0 versus 1/0 = ∞ | holds; hypothesis needed and present | none |
| 1.2(b) Hilbert = ℝ, any real Q, π | coordinates in an orthonormal basis | inequality linear in weights π(x)π(y), π(x)Q(x,y) whatever their signs; isometry t ↦ te | holds | none |
| 1.2(d′) γ⁺ = 1/(1 − λ(A)) | two states, off-diagonal a; one state; K₅ | λ = abs(1 − 2a), γ⁺ = 1/(1 − abs(1 − 2a)), a = 1: ∞ against γ_2 = 1/2; one state 1 = 1; K₅ 4/3 against γ_2 4/5 | holds | none |
| 1.3(c)(ii) laziness | lazy swap; γ⁺ variant | (I+S)/2 = Π: 2·½ = 1; γ⁺(S) = ∞, γ⁺(Π) = 1, so γ⁺ does not scale | holds | none |
| 1.3(c)(iii) edge completion | 4-cycle, D = 5 | m = 2, r = 1; A(x,x±1) = 2/5 ≥ 1/4; MN14 Lemma 2.9 constant 2 | holds | none |
| 2.4(d) V* ≤ Var ≤ 4V*, 2V* ≤ Var in CN | star k = 3; equilateral 3-point; ℝ, f = (0,1) | V* = 1, Var = 8/3; Var = V* = 2/3 (no CN map); V* = 1/4, Var = 1/2 | holds | none |
| 2.4 CN versus convexity | ℓ^∞ plane, a = (0,0), b = (2,0), z = (1,1) | CN reads 1 ≤ 0; (1,1) a metric midpoint at distance 1 from (1,0) | non-example correct | none |
| 2.5(b) one round | V = 4, f = (0,0,0,4), 4-cycle | f^σ = (0,0,2,2); Var 6 → 2; E = 8; 6 − 8/2 = 2 | equality, holds | none |
| 2.6(b) random rounds (Lean) | transpositions n = 3; swap; K < 1/2; t = 0 | mean Var 2/9 = ½·4/9; swap: constant after one round; K < 1/2 forces all Var = 0; t = 0: Var ≤ Var | holds | none |
| 2.7(b) law L^t | V = 4, five weighted permutations, t = 3; swap; rotation of ℤ/3 | enumerated law equals rows of L³ exactly; 1/4 ≤ 1/2 (L), P gives 0; transposed kernel gives 0 < 1/4 | holds; convention matches Mathlib permMatrix | none |
| 3.8 path bound Check | n-cycles, n = 3…8 | γ_2 = 2/3, 1, 1.447, 2, 2.656, 3.414 against (n−1)n·2 = 12…112 = MN14 (29), κ = 1 | holds | none |
| 3.8(d) residual moves | route constants | (12K+2)(2a+2b) + 8KD ≤ (24K+4)(2a+b+D) = (96K+16)E(M); K = 100: 9,616 | holds | none |
| 3.9(a) stationarity | rows (0,1,0),(0,0,1),(0,0,1), π = (½, 1/10, 2/5) | E(Q) = 1/10, E(Q²) = 3/5 > 4/10 | Check correct | none |
| 3.9(c)(i) γ_2(Lⁿ) ≤ 16 (Lean) | ℤ/3 rotation, K = 2/3, n = 2; swap | symmetrised L² eigenvalue −1/8, γ = 8/9; swap γ(Π) = 1; exp(3/2) ≥ 4.08 > 4 | holds | none |
| 3.9(c)(ii) γ_2(S_k) ≤ 16 (Lean) | ℤ/3, k = 6; swap | Re eigenvalue 21/128, γ = 128/107; swap k/(k−1) ≤ 4/3 at k ≥ 4; S_1 = I: ∞ | holds | none |
| 3.10(b) Cesàro calculus, CAT(0) (Lean) | MNB Thm 1.8, Cor 1.9, p. 5 constants; X empty | c ∈ (1,∞) universal; complete CAT(0): W_1 Γ = 1, 2-barycentric K = 1; empty X: 0 ≤ 0 | holds | none |
| 3.10 completion paragraph | Cauchy estimate as k, n → ∞ | right side → (d²/4 + d²/4)/2 − d²/4 = 0 | holds | C01 |
| 4.11(b) zig-zag (Lean) | K₅ ⓩ K₄; scalar case on 101² grid | γ_Z = 9/(8 − √10) = 1.860 ≤ 3; max of f(a,b) − (1 − (1−a)(1−b)²) is 5.6·10⁻¹⁷ | holds | none |
| 4.11(c) constants | path P₄ with half-loops, three-port S | λ: Z 0.772393, ⓑ 0.962324, ⓡ 0.961940; γ_B/γ_Z = 6.041 > 6; γ_B ≤ 43.935 | holds; refutes MN14 Cor 8.7 | none |
| 4.11(c) energies | path P₃, swap S, d₂ = 1 | E⁺: Z 25/18, B̃ 8/27, Ã 1/18, balanced 19/108; 19/18 < 25/18 < 95/54 | holds; refutes MN14 (263), (267) | none |
| 4.12(a) iteration (Lean) | t = 1; d = t = 2; F_0 | 𝒜_1 = I, γ⁺ = ∞; degree 8; normAdj F_0 = normAdj G₀, so γ⁺ ≤ γ ≤ 2Cγ²; t ≥ 2 forced | holds | none |
| 4.12(b) CAT(0) hypothesis | 𝒜_t = I/t + ((t−1)/t)B_(t−1) | γ⁺ ≤ 2c₀ max{1, 2γ⁺/t} ≤ 4c₀ max{1, γ⁺/t}; t ≥ 8c₀γ² | holds | none |
| Conventions: direction of P_μ | Mathlib `PEquiv.toMatrix`; rotation of ℤ/3 | entry 1 iff j = σ i; P(0,1) = 1, P(1,0) = 0 | holds | none |
| Status T1 | 1.2 against 1.3 | 1.2 route uses 1.3(a); 1.3 needs only 1.1 | no cycle; definition inexact | C03 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ExpanderConstructions §1.1 | yes, main | yes | rotation maps, adjacency counts, normalised matrix |
| 1.1 | MarkovChainMixing §2.4 | yes, main | yes | spectral gap, for (c)(iv) |
| 1.2 | MarkovChainMixing §2.1 | yes, main | yes | transition matrix; singleton forms of stationarity and reversibility |
| 1.2 | MarkovChainMixing §2.4 | yes, main | yes | Dirichlet form with ½, spectral gap, third item for two or more states |
| 1.2 | ExpanderConstructions §1.1 | yes, main | yes | involutive R, normAdj |
| 1.2 | ExpanderConstructions §1.2 | yes, main | yes | bound on sum-zero vectors and its attainment |
| 1.3 | MarkovChainMixing §2.4 | yes, main | yes | comparison (last item), named for comparison |
| 1.3 | CATZeroSpaces §6.1 | yes, main | yes | L² product of CAT(0) spaces |
| 2.4 | CATZeroSpaces §1.1 | yes, main | yes | (ii) ⇒ (i) on complete pseudometric spaces; first step |
| 2.4 | CATZeroSpaces §3.2 | yes, main | yes | minimiser and variance inequality, c = 1 |
| 2.4 | CATZeroSpaces §3.4 | yes, main | yes | barycentre with open sets measurable |
| 3.8 | ComparisonOfMarkovChains §1.1 | yes, main | yes | IsPathFlow, edgeLoad with multiplicities and length |
| 3.8 | ComparisonOfMarkovChains §1.2 | yes, main | yes | route reused with distances |
| 3.10 | CATZeroSpaces §3.2 | yes, main | yes | variance inequality gives 2-barycentric, K = 1 |
| 3.10 | CATZeroSpaces §3.4 | yes, main | yes | Lipschitz bound on a coupling gives W_1, Γ = 1 |
| 4.11 | ExpanderConstructions §1.1 | yes, main | yes | rotation maps |
| 4.11 | ExpanderConstructions §3.1 | yes, main | yes | zigZag, normAdj_zigZag = B̃ÃB̃, zigZagBound |
| 4.11 | ExpanderConstructions §3.2 | yes, main | yes | replacement on (V × P) × Option Q, matrix (Ã + DB̃)/(D+1) |
| 4.12 | ExpanderConstructions §1.1 | yes, main | yes | realisation of adjacency counts |
| 4.12 | ExpanderConstructions §3.1 | yes, main | yes | zig-zag product |

- Source locators checked against the arXiv texts: 34 (MN14 21, MNB 8, NS 3, KT 2). Each has the right number and printed page, and the source supports the statement as written. OAI26lib SAM/Gossip.lean (gossip_fixed, variance_gossip) matches what 2.5 says of it.
- Library declarations opened at the pins: 27 Tau Ceti declarations, among them `dirichletForm`, `spectralGap`, `Invariant.spectralGap_le_two`, `transitionMatrix_lazyKernel`, `toMatrix_toKernel`, `normAdj`, `secondEigenvalue`, `isGreatest_secondEigenvalue`, `zigZag`, `Equiv.Perm.normAdj_zigZag` and `IsCATZeroSpace`, together with Mathlib `Equiv.Perm.permMatrix` (`PEquiv.toMatrix`). All exist with the stated hypotheses.
- Cross-roadmap citations resolved: 20 on main (table above). The downstream consumers SamplingFromExpandingNets, its Part II, ExtractionOfGaussianFlags and its Part III are board packages whose filed texts cite this roadmap.
- Automatic checks, rerun: gate OK with every counter 0; dependency check `depcheck: 112 roadmaps, 506 edges, 0 problem(s)`, with no UPWARD, CYCLE or moved line; section check `sections: 0 finding(s) against 61c175fedf8b`; no change outside the folder; supplier gaps none.
- Elaboration: `lake env lean` on Suggested.lean gives only the 9 `sorry` warnings. The file has no `variable` block, and the 28 elaborated types agree with the README. The one-tactic probe (rfl, simp, norm_num, infer_instance, positivity) closed none of the 9 theorems. Probe statements of 2.5(b), 2.6(c) and 1.3(c)(ii) elaborate against the definitions.
- Recomputed numerically: the 4.11 Checks (eigenvalues to six places, energies exactly); the cycle values and ℤ/3 eigenvalues of 3.8 and 3.9; the zig-zag grid; the law of L³ in 2.7.
- Filed text: 12 sections compared; departures: none. 1.2(b)–(d) are stated for every nonempty V and 1.2(b) for every real Q and π; each still contains the filed statement.
- Overlap check: read ExpanderConstructions, ComparisonOfMarkovChains, MarkovChainMixing (main), ExpanderWalksAndCodes, ExpanderCodes, CATZeroSpacesPartII and ContinuousRankLatticesAndFiltrationsPartII. Nothing is shared except the dense criterion for Hadamard spaces, whose owner is ContinuousRankLatticesAndFiltrationsPartII §1.2 (C01).

Downstream use: 2.6(b) random rounds (a Summary headline, compared by SamplingFromExpandingNets), 8 clauses: pseudometric X → Mathlib `PseudoMetricSpace`; midpoint map with (CN) → 2.4 `IsCNMidpoint`; probability μ on Sym(V) → Mathlib `Equiv.Perm`; P_μ → Conventions `permKernel`; Poincaré hypothesis → `pairEnergy`, `kernelEnergy`; run → `run`; 𝔼 → `runExpect`; V* → 2.4(d) `frechetVariance`. The one-round input is 2.5(b), whose statement elaborates in a probe file.
Downstream use: 3.9(c)(i) lazy walks (Summary headline), 6 clauses: the hypothesis of 2.6 → the same providers; L_μ → `lazyKernel`, which is the transition matrix of MarkovChainMixing §2.4's lazy kernel by `transitionMatrix_lazyKernel`; Lⁿ → Mathlib matrix power; γ_2 → 1.1(a) `poincareConst`; inputs → 2.6(b), 2.7(c); exponential bounds → Mathlib `Real.one_sub_le_exp_neg`, `Real.add_one_le_exp`, `Real.exp_one_gt_d9`.
Downstream use: 4.11(b) zig-zag (Summary headline), 5 clauses: involutive R on V × P and S on P × Q → ExpanderConstructions §1.1, `TauCeti.normAdj`; R ⓩ S → ExpanderConstructions §3.1, `TauCeti.zigZag`, `Equiv.Perm.normAdj_zigZag`; symmetric K ≥ 0 → 1.1(d); γ⁺ with uniform π → `twoMapPoincareConstKernel`, `uniform`; route → the definition 1.1(b) alone.

Source independence: 24 passages compared with 5 sources (MN14, MNB, NS, KT, OAI26lib Gossip.lean); none shared beyond forced formulas and standard names. Largest share MN14, 29 of 63 locators. Contents compared with MN14 §§1–9: independent. Layer 2 has no MN14 counterpart, and Layer 4 treats MN14 §8 before §4; only the *Needs:* order 3.10 → 4.12 is forced.
Research link: 3.10, 4.11 and 4.12 are the nonlinear spectral calculus, graph-product bounds and zig-zag iteration that Mendel and Naor (Publ. IHÉS 2014; AGMS 2013) use for super-expanders. 1.1(c)(iii)–(iv) identify the constants of Kondo–Toyoda (2013) and the Poincaré moduli Naor–Silberman (2011) use for random groups. This rests on the README and on MN14 §1 and NS §4.
Scope: POSSIBLY OUT OF SCOPE — published mathematics: two of the Summary's four headlines, random midpoint rounds (2.6(b)) and the lazy-walk bound 16 (3.9(c)(i)–(ii)), are stated in no refereed source the README cites. The README derives them and cites flag-valued special forms with other constants in the OpenAI collection; decision 1 may not cover them. Field: metric geometry. Other headlines and central notions: MN14 (Publ. Math. IHÉS 119, 2014), MNB (Anal. Geom. Metr. Spaces 1), NS (Compositio Math. 147, 2011), venues from arXiv journal-refs.

## Not verifiable

- OAI26lib files other than SAM/Gossip.lean (SAM/Port, Mix, Walk, Decouple, Price, Hinge, Power; XTR/Current/Fall and Power): they are not in the sources cache, and the README cites them for comparison only.
- Venues: read from the journal-ref fields of the arXiv records; the publishers' pages were not opened. KT's arXiv record says only "to appear in Graphs and Combinatorics".

## Source issues

- **Error** in MN14 at Lemma 8.6 and Corollary 8.7, p. 67: the source says γ⁺ of the balanced replacement product, and its zig-zag energy comparison, carry the factor 2·3^(p−1); it should be 10 for p = 2, since an eight-vertex example gives γ⁺(G₁ ⓑ G₂)/γ⁺(G₁ ⓩ G₂) = 6.04; affects a stated result.
- **Error** in MN14 at Lemma 8.3, (263), p. 65: the source says the zig-zag energy is at most 3^(p−1)(d₂ + 1) times the replacement energy for every d₂; it should assume d₂ ≥ 2, since for d₂ = 1, p = 2 a six-vertex example gives the ratio 150/19 > 6; affects a stated result.

## For the human reviewers

- Scope: the README cites no refereed source for 2.6(b) or 3.9(c)(i)–(ii), two of the Summary's four headlines. OpenAI's EllipticRank/SAM files state special forms of them (flag-valued, other constants). Does decision 1 cover the general CN-space forms?
