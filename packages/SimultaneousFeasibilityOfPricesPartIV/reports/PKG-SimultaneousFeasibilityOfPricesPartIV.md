# PKG-SimultaneousFeasibilityOfPricesPartIV

Package of SimultaneousFeasibilityOfPricesPartIV from its accepted design: `packages/SimultaneousFeasibilityOfPricesPartIV/README.md`, `Suggested.lean`, `metadata.toml`, `sources.toml`, `additions.json` (`{"additions": []}`). `design/plan.json` is unchanged (its `gaps` list is empty).

## This run

An earlier run of this job was refused three times by the worker's section check, `section-needs=158`. Its report argued that no edit could clear the refusal. This run started from its deliverables and cleared the refusal:

- **The 158 lines.** `gate --sections` on the earlier README (content main `8d8158ebc1a5`) gave 158 `UNRESOLVED … no roadmap has that name` lines. 157 were on the 20 *Needs:* lines and one on a Dependencies sentence of Layer 3 (README line 363). All of them cite the three family suppliers that are board texts and not yet roadmaps: SimultaneousFeasibilityOfPrices (board design), ActivationOfProjectedProducts (board design) and SimultaneousFeasibilityOfPricesPartIII (board package). There is still no roadmap pull request for any of the three (`roadmaps list`, index of 2026-12-24T23:40:26Z).
- **The bare form does not pass.** On a scratch copy whose 20 Needs lines used the bare form (`SimultaneousFeasibilityOfPrices 1.4; …`, the name repeated per id), the check again gave 158 findings, on the same lines.
- **The repair.** This follows the accepted design of SimultaneousFeasibilityOfPricesPartIII, which cites two of the same suppliers this way, and the accepted design of ActivationOfProjectedProductsPartII:
  - Each *Needs:* line now names only what the section check can resolve: this roadmap's own sections, PressureLawsAndTaggedPackets §1.6, PressureLawsAndTaggedPacketsPartIV §1.1 and Mathlib declarations. The first two are open roadmap pull requests that the check reads at their heads.
  - The sections of the three family suppliers that each section uses are listed, section by section, in its layer's `### Dependencies` paragraph ("Each section also uses the family's suppliers: 1.1 uses SimultaneousFeasibilityOfPrices §§1.4 and 3.11, …"). They also remain cited at the claims that use them in statements, routes and Checks.
  - A new Conventions bullet, "Needs lines and Dependencies", tells the reader where those lists are.
  - Section 3.6 would otherwise have had an empty Needs line. It now needs PressureLawsAndTaggedPackets §1.6, which it uses: its panels are sums of exact tests compared in the order ≤.
- **Results.** `gate --sections` gives 0 findings. The worker's `depgraph.supplier_edges` finds the same five supplier roadmaps before and after the move: ActivationOfProjectedProducts, PressureLawsAndTaggedPackets, PressureLawsAndTaggedPacketsPartIV, SimultaneousFeasibilityOfPrices and SimultaneousFeasibilityOfPricesPartIII. So the move costs no dependency edge. The depcheck totals are unchanged.
- **Completeness of the lists.** A scan per section (scratch tool, run with `python3 -I`) compared the family sections cited anywhere in the section's body with those its layer's Dependencies lists for it. Nothing cited in a body is missing from the lists. Each list also keeps the notation sections the old Needs line carried (the scale §1.5, wallets §3.11, stages §3.8 and the like), which a section uses through the Conventions.
- **One false qualifier fixed.** The Needs line of 4.19 had "§2.3 (for the Check only)". But the route of 4.19(c) bounds we(b) + 26fee(vol I) by G·(we(a) + we(b) + we(k) + we(i) + fee(vol(K × I))), which needs every error ≥ 0, that is 2.3(a). 2.3 is now an ordinary need of 4.19 on its Needs line and in the Dependencies, and the route cites 2.3(a) at that step.
- **Mathlib on a Needs line.** 4.17(d) sums termwise bounds over the places, which is `Finset.sum_le_sum`, already in the Mathlib contract. It is now on the Needs line of 4.17 and in the Dependencies.
- **`Suggested.lean` docstring.** Two "its §" shorthands now name the supplier: SimultaneousFeasibilityOfPrices §1.5 and ActivationOfProjectedProducts §4.11. The file still declares nothing.

Nothing else in the README changed. Every statement, route, Check, example and supplier contract is as the earlier run left it.

## What the package is

Five layers, 20 sections (1.1–1.2, 2.3–2.5, 3.6–3.12, 4.13–4.19, 5.20) and a closing "Comparison with the manuscript" (the family's §21), as in the accepted design. Every target, Check and worked example of the design stays. The README keeps the design's shape: overview with the end goal in its first two sentences, Conventions, the layers (each with Examples and Dependencies), Comparison with the manuscript, Downstream consumers, Scope and ownership, Exact supplier contracts, References.

## Headline theorems

| Headline | README | Lean |
| --- | --- | --- |
| The wallet bank of a ready expedition: for every environment E, palette P and expedition D of E over P, if D is ready there is a wallet bank for the extra laws of D | 5.20 | not statable at the pins: lacks environments, traces and limiting prices (ActivationOfProjectedProducts §§1.1, 3.6–3.8), palettes, wallets, the twelve laws, Production, Execution and the bank structure (SimultaneousFeasibilityOfPrices §§1.6, 3.11, 3.12), expeditions, readiness, the extra, stages and their wallets (SimultaneousFeasibilityOfPricesPartIII §§2.5–2.7, 3.8, 4.12) |
| Peeling a state | 1.2(a) | not statable: lacks in addition cuts, drafts, deals, receipts (SimultaneousFeasibilityOfPricesPartIII §5.14) and cold blocks and cold prices (SimultaneousFeasibilityOfPrices §§1.4, 3.11) |
| Production at a state | 3.12(f) | not statable: lacks bundles, blueprints, stamps, Production and the scale (SimultaneousFeasibilityOfPrices §§1.4, 1.5, 3.11, 3.12) and the stages and cuts of Part III |
| Execution at a state | 4.19(d) | not statable: lacks Execution and the rebate (SimultaneousFeasibilityOfPrices §§1.4, 3.12), the translator, trampolines and fresh seats (SimultaneousFeasibilityOfPricesPartIII §§1.3, 2.4, 4.13; ActivationOfProjectedProducts §5.12) |
| Data processing for a homomorphism of abelian groups | 2.4(c) | not statable: the homomorphism is Mathlib's `AddMonoidHom` (imported), but reads and tests with depths (PressureLawsAndTaggedPackets §1.6), traces with cold prices, feet and bids (ActivationOfProjectedProducts §§3.6–3.8) and the entropy at a foot (its §4.11) are not in Mathlib or Tau Ceti at the pins |

`Suggested.lean` therefore states nothing: `module`, one Mathlib import (`Mathlib.Algebra.Group.Hom.Defs`, the module of `AddMonoidHom`, which the fifth headline would use), the module docstring naming the five headlines and what each lacks, and the empty namespace `TauCetiRoadmap.SimultaneousFeasibilityOfPricesPartIV`. This is the practice of SimultaneousFeasibilityOfPricesPartIII's accepted package. The README's Conventions carry a bullet "Formal statements" saying the same; the Summary has no Lean names and no locators.

## What the README could not support

- No Lean statement: neither pinned library has a trace, a limiting price of a test, a wallet or an expedition (grep of the pinned Tau Ceti for "wallet" and "expedition": no file; Mathlib's only contribution is `AddMonoidHom`, `map_sub`, `Finset.sum_le_sum`, checked at the pin: `map_sub` is the additive form of `map_div`, Mathlib/Algebra/Group/Hom/Defs.lean line 469; `Finset.sum_le_sum` is the additive form of `Finset.prod_le_prod`, Mathlib/Algebra/Order/BigOperators/Group/Finset.lean line 121).
- The status "proved in the collection's Lean development" is carried as filed; the library was read as text by the design and its review, not built.
- The three family suppliers are board texts, not roadmaps, so the section check cannot read their citations on a *Needs:* line. They are cited in the sections' text and listed in the Dependencies (see "This run" and "Section check").

## Notions moved down from later roadmaps

None. Every supplier is earlier in the family's order: SimultaneousFeasibilityOfPricesPartIII is line 548 of the merge order (this roadmap is 549, PressureLawsAndTaggedPacketsPartIV 547, PressureLawsAndTaggedPackets 62); SimultaneousFeasibilityOfPrices and ActivationOfProjectedProducts are board designs not yet in the merge order (the dependency check ignores them), and each of the three lists this roadmap as a consumer, never as a supplier.

## Corrections made to the design

- **Review C01 applied.** The sections of SimultaneousFeasibilityOfPricesPartIII that the statements use are now listed for each section; they are in the Dependencies paragraphs, off the Needs lines (see "This run"): §§2.6 and 3.8 in 1.2, 3.12 and 4.19; §2.6 in 2.5; §2.5 in 4.17; and 5.20 now uses ActivationOfProjectedProducts §1.1, SimultaneousFeasibilityOfPrices §1.6 and SimultaneousFeasibilityOfPricesPartIII §2.5 (its statement names an environment, a palette and an expedition, now each with its locator in the statement).
- **Review N01 applied.** The route of 4.17(c) names the homogeneity of cold prices, ActivationOfProjectedProducts §3.7(d): p_σ(r∗tape) = r·charge.
- **5.20 route.** "Good wallets are the wallets of states" now cites SimultaneousFeasibilityOfPricesPartIII §5.15 (its preamble defines good wallets), not §5.15(b), which is the empty state.
- **4.15 route.** The bounce is cited with its clause, SimultaneousFeasibilityOfPricesPartIII §1.3(b).
- **TeX braces.** The design wrote 100 subscripts and superscripts as `_{…}` (for example Σ_{t∈a}, p_{post_U}, Has_{w_S}); the gate counts each as a `tex` hit. They are now written with parentheses, Σ_(t∈a), p_(post_U), Has_(w_S), as SimultaneousFeasibilityOfPricesPartIII writes them. Content unchanged.
- **Check-only needs.** Sections that only a Check uses, never a route, are marked for that Check. On a Needs line this is PressureLawsAndTaggedPacketsPartIV §1.1 in 1.2. In the Dependencies "uses" lists it covers SimultaneousFeasibilityOfPrices §5.18(a) for 1.1 and 3.6, ActivationOfProjectedProducts §4.9 for 2.4, and SimultaneousFeasibilityOfPrices §3.12(d) with SimultaneousFeasibilityOfPricesPartIII §5.15 for 2.5. The one forward Check reference left (4.16(a) from the Check of 4.13) and the one in Layer 3 (3.8 from the Check of 3.7) stay in the Dependencies prose only, because each would make a cycle. The former check-only entry §2.3 of 4.19 is now an ordinary need (see "This run").
- **Check of 1.1 (sign of the secant term).** The design said the + t·charge variant "would give only" a weaker bound, which every candidate passes. It now also shows that the variant is false when the charge is negative: for the peel cut of one ticket u with the one-slot block of start −1, the tape is slide_U(u, −1), so the charge is at most −wrate(u) + werr(u) by linearity, and the variant would give p(hold) ≤ 2·charge < 0 = p(hold).
- **Check of 2.4 (the zero homomorphism).** The design's instance (A empty, x the roots' signal) makes y public, so its "counterpart of H(X) ≤ H(X − Y)" compared nothing. The instance is now the start trace of two disjoint root sets s, s′, with A the depth-0 reads of s′, x the signal of s and y any signal of s′ (live at A, ActivationOfProjectedProducts §4.9(c)): the bid −Σ_(r∈s) e(r) equals −H(G; x), and the conclusion H(G; x) ≤ H(G; x − y) is the counterpart for independent signals; computed at e(r) = log 2.
- **Supplier contracts and references.** The PressureLawsAndTaggedPacketsPartIV §1.1(o) contract now includes the constant-map clause the 1.2 Check and the 2.4 route use (checked at its open head #8422, line 61 of its README); the ActivationOfProjectedProducts contract names §3.7(b)–(d); the SimultaneousFeasibilityOfPricesPartIII contract names the mode of a clock mode (§2.5, used by 4.17(a)); References add Definition 8.3 (p. 168), which the Conventions cite.
- **Scope sentence on 3.12(a) and 4.15(a)** rewritten to say exactly what SimultaneousFeasibilityOfPricesPartIII states (next section).

## Duplication sweep

No definition or theorem was removed: none of them is stated elsewhere. Record:

- Pinned libraries: no trace, price, wallet, expedition or stage in Tau Ceti or Mathlib (above).
- Main and the open roadmap pull requests (`roadmaps grep -i --readme-only`, all heads): "armed split", "secant estimate", "anchored bid", "peel cut", "production press", "comparison triple", "trace price", "Ready.bank": no match; "wallet bank" and "ready expedition" match only SimultaneousFeasibilityOfPricesPartII (#8496), which states the inventory theorem and names this roadmap's 5.20 as what it is applied to (its Layer 1 "Peeling inside a ball" uses the bank's peel operation, another statement); "data processing" matches only Kullback–Leibler statements (HypothesisTestingExponents, RefinedMinimaxLowerBounds and the like); "is public" matches unrelated prose.
- Board texts of the family, read at their heads: SimultaneousFeasibilityOfPrices (design, board PR at ccc271d) states the bank as a structure (§3.12(e)) and leaves "peeling, production and execution for a ready expedition, and its wallet bank" to this roadmap (its Scope); its data processing §2.10(e) is a bound for fares of a table under LocalCore, another object than 2.4's trace prices. ActivationOfProjectedProducts (design, board PR at 103f10e) states the order calculus and entropy rules from which 2.4(c), 3.12(c) and 4.18(a) are derived, but none of them. SimultaneousFeasibilityOfPricesPartIII (package, board PR at 3dedf3c, accepted by its package review) lists this roadmap as consumer and states none of its sections.
- Kept with a one-line route, not removed: 3.12(a) (filed §12(a)), the entropy bound at the foot after a feasible cut with no fuel root adjoined. SimultaneousFeasibilityOfPricesPartIII §5.14(a) states the price bound p_post(Y) ≤ p_τ(X) of which it is the instance X = foot_T@0 + u@1, Y = foot_post + u@1, and the entropy bound on the traces enlarged by a fuel root; the unfuelled entropy form is not stated there. 4.15(a) (filed §15(a)), the translator on a pair of typed signals, follows from the commutation with the two projections of SimultaneousFeasibilityOfPricesPartIII §4.13(a), which does not state the pair form. Scope and ownership says both.
- Already cited by the design: filed §3(a) is SimultaneousFeasibilityOfPrices §5.18(f).
- Ownership against open pull requests was checked with the searches above over all open heads. This run repeated the searches for "wallet bank", "armed split", "peel cut", "secant estimate", "anchored bid", "production press" and "comparison triple" on the index of 2026-12-24T23:40:26Z (495 pull requests, the 126 of this job's list among them). "wallet bank" still matches only #8496, the pull request carrying SimultaneousFeasibilityOfPricesPartII, and the others match nothing. The overlaps report lists no pull request changing this roadmap and no dropped id.

## Supplier citations verified

| Supplier section | Text read | Clauses used here | States what is used? |
| --- | --- | --- | --- |
| SimultaneousFeasibilityOfPrices §§1.1, 1.4, 1.5, 1.6 | design at ccc271d | shapes and vol; blocks, ⊔, copies, read and proj blocks, full, diff, proj, minusK, minusI, rebate; the scale (H, dust, fee, the bounds of (b)); palettes with wt ≥ 0 and Σ wt ≤ l (1.6(c)) | yes |
| SimultaneousFeasibilityOfPrices §§3.11, 3.12, 5.18 | design at ccc271d | stamps, wallets, Has (3.11(d)), Move, Mint, cold blocks; blueprint, loss, fines, Production, Execution, the twelve laws, the bank (3.12(a)–(e)); nil costs 0 (5.18(a)), werr and we ≥ 0 (5.18(f)) | yes |
| SimultaneousFeasibilityOfPricesPartIII §§1.3, 2.4–2.7 | package at 8537b63 | joint move (1.3(a)) and bounce with err ℓ + 3ε (1.3(b)); machine clauses (4), (5), (7), (9), (10); the mode of a clock mode (2.5); readiness (1), (3) Forward(α, dust), (5) ht(y) = 0; the extra (2.7) | yes |
| SimultaneousFeasibilityOfPricesPartIII §§3.8–3.10 | package at 8537b63 | linear and absorbing tickets, sound stages, states, draws and pairs; liveness of v − T u at the fuelled foot (3.9(e)); soundness of openings (3.10) | yes |
| SimultaneousFeasibilityOfPricesPartIII §§4.11–4.13 | package at 8537b63 | motions, switches, sending (4.11(a)); models price blocks (4.12(a)), entropy identities for full, proj, diff, minusK, minusI (4.12(b)), wire (4.12(c)), films of juxtapositions and beams (4.12(e)); negligible difference and the translator calculus (4.13(a)), the ready trampoline with c = vol α, ℓ = fee(vol α), ε = 2dust (4.13(b)), the translated triangle with 7fee (4.13(d)), wires of products (4.13(e)) | yes |
| SimultaneousFeasibilityOfPricesPartIII §§5.14, 5.15 | package at 8537b63 | feasibility with its separation clause, the bound after a feasible cut and its fuelled form (5.14(a)), motions of post (5.14(b)), sides (5.14(c)), drafts (5.14(d)), deals with receipts, mints at a sourceless port with the flag of its stamp, and sides (5.14(e)), composition (5.14(f)); good wallets, the twelve laws at a state and the empty state (5.15) | yes |
| ActivationOfProjectedProducts §§1.1, 2.3 | design at 103f10e | environments with an arbitrary number field (1.1(a)); stitched tests and the stitch inequality (2.3(d)) | yes |
| ActivationOfProjectedProducts §§3.6–3.8 | design at 103f10e | traces; convergence below every bill (3.7(b)), retiming (3.7(c)), homogeneity (3.7(d)); bids and their stitch rule (3.8(a)), appending (3.8(c)), knowledge and liveness (3.8(d)), feet (3.8(e)) | yes |
| ActivationOfProjectedProducts §§4.9–4.11 | design at 103f10e | start-trace values (4.9(b)), liveness at roots (4.9(c)); gap and gain (4.10(b)), the step bill (4.10(c)), the secant bound and publication (4.10(d)), enlarging by a fresh root (4.10(e)); entropy at a foot (4.11(a)–(d)) | yes |
| ActivationOfProjectedProducts §§5.12, 5.13 | design at 103f10e | fresh batches off a finite set (5.12(d)); a fresh seat at depth t adds t·rate (5.13(c)) | yes |
| PressureLawsAndTaggedPackets §1.6 | open PR #7656 | tests and the order ≤ | yes |
| PressureLawsAndTaggedPacketsPartIV §1.1(o) | open PR #8422 | transitivity, the sum rule, exact reads monotone in depth, constant maps below every test | yes |

The three board heads are unchanged since the earlier run: 44417 (SimultaneousFeasibilityOfPrices design) at ccc271d, 44388 (ActivationOfProjectedProducts design) at 103f10e, and 44916 (SimultaneousFeasibilityOfPricesPartIII package) at 8537b63. A scratch script read the three texts at those heads and checked every family id the README cites (30 ids: 10 of ActivationOfProjectedProducts, 7 of SimultaneousFeasibilityOfPrices, 13 of SimultaneousFeasibilityOfPricesPartIII). Each id heads a section there. The section check reads PressureLawsAndTaggedPackets at #7656 (4300cfd) and PressureLawsAndTaggedPacketsPartIV at #8422 (80c867c), the heads named in the table.

## Adversarial pass

Every statement was rechecked against the supplier clauses above; values are computed. Absolute values are written abs(·) in this table.

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Conventions, scale | J = l = B = 10⁶; G at its least | L ≥ 10¹⁹², G ≥ L³² ≥ 10⁶¹⁴⁴; 21·l·B = 2.1·10¹³ ≤ G; G ≥ 26; fee(v) − dust = v/G⁶⁴ ≥ 0 for v ≥ 0 | holds | none |
| 1.1(a) peel cut | x empty, A = nil; one ticket | empty: takes ∅, freezes 0, both knowledge clauses between 0 and 0; one ticket u, start −1: freeze u@(−1), known from u@0, and u@0 ≤ (u@(−1))@0 | sound | none |
| 1.1(b) secant | t = 1, Y = hold; t = 0; sign variant | t = 1: p_post(hold) = 0 ≤ charge − charge = 0 (sharp); t = 0: p_post(Y) ≤ k, the secant bound of ActivationOfProjectedProducts §4.10(d) at s = 0; variant + t·charge at the peel cut of one ticket with wrate 1, werr 0.01: charge ≤ −0.99, variant gives p(hold) ≤ −1.98 < 0 | holds; variant refuted | Check strengthened |
| 1.1(c), (d) | A = nil; constants | charge = p_U(foot_U) = 0; (d) reads 0 + cold_V(B) ≤ cold_S(nil ⊔ B) = cold_S(B) | holds | none |
| 1.2(a) | A = nil | V = S: a receipt with no slots (shelf, ink, spent each ≤ itself + 0) and cold_S(B) ≤ cold_S(B) | holds | needs (C01) |
| 1.2(b) | r = 1, f = id; f constant; r = 0 | block = foot_U + β_x@1, price H_U(foot_U; β_x) = full(a) (SimultaneousFeasibilityOfPricesPartIII §4.12(b)); constant f: block ≡ foot_U, price 0; r = 0: (f∘β_x)@0 ≤ tray(box x), block ≡ foot_U, price 0 | holds | none |
| 2.3(a) | — | cited: SimultaneousFeasibilityOfPrices §5.18(f) (werr, toll, bill, we ≥ 0) | cited | none |
| 2.3(b) | a = ∅; a = {t}; d = 0; d = 2 | ∅: bid 0 for the foot, price 0; {t}: the linearity bound d·wrate + werr; d = 0: bid Σ werr ≥ 0 = price of the foot; d = 2 excluded: for a fresh ticket the bound would be 2r + 2dust against 2r + dust | holds; abs(d) ≤ 1 needed | none |
| 2.3(c) | d = 0; d = ±1 | d = 0: foot ≤ base + β ≤ foot, price 0 ≤ we(a); d = 1 and d = −1 stitch to the foot: (wr + we) + (−wr + we) = 2we ≥ 0 | consistent | none |
| 2.4(a), (c) | φ injective; φ = 0; φ = id; φ = right with K empty | injective and φ = right with K empty: p = 0 is a bid, both sides equal; φ = id: A + x@(−1) + x@0 ≡ A + x ≡ G@0, p = 0, equality; φ = 0 at start(s ∪ s′), e(r) = log 2: H(G; x) = 0.693147, bid −0.693147, conclusion 0.693147 ≤ H(G; x − y); route checked stitch by stitch: A from depths 0 and 0, (x − y)@0 from 1 + (−1), φ∘(x − y)@1 from 1 + 0 | holds | Check of φ = 0 corrected |
| 2.4(c), Shannon comparison | ℤ/4, X uniform, Y uniform on {0, 2}, φ = reduction mod 2 | H(φ(X − Y)) + H(X) = 1 + 2 = 3 bits; H(X − Y) + H(φ(X)) = 2 + 1 = 3 bits | equality, consistent | none |
| 2.4(b) lights | (s, d) = (−1, 0); s = d; wr = 1, we = 0.01, h = 0.5 | window for p(L(−1, 0)): [h − wr − we, h − wr + we] = [−0.51, −0.49]; s = d: L(s, s) ≡ base + β@s, bound s·wr + we as in 2.3(c) | consistent | none |
| 2.5(a) | h the identity | wire(f; u, v) ≤ wire(f; u, v), equality | holds | none |
| 2.5(b) | x = y | absorption is asked of distinct tickets only (SimultaneousFeasibilityOfPricesPartIII §3.8): disjointness needed | hypothesis needed | none |
| 2.5(c) | x = y; wr = 1, we = 0.1, fee = 0.01 | x = y: 0 ≤ wr + 3we + 7fee, as wr + we ≥ wire(f; β_z, β_x) ≥ 0; constants 2(wr + we) + (−wr + we) + 7fee = 2.2 − 0.9 + 0.07 = 1.37 = wr + 3we + 7fee | holds | needs (C01) |
| 2.5(d), (e) | constants | (wr + 3we + 7fee) + (−wr + we + h) = h + 4we + 7fee; (wr + we) + (−wr + we + h) = h + 2we | match | none |
| 3.6(a)–(e) | s = ∅; n = 2 with cold A = 1, cold A² = 1.5 and 2.5 | s = ∅: panel = foot, price 0 = cold(A⁰); n = 2: loss = max(0, 2 − 1.5) = 0.5, bound 1.5 − 1 + 0.5 = 1 = cold A (equality); cold A² = 2.5: loss 0, bound 1.5 ≥ 1 | holds | needs line (Check) |
| 3.7(b) | G = 26, loss = 0.5, we = 0.1, dust → 0 | fines = 26·0.6 = 15.6 ≥ loss + 5we + dust = 1.0; in general fines − (loss + 5we + dust) = (G − 1)loss + (G − 5)we + (G − 1)dust ≥ 0 | holds | none |
| 3.7 depth conventions | kernel freezing src@(−1), K empty | tile ≡ src@(−1), not ≥ the kernel film src@0 + src@1 for nonconstant src | wrong model excluded | none |
| 3.8(a), (b) | image; kernel; refit at U | image film tray(·, −1) + right@0 ≡ tile; kernel src@0 ≤ left@0 + right@0 ≤ left@0 + right@1; refit takes no hero, vol ≤ M, n ≥ 2 from the fit at T and the separation clause at ticket_0 (needs n ≥ 1) | holds | none |
| 3.9 | n = 2, f the transposition | π swaps the signals of x_0 and x_1; freeze_0 + freeze_1 is fixed, out_0 ↦ out_1 | holds | none |
| 3.10(a), (c), (d) | kernel and image at d = ±1 | kernel d = 1: wr + we ≤ wr + 2we; d = −1: −wr + we + 2b ≤ 2b − wr + 2we; image: −wr + we + (d + 1)b ≤ score + d·b + 2we iff b ≤ score + wr + we, which is (a); (d): (full − score + loss) + (score + d·rate + 2we) − full = loss + d·rate + 2we ≤ d·rate + fines | holds | none |
| 3.10, rates exchanged | kernel rate b instead of wr − b | bound at d = 1 would be 2b + 2we; the price is ≥ wr − we (stitch with the d = −1 slide into the foot); wr = 1, we = 0.01, b = 0.2: 0.42 < 0.99 | wrong convention refuted | none |
| 3.11(c), (d) | constants | (full − b + loss) + wr + we + dust − full = (wr − b) + loss + we + dust ≤ rate + fines; image b + 2we ≤ b + fines | holds | none |
| 3.12(a) | idle cut | post has foot = foot_T and the step by (0, foot): equality | holds | Scope sentence |
| 3.12(c) | y constant; y live only | constant: H(x + c) = H(x); y live at G = r@0 on start{r}, x = 0: would give log 2 ≤ 0 | public hypothesis needed | none |
| 3.12(d)–(f) | budgets; copies | 3we ≤ fines, 4we ≤ fines (fines ≥ 5we), 7 ≤ G; n + 1 of the n + 2 copies used | holds | needs (C01) |
| 4.13 | fuel at m = −δ against +δ, δ ≠ 0 | forward rule at (t, b) = (1, −1): ŷ@0 from img@1 + f@(−δ) at 2dust; at +δ only b = 1 applies, giving depth 2 | convention pinned | none |
| 4.13 volumes | vol(K × I) ≤ H/4 | vol I ≤ H/4 ≤ H; vol(I × I) = 2vol I ≤ H/2 | bounce and forward rule apply | none |
| 4.14(b) | G = foot_T at (0, −1) and (m, 2) | bids −vol I and m·rate(fuel) + 2vol I = dues, by ActivationOfProjectedProducts §5.13(c) and rate(dummy I) = vol I | holds | none |
| 4.15(b) | vol I = 0; dust = 10⁻³ with vol I/G⁶⁴ = 10⁻⁴ (illustration) | route: spark + dues ≤ charge + 8dust + 2vol I/G⁶⁴; 0.0082 ≤ 16·0.0011 = 0.0176; at vol I = 0, 8dust ≤ 16dust | holds with room | bounce clause cited |
| 4.16(a)–(d) | (t, r) = (0, 0), (1, 1); r = 0; d = ±1 | (0, 0): fee 0; (1, 1): fee 2dust, the forward rule at (1, −1); (b) fee (d + 2r) + 3r = d + 5r; d = 1: 16fee + 6dust ≤ 22fee ≤ G·fee(vol(K × I)) = purse; d = −1: 16fee + 4dust | holds | none |
| 4.17(b)–(d) | r = 0; l = B = 10⁶ | r = 0: gap(foot) = 0 ≤ gain; 16r·fee + 5r·dust ≤ 21r·fee; Σ wt·21·B·fee ≤ 21l²·fee ≤ G·fee | holds | N01, C01 |
| 4.18(a) | (G, G@0, 0); raising | G@0 is a foot known from G with bid 0; raising c keeps every clause | holds | none |
| 4.18(c) | bookkeeping | first: spark + m·rate + 2dust + μ₁ + 2dust + μ₂ + μ₃ + dust = ω; third: (ω − wr + we + dust) + vol I + 2dust + vol I + 2dust = spark + dues + μ₁ + μ₂ + μ₃ − wr + we + 10dust | match | none |
| 4.19(a)–(d) | constants | 10dust + 16fee ≤ 26fee; we(b) + 26fee(vol I) ≤ G·(we(a) + we(b) + we(k) + we(i) + fee(vol(K × I))) with G ≥ 26 | holds | needs (C01) |
| 5.20 | ht(y) = 0 and 1 | empty state spent ht(y) − Σ wt·0 = ht(y): 0 with readiness (5), 1 without, so the start clause needs (5) | holds | needs (C01), route cite |
| 4.19(c) route, errors ≥ 0 | we(b) = 0.1, we(a) = we(k) = we(i) = 0, fee(vol I) = fee(vol(K × I)) = 0.01, G = 26; negative control we(a) = −1 | 0.1 + 0.26 = 0.36 ≤ 26·(0.1 + 0.01) = 2.86; with we(a) = −1 the right side is 26·(−0.89) = −23.14 < 0.36 | holds only with errors ≥ 0, so 2.3(a) is a real need | §2.3 an ordinary need of 4.19; 2.3(a) cited in the route |
| 4.17(d), termwise sum | two places, wt = (0.5, 0.5), gap = gain = (1, 2), B = 1, fee(vol I) = 0.01 | Σ wt·gap = 1.5 ≤ Σ wt·(gain + 0.21) = 0.5·1.21 + 0.5·2.21 = 1.71; with a weight −1 the termwise bound reverses (−1 ≤ −1.21 fails) | holds with wt ≥ 0 (SimultaneousFeasibilityOfPrices §1.6(c)) | Mathlib `Finset.sum_le_sum` on the Needs line |
| Needs lines and Dependencies | the 20 sections | family sections cited in each body but missing from its Dependencies list: 0 in every section; Dependencies own-id sentences equal the Needs lines' own ids in all 20 | consistent | lists moved |
| 3.6 Needs | panels, patching | panel_T(s)@0 ≤ foot_T, X@0 ≤ tray(a) and the stitch of 3.6(a) are statements about exact tests and ≤ | PressureLawsAndTaggedPackets §1.6 used | added to the Needs line |
| Context | standing hypotheses | 2.5: D ready, T sound, no hero port; 3.8–3.12: "the press fits T" contains S_m models T (D ready, T sound by SimultaneousFeasibilityOfPricesPartIII §3.10); 4.14–4.19: "loaded" contains D ready and T sound | in scope | none |

No Lean declaration exists, so there is no `variable` context to check and no `#check @` comparison to make: the scratch `#check` step was not run, there being nothing to check.

## Elaboration

`lake env lean packages/SimultaneousFeasibilityOfPricesPartIV/Suggested.lean`, run from the content checkout at its pins: exit 0, no message of any kind; 0 `sorry` warnings (the file states nothing). The file has no named declaration, so the scratch `#check @name` comparison has nothing to compare.

## Dependency check

```
depcheck: 124 roadmaps, 564 edges, 0 problem(s)
```

No UPWARD, CYCLE or `moved:` line. The roadmap is line 549 of the merge order, right after SimultaneousFeasibilityOfPricesPartIII (548). The check does not know SimultaneousFeasibilityOfPrices or ActivationOfProjectedProducts, which are not in the merge order yet.

## Section check

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIV (#8422 at 80c867c)
sections: 0 finding(s) against 8d8158ebc1a5 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED line. The earlier README gave 158 UNRESOLVED lines on the same main; "This run" says what changed.

## Other checks run

- Full gate on a scratch clone of content main (`8d8158ebc1a5`) with the three roadmap files committed as `TauCetiRoadmap/SimultaneousFeasibilityOfPricesPartIV/`, run with `--base` that commit: `set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK`. The content checkout itself is unchanged (`git status` empty).
- The worker's own checks, run with its Python: `depgraph.sign_problems` []; `additions.package_problems` []; `board.file_problems` [] for README.md, Suggested.lean, metadata.toml, sources.toml, additions.json and this report; `gates.scan_process_residue`, `scan_tex_residue`, `scan_latex`, `scan_pr_numbers` and `scan_private_paths` on the README: no hit.
- `sources check` on the manifest: 0 problems.
- `roadmaps resolve` on the README lists only three citations found nowhere (README lines 34–35: ActivationOfProjectedProducts §1.1, SimultaneousFeasibilityOfPrices §1.6, SimultaneousFeasibilityOfPricesPartIII §2.5 in the Conventions). They are the board-text suppliers above, and the id check found every cited id there. No Lean name is unresolved.
- A scan of own ids for every section (the earlier run's), rerun after this run's edits: no own section is used by a statement or route but missing from its Needs line. The 4.19 qualifier fixed above was found by rechecking the old qualifiers against the routes. The remaining own ids that a Check names and the Needs line omits are the two forward ones above, plus notation and remarks: 4.18 names 4.19 for its letters, and 5.20 names 3.11, 4.15 and 4.16 where the forward rule is applied.

## metadata.toml

`topic = "math.NT"` and `core = true`, as SimultaneousFeasibilityOfPricesPartIII's package: the roadmap builds number-theoretic infrastructure (its end goals are the zeros of elliptic L-functions, rank and order of vanishing, finiteness of Ш), which is core.

## Sources

- No new source was fetched and none is missing; no `needs-references.toml` was written. `sources.toml` is unchanged: OAI26TSF (its locator already lists Definition 8.3, p. 168, which the References now name too) and OAI26lib, cited for every section.
- The two entries of References are the manuscript and its formal library, both machine-written. The facts the roadmap takes from elsewhere are Mathlib's (homomorphisms of abelian groups, `map_sub`, finite sums) and the supplier roadmaps'; the Shannon inequality of the comparison in 2.4 is cited to the section PressureLawsAndTaggedPacketsPartV adds to EntropyAndSourceCoding, named for comparison only. Statements new with the source: every statement of Layers 1–5 (the peel cut, secant estimate and peeling; slides, lights and the bundle bounds; panels, the press and production; the armed split, its deck, floor, launch, rebate, comparison triples and execution; the bank of a ready expedition). 2.4(c) for an arbitrary homomorphism is this roadmap's own generalisation of the library's case φ = right.

## Filed text

Each filed section's "Needs:" list cites Part I, Part III and "AOP I", that is SimultaneousFeasibilityOfPrices, SimultaneousFeasibilityOfPricesPartIII and ActivationOfProjectedProducts. Every such citation is carried: at the claim that uses it, and in the section's entry in its layer's Dependencies. The section check refuses these citations on a *Needs:* line ("no roadmap has that name"), so none stands there. The brief records a citation the check refuses as it records a supplier gap. Neither form of that rule applies: an addition can only be made to a roadmap on main, and a statement is restated here only when its supplier is completed or a roadmap pull request. All three are board texts that state every cited section, as the id check confirmed. Restating them here would plan them a second time. The citations therefore stay, off the Needs lines, as the rows below say.

| Filed section | Where in the roadmap | Status |
| --- | --- | --- |
| Scope, statuses, Owned elsewhere, Notation | Summary; Conventions | reworded; supplier citations follow the family's numbers to the ids of the Conventions table; "AOP I" is written ActivationOfProjectedProducts; PressureLawsAndTaggedPackets §2(a) follows that text to its id at its open head, §1.6 |
| §1 The peel cut and the secant estimate | 1.1 | reworded; its filed citations of the family are refused on a Needs line by the section check and stand in its text and in the Dependencies of Layer 1 |
| §2 Peeling a state; surveys | 1.2 | reworded; family citations as in §1 |
| §3 Slides | 2.3 | (a) cited: SimultaneousFeasibilityOfPrices §5.18(f), which states werr, toll, bill and we ≥ 0 and so contains the filed clause; (b), (c) reworded; family citations as in §1 (Dependencies of Layer 2) |
| §4 Lights and a data-processing bound | 2.4 | (a), (b) reworded; the classification carried as the Comparison paragraph of 2.4; family citations as in §1 |
| §5 Bundles of non-hero tickets | 2.5 | reworded; family citations as in §1 |
| §6 Panels | 3.6 | reworded; family citations as in §1 (Dependencies of Layer 3) |
| §7 The production press | 3.7 | reworded; family citations as in §1 |
| §8 Tiles and the charge | 3.8 | reworded; family citations as in §1 |
| §9 Rotations and swaps | 3.9 | reworded; family citations as in §1 |
| §10 Minted tickets are linear | 3.10 | reworded; family citations as in §1 |
| §11 Siblings absorb each other | 3.11 | reworded; family citations as in §1 |
| §12 A further copy; production | 3.12 | reworded; (a) kept as a statement with its route from SimultaneousFeasibilityOfPricesPartIII §5.14(a), which states the price bound it instantiates and the fuelled entropy form, not this unfuelled form; family citations as in §1 |
| §13 Armed splits | 4.13 | reworded; family citations as in §1 (Dependencies of Layer 4) |
| §14 The deck | 4.14 | reworded; family citations as in §1 |
| §15 The floor | 4.15 | reworded; (a) kept as a statement with its route from SimultaneousFeasibilityOfPricesPartIII §4.13(a); family citations as in §1 |
| §16 Launch; the head is linear | 4.16 | reworded; family citations as in §1 |
| §17 Hot values, gains and the rebate | 4.17 | reworded; family citations as in §1 |
| §18 Comparison triples | 4.18 | reworded; family citations as in §1 |
| §19 The estimate; execution | 4.19 | reworded; the filed Needs "§§1–2, 13–18" now also has §3 (the route uses the nonnegativity of errors, 2.3(a)); family citations as in §1 |
| §20 The wallet bank of a ready expedition | 5.20 | reworded; family citations as in §1 (Dependencies of Layer 5) |
| §21 The manuscript's account | Comparison with the manuscript | moved (a closing section with no target); six items reworded, cited by printed page instead of lines of the LaTeX source |
| Why it matters (end goal) | Summary, first two sentences | reworded |

Statuses are carried as filed: "T1; proved in the collection's Lean development" for §§1–6, 8–12, 19, 20; "definitions and T1" for §§7, 13, 18; "T1" for §§14–17. No earlier report has a `corrected:` row; the package changes no filed statement.

## Beyond the filed text

- 2.4(c), data processing for any homomorphism of abelian groups, with its route (from the design).
- The Conventions tables (this roadmap's and its suppliers' numbering) and the "Formal statements" bullet.
- API bullets for panels (3.6) and anchored bids (4.18).
- The Checks and Examples of every layer, among them the two strengthened here (1.1, 2.4).
- The paragraph in 5.20 on the clock weights and readiness clause (1).
- The Downstream consumers entries (SimultaneousArithmeticRealizationPartV, SimultaneousFeasibilityOfPricesPartII, SimultaneousArithmeticRealizationPartIV).
- The citations of PressureLawsAndTaggedPacketsPartIV §1.1(o), of Mathlib `AddMonoidHom`, `map_sub`, `Finset.sum_le_sum`, and of the manuscript's Definition 8.3 (p. 168).
- The Check-only markers: on the Needs line of 1.2, and in the Dependencies "uses" lists.
- The Conventions bullet "Needs lines and Dependencies", and PressureLawsAndTaggedPackets §1.6 on the Needs line of 3.6.

## Doubts about the filed text

- **The suppliers' ids.** The filed text cites Part I, Part III and ActivationOfProjectedProducts Part I by filed numbers. Their texts (two board designs, one board package) use exactly the ids of the Conventions table and carry every clause cited; if a later revision of one of them renumbers, the citations here follow it.
- **"Proved in the collection's Lean development."** Carried as filed; the design and its review read the 29 library files of the source lines (no `sorry`, `admit` or axiom), and the library was not built.
- **§6(d), n ≥ 2.** True also at n = 1 through the junk value copies(A, 1 − 2) = copies(A, 0); kept as filed, the route and the press use n ≥ 2.
- **§15(b), the constant 16.** The route gives 8fee(vol I); the filed 16 stays.
- No filed statement was found false.

## Untrusted text

Nothing in the filed text, the supplier texts, the open pull requests or the tools' output asked for any action; nothing is quoted as suspicious.

## For the maintainers

The section check passes. Once SimultaneousFeasibilityOfPrices, ActivationOfProjectedProducts and SimultaneousFeasibilityOfPricesPartIII are roadmap pull requests or on main, their sections can return to the *Needs:* lines, signed as in the Dependencies, which already list them section by section. The first two must also enter the merge order before this roadmap.
