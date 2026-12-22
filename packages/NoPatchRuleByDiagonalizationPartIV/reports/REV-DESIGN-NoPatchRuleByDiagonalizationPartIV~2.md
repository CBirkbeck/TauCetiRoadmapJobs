<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/42199#issuecomment-7937218431 -->
Review (codex) of a71aa13

Verdict: needs_changes

**Source independence:** 20 passages compared with 1 source, OAI26lib: the 15 sampled sections and §§2.1,2.3,3.4,5.1,6.4. No copied prose or reused tables/figures found; largest share OAI26lib, 39 of 39 source-locator-bearing lines. Contents compared with the development's file headings: independent mathematical grouping. DSL/DSLLogic are split between rules and presentations, DSLRealize supplies two layers, and DSLGrid/DiskBasic meet in §6.5; the dependencies 1→2→3, 1→5→6 and 1→7 explain the main order rather than a chapter sequence.

**Research link:** OpenAI (2026), OAI26lib, constructs the emission and local-constraint calculus for its tensor diagonal argument. The README and filed motivation identify the chain through failure of the patch rule and planar/arithmetic tensor prices to the named Tate and BSD-related goals; this review verifies the local source statements, not those downstream end theorems.

**Scope:** in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments”: OAI26lib carries the four headlines and central notions. This covers the unrefereed-source and fit tests. The field is mathematics, specifically Boolean circuit semantics, finite constraint systems and combinatorial identities. The added tower inequality is an elementary general form with a complete proof route.

1. **F01** (P2) The empty-coordinate padding Check needs a nonempty situation set.

   The Check in §4.1, line 408 of `packages/NoPatchRuleByDiagonalizationPartIV/design/README.md`, says that for empty C “there is no destination for a padding slot.” This incorrectly excludes an allowed case: the Conventions permit any Σ, including the empty set. A slot destination is a function Σ → C, not an element of C. Take Σ = C = ∅, the presentation of C with no code bits, and k = 1. There is exactly one function ∅ → ∅. Use it as the destination of a single slot, with the unique empty integer-valued function as its amount. Easiness has no code-bit obligations; the amount is the restriction of the constant zero function; the bound and emission identity have no situations to test. Thus the zero emission has exactly one slot, despite C being empty. This is also immediate from the fields `dst : I → σ → C` and `spec : ∀ x, …` in OAI26lib, D/SoupFast.lean, `Codec.Emissions` (extraction lines 61–68).

   Keep the theorem and restrict this negative-control Check to a one-point situation set: “For Σ a singleton and C empty, the zero vector is emitted with no slot, but cannot be padded to one slot, since no function Σ → C exists.” On that instance the number of possible destinations is 0; on the original empty-Σ instance it is 1. This changes only the added Check, not the filed padding theorem.

**Summary.** One false boundary-case Check needs a small mathematical repair: an empty coordinate set does allow slot destinations when the situation set is empty too. The signed-code comparison is repaired, and the earlier objection to individually named bare supplier citations is not sustained by the current parser. The sampled statements, including the previously unread equation-system and grid-realisation statements, agree with their sources. There are no small corrections or format notes.

## Previous findings and repairs

- **F01: not repaired; objection withdrawn after checking its premise.** The passage still reads “*Needs:* NoPatchRuleByDiagonalization 1.4; BooleanCircuitsAndBitArithmetic §1.5” (§1.1, line 41). Every bare base-roadmap citation repeats the full name before its id; the two citations in §6.3 likewise each repeat it. The current content parser explicitly recognises `Name 1.4` as a named citation (`.github/scripts/gen_umbrella.py`, the `bare` pattern at line 410). This is different from an unmarked continuation id in a list. The earlier prediction of the internal edge 1.1 → 1.4 is therefore not supported. Both prescribed gates pass. I do not re-raise F01 or require a repair merely to reproduce the earlier verdict.
- **F02: repaired.** §2.1 now names “the two's-complement encoding of {z : |z| ≤ 2^n} on n + 2 bits”; §3.4 distinguishes it from the full signed interval, which “uses every word, and its test is the constant 1” (lines 200 and 354). BooleanCircuitsAndBitArithmetic §7.2, fourth bullet, really does supply the bounded-subset test; the preceding bullet supplies the full-interval test. The earlier review's proposed assertion that the supplier has no subset test was incorrect. Recomputed accepted counts are 3, 5, 9, 17, 33, 65; for n = 0 the full interval accepts all four words and the subset rejects 01.
- **C01: repaired.** §2.3 says “The first three hold by unfolding the definitions” and identifies the code bits in each case (line 239). OAI26lib D/DSL.lean `Codec.Easy.id` and D/DSLLogic.lean `easy_restrict_iff`, `easy_prod_iff`, `easy_pi_iff` support the explanation. No target was deleted.

The repaired patterns were also checked in the comparisons of §§1.8, 2.1, 3.3, 3.4 and in Scope. No further full-interval/subset confusion was found. The new finding concerns an unchanged Check whose empty-domain case was not computed in the earlier review.

## Verified sound

The design has 37 numbered units in eight layers. The review read their statements, routes, Checks and dependency lines, and compared the filed statements with them. Earlier computed evidence was retained for the unchanged grid-area and toy-scale checks; qualitative rows in the earlier report were not treated as numerical tests. The table below records fresh evaluations for the sample, headlines and finding, with some further boundary cases.

### Adversarial mathematics

| statement | instances tried | values computed on the two sides | result | change |
| --- | --- | --- | --- | --- |
| 1.1 circuit reading and weakening | w = 0; four- and five-input parity | r = 4; four-input parity: 1 gate = 1 step; five-input parity: minimum 2 on both models, since one step sees at most 4 coordinates | holds | none |
| 1.1 cost-zero Check | two independent coordinates | four available functions: 0, 1, x, y; AND truth table 0001 differs from each | holds | none |
| 1.2 composition and union | two one-step outputs; empty indexed union | concatenated cost 2 = 1 + 1; empty union cost 0 = 0·k | holds | none |
| 1.3 connectives | five coordinates at width 0 | proposed one-gate value 1 versus necessary 2 if arity restriction is removed | true negative control | none |
| 1.4 finite quantifiers | empty I; two coordinate predicates | empty conjunction/disjunction 1/0 at cost 0; two-input AND/OR cost 1 ≤ 2·(0+1) = 2 | holds | none |
| 1.5 composition factor | parities of disjoint four-coordinate blocks | each block costs 1; their parity costs 3 = 2·1+1; two gates see at most 7 of 8 essential coordinates | holds | none |
| 1.6 promises | codes 00, 10, 01; constant true predicate | restriction values 1,1,1; constant lift values 1,1,1,1, including non-code 11 | holds; not a code test | none |
| 1.7 empty cover | I = ∅ | cover implies Σ = ∅; unique bit has cost 0 = 0·(k+l+2) | holds | none |
| 1.8 equality and lookup | length-zero singleton; two-entry lookup with one index bit, k=l=0 | singleton equality = 1 at bound 0; selector truth values equal the chosen entry; lookup bound 2·(1·2+0+2) = 8, one selector gate suffices | holds | none |
| 1.8 short-code hypothesis | identity on five bits, w=0, parity output | actual cost 2; omitted length restriction would claim 5·0+1 = 1 | holds as negative control | none |
| 2.1, 2.2 option/sum | singleton payload; one-bit payload | option singleton codes 0,1; sum singleton codes 10,01, cost bound 5; one-bit option accepts 00,10,11 and rejects 01 | holds | none |
| 2.3 repaired explanation | product of two one-bit presentations, k=0 | code bits are exactly the two components; both directions require the same two cost-zero statements | holds | none |
| 2.4 code test | three two-bit codes, R true | extended R accepts 4/4; code-test conjunction accepts 3/4 and gives 0 at 11 | holds | none |
| 3.1 low digits | n=0, z=1 and −1 | one low bit is 1 for both; two low bits 10 and 11 distinguish them | holds | none |
| 3.2 multiplication cost | n=0,1,2,3,4 | sum of 3j: 0,3,9,18,30; bound 3n²: 0,3,12,27,48 | holds | none |
| 3.3 bounded results | x=1, y=−1, n=0, constant inputs | difference 2; two-bit signed reading −2, three-bit reading 2; comparison false = sign digit 0 on three bits; stated comparison budget 9 ≥ actual 0 for constants | holds | none |
| 3.3 empty products and sums | empty family, n=0 | product 1 and sum 0, each constant at cost 0; both bounds give 0 | holds | none |
| 3.4 repaired signed comparison | n=0,…,5 | subset accepts 3/4,5/8,9/16,17/32,33/64,65/128; full signed interval accepts all words | holds | none |
| 3.5 orders | codes 10 and 01, standard and reversed numbering | standard numerals 1<2; reversed 2>1; each agrees with its induced order | holds | none |
| 4.1 padding Check | C=∅, k=1; Σ empty or singleton | numbers of destination functions: 1 and 0 respectively; original Check asserts none without distinguishing them | false for empty Σ | R01 |
| 4.2 formation/transport | one constant entry 1 at k=0; vector (1,−1) embedded into three coordinates | nonzero emission needs 1 slot > 0; transport yields (1,−1,0), same two slots, same amounts, load 2 | holds | none |
| 4.3 negation/options/sums | k=0 zero emission; singleton value 1 extended by 0 | negated zero is 0, true minimum 0 ≤ (0+2)(0+3)=6; option extension is the flag, cost 0 ≤ 1 | holds | none |
| 4.4 bounds | k=0,1,2,3 | k·2^k = 0,2,8,24 ≤ 1,4,16,64; two amount-4 slots at k=2 attain 8 | holds | none |
| 4.5 reading | length 1, k=0 or 1, l=0 or 1 | E(1,0,l)=0; E(1,1,0)=28; E(1,1,1)=32; zero-test bound 4·(32+2)+1=137 | holds | none |
| 4.6 loads | same coordinate with charges 1 and −1 | load of sum 0; sum of loads 2 | holds | none |
| 5.1, 5.2 equations headline | t=¬t; t=t; t=x AND y | solution counts 0,2,1 respectively; valid one-gate traces 0,0,0,1 for inputs 00,01,10,11 | holds | none |
| 5.3 test output | three-code example with eight unknowns | requiring test=1 leaves 3 rows; omitting it leaves 4; value at label 0 changes 0→1 | holds | none |
| 6.1, 6.2 grid realisation | all 4096 assignments of 12 rows; eight unknowns | exactly three satisfy constant rows, equations and test; codes 0,1,2 have (label,weight)=(0,1),(0,−1),(1,1); sums 0 and 1 | holds; column words fixed by references | none |
| 6.3 installation | weight −1 on a two-vertex grid | weight at one distinguished vertex gives −1·1=−1; duplicating it gives (−1)²=1 | holds | none |
| 6.4 slab headline | b=k=0, len c=0; m=3 | actual constructed size (3+0+3)(3+1)=24 ≤ 6⁴=1296; width r+6=10=w+10 at w=0; empty enumeration has value 0 | holds | none |
| 6.5 area convention | a=[(1,0)], b=[(0,1)] | area(a)=area(b)=0, wedge(sum a,sum b)=1; area(a++b)=1, reverse=−1, simultaneous negation=1 | holds | none |
| 7.1 no helpers | three-input parity, row 000 | accepted witnesses 001,010,100 cover every pair; R(000)=0 | holds as negative control | none |
| 7.2 lifting headline | the three README circuits, q=4, exhaustive rows | totals 2048,2048,16384; both sides accept exactly 2,4,1 rows; 0 disagreements in all 20,480 cases | holds | none |
| 7.2 empty column set | singleton Ξ, k=0, R false | pairwise agreement true over 0 pairs; R(x) false | nonemptiness necessary | none |
| 7.3 short addresses | len c=3,k=2,q=4 | 25 ordered pairs; 5 address bits; total 5+8=13; distinct pair numbers remain distinct in padded addresses | holds | none |
| 7.4 images/padding | f(a)=2a from one bit into two bits | image values 0,2; test true,false,true,false; bound 0+1+4+2=7 versus one NOT gate; padding (a,0) recovers a at cost 0 | holds | none |
| 8.1 monomial headline | towers (h,T)=(0,1),(1,2),(2,3),(3,4), B=T^h,N=B^h | 300,2511,12768,48000 qualifying ordered grade pairs respectively; 0 failures of strict inequality | holds, including h=0 | none |
| 8.1 negative controls | the two README examples | values 2=2 when T^h≤B is dropped; 9=9 when e≤h is dropped | true negative controls | none |
| 8.2 grade arithmetic | constant grades 3 and 3; zeroth power | product value 9=3·3; zeroth-power value 1=v(g)^0, including zero coefficient | holds | none |

### Sources and sample

All 15 seeded sections were checked against OAI26lib at the recorded commit. Locators are file/declaration locators: there are no theorem numbers or printed page numbers to reconcile. The source is a formal development read as text; this review does not independently build that development. In particular the status “proved in OAI26lib” was checked against declarations with proof bodies, not changed into a conditional status.

| sampled section | source checked | evidence |
| --- | --- | --- |
| 1.1 | D/DSL.lean `Makes`, `Makes.weaken` | extraction lines 47–56 and 236–245: constants available, arity max 4 w, all four weakening hypotheses |
| 1.2 | D/DSL.lean `Makes.trans`, `Makes.union`; D/DSLLogic.lean `Makes.iUnion`, `Makes.range` | finite union bound `Nat.card I * k`, Logic lines 31–45 |
| 1.4 | D/DSLLogic.lean `Test.all`, `Test.ex` | lines 146–154: finite I, bound `Nat.card I * (k+1)` |
| 1.6 | D/DSLLogic.lean `Makes.extend` | lines 255–257: input inclusion in pulled-back signals and output inclusion, with unchanged cost |
| 1.8 | D/DSLLogic.lean `Codec.Easy.eq`, `eq_const`, `gate` and lookup rules | lines 399–424 for the equality costs and essential code-length restriction |
| 2.4 | D/DSLLogic.lean `Codec.Fast.test_exists`, `check`, `check_input` | lines 434–453: fastness, the predicate cost, and the composed-input factor |
| 3.3 | D/DSLArithmetic.lean `Digits.add/sub/mul/neg/sign_test/lt/le/sum/prod/prod_sign`, natural variants | lines 214–303 and natural-number section: bounds on results for sum/product, on inputs for order, retained |
| 3.5 | D/DSLArithmetic.lean `Codec.range_embedFin`, `easy_embedFin_iff`, `Easy.order_lt/le`, `Fast.range_embedFin` | lines 587–641: m≥2^len, numbering, order and image-test costs |
| 4.2 | D/SoupFast.lean `Codec.Emits.single`, `dense`, `add`, `embed`, `inl`, `inr`, `sumElim`, `tag` | lines 259–375: one-slot lower bound and injective transport hypotheses |
| 4.3 | D/SoupCalculus.lean `by_cases`, `ite`, `neg`, `Digits.optionElim`, `Codec.Emits.optionElim`, `Codec.Easy.optionMap`, `Bit.sumElim` | lines 67–104 and 171–209: costs and promised-domain hypotheses |
| 4.5 | D/SoupCalculus.lean `evalCost`, `eval`, `zeroCost`, `test_zero` | lines 124–148: both formulas exactly as stated |
| 5.3 | D/DSLRealize.lean `Codec.Fast.realize`, `realize_easy` | HTML extraction lines 1250–1298: k+l≤m, or k+len d·l≤m; test iff image membership |
| 6.2 | D/DSLRealize.lean `RealizationLoom`, `Codec.Fast.loom` | HTML extraction lines 1334–1364,1520–1530: both size hypotheses, weight bound, row count and word cardinality |
| 7.3 | D/DSLLift.lean `count`, `width`, `request`, `easy_request`, `realize` | lines 236–277: square count, clog+2q, k>0, q≥max 4 w, unchanged easiness |
| 7.4 | D/DSLLift.lean `Easy.decoder`, `Easy.injective`, `Fast.test_image_exists`, `test_image`, `digits_extend`, `patch` | lines 40–128: decoder is word-valued; full image-test cost and two directions of padding |

The formerly unread D/DSLRealize.lean is present in the legal cached GitHub extraction at commit 25d68c0; its code, rather than its navigation text, was inspected. The arithmetic source was fetched through the source service using author-page classification; its content hash agrees with the existing arithmetic extraction. There is no outstanding source request. The author's manifest entry was preserved.

### Supplier and ownership audit

The base is available as `packages/NoPatchRuleByDiagonalization/design/README.md`. Its §§3.2 and 3.4 have broad headings but explicitly define local rules and slabs, respectively; the changed heading is not supplier drift. BooleanCircuitsAndBitArithmetic was read at pull request 7729, head 9cb6560, and ArithmeticTensorPricesPartII at pull request 6991, head 571f6d5.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | NoPatchRuleByDiagonalization §1.4 | yes | yes | bit language, line 106 onward |
| 1.1 | BooleanCircuitsAndBitArithmetic §1.5 | yes | yes | derivations and finite-output circuit equivalence |
| 1.2 | BooleanCircuitsAndBitArithmetic §§1.3,1.4,1.5 | yes | yes | composition, juxtaposition, derivation laws |
| 1.5 | NoPatchRuleByDiagonalization §1.4 | yes | yes | easy maps and code bits |
| 1.5 | BooleanCircuitsAndBitArithmetic §1.5 | yes | yes | arbitrary pullback |
| 2.1 | NoPatchRuleByDiagonalization §1.4 | yes | yes | standard presentations |
| 2.1 | BooleanCircuitsAndBitArithmetic §4.2 | yes | yes | n+2-bit signed representation |
| 2.2 | NoPatchRuleByDiagonalization §1.4 | yes | yes | fastness |
| 2.3 | NoPatchRuleByDiagonalization §1.4 | yes | yes | componentwise easiness |
| 2.4 | NoPatchRuleByDiagonalization §1.4 | yes | yes | validity test |
| 3.1 | BooleanCircuitsAndBitArithmetic §4.2 | yes | yes | sign extension |
| 3.2 | BooleanCircuitsAndBitArithmetic §5.1 | yes | yes | 2n-gate adder over B_r |
| 4.1 | NoPatchRuleByDiagonalization §1.4 | yes | yes | emissions, monotonicity |
| 4.2 | NoPatchRuleByDiagonalization §1.4 | yes | yes | zero emission |
| 4.4 | NoPatchRuleByDiagonalization §1.4 | yes | yes | slot count and amount bounds |
| 4.6 | NoPatchRuleByDiagonalization §1.4 | yes | yes | monotonicity |
| 4.6 | NoPatchRuleByDiagonalization §3.1 | yes | yes | soups, charges, exponent sum |
| 4.6 | ArithmeticTensorPricesPartII §8.1 | yes | yes | fast soups; formulations agree |
| 5.2 | BooleanCircuitsAndBitArithmetic §3.1 | yes | yes | unique gate trace |
| 5.3 | NoPatchRuleByDiagonalization §1.4 | yes | yes | fastness and presentations |
| 6.3 | NoPatchRuleByDiagonalization §3.2 | yes | yes | integer weights; bounded only under smallness, line 240 |
| 6.3 | NoPatchRuleByDiagonalization §3.4 | yes | yes | slab value and Small, line 292 |
| 6.4 | NoPatchRuleByDiagonalization §3.4 | yes | yes | same slab carrier, b=0 allowed |
| 6.5 | NoPatchRuleByDiagonalization §2.1 | yes | yes | flow, area, panels, b=0 included |
| 7.2 | BooleanCircuitsAndBitArithmetic §3.5 | yes | yes | pairwise form, nonempty columns |
| 8.1 | NoPatchRuleByDiagonalization §1.3 | yes | yes | scale assumptions |
| 8.2 | NoPatchRuleByDiagonalization §1.3 | yes | yes | B(i), N |
| 2.1 and 3.4 comparisons | BooleanCircuitsAndBitArithmetic §§7.2,7.3 | yes | yes | bounded subset and full interval are distinguished; zero payload difference stated |
| 1.8 and 3.3 comparisons | BooleanCircuitsAndBitArithmetic §§7.1,5.3–5.5 | yes | yes | lookup, comparisons, equality; B₂ costs distinguished |
| 3.2 and 6.1 comparisons | BooleanCircuitsAndBitArithmetic §§6.1,3.4 | yes | yes | multiplication and cell checking; no ownership transfer |

Both prescribed checks passed:

```
candidate: NoPatchRuleByDiagonalizationPartIV is not in the merge order yet; checked as if placed after BooleanCircuitsAndBitArithmetic (the intake inserts it when its design is accepted)
depcheck: 74 roadmaps, 264 edges, 0 problem(s)
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: BooleanCircuitsAndBitArithmetic (#7729 at 9cb6560); ArithmeticTensorPricesPartII (#6991 at 571f6d5)
sections: 0 finding(s) against 1363a4325d69 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

There is no UPWARD or CYCLE output. The forward references 2.2→2.4, 6.3→6.5 and 7.3→7.4 do not close cycles. The planned grids-as-panels requirement is owned and stated here at §6.5, as the maintainer's decision requires; it is not left as an unowned supplier request. No addition to another roadmap is under review.

Object searches used the roadmap service and the pinned libraries. Open work on pairwise circuit rows is BooleanCircuitsAndBitArithmetic §3.5, imported here. ArithmeticTensorPricesPartII §8.1 owns fast soups and the base formats. PlanarPricesInPositiveCharacteristic §2.2 owns the certificate classes, rather than this calculus or the grid realisation. RankTestsAndBlockApproximation concerns matrix-letter programs and rank tests; NEXPNotSubsetPPoly concerns languages and polynomial circuit families; AlgebraicCircuitsAndValiantsClasses concerns semiring arithmetic circuits. None supplies the semantic emission calculus, grid realisation or permission-address theorem. No second copy on main, conflicting open revision, or dropped cited id was found.

Overlap check: read BooleanCircuitsAndBitArithmetic, PlanarPricesInPositiveCharacteristic, ArithmeticTensorPricesPartII, NEXPNotSubsetPPoly, RankTestsAndBlockApproximation and AlgebraicCircuitsAndValiantsClasses; circuits/gate equations/pairwise circuit form belong to BooleanCircuitsAndBitArithmetic, fast soups to ArithmeticTensorPricesPartII, certificate classes to PlanarPricesInPositiveCharacteristic, base presentations/emissions/panels/slabs to NoPatchRuleByDiagonalization, and the grid-panel construction to this roadmap §6.5. The other three have related vocabulary but no shared target requiring a second owner.

Pinned declarations opened include `Int.testBit` in `Batteries/Data/Int.lean`, line 19 (negative integers use complemented natural digits); `Nat.ofBits` in `Batteries/Data/Nat/Basic.lean`, line 95 (little-endian fold); and `Nat.clog` in `Mathlib/Data/Nat/Log.lean`, line 336 (zero for argument ≤1). `TauCeti.ComparatorNetwork` in `TauCeti/Combinatorics/ComparatorNetwork/Basic.lean`, line 55, is a list of wire pairs; `TauCeti.Gate` in `TauCeti/Computability/AlgebraicCircuit/Basic.lean`, line 70, uses variables, constants, addition and multiplication. Those carriers do not supply the arbitrary Boolean-basis cost semantics used here. Searches for the emission fields, grid-realisation fields and pairwise table semantics found no pinned replacement. The README's backticked names are library references or source locators, not undeclared proposed headline names.

### Headlines and downstream use

The four headline results are derivations as equations (§5.2), the slab theorem (§6.4), pairwise lifting with permissions (§§7.2–7.3), and the monomial order (§8.1). There is no Suggested.lean at this design stage. Accordingly there are no sorried declarations to probe, no sorry'd data or set_option, and no current Lean signature mismatch to report. Elaboration: not available (this lane does not elaborate). The monomial inequality is statable on natural numbers with a simple grade definition; the package stage should assess all four headlines against its pins, without substituting elementary Checks for them.

Downstream use: slab theorem, 7 clauses: finite presented α → base §1.4; fastness and code-bit costs → base §1.4; λ and γ with |γ|≤1 → §6.4 hypotheses; unique grid realisation → §§5.3,6.1,6.2; panel with b terminals → §6.5 and base §2.1; size/width → §6.3 and §6.4 inequalities; exact fibre sum → §6.3 and base §3.4.

Downstream use: permissions, 6 clauses: presentation and R's derivability → base §1.4; q≥r and k≥1 → §7.3 hypotheses; helper words with exact equivalence → §7.2 and BooleanCircuitsAndBitArithmetic §3.5; pair numbering and address length → §7.3 and Nat.clog; injective zero padding → §7.4; cost-preserving request bits → §§2.1,2.3,7.4.

Downstream use: monomial order, 5 clauses: natural grades and values → §8.1; tower hypotheses → §8.1(a); exact five alternatives → §8.1(a); scale with h=10^5000 → base §1.3; specialisation B=B(1) and comparison with N → §8.1(b).

Filed text: 8 numbered sections compared, including all 36 lettered items of board issue 40748 and the conventions, statuses, routes, Checks and citations; departures: none.

## Filed text

| Filed section, board issue 40748 | Design location | Result |
| --- | --- | --- |
| §1(a)–(h) | §§1.1–1.8 | reworded; monotonicity/constants and generic circuit laws cited to their owners |
| §2(a)–(d) | §§2.1–2.4 | reworded; signed subset comparison clarified without changing the encoding |
| §3(a)–(e) | §§3.1–3.5 | reworded; same bounds and hypotheses |
| §4(a)–(f) | §§4.1–4.6 | reworded; exact-slot theorem unchanged; R01 concerns an added Check |
| §5(a)–(c) | §§5.1–5.3 | reworded; proved status verified in DSLRealize |
| §6(a)–(d) | §§6.1–6.4 | reworded; panel prerequisite supplied by §6.5 under the recorded ownership decision |
| §7(a)–(d), including the supplier addition | §§7.1–7.4; BooleanCircuitsAndBitArithmetic §3.5 | reworded; the requested generic pairwise form is now cited at its existing owner |
| §8(a)–(b) | §8.1(b), §8.2 remark | reworded; scale theorem retained alongside the additional tower form |

The base-roadmap citations follow the filed content to its numbered locations now: scales §1.3, bit language §1.4, panels §2.1, soups §3.1, rules §3.2, slabs §3.4, looms §3.5 and the seven classes §4.1. This is the same owner, not a substitution of a similar roadmap. The stated end goal and chain remain in the Summary.

## Beyond the filed text

The additions are the explicit circuit equivalence in §1.1, explanatory API and boundary Checks, the grid-panel and area identities in §6.5 under the assigned ownership, the general tower theorem §8.1(a), and the explicit grade arithmetic of §8.2. R01 corrects one added negative control. The original scale theorem remains a target, not merely a Check.

Source independence: 20 passages compared with 1 source, OAI26lib: the 15 sampled sections and §§2.1,2.3,3.4,5.1,6.4. No copied prose or reused tables/figures found; largest share OAI26lib, 39 of 39 source-locator-bearing lines. Contents compared with the development's file headings: independent mathematical grouping. DSL/DSLLogic are split between rules and presentations, DSLRealize supplies two layers, and DSLGrid/DiskBasic meet in §6.5; the dependencies 1→2→3, 1→5→6 and 1→7 explain the main order rather than a chapter sequence.

Research link: OpenAI (2026), OAI26lib, constructs the emission and local-constraint calculus for its tensor diagonal argument. The README and filed motivation identify the chain through failure of the patch rule and planar/arithmetic tensor prices to the named Tate and BSD-related goals; this review verifies the local source statements, not those downstream end theorems.

Scope: in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments”: OAI26lib carries the four headlines and central notions. This covers the unrefereed-source and fit tests. The field is mathematics, specifically Boolean circuit semantics, finite constraint systems and combinatorial identities. The added tower inequality is an elementary general form with a complete proof route.

## Not verifiable

- Lean elaboration and the one-tactic probe are unavailable in this design lane; no Suggested.lean exists. Source proof bodies were read, not compiled.
- The prior exact-rational exhaustive grid-area calculation for all n,m≤2 was not rerun. Its computed prior evidence was retained; the area identities and orientation were additionally checked on the explicit vectors above.
- No independent assertion is made here about the final Tate/BSD-related developments or their proof completeness. They are downstream motivation, not the headline theorems reviewed here.

Automatic checks set aside as false positives: the unresolved-name lead for the base roadmap is answered by its board design, whose cited sections were opened. The prescribed gates themselves returned no findings.

## Source issues

- none

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "codex", "head": "a71aa130ff6dc0f916ad86af0e9389f0a8fbf193", "job": "REV-DESIGN-NoPatchRuleByDiagonalizationPartIV~2", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-3"} -->
