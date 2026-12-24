# Review of SimultaneousFeasibilityOfPricesPartII (pull request #8496 at 2c424ca)

**Verdict:** accepted

**Summary.** This is a second full reading of the same head; no line of the pull request has changed since the first. I found no statement that is false, unprovable as written or missing a hypothesis: the fifteen sampled sections agree with the declarations of OAI26lib, the general smoothing lemma 3.9(c) holds with equality attained in exact arithmetic, and both statements of the added ConvexAnalysisAndDuality §1.5 follow from the two Mathlib separation theorems it names. The three small corrections and the format note of the first review are all still open, because nothing was edited; none of them blocks.

## C01 — 0.21 names a home for stitching that the family's filings contradict

Status of the earlier remark: not repaired. `TauCetiRoadmap/SimultaneousFeasibilityOfPricesPartII/README.md` line 78 still opens "This section belongs in SimultaneousFeasibilityOfPrices, Layer 1", and the Conventions (line 21) list "the stitching of tests (0.21)" among the objects of the base part. The filing of the base part (board issue 41540) lists stitching as owned elsewhere, in ActivationOfProjectedProducts Part I §3(d); the filing of ActivationOfProjectedProducts (board issue 41530) states it there; and the open ActivationOfProjectedProductsPartV cites stitching from Part I of its own family. The filed text of this roadmap (board issue 41541) does not mention stitching at all. The mathematics of 0.21 is right (it agrees with OAI26lib LEX/Stitch.lean); only the pointer is wrong. Replace the first sentence of 0.21 and the phrase in line 21 by a pointer to ActivationOfProjectedProducts, in the section that family numbers 3, clause (d), and add stitching to the items of "Scope and ownership" that are owned outside this family.

## C02 — the `*Needs:*` line of 3.9 omits §0.5

Status of the earlier remark: not repaired. Line 665 reads "*Needs:* Mathlib `Finset.expect`, …, `Multiset.card_nsmul`." and line 703 says "3.9 uses Mathlib alone". That is true of 3.9(c), but the window of 3.9 and the clauses (a), (b) are stated with `M^3`, `M^24`, `T^7`, `T^12`, `T^30`, `T^60`, and the reduction to (c) uses `8M^24 ≤ T^3` and `4M^27·T^9 ≤ T^12`, which are consequences of the scale of §0.5. Write "*Needs:* §0.5 (for the window and (a), (b)); Mathlib …" and change line 703 to "3.9(c) uses Mathlib alone; the window and (a), (b) use §0.5".

## C03 — one sentence of the description is false of this README

Status of the earlier remark: not repaired. The description says "Roadmaps on main are cited by name; everything else named in the README is a consumer, not a prerequisite." PressureLawsAndTaggedPackets (pull request #7656) and PressureLawsAndTaggedPacketsPartIV (pull request #8422) are neither on main nor consumers: the README takes its tests from §1.6 of the first and the calculus of ≤ from §1.1(o) of the second, and the merge-order block of the same description lists both. SimultaneousFeasibilityOfPrices, in which the whole of Layer 0 "belongs", is likewise not a consumer. Replace the sentence by one that says the open prerequisites are those of the merge order and that the base part of the family has no roadmap text yet, so its statements are carried as Layer 0.

## N01 — the supplier has no consumer line for the new section

Status of the earlier remark: not repaired. `TauCetiRoadmap/ConvexAnalysisAndDuality/README.md` gains "### 1.5 Alternatives for convex sets" but its "## Downstream consumers" section does not name SimultaneousFeasibilityOfPricesPartII (the name occurs nowhere in that file). Add one line there: SimultaneousFeasibilityOfPricesPartII §0.17(d) uses 1.5.

## Verified sound

Each row was recomputed by me; "source" means the declaration of OAI26lib at commit 25d68c0 read beside the README.

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 0.1 shapes, catalogs, tables | modulus m = 1; two isomorphic shapes; the code of a shape | m = 1 makes every signal group of order m^n = 1, excluded by m > 1; vol equal on both sides | agrees with Gems/Shape.lean and Gems/Catalog.lean | none |
| 0.21 stitching | Ω = {0, 1}, X = ex(a, id), Y = ex(b, id); the nine closure laws of LEX/Stitch.lean | ex(a+b, id) stitched; ex(a+b+1, id) not, separating generators having depth ≤ a+b | (a)–(f) hold; Check true | none to the statement (C01 is the pointer) |
| 0.5 the scale | J = 10^6 (no scale exists); the witness J = l = 2^30; the eight inequalities of Inv/Scale.lean | M ≥ l^(32·32·64) = l^65536, and 65536·log₂10^6 ≈ 1.306·10^6 > 10^6 = J; witness log₂M = 1966080 ≤ 2^30 = 1073741824 | inequalities and both Checks hold | none |
| 0.6 rolls, palettes | fair bit; fields of Palette.lean | Check gives 2/3 against 1; rates and costs in [0, M^4]; S ≤ M^5 | agrees with source | none |
| 0.8 slots and bags | a good lot; the empty list | lot volume ≤ M² on both sides; empty list has bag 0 and total 0 | counting clauses match bag_eq_iff, bag_onto, total_bound, GoodLot.vol | none |
| 0.9 reindexing, piles, taps | one slot with alphabet {0, 1}, depths 1 and 2; constant map | ex(1, sym) does not determine sym at depth 2, so not ~; constant tap ~ noop | identities match diff_tap, diff_comm, diff_pi, proj_fuse, minusK_fuse, rewire | none |
| 0.14 cabinets and books | d = 0 and d = 1 at M = 2 (arithmetic only) and at M ≥ 10^6; T = M^J | M·(M²)^d + 2 against (M²)^(d+1): 4 ≤ 4, 10 ≤ 16; T·M^(2J) = T·T² = T³; M^6 ≤ M^J | counts hold for every M ≥ 2 | none |
| 0.17 plays and threats | M = 10^6, the least value a scale allows; rounding Check | M^24 + M^3 + 1/M + M²/G ≤ 2M^24 < M^30; T/(2M) = M^(J−1)/2 ≥ M^32 | bounds M^20, M^21, M^24 and excess ≥ −M^30 hold | none |
| 0.19 exchange lemmas | each of tap_const, ent_diff, exchange, contaminate, diff_lower read beside its clause | hypotheses and constants equal on both sides | as stated in Price/Exchange, Fog, BatchAsk | none |
| 1.1 plenty and gaps | the instance of the Check | gap computed as exactly 2, the value the Check states | Check true; preserves_rich hypotheses match | none |
| 1.4 peeling | hypotheses d·M^5 ≤ r ≤ H and n·#A ≤ d against Lock/Peel | loss 2/F on both sides | as stated | none |
| 2.5 readiness, towers | constants of Lock/Ready, Lock/Score; e against d/2 | 1/T^400, vol/G^60, 1/T^500; value ≤ M^12; decrease needs e ≤ d/2 | as stated | none |
| 2.6 minting | fines with G ≤ M and M ≥ 2; one round | G(M+3) ≤ M·M³ = M⁴, so G(M+3)π ≤ M⁴π; T^4 tasks, u ≥ T^300, uF^5 ≤ d | as stated in Lock/Mint | none |
| 2.7(c),(d) radii | the tower at levels 0 and J | d_J = F^5 ≥ T^300; d_0 = F^(5+5J) ≤ R^20; R^20 + F^5/4 ≤ R^30 | hold | none |
| 3.8 pre-quotes | error constants; a convex combination of two pre-quotes | 1/T^500, 1/M, 1/T^400 on both sides; combination is a pre-quote; T^100 warming, T^300-rich | agrees with Quote/Aligned, Quote/Pre | none |
| 3.9(c)(i),(ii) and the two Lean theorems | exact rationals: #ι ≤ 2, N, k ≤ 3, seven rays, extreme increments ±K | max(lhs − rhs) = 0 for both bounds | hold, and are attained | none |
| 3.9(c) hypotheses | increments ±1000 beyond size Z + 1 | bounds still hold; only D + #s ≤ Z + 1 and #ι(N−1) + k#ρ ≤ Z are used | no hypothesis missing | none |
| 3.9(a),(b) from (c) | K = M^24, N = T^7, Z = T^60 | D ≤ T^34; 4M^24/T^5 ≤ 2/T^3; 4kM^24/T^5 + 2M^27T^7 ≤ k/T^2 | (a), (b) follow, using the scale of 0.5 | C02 (Needs line only) |
| 3.9 Check "smoothing is needed" | the unsmoothed marginal at {i} and {i, i} | marg({i}) = marg({i,i}) = K/(Nk), so 2·marg({i}) ≠ marg({i,i}) | Check true: additivity fails without averaging | none |
| 4.11(d),(e) | the truncated-deficit Check | deficit 2ml·{s}; burden 2m·credit(s) | as stated | none |
| 4.12 doubling | the witness schedule | n = 245760; u = 2^30(2^245760 − 1); runs < 2^48 ≤ 2^60 | Check true | none |
| 5.13(b) fork bound | sum of the two errors | 4·vol/G^60 + 6/T^400 on both sides | as stated | none |
| 5.17(e) inventory theorem | large tank; of_books, seal, threat, deny of Theorem.lean | tank/G³ ≤ 3 + 2·tank/G^64 fails once tank > 3G³/(1 − 2/G^61), the contradiction | hypotheses match the source; no vacuity | none |
| 5.17 Check, empty extra | E(m) = ∅ for every menu | convexHull(∅) = ∅, so no table satisfies Prices: the contract fails and the theorem holds vacuously | Check true as claimed | none |
| ConvexAnalysisAndDuality §1.5, first form | ι of one element; s = {(−1, 0)} | #ι = 1: every x ∈ s is ≥ 0, p = (1); (−1, 0): p = (0, 1), value 0; in general g_i ≥ 0 from a = (u+1)/g_i < 0 | follows from `geometric_hahn_banach_open` | none (N01 is the consumer line) |
| ConvexAnalysisAndDuality §1.5, strict form | compact segment; the lexicographic cone (not compact) | segment positive iff 1/2 < p₁ < 2/3; (3/5, 2/5) gives 1/5; no strict p for the cone | holds for compact convex sets; compactness needed | none |
| `Suggested.lean` | elaboration at the pin; `simp`, `positivity`, `exact?` on a copy of each theorem | two `sorry` warnings, no error; all three tactics fail on both | builds; no padding | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions | PressureLawsAndTaggedPackets §1.6 | open, pull request #7656 | yes | ports, reads, tests, Can, determination, ≤, pull-back, retiming and shift are all defined there |
| Conventions | PressureLawsAndTaggedPacketsPartIV §1.1(o) | open, pull request #8422 | yes | transitivity, 0 ≤ T, sums, shifts, exact(d, f) ≤ T iff determination |
| 0.1 | PressureLawsAndTaggedPackets §1.6 | open, pull request #7656 | yes | exact reads and tests, for reveals(s) = Σ ex(s_i, sym_i) and for queries; ports at each place |
| 0.21 | PressureLawsAndTaggedPackets §1.6 | open, pull request #7656 | yes | Can(X, r), probe and exact reads, ≤, pull-back and shift of tests |
| 0.21 | PressureLawsAndTaggedPacketsPartIV §1.1 | open, pull request #8422 | yes | clause (o): transitivity for (a), shifts preserve ≤ for (c), ex(d, f) ≤ ex(e, f) for d ≤ e for (d) |
| 0.3 | PressureLawsAndTaggedPackets §1.6 | open, pull request #7656 | yes | the order ≤ in Invariant, pull-back t∘b, retiming by k in LocalCore |
| 0.4 | PressureLawsAndTaggedPackets §1.6 | open, pull request #7656 | yes | tests of blocks, their pull-backs along projections, exact reads ex(d, f) |
| 0.7 | PressureLawsAndTaggedPackets §1.6 | open, pull request #7656 | yes | depths of the reads of a test, for Clamp(A, d) |
| 0.9 | PressureLawsAndTaggedPackets §1.6 | open, pull request #7656 | yes | ≤ and pull-back in the definition of ~; determination in the Check |
| 0.9 | PressureLawsAndTaggedPacketsPartIV §1.1 | open, pull request #8422 | yes | clause (o): transitivity (~ is an equivalence), S + T ≤ U iff both, a constant map is determined by every test |
| 0.10 | PressureLawsAndTaggedPackets §1.6 | open, pull request #7656 | yes | ≤ between scenes, determination, shifts; an exact read determines its map at lower depths |
| 0.10 | PressureLawsAndTaggedPacketsPartIV §1.1 | open, pull request #8422 | yes | clause (o): ex(a, f) ≤ T iff T determines f at depth a, sums, transitivity, in (b) and (c) |
| 0.17 | ConvexAnalysisAndDuality §1.5 | added by this pull request | yes | first form is the one 0.17(d) uses; no consumer line (N01) |
| Comparison after 5.17 | ConvexAnalysisAndDuality §1.5; DiscreteTimeFinance §1.4 | this pull request; on main | yes | compared only; that route uses Stiemke's lemma, as the README says |
| Scope and ownership | PressureLawsAndTaggedPackets §§1.7, 1.8 | open, pull request #7656 | yes | flows have contexts and reveals(s); kept beside, not used |
| 0.21 | SimultaneousFeasibilityOfPrices, Layer 1 | no roadmap text; board issue 41540 | no | that filing places stitching in ActivationOfProjectedProducts (C01) |
| Layer 0, other sections | SimultaneousFeasibilityOfPrices, Layers 1–5 | no roadmap text; board issue 41540 | cannot be checked | the statements are carried in full here, so nothing is used unstated |
| Summary, Downstream consumers | SimultaneousFeasibilityOfPricesPartIII, PartIV, SimultaneousArithmeticRealizationPartV | board packages only | consumers | nothing is taken from them |
| Summary | TateShafarevichFiniteness; RankAndOrderOfVanishing; ZerosOfEllipticLFunctions | main; pull request #7620; pull request #7622 | end goals | named, not used |

- Sections read: all 36 of the README, the supplier's §1.5 and the 106 lines of Lean.
- Source sample: 15 of 15 sampled sections agree with OAI26lib in hypotheses and constants.
- Mathlib names in `*Needs:*` and routes: 22 checked at the pin, 22 resolve.
- Lean: 2 definitions with real bodies, 2 theorems; no `variable` block, no `set_option`, no lost binder.
- Dependency check: 0 upward edges, 0 cycles; section check: 0 findings, with the two PressureLaws roadmaps read at their open heads.
- Filed text: 18 sections compared; departures: none. Additions 1.2(i), 1.3(b), 2.5(d)–(e), 3.9(c), 4.11(f) and Layer 0 are declared in the Conventions; "checkpoint" is renamed "waypoint" there.
- Manuscript locators: 10 checked against OAI26TSF, printed pages 168–260; all agree.
- Previous remarks: 4 examined, 0 repaired (head unchanged).

Downstream use: 5.17(e) is the hypothesis of the realization theorem planned in SimultaneousArithmeticRealizationPartV, applied to the bank of SimultaneousFeasibilityOfPricesPartIV; neither has roadmap text yet, so the use is known from their filings only.
Downstream use: 3.9(c) is used by 3.9(a), (b) and through them by 3.10; ConvexAnalysisAndDuality §1.5 is used by 0.17(d).

Overlap check: no section restates a target of a roadmap on main or in an open pull request. Stitching (0.21) is also cited by the open ActivationOfProjectedProductsPartV from Part I of its family, which has no roadmap text (C01). The pinned Tau Ceti has no public statement of §1.5; `TauCeti.exists_forall_dual_pos_iff` is the finite, linear case and is cited in the supplier's §1.4.

Source independence: the statements are prose restatements of Lean declarations, so no wording is carried from OAI26lib; the Comparison paragraph paraphrases OAI26TSF pp. 237–260 and repeats no sentence of it. 39 of the 43 locator mentions are to OAI26lib, and the order of Layers 1–5 follows that library's folders Lock, Quote and Execute.

Research link: the inventory theorem is one hypothesis on the way to TateShafarevichFiniteness, RankAndOrderOfVanishing and ZerosOfEllipticLFunctions; those end goals rest on OAI26TSF, a machine-written preprint that has not been refereed.

Scope: in scope by a maintainers' decision — decision 1, on roadmaps drawn from the openai/math releases, applies to this folder; the pull request's author is not an author of either source.

## Not verifiable

- The layer of SimultaneousFeasibilityOfPrices named in each Layer 0 section ("Layer 1" to "Layer 5"): that roadmap has no text on main or in an open pull request, so only its filing (board issue 41540) could be read, and it has no layers.
- That the bank of a ready expedition satisfies the twelve laws of 0.12, and that SimultaneousArithmeticRealizationPartV needs exactly 5.17(e): both lie in parts with no roadmap text.
- The 21 sections outside the sample were recomputed from the README alone, not read against the source; I did not build OAI26lib, so its proofs are taken as locators and not as verified.
- Natural-language library search was unavailable; the duplication check rests on searches by constant and by text.

## Source issues

- none

## For the human reviewers

- Layer 0 carries nineteen sections that belong to a base part with no roadmap text. Decide whether they stay here or wait for SimultaneousFeasibilityOfPrices; when that part lands, these become duplicates to be replaced by citations.
- Both sources are machine-written and unrefereed; the filing gives the repository's licence as Apache-2.0. `spinBackground` and `smoothedMarginal` generalise OAI26lib's `Window.back` and `Window.marg`; confirm the licence covers that reuse.
- The arrangement of Layers 1–5 follows the folder order of OAI26lib. The statements are re-expressed, but whether that arrangement is acceptable is a judgement for a person.
- The only machine-checkable content is 3.9(c); the four headline results cannot be stated in Lean until the Layer 0 vocabulary exists, as the module docstring says.
