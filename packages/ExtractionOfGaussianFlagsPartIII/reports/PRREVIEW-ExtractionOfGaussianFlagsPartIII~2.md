# Review of ExtractionOfGaussianFlagsPartIII (pull request #9380 at 0371f12)
**Verdict:** accepted

**Summary.** Possibly out of scope: the every-object clauses 1.3(f), 1.6(e), 1.7(a) and 2.10(c) are carried by neither the collection's Lean development nor a refereed source. Apart from that, the roadmap is accepted with no finding: I recomputed every constant, Check and proof route, compared the fifteen sampled sections with the collection's declarations and the manuscript's pages, and resolved every supplier citation; all hold, and the one Lean statement elaborates, is true and is not padding. The head is the one the previous review read, so its two small corrections and its format note stand unrepaired; there are two small corrections and two format notes in all, none blocking. The humans have the scope of the four clauses and one licence question to decide.

## C01 — The description says every roadmap the README names that is not on main is a consumer, but five HyperfiniteLengthCategories roadmaps are prerequisites that are neither on main nor in an open pull request

A reader of the description cannot tell that this pull request waits for five roadmaps that the merge-order block cannot list. The dependency paragraph says: "Roadmaps on main are cited by name; everything else named in the README is a consumer, not a prerequisite." The head cites HyperfiniteLengthCategories and its Parts II, III, IV and VI as suppliers in the Conventions ("The suppliers' sections", line 21) and section by section in the Dependencies of both layers (lines 246 and 480), and none of them is on main or in an open pull request. The line on supplier additions ("nothing else in those folders changes") and the validation line, which reports that no path outside the roadmap's own folder is changed, also leave out that two theorems are appended to `TauCetiRoadmap/CATZeroSpaces/Suggested.lean`.

Text that would be right: "Prerequisites not yet on main or in an open pull request: HyperfiniteLengthCategories and its Parts II, III, IV and VI, cited in each layer's Dependencies. MetricPoincareInequalities and ArithmeticTensorProductFormulaPartV are compared only." and "Supplier addition: CATZeroSpaces §1.4 in its README, with its two declarations appended to its Suggested.lean."

## C02 — This pull request and #8409 both add a CATZeroSpaces §1.4, with different statements: the second to merge renumbers its addition and its citations

#8409 (ArithmeticTensorProductFormulaPartV) appends §1.4 "The averaged quadrilateral inequality" (translations of a finite abelian group, real values) at the end of CATZeroSpaces Layer 1; this pull request appends §1.4 "The averaged quadrilateral inequality for commuting permutations" at the same place. The second to merge renumbers its addition and its citations. The description's merge-order block puts #8409 first, so this pull request's section would become §1.5, and the citations of CATZeroSpaces §1.4 here would follow it: the Needs line and the Comparison of 1.3, the Dependencies of Layer 1, Scope and ownership, and the CATZeroSpaces supplier contract (whose clause numbers (iii) and (iv) exist only in this pull request's section). Clause (iv) of this section is #8409's statement over any linearly ordered field, as the Comparison of 1.3 already says.

## N01 — The Dependencies of Layer 2 (line 480) list ExtractionOfGaussianFlags §2.5 (no port) for 2.11, which the run theorem does not use; what 2.11 takes from that roadmap is the constant iterCap of its Conventions (rounds ≤ iterCap), the form in which the Dependencies of Layer 1 cite it for 1.5–1.7.

## N02 — The two theorems appended to `TauCetiRoadmap/CATZeroSpaces/Suggested.lean` stand after `end TauCetiRoadmap.CATZeroSpaces`, so `averaged_quadrilateral_of_commute` and `averaged_quadrilateral_prod_le_sum` are declared in the root namespace; writing the prefix in the name (`theorem TauCetiRoadmap.CATZeroSpaces.averaged_quadrilateral_of_commute …`) puts them in the roadmap's namespace without touching an existing line.

## Verified sound

Previous review (same head): it had no finding; its C01, C02 and N01 are raised again above as C01, C02 and N01, the head and the description being unchanged (not repaired, none blocking).

| statement | instances tried | values computed (each side) | result | change |
| --- | --- | --- | --- | --- |
| Conventions: Γ, sizes, ren | Γ(x,y,y,x); Γ(x,y,x,y) on const_0, const_1; cols·chunks; 3-cycle | 0; 4D = 4; β^100·2^60·β^1000 = 2^60·β^1100 = 2^60·ℓ; the 1 lands in column p(0) = 1, other reading 2 | holds | none |
| 1.1 sizes and room | Gen bound; n = ℓ; n = 2^20·ℓ | \|Gen\| ≤ 2^(2+cols²+cols+2·height) ≤ 2^(3·height); 2^40·s ≤ 2^42·β^1600 ≤ h = 2^60·β^1600; at 2^20·ℓ, 2^40·s > 2^60·β^1600 = h | holds | none |
| 1.2 witness | t = s and t = ⌊log₂\|J\|⌋+1; J = {a,b,c}, K = [4] | both cases give \|J\| ≤ 2^t ≤ 2\|J\|, as the port needs \|K\| = 2^t exactly; 1/3 ≤ 2·(1/4), fails without the 2 | holds | none |
| 1.3(a)–(e) | points 0,1,2 with (0 1), (1 2); swap on two points; quadGap at (i, gi, ghi, hi) | E(g) = E(h) = 2/3, E(gh) = 6/3 = 2 > 4/3, 2 ≤ 8/3; var Y = 0 = 1/2 − 1/2; sides E(g), E(h), E(g), E(h), diagonals E(gh), E(hg⁻¹) | holds | none |
| 1.3(f) | dim V = 4, x = z = const_0, y = const_1, w = const_(1−t) | ε = 2t; 4 − 4(1−t)² = 8t − 4t² > 4t for t < 1; (f) allows 10t; 2√D ≤ 1 + D | holds | none |
| 1.4 | E(ABA⁻¹); one bit; S = ∅ | 2(2E(A)+2E(B)) + 2E(A) = 6E(A)+4E(B); variance = e/2 = (0 + e)/2; res(0)·b = 0 = E(1) | holds | none |
| 1.5 | J = Bit, n = 1, f = [x_0 = j]; two transpositions on {0,1,2}; route of (b) | 1 against 1/2; rw(2): 2 ↦ 1 ↦ 0, left walk 2 ↦ 2 ↦ 1; Y_t(i) = Z_t(m_t i) gives Y_0 = X∘m_0 and the step at m_(t+1) i | holds | none |
| 1.6 (not sampled; used by 1.7) | step of (c); identity seeds; (e) | f(t+1, j) ≤ (f(t,j) + f(t, g(x_t) j))/2 + 2ε; var ≤ 4·var + 12·res(n)·ε; errors 2(1+D)ε and res(n)(1+D)ε | holds | none |
| 1.7 power law and (a) | one step; t = n; constant weight; n = 1 | 0.2 − 0.5 < 0 and 0.02 + 0.0084 ≤ 1; 21N·T(n) ≤ 2NW; 8/21 + 0.12 + 0.0012 = 0.502152 < 1; u ≡ N gives 4.1228W; (a): 2(1+D)ε·21N = 84W/10⁴ | holds | none |
| 1.8 charge | weights; three bills; walk cols^10 | a/2 + b/4 + c/4; 48p + 64·res(chunks)·p ≤ 200·res(chunks)·p; 800 ≤ res(cols)², 400 ≤ res(cols), 20000·2^60 ≤ 2^80; cols^10 gives 400r/res(cols)⁸ > δ | holds | none |
| 2.9 padding | 4 columns, S = {0}, T = {1}, p = (0 1); σ_T = 1 | pad_S = (x0,y1,y2,y3), pad_T∘act(ren p) = (y1,x0,y2,y3) = ren(p)pad_S; with σ_T = 1: (y0,x0,y2,y3), unreachable; g(i) ∉ S since σ_T(i) ≥ \|T\| ≥ \|S\| | holds | none |
| 2.10 | quadGap identity; (0,1,0,1), (0,0,1,1); w = const_(1+s) | 2e(x,y)+2e(w,z) − quadGap(x,y,z,w) = quadGap(x,y,w,z); 1 − 4/4 = 0 and 0 − 0 = 0; 2s+s² ≤ 3s+2s²+s³ at t = 1/s; (a): 2δ + 2·4·res\|Δ\|·2^80·r | holds | none |
| 2.11 (not sampled; N01) | off(rounds); blank identities | β³ + 2β³·β^50 = β³ + 2β^53 ≤ β^100; blank_(S∪L) = blank_S since L misses the deck, so the step reads Y_t(w, S∪L, z) | holds | N01 |
| 2.12 stability | t = rounds; (b), (c), (d) | res(rounds)·4φ = 4r/res(β)^950 ≤ δ; 2δ + δ; δ + δ; 2δ + 8·res\|T∖S\|·2^80·r + δ | holds | none |
| 2.13 drift | bill against the midpoint bound; (b); sum over Time | Γ(Y_j(S∪C∪L), Y_j(T∪C∪L), Y_j(T∪C∪R), Y_j(S∪C∪R)) is the Γ of 2.10; 2(3δ+8·…) twice = 12δ + 32·…; 4r/res(β)^46 + 16r/res(β)^1000 ≤ r/res(β)^45 | holds | none |
| 2.14 signal | (b), (c), (d); T = S | 2δ + 2(3δ + 2^83·…) = 8δ + 2^84·…; 0.092 + 0.02 = 0.112 < 1; (0.01 − 0.0006)/24 = 0.000392 ≥ 10⁻⁵; T = S gives 0 | holds | none |
| 2.15 moving blocks | {1,2,3}; (b); (c); non-run Y | (1 2) fixes 3; 2r/res(cols)² + 6r/res(cols)⁴ ≤ r/res(cols); 4/x^39 + 6/x^100 ≤ 1/x^38 for x ≥ 10; difference 1 against r/res(cols) < 1 | holds | none |
| 2.16(c) and Lean `exists_sample_abs_sub_tsum_le` | b = 10; one-sided sample; I empty; six one-tactic probes | 2nε² = n/(2b⁴) ≥ 5000 > log 2 + 10 ≈ 10.69; −1/2 ≤ 1/10 but 1/2 > 1/10; log 0 = 0 ≤ b and the support is nonempty; rfl, simp, norm_num, simp_all, positivity, infer_instance all fail | true, not padding | none |
| 2.16(a)–(b) | freeze on Π_K V | e(Y_i, Y_i′)/dim W = res\|K\|·avg_k e/res\|K\| = avg_k e, within η of avg_j e; K small at ledgerD and at G, as the closure of stacks under powers asks | holds | none |
| 2.17 raw cube | all six membership patterns of Rect; ({u,v},{v},∅,{u}); orthonormal cube; constants | (S∪A, T∪A, T∪B, S∪B) = (a,b,c,d) and T ∩ B = ∅ in each; S = {u}, A = {v}, T = B = ∅; gaps 0 and 8; r/10⁵ − δ ≥ r/10⁶, 13δ + 2^85·…, 3δ, 4δ, r/res(β)^38 + 6δ ≤ μ | holds | none |
| CATZeroSpaces §1.4 (addition) | unit square; D ≡ 1; sum at (x, gx, ghx, hx); induction of (iii) | E(g) = E(h) = 1, E(gh) = 2: equality in (ii), (iii); 2 ≤ 4 and E(1) = 1 > 0; E(gh) + E(hg⁻¹) ≤ 2E(g) + 2E(h); E(h₁·P) ≤ E(h₁) + E(P), k = 1 an equality | holds; both declarations elaborate | C02, N02 |

- Source locators checked against the text: OAI26lib, the declarations of the fifteen sampled sections opened in 28 files of the folder at the cited commit (statements of `power_law`, `Room`, `Room.witness`, `Charge`, `charge`, `split`, `cost_enflo`, `cost_sections`, `cost_shift`, `pad_relabel`, `pad_gate`, `pad_compare`, `stability`, `renamed`, `gated`, `nested`, `drift`, `pair_from`, `drift_avg`, `signal`, `Shape`, `collect_avg`, both `empirical`, `freeze`, `Print`, `Raw`, `raw` compared clause by clause); OAI26TSF, 7 locators (§13 p. 348; Theorem 13.5 p. 350, line 17455; Definition 13.10 p. 354; walk, truncation and matchings p. 356; costs, retirements and E(1) ≳ V/k p. 357; claims (1)–(2) p. 358; Euclidean model p. 359).
- Library declarations opened at the pin: Mathlib `Equiv.Perm.exists_extending_pair` (`Mathlib/Logic/Equiv/Fintype.lean`), `Nat.card_prod`, `Nat.card_fun`, `Fintype.card_finset`, `Nat.card_perm`, `Nat.factorial_le_pow`, `PMF`, `PMF.support`, `Finset.expect`, `Equiv.sum_comp`, each in the file the contracts name; the pinned Tau Ceti has no two-sided sampling statement (its finite Hoeffding files state tail counts and the moment bound only) and none of the hyperfinite carriers.
- Cross-roadmap citations resolved: SamplingFromExpandingNets §§1.1, 1.2, 1.6, 2.8, 2.9 (open head); ExtractionOfGaussianFlags Conventions, §§2.4, 2.5, 2.7(f), 2.8, 2.9(d), 3.12; ExtractionOfGaussianFlagsPartII §§1.2(d), 2.3, 4.15(c)–(d); ApproximateNashEquilibria §3.1 (main); CATZeroSpaces §§1.3, 1.4 (this head); MetricPoincareInequalities §§2.5(b), 2.6(b), 2.7(a), 3.9(c)(iv); ArithmeticTensorProductFormulaPartV §4.1(a); ExtractionOfGaussianFlagsPartIV (consumer, cites §§1.1, 1.4, 1.8, 2.9–2.11, 2.15–2.17 as the README says); the five HyperfiniteLengthCategories roadmaps against their designs on the board.
- Automatic checks, run again at this head: dependency check `depcheck: 168 roadmaps, 951 edges, 0 problem(s)`; section check `sections: 0 finding(s)`, with SamplingFromExpandingNets read at its open head; no check of the worker's list failed.
- Elaboration: `Suggested.lean` gives `sorry` as its only warning; the `#check @` type equals 2.16(c), with no section binder to lose; `TauCetiRoadmap/CATZeroSpaces/Suggested.lean` elaborates with `sorry` warnings only.
- Filed text: 17 sections compared; departures: none. The filed names Route, single, grain, walk, trail, span, Pair, weight, toll and steps are carried as Seeds, cflip, pflip, rw, smoothing, Col[a, b), Lengths, pot, fare and ℓ, each with the library's name beside it; the filed addition of §3 (board issue 42165) is CATZeroSpaces §1.4. Beyond the filed text: 1.3(f), 1.6(e), 1.7(a), 2.10(c), 2.16(c) as a target with its Lean statement, and the Checks.
- Supplier gaps: none; the one planned statement is written as CATZeroSpaces §1.4.
- Headlines: power law, charge theorem, raw cube theorem and the residue form of sampling are not statable at the pins (no carrier in either library or in a roadmap on main), as the module docstring says; the standard form of sampling is stated.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | SamplingFromExpandingNets §§1.1 and 1.2 | yes | yes | clocks with q = 2^L; decks |
| 1.2 | SamplingFromExpandingNets §§1.1 and 1.6 | yes | yes | Port asks \|J\|ₕ = 2^s exactly; the padding supplies it |
| 1.3 | SamplingFromExpandingNets §2.8 | yes | yes | display and (d) |
| 1.3 | CATZeroSpaces §1.4 | yes (this head) | yes, finite form | the route proves the residue form directly |
| 1.4 | (own sections only) | — | — | |
| 1.5 | SamplingFromExpandingNets §1.2 | yes | yes | cap, refreshing law, Bit average (b) |
| 1.5 | ExtractionOfGaussianFlags Conventions; ExtractionOfGaussianFlagsPartII §4.15 | yes | yes | iterCap; Gossip (c), no hypothesis on dim |
| 1.6 | SamplingFromExpandingNets §1.6; ExtractionOfGaussianFlagsPartII §§1.2 and 4.15 | yes | yes | edge (a); propagation (d) |
| 1.7 | SamplingFromExpandingNets §§1.1 and 1.6; ExtractionOfGaussianFlagsPartII §§1.2 and 4.15 | yes | yes | 1 ≺ d gives d ≥ 1000 |
| 1.8 | SamplingFromExpandingNets §§1.1, 1.2 and 1.6; ExtractionOfGaussianFlags §2.5; ExtractionOfGaussianFlagsPartII §4.15 | yes | yes | NoPort (c) gives the clock, dim V = 1 |
| 2.9 | SamplingFromExpandingNets §1.2 | yes | yes | balanced (a) |
| 2.10 | SamplingFromExpandingNets §2.8 | yes | yes | both inequalities of (a) |
| 2.11 | ExtractionOfGaussianFlags §2.5; ExtractionOfGaussianFlagsPartII §4.15 | yes | §2.5 not used | N01 |
| 2.12 | ExtractionOfGaussianFlagsPartII §1.2 | yes | yes | |
| 2.13 | SamplingFromExpandingNets §1.2 | yes | yes | write and the refreshing law |
| 2.14 | ExtractionOfGaussianFlagsPartII §1.2 | yes | yes | |
| 2.15 | (own sections and Mathlib only) | — | — | |
| 2.16 | SamplingFromExpandingNets §2.8; ApproximateNashEquilibria §3.1; ExtractionOfGaussianFlags §2.4 | yes | yes | (d); one-sided, values in [0, 1], strict log\|J\| < 2kε²; powers over types small at ledgerD and G (b) |
| 2.17 | SamplingFromExpandingNets §1.2; ExtractionOfGaussianFlags §§2.4 and 2.5; ExtractionOfGaussianFlagsPartII §4.15 | yes | yes | |
| all | HyperfiniteLengthCategories §§2.5, 3.6, 3.8, 4.9–4.12; HyperfiniteLengthCategoriesPartII §§1.1, 1.2, 2.6, 2.7, 3.8, 4.10–4.13, 5.14; HyperfiniteLengthCategoriesPartIII §§2.4, 3.9, 4.15, 4.17; HyperfiniteLengthCategoriesPartIV §§1.2–1.4; HyperfiniteLengthCategoriesPartVI §§3.10, 4.11, 4.13 | board designs | yes | clause letters agree: testable implies internally finite; Rect and pure as in §4.13(d)–(e); d² of a product is the sum, §4.11(b); dim of a product, §4.17(d) |

Downstream use: raw cube theorem 2.17(c) (README Summary; ExtractionOfGaussianFlagsPartIV §2.4(b)), 13 clauses: ledgerD ≤ G → ExtractionOfGaussianFlags Conventions; Gossip(V) → ExtractionOfGaussianFlagsPartII §4.15(c); NoPort(V) → ExtractionOfGaussianFlags §2.5(c); file → 1.8; Stack(V, W) → ExtractionOfGaussianFlags §2.4; cube, masks, vertices → 2.17, 2.9, 1.1(b); r, val, res → HyperfiniteLengthCategoriesPartII §2.6; dim W → HyperfiniteLengthCategoriesPartIII §3.9; legal → HyperfiniteLengthCategories §§4.9–4.12; within [0, 1] → HyperfiniteLengthCategoriesPartIV §§1.2–1.4; D, E, Γ, μ, β → Conventions; deck → 2.11; focused, local → 2.17; align, Rect → HyperfiniteLengthCategoriesPartVI §4.13(d)–(e). Not statable at the pins, as the docstring says.

Downstream use: charge theorem 1.8(b), 8 clauses: the three hypotheses as above; X on Vertex → 1.1(b); variance → SamplingFromExpandingNets §1.6(a); E_X → Conventions; ren, cflip → 1.4; align → HyperfiniteLengthCategoriesPartVI §4.13(e); res(cols) → Conventions; not ledgerD-tiny → HyperfiniteLengthCategoriesPartII §1.2(d).

Downstream use: residue sampling 2.16(a) (ExtractionOfGaussianFlagsPartIV, its section on freezing six-fold statistics), 8 clauses: g ≤ G → HyperfiniteLengthCategoriesPartII §1.2(c); testable I → HyperfiniteLengthCategories §3.8; internal probability → HyperfiniteLengthCategoriesPartII §4.10(b); E^R_P → HyperfiniteLengthCategoriesPartII §4.11(c); legal f → HyperfiniteLengthCategories §§4.9–4.12; small K → HyperfiniteLengthCategoriesPartII §2.7(d); avg → HyperfiniteLengthCategoriesPartII §4.12(d); its standard form 2.16(c) → Mathlib `PMF`, `Real.log`, `tsum`, stated in Lean.

Overlap check: read ExtractionOfGaussianFlags, ExtractionOfGaussianFlagsPartII, ExtractionOfGaussianFlagsPartIV, SamplingFromExpandingNets and SamplingFromExpandingNetsPartII; nothing shared. The first, second and fourth own what this roadmap cites; Part IV cites this roadmap's sections and restates none; SamplingFromExpandingNets owns the left-composed walk and exact-midpoint gossip, compared only; the masks of SamplingFromExpandingNetsPartII are predicates on labels, another object. Outside the lists, CATZeroSpaces §1.4 has two adders (C02).

Source independence: 34 passages compared with 2 sources (28 files of OAI26lib against the fifteen sampled sections; 6 passages of OAI26TSF against the Comparison lines), none shared beyond forced lists of hypotheses; largest share OAI26lib, 17 of 23 locator lines; contents compared with OAI26lib's Current and Kayak folders: the sections group its files in import order, which the Needs lines force (1.7 needs 1.2, 1.3, 1.6; 1.8 needs 1.1, 1.3, 1.4, 1.7; 2.12–2.17 each need their predecessors) and the filed text specifies, and they do not follow OAI26TSF §§13.2.2–13.2.4: independent.

Research link: the raw cube theorem is the first two steps of the collection's proof of OAI26TSF Theorem 13.5, extraction of Gaussian flags (OpenAI, 2026, p. 350), which that manuscript uses toward finiteness of Tate–Shafarevich groups; 2.16(c) is the two-sided form of the Lipton–Young sampling theorem of ApproximateNashEquilibria §3.1. Rests on the README's Summary and Scope and on OAI26TSF §13.

Scope: POSSIBLY OUT OF SCOPE — published mathematics: the every-object clauses 1.3(f), 1.6(e), 1.7(a) and 2.10(c), among them the Summary's form of the power law, are written for this roadmap; OAI26lib proves their dim V = 1 forms only (Current/Power.lean `power_law` and Current/Fall.lean `Trail` assume `V.dim = 1`) and no refereed source states them, so maintainers' decision 1 does not reach them. The rest meets decision 1: field mathematics; headlines carried by OAI26lib `power_law`, `charge`, `empirical`, `raw` (openai/math, unrefereed); no author matches CBirkbeck.

## Not verifiable

- That the collection's declarations have closed terms: the library was read as text at the cited commit, not built.
- The HyperfiniteLengthCategories citations were read against design-stage READMEs on the board; those roadmaps have no package or pull request yet, and their ids may still change.

## Source issues

- none

## For the human reviewers

- Scope: the every-object clauses 1.3(f), 1.6(e), 1.7(a), 2.10(c) (README Conventions, "Numbering" and "Statuses and sources") are this roadmap's own; OAI26lib Current/Power.lean `power_law` assumes `V.dim = 1`; no refereed source found. Same fact as the previous review reported.
- Licence: `exists_sample_abs_sub_tsum_le` (TauCetiRoadmap/ExtractionOfGaussianFlagsPartIII/Suggested.lean) has the hypotheses, the binder names `hb`, `hn`, `f` and the conclusion of OAI26lib Empirical.lean `empirical` (standard form), with `PMF` for `FProb`; repository openai/math, Apache-2.0 by the filed licence statement.
