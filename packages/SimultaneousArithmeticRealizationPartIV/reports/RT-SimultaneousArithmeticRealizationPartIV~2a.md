<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44999#issuecomment-8055191830 -->
Red team round 2 pass a (claude) of 7bdcc1e

Verdict: accepted

**Source independence:** 15 passages compared with 2 sources (OAI26TSF at Definition 9.2, Definition 9.4, Example 9.5, the three parts of Theorem 9.6 and the two passages of p. 230; OAI26lib at the docstrings and statements of Cash/Tensor, Cash/Receipt, Tag/Competition, Cash/Batch and Bridge/Link), none shared beyond formulas, declaration names and the two-word name "width knob"; largest share OAI26lib, 13 of the 13 Locators lines (OAI26TSF on 3 of them and in the closing comparison); contents compared with the folders of OAI26lib and with Section 9.1 of OAI26TSF: independent (Layer 1 draws on Lesson and Ord, Layer 2 on Cash and Ord, Layer 3 on Cash and Tag, Layer 4 on Bridge, Stock and Tag; the orders 1.2 → 2.3 → 2.6 → 2.7 → 3.8 → 3.10 → 3.11 and 4.12 → 4.13 are forced by the Needs lines). Of the 31 library files, 5 were read in this pass; the other 26 were not (see Not verifiable and the last section).

**Research link:** 3.8(e) and 3.10(d) are the formal library's form of Theorem 9.6 (tensorization of optimal scores) of OpenAI (2026), *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, used through its Theorem 9.27 (simultaneous arithmetic realization). Rests on the README Summary and on OAI26TSF pp. 228 and 260, both read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance for OAI26lib and OAI26TSF (openai/math, 2026, unrefereed; Cash/Tensor, Cash/Receipt, Cash/Batch, Bridge/Link and pp. 227–233, 260 read). Field: mathematics (an entropy calculus inside a number-theory programme). The sources' author, OpenAI, is not the pull request's author.

**For the human reviewers:** this review raises 5 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Second pass. Every finding, small correction and format note of round 1 is repaired at this head or was answered with a reason that I tested and found right; no repair introduced an error. The full pass was run again: all 13 sections and the Lean file were read whole, every inequality among the scales and every Check with a value was recomputed, the supplier clauses that can be read were opened and instantiated, and the manuscript locators were read at their printed pages. No stated result is false or unsupported. Accepted; one small correction and one format note, none blocking. One matter of order (five suppliers that are design submissions in no merge order) is not the author's to repair and is put to the human reviewers.

Source independence: 15 passages compared with 2 sources (OAI26TSF at Definition 9.2, Definition 9.4, Example 9.5, the three parts of Theorem 9.6 and the two passages of p. 230; OAI26lib at the docstrings and statements of Cash/Tensor, Cash/Receipt, Tag/Competition, Cash/Batch and Bridge/Link), none shared beyond formulas, declaration names and the two-word name "width knob"; largest share OAI26lib, 13 of the 13 Locators lines (OAI26TSF on 3 of them and in the closing comparison); contents compared with the folders of OAI26lib and with Section 9.1 of OAI26TSF: independent (Layer 1 draws on Lesson and Ord, Layer 2 on Cash and Ord, Layer 3 on Cash and Tag, Layer 4 on Bridge, Stock and Tag; the orders 1.2 → 2.3 → 2.6 → 2.7 → 3.8 → 3.10 → 3.11 and 4.12 → 4.13 are forced by the Needs lines). Of the 31 library files, 5 were read in this pass; the other 26 were not (see Not verifiable and the last section).

Research link: 3.8(e) and 3.10(d) are the formal library's form of Theorem 9.6 (tensorization of optimal scores) of OpenAI (2026), *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, used through its Theorem 9.27 (simultaneous arithmetic realization). Rests on the README Summary and on OAI26TSF pp. 228 and 260, both read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance for OAI26lib and OAI26TSF (openai/math, 2026, unrefereed; Cash/Tensor, Cash/Receipt, Cash/Batch, Bridge/Link and pp. 227–233, 260 read). Field: mathematics (an entropy calculus inside a number-theory programme). The sources' author, OpenAI, is not the pull request's author.

## Round 1, finding by finding

**Pass a F01 and pass b F01 (P2), the bare supplier citations and the five suppliers in no merge order: answered "not actionable in this package"; the reason holds, and the finding is not raised again.** What was repaired: the one supplier that had gained an open pull request is now signed ("SimultaneousFeasibilityOfPricesPartIII §4.13" on the Needs line of 1.1 and twice in the Dependencies of Layer 1), and the Conventions say how the remaining bare ids read ("such an id always names a section of the roadmap written before it, never a section of this roadmap, even where the numbers agree"). The reason given for the rest is that a signed citation of a roadmap that is neither on main nor an open pull request is refused by the section check. I tested it: on a scratch copy of the README in which only the citations of SimultaneousArithmeticRealizationPartII on the Needs lines carry the sign, the section check prints 39 lines of the form `UNRESOLVED: … SimultaneousArithmeticRealizationPartII §3.6: no roadmap has that name`; on the README as it stands it prints none. I also checked that the bare form creates no false edge inside this roadmap: `SimultaneousArithmeticRealization 2.7` stands on the Needs line of 1.2, and if the tool read it as this roadmap's 2.7 the chain 1.2 → 2.7 → 2.3 → 1.2 would be reported as a cycle; no cycle is reported. The state of the five suppliers is unchanged: SimultaneousArithmeticRealization, SimultaneousArithmeticRealizationPartIII, ActivationOfProjectedProducts, ActivationOfProjectedProductsPartII and SimultaneousFeasibilityOfPrices are on no line of `merge-order/ORDER.txt`, not on main and not among the open roadmap pull requests; their board folders hold a filed text and reports only. That is a decision about the order of supply and is in the last section.

**Pass a C01 and pass b C01, the Check on the junk value of the award: repaired.** The Check of 2.3 now reads "The junk value does not occur … It does not occur in any theater: every pile on a shape a has e ≤ vol(a), with no hypothesis on the theater (4.13(a), which this Check alone uses; 2.3 does not need 4.13)". Recomputed: merit ≤ score = −ht + L·e − 2L·toll ≤ L·e ≤ L·vol(src), with ht, toll, ramp ≥ 0 and L ≥ 10^6; and the library's `Pile.cap` takes no hypothesis (Bridge/Link.lean, read). No new error.

**Pass a C02, the route of 3.8(d): repaired.** The route is now the induction over all finite families ("take π true on min(2^d, #Λ) elements … the hypothesis of induction applies to the subfamilies q|π and q|¬π themselves, each indexed by its own subtype of Λ"), which is the library's `Receipt.Series.depth` step for step, including `Fintype.sum_subtype_add_sum_subtype` (Cash/Tensor.lean, read; the Mathlib name exists at the pin). Recomputed at d = 0 (empty: award ≤ 0; one member: award + fee/G), at #Λ = 2 (Σ(award + fee/G) + fee(v₁ + v₂)/G ≤ Σ(award + 2·fee/G)) and at π true everywhere (the empty side contributes ≤ 0). The added remark on what a literal use of (f) would need is true.

**Pass a C03 and pass b C02, the declaration about free variables: repaired.** `Suggested.lean` declares nothing; its docstring names 3.8(e), 3.10(d) and 4.13(a) with (g) and the carriers each lacks, and says why 3.8(f) is not stated. The README agrees in three places (the Summary's "Its combinatorial core is a lemma on set functions", the Conventions' "The roadmap's Lean file states nothing", the heading of 3.8(f) without a Lean name).

**Pass a C04 and pass b C03, the Needs lines: repaired.** The items asked for are there: 2.6 lists ActivationOfProjectedProductsPartII 1.2 and SimultaneousFeasibilityOfPrices 1.5; 4.13 lists §2.3 and SimultaneousArithmeticRealization 1.1; 3.9 lists SimultaneousArithmeticRealization 1.1; 2.3 lists SimultaneousArithmeticRealization 2.7 and 2.9. The Dependencies paragraphs repeat the Needs lines item for item (compared for all 13 sections). One item of the same kind remains (C01 below).

**Pass a N01, the word "lanes": repaired.** 4.13(f) opens "Let D be the set of lanes of the stage (SimultaneousArithmeticRealization §2.8), not the unit of D/Z" and indexes by D ⊔ D; the Check "Pages count slots" and the bullet on letters with several uses agree (2·#slots·#D slots on each side).

**Pass b N01, "studio": repaired** ("the letter environment `lab r` of a shard").

**Pass b N02, the id of the section added to EntropyAndSourceCoding: disputed, and the dispute is right.** Two open pull requests each add a section 1.4 to EntropyAndSourceCoding: that of PressureLawsAndTaggedPacketsPartV ("Entropy of products of independent labels in groups") and that of EntropyProfilesAndGaussianModels ("The equality case of relabelling"), and the second roadmap is earlier in the merge order (line 555 against 581). The description the README uses names the section whatever id it takes. I checked the two statements it compares with: the second statement there with B trivial is H(φ(Y + X)) + H(Y) ≤ H(φ(Y)) + H(Y + X), the Shannon form of 1.1(d), and the triangle form of the first with (X, Y, Z) = (−x, z, y) is H(z) + H(x + y) ≤ H(x + z) + H(z − y), the Shannon form of 1.1(e).

## C01 — The Needs line of 4.13 omits the section that owns the earnings of a trace, which 4.13(c) states a bound with

4.13(c) asserts ht(p) + wt(K)·Σ_(v∈S) earned(v) ≤ Σ_(ρ∈roots τ_F) ht(ρ). The supplier contracts of this README give "traces with their earnings" to ActivationOfProjectedProducts §3.6 and list its uses as "Conventions, 4.12(c)" only; the Needs line of 4.13 (and the Dependencies paragraph of Layer 4) lists §§1.1, 3.7, 3.8, 4.9, 5.12 and 5.13 of that roadmap but not 3.6. The section is reached through §4.12, so no order changes. Add `ActivationOfProjectedProducts 3.6` to the Needs line of 4.13 and to the Dependencies paragraph, and "4.13(c)" to the contract entry.

## N01 — The Check "The identity part" of 2.6 quotes the leaf (e) without its hypothesis Rolling(t); "under Rolling(t)" would make the sentence match (e) and 2.3(d), which it compares.

## Verified sound

**Suggested.lean** (0 declarations, the module docstring and the one import read). No declaration, so no binder, section variable or elaborated type to compare; no `set_option`, no `sorry`, no `def`; `Mathlib/Basic/Real/Basic.lean` exists at the pin. Headline theorems of the README: 3.8(e), 3.10(d), 4.13(a) with (g). None is statable: neither pinned library declares a theater, kit, deck, shard, pile or receipt (searched by object in the pinned Mathlib and Tau Ceti), and each is named in the docstring with what it lacks. 3.8(f) is statable from Mathlib alone and is rightly left out: it is about an arbitrary real function on finite sets. No padding, nothing forced through a stand-in.

**Running table of targets** (13 sections; the Lean file has no declaration).

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Scales (S1)–(S3), (D1)–(D3) | J = 10^6, general | G ≥ L^32 ≥ l^1024 ≥ J^1024; 4L ≤ L² ≤ G^(1/16) ≤ M_I; H ≤ (2^J)^(J^4) = 2^(J^5); dust ≤ 10^(−6); 4N² ≤ M³ ≤ 1/ε, so εN ≤ 1/(4N) | hold | none |
| 1.1(d) | f = id; f = 0; Shannon form | id: both sides H₀(s ∪ t, x + y); 0: H₀(s, x) ≤ H₀(s ∪ t, x + y); H(X) − H(fX) = H(X ∣ fX) ≤ H(X + Y ∣ f(X + Y)) | consistent | none |
| 1.1(d) route through SimultaneousFeasibilityOfPricesPartIV §2.4(c) | A = roots(t, 0), signals x and −y, G = A + tap(x, 0) | the clause gives H(G; f∘x − f∘(−y)) ≤ H(G; x + y) + p with p the bid of A + x@(−1) + (f∘x)@0, which is 1.1(c) | matches the clause as written there | none |
| 1.1(e) | x = y = 0; route through SimultaneousFeasibilityOfPricesPartIII §4.13(c) with (x, x′, z) = (−x, y, z); library route through (z, z) and (a, a′) ↦ a − a′ | 0 ≤ Σ e(ρ); the clause gives H(G; −x − y) ≤ H(G; z + x) + H(G; z − y) + p_τ(A + z@(−1)); (z + x, z − y) ↦ x + y and H₀(s, z − z) = 0 | holds on both routes | none |
| 1.1(b) and the Checks | s = ∅; one root of rate log 2; a constant on s with Σ e > 0 | 0; log 2 ≈ 0.693147 and −log 2; a constant would have H₀ = Σ e > 0 against entropy 0 | consistent | none |
| 1.2(a) | i = 0, i = 2N − 1; null pile | rise = 10N and 5; rank ≤ 10N·n·ent, over Z = n·E: ramp ≤ 10N·e; 0 = 0 | holds | none |
| 1.2(b), (c) | one-point shard; G = 2, G = 10^6 | E = 2nN·W and 4nN·W, e halves; 2G² ≤ G³ (8 ≤ 8; 2·10^12 ≤ 10^18) | holds | none |
| 2.3(a)–(d) | zero noises and the null pile; an unbounded set of merits; vol(src) ≤ H² | score = merit = 0; `exists_lt_of_lt_csSup` needs nonemptiness only (read at the pin); dust^8·10N·H² ≤ dust^8·H³ = dust^5 | holds | none |
| 2.4, Stain and (d) | composition of stains at h∘g; f = g = 0 on D ≠ 0 | solo_z(h∘sig_z) ≤ solo_y(h∘g∘sig_y) ≤ solo_x(h∘g∘sig_x); ent(left)/#b + ent(right) = ent(map(x, f)) + ent(x) − ent(map(x, f)); a cut would force ent(deck x) = 0 | holds; the negative control works | none |
| 2.5(a)–(c) | g = 0, κ = x; a = b = 0, f = g = id, κ = 0; the role swap in (c) | c∘((f, g), g) = (f, 0) = inl∘f, c∘inl = id; equality up to δ(x); ent(x) ≤ ent(x) + δ(x); (b) with (f, g, a, b) := (q∘g, p∘f, b, a) needs ent(map(κ, p∘f)) = 0, which holds | holds | none |
| 2.6(b)–(e) | the fee arithmetic at H = 10^6; the identity part | ε = η·Z(r) gives slack η; 2L/G^100 ≤ 1/G^65; 3/H³ + 1/H^62 + 2/H ≈ 2·10^(−6) ≤ 1; G·H·(dust^5 + dust^64) ≤ 2/H³ | holds | none |
| 2.7(a)–(d) | Λ empty, a point; P and ¬P; the pad on a fair roll and on {0, 1, 2} | vol 0; the projection of Σ plants to (¬P, P) is prod(mist_b, mist_a); 2·toll = e, score = −ht ≤ 0; on the unfair roll score = −ht + L·e/3 > 0 | holds; fairness is needed | none |
| 3.8(a)–(e) | Λ empty, one, two members; d = J^5 | #Λ·H ≤ H²; fee(Σv) ≤ Σ fee(v) needs #Λ ≥ 1 (dust/G > 0 against 0); (J^5 + 1)/G ≤ 2/J^1019 ≤ 1/2; fee/2 + dust^5 ≤ fee | holds; agrees with Cash/Tensor.lean, read line by line | none |
| 3.8(f) | d = 0; Λ = {1, 2}, a = 0, c = 1, F = 0, 1, 1, 4; S = {λ}, T = ∅; c = 0 | ∅ and singletons; all six split instances hold and F({1, 2}) = 4 = Σ(a + 2c), while Σ(a + c) = 2 fails; c_λ ≥ −F(∅) ≥ 0; the case c = 0 is `Finset.le_sum_of_subadditive`, which at the pin asks f 0 ≤ 0 | holds; the depth factor is needed | none |
| 3.9(a)–(e) | the starter; the loss without its last term; e(x_q) > e(x_p) + ε^8 | room ≤ N^10/4 + 2N^9 + 1 ≤ N^10, trim ≤ s^5/4 + 2N·s^6 ≤ s^5; 3/(4N) + ε^16 ≤ 1/N; equal losses with different rates; ε^9 < 2ε^16 against 2ε^7 ≤ 1 | holds; agrees with Tag/Competition.lean | none |
| 3.10(a)–(e) | I empty; Λ a point | #Λ·M_I ≤ H²; toll(nil) ≤ #I·M_I ≤ M_I²; award ≥ −(2L·M_I² + dust^5) ≥ −M_I³; ht ≤ L·M_I + dust^64 + M_I³ ≤ M_I⁴ | holds; agrees with Cash/Batch.lean | none |
| 3.11(a)–(d) | J empty; the twin against the fountain | G³ ≤ M_I; award(receipt(lift b)) ≤ award(lift(receipt b)) ≤ award(receipt b) ≤ merit + dust^64; e(twin) = vol Pair/2 | holds | none |
| 4.12(b) | one seat of rate log 3 with D/Z = 1; the empty context | log 3 ≈ 1.098612; 0 = ent(point) | consistent with 1.1(b) | none |
| 4.13(a), (b), (g) | fountain(a); the null pile's run | e = vol(a), so the cap is attained; 0 = 0; Rolling = traffic ∧ cap, and the cap always holds | holds; `Pile.cap` has no hypothesis | none |
| 4.13(d)–(f) | d·e(x) against 1.1(b); slots of Pair(r) | d·Σ e(ρ) with one root of rate e(x); 2·#slots·#D on both sides | consistent | none |

**Counts.** Declarations read: 0 (the file has none). Targets read: 13 sections, 58 lettered clauses, with the Conventions, the comparison, the consumers, the scope and the contracts. Checks tested: 41; 40 hold by my computation, and the forty-first ("The empty root set" of 1.1) is consistent with 1.1(b), its word "exactly" resting on a clause of ActivationOfProjectedProducts that I could not open; none is vacuous or a restatement (each of 2.4, 2.7, 3.8 and 3.9 has a negative control that I recomputed). Locators verified: 10 of OAI26TSF at their printed pages (Section 9.1 and Definitions 9.1–9.3, p. 227; Definition 9.4, Example 9.5, Theorem 9.6, p. 228; the two passages of p. 230; Lemma 9.7, p. 231; the proof of Theorem 9.6, p. 233; Theorem 9.27, p. 260) and the declaration names of 5 library files (Cash/Tensor 10 of 10, Cash/Receipt 29 of 29, Tag/Competition 12 of 12, Cash/Batch 16 of 16, Bridge/Link 20 of 20). Mathlib declarations checked at the pin: 11 of 11 exist in the files named (`csInf_le` and `exists_lt_of_csInf_lt` are the declared duals of `le_csSup` and `exists_lt_of_lt_csSup`; `Fintype.sum_sigma` and `Fintype.sum_subtype_add_sum_subtype` are the additive forms). The six lines of the comparison with the manuscript agree with the text (score, mean of tier suprema, v/E_65 + δ_8, E_27·v + δ_8, the charge counting noise volume, the converse, the maximum zero of Example 9.5, the capacity E_26·v).

**Sibling citations checked: 155 on the Needs lines** (table below), and in prose PressureLawsAndTaggedPackets §§2.3 and 2.12, PressureLawsAndTaggedPacketsPartIII §§3.7 and 4.9(d), PressureLawsAndTaggedPacketsPartXI §§2.6 and 3.10 and its Layer 2, SimultaneousFeasibilityOfPricesPartIII §5.14, SimultaneousFeasibilityOfPricesPartII §5.17(e), ChannelCoding §1.4 and SimultaneousFeasibilityOfPricesPartIV §5.20: each exists with the content named. The clause letters used of PressureLawsAndTaggedPacketsPartV §1.2 were each opened: (a) ent(mk(c, 0, p)) = ent_c(p); (b) the StartsGE rank bound, pull-back, injective maps, subadditivity on pairs; (c) last clause, the entropy form of data processing for a full deck; (d) the triangular law and ent(map) ≤ ent; (f) δ ≥ 0 and the fusion loss 3w·δ.

**Ownership.** No roadmap on main or at an open head states receipts, awards or their tensorization (searched by object); `Suggested.lean` declares no name. No supplier addition is made (`additions.json` is empty) and none is needed: nothing is left "to be provided". The change is confined to the package folder.

**Dependency check.**

```
depcheck: 125 roadmaps, 570 edges, 0 problem(s)
```

**Section check.**

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); SimultaneousFeasibilityOfPricesPartIII (#8736 at cd8f9a2); PressureLawsAndTaggedPacketsPartV (#8425 at aa68aba); PressureLawsAndTaggedPacketsPartIV (#8422 at 80c867c)
sections: 0 finding(s) against 66e72da51174 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Supplier citations of the Needs lines.**

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | ActivationOfProjectedProducts 1.1 | design submission only; no text in this checkout | not checked in this pass | read by round 1 pass a at that submission's head; see Not verifiable |
| 1.1 | ActivationOfProjectedProducts 3.7 | design submission only; no text in this checkout | not checked in this pass | read by round 1 pass a at that submission's head; see Not verifiable |
| 1.1 | ActivationOfProjectedProducts 3.8 | design submission only; no text in this checkout | not checked in this pass | read by round 1 pass a at that submission's head; see Not verifiable |
| 1.1 | ActivationOfProjectedProducts 4.9 | design submission only; no text in this checkout | not checked in this pass | read by round 1 pass a at that submission's head; see Not verifiable |
| 1.1 | ActivationOfProjectedProducts 4.11 | design submission only; no text in this checkout | not checked in this pass | read by round 1 pass a at that submission's head; see Not verifiable |
| 1.1 | SimultaneousArithmeticRealizationPartII 3.6 | board package (accepted design, in the merge order) | yes | heading and the clause used read in the design text |
| 1.1 | PressureLawsAndTaggedPackets §1.6 | open head | yes | §1.6 reads, tests and ≤; §2.1 the world rules |
| 1.1 | SimultaneousFeasibilityOfPricesPartIII §4.13 | open head | yes | §4.13(c), the triangle, instantiated as in route 1.1(e) |
| 1.1 | SimultaneousFeasibilityOfPricesPartIV 2.4 | board package (accepted design, in the merge order) | yes | §2.4(c), instantiated as in route 1.1(d) |
| 1.2 | SimultaneousArithmeticRealization 2.7 | design submission only; no text in this checkout | not checked in this pass | read by round 1 pass a at that submission's head; see Not verifiable |
| 1.2 | SimultaneousArithmeticRealization 2.8 | design submission only; no text in this checkout | not checked in this pass | read by round 1 pass a at that submission's head; see Not verifiable |
| 1.2 | SimultaneousArithmeticRealization 2.9 | design submission only; no text in this checkout | not checked in this pass | read by round 1 pass a at that submission's head; see Not verifiable |
| 1.2 | SimultaneousArithmeticRealization 3.13 | design submission only; no text in this checkout | not checked in this pass | read by round 1 pass a at that submission's head; see Not verifiable |
| 1.2 | SimultaneousArithmeticRealizationPartII 1.1 | board package (accepted design, in the merge order) | yes | heading and the clause used read in the design text |
| 1.2 | SimultaneousArithmeticRealizationPartII 1.2 | board package (accepted design, in the merge order) | yes | heading and the clause used read in the design text |
| 1.2 | SimultaneousArithmeticRealizationPartII 2.3 | board package (accepted design, in the merge order) | yes | heading and the clause used read in the design text |
| 1.2 | SimultaneousArithmeticRealizationPartII 2.5 | board package (accepted design, in the merge order) | yes | heading and the clause used read in the design text |
| 1.2 | SimultaneousArithmeticRealizationPartII 3.9 | board package (accepted design, in the merge order) | yes | heading and the clause used read in the design text |
| 1.2 | PressureLawsAndTaggedPackets §1.6 | open head | yes | §1.6 reads, tests and ≤; §2.1 the world rules |
| 1.2 | PressureLawsAndTaggedPacketsPartV §1.1 | open head | yes | §1.1 decks, map, prod; §1.2 rank, ent, triangular law, data processing, defect |
| 1.2 | PressureLawsAndTaggedPacketsPartV §1.2 | open head | yes | §1.1 decks, map, prod; §1.2 rank, ent, triangular law, data processing, defect |
| 1.2 | SimultaneousFeasibilityOfPrices 1.1 | design submission only; no text in this checkout | not checked in this pass | read by round 1 pass a at that submission's head; see Not verifiable |
| 1.2 | SimultaneousFeasibilityOfPrices 1.5 | design submission only; no text in this checkout | not checked in this pass | read by round 1 pass a at that submission's head; see Not verifiable |
| 2.3 | SimultaneousArithmeticRealization 2.7 | design submission only; no text in this checkout | not checked in this pass | read by round 1 pass a at that submission's head; see Not verifiable |
| 2.3 | SimultaneousArithmeticRealization 2.8 | design submission only; no text in this checkout | not checked in this pass | read by round 1 pass a at that submission's head; see Not verifiable |
| 2.3 | SimultaneousArithmeticRealization 2.9 | design submission only; no text in this checkout | not checked in this pass | read by round 1 pass a at that submission's head; see Not verifiable |
| 2.3 | SimultaneousArithmeticRealizationPartII 1.1 | board package (accepted design, in the merge order) | yes | heading and the clause used read in the design text |
| 2.3 | SimultaneousArithmeticRealizationPartII 2.3 | board package (accepted design, in the merge order) | yes | heading and the clause used read in the design text |
| 2.3 | SimultaneousArithmeticRealizationPartII 2.5 | board package (accepted design, in the merge order) | yes | heading and the clause used read in the design text |
| 2.3 | SimultaneousFeasibilityOfPrices 1.1 | design submission only; no text in this checkout | not checked in this pass | read by round 1 pass a at that submission's head; see Not verifiable |
| 2.3 | SimultaneousFeasibilityOfPrices 1.5 | design submission only; no text in this checkout | not checked in this pass | read by round 1 pass a at that submission's head; see Not verifiable |
| 2.3 | SimultaneousFeasibilityOfPrices 1.6 | design submission only; no text in this checkout | not checked in this pass | read by round 1 pass a at that submission's head; see Not verifiable |
| 2.3 | PressureLawsAndTaggedPacketsPartIV §2.2 | open head | yes | §2.2 kits, reels, stations, cap, traffic, desk laws; §2.3(a) Grading from traffic |
| 2.3 | PressureLawsAndTaggedPacketsPartV §1.1 | open head | yes | §1.1 decks, map, prod; §1.2 rank, ent, triangular law, data processing, defect |
| 2.3 | PressureLawsAndTaggedPacketsPartV §1.2 | open head | yes | §1.1 decks, map, prod; §1.2 rank, ent, triangular law, data processing, defect |
| 2.4 | PressureLawsAndTaggedPacketsPartIV §2.2 | open head | yes | §2.2 kits, reels, stations, cap, traffic, desk laws; §2.3(a) Grading from traffic |
| 2.4 | PressureLawsAndTaggedPacketsPartIV §2.3 | open head | yes | §2.2 kits, reels, stations, cap, traffic, desk laws; §2.3(a) Grading from traffic |
| 2.4 | PressureLawsAndTaggedPacketsPartV §1.1 | open head | yes | §1.1 decks, map, prod; §1.2 rank, ent, triangular law, data processing, defect |
| 2.4 | PressureLawsAndTaggedPacketsPartV §1.2 | open head | yes | §1.1 decks, map, prod; §1.2 rank, ent, triangular law, data processing, defect |
| 2.4 | ActivationOfProjectedProductsPartII 1.1 | design submission only; no text in this checkout | not checked in this pass | read by round 1 pass a at that submission's head; see Not verifiable |
| 2.4 | SimultaneousArithmeticRealization 2.8 | design submission only; no text in this checkout | not checked in this pass | read by round 1 pass a at that submission's head; see Not verifiable |
| 2.4 | SimultaneousArithmeticRealizationPartII 1.1 | board package (accepted design, in the merge order) | yes | heading and the clause used read in the design text |
| 2.4 | SimultaneousArithmeticRealizationPartII 1.2 | board package (accepted design, in the merge order) | yes | heading and the clause used read in the design text |
| 2.4 | SimultaneousArithmeticRealizationPartII 2.4 | board package (accepted design, in the merge order) | yes | heading and the clause used read in the design text |
| 2.5 | PressureLawsAndTaggedPacketsPartV §1.1 | open head | yes | §1.1 decks, map, prod; §1.2 rank, ent, triangular law, data processing, defect |
| 2.5 | PressureLawsAndTaggedPacketsPartV §1.2 | open head | yes | §1.1 decks, map, prod; §1.2 rank, ent, triangular law, data processing, defect |
| 2.5 | SimultaneousArithmeticRealizationPartII 1.1 | board package (accepted design, in the merge order) | yes | heading and the clause used read in the design text |
| 2.6 | SimultaneousArithmeticRealization 2.8 | design submission only; no text in this checkout | not checked in this pass | read by round 1 pass a at that submission's head; see Not verifiable |
| 2.6 | SimultaneousArithmeticRealization 2.9 | design submission only; no text in this checkout | not checked in this pass | read by round 1 pass a at that submission's head; see Not verifiable |
| 2.6 | SimultaneousArithmeticRealization 3.13 | design submission only; no text in this checkout | not checked in this pass | read by round 1 pass a at that submission's head; see Not verifiable |
| 2.6 | SimultaneousArithmeticRealizationPartII 1.1 | board package (accepted design, in the merge order) | yes | heading and the clause used read in the design text |
| 2.6 | SimultaneousArithmeticRealizationPartII 2.3 | board package (accepted design, in the merge order) | yes | heading and the clause used read in the design text |
| 2.6 | SimultaneousArithmeticRealizationPartII 2.4 | board package (accepted design, in the merge order) | yes | heading and the clause used read in the design text |
| 2.6 | SimultaneousArithmeticRealizationPartII 2.5 | board package (accepted design, in the merge order) | yes | heading and the clause used read in the design text |
| 2.6 | SimultaneousFeasibilityOfPrices 1.1 | design submission only; no text in this checkout | not checked in this pass | read by round 1 pass a at that submission's head; see Not verifiable |
| 2.6 | SimultaneousFeasibilityOfPrices 1.5 | design submission only; no text in this checkout | not checked in this pass | read by round 1 pass a at that submission's head; see Not verifiable |
| 2.6 | PressureLawsAndTaggedPacketsPartIV §2.2 | open head | yes | §2.2 kits, reels, stations, cap, traffic, desk laws; §2.3(a) Grading from traffic |
| 2.6 | PressureLawsAndTaggedPacketsPartV §1.1 | open head | yes | §1.1 decks, map, prod; §1.2 rank, ent, triangular law, data processing, defect |
| 2.6 | PressureLawsAndTaggedPacketsPartV §1.2 | open head | yes | §1.1 decks, map, prod; §1.2 rank, ent, triangular law, data processing, defect |
| 2.6 | ActivationOfProjectedProductsPartII 1.1 | design submission only; no text in this checkout | not checked in this pass | read by round 1 pass a at that submission's head; see Not verifiable |
| 2.6 | ActivationOfProjectedProductsPartII 1.2 | design submission only; no text in this checkout | not checked in this pass | read by round 1 pass a at that submission's head; see Not verifiable |
| 2.7 | SimultaneousArithmeticRealization 2.9 | design submission only; no text in this checkout | not checked in this pass | read by round 1 pass a at that submission's head; see Not verifiable |
| 2.7 | SimultaneousArithmeticRealizationPartII 1.2 | board package (accepted design, in the merge order) | yes | heading and the clause used read in the design text |
| 2.7 | SimultaneousArithmeticRealizationPartII 2.3 | board package (accepted design, in the merge order) | yes | heading and the clause used read in the design text |
| 2.7 | SimultaneousArithmeticRealizationPartII 2.4 | board package (accepted design, in the merge order) | yes | heading and the clause used read in the design text |
| 2.7 | SimultaneousArithmeticRealizationPartII 2.5 | board package (accepted design, in the merge order) | yes | heading and the clause used read in the design text |
| 2.7 | SimultaneousFeasibilityOfPrices 1.1 | design submission only; no text in this checkout | not checked in this pass | read by round 1 pass a at that submission's head; see Not verifiable |
| 2.7 | SimultaneousFeasibilityOfPrices 1.4 | design submission only; no text in this checkout | not checked in this pass | read by round 1 pass a at that submission's head; see Not verifiable |
| 2.7 | SimultaneousFeasibilityOfPrices 1.6 | design submission only; no text in this checkout | not checked in this pass | read by round 1 pass a at that submission's head; see Not verifiable |
| 2.7 | PressureLawsAndTaggedPacketsPartV §1.1 | open head | yes | §1.1 decks, map, prod; §1.2 rank, ent, triangular law, data processing, defect |
| 2.7 | PressureLawsAndTaggedPacketsPartV §1.2 | open head | yes | §1.1 decks, map, prod; §1.2 rank, ent, triangular law, data processing, defect |
| 3.8 | SimultaneousArithmeticRealization 2.8 | design submission only; no text in this checkout | not checked in this pass | read by round 1 pass a at that submission's head; see Not verifiable |
| 3.8 | SimultaneousArithmeticRealization 2.9 | design submission only; no text in this checkout | not checked in this pass | read by round 1 pass a at that submission's head; see Not verifiable |
| 3.8 | SimultaneousArithmeticRealizationPartII 2.3 | board package (accepted design, in the merge order) | yes | heading and the clause used read in the design text |
| 3.8 | SimultaneousArithmeticRealizationPartII 2.5 | board package (accepted design, in the merge order) | yes | heading and the clause used read in the design text |
| 3.8 | SimultaneousFeasibilityOfPrices 1.1 | design submission only; no text in this checkout | not checked in this pass | read by round 1 pass a at that submission's head; see Not verifiable |
| 3.8 | SimultaneousFeasibilityOfPrices 1.5 | design submission only; no text in this checkout | not checked in this pass | read by round 1 pass a at that submission's head; see Not verifiable |
| 3.8 | SimultaneousFeasibilityOfPrices 1.6 | design submission only; no text in this checkout | not checked in this pass | read by round 1 pass a at that submission's head; see Not verifiable |
| 3.9 | SimultaneousArithmeticRealization 1.1 | design submission only; no text in this checkout | not checked in this pass | read by round 1 pass a at that submission's head; see Not verifiable |
| 3.9 | SimultaneousArithmeticRealization 2.7 | design submission only; no text in this checkout | not checked in this pass | read by round 1 pass a at that submission's head; see Not verifiable |
| 3.9 | SimultaneousArithmeticRealization 2.8 | design submission only; no text in this checkout | not checked in this pass | read by round 1 pass a at that submission's head; see Not verifiable |
| 3.9 | SimultaneousArithmeticRealization 2.9 | design submission only; no text in this checkout | not checked in this pass | read by round 1 pass a at that submission's head; see Not verifiable |
| 3.9 | SimultaneousArithmeticRealization 3.12 | design submission only; no text in this checkout | not checked in this pass | read by round 1 pass a at that submission's head; see Not verifiable |
| 3.9 | SimultaneousArithmeticRealization 3.13 | design submission only; no text in this checkout | not checked in this pass | read by round 1 pass a at that submission's head; see Not verifiable |
| 3.9 | SimultaneousArithmeticRealizationPartII 2.3 | board package (accepted design, in the merge order) | yes | heading and the clause used read in the design text |
| 3.9 | SimultaneousArithmeticRealizationPartII 2.4 | board package (accepted design, in the merge order) | yes | heading and the clause used read in the design text |
| 3.9 | SimultaneousArithmeticRealizationPartII 2.5 | board package (accepted design, in the merge order) | yes | heading and the clause used read in the design text |
| 3.9 | SimultaneousArithmeticRealizationPartIII 2.7 | design submission only; no text in this checkout | not checked in this pass | read by round 1 pass a at that submission's head; see Not verifiable |
| 3.9 | SimultaneousArithmeticRealizationPartIII 3.13 | design submission only; no text in this checkout | not checked in this pass | read by round 1 pass a at that submission's head; see Not verifiable |
| 3.9 | SimultaneousFeasibilityOfPrices 1.1 | design submission only; no text in this checkout | not checked in this pass | read by round 1 pass a at that submission's head; see Not verifiable |
| 3.9 | SimultaneousFeasibilityOfPrices 1.5 | design submission only; no text in this checkout | not checked in this pass | read by round 1 pass a at that submission's head; see Not verifiable |
| 3.9 | PressureLawsAndTaggedPackets §2.1 | open head | yes | §1.6 reads, tests and ≤; §2.1 the world rules |
| 3.9 | PressureLawsAndTaggedPacketsPartIV §2.2 | open head | yes | §2.2 kits, reels, stations, cap, traffic, desk laws; §2.3(a) Grading from traffic |
| 3.10 | SimultaneousArithmeticRealization 2.8 | design submission only; no text in this checkout | not checked in this pass | read by round 1 pass a at that submission's head; see Not verifiable |
| 3.10 | SimultaneousArithmeticRealization 2.9 | design submission only; no text in this checkout | not checked in this pass | read by round 1 pass a at that submission's head; see Not verifiable |
| 3.10 | SimultaneousArithmeticRealization 3.12 | design submission only; no text in this checkout | not checked in this pass | read by round 1 pass a at that submission's head; see Not verifiable |
| 3.10 | SimultaneousArithmeticRealizationPartII 2.3 | board package (accepted design, in the merge order) | yes | heading and the clause used read in the design text |
| 3.10 | SimultaneousArithmeticRealizationPartII 2.5 | board package (accepted design, in the merge order) | yes | heading and the clause used read in the design text |
| 3.10 | SimultaneousArithmeticRealizationPartIII 3.13 | design submission only; no text in this checkout | not checked in this pass | read by round 1 pass a at that submission's head; see Not verifiable |
| 3.10 | SimultaneousFeasibilityOfPrices 1.1 | design submission only; no text in this checkout | not checked in this pass | read by round 1 pass a at that submission's head; see Not verifiable |
| 3.10 | SimultaneousFeasibilityOfPrices 1.5 | design submission only; no text in this checkout | not checked in this pass | read by round 1 pass a at that submission's head; see Not verifiable |
| 3.10 | SimultaneousFeasibilityOfPrices 1.6 | design submission only; no text in this checkout | not checked in this pass | read by round 1 pass a at that submission's head; see Not verifiable |
| 3.10 | PressureLawsAndTaggedPackets §2.1 | open head | yes | §1.6 reads, tests and ≤; §2.1 the world rules |
| 3.10 | PressureLawsAndTaggedPacketsPartV §1.1 | open head | yes | §1.1 decks, map, prod; §1.2 rank, ent, triangular law, data processing, defect |
| 3.10 | PressureLawsAndTaggedPacketsPartV §1.2 | open head | yes | §1.1 decks, map, prod; §1.2 rank, ent, triangular law, data processing, defect |
| 3.11 | SimultaneousArithmeticRealization 2.8 | design submission only; no text in this checkout | not checked in this pass | read by round 1 pass a at that submission's head; see Not verifiable |
| 3.11 | SimultaneousArithmeticRealization 3.12 | design submission only; no text in this checkout | not checked in this pass | read by round 1 pass a at that submission's head; see Not verifiable |
| 3.11 | SimultaneousArithmeticRealizationPartII 2.3 | board package (accepted design, in the merge order) | yes | heading and the clause used read in the design text |
| 3.11 | SimultaneousArithmeticRealizationPartII 2.5 | board package (accepted design, in the merge order) | yes | heading and the clause used read in the design text |
| 3.11 | SimultaneousArithmeticRealizationPartIII 3.13 | design submission only; no text in this checkout | not checked in this pass | read by round 1 pass a at that submission's head; see Not verifiable |
| 3.11 | SimultaneousFeasibilityOfPrices 1.1 | design submission only; no text in this checkout | not checked in this pass | read by round 1 pass a at that submission's head; see Not verifiable |
| 3.11 | SimultaneousFeasibilityOfPrices 1.5 | design submission only; no text in this checkout | not checked in this pass | read by round 1 pass a at that submission's head; see Not verifiable |
| 3.11 | SimultaneousFeasibilityOfPrices 1.6 | design submission only; no text in this checkout | not checked in this pass | read by round 1 pass a at that submission's head; see Not verifiable |
| 3.11 | PressureLawsAndTaggedPackets §2.1 | open head | yes | §1.6 reads, tests and ≤; §2.1 the world rules |
| 4.12 | ActivationOfProjectedProducts 1.1 | design submission only; no text in this checkout | not checked in this pass | read by round 1 pass a at that submission's head; see Not verifiable |
| 4.12 | ActivationOfProjectedProducts 3.6 | design submission only; no text in this checkout | not checked in this pass | read by round 1 pass a at that submission's head; see Not verifiable |
| 4.12 | ActivationOfProjectedProducts 3.7 | design submission only; no text in this checkout | not checked in this pass | read by round 1 pass a at that submission's head; see Not verifiable |
| 4.12 | ActivationOfProjectedProducts 3.8 | design submission only; no text in this checkout | not checked in this pass | read by round 1 pass a at that submission's head; see Not verifiable |
| 4.12 | ActivationOfProjectedProducts 4.9 | design submission only; no text in this checkout | not checked in this pass | read by round 1 pass a at that submission's head; see Not verifiable |
| 4.12 | ActivationOfProjectedProducts 4.11 | design submission only; no text in this checkout | not checked in this pass | read by round 1 pass a at that submission's head; see Not verifiable |
| 4.12 | ActivationOfProjectedProducts 5.12 | design submission only; no text in this checkout | not checked in this pass | read by round 1 pass a at that submission's head; see Not verifiable |
| 4.12 | ActivationOfProjectedProducts 5.13 | design submission only; no text in this checkout | not checked in this pass | read by round 1 pass a at that submission's head; see Not verifiable |
| 4.12 | SimultaneousArithmeticRealizationPartII 1.1 | board package (accepted design, in the merge order) | yes | heading and the clause used read in the design text |
| 4.12 | SimultaneousArithmeticRealizationPartII 3.6 | board package (accepted design, in the merge order) | yes | heading and the clause used read in the design text |
| 4.12 | SimultaneousArithmeticRealizationPartIII 1.4 | design submission only; no text in this checkout | not checked in this pass | read by round 1 pass a at that submission's head; see Not verifiable |
| 4.12 | PressureLawsAndTaggedPackets §1.6 | open head | yes | §1.6 reads, tests and ≤; §2.1 the world rules |
| 4.12 | PressureLawsAndTaggedPacketsPartIV §2.2 | open head | yes | §2.2 kits, reels, stations, cap, traffic, desk laws; §2.3(a) Grading from traffic |
| 4.12 | PressureLawsAndTaggedPacketsPartV §1.1 | open head | yes | §1.1 decks, map, prod; §1.2 rank, ent, triangular law, data processing, defect |
| 4.12 | PressureLawsAndTaggedPacketsPartV §1.2 | open head | yes | §1.1 decks, map, prod; §1.2 rank, ent, triangular law, data processing, defect |
| 4.13 | SimultaneousArithmeticRealization 1.1 | design submission only; no text in this checkout | not checked in this pass | read by round 1 pass a at that submission's head; see Not verifiable |
| 4.13 | SimultaneousArithmeticRealization 2.8 | design submission only; no text in this checkout | not checked in this pass | read by round 1 pass a at that submission's head; see Not verifiable |
| 4.13 | SimultaneousArithmeticRealization 2.9 | design submission only; no text in this checkout | not checked in this pass | read by round 1 pass a at that submission's head; see Not verifiable |
| 4.13 | SimultaneousArithmeticRealization 3.12 | design submission only; no text in this checkout | not checked in this pass | read by round 1 pass a at that submission's head; see Not verifiable |
| 4.13 | SimultaneousArithmeticRealization 3.13 | design submission only; no text in this checkout | not checked in this pass | read by round 1 pass a at that submission's head; see Not verifiable |
| 4.13 | SimultaneousArithmeticRealizationPartII 2.4 | board package (accepted design, in the merge order) | yes | heading and the clause used read in the design text |
| 4.13 | SimultaneousArithmeticRealizationPartII 2.5 | board package (accepted design, in the merge order) | yes | heading and the clause used read in the design text |
| 4.13 | SimultaneousArithmeticRealizationPartII 3.6 | board package (accepted design, in the merge order) | yes | heading and the clause used read in the design text |
| 4.13 | SimultaneousArithmeticRealizationPartII 4.10 | board package (accepted design, in the merge order) | yes | heading and the clause used read in the design text |
| 4.13 | SimultaneousArithmeticRealizationPartII 4.12 | board package (accepted design, in the merge order) | yes | heading and the clause used read in the design text |
| 4.13 | SimultaneousArithmeticRealizationPartII 6.18 | board package (accepted design, in the merge order) | yes | heading and the clause used read in the design text |
| 4.13 | SimultaneousArithmeticRealizationPartIII 1.4 | design submission only; no text in this checkout | not checked in this pass | read by round 1 pass a at that submission's head; see Not verifiable |
| 4.13 | SimultaneousArithmeticRealizationPartIII 2.12 | design submission only; no text in this checkout | not checked in this pass | read by round 1 pass a at that submission's head; see Not verifiable |
| 4.13 | ActivationOfProjectedProducts 1.1 | design submission only; no text in this checkout | not checked in this pass | read by round 1 pass a at that submission's head; see Not verifiable |
| 4.13 | ActivationOfProjectedProducts 3.7 | design submission only; no text in this checkout | not checked in this pass | read by round 1 pass a at that submission's head; see Not verifiable |
| 4.13 | ActivationOfProjectedProducts 3.8 | design submission only; no text in this checkout | not checked in this pass | read by round 1 pass a at that submission's head; see Not verifiable |
| 4.13 | ActivationOfProjectedProducts 4.9 | design submission only; no text in this checkout | not checked in this pass | read by round 1 pass a at that submission's head; see Not verifiable |
| 4.13 | ActivationOfProjectedProducts 5.12 | design submission only; no text in this checkout | not checked in this pass | read by round 1 pass a at that submission's head; see Not verifiable |
| 4.13 | ActivationOfProjectedProducts 5.13 | design submission only; no text in this checkout | not checked in this pass | read by round 1 pass a at that submission's head; see Not verifiable |
| 4.13 | ActivationOfProjectedProductsPartII 1.2 | design submission only; no text in this checkout | not checked in this pass | read by round 1 pass a at that submission's head; see Not verifiable |
| 4.13 | ActivationOfProjectedProductsPartII 2.6 | design submission only; no text in this checkout | not checked in this pass | read by round 1 pass a at that submission's head; see Not verifiable |
| 4.13 | SimultaneousFeasibilityOfPrices 1.1 | design submission only; no text in this checkout | not checked in this pass | read by round 1 pass a at that submission's head; see Not verifiable |
| 4.13 | PressureLawsAndTaggedPackets §1.6 | open head | yes | §1.6 reads, tests and ≤; §2.1 the world rules |
| 4.13 | PressureLawsAndTaggedPacketsPartIV §2.2 | open head | yes | §2.2 kits, reels, stations, cap, traffic, desk laws; §2.3(a) Grading from traffic |
| 4.13 | PressureLawsAndTaggedPacketsPartV §1.1 | open head | yes | §1.1 decks, map, prod; §1.2 rank, ent, triangular law, data processing, defect |
| 4.13 | PressureLawsAndTaggedPacketsPartV §1.2 | open head | yes | §1.1 decks, map, prod; §1.2 rank, ent, triangular law, data processing, defect |

**Filed text.** Compared section by section with the filed text of board issue 41550:

| filed section | here | status |
| --- | --- | --- |
| Scope, deep terms, statuses, owned elsewhere, notation | Summary, Conventions, Scope and ownership | reworded; citations follow the texts to the ids they have now (WAPI: PressureLawsAndTaggedPackets §2.1; tests: its §1.6; traffic: PressureLawsAndTaggedPacketsPartIV §2.2, where that roadmap defines it) |
| §1 | 1.1 | same; (d) and (e) keep the filed routes and statuses beside an added route through the trace-level clauses |
| §2 | 1.2 | same |
| §3 | 2.3 | same (seeds written θ) |
| §4 | 2.4 | same |
| §5 | 2.5 | same |
| §6 | 2.6 | same (the slack written η) |
| §7 | 2.7 | same |
| §8 | 3.8 | same; (f) added |
| §9 | 3.9 | same |
| §10 | 3.10 | same |
| §11 | 3.11 | same |
| §12 | 4.12 | same |
| §13 | 4.13 | reworded in (f) (D ⊔ D for the lanes); (g) added |
| §14 | Comparison with the manuscript | same |

Beyond the filed text: 3.8(f), 4.13(g), the T1 routes of 1.1(d) and (e) through SimultaneousFeasibilityOfPricesPartIV §2.4(c) and SimultaneousFeasibilityOfPricesPartIII §4.13(c), the Checks and Examples, the Mathlib contracts; each was checked above. The end goal of the filed "Why it matters" (the three results and the roadmaps that state them) opens the Summary in the README's own words.

Filed text: 14 sections and the opening paragraphs compared; departures: none

## Not verifiable

- The sections cited of SimultaneousArithmeticRealization, SimultaneousArithmeticRealizationPartIII, ActivationOfProjectedProducts, ActivationOfProjectedProductsPartII and SimultaneousFeasibilityOfPrices (83 rows of the table) and those of SimultaneousArithmeticRealizationPartV named in prose: no text of these six is on main, at an open head or in a board package that I could read (their board folders hold the filed targets only). The ids agree with the numbering of the filed targets; round 1 pass a reports having read each cited clause at the submissions' heads. I did not.
- 26 of the 31 files of OAI26lib were not read in this pass (those behind 1.1, 1.2, 2.4–2.7, 3.11, 4.12 and most of 4.13); their declaration names were checked in round 1, not again here.
- The T2 statements (1.1(b), (c), 2.4(a)–(c), 4.12(c), 4.13(c), (d)) rest on the library's proofs, which were read as text where read at all; nothing was built. No Lean was run in this pass (the file declares nothing).
- Ownership against open pull requests was checked for the roadmaps whose heads I could read and for the board packages of this family.

## Source issues

- none

## For the human reviewers

- Order: five suppliers (SimultaneousArithmeticRealization and its PartIII, ActivationOfProjectedProducts and its PartII, SimultaneousFeasibilityOfPrices) are on no line of `merge-order/ORDER.txt`, not on main and not open pull requests; nothing orders this roadmap after them.
- Order: the consumer SimultaneousArithmeticRealizationPartV, to which Scope and ownership leaves absorption and the realization theorem, has a board folder with a filed target only.
- Licence: both sources are unrefereed, machine-written texts in openai/math, recorded as Apache-2.0; the filed text notes that the licence's copyright placeholder is not filled in and the Lean files carry no copyright line.
- Not tested: 26 of the 31 files of OAI26lib, the source with the largest share of the locators, were not read in this pass; wording was compared against 5 of its files and Section 9.1 of OAI26TSF.
- Scope: 3.8(f) and 4.13(g) are declarations of neither development and of no refereed source; (f) abstracts the induction of `Receipt.Series.depth`, (g) combines `Theater.Rolling` with `Pile.cap`. Both are elementary and proved in the README.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "7bdcc1edfa045b21a9798e6f3f10581ae5a80c72", "job": "RT-SimultaneousArithmeticRealizationPartIV~2a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
