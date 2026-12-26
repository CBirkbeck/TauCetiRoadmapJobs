# Review of ExtractionOfGaussianFlagsPartIII (pull request #9380 at 0371f12)
**Verdict:** accepted

**Summary.** Possibly out of scope: four every-object clauses (1.3(f), 1.6(e), 1.7(a), 2.10(c)) are the roadmap's own generalisations, carried by neither the collection's Lean development nor a refereed source. Apart from that, the roadmap is accepted with no finding. I recomputed the constants, Checks and proof routes and they hold. The fifteen sampled sections match the collection's Lean declarations and the manuscript's printed pages, and the one Lean statement elaborates and is true. There are two small corrections (the description's paragraph on dependencies, and CATZeroSpaces §1.4 being added by #8409 as well) and one format note. The humans have two things to decide: whether the four clauses are in scope, and the licence question for a Lean statement modelled on the collection's.

## C01 — The description says every roadmap the README names that is not on main is a consumer, but the HyperfiniteLengthCategories suppliers are prerequisites that are neither on main nor in an open pull request

A reader of the description cannot tell that this pull request has to wait for five roadmaps that have no pull request yet. The dependency paragraph says: "Roadmaps on main are cited by name; everything else named in the README is a consumer, not a prerequisite." The head cites HyperfiniteLengthCategories and its Parts II, III, IV and VI in its Conventions (README lines 21–22) and section by section in the Dependencies of both layers (lines 246 and 480). None of them is on main or in an open pull request, so the merge-order block cannot list them. Two other sentences of the description leave out the two theorems that the change appends to `TauCetiRoadmap/CATZeroSpaces/Suggested.lean`: the supplier-additions line says "nothing else in those folders changes", and the validation line says that no file outside the roadmap folder changes, although that supplier file does.

Wording that would be correct: "Prerequisites not yet on main or in an open pull request: HyperfiniteLengthCategories and its Parts II, III, IV and VI, cited in each layer's Dependencies. MetricPoincareInequalities and ArithmeticTensorProductFormulaPartV are compared only." For the supplier addition: "Supplier addition: CATZeroSpaces §1.4 in its README, with its two declarations appended to its Suggested.lean."

## C02 — This pull request and #8409 both add a CATZeroSpaces §1.4, with different statements; whichever merges second renumbers its addition and its citations

#8409 (ArithmeticTensorProductFormulaPartV) appends §1.4 "The averaged quadrilateral inequality" to CATZeroSpaces Layer 1 (translations of a finite abelian group, real values). This pull request appends §1.4 "The averaged quadrilateral inequality for commuting permutations" at the same place. Whichever merges second renumbers its addition and its citations. The merge-order block puts #8409 first, so this pull request would be the one to move its section to §1.5. It would then also update its citations of CATZeroSpaces §1.4: the Needs line and Comparison of 1.3, the Dependencies of Layer 1, Scope and ownership, and the CATZeroSpaces supplier contract. As the Comparison of 1.3 says, clause (iv) of this section states #8409's §1.4 over any linearly ordered field.

## N01 — The Dependencies of Layer 2 (line 480) list ExtractionOfGaussianFlags §2.5 (no port) for 2.11, which the run theorem does not use; what it takes from that roadmap is the constant iterCap of its Conventions (rounds ≤ iterCap), which Layer 1's Dependencies cite for 1.5–1.7 in that form.

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
| --- | --- | --- | --- | --- |
| 1.1 sizes, room | n = ℓ; n = 2^20·ℓ; Gen bound | h = 2^60β^1600 ≥ 2^40·s ≤ 2^42β^1600; at 2^20ℓ: 2^40·s > 2^60β^1600 = h, Room fails; Gen ≤ 2^(2+cols²+cols+2height) ≤ 2^(3height) | holds | none |
| 1.2 witness | J = {a,b,c}, π : [4] → J; both cases of t | avg_J 1_b = 1/3 ≤ 2·(1/4) = 1/2, fails without the 2; t = s forces \|J\| = 2^s | holds | none |
| 1.3(a)–(e) | 0,1,2 under (0 1), (1 2); swap of two points | E(g) = E(h) = 2/3, E(gh) = 2 > 4/3, second claim 2 ≤ 8/3; var Y = 0 = 1/2 − 1/2 | holds | none |
| 1.3(f) | dim V = 4, x = z = const_0, y = const_1, w = const_(1−t) | e(x,y) − e(z,w) = 8t − 4t² > 4t = 2ε; (f) allows 10t; 2√D ≤ 1 + D | holds | none |
| 1.4 | \|U\| = \|R\| = 1; S = ∅; (a) | variance = e/2 = avg_a E(flip a); bound res(0)·b = 0 = E(1); 2(2E(A)+2E(B)) + 2E(A) = 6E(A) + 4E(B) | holds | none |
| 1.5 | J = Bit, n = 1, f = [x_0 = j]; two transpositions on {0,1,2} | without the truncation hypothesis: 1 vs 1/2; rw(2): 2 ↦ 0, left walk: 2 ↦ 1 | holds | none |
| 1.6 | identity seeds; step of (c) | (b): var ≤ var + 4ε; (d): var ≤ 4var + 12res(n)ε; f(t+1) ≤ (f(t,j) + f(t,gj))/2 + 2ε, propagation a = 0, r = 2ε | holds | none |
| 1.7 power law | n = 1; constant weight; every object | 8/21 + 6/50 + 12/10⁴ = 0.502152 < 1; u ≡ N gives 4.1228W; u(1) = 21; (a): 2(1+dim V)ε·21N = 84W/10⁴ | holds | none |
| 1.8 charge | p = 100r/res(cols)^10; walk cols^10 | 8p ≤ r/res(cols)^8 iff res(cols)² ≥ 800; 20000·2^60 ≤ 2^80; cols^10 walk gives 400r/res(cols)^8 > gate bound | holds | none |
| 2.9 padding | 4 columns, S = {0}, T = {1}, p = (0 1) | pad_S = (x0,y1,y2,y3); pad_T(ren p·x, y) = (y1,x0,y2,y3) = ren(p)pad_S; σ_T = 1 gives unreachable (y0,x0,y2,y3) | holds | none |
| 2.10 midpoint, soft | (0,1,0,1); (0,0,1,1); w = const_(1+s) | right sides 1 − 4/4 = 0 and 0 = D(a,b); \|Δ\| = 2s+s² ≤ 3s+2s²+s³ at t = 1/s; (c) at dim V = 1 gives 4ε | holds | none |
| 2.11 runs | off(rounds); w_t = (0,0) | β³ + 2β^53 ≤ β^100, 2β^53 columns used; empty blocks give d(Y_(t+1), Y_t) ≤ φ | holds | N01 |
| 2.12 stability | t = rounds | res(rounds)·4φ = 4r/res(β)^950 ≤ δ = r/res(β)^800; error δ per round would give 4res(β)^50·δ | holds | none |
| 2.13 drift | sum over Time | pot(0) ≤ 12δ + 2^85res(β)³r ≤ res(β)^4r; avg A ≤ 4r/res(β)^46 + 16r/res(β)^1000 ≤ r/res(β)^45 | holds | none |
| 2.14 signal | (c), (d); T = S | 0.092 + 0.02 = 0.112 < 1 contradicts variance = res(cols)r; (0.01 − 0.0006)/24 = 0.000392 ≥ 10^−5; T = S gives 0 | holds | none |
| 2.15 moving blocks | {1,2,3}, A = {1}, L = {2}; non-run Y; x = res β = 10 | (1 2) works; difference 1 vs r/res(cols) < 1; 4/x^39 + 6/x^100 ≤ 1/x^38 | holds | none |
| 2.16(c) sampling | b = 10; one-sided sample all 1s; \|I\| = 0 | 2nε² ≥ 5000 > log 2 + 10 ≈ 10.69; E − mean = −1/2 ≤ 1/10 but mean − E = 1/2; log 0 = 0 ≤ b, trivial | holds | none |
| 2.17 raw cube | Rect({u,v},{v},∅,{u}); all six Rect membership patterns; orthonormal cube | shape S = {u}, A = {v} recovers the masks; (S∪A, T∪A, T∪B, S∪B) = (a,b,c,d) in all six; gaps 0 vs 8 | holds | none |
| Lean `exists_sample_abs_sub_tsum_le` | `#check`; one-tactic probe; tsum | binders equal 2.16(c); rfl\|simp\|norm_num\|aesop\|infer_instance leaves the goal; finite support makes tsum a finite sum | true, not padding | none |
| Conventions Γ, ren | Γ(x,y,y,x), Γ(x,y,x,y); 3-cycle | 0 and 4D = 4 for const_0, const_1; column 0 ↦ 1 (other reading 2) | holds | none |
| CATZeroSpaces §1.4 (cited at 1.3) | h² = 1; D ≡ 1 | (ii) gives 2E(gh) ≤ 2E(g) + 2E(h); empty product E(1) = 1 > 0 needs D(x,x) = 0 | holds | C02 |

- Source locators checked: OAI26lib, all 17 section locators (every named declaration found in the 30 files), with the statements of the 16 sections from 1.2 to 2.17 compared clause by clause; OAI26TSF, 7 locators (§13 p. 348, Thm 13.5 p. 350, §13.2.2 with Def 13.10 pp. 354–356, p. 356, §13.2.3 p. 357, §13.2.4 pp. 358–359), printed pages read from running heads.
- Mathlib declarations opened at the pin: `Equiv.Perm.exists_extending_pair`, `Nat.card_prod`, `Nat.card_fun`, `Fintype.card_finset`, `Nat.card_perm`, `Nat.factorial_le_pow`, `PMF`, `PMF.support`, `Real.log`, each in the file the contracts name. The pinned Tau Ceti has none of the hyperfinite carriers, and no two-sided sampling statement (its Hoeffding files are weaker).
- Cross-roadmap citations resolved: SamplingFromExpandingNets §§1.1, 1.2, 1.6, 2.8, 2.9 (at the head of #9158); ExtractionOfGaussianFlags Conventions, §§2.4, 2.5, 2.7(f), 2.8 (#9330); ExtractionOfGaussianFlagsPartII §§1.2(d), 4.15(c)–(d) (#9329); ApproximateNashEquilibria §3.1 (main); CATZeroSpaces §1.4 (this head); MetricPoincareInequalities §§2.5–2.7, 3.9(c)(iv) (#8467); ArithmeticTensorProductFormulaPartV §4.1(a) (#8409); HyperfiniteLengthCategories family sections, checked against their design READMEs on the board.
- Automatic checks, run by me at this head: the gate reports OK with every counter at 0; dependency check `depcheck: 167 roadmaps, 944 edges, 0 problem(s)`; section check `sections: 0 finding(s) against 2db788d5db68`.
- Elaboration: `lake env lean` on Suggested.lean gives only the `sorry` warning; the `#check @` type matches 2.16(c); no section binders.
- Filed text: 17 sections compared; departures: none. Beyond the filed text: 1.3(f), 1.6(e), 1.7(a) and 2.10(c) (verified above), 2.16(c) as its own target with its Lean statement, and the Checks.
- Supplier gaps: none (the planned CATZeroSpaces statement is written as §1.4).

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | SamplingFromExpandingNets §§1.1, 1.2 | yes | yes | clocks; decks |
| 1.1 | HyperfiniteLengthCategories §§2.5, 3.6, 3.8 | board design | yes | transfer; \|·\|ₕ; testable |
| 1.1 | HyperfiniteLengthCategoriesPartII §§1.2, 4.12, 5.14 | board design | yes | 1.2(e); 5.14(a), (c), (d) |
| 1.1 | HyperfiniteLengthCategoriesPartVI §4.13 | board design | yes | packets, tapes (e) |
| 1.2 | SamplingFromExpandingNets §§1.1, 1.6 | yes | yes | Port needs \|J\| = 2^s; padding supplies it |
| 1.2 | HyperfiniteLengthCategoriesPartII §§1.1, 2.7, 4.12 | board design | yes | ≤ₐ preorder; lifts; averages |
| 1.3 | SamplingFromExpandingNets §2.8 | yes | yes | display and (d) |
| 1.3 | CATZeroSpaces §1.4 | this head | finite form | 1.3 proves the residue form by the same route |
| 1.3 | HyperfiniteLengthCategoriesPartII §§2.6, 4.12, 4.13 | board design | yes | √ in 2.6(c); exact telescoping 4.13(d) |
| 1.3 | HyperfiniteLengthCategoriesPartVI §§3.10, 4.13 | board design | yes | (a)–(c) |
| 1.4 | HyperfiniteLengthCategoriesPartII §4.12 | board design | yes | sums (b)–(c) |
| 1.5 | SamplingFromExpandingNets §1.2 | yes | yes | cap and refreshing law (b) |
| 1.5 | ExtractionOfGaussianFlags Conventions | yes | yes | iterCap |
| 1.5 | ExtractionOfGaussianFlagsPartII §4.15 | yes | yes | Gossip (c) |
| 1.6 | SamplingFromExpandingNets §1.6 | yes | yes | edge (a) |
| 1.6 | ExtractionOfGaussianFlagsPartII §§1.2, 4.15 | yes | yes | propagation (d) |
| 1.7 | SamplingFromExpandingNets §§1.1, 1.6 | yes | yes | 1 ≺ d gives d ≥ 1000 |
| 1.7 | ExtractionOfGaussianFlagsPartII §§1.2, 4.15 | yes | yes | |
| 1.8 | SamplingFromExpandingNets §§1.1, 1.2, 1.6 | yes | yes | |
| 1.8 | ExtractionOfGaussianFlags §2.5 | yes | yes | NoPort (c) |
| 2.9 | SamplingFromExpandingNets §1.2 | yes | yes | balanced (a) |
| 2.10 | SamplingFromExpandingNets §2.8 | yes | yes | both inequalities of (a) |
| 2.11 | ExtractionOfGaussianFlags §2.5 | yes | not used | N01 |
| 2.11 | ExtractionOfGaussianFlagsPartII §4.15 | yes | yes | |
| 2.12 | ExtractionOfGaussianFlagsPartII §1.2 | yes | yes | |
| 2.13 | SamplingFromExpandingNets §1.2 | yes | yes | refresh over coins and streams |
| 2.14 | ExtractionOfGaussianFlagsPartII §1.2 | yes | yes | |
| 2.16 | SamplingFromExpandingNets §2.8 | yes | yes | (d) |
| 2.16 | ApproximateNashEquilibria §3.1 | yes | yes | one-sided, values in [0, 1]; two signs give (c) |
| 2.16 | ExtractionOfGaussianFlags §2.4 | yes | yes | powers (b) |
| 2.16 | HyperfiniteLengthCategoriesPartIII §4.17; HyperfiniteLengthCategoriesPartVI §4.11 | board design | yes | dim Π = Σ dim (d); d² additive (b) |
| 2.17 | SamplingFromExpandingNets §1.2 | yes | yes | |
| 2.17 | ExtractionOfGaussianFlags §§2.4, 2.5 | yes | yes | |
| 2.17 | ExtractionOfGaussianFlagsPartII §4.15 | yes | yes | |
| 2.17 | HyperfiniteLengthCategoriesPartVI §4.13 | board design | yes | Rect (d) |

Downstream use: raw cube theorem 2.17(c) (README Summary; ExtractionOfGaussianFlagsPartIV §2.4(b)), 14 clauses: ledgerD ≤ G → ExtractionOfGaussianFlags Conventions; Gossip(V) → ExtractionOfGaussianFlagsPartII §4.15(c); NoPort(V) → ExtractionOfGaussianFlags §2.5(c); file → 1.8; Stack(V, W) → ExtractionOfGaussianFlags §2.4; cube → 2.17 with masks 2.9 and vertices 1.1(b); r, val, res → HyperfiniteLengthCategoriesPartII §2.6; dim W → HyperfiniteLengthCategoriesPartIII §3.9; legality → HyperfiniteLengthCategories §§4.9–4.12; within [0, 1] → HyperfiniteLengthCategoriesPartIV §§1.2–1.4; D, E, Γ → Conventions; deck → 2.11; focused, local → 2.17; align, himage, Rect → HyperfiniteLengthCategoriesPartVI §4.13(d)–(e); μ, β → Conventions. Not statable at the pins, as the docstring says.

Downstream use: charge theorem 1.8(b), 9 clauses: hypotheses as above; X on Vertex → 1.1(b); variance → SamplingFromExpandingNets §1.6(a); E_X → Conventions; ren, cflip → 1.4; align → HyperfiniteLengthCategoriesPartVI §4.13(e); res(cols) → Conventions and HyperfiniteLengthCategoriesPartII §2.6; not ledgerD-tiny → HyperfiniteLengthCategoriesPartII §1.2(d).

Downstream use: residue sampling 2.16(a) (ExtractionOfGaussianFlagsPartIV §5.17), 8 clauses: g ≤ G → HyperfiniteLengthCategoriesPartII §1.2(c); testable I → HyperfiniteLengthCategories §3.8; internal probability → HyperfiniteLengthCategoriesPartII §4.10(b); E^R_P → HyperfiniteLengthCategoriesPartII §4.11(c); legal f → HyperfiniteLengthCategories §§4.9–4.12; small K → HyperfiniteLengthCategoriesPartII §2.7(d); avg → HyperfiniteLengthCategoriesPartII §4.12(d); its standard form 2.16(c) → Mathlib `PMF`, `Real.log`, `tsum`, stated in Lean.

Overlap check: read ExtractionOfGaussianFlags, ExtractionOfGaussianFlagsPartII, ExtractionOfGaussianFlagsPartIV, SamplingFromExpandingNets and SamplingFromExpandingNetsPartII. Nothing is shared: the first, second and fourth own what this roadmap cites, and Part IV cites §§1.1, 1.4, 1.8, 2.9–2.11 and 2.15–2.17 without restating them. SamplingFromExpandingNets owns exact-midpoint gossip and the left lazy walk, which are compared here only, and SamplingFromExpandingNetsPartII has no common object. Outside these lists, CATZeroSpaces §1.4 is added by #8409 as well (C02).

Source independence: 22 passages compared with 2 sources: 15 section statements against the OAI26lib declarations, and 7 comparison passages against OAI26TSF pp. 348–359. None is reproduced beyond forced hypothesis lists. The largest share is OAI26lib, 17 of 27 locators. Contents were compared with OAI26lib's XTR/Current and XTR/Kayak layout and with OAI26TSF §13.2: the sections group the library's files in their import order, which the Needs lines force and the filed text specifies, and they do not follow the manuscript's §13.2.2–13.2.4 route. Independent.

Research link: the raw cube theorem gives the first two steps of the collection's proof of OAI26TSF Theorem 13.5 (extraction of Gaussian flags; OpenAI, 2026, p. 350), which the manuscript uses toward finiteness of Tate–Shafarevich groups. This rests on the README's Summary and Scope and on OAI26TSF §13.

Scope: POSSIBLY OUT OF SCOPE — personal mathematics. The every-object clauses 1.3(f), 1.6(e), 1.7(a) and 2.10(c), among them the Summary's form of the power law, are written for this roadmap. OAI26lib proves only their dim V = 1 forms (Current/Power.lean power_law assumes V.dim = 1), and no refereed source states them, so maintainers' decision 1 does not reach them. Everything else meets decision 1: the field is mathematics; headlines 1.7, 1.8(b), 2.16 and 2.17(c) are OAI26lib power_law, charge, empirical and raw (openai/math, unrefereed); no author matches CBirkbeck.

## Not verifiable

- That each OAI26lib declaration has a closed term: the collection was read as text at commit 25d68c0 and not built.
- The HyperfiniteLengthCategories family citations were checked against the design-stage READMEs on the board; those roadmaps have no package or pull request yet, so their ids may still change.

## Source issues

- none

## For the human reviewers

- Scope: the every-object clauses 1.3(f), 1.6(e), 1.7(a) and 2.10(c) (README Conventions, "Numbering" and "Statuses and sources") are written for this roadmap. OAI26lib Current/Power.lean `power_law` and Current/Fall.lean `Trail` assume V.dim = 1, and I found no refereed source for these clauses. The Summary states the power law in its 1.7(a) form.
- Licence: `exists_sample_abs_sub_tsum_le` (TauCetiRoadmap/ExtractionOfGaussianFlagsPartIII/Suggested.lean) follows OAI26lib Empirical.lean `empirical`, its standard form. It has the same hypotheses, the binder names `hb`, `hn` and `f`, and the same conclusion, with `PMF` in place of `FProb`. The repository is openai/math, Apache-2.0 according to the filed licence statement.
