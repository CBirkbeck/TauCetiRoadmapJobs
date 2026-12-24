# DESIGN-SimultaneousFeasibilityOfPricesPartIV

Design of SimultaneousFeasibilityOfPricesPartIV: `packages/SimultaneousFeasibilityOfPricesPartIV/design/README.md`, `design/plan.json` and `sources.toml`.

## What the design covers

Five layers, 20 sections, in the family's numbering (minor id = filed number):
- Layer 1, peeling: 1.1 the peel cut, the secant estimate, its form at a pair, peeling at a pair; 1.2 peeling a state (headline move), surveys.
- Layer 2, slides, lights and bundles: 2.3 slides; 2.4 the data-processing bound for trace prices (filed (a)), lights (filed (b)) and the new general clause (c) for any homomorphism of abelian groups; 2.5 wire, difference and image bounds for bundles of non-hero tickets.
- Layer 3, production: 3.6 panels and patching; 3.7 the production press (definitions); 3.8 tiles and the charge; 3.9 rotations and switches; 3.10 linearity of minted tickets; 3.11 mutual absorption and soundness of the press cut; 3.12 a further copy, the public-read bound, production at a state (headline move).
- Layer 4, execution: 4.13 armed splits (definitions); 4.14 the deck; 4.15 the floor; 4.16 launch and linearity of the head; 4.17 hot values, gains and the rebate; 4.18 anchored bids and comparison triples; 4.19 the estimate and execution at a state (headline move).
- Layer 5: 5.20 the wallet bank of a ready expedition (headline).
- A closing "Comparison with the manuscript" (the family's §21), states no target.

Every filed clause is carried; each section has its route, the filed status, library locators (file and declaration names, no line numbers), a *Needs:* line, and Checks where they earn their place (26 Check bullets in all, each computed). Each layer ends with Examples and Dependencies. The README is in the current shape: overview (end goal first), Conventions, layers, comparison, downstream consumers, scope and ownership, supplier contracts, references.

## Decisions

1. **The three main suppliers have no README; they are cited, not moved down.** SimultaneousFeasibilityOfPrices (Part I), SimultaneousFeasibilityOfPricesPartIII and ActivationOfProjectedProducts exist only as triaged targets on the board (`packages/<Name>/target.md`, no `design/`); none is on main, in an open pull request, in the board-packages index or in the merge order. I checked: `ls` of the three packages, the board branches and history (only TARGET branches), `roadmaps list` (no open pull request), `ORDER.txt` (absent), the board-packages index (empty). The filed text (its "Owned elsewhere") makes them the owners of everything this roadmap stands on: traces, prices, bids, steps and H; shapes, bundles, the scale, wallets, Production, Execution and the bank structure; machines, expeditions, readiness, stages, the wallet of a stage, the translator calculus, cuts and deals, and the twelve laws at a state. Moving those notions down would plan here some thirty sections of three roadmaps that are claimed for design, invert the family's direction of supply (Parts I and III would have to cite Part IV), and contradict the filed citations. The precedent ArithmeticTensorProductFormulaPartVIII moved down a handful of notions from undesigned parts; here the dependency is the whole of the three suppliers. So the README cites them by the ids their triages fix (minor id = filed number: SimultaneousFeasibilityOfPrices §§1.1–1.7, 3.11–3.13, 5.18; SimultaneousFeasibilityOfPricesPartIII §§1.1–1.3, 2.4–2.7, 3.8–3.10, 4.11–4.13, 5.14–5.15; ActivationOfProjectedProducts §§1.1–1.2, 2.3–2.5, 3.6–3.8, 4.9–4.11, 5.12–5.13), and the section check reports every such citation as UNRESOLVED (below). This is a sequencing blocker, as the triage foresaw (its R1): the design can be accepted only once those three roadmaps have READMEs with these ids, and every citation must then be re-checked against them. If a reviewer or the operator prefers the move-down instead, the list of moved notions is exactly the supplier contracts of the README.
2. **Ids.** 1.1–1.2, 2.3–2.5, 3.6–3.12, 4.13–4.19, 5.20 and "Comparison with the manuscript" for §21, with a table in Conventions; clause letters kept; the new clause is 2.4(c). The section check accepts the non-contiguous ids.
3. **Already owned clauses (triage G3).** Filed §3(a) (werr ≥ 0, we ≥ 0) is carried as the citation of SimultaneousFeasibilityOfPrices §5.18(f) (filed Part I §18(f): "werr, toll, bill and we are ≥ 0", which contains it). Filed §12(a) and §15(a) are kept as statements here, each with a one-line route from SimultaneousFeasibilityOfPricesPartIII §5.14(a) (the bound after a feasible cut, applied to foot + u@1) and §4.13(a) (T commutes with the two projections of a product): the filed Part III texts state neither in this form, and Part III has no README to cite a bare form from.
4. **Trace-level lemmas owned here (triage G4).** 2.4(a) and 2.4(c) (data processing), 3.12(c) (adding a public signal), 4.18(a) (anchored bids) hold for every trace and are stated here at that generality. ActivationOfProjectedProducts' filed text and triage plan none of them; its design should cite these rather than restate them.
5. **Generality (triage G5a): 2.4(c).** For abelian groups F, F′, a homomorphism φ : F → F′, signals x, y : Ω → F, A of depth 0, G good with G@0 ≤ A + x ≤ G@0, y live at A and Bid(A + x@(−1) + (φ∘x)@0; p): H(G; φ∘x − φ∘y) ≤ H(G; x − y) + p. I re-checked each step of the filed route with a general φ (README 2.4, Route (c)): the only properties used are φ∘(x − y) = φ∘x − φ∘y (Mathlib `map_sub`), that a function of a read signal is read at the same depth, and that liveness passes to functions. The library's `dpi` (IPC/DPI.lean) states only φ = right. Filed 2.4(a) stays a target and is the case φ = right.
6. **Generality (triage G5b): not adopted here; proposed to Part III.** Readiness clause (1) (every clock weight is 1/[K : ℚ]) is used by no route of this roadmap: the weights enter only 4.17(d), through wt ≥ 0 and Σ wt ≤ l, which are palette laws. In the library, the field `weights` of `Expedition.Ready` (IPC/Expedition.lean) occurs in none of the 63 IPC files I read (the 28 of this part's source lines and 35 of Part III's, among them Stationary, Honor, Redeem, Mask, Deal, Through, Draft, Sides, Receipt, Cut, Cargo, Symmetry), by name or by positional destructuring of the structure. But a bank theorem under clauses (2)–(16) here would need Part III's theorems (soundness under supplies, deals, the twelve laws at a state) under (2)–(16), which Part III states under full readiness; restating them is not this roadmap's to do. Readiness is Part III's definition: if its design confirms that no route of Part III uses clause (1), it can drop the clause from readiness (or state its theorems without it), and 5.20 then holds at that generality with no change here. The README records the fact about this roadmap's routes (a paragraph in 5.20).
7. **End goal.** The Summary opens with the end goals the filed "Why it matters" names (ZerosOfEllipticLFunctions, RankAndOrderOfVanishing, TateShafarevichFiniteness) and the chain to them: SimultaneousArithmeticRealizationPartV's realization theorem (its filed §24, which applies this part's §20 and the inventory theorem) and SimultaneousFeasibilityOfPricesPartII (the inventory theorem). TateShafarevichFiniteness is on main; the other two are open pull requests; all three are named in prose only.
8. **No backticked names of this roadmap.** The design stage has no `Suggested.lean`; the README backticks only Mathlib names (`AddMonoidHom`, `map_sub`, `Finset.sum_le_sum`), checked at the pin. Library identifiers are in plain type. plan.json proposes Lean names (e.g. `Expedition.Ready.walletBank`); the package's `Suggested.lean` would state 5.20 as `Nonempty` of the bank (the library's form, `Ready.bank : Nonempty (P.Bank D.extra)`, IPC/Bank.lean), together with 1.2(a), 3.12(f), 4.19(d) and 2.4(c), against the suppliers' `Suggested.lean` files once they exist.

## Adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1(b) secant estimate | t = 1, Y = hold, C feasible at safe U; wrong sign variant | LHS p_post(hold) = 0 (good, depths 0); RHS charge − charge = 0; variant RHS 2·charge | holds, sharp | Check added |
| 1.1(b) | t ≤ 0, any real t | the secant bound of ActivationOfProjectedProducts §4.10(d) holds at every clock cons(s, κ), s any real (a price is ≤ the bill at every clock, §3.7(b)) | holds for all real t | none |
| 1.1(a) peel cut | x empty; general x | props ∅ ⇒ Σ ht = 0; give ∅ ⇒ give clauses vacuous; film@0 ≥ tray(box x) and film known from tray | sound | none |
| 1.1(d) | A = noop of the empty context | charge = p(foot) = 0; inequality becomes cold_V(B) ≤ cold_S(B) (nil costs 0, SFP I §5.18(a)) | consistent with receipts | Check added |
| 1.2(a) | A = nil | V = S works: receipt with equal wallets, 0 + cold_S(B) ≤ cold_S(B) | holds | Example |
| 1.2(b) | r = 1, f = id; f constant | price H_U(foot; β_x) = full(a); constant read ≡ foot, price 0 | agrees with SFP III §4.12(b) | Check added |
| 2.3(b) | a = ∅; a = {t}; d = 0; d = 2 | ∅: bid 0 for foot (price 0); {t}: linearity bound d·wrate + werr; d = 2: linearity not given for |t| > 1 | hypothesis \|d\| ≤ 1 needed | Check added |
| 2.3(c) | d = 0 | base + β ≡ foot, price 0 ≤ we(a) | consistent with 2.3(a) | Check added |
| 2.4(c) | φ injective; φ = 0; φ = right; Shannon analogue in ℤ/4 with Y uniform on {0, 2}, φ = reduction mod 2 | injective: p = 0 is a bid, conclusion an equality; φ = 0 at start(s), x the roots' signal: p = −Σe = −H(G; x), conclusion H(G; x) ≤ H(G; x − y); Shannon: H(φ(X−Y)) + H(X) = 1 + 2 = 3 bits = H(X−Y) + H(φX) = 2 + 1 | holds; additivity of φ used exactly once (φ∘(x−y) = φ∘x − φ∘y) | new target, Checks added |
| 2.4(b) lights | (s, d) = (−1, 0); s > d | window for p(L(−1, 0)): [h − wr − we, h − wr + we], width 2we ≥ 0; s > d excluded (extension rule only raises depth) | consistent | Check added |
| 2.5(b) | x = y | absorption is asserted only for distinct tickets; disjointness needed | hypothesis needed | none |
| 2.5(c) | x = y (allowed) | LHS H(0) = 0; RHS ≥ (wr + we) + 2we + 7fee ≥ 0 since wr + we ≥ wire ≥ 0 | holds | Check added |
| 2.5(c)–(e) constants | — | 2(wr + we) + (−wr + we) + 7fee = wr + 3we + 7fee; (wr + 3we + 7fee) + (−wr + we + h) = h + 4we + 7fee; (wr + we) + (−wr + we + h) = h + 2we | match the filed constants | none |
| 2.5(c) one-key bundle | a = one(t) | wr + 3we + 7fee = rate + 3err + 7fee ≤ rate + G(err + fee) as G ≥ 7 | the diagonal law's intermediate bound | Check added |
| 3.6(d) | n = 2; n = 1 | n = 2: bound max(cold A, cold A² − cold A) ≥ cold A = LHS (equality iff 2cold A ≥ cold A²); n = 1: LHS p(foot) = 0, bound 0 + max(0, cold A) ≥ 0 via the junk value copies(A, 1 − 2) = copies(A, 0) | true; n ≥ 2 used by the route | Check added; n ≥ 2 kept as filed |
| 3.6(b) | s = ∅ | panel = foot, price 0 = cold(A^0) | holds | Check added |
| 3.7(b) | loss = we = 0 | dust ≤ G·dust; general: G·loss ≥ loss, G·we ≥ 5we, G·dust ≥ dust with G ≥ 26 | holds | none |
| 3.7 depth conventions | kernel freezing src@(−1), K empty | tile ≡ src@(−1), which does not determine a nonconstant src at depth 1, so not ≥ the kernel film | wrong model excluded by 3.8(a)–(b) | Check added |
| 3.8(a) | image; kernel | image: film = tray(·, −1) + right@0 ≡ tile; kernel: src@0 ≤ left@0 + right@0 ≤ left@0 + right@1 and conversely | holds | none |
| 3.10(c) | kernel d = 1, −1; image d = 1, −1 | kernel d = 1: route d·wr + we + (1 − d)b = wr + we ≤ wr + 2we; d = −1: −wr + we + 2b ≤ 2b − wr + 2we; image: −wr + we + (d + 1)b ≤ score + db + 2we ⟺ b ≤ score + wr + we | holds | none |
| 3.10 rates | exchanged kernel/image rates | kernel bound at d = 1 would be 2b + 2we, while the price is ≥ wr − we (stitch with the d = −1 slide into the foot) | wrong convention refuted when wr − we > 2b + 2we | Check added |
| 3.10(d), 3.11(c)–(d) | — | loss + d·rate + 2we ≤ d·rate + fines; (full − b + loss) + wr + we + dust − full = (wr − b) + loss + we + dust ≤ rate + fines; b + 2we ≤ b + fines | hold (G ≥ 2) | none |
| 3.12(c) | y constant; y only live | constant: H(x + c) = H(x); live y with x constant would give H(G; y) ≤ 0 | public hypothesis needed | Check added |
| 3.12(d) | budgets | 3we ≤ fines, 4we ≤ fines, 7 ≤ G | hold, G ≥ 26 | Check added |
| 3.12(f) | Has(blueprint^(n+2)) | slots of blueprint^(n+2) = n + 2 copies of a's slots ⊇ (n copies ⊔ one) | Has passes to smaller bags (SFP I §3.11(d)) | none |
| 4.13 | fuel at m = −δ vs +δ (δ ≠ 0) | forward rule at (1, −1): ŷ@0 from img@1 + f@(−δ), fee 2dust; at +δ only b = 1 applies, giving depth 2 | convention pinned | Check added |
| 4.13 volumes | vol(K × I) ≤ H/4 | vol I ≤ H/4 ≤ H; vol(I × I) = 2vol I ≤ H/2 | bounce and forward rule apply | none |
| 4.15(b) | vol I = 0; general | route: spark + dues ≤ charge + 8dust + 2vol I/G⁶⁴ ≤ charge + 8fee(vol I) ≤ charge + 16fee(vol I); at vol I = 0: 8dust ≤ 16dust | holds | Check added |
| 4.16(b) | r = 0, d ≥ 0 | fee (d + 0)·dust = d·dust: z from p + f at 0, ŷ@d from img@d + f at d·dust | holds | Check added |
| 4.16(d) | d = 1, d = −1 | 16fee + 6dust ≤ 22fee ≤ G·fee(vol(K × I)) = purse; d = −1: 16fee + 4dust | holds (G ≥ 22, vol K ≥ 0) | Check added |
| 4.17(c) | r = 0 | gap(foot) = 0 ≤ gain (gain ≥ 0) | holds | Check added |
| 4.17(d) | l = 10⁶, B ≤ l | 21·l·B ≤ 21·10¹² ≤ l¹⁰²⁴ ≤ G | holds | Check added |
| 4.18(c) | constants | first: spark + m·rate + 2dust + μ₁ + 2dust + μ₂ + μ₃ + dust = ω; third: (ω − wr + we + dust) + vol I + 2dust + vol I + 2dust = spark + dues + μ − wr + we + 10dust | match | Check added |
| 4.19(a), (c) | constants | 10dust + 16fee ≤ 26fee; we(b) + 26fee(vol I) ≤ G·(we a + we b + we k + we i + fee(vol(K × I))) | hold (G ≥ 26) | Check added |
| 5.20 start | ht(y) = 1 (clause (5) dropped) | spent of the empty state = ht(y) − 0 = 1 ≠ 0 | clause (5) needed | Check added |
| 5.20 weights | clause (1) | used by no route here; 4.17(d) uses wt ≥ 0, Σ wt ≤ l only | (1) unused here | remark added; proposal to Part III |
| Context (all) | standing hypotheses | 2.5: D ready, T sound, a without hero ports; 3.8–3.12: "the press fits T" includes S_m models T (D ready, T sound); 4.14–4.18: "loaded" includes D ready, T sound | in scope | none |
| Duplication by object | Mathlib, Tau Ceti at the pins | no traces, wallets, expeditions in Tau Ceti (grep "wallet", "expedition", "letter supply": no file); Mathlib only `AddMonoidHom`, `map_sub`, `Finset.sum_le_sum` used | no duplication | none |

## Notions moved down from later roadmaps

None. The suppliers are not later in the merge order: they are not in it at all, and the triage places them before this part. The alternative (move them down) is discussed in Decision 1.

## Proposed Part IIs and proposals to other roadmaps

No Part II. Proposals to roadmaps still at the target stage, for the worker to relay:
- SimultaneousFeasibilityOfPricesPartIII: readiness clause (1) is used by no route of this part and by none of the 63 library files of the bank's folder (Decision 6); its design may drop it, which generalises 5.20 for free.
- SimultaneousFeasibilityOfPrices, SimultaneousFeasibilityOfPricesPartIII, ActivationOfProjectedProducts: this design cites them at the ids in the Conventions table (the ones their triages recommend); their designs should keep those ids or report the mapping.
- ActivationOfProjectedProducts: 2.4(a), 2.4(c), 3.12(c) and 4.18(a) are owned here; its design should not plan them again.
- SimultaneousArithmeticRealizationPartIV: its filed §1(d) (data processing at a clean start) is the instance of 2.4(c) at τ = start(s ∪ t), A = roots(t, 0) and x covering s, with p = p_start(s)(x@(−1) + (φ∘x)@0) ≤ −H₀(s, x) + H₀(s, φ∘x) by its own §1(c); it can cite 2.4(c).

## Gaps

plan.json has no gap entry. The unresolved supplier citations are not gaps in the plan's sense (the statements are planned by named roadmaps of the family, not missing); they block the section check until those roadmaps have READMEs (Decision 1).

## Sources

- OAI26TSF (manuscript), read from the cache: every locator checked at its printed page, with the running heads of pp. 168, 238, 246, 249, 255 read (printed number = page position): Definition 8.3 (p. 168), Theorem 9.9 (p. 238), "Realizing expressions on the chosen inputs", Definition 9.16, "Linearity and repeated translation" (p. 240), "A score bound for several demands on one input" (p. 241), Section 9.3 (p. 242), Definition 9.20 with (9.1) (p. 246), Definition 9.24 (p. 249), "Rates within a tier and sums across tiers" with (9.3) and "Isolating the contributions of one or two copies" (p. 251), "Comparing two copies at the same tier" (p. 252), "Passing to images and kernels simultaneously" and "The local correction at a split" (p. 254), "The discrepancy after a split" (p. 255). Witnesses: OAI26TSF lines 8296, 11824, 11939, 11953, 11960, 11984, 12032, 12227, 12237, 12391, 12486, 12504, 12569, 12654, 12672, 12702.
- OAI26lib: Bank.lean (the manifest's entry) and 63 further IPC files fetched through the sources service without recording (cache only, same commit), to check declaration names, hypotheses (e.g. Sound.bundle_diag asks x and y only disjoint from z; Sound.shadow asks all three disjoint; Safe.wire_equiv asks T safe), the absence of `sorry`, `admit` and `axiom`, and the use of `weights`. The files imported from LEX, Inv and Gems were not read; no statement here depends on them beyond what the suppliers own.
- `sources.toml`: `cited_for` changed to the README ids, Definition 8.3 (p. 168) added to the OAI26TSF locator, the OAI26lib locator mapped to README ids; `sources check`: 0 problems.
- No text is missing; no `needs-references.toml` was written.
- Only the two machine-written sources are cited. Statements new with them (not in the classical literature): everything in Layers 1–5; the classical facts used (homomorphisms of abelian groups, finite sums) are Mathlib's.

## Ownership and overlaps

- `roadmaps overlaps SimultaneousFeasibilityOfPricesPartIV`: "No roadmap SimultaneousFeasibilityOfPricesPartIV on main or in an open roadmap pull request" (new roadmap; nothing to compare at heads).
- `roadmaps grep -i --readme-only` over main and the 479 open heads for "wallet bank", "expedition", "armed split", "secant estimate", "anchored bid", "trace price": no match; "data-processing" matches only Kullback–Leibler statements (DenoisingDiffusion, LogConcaveFunctionalInequalities, OptimalTransport, HypothesisTestingExponents), other objects; "public read|is public" matches unrelated prose.
- Board: no design README names wallet banks, ready expeditions, armed splits, anchored bids, secant estimates or peel cuts; the targets that do are this family, SimultaneousArithmeticRealization I–V, ActivationOfProjectedProducts III–IV, GlobalAndLocalRegisters III and V and ArithmeticTensorProductFormulaPartX (citations of this family or homonyms, compared in the triage).
- The open-pull-request list of this job (110 names) contains none of the family's suppliers.

## Dependency-check output

```
candidate: SimultaneousFeasibilityOfPricesPartIV is not in the merge order yet; checked as if placed after PressureLawsAndTaggedPacketsPartIV (the intake inserts it when its design is accepted)
depcheck: 104 roadmaps, 480 edges, 0 problem(s)
```

No UPWARD or CYCLE line.

## Section-check output

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIV (#8422 at 3406cbf)
sections: 113 finding(s) against 5006ff29e224 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

All 113 findings are of one form, `UNRESOLVED: TauCetiRoadmap/SimultaneousFeasibilityOfPricesPartIV/README.md:<line>: <Supplier> §<id>: no roadmap has that name`, for the three suppliers without a README (35 ActivationOfProjectedProducts, 20 SimultaneousFeasibilityOfPrices, 58 SimultaneousFeasibilityOfPricesPartIII). There is no CYCLE, HELD, NO-NEEDS or UNSECTIONED line, and PressureLawsAndTaggedPackets §1.6 and PressureLawsAndTaggedPacketsPartIV §1.1 resolve at their open heads. They cannot be cleared by an edit of this README without removing real prerequisites (Decision 1). By cited section (README lines):

| Citation | Lines | README lines |
| --- | --- | --- |
| ActivationOfProjectedProducts §2.3 | 4 | 70, 147, 223, 504 |
| ActivationOfProjectedProducts §3.7 | 3 | 70, 123, 478 |
| ActivationOfProjectedProducts §3.8 | 11 | 70, 123, 147, 223, 323, 353, 388, 426, 452, 478, 504 |
| ActivationOfProjectedProducts §4.10 | 4 | 70, 323, 353, 478 |
| ActivationOfProjectedProducts §4.11 | 8 | 147, 176, 323, 353, 406, 452, 478, 504 |
| ActivationOfProjectedProducts §5.12 | 1 | 388 |
| ActivationOfProjectedProducts §5.13 | 4 | 176, 323, 406, 426 |
| SimultaneousFeasibilityOfPrices §1.4 | 4 | 87, 223, 245, 478 |
| SimultaneousFeasibilityOfPrices §1.5 | 2 | 245, 478 |
| SimultaneousFeasibilityOfPrices §1.6 | 1 | 478 |
| SimultaneousFeasibilityOfPrices §3.11 | 7 | 70, 87, 123, 223, 245, 353, 529 |
| SimultaneousFeasibilityOfPrices §3.12 | 5 | 223, 245, 353, 529, 557 |
| SimultaneousFeasibilityOfPrices §5.18 | 1 | 123 |
| SimultaneousFeasibilityOfPricesPartIII §1.3 | 2 | 426, 504 |
| SimultaneousFeasibilityOfPricesPartIII §2.4 | 6 | 261, 323, 388, 406, 426, 504 |
| SimultaneousFeasibilityOfPricesPartIII §2.6 | 5 | 323, 388, 426, 452, 557 |
| SimultaneousFeasibilityOfPricesPartIII §2.7 | 1 | 557 |
| SimultaneousFeasibilityOfPricesPartIII §3.8 | 10 | 70, 123, 176, 223, 245, 261, 273, 298, 323, 388 |
| SimultaneousFeasibilityOfPricesPartIII §3.9 | 1 | 176 |
| SimultaneousFeasibilityOfPricesPartIII §3.10 | 1 | 245 |
| SimultaneousFeasibilityOfPricesPartIII §4.11 | 1 | 273 |
| SimultaneousFeasibilityOfPricesPartIII §4.12 | 14 | 70, 87, 123, 176, 223, 245, 261, 298, 323, 353, 388, 478, 504, 529 |
| SimultaneousFeasibilityOfPricesPartIII §4.13 | 4 | 176, 323, 426, 504 |
| SimultaneousFeasibilityOfPricesPartIII §5.14 | 12 | 70, 87, 245, 261, 273, 323, 353, 388, 426, 452, 478, 529 |
| SimultaneousFeasibilityOfPricesPartIII §5.15 | 1 | 557 |

`roadmaps resolve` on the README lists only these three roadmaps as found nowhere, and no unknown Lean name.

## Filed text

| Filed section | Where in the roadmap | Status |
| --- | --- | --- |
| Scope, statuses, Owned elsewhere, Notation | Summary; Conventions | reworded; supplier citations follow the family's numbers to the ids of the Conventions table; "AOP I" written ActivationOfProjectedProducts; PressureLawsAndTaggedPackets §2(a) follows that text to the id it has at its open head, §1.6 |
| §1 The peel cut and the secant estimate | 1.1 | reworded |
| §2 Peeling a state; surveys | 1.2 | reworded |
| §3 Slides | 2.3 | (a) cited: SimultaneousFeasibilityOfPrices §5.18(f) (filed Part I §18(f), which also asserts toll, bill ≥ 0); (b), (c) reworded |
| §4 Lights and a data-processing bound | 2.4 | (a), (b) reworded; the classification carried as the Comparison paragraph of 2.4, naming the addition by what PressureLawsAndTaggedPacketsPartV's design calls it (a section added at the end of EntropyAndSourceCoding Layer 1) |
| §5 Bundles of non-hero tickets | 2.5 | reworded |
| §6 Panels | 3.6 | reworded |
| §7 The production press | 3.7 | reworded |
| §8 Tiles and the charge | 3.8 | reworded |
| §9 Rotations and swaps | 3.9 | reworded |
| §10 Minted tickets are linear | 3.10 | reworded |
| §11 Siblings absorb each other | 3.11 | reworded |
| §12 A further copy; production | 3.12 | reworded; (a) kept as a statement with its route from SimultaneousFeasibilityOfPricesPartIII §5.14(a) |
| §13 Armed splits | 4.13 | reworded |
| §14 The deck | 4.14 | reworded |
| §15 The floor | 4.15 | reworded; (a) kept as a statement with its route from SimultaneousFeasibilityOfPricesPartIII §4.13(a) |
| §16 Launch; the head is linear | 4.16 | reworded |
| §17 Hot values, gains and the rebate | 4.17 | reworded |
| §18 Comparison triples | 4.18 | reworded |
| §19 The estimate; execution | 4.19 | reworded |
| §20 The wallet bank of a ready expedition | 5.20 | reworded |
| §21 The manuscript's account | Comparison with the manuscript | moved (a closing section, no target); six items reworded, cited by printed page instead of lines of the LaTeX source |
| Why it matters (end goal) | Summary, first two sentences | reworded |

Statuses are carried as filed: "T1; proved in the collection's Lean development" for §§1–6, 8–12, 19, 20; "definitions and T1" for §§7, 13, 18; "T1" for §§14–17.

## Beyond the filed text

- 2.4(c), the data-processing bound for any homomorphism of abelian groups (triage G5a), with status T1 and its route.
- The Conventions numbering table and the table of suppliers' ids.
- API bullets for panels (3.6) and anchored bids (4.18).
- 26 Checks and the Examples of each layer (computed values, degenerate cases, non-examples of the depth, rate and fuel-depth conventions).
- The paragraph in 5.20 on the clock weights and readiness clause (1).
- The downstream-consumer note on SimultaneousArithmeticRealizationPartIV's clean-start bound.
- The citation of PressureLawsAndTaggedPacketsPartIV §1.1(o) for the laws of the order beyond PressureLawsAndTaggedPackets §1.6, and of Mathlib `AddMonoidHom`, `map_sub`, `Finset.sum_le_sum`.
- The manuscript's Definition 8.3 (p. 168), named in the homonym note (I opened it).

## Doubts about the filed text

- **The suppliers' ids.** The filed text cites Part I, Part III and ActivationOfProjectedProducts Part I by filed numbers; they have no README. The ids used are those their triages recommend; if their designs number otherwise, every citation needs remapping.
- **"Proved in the collection's Lean development."** I opened the library files of this part and of Part III (63 files): none contains `sorry`, `admit` or an `axiom` declaration, and Bank.lean's `Ready.bank` has the type `Nonempty (P.Bank D.extra)` under `R : D.Ready` alone. The files they import from LEX, Inv and Gems were not opened. The statuses stay as filed.
- **§6(d), n ≥ 2.** The statement is also true at n = 1 (the natural-number subtraction n − 2 gives copies(A, 0), and the bound becomes max(0, cold_S(A)) ≥ 0 = the left side); the hypothesis is used by the route and by the press, and is kept as filed.
- No filed statement was found false; no constant needed correction (the floor's route even gives 8 in place of the filed 16, which stays).

## Untrusted text

Nothing in the filed text, the triage, the supplier targets, the library files, the manuscript or the tools' outputs asked for any action; nothing is quoted as suspicious.
