<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44552#issuecomment-8024923893 -->
Red team round 1 pass b (claude) of f964ac8

Verdict: needs_changes

**Source independence:** 12 passages compared with 5 sources, none shared; largest share MN14, 30 of 68 locators; contents compared with MN14: independent (Layer 4 takes its §8 before its §4, Layer 2 has no counterpart in it, and its §§5–7 and 9 are not used).

**Research link:** 1.2 and 4.11(b) are (1), (2), (6) and Theorem 1.3 of Mendel and Naor (2014), the nonlinear spectral gaps behind super-expanders; 3.10 states their spectral calculus for barycentric spaces (Mendel and Naor, 2013); 1.1(c)(iv) is the Poincaré modulus of Naor and Silberman (2011). Rests on the README's sources, read at their locators.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments…") meets the published-mathematics test for headlines 2.6(b) and 3.9(c), carried in special forms by openai/math (EllipticRank/SAM, Mix and Power) only. Field: metric geometry and probability. Notions and headlines 1.2, 4.11(b): Mendel–Naor, Publ. Math. IHÉS 119 (2014), venue read on arXiv's record. No author match.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The last sentence of 1.2(c), that γ_2(P; ℝ) is the reciprocal spectral gap of (P + Pᵀ)/2, is false on one state, where the section says it holds.

   The opening of 1.2 (line 224) says that item (a) alone assumes at least two states and that "the
   other items hold for every nonempty V". The last sentence of (c) (lines 245–246) is an application
   of (a), and it fails exactly where (a) does. Take V with one state, P = (1) and π = u: every map
   has Var = 0, so γ_2(P; ℝ) = 0 (1.1(a), third API item), while (P + Pᵀ)/2 = (1) has the junk
   spectral gap 0 (MarkovChainMixing §2.4, Checks: "One state: … γ = 0"), whose reciprocal is ∞ by
   the convention of (a). So the sentence reads 0 = ∞. The README itself records this failure for (a)
   (lines 232–233); the filed text (§2, board issue 41528) did not have it, because it put the whole
   section under "at least two states". An implementer who states (c) for every nonempty V, as the section instructs, states
   a false theorem. The smallest repair: end the sentence with "when V has at least two states"
   (tested on the instance: the sentence then says nothing on one state; on two states with the swap
   it reads 1/2 = 1/2). The rest of (c), and (b), (d), (d′), do hold on one state (checked: on one
   state γ_2 = 0 on both sides of (b), and γ⁺_2 = 1 = 1/(1 − 0) in (d) and (d′)).

**Summary.** One finding (P2): a sentence of 1.2(c) is false on one state, where the section says
it holds. One small correction and three format notes, none blocking. Every other statement,
Check, locator, supplier citation and pinned declaration that I could open was recomputed or read
and found correct; the numerical Checks of 4.11 were recomputed independently.

Source independence: 12 passages compared with 5 sources, none shared; largest share MN14, 30 of 68 locators; contents compared with MN14: independent (Layer 4 takes its §8 before its §4, Layer 2 has no counterpart in it, and its §§5–7 and 9 are not used).

Research link: 1.2 and 4.11(b) are (1), (2), (6) and Theorem 1.3 of Mendel and Naor (2014), the nonlinear spectral gaps behind super-expanders; 3.10 states their spectral calculus for barycentric spaces (Mendel and Naor, 2013); 1.1(c)(iv) is the Poincaré modulus of Naor and Silberman (2011). Rests on the README's sources, read at their locators.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments…") meets the published-mathematics test for headlines 2.6(b) and 3.9(c), carried in special forms by openai/math (EllipticRank/SAM, Mix and Power) only. Field: metric geometry and probability. Notions and headlines 1.2, 4.11(b): Mendel–Naor, Publ. Math. IHÉS 119 (2014), venue read on arXiv's record. No author match.

## C01 — The hypotheses of 1.2(b) on Q and π are not used by its statement or its route.

The equality γ_2(Q, π; H) = γ_2(Q, π; ℝ) holds for every real matrix Q and every real vector π:
the route (coordinates in an orthonormal basis of the span of the values, and the isometry
t ↦ t·e) uses neither stochasticity, nor positivity, nor Σ π = 1. In `Suggested.lean` the theorem
`poincareConst_innerProductSpace_eq_real` carries `hQ`, `hπ` and `hπ1`. They are the standing
conventions of the roadmap and do no harm; the author may keep them as such, or drop them so that
the statement can be applied to the unnormalised sums of the sources.

## N01 — Bare section numbers of other roadmaps in "Scope and ownership" coincide with this roadmap's own.

In the list "Left to other roadmaps" (lines 1072–1096) the sections of MarkovChainMixing,
ComparisonOfMarkovChains, ExpanderConstructions and CATZeroSpaces are written "(1.1)", "(1.2)",
"(1.3)", "(2.4)", "(3.2)", "(3.4)", and this roadmap has sections with each of these numbers. A
sign and the name ("ComparisonOfMarkovChains §1.2") would remove the ambiguity; the `*Needs:*`
lines and the Dependencies paragraphs already write it so.

## N02 — The `*Needs:*` line of 4.11 lists §1.2 without saying that only the Checks use it.

The Dependencies paragraph of Layer 4 says "1.2 (in its Checks)"; the `*Needs:*` line (line 972)
could say the same.

## N03 — The reference [MNB] gives no year.

The other three articles carry their year in the References; this entry has the volume and the
pages only.

## Verified sound

Counts: 28 declarations of `Suggested.lean` read (19 definitions, 9 theorems), each compared with
its README statement and with its elaborated type (no Lean was run in this pass; no binder is
lost, and each generality equals the README's); 12 sections read in full, with the Conventions;
41 source locators verified in the texts; 34 of 37 Checks recomputed (the three others are under
"Not verifiable" or were checked by their closed formula); 18 supplier citations checked; 49
pinned declarations opened (all present under the stated names and files).

Headline theorems (Summary): real and Hilbert targets (1.2(a), (b)), random midpoint rounds
(2.6(b)), lazy walks (3.9(c)(i), (ii)), zig-zag sub-multiplicativity (4.11(b)). All four are
stated in `Suggested.lean`, together with 1.2(d′), 3.10(b) and 4.12(a). No headline is absent, none
goes through a stand-in, and no declaration is padding: every definition is used by a stated
theorem, and no theorem follows from the library in one step.

The adversarial pass, one row per statement (values computed by me):

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| 1.1(a), `poincareConst` | one state; X a point; identity kernel on 2 states; resampling Π | 0; 0; Var = d²/2 against E = 0, so ∞; E = Var, so 1 | true | none |
| 1.1(b), (d), `twoMapPoincareConst(Kernel)` | constant maps a, b; swap S with g = (b, a); K ≡ 0 | K(a, b) ≤ γ·K(a, b), so γ⁺ ≥ 1; left d²/2, right 0, so ∞; 0 | true | none |
| 1.1(c)(iii) | KT Definition 1.1 | both sides × Σ m: Σ m(x)m(y)d²/Σm and Σ m(x, y)d² | agrees with KT | none |
| 1.1(c)(iv) | NS Definition 4.3; two-state chain a + b = σ | gap σ, γ_2 = 1/σ, Λ = σ^(−1/2) | agrees with NS | none |
| 1.1 Checks | transpositions, n = 3, f = (0, 0, 1) | Var = 4/9, E = 4/9, γ_2 = 1 = (n − 1)/2 | true | none |
| 1.2(a), `poincareConst_real_eq_inv_spectralGap` | one state; identity on 2 states; 2-state A with off-diagonal a | 0 against ∞ (excluded by `Nontrivial`); ∞ = 1/0; 1/(2a) both sides | true as typed | none |
| 1.2(b), `poincareConst_innerProductSpace_eq_real` | one state; H = ℝ | 0 = 0; identity | true (hypotheses unused, C01) | none |
| 1.2(c) | 6-cycle walk, indicator and f(x) = x; one state | 1/6 and 1/6; 5/2 and 5/2; last sentence 0 against ∞ | last sentence false on one state | R01 |
| 1.2(d), (d′), `twoMapPoincareConst_eq_inv_one_sub` | one state; swap; 2-state a; K₅ | 1 = 1/(1 − 0); ∞ = 1/0; 1/(1 − \|1 − 2a\|); 4/3 | true | none |
| 1.3(a)–(c) | lazy swap; Q = S, Q′ = Π for γ⁺; 4-cycle, D = 5 | 2·(1/2) = 1; ∞ ≤ 1/2 fails as the Check says; 2/5 ≥ 1/4 | true | none |
| 2.4, `IsCNMidpoint`, `frechetVariance` | ℝ, f = (0, 0, 1); star with k legs; three points at distance 1; ℓ^∞ plane | V* = 2/9, Var = 4/9; V* = 1, Var = 4(k − 1)/k, G(r) = 1 + 2(k − 2)r/k + r²; Var = V* = 2/3; (CN) reads 1 ≤ 0 | true; wrong models excluded | none |
| 2.4(d), 2V* ≤ Var | the iteration c ↦ (1 + c)/2, e ↦ 2e + ε | c_k = 1 − 2^(−k), e_k = (2^k − 1)ε | route correct | none |
| 2.5(a)–(d) | f = (0, 0, 0, 4), σ = (1 2 3 4); two states | f^σ = (0, 0, 2, 2), Var 6 → 2, E = 8; Var 1/2 → 0, E = 1 | equalities in ℝ | none |
| 2.6(b), `expect_pairEnergy_run_le` | transpositions on 3 points; swap with K = 1/2; K < 1/2 | mean (4/9 + 1/9 + 1/9)/3 = 2/9 = (1/2)(4/9); rate 0; both sides 0 | true, also for the sign of (1 − 1/(2K))^t | none |
| 2.7(a)–(d) | swap, φ = y², f = (0, 1); ℤ/3 rotation at state 1 | 1/4 ≤ 1/2 (lazy), 1/4 > 0 (not lazy); 1/4 ≤ 1/2, transposed kernel gives 0 | laziness and direction pinned | none |
| 3.8(a)–(d) | n-cycles, n = 3..8; K = 100 in (d) | 0.667, 1, 1.447, 2, 2.656, 3.414 against 12, …, 112; (12K + 2)(2a + 2b) + 8KD ≤ (24K + 4)(2a + b + D), 9,616 | true | none |
| 3.9(a) | Q with rows (0,1,0),(0,0,1),(0,0,1), π = (1/2, 1/10, 2/5) | E(Q) = 1/10, E(Q²) = 3/5 > 4/10 | stationarity needed, as stated | none |
| 3.9(c), the two `…_le_sixteen` theorems | swap; ℤ/3 rotation | γ_2(S_k) = k/(k − 1); K = 2/3, real parts 1, 1/4, −1/8, −1/8, −1/32, 1/64 sum to 63/64, so 21/128 and 128/107; γ_2(L²) = 8/9 | true; exp(−3/2) = 0.223 < 1/4 | none |
| 3.10(a)–(c), `exists_…_of_catZero` | MN14 Definition 1.4, Theorem 1.7; MNB Definitions 1.3–1.4, Theorems 1.8, 1.10, Corollary 1.9 | constants (45C)², (cΓK)^p, (CΓ)^p(max{1, pγ/t})^p as printed | agrees with the sources | none |
| 4.11(b), `…_zigZag_le` | the three steps of the route, re-derived; K₅ ⓩ K₄ | T_1, T_2 and the change of variables (v, c) = R(w, c′) check; λ = 0.462475 = (1 + √10)/9, γ_Z = 1.8604 ≤ 3 | true | none |
| 4.11(c) | 3-vertex path, d_2 = 1; 4-vertex path with 3-port cloud | 25/18, 8/27, 1/18, 19/108; λ = 0.772393, 0.962324, 0.961940, γ⁺ = 4.3935, 26.5419, 26.2741, 6γ_Z = 26.3612 | Checks exact; bounds hold | none |
| 4.11 Check on `zigZagBound` | grid of hundredths | least value of 1 − f(a, b) − (1 − a)(1 − b)² is 0 | true | none |
| 4.12(a), (b), `…_iterate_le`, `cesaroCount`, `completionCount` | degrees for d = t = 2; t = 1 | row sums t·d^(2(t−1)) = 8 and m; γ⁺(I) = ∞; 2Cγ²·max{1, 2Cγ²/t^ε} = 2Cγ² | true; natural subtractions safe (s < t, t ≥ 2) | none |

Supplier citations of the sections (all four suppliers are on main):

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | ExpanderConstructions §1.1 | yes | yes | rotation maps, `normAdj` symmetric and doubly stochastic |
| 1.1 | MarkovChainMixing §2.4 | yes | yes | spectral gap, for (c)(iv) |
| 1.2 | MarkovChainMixing §2.1 | yes | yes | transition matrix, singleton forms |
| 1.2 | MarkovChainMixing §2.4 | yes | yes | Dirichlet form with the factor 1/2, gap with junk value 0, third item |
| 1.2 | ExpanderConstructions §1.1 | yes | yes | |
| 1.2 | ExpanderConstructions §1.2 | yes | yes | bound on vectors of sum 0 and its attainment |
| 1.3 | MarkovChainMixing §2.4 | yes | yes | last item, compared only |
| 1.3 | CATZeroSpaces §6.1 | yes | yes | L² products |
| 2.4 | CATZeroSpaces §1.1 | yes | yes | stated for complete pseudometric spaces, as used |
| 2.4 | CATZeroSpaces §3.2 | yes | yes | minimisers and the variance inequality |
| 2.4 | CATZeroSpaces §3.4 | yes | yes | first statement |
| 3.8 | ComparisonOfMarkovChains §1.1 | yes | yes | flows and edge loads with multiplicities |
| 3.8 | ComparisonOfMarkovChains §1.2 | yes | yes | no stationarity assumed, as used |
| 3.10 | CATZeroSpaces §§3.2 and 3.4 | yes | yes | Lipschitz bound for finite weighted sums |
| 4.11 | ExpanderConstructions §1.1 | yes | yes | |
| 4.11 | ExpanderConstructions §3.1 | yes | yes | B̃ÃB̃ in its Route; the K₅ ⓩ K₄ value in its Checks |
| 4.11 | ExpanderConstructions §3.2 | yes | yes | (Ã + D·B̃)/(D + 1) |
| 4.12 | ExpanderConstructions §§1.1 and 3.1 | yes | yes | realisation of counts; zig-zag |

Ownership: searched main and the open heads by object (nonlinear spectral gap, Markov cotype,
derandomized square, balanced replacement, Fréchet variance, CN midpoint, gossip, Markov type):
no second owner. The consumers named (SamplingFromExpandingNets and its Part II,
ExtractionOfGaussianFlags and its Part III) are packages on the board at the target stage, whose
filed texts compare with these sections. The package adds nothing to a supplier and declares no gap.

Dependency check, output: `depcheck: 110 roadmaps, 501 edges, 0 problem(s)`.

Section check, output: `sections: 0 finding(s) against 14af52f3e018 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.

Policy: the pull request changes only the package folder; no `set_option`, no `lemma`, no
pull-request number, no machine path, no sorry'd data in the README or `Suggested.lean`.

Filed text: 12 sections compared (and the conventions, the scope and the sources); departures: none. The widening of filed §2 from "at least two states" to every nonempty V is where R01 arises; the filed Checks by random sampling are replaced by exact instances, and the collection's line numbers by declaration names.

## Not verifiable

- The declarations of the collection's library other than those of SAM/Gossip.lean (Port, Mix,
  Walk, Decouple, Price, Hinge, Power, and XTR/Current/Fall and Power): only Gossip.lean is in the
  sources cache, and the service refused the other files' host. `gossip_fixed` and
  `variance_gossip` were read (OAI26lib lines 98–122) and say what 2.5 reports. No statement of the
  roadmap depends on the others.
- The journal numbering of MN14, MNB and NS, and the venue of KT: the arXiv versions cited were
  read; their first pages print no venue.
- "Exact on the grid of tenths of [0, 3] for k ≤ 5" in the star Check of 2.4: the closed formula
  was verified instead. The enumeration of the second Check of 2.7 (|V| = 4, t = 3, five
  permutations) was not repeated; the induction of the route was checked.
- MN14 Theorem 1.13 (V), whose printed proof rests on Corollary 8.7 (see Source issues): the README
  neither states nor uses it, and proves min(γ_R(8γ_S + 2), 10γ_Z) instead; whether (V) itself
  holds was not decided.

## Source issues

- **Error** in MN14 at Lemma 8.3, (263), p. 65: the source says the zig-zag energy is at most 3^(p−1)(d_2 + 1) times the replacement energy for all degrees; it should be assumed that d_2 ≥ 2 (for p = 2, d_2 = 1 the energies are 25/18 and 19/108); affects a stated result.
- **Error** in MN14 at Lemma 8.6, (267), and Corollary 8.7, p. 67: the source says the balanced replacement constant is at most 2·3^(p−1) times the zig-zag one; it should be a larger factor (10 holds for p = 2; an instance has 26.5419 against 6·4.3935); affects a stated result.

## For the human reviewers

- Licence: the collection's repository (openai/math) is cited as Apache License 2.0, machine-written and not refereed; I read one file of it (SAM/Gossip.lean) in the cache and did not open its LICENSE. The README copies no code from it.
- Licence: KT (arXiv:1308.4493v2) is cited from arXiv only, its venue unverified; it carries one instance, 1.1(c)(iii), and a comparison in 3.8, no headline.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "f964ac8ef8c658823b9d3b434a72f3ef15338b4a", "job": "RT-MetricPoincareInequalities~1b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-l"} -->
