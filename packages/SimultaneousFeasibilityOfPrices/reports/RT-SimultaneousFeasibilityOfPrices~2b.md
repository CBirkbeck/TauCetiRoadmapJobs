<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45183#issuecomment-8066332503 -->
Red team round 2 pass b (claude) of 58e6dcc

Verdict: accepted

**Source independence:** 22 passages compared with 3 sources (the docstrings of OAI26lib Scale, Laws, Stitch, Shape, Token, Palette, Contract, Wallet, Bank, Book, Risk and Discrepancy; OAI26TSF Section 9.2, Definitions 9.8 and 9.23, Theorem 9.9, H3–H5; Tao10 (12) and Lemma 2.1), none shared beyond four consecutive words; largest share OAI26lib, on 21 of 21 Locators lines; contents compared with OAI26lib's folder tree (it has no table of contents): Layers 2 and 5 coincide in scope with two of its folders, Layers 1, 3 and 4 each draw on several, and the order is the one the `*Needs:*` lines force and the filed text fixes.

**Research link:** The inventory contract is the formal counterpart of Theorem 9.9 (simultaneous feasibility) of OpenAI, 2026, used there toward finiteness of Tate–Shafarevich groups; 5.20 compares its discrepancy with the entropy Ruzsa distance of Tao, 2010; 4.16 is a Gordan-type alternative. Rests on the README, OAI26TSF Sections 9.2–9.3 and Tao10, read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics, personal-mathematics and importance tests for OAI26TSF and OAI26lib (openai/math, unrefereed; read at the cited commit), which carry every headline but 1.1(f), an elementary generalisation of 1.1(b) proved in the text. Field: mathematics. No source author matches the pull request's author.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding (P1 or P2). One small correction and three format notes, none blocking. Every remark of round 1 is repaired at this head or settled with a reason that holds, and no repair introduced an error. The full pass was run again on all 699 lines of `packages/SimultaneousFeasibilityOfPrices/README.md`, all 111 lines of `Suggested.lean` and the supplier unit with its declarations. This round's fresh attention went to the definitions against the source library clause by clause (25 of its files read), to the supplier sections behind every `*Needs:*` line, to terms used before they are defined, and to the sentences the repairs wrote. No Lean was run: the brief of this pass gives no elaboration command, so the elaborated types were read from the listing produced for this head.

## Round 1 remarks, verified at this head

| Round 1 remark | State | Witness at 58e6dcc |
| --- | --- | --- |
| pass a C01 and pass b C01: the `*Needs:*` line of 4.16 cites a layer where one section is used | repaired (applied differently) | Line 495 now reads "ConvexAnalysisAndDuality Layer 1 (its section 1.5 on alternatives for convex sets, which this roadmap adds at the end of that layer)". It names the id. The form `ConvexAnalysisAndDuality §1.5` cannot stand on that line before the unit is in the supplier, since main's Layer 1 ends at 1.4; the section check on this head reports 0 findings with the present wording. The Dependencies paragraph (line 545) and the supplier contract (line 688) say §1.5. |
| pass a C02 and pass b N01: a second adder of ConvexAnalysisAndDuality §1.5 | settled, reason holds | No file of this package decides which adder merges first. The fact still holds at the head of the open pull request of SimultaneousFeasibilityOfPricesPartII; see N03. |
| pass a C03: the 2.8 Check says the bound M² "is attained" | repaired | Line 279: "*The volume bound is attained when some shape has volume M.*", with the colour of mass 1 and the case of all masses 0. Recomputed: M slots of mass 1 give volume M ≤ M, a key of that shape exists by 1.6(c), its seed is good, M seeds give M·M; all masses 0 give 0 < M². 2.8 now lists 1.6 in its `*Needs:*` line and in the Dependencies paragraph. |
| pass a C04: three passages describe the present text of Part II | repaired (applied differently) | Lines 25, 648 and 655 now say that Part II "refers to the sections here that it uses by the ids 0.N of its Layer 0". Checked at that roadmap's head: its Layer 0 has 0.1–0.12, 0.14, 0.15, 0.17–0.21 and 0.21 for stitching, 19 sections, each opening "This section belongs in SimultaneousFeasibilityOfPrices, Layer k"; the list of line 655 has the same 19. |
| pass a N01 and pass b N02: `*Needs:*` lines omitting direct uses | repaired, one residue | 3.11 lists 1.2 and 1.5; 3.12 lists 1.3 and 1.5; 4.14 lists 1.5; 5.19 lists 1.6, 3.11, 3.12. Each Dependencies paragraph agrees with its `*Needs:*` lines (21 sections compared). Residue: N01 below. |
| pass a N02 and pass b N03: forward references in the 1.4 Check | repaired | Line 180: "(2.9(d), used by this Check only)" and "5.19(b) (used by this Check only)". |
| pass a N03: year of Tao10 in the manifest | repaired | `sources.toml`: `year = 2010`, agreeing with its venue line and the README's reference. |
| pass b C02: the group structure of the alphabets in 1.1(f) is unused | repaired | Line 70: "A_c a finite set with a marked element 0 and at least two elements … (F is any map)"; the Summary (line 11), the Check "(f) needs two elements" (A_c = {0}, line 87), the binder `[∀ c, Zero (A c)]` and both docstrings follow. Recomputed on a two-point pointed set with no group law: the image of e_c has 2^a points, an injection into 2^b points forces a ≤ b. (b) is still the case A_c = ℤ/m, which has a zero and m ≥ 2 elements. |
| pass b C03: the padding Check of 1.6 | repaired | Line 216 states test_t for each value of β(t) and the identity 2·E_t g(test_t) = g(first projection) + g(0). It is fairness (1.6(a)) applied to f(b) = g(first projection if b = 1, else 0). |

No repair introduced an error: the sentences the repairs wrote (lines 11, 25, 70, 87, 180, 216, 279, 495, 648, 655, the changed `*Needs:*` lines and the Lean docstrings) were each recomputed or checked against the text they describe.

## Findings

None.

## C01 — The depth of a fork is used in the definition of a good fork and never defined

A reader of 1.7(a) (line 222, "a fork is good likewise (Fits_M and depth ≤ J)") has only the depth of a token from 1.2(b); for a fork, 1.2(b) defines Fits ("a fork fits when its children do") but not depth. The reading "the largest depth of its arguments" is as natural as the intended one, and with it 2.8(d), "child(f, b) is good if and only if f is" (line 268), is false: a fork whose arguments have depth exactly J would be good while its children, of depth J + 1, are not. The source takes the depth of a fork to be that of its children, one more than the largest depth of its arguments, with the empty maximum 0 (OAI26lib Gems/Token.lean, `Catalog.Fork.depth`, and `Catalog.Fork.depth_child`); the Locators line of 1.2 lists `Catalog.Tok.depth` and `Catalog.Fork.Fits` but not this declaration. The smallest change: in 1.2(b), after "a fork fits when its children do", add "and its depth is that of its children, 1 + max_j depth(a_j)", and add `Catalog.Fork.depth` to the Locators. Tested on the instance: arguments of depth J then give a fork of depth J + 1, not good, as its children.

## N01 — Two `*Needs:*` lines still omit 1.6, which their routes use directly

4.17 (line 528) uses Σ_v wt(v) ≤ l, |S| ≤ M^5 and the roll's average, all of 1.6; 5.20 (line 627) uses wt ≥ 0 and Σ_v wt(v) ≤ l in the rebate bound of (b). Both reach 1.6 through listed sections (1.7; 5.18), so the order is unaffected; listing it would match what was done for 5.18 and 5.19.

## N02 — "Pools" in 4.17(c) is not defined

"For a play: its pools have at most 2T trades" (line 513): the word occurs once. From the source it means the slot lists of the basket (its lists of slow jobs, of fast jobs and of sales). Saying "each of its three slot lists has at most 2T trades" would need no new word.

## N03 — Two packages and one open pull request add the id 1.5 to ConvexAnalysisAndDuality

The open pull request of SimultaneousFeasibilityOfPricesPartII and its board package add `### 1.5 Alternatives for convex sets` to the same layer, with the same two statements (read at that head; its wording and Checks differ, and it has no Lean declaration). The second to merge renumbers its addition and its citations.

## Supplier citations of the needs lines

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets §1.6 | yes, at the head of the open pull request that adds that roadmap | yes | ports with abelian groups of values, reads (exact or probe), tests as finite multisets, pull-back, retiming, shifting, "T determines f at depth d", Can, S ≤ T: what reveals, ex(d, f) and queries are built from |
| 1.21 | PressureLawsAndTaggedPackets §1.6 | yes | yes | Can and ≤ (S ≤ T is Can(T, r) for every read r of S, so Can(X, r) is {r} ≤ X, as route (a) says); pull-backs preserve ≤ |
| 1.21 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes, clause (o), at that roadmap's open head | yes | transitivity, 0 ≤ T, the sum rule, shifts preserve ≤, exact(d, f) ≤ T iff T determines f at depth d, exact(d, f) ≤ exact(e, f) for d ≤ e |
| 2.9 | PressureLawsAndTaggedPackets §1.6 | yes | yes | the order, in the definition of Same |
| 2.9 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes | yes | transitivity and the sum rule, for ~ as an equivalence compatible with ⊔; a constant map determined by every test, for taps of constant maps |
| 2.10 | PressureLawsAndTaggedPackets §1.6 | yes | yes | determination uses the exact reads at depths ≥ d, which is what (b), (c) and the unmixing Check compute with |
| 2.10 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes | yes | the sum rule and the criterion for exact reads |
| 4.16 | ConvexAnalysisAndDuality Layer 1 (its section 1.5 on alternatives for convex sets, which this roadmap adds at the end of that layer) | Layer 1 on main ends at `### 1.4 Linear alternatives`; the section is the unit `additions/convex-set-alternatives.md`, id 1.5 in `additions.json` | yes | statement (1), with the hypotheses of 4.16 (ι finite nonempty, s convex, no point with all coordinates negative) |

Outside the needs lines, also resolved at their present texts: PressureLawsAndTaggedPackets §1.7 (contexts of a flow, ent, reveals; the rebate of a request is Σ_v weight_v·(d_v·ent − cost at v), which with cold scaling is rebate_p(B, x) of 1.4, as the Comparison says) and §1.8 (the flow laws); EntropyAndSourceCoding §1.1 and DiscreteTimeFinance §1.4 on main; SimultaneousFeasibilityOfPricesPartII 2.7(e) (every wallet bank has a seal for every book), 5.17(d) and (e) (the inventory theorem) with its comparison with DiscreteTimeFinance §1.4, its numbering convention (its §N is k.N, so "7(e)" and "17(d)" in line 414 are 2.7(e) and 5.17(d)), and its citation of ConvexAnalysisAndDuality §1.5; SimultaneousFeasibilityOfPricesPartIII 2.6 and 4.13; SimultaneousFeasibilityOfPricesPartIV 5.20; the section 1.4 that the pull request of PressureLawsAndTaggedPacketsPartV adds to EntropyAndSourceCoding Layer 1.

## Declarations

| Declaration | Context | README | Agrees? | Truth as typed |
| --- | --- | --- | --- | --- |
| `Shape` (structure) | no `variable`; `C : Type*`, `m : ℕ`; fields `Slot`, `Fintype Slot`, `cell`, `Sig`, `AddCommGroup Sig`, `Module (C → ℤ) Sig`, `coord : Sig ≃+ (Slot → ZMod m)`, `coord_smul` | 1.1(a), without masses and Rep, as line 60 says | yes | real body; agrees with the source's structure, whose action is r(cell s) • coord x s, the same element of ℤ/m as the product with the cast |
| `Shape.card_cell_le_of_injective` | `hm : 1 < m`, `f`, `hf`, `c` in the signature | 1.1(b) | yes | true: the indicator r of c fixes a signal supported on colour c, so f(x) = r·f(x) is supported on colour c; an injection (ℤ/m)^a → (ℤ/m)^b; m^a ≤ m^b gives a ≤ b for m > 1 |
| `colourProj` | `[DecidableEq C]`, `[∀ c, Zero (A c)]` in the signature | e_c of 1.1(f) | yes | real body |
| `card_colour_le_of_injective` | `Finite S`, `Finite S'`, `Zero`, `Finite`, `Nontrivial` of each `A c`, `hF`, `hcomm` in the signature | 1.1(f) | yes | true: F maps the image of e_c (\|A_c\|^a points) injectively into the image of e_c (\|A_c\|^b points) |
| `exists_simplex_dotProduct_nonneg` (unit) | `[Fintype ι] [Nonempty ι]`, `Convex ℝ s`, disjointness from the open orthant | unit, first headline; 4.16 | yes | true (route recomputed) |
| `exists_simplex_dotProduct_pos` (unit) | `IsCompact K`, `Convex ℝ K`, disjointness from the closed orthant | unit, second headline | yes | true (route recomputed) |

Headline theorems of the README (4): reduction to books 4.14(d), the threat of an unsolved book 4.17(d), discrepancy through an execution 5.20(d): not statable at the pins, each named in the module docstring with what it lacks (neither pinned library has tests with their order, nor tables, palettes or wallets: searched by object). Counting, 1.1(b) and 1.1(f): stated. No stand-in, no statable headline absent. Padding probe: neither theorem follows from one library lemma (each needs an injection between function spaces and `Nat.card_fun`); `colourProj` is needed to state 1.1(f). No `set_option`, no `lemma`, no sorry'd data, no `variable` block; the four imports are Mathlib modules.

## The adversarial pass

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1(b) | m = 2, two slots → one; m = 1; a colour with no slot | 4 > 2, no injection; m = 1: trivial groups, the zero map is injective and 2 > 0; 0 ≤ b | holds for m > 1 | none |
| 1.1(f) | A_c = {0}; ℤ/2 from colour c to c′; pointed two-point set; S′ empty | 1 ≤ 1 yet 2 > 1; F∘e_c = F ≠ 0 = e_c∘F; 2^a ≤ 2^b; 2^a > 1 for a ≥ 1 | holds; both hypotheses needed | none |
| 1.2, fork depth | n = 0; two arguments of depth 1 | 1 + (empty max 0) = 1; 1 + max(1, 1) = 2, the sum variant 3 | Checks hold | C01 on the fork |
| 1.21(c), (d), (f) | generator (d₀ + e₀, ℓ, f) shifted by d + e; s ≤ d + e; e = 0 | (d₀ + d) + (e₀ + e); ex(s, f) ≤ ex(d + e, f); depth(r) + 0 | closure laws hold | none |
| 1.21 Check | Ω = {0, 1}, X = ex(a, id), Y = ex(b, id), dry ports | a non-constant map is determined by X only at depths ≤ a and by Y only at ≤ b; generators with non-constant maps have depth ≤ a + b | ex(a + b + 1, id) not stitched | none |
| 1.3 Check, k = 0 | cold t | reads of t retimed by 0 sit at depth 0; reveals(0) determines every map at depth 0; value 0 = 0·p | consistent with the zero law | none |
| 1.5 | J = l = 2^30; J = 10^6; M = J = 2 | 30·32 = 960, ·32 = 30720, ·64 = 1966080 ≤ 1073741824; 65536·log₂(10^6) ≈ 1.306·10^6 > 10^6; T = 4, F = 16, R = 256, 256² = 2^16 | hold | none |
| 1.6 | Ω = {0, 1}; Ω = {0, 1, 2} with one preimage of 1; pad(α) | f(0) + f(1); 2/3 against 1; 2·E g(test_t) = g(pr₁) + g(0) | hold | none |
| 1.7 Checks | s = ∅; reset(nil, nil) | zero table blanket iff every \|rate(a)\| ≤ 1/M; honest iff −2L·diff(nil, nil) ≤ 1/M + 0/G | hold | none |
| 2.8 Check | mass 1 on M slots; all masses 0 | M·M = M²; 0 < M² | holds as worded | none |
| 2.9 Check | one slot, alphabet {0, 1} | ex(1, sym) has no exact read at depth ≥ 2, so the two points agree on all of them and sym differs | not Same | none |
| 2.10(c) and (e) | tap(a, f) with tap(a, g); unmixing with (f, g) for f | generators (a + 0, f), (0 + a, g); (a + 0, h∘pr₁), (a − a, f), (0 + 0, pr₁); the hypothesis of (e) on g implies the second condition for (f, g) | hold | none |
| 2.10 Check | f(u) = u₁, h = id, a > 0 | a map separating points with equal u₁ needs depth ≤ 0 on the left and ≤ −a on the right: ≤ −a < 0 | does not stitch | none |
| 3.11(d) | shelf(k) = 1, l = l′ = single k; move then Has | needs = 2 > 1; needs(l) + needs(l′) ≤ shelf ≤ shelf′ + needs(l) | hold | none |
| 3.12 | additive cold; the twelve laws counted | max(0, (n − 2)c + 2c − nc) = 0; spent, ink, invariant, core, noop, rate, cap, diag, wire_nil, wire_pi, cash, honors: 12 | hold | none |
| 4.14(c), (d) | d = 0; n = 0; M = 2, X = 1; M tickets | 1; 2 ≤ M²; 2 + 2 = 4·1; M·M^5 = M^6 ≤ M^J; T·(M²)^J = T³; M + 1 ≤ M² | hold | none |
| 4.14 Check, empty book | empty cabinet | Quoted still asks Prices for the empty menu, so p ∈ convexHull(E(∅)); the Check says "a quoted table" | consistent | none |
| 4.15 | atoms | M² + M·M = 2M² ≤ M³; reset atom ≤ 2M slots, clamp 1; split atom depth B ≤ l ≤ M | hold | none |
| 4.16 and unit (1) | {(−1, 0)}; {(−2, 1), (1, −2)}; s = ∅; ι = ∅ | p = (0, 1) gives 0, sup of −p₁ is 0; p₂ ≥ 2p₁ ≥ 4p₂ gives p = 0; any p; empty sum 0 ≠ 1 | hold | none |
| unit routes | g_i < 0; all g_i = 0; Q a cone | a = (u + 1)/g_i < 0 gives the value u + 1 > u on the closed orthant; 0 < u ≤ 0; v < 0, h ≤ 0 on Q, h(e_i) ≥ 0, h > −u > 0 on K | sound, with the two Mathlib theorems as stated at the pin | none |
| unit Checks | segment (2, −1)–(−1, 2); {x₁ > 0} ∪ {(0, x₂) : x₂ ≥ 1} | (2 − 3t, −1 + 3t); end values 3a − 1 and 2 − 3a; a < 1 at (0, 1) and a = 1 along (1, x₂) | hold | none |
| unit, matrix bullet | rows a_i of A | Σ p_i a_i·x ≥ 0 at x and −x gives Σ p_i a_i = 0: the contrapositive of one direction of `TauCeti.exists_forall_dual_pos_iff` | correct | none |
| 4.17(a) | bounds | rebate ≤ l·2M^21 ≤ M^23; reset ≤ M·(2M^20 + 2M^21) ≤ M^24; cash ≤ M^22 + 2M^21 + M^5; Σ_l h ≤ M·G³·M ≤ M³; excess ≥ −M^24 − M³ − 1/M − M²/G | ≥ −M^30 | none |
| 4.17(b) | a = b = 1/2, excess −1 and 3; cash payoff | 1; (linear − S)/(1 + disc) is affine, and a + b = 1 | holds | none |
| 4.17(c), (d) | weights (1/3, 2/3), (1/2, 1/2), T = 3; count = T | (1, 2) total 3; (2, 2) total 4 ≤ 5; (m_t − T·w_t)·excess ≥ −M^30; (count/M)(1 − 1/G²) ≥ M^(J−1)/2 ≥ M^32 | hold | none |
| 5.18(c)–(e) | a = 0, −1; Clamp(B, a) | 0; upper −r + ε, lower −r − ε from step(a), step(−a) stitching to step(0); both marginal bounds by a·(Σ wrate + Σ werr) | hold | none |
| 5.19(b)–(d) | f constant; f the I-component; f = test_t | 0 ≤ diff − wr(y) + we(y); additivity gives each hypothesis | hold | none |
| 5.20(b) | x = y | delta ≥ 9·(we x + we y); rebate difference ≤ B·(2diff − wr x − wr y + we x + we y) ≤ B·delta, times Σ wt ≤ l | hold | none |
| 5.20(d) | G = 11, 12, 5, 4 | coefficients G² − 2G, G² − 2G + 10, G² − 2G − 10, G² − 12G: fee coefficient −11 and 0; third 5 and −2 | holds for G ≥ 12; at G = 11 equality in the clauses of Execution gives a gap of 11·fee > 0, so "needs" is right | none |
| 5.20, Shannon | φ = id, φ = 0; X = Y a fair bit | H(X − Y) ≥ H(φX) + H(Y) − H(φY) by the chain rule and Tao10 Lemma 2.1 in its conditional form; 0 < log 2 | holds; independence needed | none |

## Verified sound

- Declarations read: 4 of `Suggested.lean` and 2 of the unit. Targets read: 21 sections and the unit ConvexAnalysisAndDuality §1.5. Checks tested: 38 of the README and 5 of the unit; none false, none vacuous.
- Definitions against the source, clause by clause (25 files of OAI26lib read at the commit the manifest records): grids and shapes; tokens, forks, depth and Fits; the stitched family and its laws; Reindex, Invariant, LocalCore, Local; scales with T, F, R and H = R^J; rolls, coupons, pad, ask and palettes; Clamp, good tokens and forks, menus, fits, Blanket, Prices, Cut, the trades with inputs, outputs, payout, payoff, volume and Honest, Cap, joints, tickets and the contract; stamps, ports, supply, wrate, werr, toll, masks, wallets, bills, needs, Has, Move, Mint, back and quotes; blueprint, loss, fines, Production, Execution, the twelve laws and the bank; cabinets, books, Knows, Visible, Quoted and Solved; the bounds M^20, M^21, M^24, M^4 and −M^30; plays and threats with bulk/G²; `dual`, `round_dual` with −M^32 and `threat`; delta with the buffer 10, risk, `Execution.delta` with G², `rebate_exchange` with l², and which of them need availability or soundness. All agree with the README; the one omission is C01.
- Locators verified: OAI26TSF 16 of 16 (Definition 8.3 p. 168; Section 9.2 and Definition 9.8 p. 237; Theorem 9.9 and Definition 9.11 p. 238; Q1–Q7 and H1–H5 pp. 238–239; successive tests p. 240; the score bound p. 241; Definitions 9.17, 9.18 pp. 242–243; Definitions 9.20, 9.21 and (9.1) p. 246; (9.2) and Definition 9.22 p. 247; Definition 9.23 and the proof of (9.2) p. 248), with the claims made about H3–H5, (9.1), Definition 9.8 and Definition 9.23. Tao10 4 of 4.
- Library names: the 17 Mathlib names of the README and the unit exist at the pin, with the two separation theorems in the form the routes use; `TauCeti.exists_forall_dual_pos_iff` is Gordan's theorem for a finite family, not the form for convex sets. Neither pinned library, no roadmap on main and no open roadmap other than Part II states the separation of the unit.
- Supplier unit: placed after `### 1.4 Linear alternatives`, the last unit of "Layer 1: convex sets and cones" on main, in that layer's form; the id 1.5 is free and is cited nowhere in the supplier's README; no record line, no source line, no gap wording; `additions.json` matches. The plan's one `gaps` entry is this unit.
- Ownership: none of the four declaration names occurs in a `Suggested.lean` on main or at an open head. The objects of Layers 1–5 are stated elsewhere only in Layer 0 of Part II, later in the merge order, whose sections each say they belong here. Stitching (1.21) is stated here because the roadmap the filed text names for it has no text and is not in the merge order.
- Policy: the pull request changes only the package folder; no pull-request number, process narrative, machine path, gap, `lemma` or `set_option` in the README, the Lean file or the unit.
- Dependency check: `depcheck: 131 roadmaps, 623 edges, 0 problem(s)`.
- Section check: `sections: 0 finding(s)` (CYCLE, UNRESOLVED, HELD, NO-NEEDS and UNSECTIONED block); citations of PressureLawsAndTaggedPackets and PressureLawsAndTaggedPacketsPartIV read against the heads of the open pull requests that add them.

Filed text: 20 sections compared; departures: none

The opening paragraphs of the filed text, board issue 41540, were compared as well. Carried as cited or moved, not as departures: the citations of the two pressure-law roadmaps follow those texts to §1.6 and §1.1(o); the filed addition to ConvexAnalysisAndDuality, filed §16, is the new section 1.5 with both statements, both routes, the filed Check and the classification; the filed citation of stitching is section 1.21 here (moved down: its filed owner is not in the merge order); filed §13 is recalled without a status; every filed status is kept. Beyond the filed text and found true: 1.1(f), the closure laws 1.21(a)–(f), the Checks, the route of the Shannon comparison with Tao10, the Lean declarations.

Source independence: 22 passages compared with 3 sources (the docstrings of OAI26lib Scale, Laws, Stitch, Shape, Token, Palette, Contract, Wallet, Bank, Book, Risk and Discrepancy; OAI26TSF Section 9.2, Definitions 9.8 and 9.23, Theorem 9.9, H3–H5; Tao10 (12) and Lemma 2.1), none shared beyond four consecutive words; largest share OAI26lib, on 21 of 21 Locators lines; contents compared with OAI26lib's folder tree (it has no table of contents): Layers 2 and 5 coincide in scope with two of its folders, Layers 1, 3 and 4 each draw on several, and the order is the one the `*Needs:*` lines force and the filed text fixes.

Research link: The inventory contract is the formal counterpart of Theorem 9.9 (simultaneous feasibility) of OpenAI, 2026, used there toward finiteness of Tate–Shafarevich groups; 5.20 compares its discrepancy with the entropy Ruzsa distance of Tao, 2010; 4.16 is a Gordan-type alternative. Rests on the README, OAI26TSF Sections 9.2–9.3 and Tao10, read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics, personal-mathematics and importance tests for OAI26TSF and OAI26lib (openai/math, unrefereed; read at the cited commit), which carry every headline but 1.1(f), an elementary generalisation of 1.1(b) proved in the text. Field: mathematics. No source author matches the pull request's author.

## Not verifiable

- That `Suggested.lean` and the unit's two declarations elaborate: this pass ran no Lean. The unit's declarations use `Convex`, `IsCompact`, `Disjoint` and `⬝ᵥ`, all available in the supplier's file, which imports all of Mathlib and whose notation for the dot product is global at the pin.
- "Proved in the collection's Lean development": the declarations were read as text with their proof terms; nothing was built.
- The files of OAI26lib behind the Locators lines that were not opened this round (most of Inv/API and Inv/Quote, and Inv/Price/Bounds, Marginal, Rate, Fog, BatchAsk): their sections were checked as mathematics.
- The consumers named in the Summary and in Downstream consumers that have no README yet (SimultaneousArithmeticRealizationPartV, GlobalAndLocalRegisters and its parts, InterpolationAtRetainedPlaces and its parts, VerticalFluxReductionPartII, SimultaneousNearMinimizers): their filed texts name this roadmap (SimultaneousNearMinimizers names statement (2) of the addition); no more could be compared.
- The other senses of "ticket", "tape", "menu", "toll" and "stamp" in the three pressure-law roadmaps named in the Conventions: the words occur there with other meanings; each sense was not compared with the parenthesis of line 43.

## Source issues

- **Misprint** in Tao10 at (12), p. 4: the source says the name of the distance defined there is spelt with the letters s and z transposed; it should be "Ruzsa", as in its Theorem 1.10; affects nothing.

## For the human reviewers

- **Licence.** `Shape` in `packages/SimultaneousFeasibilityOfPrices/Suggested.lean` has the name and the fields `cell`, `Sig`, `coord`, `coord_smul` of `Shape` in openai/math, lean/OAI/NumberTheory/EllipticRank/Gems/Shape.lean; the filed text reports Apache-2.0 with an unfilled copyright placeholder.
- **Arrangement.** Each of the 20 family sections restates one to three files of that library in its import order (Layer 2 is Inv/API, Layer 5 is Inv/Price); the filed text asks for this form.
- **Ownership.** Stitching of tests is stated here (1.21) and is planned as a section of ActivationOfProjectedProducts, which later roadmaps of both families cite; Part II's Layer 0 restates 19 sections of this roadmap. Which text cites which is decided when those are reviewed.
- **Sources.** Both main sources say of themselves that they are machine-written and not refereed; 1.1(f) and the two statements added to ConvexAnalysisAndDuality cite no source and are derived in the text.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "58e6dccd1844724c8ed594fc11cdb8178cbb2cc6", "job": "RT-SimultaneousFeasibilityOfPrices~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
