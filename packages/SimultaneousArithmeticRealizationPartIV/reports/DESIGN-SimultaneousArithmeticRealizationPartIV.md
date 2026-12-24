# Design report: DESIGN-SimultaneousArithmeticRealizationPartIV

Deliverables: `packages/SimultaneousArithmeticRealizationPartIV/design/README.md`, `packages/SimultaneousArithmeticRealizationPartIV/design/plan.json`, `packages/SimultaneousArithmeticRealizationPartIV/sources.toml` (updated) and this report.

## What the design covers

Part IV of the five-part SimultaneousArithmeticRealization family (parent SimultaneousArithmeticRealization), in four layers and 13 sections whose minor ids are the filed section numbers (the triage's G1 scheme):

| Layer | Sections | Content |
| --- | --- | --- |
| 1 | 1.1, 1.2 | covering signals at a clean start, with data processing (1.1(d)) and the triangle (1.1(e)) as instances of SimultaneousFeasibilityOfPricesPartIV §2.4(c) and SimultaneousFeasibilityOfPricesPartIII §4.13(c); ramps, doubled shards, the pair register |
| 2 | 2.3–2.7 | receipts, scores, merits, awards, near-winners; stains and the grading of a packet (image, kernel, repeated image, cuts); dividing a test cost; parts of receipts, compatibility, halving, flatness, split and leaf; products, bills, suppliers, invoices, pads |
| 3 | 3.8–3.11 | series and the tensorization of optimal scores (headline 3.8(e)) with the general dyadic splitting 3.8(f); entries of an item, top entries, protection; scopes, Social(t), the ledger (3.10(d)); mask supplies and plays |
| 4 | 4.12, 4.13 | pair rosters, displays, shares; players and the cap e ≤ vol, fountains and the twin, matched tracks, runs, screens, pages, and Rolling(t) ⇔ traffic (4.13(g)) |

Filed §14 is the closing `## Comparison with the manuscript`. plan.json has 21 targets (the sections, with 1.1(d), 1.1(e), 2.3(d), 2.6(d)–(e), 3.8(e), 3.8(f), 3.10(d) and 4.13(g) split out), 34 tests and 0 gaps. The worker's `design.validate_plan` returns no problems; its `design_summary` reads "4 layers, 13 targets, 34 tests, 0 gaps"; the README scans (residue, LaTeX, pull-request numbers, private paths, layer ids, target ids) find nothing; `sources check` on the manifest gives 0 problems. No `Suggested.lean` is written at the design stage; the README has no backticked name of its own (only Mathlib names, each checked at the pin), and library names are in plain type.

## Supplier ids: where each citation was read

Every cross-roadmap id was read in the supplier's text, as follows. Board designs were read at the branch heads of the board fork; none of these suppliers is on content main, in an open roadmap pull request or in the merge order.

| Supplier | Text read | Ids cited (and what each holds) |
| --- | --- | --- |
| SimultaneousArithmeticRealization | design, board branch head 2fb681d | 1.1(e) stock slots; 2.7 dials; 2.8 stages, register, Pair(r), ℤ/2^k; 2.9 theaters, E, Z, lab(r), D/Z = 1/E(r); 3.12(b)–(d) items, packets with Pe/Ph, demands, scripts; 3.13(a)–(b) lines, lifts, tone, tuning; 3.15(d) houses (chain only) |
| SimultaneousArithmeticRealizationPartII | design in progress on another worker (its board checkout, 2026-12-24 04:01) | 1.1(b)–(c) preorder, packets; 1.2(c)–(d) products, blocks; 2.3(a)–(c) lifts, glue, copies; 2.4(a)–(c) family identity, joint packets, carry law, cold-price comparisons; 2.5(a)–(d) piles, null pile, copies, rolling; 3.6(a), (c), (e) reads of pairs, H₀, Hw, roster comparison; 3.9(d) vol S(r) ≤ G²; 4.10(b) tuned signals; 4.12(a) springs; 6.18(a) tracks, H ≤ vol |
| SimultaneousArithmeticRealizationPartIII | triage only (board `target.md`, its G1 scheme: §§1–4 → 1.1–1.4, §§5–12 → 2.5–2.12, §§13–16 → 3.13–3.16) and its filed text | 1.4(a), (b), (d) realizations; 2.7(c) costumes; 2.12(a) types along cold descent; 3.13(a)–(b) starters, room, trim; 3.16(b) (chain only) |
| ActivationOfProjectedProducts | design, branch head 6339092 | 1.1 environments; 1.2 support (Checks); 3.6 bills (homonym); 3.7 feet; 3.8 bids, knowledge, liveness; 4.9(a)–(d) start traces; 4.11(a)–(d) entropy at a foot; 5.12(c)–(d) codes, seats, fresh batches; 5.13(b)–(c) rosters |
| ActivationOfProjectedProductsPartII | design, branch head 4f9344d | 1.1(b) solo prices ≥ 0; 2.6(b) typed signals at a seat |
| SimultaneousFeasibilityOfPrices | design, branch head e73df82 | 1.1(a), (e) shapes, volumes, catalogs; 1.4(b) bundles; 1.5 scale, dust, fee; 1.6(a)–(b) fair rolls, coupons, values, pads; 3.12(e), 3.13, 4.17(c) in prose only |
| SimultaneousFeasibilityOfPricesPartIII | design, branch head 1857d47 | 4.13(c) the triangle for trace prices (its text names this part's triangle as the instance τ = start(s ∪ t)); 5.14 receipts and cuts (homonyms) |
| SimultaneousFeasibilityOfPricesPartIV | design, branch head ae3b462 | 2.4(c) data processing along a homomorphism; 5.20 (chain only) |
| PressureLawsAndTaggedPackets | open PR #7656, head 4300cfd | 1.6 tests and ≤; 2.1 WAPI; 2.3 and 2.12 (homonyms) |
| PressureLawsAndTaggedPacketsPartIV | open PR #8422 (the section check read 80c867c) | 2.2 kits, reels, residuals, flights, credit cap, traffic, desk of a ready reel; 2.3(a) Grading from traffic, with the route naming flight, residual and factory |
| PressureLawsAndTaggedPacketsPartV | board package README (submission #44112); open PR #8425, head 89e6608 | 1.1(a)–(c) decks, map(x, 0) = 0, prod = sum of plants; 1.2(a)–(f) rank, ent, FullAt, StartsGE, subadditivity, triangular law, data processing, defect |
| PressureLawsAndTaggedPacketsPartXI | open PR #8338 | 2.6 receipts, 3.10 stains and flights, Layer 2 the ledger: homonyms only, in Conventions |
| ChannelCoding, EntropyAndSourceCoding | main | ChannelCoding §1.4 (compared in 3.8); EntropyAndSourceCoding Layer 1 with the section PressureLawsAndTaggedPacketsPartV adds there (compared in 1.1, 2.5, in prose) |

Every filed clause letter was checked against these texts: the filed numbering of each supplier maps to its minor id, and the letters agree in every case cited. Two filed citations follow the content to where the supplier texts put it: "the traffic of a kit (Part II §4(b))" is cited as traffic of PressureLawsAndTaggedPacketsPartIV §2.2 with the carry law of SimultaneousArithmeticRealizationPartII §2.4(b), as SimultaneousArithmeticRealizationPartII and the Part III triage (its G3) place it; and the filed "inventory theorem (SimultaneousFeasibilityOfPrices §13)" of the Scope chain is written as recalled in SimultaneousFeasibilityOfPrices §3.13 from SimultaneousFeasibilityOfPricesPartII §5.17(e), as the Part V triage asks.

## Corrections to the triage (target.md)

- **G6, library line numbers.** The triage says the filed line numbers are four short. They are not: the cached extraction of a `.lean` file carries a four-line header, so file line L is extraction line L + 4, and the triage read extraction lines. At commit 25d68c0 every filed locator I checked is exact: `Receipt` at file line 19 (`OAI26lib` extraction line 23 of Cash/Receipt.lean), `award` 143, `Near` 202, `Series` 22, `Series.tensor` 145, `Pile.cap` 96, `Player` 26, `fountain` 105, `Over` 18, `Over.dpi` 87, `Over.triangle` 16, `Reel.Stock.residual_price` 114 of DeskTheory/Flight.lean, `Env.Roster.feed_vec` 193 of LEX/Roster.lean, `Env.Trace.Coin.Q_le` 51 and `H_ctx` 63 of LEX/Cash.lean, `Player.over` 22 of Hinge/Triad.lean. The README cites the library by path and declaration name only (G6's rule), and the manifest's version note no longer repeats the triage's claim.
- **G3, the instance of data processing.** The triage instantiates SimultaneousFeasibilityOfPricesPartIV §2.4(c) with G = roots(s ∪ t, 0) and claims G@0 ≤ A + tap(x, 0) ≤ G. The second inequality is not available: x is live at roots(s, 0), which makes tap(x, 0) *known from* roots(s, 0), not ≤ it in the order of tests. The README takes G = roots(t, 0) + tap(x, 0), for which the sandwich is an equality, and proves that G is a foot equivalent to roots(s ∪ t, 0) (each known from the other, ActivationOfProjectedProducts §§3.8(d)–(e)), so the entropies at G are the H₀(s ∪ t, ·). The triangle uses the same G with z, as SimultaneousFeasibilityOfPricesPartIII §4.13(c) itself does (G = A + z).
- **G3 fallbacks** are not needed: both general clauses exist in the supplier designs read.
- **G4** is confirmed at the library: `Theater.Rolling` (Gate/Ord/Pile.lean, file line 109) is the structure of `traffic` and `cap`, and `Pile.cap` (Gate/Bridge/Link.lean) proves `x.e ≤ a.vol` with no hypothesis. 4.13(g) is stated as T1 given 4.13(a). G4's check of unused hypotheses: the library's copies of entries (`Entry.copy`, Tag/Competition.lean) use `C.traffic` (through `together_carry`) and WAPI (through the costume carry), and `Origin.copy`, `Bill.Scope.lift`, `Script.Mist.copy`, `fill` and `Mist.play` go through it; so 3.9(a), 3.10(a) and 3.11(b)–(d) keep WAPI and Rolling(t). 3.9(c) has no Rolling, as filed (the library's `Entry.bound` takes it unused).
- **G5** is adopted as 3.8(f); the induction was rechecked, including T = S and no sign condition, and 3.8(d) is routed through it.

## Adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| covers (1.1) | s = ∅; s = {ρ}, e(ρ) = log 2; z constant with Σe > 0 | ∅: covering signals = constants, H₀ = 0; {ρ}: H₀ = 0.693147, p(tap(sym_ρ, −1)) = −0.693147; constant: H₀ would be Σe > 0 but is 0 | determines its object; the two-directional fibre condition of (a) is needed | Checks added |
| 1.1(a) pairs | s ∩ t = ∅ with covering x, z | roots(s ∪ t, d) = roots(s, d) + roots(t, d) ≤ tap(x, d) + tap(z, d) ≡ tap((x, z), d) | true | none |
| 1.1(b) values | d = 0, d = −1, d = 1 | 0; −Σ_(ρ∈s) e(ρ); Σ e(ρ) = H₀ | agrees with ActivationOfProjectedProducts §§3.7(c), 4.9(b) | none |
| 1.1(c) | f = id; f constant | p(tap(x, −1) + tap(x, 0)) ≤ 0 (the second read is a foot of value 0); p(tap(x, −1)) = −Σe ≤ −Σe + 0 | true, equality for constant f | none |
| 1.1(d) data processing | f = id; f = 0; y = 0, t = ∅ | equality; H₀(s, x) ≤ H₀(s ∪ t, x + y); equality | true | instance G changed (see G3 above) |
| 1.1(e) triangle | x = y = 0; s = ∅ (z constant); context of the standing "x covers s" | 0 ≤ Σe; reduces to subadditivity H₀(t, x + y) ≤ H₀(t, x) + H₀(t, −y); L₀(t, x) with x covering a disjoint nonempty s of positive rate is impossible | true with its own hypotheses (library `Over.triangle` has only `Over s z`) | README says the standing x is replaced in (e) |
| ramps (1.2(a)) | i = 0, i = 2N − 1; null pile; N = 10^6 | rise = 10N, 5; ramp = 0 = 10N·0; depths in [5n, 2·10^7 n] | true; 0 ≤ rise(i) holds with 5 ≤ rise(i) | Check (direction witness) |
| 1.2(b) doubling | r = one | E(one) = 2nNW, E(dbl one) = 4nNW; e(stretch) = e/2 | true | none |
| 1.2(c) | G = 10^6 | 2·10^12 ≤ 10^18 | true | none |
| receipts, award (2.3) | zero noises; merits unbounded (no Rolling); sign of the score | null merit 0 ⇒ award ≥ 0; award = 0 (junk) and (c) still holds via `exists_lt_of_lt_csSup` with no bound above | definitions fix their objects; junk value harmless | Checks, junk-value convention |
| 2.3(d) ramp bound | vol(src) = H², 10N = H (boundary) | dust^8·10N·H² ≤ dust^8·H³ = dust^5 | true (equality at the boundary) | none |
| 2.4(d) cuts | f = g = 0 on nonzero D | left, right decks ≤ 0 ⇒ ent(deck x) = 0 forced | injectivity needed | non-example Check |
| 2.5(b) | g = 0, κ = x; a = b = 0, f = g = id, κ = 0 | prod(a, b) + map(x, (f, 0)) = prod(a + map(x, f), b) ⇒ slack δ(x); ent(x) ≤ ent(x) + δ(x) | true | Checks |
| 2.6(d) split arithmetic | v ≥ 0; H = 10^6, L = G = H (worst case) | 2L ≤ G^35; G·H·(3dust^5 + dust^64 + 2L·dust^4) ≤ 3/H³ + 1/H^62 + 2/H ≈ 2·10^(−6) ≤ 1 | true | none |
| 2.6(e) leaf arithmetic | H = 10^6 | G·H·(dust^5 + dust^64) ≤ 2/H³ = 2·10^(−18) ≤ 1 | true | identity-part Check |
| 2.7(d) pads | fair roll {0, 1}; unfair roll {0, 1, 2} with bit 1 at 0 | 2·toll = e; toll = e/3, score = L·e/3 > 0 at ht = 0 | award ≤ 0 needs fairness | non-example Check |
| 2.7(a) products | Λ a point; Λ empty | spot injective; vol src = 0 | true | Check |
| 3.8(c) fee bound | empty family | fee(0)/G = dust/G > 0 = empty sum | false without "nonempty"; the statement has it | non-example Check |
| 3.8(f) dyadic | Λ = {1, 2}, a = 0, c = 1, F = (0, 1, 1, 4); d = 0, 1; T = S, T = ∅ | hypotheses: 4 ≤ 1 + 1 + 2, 4 ≤ 4 + 0 + 2, 4 ≤ 0 + 4 + 2, 1 ≤ 1 + 0 + 1; conclusion at d = 1: 4 ≤ 4; depth-1 factor bound 2 fails | true and sharp; depth factor needed | Check |
| 3.8(f) against Mathlib | F(S) = f(Σ_(i∈S) g_i), f subadditive, f(0) ≤ 0 | hypotheses with a = f∘g, c = 0; conclusion f(Σ g) ≤ Σ f(g) | agrees with `Finset.le_sum_of_subadditive` | compatibility Check |
| 3.8(d) | M_I ≤ 2^J | #Λ ≤ H = M_I^(J^4) ≤ 2^(J^5); at J = 2^30, J^5 = 2^150 | true | Check |
| 3.8(e) tensorization | Λ empty; constant | score ≤ −ht ≤ 0; (J^5 + 1)/G ≤ 2/J^1019 ≤ 1/2, so (J^5 + 1)·fee/G + dust^5 ≤ fee | true | Check |
| 3.9(c) | starter at N = 10^6 | loss ≤ 1/(4N) + 1/(4N) + εN ≤ 3/(4N) = 7.5·10^(−7); εN ≤ 1/(4N) by 4N² ≤ M³ ≤ 1/ε | true | Check |
| 3.9(e) protection | ε ≤ 10^(−6); loss without the rate term | ε^9 < 2ε^16 ⇔ 1 < 2ε^7 ≤ 2·10^(−42): contradiction; without the term two entries of equal ht, b tie and protection fails | true; the rate term is needed | non-example Check |
| 3.10(e) | 4L ≤ M_I | 2L·M_I² + dust^5 ≤ M_I³/2 + M_I³/2; ht ≤ L·M_I + dust^64 + M_I³ ≤ M_I⁴ | true | Check |
| 3.10(d) ledger | Λ a point | score ≤ award + dust^5 ≤ S(d) + fee(v) | agrees with 2.3(d) | Check |
| 3.11 plays | J empty | a play is a mask supply, lift one(r) | true | Check |
| 4.12(b) displays | one seat, rate log 3, D/Z = 1; empty roster | H₀ = 1.098612; H₀ = 0 | true | Checks |
| 4.13(a) cap, (b) | fountain(a); twin(r) | e = vol(a) (cap attained); e(twin) = vol S(r) = vol Pair(r)/2 ≠ e(fountain(Pair r)) | cap sharp; twin is not the pair's fountain | Checks |
| 4.13(f) pages | slot count | 2·#slots·#D = #slots·#(D ⊔ D) | consistent | Check |
| 4.13(g) | library `Theater.Rolling` and `Pile.cap` | Rolling = traffic ∧ cap, cap unconditional | iff holds | new clause (triage G4) |
| scales (S1)–(S3), (D1)–(D3) | J = 10^6 lower bounds; SimultaneousArithmeticRealization §2.7 dial witness | G ≥ J^1024; 2L ≤ L² ≤ G^(1/16); 4N² ≤ M³ ≤ 1/ε | each derived in Conventions | none |

Context (step 2): every statement that needs WAPI, Rolling(t) or Social(t) carries it in its own sentence; 3.9(c) and 3.10(b) carry none, as filed. Generality (step 3): the generalisations are 3.8(f) (any finite set, any real set function) and the instances 1.1(d), (e) of the trace-level clauses; nothing is narrowed. Duplication by object (step 9): Mathlib has no set-function dyadic splitting (only `Finset.le_sum_of_subadditive`, the c = 0 case); pinned Tau Ceti has no kit, deck, receipt or dyadic splitting lemma (grep for dyadic, subadditive, tensoriz, near-winner, receipt: only unrelated dyadic stopping times and a use of `Finset.le_sum_of_subadditive`).

## Notions moved down from later roadmaps

None.

## Proposed Part IIs

The converse half of Theorem 9.6 of OAI26TSF (a product receipt scores at least the sum of the awards of its factors, up to any tolerance; p. 228) has no route in the library and no statement here. If wanted, it would be "SimultaneousArithmeticRealizationPartIV, Part II", starting where 3.8 stops.

## Gaps

None: every prerequisite is a pinned Mathlib declaration (checked at the pin, with file), an earlier section of this roadmap, or a section of a supplier at the id its text carries.

## Sources

- OAI26TSF and OAI26lib are the two keys of `sources.toml` (both certified, author-page, Apache-2.0, at commit 25d68c0). The manuscript's page locators were checked against the running heads: Definitions 9.1–9.3 on p. 227 (`OAI26TSF` lines 11314–11330), Definition 9.4, Example 9.5, Theorem 9.6 and its converse sentence on p. 228 (lines 11341–11379), the two passages on p. 230 (lines 11431, 11466), Lemma 9.7 on p. 231 (line 11498), the proof of Theorem 9.6 on p. 233 (line 11621), Theorem 9.27 on p. 260.
- The library files were each read through the sources service at the pinned commit (31 files, each into a scratch manifest; the package manifest keeps one key). Updated in the manifest: the library key's locator (now by README section), its version note and both keys' `cited_for` (README ids).
- Sources I could not read: none. No `needs-references.toml` was written.
- The roadmap is written from a machine-written manuscript and its library, and these are the only entries of `## References`. The statements of Layers 1–4 are the collection's own and new with it; 3.8(f) is an elementary induction written here. The classical facts used are Mathlib's (suprema and infima on ℝ, finite sums and averages), cited at the pin; the Shannon-entropy statements named are comparisons, carried by the roadmaps ChannelCoding §1.4 and EntropyAndSourceCoding (with the section PressureLawsAndTaggedPacketsPartV adds), which cite their classical sources.

## Dependency check

`gate --candidate … --only SimultaneousArithmeticRealizationPartIV`:

| Line |
| --- |
| candidate: SimultaneousArithmeticRealizationPartIV is not in the merge order yet; checked as if placed after PressureLawsAndTaggedPacketsPartV (the intake inserts it when its design is accepted) |
| depcheck: 109 roadmaps, 498 edges, 0 problem(s) |

No UPWARD or CYCLE line.

**Merge order.** The suppliers in the merge order are PressureLawsAndTaggedPackets (open PR #7656), PressureLawsAndTaggedPacketsPartIV (#8422) and PressureLawsAndTaggedPacketsPartV (#8425), the last at position 567, after which the check places this roadmap; these three open pull requests must merge first. The other suppliers are not in the merge order and exist only on the board: SimultaneousArithmeticRealization, SimultaneousArithmeticRealizationPartII, SimultaneousArithmeticRealizationPartIII (triage only), ActivationOfProjectedProducts, ActivationOfProjectedProductsPartII, SimultaneousFeasibilityOfPrices, SimultaneousFeasibilityOfPricesPartIII and SimultaneousFeasibilityOfPricesPartIV. The depcheck ignores names it does not know, so it does not see them; this roadmap's true place is after the last of them once they enter the order. The roadmaps named only in prose (SimultaneousArithmeticRealizationPartV, SimultaneousFeasibilityOfPricesPartII, PressureLawsAndTaggedPacketsPartIII, PressureLawsAndTaggedPacketsPartXI, TateShafarevichFiniteness, ZerosOfEllipticLFunctions, RankAndOrderOfVanishing) are not suppliers.

## Section check

`gate --sections … --name SimultaneousArithmeticRealizationPartIV`: exit 1, 74 findings, every one of the form "UNRESOLVED: … <Supplier> §<id>: no roadmap has that name": ActivationOfProjectedProducts 12, ActivationOfProjectedProductsPartII 3, SimultaneousArithmeticRealization 10, SimultaneousArithmeticRealizationPartII 33, SimultaneousArithmeticRealizationPartIII 5, SimultaneousFeasibilityOfPrices 9, SimultaneousFeasibilityOfPricesPartIII 1, SimultaneousFeasibilityOfPricesPartIV 1. The check read the three PressureLaws suppliers at their open pull requests and found nothing to report for them. No CYCLE, HELD, NO-NEEDS or UNSECTIONED line.

These lines are sequencing, not defects of the README: the eight suppliers are board designs or a triage with no roadmap folder anywhere the check reads. Proof on a scratch clone of content main (5006ff2) with the supplier texts written into their folders (the board design READMEs listed above; for SimultaneousArithmeticRealizationPartIII, which has no design, a stub with the headings of its triage ids 1.4, 2.7, 2.12, 3.13 and 3.16; for the three PressureLaws parts, their open-PR heads) and this README: `check_sections.py --roadmap SimultaneousArithmeticRealizationPartIV` gives "0 CYCLE, 0 UNRESOLVED, 0 HELD, 0 NO-NEEDS, 0 UNSECTIONED, 0 SLUG; 0 errors". Negative control: changing the 1.2 citation SimultaneousArithmeticRealizationPartII §§…, 3.9 to 3.97 gives "UNRESOLVED: … SimultaneousArithmeticRealizationPartII §3.97: not in the README", 1 error. The supplier citations were not removed or disguised. The Needs lines should be re-run once the suppliers' designs are accepted and, for SimultaneousArithmeticRealizationPartIII, once its design fixes its ids.

`roadmaps resolve` lists only citations of these same board-only suppliers (and SimultaneousFeasibilityOfPricesPartII §5.17 in the Scope chain), and no Lean name found nowhere.

## Ownership against open work

Searched by object with `roadmaps grep` over main and the 480 open roadmap pull requests at their heads: "near-winner", "Tensorization of optimal", "EllipticRank/Gate" (no match); "optimal score" (only rank-test scores in MathematicalStatisticsAsymptotic and MathematicalStatisticsNonparametric, another object); "receipt" (unrelated uses, and the homonyms named in Conventions); "dyadic split" (only analytic dyadic decompositions in large unrelated pull requests). The board packages of this family were read for the same objects: only SimultaneousFeasibilityOfPricesPartIII names this part's triangle as an instance of its §4.13(c), which is the citation direction used here. This roadmap owns receipts, awards, the tensorization, dyadic splitting for set functions, entries of an item, the ledger, plays and the bridge of Layer 4; no other text plans them. No overlaps file was provided for this job.

## Filed text

| Filed section | Where in the roadmap | Carried |
| --- | --- | --- |
| Statement or topic: Scope, Deep terms, What the statuses mean, Owned elsewhere, Notation | Summary; Conventions (sources and status, numbering, family, scales, notation, letters, what carries depth, words with other meanings); Scope and ownership | reworded; the Scope chain to the realization theorem is in Scope and ownership with the suppliers' ids; the status words T1/T2 as filed |
| §1 covering signals; data processing; triangle | 1.1 | reworded; (d) and (e) carried as filed and given a second, complete route through SimultaneousFeasibilityOfPricesPartIV §2.4(c) and SimultaneousFeasibilityOfPricesPartIII §4.13(c) (triage G3); the filed routes are kept as the library's; filed statuses kept ((b)–(d) T2 by the library's route, (e) T1 given (b), (d)) |
| §2 ramps, doubled shards, pair register | 1.2 | reworded |
| §3 receipts, scores, awards | 2.3 | reworded (seeds written θ) |
| §4 stains and grading | 2.4 | reworded |
| §5 dividing a test cost | 2.5 | reworded |
| §6 parts, compatibility, halving, splitting | 2.6 | reworded ("part" written "part of receipts") |
| §7 products, bills, suppliers, invoices, pads | 2.7 | reworded |
| §8 tensorization | 3.8 | reworded; clause (f) added beside it (triage G5), (d) routed through it |
| §9 entries of an item | 3.9 | reworded |
| §10 scopes, Social, ledger | 3.10 | reworded |
| §11 mask supplies, plays | 3.11 | reworded |
| §12 rosters, displays, shares | 4.12 | reworded |
| §13 players, matched tracks, runs, screens, pages | 4.13 | reworded; clause (g) added (triage G4) |
| §14 comparison with the manuscript | Comparison with the manuscript | moved (a closing section with no target); its six items kept, printed pages added |

Citations of other roadmaps are carried as filed and follow each text to the id it carries now: Part I §n → SimultaneousArithmeticRealization at minor id n; Part II §n → SimultaneousArithmeticRealizationPartII; Part III §n → SimultaneousArithmeticRealizationPartIII; AOPP I §n, AOPP II §n → ActivationOfProjectedProducts, ActivationOfProjectedProductsPartII; SFP I §n → SimultaneousFeasibilityOfPrices; SFP IV §20 → SimultaneousFeasibilityOfPricesPartIV §5.20; PL-I §2(a) → PressureLawsAndTaggedPackets §1.6, PL-I §4 → §2.1; PL-IV §§2–3 → PressureLawsAndTaggedPacketsPartIV §§2.2–2.3; PL-V §§1–2 → PressureLawsAndTaggedPacketsPartV §§1.1–1.2; ChannelCoding §1.4 unchanged. The end goal named in "Why it matters" opens the Summary.

## Beyond the filed text

- 3.8(f), dyadic splitting for real functions on the subsets of a finite set (triage G5), with its Mathlib comparison.
- 4.13(g), Rolling(t) holds exactly when the kit has traffic (triage G4).
- Complete routes for 1.1(d), (e) from the trace-level clauses of SimultaneousFeasibilityOfPricesPartIV §2.4(c) and SimultaneousFeasibilityOfPricesPartIII §4.13(c) (triage G3), with the foot G = roots(t, 0) + tap(x, 0).
- The derived scale facts (S1)–(S3), (D1)–(D3) and three convention witnesses (fair bit, sign of the score, direction of ramps).
- Checks: 34 tests in plan.json, the README's Checks listed in the adversarial table.
- The locator of Theorem 9.27 (p. 260), which the filed Scope names, in the comparison.

## Doubts about the filed text

- §1(e) opens under the standing "Let x cover s" but takes L₀(t, x) for a root set t disjoint from s; both can hold only when the roots of s carry no entropy. Read with its own hypotheses (z covers s, x and y live on t), as the library's `Over.triangle` states it, the statement is true; the README says so in (e). Not a change of the statement.
- No filed statement was found false. No plain slip was corrected; the filed library line numbers are correct at commit 25d68c0 (see the correction to the triage's G6 above).

## Untrusted text

No fetched text, filed text, triage or supplier README contained instructions addressed to me. Nothing suspicious to report.
