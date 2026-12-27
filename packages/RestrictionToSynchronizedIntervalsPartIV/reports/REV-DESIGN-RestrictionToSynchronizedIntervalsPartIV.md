<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/47398#issuecomment-8109932536 -->
Review (claude) of a35fed9

Verdict: needs_changes

**Source independence:** 16 passages compared with 3 sources (6 manuscript descriptions, 10 docstrings of the library), one shared (R01, 19 words); largest share OAI26lib, 16 of 22 locators; contents compared with OAI26lib's file list (7 of the 30 files of its Dense folder, 2 of Rebase, 1 above them): independent.

**Research link:** the guard theorem and radix synchronization are steps of the machine-written formal proofs in the OpenAI Math Release (OpenAI, 2026) of the rank and zero statements for elliptic curves over ℚ and of finiteness of Tate–Shafarevich groups, reached through RestrictionToSynchronizedIntervalsPartVIII; rests on the README's Summary and on OAI26lib's files, not on a refereed text.

**Scope:** in scope by a maintainers' decision — decision 1 (roadmaps whose headline targets and central notions are carried by one of two formal Lean developments): it meets the tests of published mathematics, personal mathematics and importance for OAI26lib, where I read the declarations play, Attuned.radix, Hear.ev, stable_br and probe_eq. Field: mathematics (number theory by nonstandard length categories). No cited author matches the pull request's author.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) Item 3 of "What the manuscripts state" repeats nineteen consecutive words of OAI26TSF Theorem 17.17(i)

   A roadmap is published under the project's licence and states its sources in its own words; this clause does not. In item 3 of "What the manuscripts state" (line 581 of `packages/RestrictionToSynchronizedIntervalsPartIV/design/README.md`) the description of the slots to which the manuscript extends a passing cut, from "whose upper endpoint" to "at most .58", is word for word the manuscript's sentence at Theorem 17.17(i), p. 472 (OAI26TSF line 23586 to line 23587): 19 consecutive words shared, and the preceding clause on sections follows the same sentence with its two halves exchanged. The filed text (board issue 42330, §17 item (3)) words the same fact differently, so the mathematics does not force the wording.

   The smallest change is the clause in the roadmap's own notation, which also makes the comparison with the next sentence immediate: "OAI26TSF Theorem 17.17(i) (Synchronization; p. 472) gives a passing cut a companion on V(x), of height zero, for each moderate width x (here the reaches R_x, …) and one on each slot s for which s.b, 1/s.a and s.t are moderate and ℓ_s ≤ .58." I checked the replacement against the same lines: it shares no run longer than three words with them and states the same four conditions (b, 1/a, t moderate; ℓ ≤ .58).

**Summary.** The design is mathematically sound as far as I could test it: all sixteen sections agree with the ten library files they name, every supplier section it cites exists and states what is used, and the filed text is carried without a departure. One finding blocks: a clause of the comparison with the manuscripts repeats nineteen consecutive words of the manuscript's theorem and has to be rewritten. There are three small corrections and three format notes, none blocking.

## C01 — The allowance al(x, k, j) = x + (k − j)/(k + 1) needs its subtraction read in ℝˢ, or the step law of 2.5(c) fails for j ≥ k

In 2.5(c) (line 222) k and j are hypernaturals and the step law is stated for every j, with no bound j ≤ k. An implementer who reads k − j as subtraction of naturals gets al(x, k, j + 1) = al(x, k, j) = x for j ≥ k, and the step law then asks logSize(i) + 2/n ≤ 0: at k = j = 0 and i = 0 that is 2/n ≤ 0, false. With the difference taken in ℝˢ the same instance reads x − 1 + 2/n ≤ x, true, and this is what the library's definition does (it casts k and j before subtracting; OAI26lib Dense/Harp, the definition toll). Say so in one clause ("the difference k − j taken in ℝˢ, negative for j > k"), or state the step law for j < k, which is all that 2.6 uses.

## C02 — The Conventions plan an acceptance file made of 2.4(a′) and 2.4(c′), which are not among the roadmap's headline theorems

The paragraph "Formal statements" (line 83) says the Lean file will state the binary label identities and the unpacking over a ring. The Summary names four headline theorems (hearing at every width, branch stability, the guard theorem with radix synchronization, the probe law), none statable at the pins, as that paragraph itself says; 2.4(a′) and (c′) are statements about functions ℕ → R on an arbitrary type whose proofs are a case split on a remainder and a choice of preimage. The package stage would have either to say why these two are what the finished roadmap is tested against, or to let the file state nothing and name the four headlines with their missing carriers in its docstring. The sentence would be accurate in the second form; (a′) and (c′) stay targets of 2.4 either way.

## C03 — The Summary's opening says that a subobject kept by the menu "is a synchronized cut"; the synchronized cut is the zone of its spread

In the last sentence of the first paragraph (line 3) U is a subobject of V(1), while Sync and RadixSync are properties of a zone of the lane wire (RestrictionSpacesOfStationsPartIII §2.10), and 4.13(c) proves them for the zone of spread U. The headline bullet two paragraphs later says it correctly. "… is attuned, and the zone of its spread is a radix-synchronized cut" would make the opening agree with it.

## N01 — The Check "Residue zero is excluded" of 3.9 speaks of "no mesh slot" but argues only for nodes with a valid band

chair(r) is the fixed slot when the node is not a band with a thickness (3.9(b)); the Check's count of mesh points in [a, b] does not cover that value. One clause would close it: the fixed slot has a band of standard length, which does not fit in an interval of length 1/(2N).

## N02 — Four Checks cite a section their `*Needs:*` line does not list

2.5 (RestrictionSpacesOfStationsPartIII §1.4(a)), 4.12 (the section page, RestrictionSpacesOfStationsPartII §3.8), 4.14 (3.7(b)) and 5.15 (RestrictionToSynchronizedIntervalsPartIII §5.18(d)). None creates a cycle; a word "used by the Check only" beside each, or the entry on the line, would keep the lines complete.

## N03 — The third Check of 3.10 gives "ColdPage (4)–(9)" as the laws of branch actions

Clauses (7) and (8) are about evaluation and restriction, and all thirteen clauses of the cold page are for live slots; "(4)–(6) and (9)" is the range meant. A plus slot that is not live is tuned once heard by the definition of tuned alone.

## Questions for the author

- Item 7 of "What the manuscripts state" calls B0 "an infinite power of two". In the text I read, Definition 18.1 (p. 476) fixes B0 within a factor of two of a quantity whose notation did not survive extraction, so I could not confirm that it is infinite. Is that read from the definition of that scale elsewhere in the manuscript, and where?
- Item 1 points to clause (b) of the twelfth section of RestrictionToSynchronizedIntervalsPartVIII for the passage from negligible to exact. That part has no design yet; does its filed twelfth section state the passage in a clause (b)?

## Adversarial table

Values are mine, computed from the README's formulas and from the supplier sections as they stand (the six open roadmaps at their heads, the HyperfiniteLengthCategories parts and VerticalFluxReduction as board designs, Parts I and III of this family as their accepted designs).

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1(a) live ⇒ plus; μ_s + 1 ≤ ports | band (1, 2), t = 1; band (1/bar, 2/bar), t = 1; loft = 3, 1/2 | slotCap < floorWide < v(basic) < loft, bar (PartII §1.1(b)); first slot: 1 ≤ loft, 1 ≤ bar², 2 ≤ slotCap; second: 1/a = bar > slotCap, plus and not live; loft² + 2 − (loft + 1) = 7, 0.75 | holds, inclusion strict | none |
| 1.1(b)–(c) jingles, listening | i = 0; U = ⊥ | jingle(0) = vx(1, ports, 1); library: listen under Pages only, s plus, no fullness | holds as stated | none |
| 1.2(a)–(c) | which page each clause uses | library: listen_br and Hear.shift without the plus page, Hear.low with it and s plus, x ≤ ports | hypotheses match clause by clause | none |
| 1.2(d) step law | plane model, P and φ(S) distinct lines; mirror D′ | D(φS ⊔ P, P) = 2 − 1 = 1 = D(φS, P); from PartIII §2.8(b), D(V ⊔ P, P) = D(V, P ⊔ P) + D(P, P) = D(V, P); D′ gives 0 and 1 | holds for D, fails for the mirror | none |
| 1.3(a) every width | x = 0, 2.5; leakages (0, 1, 0, 1) | x̂ = 1, 3; mean value with F = −spill, n = 3: 3·(0 − 1) = −3 ≤ −1 at i = 0, 2; with 1.2(d) left side ≥ 0 so spill(x̂) ≤ 0 | holds; step law needed | none |
| 1.3(b) vertical stability | ht A = 1/2 at width μ_s | Pass(μ_s, μ_s, A) asks μ_s + 1/2 ≲ μ_s, false; at μ_s + ht A it holds | holds at the enlarged width | none |
| 2.4(a′) split, beats | f(σ) = 6, 5 with j = 1, a beating at 2; a(i) = i | 6 mod 4 = 2: a(0) + (a(2) − a(0)) = a(2) = a(6); 5 mod 4 = 1: a(1) = a(5); a(i) = i: 0 + 2 = 2 ≠ 6 | holds; beat at j + 1 needed | none |
| 2.4 bit convention | f(σ) = 5 | 5 mod 2 = 1 ≥ 1, 5 mod 4 = 1 < 2, 5 mod 8 = 5 ≥ 4, 5 mod 16 = 5 < 8: bits 1, 0, 1, 0 = ⌊5/2^j⌋ mod 2 | agrees with `Nat.testBit` | none |
| 2.4(c′) unpacking | f constant on two points; Γ empty | a(i) = A(invFun f (i mod 2^k)); f(σ) mod 2^k = f(σ); no a for A_σ ≠ A_τ; Γ empty: no value of A to take | injectivity and nonempty Γ needed | none |
| 2.5(a) small scalars | i = 0, 1 | br(s, vert 0) = 0, br(s, vert 1) = id; scalar(X, 0) = 0, scalar(X, 1) = id | holds | none |
| 2.5(b) fork | order of the triple against PartIII §3.12 | fork (a, b, z): f = a + z∘b, child_i = a + i·b, z(U) ≤ U; README triple (half₀, half₁, bit) in that order; samples(1) = 8 | matches | none |
| 2.5(c) allowances | k = 3; k = j = 0, i = 0 | steps of 1/4; real difference: x − 1 + 2/n ≤ x true; truncated difference: x + 2/n ≤ x false | holds with the difference in ℝˢ | C01 |
| 2.6 branch stability | k = 2; f ≡ 0 on two branches; A = vert(scalar(1/2)) over ℚ(i) | allowances h, h + 1/3, h + 2/3; all bit matrices 0, A_σ ≠ A_τ unreachable; c = 2 gives vert(1), htB 0 | holds; fit needed | none |
| 3.7(a)–(b) masks | A = 0; A = vert(1), x ≤ y; y = μ_s | MM(s, x, y, 0) = v(x) × ker zone (library MM_zero); (a, a) ∈ MM; ker ev(s, μ_s) = ⊥, height 0 | holds; branch acts on the first coordinate | none |
| 3.7(d)–(e) | hypotheses against the library | MM_width_le: four widths, ≤ₐ at v(G); MM_slot: s live, t ≤ s, widths, μ_s =ₐ μ_t, CheapB | match | none |
| 3.8(a), (a′) | x = ε, y = 2ε; route constants | log y − log x = log 2; 1/x − 1/y = 1/(2ε); s_h^(−c−1) ≤ x/s_h ≤ x/2 as s_h ≥ 2, so 1/y ≤ 2s_hᶜ | holds; moderate 1/x needed | none |
| 3.8(b) peers and meet | (1, 2), (1 + ε, 2); (1, 1 + ε), (1 + 2ε, 1 + 3ε) | meet (1 + ε, 2), 2 ≤ 2(1 + ε); second pair: max a = 1 + 2ε > 1 + ε = min b | holds; 1 ≼ μ_s needed | none |
| 3.9(a), (c) mesh | N = 10: x = 0.37, x = 10; bands (1.05, 2.1), (1, 1.95), (1, 1.05) | ticks 0.3, 0.4; i = 100 = N²; (1.1, 2.1) with 2.1 ≤ 2.2, (1.0, 2.1) breaks b ≤ 2a; (1.0, 1.9) ≤ s; one mesh point in [1, 1.05] | holds; res μ_s ≠ 0 needed | N01 |
| 3.10(a)–(b) transport | res μ_t < res μ_s; res μ_s = 0 | dim X(t) < dim X(s): surjective, not injective; dim X(s) = 0: R = ⊤ | holds | N03 |
| 4.11 menu | depth 2, k = 3, N = 1, ports 11 | 4·24·3·2³·11² = 278 784; tags against the library's pick: 0 ad, 1 notch, 2 voice at plus, 3 gated voice at live | matches | none |
| 4.12 guard theorem | U = ⊥, V(1); k = 0 | both kept by every map, height 0, full, reaches ⊥ or ⊤; logUnit(n)·W ≥ 2 > 2⁰ excludes k = 0 | holds; each tag used once in the route | none |
| 4.13 radix synchronization | the eight fields of the library's RadixSync against (1)–(6), dim, strut; U = V(1) | height, track via table, dim restrict = mass·res x, ev live, ev plus on [0, loft²] with loft² + 2 ≤ ports, br, dim = res W·mass, strut; dim Z = res W·unit | all eight provided | none |
| 4.14 probe law | loft 3, μ_s = log 2; f = 0; U = ⊥ | cuff = 11 − 0.693 = 10.307, μ_s + cuff = 11; emitCols(0)(u, v) = ev(s, c.y)v; height = costCart(c, 0, ⊥) = height of the kernel zone as in 3.7(b) | consistent with 3.7(b) | none |
| 5.15(b) budgets | (3, 2); dg = 4; n = 10, E = 3 | depth 2, 1.386 ≤ 1.792; k = 2 fits, k = 1 fails; ⌊14.43⌋ = 14, 42 ≤ 64, log 60/log 2 = 5.907 | holds | none |
| 5.15(c) guard trim | count against 4.11(a) | 4·8(depth + 1)·k·(N² + 1)³·ports², each factor moderate at g | holds | none |
| 5.16(a) | y = 10, x = 5e¹⁰; the chain to idx | log x = 11.61 ∈ [5, 20]; Qbits = 2^(idx^510000001), log l ≤ 2·log 2·idx^510000001 ≤ idx^510000002 | holds | none |
| 5.16(b) low, thin | j = 0; thin against precision | ratio (l/log log l)/log Slack_1 ≥ idx/(C·log 2·log log l), infinite; log Slack_0 ≈ l > l/log log l; Slack_1 = 2^⌊Qbits/idx⌋ > C·Qbits ≥ log precision | holds; j > 0 and the ceiling needed | none |

## Verified sound

- **Library locators (all 16 sections, not a sample).** I read the ten files of OAI26lib at the commit the manifest gives (Dense/Echo, Ribbon, Harp, Bench, Rig, Sleeve, Trim; Rebase/MM, Peer; ScaleOracle; 1 262 lines) and compared every clause of 1.1–5.16 with its declaration: hypotheses, which pages are in scope, and conclusion. Every declaration name in the sixteen Locator lines exists in the file named (about 125 names), and the twelve renamings listed in the Conventions are as the library has them. No clause is stronger than its declaration.
- **Manuscript locators.** OAI26TSF Theorem 17.15 (p. 467), Definition 17.16 and Theorem 17.17 (p. 472), Definitions 18.1 (p. 476) and 18.9 (p. 489), and OAI26BSD Definition 3.62 (p. 85): number, title and printed page read on each page's running head; the six descriptions agree with the text, except the wording of R01 and the point under Questions.
- **Supplier citations resolved.** 13 suppliers; the 53 sections their `*Needs:*` lines cite, each opened: RestrictionSpacesOfStations §§1.5–1.7, 3.13, 5.19; its Part II §§1.1–1.4, 2.7, 3.8, 3.9 (clauses (1), (3)–(5), (7)–(9) as numbered), 3.13, 3.16, 5.19; its Part III §§1.1, 1.3–1.5, 2.7–2.10; InterpolationAtRetainedPlacesPartII §1.9 and PartIII §1.1; ExtractionOfGaussianFlags §1.1 (these six at their open heads); HyperfiniteLengthCategories §§2.5, 3.6, 4.9, 4.11, its Part II §§1.1, 1.2, 2.6, 2.7, 5.14, Part III §§2.5, 2.8, 3.9, 3.12–3.14, 4.16, Part V §1.1, and VerticalFluxReduction §1.1 (accepted board designs); RestrictionToSynchronizedIntervals §4.12 and its Part III §§1.3, 1.7, 2.11, 3.12, 3.13, 4.15, 5.16–5.18 (accepted board designs, both in the merge order on the board's main branch, Part III directly after InterpolationAtRetainedPlacesPartIII). Each section exists under the id cited and states what is used. The conventions' table of short references agrees with all thirteen.
- **Pinned declarations.** `Function.invFun`, `Function.leftInverse_invFun` (Mathlib/Logic/Function/Basic.lean); `Nat.floor_le`, `Nat.lt_floor_add_one`, `Nat.le_ceil`, `Nat.ceil_lt_add_one` (Mathlib/Algebra/Order/Floor/Semiring.lean); `Real.log_le_sub_one_of_pos`, `Real.log_le_self`, `Real.log_nonneg` (Mathlib/Analysis/SpecialFunctions/Log/Basic.lean); `NumberField.Embeddings.card`; `IsGalois.card_aut_eq_finrank`; `Nat.pow_log_le_self`; `Fintype.equivFin`; Lean core `Nat.mod_mod`, `Nat.mod_mod_of_dvd`, `Nat.testBit_eq_decide_div_mod_eq`: all present at the pins with the statements the README gives. The pinned Tau Ceti has none of the carriers (searched for plates, slots, marquees, length categories, radix synchronization).
- **Dependency direction.** Output of the check:

      candidate: RestrictionToSynchronizedIntervalsPartIV is not in the merge order yet; checked as if placed after InterpolationAtRetainedPlacesPartIII (the intake inserts it when its design is accepted)
      depcheck: 169 roadmaps, 961 edges, 0 problem(s)

  No UPWARD and no CYCLE line. No roadmap of the never-cite list is cited. No `gap:` token, no "must provide" line; the plan declares no supplier addition.
- **Section needs.** The check read the six open suppliers at their heads and reported 72 lines, all of the form `UNRESOLVED: … HyperfiniteLengthCategoriesPartIII §3.9: no roadmap has that name`, for seven suppliers: HyperfiniteLengthCategories (10), its Part II (15), Part III (16), Part V (1), VerticalFluxReduction (1), RestrictionToSynchronizedIntervals (1) and its Part III (28). No CYCLE, HELD, NO-NEEDS or UNSECTIONED line. I read every `*Needs:*` line against its route: each route step lands on a listed item; signs and full names are used throughout; no line holds anything but prerequisites.
- **Duplication and ownership.** Searched main and the open roadmaps for peers, MM at the zero family, jingles, attuned cuts, the guard menu, bit matrices, ribbons, mesh slots, the evaluation leakage, the probe law, "live slots are plus slots", RadixSync, the winding lemma and heard slots: only RestrictionSpacesOfStationsPartIII §2.10 defines RadixSync, and it is cited. Nothing is restated.
- Overlap check: read RestrictionSpacesOfStationsPartIII, RestrictionSpacesOfStationsPartII, InterpolationAtRetainedPlacesPartIII (scope and the sections cited), InterpolationAtRetainedPlacesPartIV and PartV (by search); nothing shared. Plus slots, MM, Sync and RadixSync, quotes and costCart are theirs and are cited here, not owned.
- **Completeness.** Five layers, sixteen sections, each with statement, route, `*Needs:*`, Checks, status and locator; the Checks of all sixteen sections read, all true on my computation (N01 and N03 concern wording), each telling the stated object from a named wrong variant. The layers are the roadmap's own: Layer 3 joins two files of one library folder with one of another, Layer 5 one of each; the order 1 < 2 < 4 and 3 < 4 is forced (2.6 needs 1.3; 3.10 needs 1.1 and 1.2; 4.11 needs 2.4 and 3.10), and nothing says the roadmap follows a source.
- **Lean.** A design has no `Suggested.lean`; this lane does not elaborate. Nothing was probed in Lean.
- Downstream use: the guard theorem (4.12), 10 clauses: plain plates → RestrictionSpacesOfStationsPartII §2.7; Pages → §3.16(a) there; PlusPage → §5.19(a) there; marquee → RestrictionToSynchronizedIntervalsPartIII §5.16; rig → 4.11(b) (dial → PartIII §5.18(d), fit → 2.4, 1 ≺_v(G) N → HyperfiniteLengthCategoriesPartII §§1.1, 1.2); U ∈ Sub V(1) → HyperfiniteLengthCategoriesPartIII §3.9; height of the zone → RestrictionSpacesOfStations §5.19; Guards and guard maps → 4.11(a), (c); image ≤ → HyperfiniteLengthCategoriesPartIII §3.12; attuned → 4.11(d) with 3.10(b).
- Downstream use: radix synchronization (4.13(c)), 4 clauses: attuned → 4.11(d); zone of spread U → RestrictionToSynchronizedIntervalsPartIII §5.16(c); grid action and W → the marquee, §5.16 there; RadixSync → RestrictionSpacesOfStationsPartIII §2.10.
- Downstream use: the probe law (4.14(d)), 8 clauses: Quota small → RestrictionSpacesOfStationsPartIII §2.9(a); client and cart → §2.9(b) there; full → RestrictionToSynchronizedIntervalsPartIII §5.18(b); tube → 4.14 (parcel §5.18(a), link §5.17(b), emitCols RestrictionSpacesOfStationsPartIII §2.8); U^Ports → ExtractionOfGaussianFlags §1.1(a); preimage → HyperfiniteLengthCategoriesPartIII §3.12(b); height → RestrictionSpacesOfStations §5.19(a); costCart → RestrictionSpacesOfStationsPartIII §2.9(c). The three statements were taken from the plan's consumer entry for RestrictionToSynchronizedIntervalsPartVIII and the filed "Why it matters".
- Source independence: 16 passages compared with 3 sources (6 manuscript descriptions, 10 docstrings of the library), one shared (R01, 19 words); largest share OAI26lib, 16 of 22 locators; contents compared with OAI26lib's file list (7 of the 30 files of its Dense folder, 2 of Rebase, 1 above them): independent.
- Research link: the guard theorem and radix synchronization are steps of the machine-written formal proofs in the OpenAI Math Release (OpenAI, 2026) of the rank and zero statements for elliptic curves over ℚ and of finiteness of Tate–Shafarevich groups, reached through RestrictionToSynchronizedIntervalsPartVIII; rests on the README's Summary and on OAI26lib's files, not on a refereed text.
- Scope: in scope by a maintainers' decision — decision 1 (roadmaps whose headline targets and central notions are carried by one of two formal Lean developments): it meets the tests of published mathematics, personal mathematics and importance for OAI26lib, where I read the declarations play, Attuned.radix, Hear.ev, stable_br and probe_eq. Field: mathematics (number theory by nonstandard length categories). No cited author matches the pull request's author.
- **Fidelity.** Compared section by section with the filed text (board issue 42330): the scope, statuses, owned-elsewhere and conventions paragraphs, §§1–16 clause by clause, and the seven items of §17. Statements, hypotheses and quantifiers agree; every status is T1 (4.11 definitions, (a) T1) and "proved in the collection's Lean development" as filed; (a), (c) of §4 and (a) of §8 stay targets beside the added 2.4(a′), 2.4(c′), 3.8(a′); the end goal opens the Summary. Citations follow the suppliers' heading ids; route steps that the filed text supports by RestrictionSpacesOfStationsPartIII §5(a) are supported here by clause (1) of the cold page, which states the identity used.
- Filed text: 17 sections compared; departures: none

## Not verifiable

- That B0 of OAI26TSF Definition 18.1 is infinite: the notation of the quantity it is compared with is lost in the text I read (Questions).
- The content of clause (b) of the twelfth section of RestrictionToSynchronizedIntervalsPartVIII: that part has a filed text and no design; I did not find the clause in the filed text.
- That height adds over the power V(c.x)^Quota in the third Check of 4.14: RestrictionSpacesOfStations §5.19(a) states ht(ΠU) = Σ ht(U_i), which gives it; I did not trace the smallness condition on Quota in that supplier.
- Automatic checks set aside as false positives: the 72 unresolved lines of the section check. Each names one of seven suppliers that exist as accepted board designs and are not yet on main or in a roadmap pull request; I opened every one of the cited sections in those designs and each is there under the id cited.

## Source issues

- none

## For the human reviewers

- Licence: the README keeps many of the library's identifiers as its prose names (jingle, voice, wind, half₀, half₁, chair, shape, tube, cuff, pick, select); the filed text reports the repository as Apache-2.0 with the copyright line unfilled. I did not read the licence file.
- Scope: every source is machine-written and unrefereed (OAI26lib, OAI26TSF, OAI26BSD, all OpenAI, 2026); the scope rests on the maintainers' decision 1 alone.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "a35fed9a9053b4b7dfa1208475f9dd2742cb4df6", "job": "REV-DESIGN-RestrictionToSynchronizedIntervalsPartIV", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x68"} -->
