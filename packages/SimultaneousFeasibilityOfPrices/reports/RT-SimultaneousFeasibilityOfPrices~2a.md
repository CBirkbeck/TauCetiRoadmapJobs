<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45183#issuecomment-8066182605 -->
Red team round 2 pass a (claude) of 58e6dcc

Verdict: accepted

**Source independence:** 9 passages compared with 3 sources (OAI26TSF Theorem 9.9, Definitions 8.3 and 9.23; the docstrings of OAI26lib Inv/Contract.lean, Inv/Game/Draft.lean and Inv/Price/Risk.lean; Tao10 (12) and Lemma 2.1), none shared beyond a run of 7 words inside the statement of Theorem 9.9, which can be said in one way; largest share OAI26lib, on 21 of 21 Locators lines (OAI26TSF named 15 times, Tao10 5); contents compared with OAI26lib's folder tree: Layers 2 and 5 coincide in scope with Inv/API and Inv/Price, Layers 1, 3 and 4 draw on several folders, the order is the one the needs lines force and the filed text fixes.

**Research link:** The roadmap states the objects of, and the first steps toward, the inventory theorem of the OpenAI mathematics collection, the formal form of Theorem 9.9 of its manuscript on Tate–Shafarevich groups (OpenAI, 2026); its discrepancy is compared with Tao's entropy Ruzsa distance (Tao, 2010). Rests on the README's Summary, OAI26TSF §9.2 and Tao10 §§1–2, read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the test of published mathematics for OAI26TSF and OAI26lib (openai/math, unrefereed, read at the cited commit), which carry every headline but 1.1(f), an elementary generalisation of 1.1(b). Field: mathematics. No source author matches the pull request's author. Fit: serves TateShafarevichFiniteness on main.

**For the human reviewers:** this review raises 5 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding (P1 or P2). One small correction and two format notes, none blocking. The first round raised no finding; each of its small corrections and format notes is repaired at this head, and no repair introduced an error. Every line of `packages/SimultaneousFeasibilityOfPrices/README.md` (699 lines), of `Suggested.lean` (111 lines), of the supplier unit `additions/convex-set-alternatives.md` with its `.lean`, and of the filed text was read again; the statements, routes and Checks were recomputed; the supplier sections were opened at their present heads. No Lean was run in this pass: the signatures were compared with the README by hand.

## The first round, remark by remark

The first round had no finding. Its small corrections and format notes, at this head:

| First-round remark | State at this head | Witness |
| --- | --- | --- |
| Pass a C01, pass b C01: the needs line of 4.16 names a layer without the id | repaired (applied differently) | Line 495 now reads "ConvexAnalysisAndDuality Layer 1 (its section 1.5 on alternatives for convex sets, which this roadmap adds at the end of that layer)". The id is named; the layer form is kept because the supplier on main ends at 1.4 until the unit is applied. No new error. |
| Pass a C02, pass b N01: the same section 1.5 is added by the pull request that carries SimultaneousFeasibilityOfPricesPartII | settled as not actionable in this package; the reason holds | The package's files decide neither the order of the two merges nor a description. Recorded once more as N01 below, as the rule on two adders of one id asks; not re-raised. |
| Pass a C03: the Check of 2.8 said the bound M² "is attained" | repaired | Line 279: "*The volume bound is attained when some shape has volume M.*", with the case of a colour of mass 1 and the case of all masses 0. Recomputed: M seeds of volume M give M·M; all masses 0 give 0 < M². |
| Pass a C04: three passages described the present text of Part II | repaired (applied differently) | Lines 25, 648 and 655 now say that Part II "refers to the sections here that it uses by the ids 0.N of its Layer 0". At that roadmap's head its Layer 0 has 0.1–0.12, 0.14, 0.15, 0.17–0.21, and its 0.21 opens "This section belongs in SimultaneousFeasibilityOfPrices, Layer 1". True as written. |
| Pass a N01, pass b N02: needs lines omitted sections used directly | repaired | 3.11 now lists 1.2 and 1.5; 3.12 lists 1.3 and 1.5; 4.14, 4.15, 4.17 list 1.5; 5.18 lists 1.5 and 1.6; 5.19 lists 1.6, 3.11, 3.12; 5.20 lists 1.5 and 3.11; 2.8 lists 1.5 and 1.6. Each of the five Dependencies paragraphs agrees with its needs lines (compared line by line); every added id precedes its section, so no cycle. |
| Pass a N02, pass b N03: forward references in the Check of 1.4 | repaired | Line 180: "(2.9(d), used by this Check only)" and "5.19(b) (used by this Check only)". |
| Pass a N03: the year of Tao10 in the manifest | repaired | `sources.toml`: `year = 2010`, agreeing with the venue line and the README's reference. |
| Pass b C02: the group structure of the alphabets in 1.1(f) was unused | repaired | Line 70: "A_c a finite set with a marked element 0 and at least two elements"; `card_colour_le_of_injective` now has `[∀ c, Zero (A c)] [∀ c, Finite (A c)] [∀ c, Nontrivial (A c)]`; the Summary, the Check "(f) needs two elements" and both docstrings agree. Recomputed without a group law: the image of e_c has \|A_c\|^a points, F maps it injectively into the image of e_c on the target, \|A_c\|^a ≤ \|A_c\|^b, and \|A_c\| ≥ 2 gives a ≤ b. |
| Pass b C03: the padding Check of 1.6 | repaired | Line 216 now states 2·E_t g(test_t) = g(first projection) + g(0). Recomputed on Ω = {0, 1}, β the identity: E_t g(test_t) = (g(0) + g(pr₁))/2. |

## C01 — In 4.17(b) the bound |E f| ≤ r is attributed to a Mathlib lemma that states the triangle inequality for averages

An implementer who looks up `Finset.abs_expect_le` for the sentence "|E f| ≤ r when |f| ≤ r and the index type is nonempty" (line 511) finds a different statement: at the pin, in Mathlib/Algebra/Order/BigOperators/Expect.lean, it reads |𝔼 i ∈ s, f i| ≤ 𝔼 i ∈ s, |f i|, with no bound r and no nonemptiness. The README's sentence is true and follows from the lemma in one further step (an average of numbers at most r, over a nonempty index set, is at most r), so nothing stated is affected. The sentence would be exact as "(from Mathlib `Finset.abs_expect_le`, the triangle inequality for averages, and monotonicity of the average)".

## N01 — The section ConvexAnalysisAndDuality §1.5 is added twice

The open pull request that carries SimultaneousFeasibilityOfPricesPartII, and that roadmap's board package, add `### 1.5 Alternatives for convex sets` to the same layer with the same two statements; the second to merge renumbers its addition and its citations. This roadmap is the earlier of the two in the merge order and depends on neither.

## N02 — The Check of 1.7 on the empty set of tickets says "rates on seeds" where Blanket bounds the rates on every offered slot

Line 245: the third clause of Blanket (1.7(b)) is for every slot a of C, auxiliaries included; "rates on the offered slots" would say all of it.

## Declarations and targets

| Declaration | Context (no `variable` block in the file) | README | Values computed | Result |
| --- | --- | --- | --- | --- |
| `Shape` (structure) | `C : Type*`, `m : ℕ`; fields `Slot`, `Fintype Slot`, `cell`, `Sig`, `AddCommGroup Sig`, `Module (C → ℤ) Sig`, `coord : Sig ≃+ (Slot → ZMod m)`, `coord_smul` | 1.1(a), colours and modulus only (line 60 says so) | standard shape on two slots of colours c ≠ c′: the indicator of c acts as the projection to the first coordinate, as `coord_smul` demands; an action through a fixed colour c₀ fails `coord_smul` at the slot of the other colour | real body, the intended object |
| `Shape.card_cell_le_of_injective` | `hm : 1 < m`, `f : α.Sig →ₗ[C → ℤ] β.Sig`, `hf`, `c` in the signature | 1.1(b) | two slots → one, m = 2: 4 > 2, no injective map; m = 1: all groups trivial, zero map injective, 2 > 0, excluded by `hm`; colour absent from α: 0 ≤ b | true as typed, README generality |
| `colourProj` | `[DecidableEq C]`, `[∀ c, Zero (A c)]` | e_c of 1.1(f) | on S of one element of colour c: e_c = id, e_c′ = 0 | real body |
| `card_colour_le_of_injective` | `Finite S`, `Finite S'`, `Zero`, `Finite`, `Nontrivial` of each `A c`, `hF`, `hcomm` | 1.1(f) | A_c = {0}: 1² = 1¹, unique map injective, 2 > 1, excluded by `Nontrivial`; A_c = A_c′ = ℤ/2 across colours: F∘e_c = F, e_c∘F = 0; pointed two-point alphabets, 1 → 2 elements: 2 ≤ 4, F(x) = (x, 0) commutes | true as typed |
| `exists_simplex_dotProduct_nonneg` (unit) | `[Fintype ι] [Nonempty ι]`, `Convex ℝ s`, `Disjoint s {x \| ∀ i, x i < 0}` | unit headline 1, README 4.16 | s = {(−1, 0)}: p = (0, 1), value 0, maximum of −p₁ is 0; s = ∅: any p; ι = ∅: empty sum 0 ≠ 1 | true |
| `exists_simplex_dotProduct_pos` (unit) | `IsCompact K`, `Convex ℝ K`, `Disjoint K {x \| ∀ i, x i ≤ 0}` | unit headline 2 | segment (2, −1)–(−1, 2): points (2 − 3t, −1 + 3t), end values 3a − 1 and 2 − 3a, positive iff 1/3 < a < 2/3 | true |

The unit's two declarations go after the supplier's `end TauCetiRoadmap.ConvexAnalysisAndDuality`, hence their full names; the supplier's file imports all of Mathlib and opens `Matrix` (scoped) in a section that stays open to the end of the file, so `⬝ᵥ`, `Convex`, `IsCompact` and `∑` are available there (read, not elaborated).

Headline theorems (4): counting (1.1(b), 1.1(f)), stated; reduction to books (4.14(d)), the threat of an unsolved book (4.17(d)), discrepancy through an execution (5.20(d)), not statable at the pins (tests, queries and tables are in neither pinned library; searched by object) and each named in the module docstring with what it lacks. No stand-in, no padding: neither stated theorem follows from one library lemma (each needs an injection between function spaces and `Nat.card_fun`).

## The adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.2 Checks | fork with n = 0; fork whose two arguments have depth 1 | empty bundle shape, so K, I have no slots by 1.1(b); depth 1 + max ∅ = 1; 1 + max(1, 1) = 2 against 1 + 1 + 1 = 3 | hold | none |
| 1.21(d), (f) and Check | X = ex(a, id), Y = ex(b, id) on {0, 1} | generator (d + e, exact, f) with f non-constant needs d ≤ a and e ≤ b (a test determines f at depth d from its exact reads at depths ≥ d); so reads above a + b are of constant maps | ex(a + b, id) stitched, ex(a + b + 1, id) not | none |
| 1.3 Checks | p = 0; p = 1; k = 0 | 0 ≤ Σ s_i·0 + err; 1 ≠ 0 at (c, v, 0, 0); reads of t retimed by 0 sit at depth 0, which reveals(0) determines | hold | none |
| 1.4 Comparison | B ≥ 0 | ex(1, f) retimed by B is ex(B, f), starts B·0 = 0: cost(none, proj(x, 0, B)) = B·ent | agrees with the rebate of a request in PressureLawsAndTaggedPackets §1.7 | none |
| 1.5 witness | J = l = 2^30; J = 10^6 | 30·32 = 960, 960·32 = 30720, 30720·64 = 1966080 ≤ 2^30 = 1073741824; 32·32·64 = 65536, 65536·19.93 ≈ 1.306·10^6 > 10^6 | scale exists; none at J = 10^6 | none |
| 1.5, H = R^J | M = J = 2 | 4, 16, 256, 256² = 65536 = 2^16 | holds | none |
| 1.6 fairness, padding | Ω = {0, 1}; Ω = {0, 1, 2} with β⁻¹(1) = {0} | f(0) + f(1); 2/3 against 1 | hold | none |
| 1.7 Checks | s = ∅; reset(nil, nil) | zero table blanket iff \|rate(a)\| ≤ 1/M; payoff −2L·diff, slack(0) = 1/M | hold | N02 |
| 2.8(d) | good lot; split output | ≤ M tokens of volume ≤ M: ≤ M²; 2 ≤ M | holds | none |
| 2.9 Check | one slot, alphabet {0, 1} | the only reindexing is the identity; ex(1, sym) has no read at depth ≥ 2 | not Same | none |
| 2.10(c) unmixing and its Check | a > 0, f(u) = u₁, h = id | route: h∘pr₁ at a + 0, f at a + (−a) = 0, pr₁ at 0 + 0, then pr₂ at 0; Check: a map separating points with equal u₁ needs depth ≤ 0 and ≤ −a, total ≤ −a < 0 | holds; second condition needed | none |
| 2.10(e) | conditions of unmixing for ((f, g), z) | first is the hypothesis on (f, g); second follows from that on g | holds | none |
| 3.11, 3.12 Checks | shelf(k) = 1, l = l′ = single k; additive cold | needs 2 > 1; (n − 2)c + 2c − nc = 0 | hold | none |
| 4.14(c), (d) | d = 0, 1; M = 2, X = 1; M tickets | 1; n + 2 ≤ M + 2 ≤ M²; 2 + 2 = 4 = 4·1; M·M^5 = M^6 ≤ M^J; T·M^(2J) = T³; M + 1 ≤ M² | hold | none |
| 4.15(b) | counts | M² + M·M = 2M² ≤ M³; reset atom ≤ 2M slots, clamp 1; split atom depth B ≤ l ≤ M | holds | none |
| 4.16 Checks | {(−1, 0)}; {(−2, 1), (1, −2)} | 0 and −p₁ ≤ 0; p₂ ≥ 2p₁ ≥ 4p₂ forces p = 0; midpoint (−1/2, −1/2) | hold | none |
| 4.17(a) | bounds | ent, rkey, diff, ask ≤ M^20; rebate ≤ l·2B·M^20 ≤ 2M^22 ≤ M^24; reset ≤ L·(2M^20 + 2M^21) ≤ 4M^22; cash ≤ M^22 + 2M^21 + M^5; h ≤ G³·M ≤ M², Σ_l h ≤ M³; excess ≥ −M^24 − M³ − 1/M − M²/G ≥ −M^30 | holds | none |
| 4.17(b) | a = b = 1/2, excess −1 and 3 | 1 | affine; C01 on a lemma name | C01 |
| 4.17(d)(ii) | weights (1/3, 2/3), (1/2, 1/2), T = 3 | (1, 2), total 3; (2, 2), total 4; loss ≤ M²·M^30 | holds | none |
| 4.17(d)(iii) | count = T; count = M^32 | Σ slack = count/M + total(vol)/G; (T/M)(1 − 1/G²) ≥ M^(J−1)/2 ≥ M^32; with count M^32 the margin is below M^31 | holds | none |
| 5.18(c), (e) | a = 0, a = −1; A = nil | 0; upper −r + ε, lower −r − ε from step(a), step(−a) stitching to step(0); \|cost(v, B)\| ≤ a·(Σ wrate + Σ werr) | hold | none |
| 5.19(a)–(b) | f constant, a = 1 | fare(none, step(−a)) ≤ −a·wr(y) + a·we(y); 0 ≤ diff − wr(y) + we(y) | hold | none |
| 5.20(b) | x = y = one(s, α) | delta ≥ 9·(we x + we y) = 18ε; delta − (diff − wr y + we y) = diff − wr x + 10·we x + 9·we y ≥ 9·(we x + we y); rebates: per place ≤ B·delta, times Σ wt ≤ l | holds | none |
| 5.20(d) | G = 4, 5, 11, 12 | right minus left: (G² − 2G)·we a + (G² − 2G + 10)·we b + (G² − 2G − 10)·(we k + we i) + (G² − 12G)·fee; G² − 2G − 10 = −2, 5; G² − 12G = −11, 0 | holds for G ≥ 12 | none |
| 5.20, Shannon comparison | φ = id, φ = 0; X = Y a fair bit | H(X − Y) ≥ H(φX) + H(Y) − H(φY) by the chain rule and the conditional form of Tao10 Lemma 2.1; 0 < log 2 without independence | holds | none |
| Unit, route (1) | g_i < 0; all g_i = 0 | a = (u + 1)/g_i < 0 gives the value u + 1 > u on the closed orthant; 0 < u ≤ 0 | sound | none |
| Unit, route (2) | ray in Q | v < f(0) = 0; h < −v on Q and Q a cone give h ≤ 0 on Q, so h(e_i) ≥ 0 | sound | none |
| Unit, Checks | {x₁ > 0} ∪ {(0, x₂), x₂ ≥ 1}; matrix bullet | convex, needs a < 1 at (0, 1) and a = 1 along (1, x₂); ⟨p, Ax⟩ ≥ 0 at x and −x gives Aᵀp = 0, the contrapositive of one direction of Tau Ceti `exists_forall_dual_pos_iff` | hold | none |

## Supplier citations of the needs lines

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets §1.6 | yes, at the head of the open pull request that adds it | yes | ports, reads, tests as finite multisets of reads, pull-back, retiming, shifting, determination at a depth, Can, S ≤ T |
| 1.21 | PressureLawsAndTaggedPackets §1.6 | yes | yes | Can and ≤; pull-backs preserve ≤ |
| 1.21 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes, clause (o), at its open head | yes | transitivity, 0 ≤ T, the sum rule, shifts preserve ≤, exact(d, f) ≤ T iff T determines f at depth d |
| 2.9 | PressureLawsAndTaggedPackets §1.6 | yes | yes | the order, for Same |
| 2.9 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes | yes | clause (o) |
| 2.10 | PressureLawsAndTaggedPackets §1.6 | yes | yes | determination at lower depths |
| 2.10 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes | yes | clause (o) |
| 4.16 | ConvexAnalysisAndDuality Layer 1 (its section 1.5, which this roadmap adds at the end of that layer) | Layer 1 on main ends at `### 1.4 Linear alternatives`; the section is the unit of this package, id 1.5 | yes | statement (1), same hypotheses as 4.16; 1.5 is free in the supplier and cited nowhere in it |

## Verified sound

- Declarations read: 4 of `Suggested.lean` and 2 of the unit, each compared, binder by binder, with its README statement (table above). No `set_option`, no `lemma`, no sorry'd data, four Mathlib imports, docstrings on every declaration.
- Targets read: 21 sections and the unit; Checks recomputed: 38 of the README and 5 of the unit, none false, none vacuous.
- Library names: 16 Mathlib names at the pin (`Nat.card_fun`, `Equiv.ofFiberEquiv`, `Equiv.ofFiberEquiv_map`, `pow_le_pow_right₀`, `Finset.sum_le_card_nsmul` and `Finset.sum_range_sub` through their `to_additive` attributes, `Finset.abs_sum_le_sum_abs`, `Finset.abs_expect_le`, `Finset.expect_product`, `Convex.sum_mem`, `Nat.ceil_lt_add_one`, `Finset.card_biUnion_le`, `geometric_hahn_banach_open`, `geometric_hahn_banach_compact_closed` with the hypotheses the unit's route uses, `convexHull`, `Finset.expect`); the four file paths the README gives exist.
- Locators verified this round: OAI26TSF Definition 8.3 (p. 168; line 8296), Definition 9.8 (p. 237; line 11814), Theorem 9.9 and Definition 9.11 (p. 238; lines 11824, 11835), Definition 9.23 (p. 248; line 12333); Tao10 (12) (p. 4; line 179), (16) (p. 5; line 221), Lemma 2.1 with its conditional form (p. 8; lines 361–367), the proof of (16) from p. 8 (line 374). OAI26lib: Inv/Contract.lean compared clause by clause with 1.7 (Clamp, Good, Menu, fits, Blanket, Prices, Cut, Trade with input, output, payout, payoff, vol, Honest, Cap, Joint, Ticket, Adds, Holds, Contract: all agree, including M^20, 1/M, M^5, G³ and the factor 1 + disc); Inv/Game/Play.lean and Inv/Game/Draft.lean with 4.17(c)–(d) (count ≤ 2T, bulk/G², −M^32, the rounding by ceilings); Inv/Price/Risk.lean with 5.20(a), (d) (risk, and the bound with G²).
- Duplication and ownership: the pinned Tau Ceti has Gordan's theorem for a finite family (`TauCeti.exists_forall_dual_pos_iff`) and no form for convex sets; no roadmap on main states the separation by a probability vector (searched by object: the negative and nonpositive orthant, Gordan); among the open roadmaps it is a section only in the second copy of N01. Tests, tables, tokens, wallets and books are stated elsewhere only in Layer 0 of SimultaneousFeasibilityOfPricesPartII, later in the merge order, which says they belong here.
- Named roadmaps exist: TateShafarevichFiniteness, EntropyAndSourceCoding (§1.1), DiscreteTimeFinance (§1.4) on main; RankAndOrderOfVanishing and ZerosOfEllipticLFunctions in the merge order; the consumers under Downstream consumers as packages on the board; PressureLawsAndTaggedPacketsPartV's package adds the section 1.4 to EntropyAndSourceCoding Layer 1, as Scope says. The vocabulary remark of the Conventions was checked against the three roadmaps it names (a menu of cards, the toll of an inner datum, a stamp that is a ticket of exact reads at the archimedean places, tapes of extras and shots).
- Policy: the pull request changes the package folder alone; no pull-request number, machine path, gap, "must provide" or process narrative in the README, the Lean file, the unit or the manifest.
- Dependency check, in full: `depcheck: 131 roadmaps, 623 edges, 0 problem(s)`.
- Section check: the check itself failed, twice ("no copy of the content checkout to check in: error: invalid object … nothing was checked, and this is not a finding against the roadmap"). The needs lines were therefore compared by hand with the sections they cite and with the Dependencies paragraphs: no cycle, no forward need, every section has its line.
- Filed text: 20 sections compared, with the scope paragraphs, the statuses and the end goal; departures: none. The citations of PressureLawsAndTaggedPackets §2(a) and PressureLawsAndTaggedPacketsPartIV §1 follow those texts to §1.6 and §1.1(o); the addition filed in §16, board issue 41540, is the unit 1.5 with both statements, both routes and the filed Check; the stitching the filed text cites from ActivationOfProjectedProducts is stated as 1.21 with the filed definition, that roadmap being absent from the merge order; §13 is recalled without a status, as filed.

## Not verifiable

- That `Suggested.lean` and the unit's declarations elaborate: taken from the report of the repair; this pass ran no Lean.
- "Proved in the collection's Lean development": four files were read as text this round; nothing was built.
- What the consumers named under Downstream consumers use: they are filed targets on the board with no README yet.
- The design of ActivationOfProjectedProducts, whose stitching section the filed text cites, is not readable from this checkout; only its review is.

## Questions for the author

- none

## Source issues

- none

Source independence: 9 passages compared with 3 sources (OAI26TSF Theorem 9.9, Definitions 8.3 and 9.23; the docstrings of OAI26lib Inv/Contract.lean, Inv/Game/Draft.lean and Inv/Price/Risk.lean; Tao10 (12) and Lemma 2.1), none shared beyond a run of 7 words inside the statement of Theorem 9.9, which can be said in one way; largest share OAI26lib, on 21 of 21 Locators lines (OAI26TSF named 15 times, Tao10 5); contents compared with OAI26lib's folder tree: Layers 2 and 5 coincide in scope with Inv/API and Inv/Price, Layers 1, 3 and 4 draw on several folders, the order is the one the needs lines force and the filed text fixes.

Research link: The roadmap states the objects of, and the first steps toward, the inventory theorem of the OpenAI mathematics collection, the formal form of Theorem 9.9 of its manuscript on Tate–Shafarevich groups (OpenAI, 2026); its discrepancy is compared with Tao's entropy Ruzsa distance (Tao, 2010). Rests on the README's Summary, OAI26TSF §9.2 and Tao10 §§1–2, read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the test of published mathematics for OAI26TSF and OAI26lib (openai/math, unrefereed, read at the cited commit), which carry every headline but 1.1(f), an elementary generalisation of 1.1(b). Field: mathematics. No source author matches the pull request's author. Fit: serves TateShafarevichFiniteness on main.

## For the human reviewers

- Licence: `Shape` in `packages/SimultaneousFeasibilityOfPrices/Suggested.lean` has the name and the fields `cell`, `Sig`, `coord`, `coord_smul` of `Shape` in openai/math, lean/OAI/NumberTheory/EllipticRank/Gems/Shape.lean (Apache-2.0 per the manifest).
- Licence: both main sources are files of openai/math recorded as `author-page`; the filed text reports an Apache-2.0 licence whose copyright placeholder is not filled in.
- Arrangement: the 20 family sections each restate one to three files of that library in its import order; the filed text asks for this form.
- Ownership: stitching of tests is stated here (1.21); the board design of ActivationOfProjectedProducts, under review and absent from the merge order, is cited for it by ActivationOfProjectedProductsPartIII (as its §2.3).
- Sources: 1.1(f) and the two statements added to ConvexAnalysisAndDuality cite no source; both are derived in the text.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "58e6dccd1844724c8ed594fc11cdb8178cbb2cc6", "job": "RT-SimultaneousFeasibilityOfPrices~2a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
