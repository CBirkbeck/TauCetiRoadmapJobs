# Review of MetricPoincareInequalities (pull request #8467 at 5a4b1f1)
**Verdict:** accepted

**Summary.** Possibly out of scope: two Summary headlines (2.6(b), 3.9(c)) have no refereed source, only special forms in the OpenAI collection; a maintainer has ruled the pull request in scope. Accepted: this full second review found no finding. Every statement, route and Check I recomputed holds, the Lean file elaborates, and the locators in MN14, MNB, NS and KT match the arXiv texts. The head is the one the previous review read, so its three small corrections are still open and are restated below; there are no format notes. Nothing further is left for a human beyond the final approval.

## C01 — The paragraph of 3.10 on CN targets through their completion proves again the dense criterion of ContinuousRankLatticesAndFiltrationsPartII §1.2

The step "the completion of a CN space is CAT(0)" is proved in two roadmaps and neither cites the other, so an implementer would formalise the same Cauchy argument twice. ContinuousRankLatticesAndFiltrationsPartII §1.2, an open roadmap earlier in the merge order, states: a complete metric space with a dense subset D whose pairs have a point satisfying the CN inequality at every z ∈ D is a Hadamard space. Its route bounds d(m_n, m_k)² by the expression the README writes at line 838; with D the image of X in X̂ it gives the claim of lines 835–842.

Either cite that section for the step (it then becomes a dependency), or keep the argument and add one sentence to Scope and ownership saying that it is the case D = X of ContinuousRankLatticesAndFiltrationsPartII §1.2.

## C02 — The description's dependency paragraph names no dependency and misdescribes one roadmap it names

The paragraph opening "Dependencies (the roadmaps the README cites by name and section, and what they in turn need; the Lean imports none of them)." lists no roadmap, and its sentence "everything else named in the README is a consumer, not a prerequisite" is not true of HarmonicMapsDictionary, an open roadmap that Scope and ownership names only as another setting, not compared. A text that would be right: "It cites MarkovChainMixing, ComparisonOfMarkovChains, ExpanderConstructions and CATZeroSpaces, all on main. ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness are named as end goals. OptimalTransport, ExpanderGraphs and HarmonicMapsDictionary are named for comparison only."

## C03 — Status T1 is defined by "earlier sections", but 1.2 is T1 and its route uses the later section 1.3

The Conventions (lines 54–55) call a route T1 when it is complete from the libraries, the cited sections of other roadmaps "and earlier sections". The route of 1.2(b) uses 1.3(a), and the *Needs:* line of 1.2 (line 314) lists §1.3. There is no cycle, since 1.3 needs only 1.1, but a reader who schedules by status looks for the inputs of 1.2 before 1.2 and does not find them. Replacing "earlier sections" by "the sections its *Needs:* line cites" would make the definition match the text.

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| 1.1(a)–(b) γ_p, γ⁺_p | resampling Π; identity; swap S with f = (a,b), g = (b,a) | Π: E = Var, γ = 1; I: E = 0, γ = ∞; S: Var = d²/2, E = d², γ = 1/2; two maps: E⁺ = 0 < d²/2, γ⁺ = ∞ | holds | none |
| 1.1(c)(iii) KT gap | KT Definition 1.1 divided by m(∅) | left Σ π(x)π(y)d², right C·Σ π(x)Q(x,y)d²; λ = 1/C = 1/γ_2 | holds | none |
| 1.1(c)(iv) NS modulus | two-state chain, rates a, b | eigenvalues 1, 1 − a − b; gap σ = a + b ≤ 2; γ_2 = 1/σ; Λ² = 1/σ as NS remark | holds | none |
| 1.1(d) γ⁺ ∈ {0} ∪ [1, ∞] | constant maps a, b; K ≡ 0; V empty (Lean) | both sides K(a,b), so γ⁺ ≥ 1; K ≡ 0: 0; empty V: 0 ≤ product | holds | none |
| 1.1 transpositions Check | n = 3, f = (0,0,1) | P = 1/3 off-diagonal; Var = 4/9, E = 4/9; ratio 2/(n−1) = 1 | holds | none |
| 1.2(a) γ_2 = 1/gap (Lean) | 6-cycle walk; one state | lazy-cycle gap 1/4, γ = 4; energies 1/6 and 5/2 for walk and symmetrisation; one state 0 against ∞ | holds; `Nontrivial V` needed and present | none |
| 1.2(b) Hilbert = ℝ (Lean, any Q, π) | coordinate split; isometry t ↦ te | inequality linear in the weights whatever their signs; both directions give equality | holds | none |
| 1.2(d′) γ⁺ = 1/(1 − λ(A)) (Lean) | two states off-diagonal a; one state; K₅ | λ = abs(1 − 2a): γ⁺ = 1/(2a) for a ≤ 1/2, ∞ at a = 1; one state 1 = 1/(1 − 0); K₅ 4/3 against γ_2 = 4/5 | holds | none |
| 1.3(c) domination, laziness, completion | lazy swap; Q = S, Q′ = Π; 4-cycle with D = 5 | (I+S)/2 = Π: 2·½ = 1; γ⁺(S) = ∞ > ½·γ⁺(Π); 2/5 ≥ 1/4; m/(md+r) ≥ 1/(2d) iff md ≥ r | holds | none |
| 2.4(d) V* ≤ Var ≤ 4V*, 2V* ≤ Var in CN | star with k legs; equilateral triple; induction c ↦ (1+c)/2 | V* = 1, Var = 4(k−1)/k, G(r) = 1 + 2(k−2)r/k + r²; triple Var = V* = 2/3; e_k = (2^k − 1)ε | holds | none |
| 2.4 non-example | ℓ^∞ plane, a = (0,0), b = (2,0), z = (1,1) | left d(z,m)² = 1, right 1 − 1 = 0 | Check correct | none |
| 2.5(b) one round | f = (0,0,0,4), σ = (1 2 3 4) | f^σ = (0,0,2,2); Var 6 → 2; E = 8; 6 − 8/2 = 2 | equality | none |
| 2.6(b) random rounds (Lean) | transpositions n = 3; K < 1/2; t = 0 | Var after rounds 4/9, 1/9, 1/9, mean 2/9 = ½·4/9; K < 1/2: both sides 0 for odd t too | holds | none |
| 2.7(b) law L^t | 4 states, five weighted permutations, t = 3; swap; rotation of ℤ/3 | enumerated law equals rows of L³ exactly; lazy 1/4 ≤ 1/2, non-lazy bound 0; transposed kernel 0 < 1/4 | holds | none |
| 2.7(d) cost of consensus | route with K ≥ 1/2 | Jensen for −S_x, Lipschitz term ℓ·Var(f_t)^(1/2), then (1 − 1/(2K))^(t/2) | holds | none |
| 3.8 cycle Check | n = 3…8 | γ_2 = 2/3, 1, 1.447, 2, 2.656, 3.414 against (n−1)·n·2 = 12…112; MN14 (29) at κ = 1 is dn² | holds | none |
| 3.8(b)–(d) | route constants | (a+b+c)² ≤ 3(a²+b²+c²) gives 6D + 3D ≤ 6D + 4D; (12K+2)(2a+2b) + 8KD ≤ (24K+4)(2a+b+D); K = 100: 9,616 | holds | none |
| 3.9(a) stationarity Check | rows (0,1,0),(0,0,1),(0,0,1), π = (½, 1/10, 2/5) | E(Q) = 1/10, E(Q²) = 3/5 > 4/10 | Check correct | none |
| 3.9(c)(i)–(ii) ≤ 16 (Lean) | ℤ/3 rotation, n = 2, k = 6; swap | L² eigenvalue ω/4, real part −1/8, γ = 8/9; S_6 real part 63/64/6 = 21/128, γ = 128/107; exp(−3/2) = 0.223 < 1/4; 4K/k ≤ 1/2 | holds | none |
| 3.10(a)–(c) | MN14 Def. 1.4, Thm 1.7; MNB Defs 1.3–1.4, Thms 1.8, 1.10, Cor. 1.9 | constants (45C)², (cΓK)^p, (CΓ)^p(max{1, pγ⁺/t})^p as printed; CAT(0): Γ = K = 1 | holds | none |
| 3.10 completion paragraph | k, n → ∞ in the bound | right side → (d²/4 + d²/4)/2 − d²/4 = 0 | holds | C01 |
| 4.11(b) zig-zag (Lean) | three steps recomputed; K₅ ⓩ K₄; grid 101² | T_1 ≤ γ_S T_2 ≤ γ_S² E⁺; γ_Z = 9/(8 − √10) = 1.860 ≤ 3; max of f(a,b) − (1 − (1−a)(1−b)²) is 5.6·10⁻¹⁷ | holds | none |
| 4.11(c) energies | path P₃ with half-loops, swap S, d₂ = 1 | E⁺: zig-zag 25/18, B̃ 8/27, Ã 1/18, balanced 19/108; 19/18 < 25/18 < 95/54 (exact) | holds | none |
| 4.11(c) constants | path P₄ with half-loops, S with rows (2/3, 1/3) | λ: Z 0.772393, ⓑ 0.962324, ⓡ 0.961940; γ 4.3935, 26.5419, 26.2741; 6γ_Z = 26.3612; bounds 43.9353, 52.7223 | holds | none |
| 4.12(a) iteration (Lean) | t = 1; F_0; degrees | 𝒜_1 = I: γ⁺ = ∞; normAdj F_0 = normAdj G₀ so γ⁺ ≤ γ; degree t·d^(2(t−1)) ∈ [2, m]; 2Cγ²·max{1, 2Cγ²/t^ε} = 2Cγ² | holds | none |
| 4.12(b) CAT(0) hypothesis | 𝒜_t = I/t + ((t−1)/t)B_(t−1) | γ⁺ ≤ (t/(t−1))·c₀·max{1, γ⁺/(t−1)} ≤ 4c₀ max{1, γ⁺/t}; t ≥ 8c₀γ² | holds | none |
| Direction of P_μ | Mathlib permutation matrix; rotation of ℤ/3 | entry 1 iff j = σ i; P(0,1) = 1, P(1,0) = 0 | holds | none |
| Status T1 | 1.2 against 1.3 | 1.2(b) uses 1.3(a); 1.3 needs only 1.1 | no cycle; definition inexact | C03 |
| Description, dependency paragraph | roadmaps the README names | four suppliers on main; three end goals; three named for comparison, one of them open | text inexact | C02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ExpanderConstructions §1.1 | yes, main | yes | rotation maps, adjacency counts, normalised matrix |
| 1.1 | MarkovChainMixing §2.4 | yes, main | yes | spectral gap, for (c)(iv) |
| 1.2 | MarkovChainMixing §2.1 | yes, main | yes | transition matrix; singleton forms of stationarity, reversibility |
| 1.2 | MarkovChainMixing §2.4 | yes, main | yes | Dirichlet form with ½, gap as infimum, third item on two or more states |
| 1.2 | ExpanderConstructions §1.1 | yes, main | yes | involutive R, normalised matrix |
| 1.2 | ExpanderConstructions §1.2 | yes, main | yes | bound on sum-zero vectors, attainment |
| 1.3 | MarkovChainMixing §2.4 | yes, main | yes | comparison, its last item, named for comparison |
| 1.3 | CATZeroSpaces §6.1 | yes, main | yes | L² product of CAT(0) pseudometric spaces |
| 2.4 | CATZeroSpaces §1.1 | yes, main | yes | (ii) ⇒ (i) on complete pseudometric spaces, and its first step |
| 2.4 | CATZeroSpaces §3.2 | yes, main | yes | minimiser and variance inequality |
| 2.4 | CATZeroSpaces §3.4 | yes, main | yes | barycentre with open sets measurable |
| 3.8 | ComparisonOfMarkovChains §1.1 | yes, main | yes | flows, edge load with multiplicities and length |
| 3.8 | ComparisonOfMarkovChains §1.2 | yes, main | yes | route reused with distances; no stationarity assumed |
| 3.10 | CATZeroSpaces §3.2 | yes, main | yes | variance inequality gives 2-barycentric, K = 1 |
| 3.10 | CATZeroSpaces §3.4 | yes, main | yes | Lipschitz bound on a coupling gives W_1, Γ = 1 |
| 4.11 | ExpanderConstructions §1.1 | yes, main | yes | rotation maps, K₅ labelling |
| 4.11 | ExpanderConstructions §3.1 | yes, main | yes | zig-zag, matrix B̃ÃB̃, the function f, K₅ ⓩ K₄ value |
| 4.11 | ExpanderConstructions §3.2 | yes, main | yes | replacement on (V × P) × Option Q, matrix (Ã + D·B̃)/(D + 1) |
| 4.12 | ExpanderConstructions §1.1 | yes, main | yes | realisation of adjacency counts |
| 4.12 | ExpanderConstructions §3.1 | yes, main | yes | zig-zag product |

- Previous review: no finding to check; its three small corrections are unrepaired because the head is unchanged, and each was verified again (C01–C03).
- Source locators checked against the arXiv texts: 31 (MN14 19, MNB 8, NS 2, KT 2), each with the right number and printed page and supporting the statement as written; OAI26lib SAM/Gossip.lean (gossip_fixed, variance_gossip) matches what 2.5 says of it.
- Library declarations opened at the pins: 29 Tau Ceti names of the supplier contracts (all present in the files named; bodies read for `dirichletForm`, `spectralGap`, `IsCATZeroSpace`, `secondEigenvalue`) and 18 Mathlib names (all present; `PEquiv.toMatrix` read for the direction of the permutation matrix).
- Cross-roadmap citations resolved: 20 on main (table above); ContinuousRankLatticesAndFiltrationsPartII §1.2 and HarmonicMapsDictionary Layer 1 and §2.3 at their open heads.
- Automatic checks, rerun: dependency check `depcheck: 109 roadmaps, 493 edges, 0 problem(s)`, no UPWARD, CYCLE or moved line; section check `sections: 0 finding(s) against 61c175fedf8b`; no change outside the folder; no supplier gap; `core = true` with topic math.MG.
- Elaboration: `lake env lean` on Suggested.lean gives the 9 `sorry` warnings and nothing else. The file has no `variable` block; the 28 signatures were compared with the README. The one-tactic probe (rfl, simp, norm_num, infer_instance, positivity, le_rfl) closed none of the 9 theorems.
- Filed text: 12 sections compared; departures: none. 1.2(b)–(d′) hold for every nonempty V and contain the filed statements; (d′) and the completion paragraph of 3.10 are additions, both verified.
- Overlap check: read ExpanderConstructions, ComparisonOfMarkovChains, MarkovChainMixing (main), ExpanderWalksAndCodes, ExpanderCodes and ContinuousRankLatticesAndFiltrationsPartII; nothing shared except the dense criterion for Hadamard spaces, whose owner is ContinuousRankLatticesAndFiltrationsPartII §1.2 (C01). No Tau Ceti or other roadmap declaration states a Poincaré constant for metric targets, a CN midpoint map or a two-map constant.

Downstream use: 2.6(b) random rounds (Summary headline; compared by SamplingFromExpandingNets), 8 clauses: pseudometric X → Mathlib `PseudoMetricSpace`; midpoint map with (CN) → 2.4 `IsCNMidpoint`; probability μ on Sym(V) → Mathlib `Equiv.Perm`; P_μ → Conventions `permKernel`; Poincaré hypothesis → `pairEnergy`, `kernelEnergy`; run → `midpointRound`, `run`; 𝔼 → `runExpect`; V* → 2.4(d) `frechetVariance`.
Downstream use: 3.9(c)(i) lazy walks (Summary headline), 6 clauses: hypothesis of 2.6 → the same providers; L_μ → `lazyKernel`; Lⁿ → Mathlib matrix power; γ_2 → 1.1(a) `poincareConst`; inputs → 2.6(b), 2.7(c); exponential bounds → Mathlib `Real.one_sub_le_exp_neg`, `Real.add_one_le_exp`, `Real.exp_one_gt_d9`.
Downstream use: 4.11(b) zig-zag (Summary headline), 5 clauses: involutive R, S → ExpanderConstructions §1.1, `TauCeti.normAdj`; R ⓩ S → ExpanderConstructions §3.1, `TauCeti.zigZag`, `Equiv.Perm.normAdj_zigZag`; symmetric K ≥ 0 → 1.1(d); γ⁺ with uniform π → `twoMapPoincareConstKernel`, `uniform`; route → 1.1(b) alone.

Source independence: 20 passages compared with 5 sources (MN14, MNB, NS, KT, OAI26lib Gossip.lean), none shared beyond forced formulas and standard names; largest share MN14, 30 of 50 mentions of a source key; contents compared with MN14 §§1–9: independent (Layer 2 has no counterpart there; Layer 4 treats MN14 §8 before §4, as the need of 4.12 for 4.11 forces).
Research link: 3.10, 4.11 and 4.12 are the spectral calculus, product bounds and zig-zag iteration that Mendel and Naor (2014; 2013) use for super-expanders; 1.1(c) identifies the constants of Kondo–Toyoda and the Poincaré modulus Naor–Silberman (2011) use for random groups. Rests on the README and on MN14 §1, NS §4.
Scope: POSSIBLY OUT OF SCOPE — published mathematics: two of the Summary's four headlines, random midpoint rounds (2.6(b)) and the lazy-walk bound 16 (3.9(c)), are derived in the README and stated in no refereed source; the OpenAI collection has only flag-valued special forms with other constants, so decision 1 does not clearly cover them. A maintainer has since decided that this pull request is in scope. Field: metric geometry. Other headlines: MN14 (Publ. Math. IHÉS 119, 2014), MNB (Anal. Geom. Metr. Spaces 1), NS (Compositio Math. 147, 2011), venues read on the arXiv records.

## Not verifiable

- OAI26lib files other than SAM/Gossip.lean (SAM/Port, Mix, Walk, Decouple, Price, Hinge, Power; XTR/Current/Fall and Power): not among the texts available to this review; the README cites them for comparison only and no statement depends on them.
- Venues: read from the journal-reference fields of the arXiv records, not from the publishers' pages. The record of KT gives no journal reference, only the comment that it is to appear in Graphs and Combinatorics.

## Source issues

- **Error** in MN14 at Lemma 8.3, (263), with (266), p. 65–66: the source says the zig-zag energy is at most 3^(p−1)(d₂ + 1) times the replacement energy for every d₂; it should assume d₂ ≥ 2 (the two cloud sums are counted once in (266)); for d₂ = 1, p = 2 a six-vertex example gives the ratio 150/19 > 6; affects a stated result.
- **Error** in MN14 at Lemma 8.6, (267), and Corollary 8.7, p. 67: the source says the zig-zag energy, and γ⁺ of the balanced replacement product against the zig-zag product, carry the factor 2·3^(p−1); it should be 4·3^(p−1) by the same argument (10 suffices for p = 2); an eight-vertex example gives the ratio of constants 6.04 > 6; affects a stated result.

## For the human reviewers

- Scope: the README cites no refereed source for 2.6(b) or 3.9(c)(i)–(ii), two of the Summary's four headlines; OpenAI's EllipticRank/SAM files state flag-valued special forms with other constants. A maintainer has already decided that the pull request is in scope; recorded here as the fact stands.
