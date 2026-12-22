Verdict: part-ii
Name: SimultaneousFeasibilityOfPricesPartIV
Base: SimultaneousFeasibilityOfPrices
Owner: none

## Scope

This is Part IV of the four-part roadmap whose Part I is SimultaneousFeasibilityOfPrices. The
filed text, which the design reads whole, is `packages/SimultaneousFeasibilityOfPricesPartIV/filed.md`.

| Part | Roadmap | State on the board |
| --- | --- | --- |
| I | SimultaneousFeasibilityOfPrices | target #41540, claimed; triage file `packages/SimultaneousFeasibilityOfPrices/target.md` (verdict design) |
| II | SimultaneousFeasibilityOfPricesPartII | target #41541; triage file (verdict part-ii) |
| III | SimultaneousFeasibilityOfPricesPartIII | target #41542, claimed; no board file yet |
| IV | this roadmap | target #41543 |

The family has two closed headlines:
- the **inventory theorem** (Part II §17(e)): a wallet bank gives the contract;
- the **wallet bank of a ready expedition** (this part, filed §20).

Together they are the formal library's counterpart of Theorem 9.9 "Simultaneous feasibility" of
the manuscript OAI26TSF (p. 238).

**Why `part-ii`.** The target continues the family in the same direction and starts where Parts I
and III stop:
- Part I states the wallet bank as a structure (Part I §12(e)): a predicate "good" on wallets, a
  good start wallet, the twelve laws at good wallets, and the three moves peel, produce and
  execute, with Production and Execution (Part I §12(b)–(c)).
- Part III states expeditions, the sixteen hypotheses of readiness, stages and states, cuts and
  deals, and proves the twelve laws at the wallet of every state (Part III §15).

This part builds the three moves on the states of a ready expedition and assembles the bank. Part
I is the Base by the board's convention for the later parts of a family, as in the triages of
Part II and of ActivationOfProjectedProductsPartII–PartV.

**No merge, no duplicate.** I compared the target with every open target and design on the
board, with main and with the open roadmap pull requests, by object:
- wallet banks, expeditions, readiness, stages, states, cuts, deals;
- the peel cut and the secant estimate; slides and lights;
- the data-processing bound for trace prices;
- panels, the production press, sibling tickets and their absorption;
- the armed split, its deck, floor, launch, rebate and comparison triples;
- the bank of a ready expedition itself.

Findings:
- *Main and the open heads.* `roadmaps grep` finds no wallet bank, expedition, armed split, peel
  cut, trampoline, inventory theorem, "Simultaneous feasibility" or library path `IPC/` on main or
  at any open head. "Secant" matches only unrelated geometry (GeometricTopology,
  AlgebraicTopologyPartII).
- *The board.* Only this family and SimultaneousArithmeticRealization I–V name these objects. A
  search of the open board issues for this roadmap's name finds only SimultaneousArithmeticRealization
  I–V. They cite §20 and do not restate it.
  - SimultaneousArithmeticRealizationPartV (#41551) is the consumer. Its §§17–20 build an
    expedition from a play and prove its readiness. Its §24(b)–(c) apply §20 here with the
    inventory theorem. These are other objects on the far side of §20.
- *Inside the family.* Part II's "peeling inside a ball" (its 1.4) uses the bank's peel move on
  states of a bank. It is not the peel built here.
  - Three filed clauses here restate what Parts I and III already state. G3 turns them into
    citations or corollaries.
  - Three trace-level lemmas are planned nowhere else and are owned here (G4).
- *Tau Ceti and Mathlib.* Neither has traces, wallets or expeditions.
  - EntropyAndSourceCoding 1.1 (main) is Shannon entropy. It is compared, not applied (G5a).

**What this part owns.** Five layers, in the filed order, which the dependencies force. Each
layer is named by its mathematics.

1. **Peeling** (filed §§1–2).
   - The peel cut, its soundness, and the secant estimate after a cut.
   - The peeling inequality at a pair (§1).
   - Peeling a state, and the surveys (prices of read blocks at a model) (§2).
2. **Slides, lights and bundles of tickets** (filed §§3–5).
   - Slides of a box and of a bundle at a sound stage (§3).
   - The data-processing bound for trace prices, and lights (§4).
   - Wire, difference and image bounds for bundles of non-hero tickets (§5).
3. **Production of sibling copies** (filed §§6–12).
   - Panels and patching (§6).
   - The production press and its cut (§7).
   - Tiles and the charge of a press (§8).
   - Rotations and switches (§9).
   - Linearity of minted tickets (§10).
   - Mutual absorption of siblings and soundness of the press cut (§11).
   - A further copy, and Production at a state (§12).
4. **Execution of a split** (filed §§13–19).
   - The armed split and its loading (§13).
   - The deck (§14).
   - The floor: spark plus dues is at most the charge, up to a fee (§15).
   - Launch, and linearity of the head (§16).
   - Hot values, gains and the rebate (§17).
   - Anchored bids and comparison triples (§18).
   - The estimate, and Execution at a state (§19).
5. **The wallet bank of a ready expedition** (filed §20), the headline.

§21 compares the part with the manuscript. It closes the part and states no target (G9).

**Imported by name and section, never restated** (ids mapped in G2):
- *Part I*: shapes and volumes (§1(a), (c)); blocks, bundles, read and proj blocks and their
  prices (§4(a)–(c)); scales (§5(a)); palettes (§6(c)); stamps, ports, wallets, Has, Move, Mint
  (§11(a)–(b)); blueprints, loss, fines, Production, Execution, the twelve laws and the wallet
  bank (§12(a)–(e)); and §18(f) (G3).
- *Part III*: trampolines and the bounce (§3); machines, expeditions, readiness, quotes and the
  extra (§§4–7); tickets, stages, states, supplies and soundness (§§8–10); motions (§11(a)); the
  wallet of a stage, models and wires (§12); the translator calculus, the reverse estimate, the
  triangle and wires of products (§13); cuts, drafts, deals, sides and receipts (§14); the twelve
  laws at a state and the empty stage (§15).
- *ActivationOfProjectedProducts Part I* ("APP I"): environments (§1(a)); stitching (§3(d));
  prices, bills and validity (§7(b)–(c)); the order calculus (§8(a)–(e)); savings and steps, with
  the secant bound and publication (§10(b)–(e)); entropy at a foot (§11(a)–(d)); fresh seats and
  batches (§§12(d), 13(c)).
- *PressureLawsAndTaggedPackets* (pull request #7656): the order on tests, 1.6, with the facts
  that Part I's triage (its G2) places in PressureLawsAndTaggedPacketsPartIV §1(o).

**Boundaries.**
- *Composing the two headlines* ("every ready expedition has a contract") is
  SimultaneousArithmeticRealizationPartV §24(b)–(c). The filing says it in prose. Like Part II
  (its Boundaries), this part does not state it as a target. No edge to Part II exists either
  way.
- *Readiness, the extra and the twelve laws at a state* are Part III's. §20 applies them.
- *The bank of an arena* (ActivationOfProjectedProductsPartIV) does not occur. It is named once,
  as a homonym (G6), with no section citation and no *Needs:* edge.
- *Shannon entropy* occurs only in §4's comparison (G5a).
- *No number field enters any statement* beyond the environment's own, which is arbitrary. There
  is no deep term and no instance argument.

## Corrections and generality (binding on the design)

**G1. Section ids, and a mapping table.** The tree's READMEs use `layer.section` ids. These
open targets cite this part by its filed numbers:

| Citer | Filed sections of this part cited |
| --- | --- |
| SimultaneousFeasibilityOfPrices (Part I, #41540) | §20 (Scope, §13) |
| SimultaneousFeasibilityOfPricesPartII (#41541) | §20 (Scope, Consumers of its triage) |
| SimultaneousFeasibilityOfPricesPartIII (#41542) | §20 (Scope; §6 "the hypotheses of the bank theorem"); §2(a), §12(f), §19(d) (why) |
| SimultaneousArithmeticRealization I–V (#41546, #41548–#41551) | §20 (Scope and Notation; applied in Part V §24(b)–(c)) |

Recommended scheme, as in the triages of Parts I and II: the minor id is the filed number.
- §§1–2 become 1.1–1.2.
- §§3–5 become 2.3–2.5.
- §§6–12 become 3.6–3.12.
- §§13–19 become 4.13–4.19.
- §20 becomes 5.20, the headline.
- §21 is a closing comparison under its own heading, numbered 21 (or 5.21 with no target).

If a check refuses ids that are not contiguous, number contiguously (1.1–1.2, 2.1–2.3,
3.1–3.7, 4.1–4.7, 5.1). Either way:
- Conventions carries a table from every filed § to its README id;
- the filed clause letters are kept, and a new clause takes the next free letter (G5).

The headline is then cited as 5.20, Production at a state as 3.12(f), and Execution at a state
as 4.19(d).

**G2. Citations of the suppliers.** The filing cites every supplier by filed number. The README
cites them by README id:

| Filed citation | Owner and README id |
| --- | --- |
| Part I §§1(a), (c), 4(a)–(c), 5(a), 6(c), 11(a)–(b), 12(a)–(e), 18(f) | Part I by the ids its accepted design adopts. Its triage recommends 1.1, 1.4, 1.5, 1.6, 3.11, 3.12, 5.18 |
| Part III §§3–15 | Part III by the ids its accepted design adopts (no triage file yet; filed layers 1: §§1–3, 2: §§4–7, 3: §§8–10, 4: §§11–13, 5: §§14–15) |
| APP I §§1(a), 3(d), 7(b)–(c), 8(a)–(e), 10(b)–(e), 11(a)–(d), 12(d), 13(c) | APP I's triage recommends 1.1, 2.3, 3.7, 3.8, 4.10, 4.11, 5.12, 5.13 |
| PL §2(a) (the order X ≤ Y) | PL 1.6 (head of #7656); the order facts beyond 1.6 at PressureLawsAndTaggedPacketsPartIV §1(o), as Part I's triage G2 |
| PressureLawsAndTaggedPacketsPartV §2, its addition (statement (ii)) | prose comparison in §4 only (G5a) |

- APP I's triage table (its G1) lists this part as citing only APP §1(a) and §10(d). The filing
  cites the eight sections above. The worker's report to APP I's design should say so, so that
  APP I's Conventions table covers them.
- While a supplier's README does not exist, the design keeps the filed numbers with the table to
  be filled, and says so in its report, as Part II's triage G3 does.

**G3. Three filed clauses are already owned elsewhere: cite them, never restate them.**
- *Filed §3(a)* (werr ≥ 0 on every wallet slot, we(a) ≥ 0) is Part I §18(f) ("werr, toll, bill
  and we are ≥ 0"). It follows from Part I §11(a) (err ≥ 0, auxiliaries carry dust).
  - Part IV cites Part I §18(f) wherever §3(a) is used: in §§5, 7(b), 10(c), 16(d).
  - §3 keeps its letters, with (a) a one-line citation.
  - The library has the fact twice (`Inv/Price` and `IPC/Slide.lean`: `err_nn`, `we_nn`). The
    roadmap states it once.
- *Filed §12(a)* (after a feasible cut at a safe stage, H at the post-foot is at most H at the
  foot) is Part III §14(a)'s main bound for X = foot_T + u@1 and Y = foot_post + u@1. The
  conditions hold: tray(take) ≤ X, and Y ≤ X + tray(give), because foot_post = hold ≤
  foot_T + tray(give).
  - The library's term (`Cut.Feasible.pass`, `IPC/Together.lean`) is exactly that application
    of `through`.
  - If Part III's README states the bare form beside its fuelled form, §12(a) cites it.
    Otherwise §12(a) is stated here as a corollary, with that one-line route.
- *Filed §15(a)* (the translator commutes with zip up to a negligible difference) is Part III
  §13(a): typed signals are closed under pairs, and T commutes with the two projections of a
  product (library `Ready.T_zip` from `T_left`, `T_right`). The same rule applies as for §12(a).
- *Never both.* No statement of Parts I or III is stated a second time. Where a supplier's
  README gives the statement, the clause here is the citation.

**G4. Trace-level lemmas owned here.** Three statements hold for every trace and every good
test, with no stage or expedition. APP I plans none of them, and nothing else on the board does.
- **§4(a)**, the data-processing bound, in its general form G5a.
- **§12(c)**: for G good, x live at G and y public (live at the empty test),
  H_τ(G; x + y) ≤ H_τ(G; x). Library: `public_add` (`IPC/Together.lean`).
- **§18(a)**: anchored bids and their five rules (raise, lower, append, extend, grow). Library:
  `Tab` (`IPC/Tab.lean`).

They are stated here, in full generality, in the sections the filing gives them. The report
records that this part owns them, so that APP I's design does not plan them again.
- If APP I's accepted README states any of them, the clause here cites it instead.
- *§1(b), the secant estimate*, is APP I §10(d)'s secant bound applied once to the step that the
  post-stage of a cut carries, at the cold mode. The README states it as that application. It is
  not a second statement of the secant bound.

**G5. Generality: two final targets beside the filed ones** (principle 3). In each case the
filed form stays a final target, as its instance.

*G5a. The data-processing bound for any homomorphism (new clause §4(c)).*
- Statement. Let τ be a trace, and let A be an exact test with all depths 0. Let x, y be signals
  into an additive commutative group F. Let φ : F → F′ be a group homomorphism. Let G be good
  with G@0 ≤ A + x ≤ G@0, let y be live at A, and let p be a real with
  Bid_τ(A + x@(−1) + (φ∘x)@0; p). Then
  H_τ(G; φ∘x − φ∘y) ≤ H_τ(G; x − y) + p.
- Filed §4(a) is the case F = labels(K × I), φ = `right`. The library's `dpi` states only that
  case.
- Route: the filed route, with φ in place of `right`. It uses only three facts:
  - φ∘(x − y) = φ∘x − φ∘y;
  - a function of a signal is read wherever the signal is (φ∘g@d ≤ g@d);
  - liveness passes to functions.
  I checked each stitch of the filed route with general φ. The design re-checks them.
- §4(a) then has a one-line route, (c) at φ = right. §§5(d)–(e) apply (a) as filed.
- The classification paragraph compares (c) with statement (ii) of PressureLawsAndTaggedPacketsPartV's
  planned addition to EntropyAndSourceCoding Layer 1, which carries the same homomorphism φ:
  - with B trivial, Y := X and X := −Y it reads H(φ(X − Y)) + H(X) ≤ H(X − Y) + H(φ(X)) for
    independent X, Y (checked);
  - p plays the part of H(φ(x)) − H(x).
  This comparison is stated as mathematics. The addition is named in prose only, as Part I's
  triage G8 does. If a gate refuses that name, the mathematics stays and the name goes.

*G5b. The bank without hypothesis (1) of readiness (conditional; new clause 5.20(b)).*
- Hypothesis (1) of Part III §6 fixes every clock weight at 1/[K : ℚ]. It ties the palette to
  the environment's field.
  - It is used in no route of this filing.
  - It is used in no route of Part III's filing. Those routes cite §6 (5), (8)–(11), (13), (15),
    (16), the machine laws, Forward and Active. Part III §14(e) uses weights ≥ 0, which is the
    palette's own law (Part I §6(c)).
  - In the 30 library files read for this triage (the 29 of this part's *Source:* lines and
    `IPC/Expedition.lean`), the field `weights` of `Ready` occurs only in its declaration.
- The design checks the remaining files of the bank's proof: Part III's `IPC/{Stationary, Honor,
  Redeem, Mask, Deal, Through, Draft, Sides, Receipt, Cut}.lean` and the files they import.
- If (1) is unused, 5.20(b) states: for every E, P and D satisfying hypotheses (2)–(16) of Part
  III §6, there is a wallet bank for the extra of D. The filed headline 5.20(a) follows at once.
  This statement needs no new predicate. It lists the fifteen hypotheses, or uses a name Part
  III's design gives them.
- If (1) is used, the design records where, keeps the filed headline alone, and says so in its
  report.

No other filed statement is a special case. Every section is stated for every environment,
palette, expedition, stage, draw and trace the filing quantifies over. §5(a) is already for any
injective homomorphism of shapes.

**G6. Homonyms, said once in Conventions.**
- *Bank.* "Bank" is always the wallet bank of Part I §12(e). Two other objects share the word:
  - the bank of an arena (ActivationOfProjectedProductsPartIV, a `Prop` on arenas);
  - the manuscript's bank (OAI26TSF Definition 8.3, p. 168).
- *Press.* The production press (§7) is not the press of GlobalAndLocalRegistersPartIII ("prices
  in the residue: the press"). Nor is it the network press of
  ArithmeticTensorProductFormulaPartVI–VII.
- *Deck.* The deck of an armed split (§14, foot + f + p) is none of these:
  - the decks of a flow (PressureLawsAndTaggedPacketsPartV §§1–2, Part XI);
  - the decks of NoPatchRuleByDiagonalizationPartVII;
  - Part II's library file `Execute/Deck.lean`.
- *Ticket.* Tickets here are tickets of a stage (Part III §8). They are not the tickets of the
  contract (Part I §7).
- *Panel.* Panels (§6) are not the panel activation of ObstructionToMixingPartII. Nor are they
  the panel certificate of NoPatchRuleByDiagonalization.
- *Execution.* Execution (§19) is Part I §12(c)'s predicate. It is not the execution of a
  schedule in Part II Layer 5.
- *State.* States are states of a stage (Part III §8). Part II calls its own objects "states of
  the bank".
- *Foot, good.* As the filing says: "foot" is the foot of a stage, and "good" said of a wallet is
  the bank's predicate.

**G7. Statuses and constants.**
- Statuses are as filed: definitions in §§7, 13, 18(a)–(b), and T1 everywhere else. G5a is T1.
  G5b is T1 if the check of G5b succeeds.
- Every inequality among the scales that a route uses is written out. The library closes them by
  tactic and displays none. I re-derived these:
  - §7(b): loss + 5we + dust ≤ G·(loss + we + dust), as G ≥ 5 and each term is ≥ 0.
  - §10(c)–(d), §11(c)–(d), §12(d): kernel wr + 3we + 7fee ≤ wr + error + G·fee, and image
    b + 4we + 7fee ≤ rate + error + G·fee. These use 4we ≤ error and G ≥ 7.
  - §15(b): spark + dues ≤ charge + 8dust + 2vol I/G^64 ≤ charge + 16fee(vol I).
  - §16(d): 16fee(vol I) + 6dust ≤ 22fee(vol(K × I)) ≤ purse, as G ≥ 22 and vol K ≥ 0.
  - §17(c)–(d): 16fee + 5dust ≤ 21fee, and 21·l·B ≤ 21l^2 ≤ G (B ≤ l, Σ_v wt(v) ≤ l).
  - §19(a), (c): 10dust + 16fee ≤ 26fee, and we(b) + 26fee(vol I) ≤ G·(we a + we b + we k +
    we i + fee(vol(K × I))), as G ≥ 26.
  - The routes of §§5(c)–(e) and §6(d) also check, with the filed constants.
  The design re-derives each inequality it writes.

**G8. Presentation and locators.**
- The README presents the theory in its own organisation, with the layers named by their
  mathematics as above. It does not describe itself as a restatement of the manuscript or of the
  library.
- *Manuscript.* OAI26TSF is cited by printed number and page, never by lines of `build/main.tex`.
  Printed pages equal page positions (checked on the running heads):

  | Filed | OAI26TSF |
  | --- | --- |
  | l.20065 | Theorem 9.9 "Simultaneous feasibility", p. 238 |
  | l.20279–20350 | "Realizing expressions on the chosen inputs", Definition 9.16, "Linearity and repeated translation", p. 240 |
  | l.20351–20421 | "A score bound for several demands on one input", p. 241 |
  | l.20422 | Section 9.3, from p. 242 |
  | l.20730 | Definition 9.20 with (9.1), p. 246 |
  | l.20998 | Definition 9.24, p. 249 |
  | l.21152, l.21183 | "Rates within a tier and sums across tiers" with (9.3), and "Isolating the contributions of one or two copies", p. 251 |
  | l.21284 | "Comparing two copies at the same tier", p. 252 |
  | l.21425, l.21456 | "Passing to images and kernels simultaneously" and "The local correction at a split", p. 254 |
  | l.21500 | "The discrepancy after a split", p. 255 |

- *Library.* OAI26lib is cited by path and declaration at commit 25d68c0. Line numbers go in
  reports only. Every filed line range was checked against the library at that commit, and all
  agree (report). Library identifiers are written in plain type, never as Lean names of this
  roadmap.

**G9. Comparisons state no target.** §21 is one line per difference, as filed, with the locators
of G8. Item 5 says the manuscript has no wallet bank: Theorem 9.9 takes its hypotheses directly.

**G10. `Suggested.lean`.** The headline needs objects of three other roadmaps:
- palettes, wallets and the bank structure from Part I;
- expeditions, readiness and the extra from Part III;
- environments and traces from APP I.

Following the families on main that import a sibling's `Suggested.lean`, this file imports Part
I's and Part III's `Suggested.lean` files and restates none of their definitions.
- If they define those objects, it states:
  - §20 (and G5b), as `Nonempty` of the bank: the bank is a structure carrying data, and the
    library states it so (`Expedition.Ready.bank`);
  - §2(a), §12(f) and §19(d), the three moves at a state.
- PressureLawsAndTaggedPackets' `Suggested.lean` records tests, flows and the flow laws as "not
  statable at the pins". Parts I and III and APP I inherit this (their triages, R4 and R3). If
  their files cannot define these carriers, this file:
  - records the headline and the moves as not statable, naming the missing carriers, as PL does;
  - states what needs no carrier: the scale budgets of G7 as real inequalities over Part I's
    scale (Part I's FT4 is statable there).
- It has no sorry'd data and no `set_option`, and it copies no definition of Parts I or III.

## Final targets

Notation and status words are as filed. Paths are under `lean/OAI/NumberTheory/EllipticRank/IPC`
(OAI26lib, commit 25d68c0). Each item restates every clause of the filed section in the
design's own words, with the corrections above. The summaries below fix hypotheses and objects.
They are not full clause lists. Throughout, E is an environment, P a palette and D an
expedition of E over P.

### Headlines

- **5.20 The wallet bank of a ready expedition** (filed §20; T1).
  - (a) For every E, P and D: if D is ready (Part III §6), there is a wallet bank for the extra
    of D (Part I §12(e)).
  - Its good wallets are the wallets of states (Part III §15(b)).
  - Start: the empty stage, of ink 0 and spent 0.
  - Laws: Part III §15(a).
  - Peel: 1.2(a). Produce: 3.12(f). Execute: 4.19(d).
  - (b) (G5b, conditional) the same under hypotheses (2)–(16) of Part III §6.
  - A closed term with no instance argument. Library: `Bank.lean` (`Expedition.Ready.bank`).
  - Counterpart: Theorem 9.9 (p. 238), which has no wallet bank (§21 item 5).
- **1.2(a) Peeling a state.** If D is ready, S is a state, and A, B are cold blocks with A ⊔ B
  available in w_S, there is a state V with a receipt from w_S to w_V on A's slots and
  cold_S(A) + cold_V(B) ≤ cold_S(A ⊔ B). T1. Library: `Peel.lean` (`Stage.State.peel`).
  Counterpart: the lower bound of (9.1), Definition 9.20 (p. 246).
- **3.12(f) Production at a state.** If D is ready, S is a state, a is a bundle on K × I without
  hero ports, vol(K × I) ≤ M, n ≥ 2, and n + 2 copies of the blueprint are available in w_S,
  there are a state V and a stamp s with Production(w_S, a, ε, n, w_V, s). This holds for
  ε = kernel and for ε = image. T1. Library: `Produce.lean` (`Stage.State.produce`).
  Counterpart: Definition 9.24 (p. 249).
- **4.19(d) Execution at a state.** If D is ready, S is a state, vol(K × I) ≤ H/4 and
  (a ⊔ (k ⊔ i)) ⊔ b is available in w_S, there are states V, W and a stamp s with
  Execution(w_S, a, b, k, i, w_V, w_W, s). T1. Library: `Execute.lean` (`Stage.State.execute`).
  Counterpart: "The discrepancy after a split" (p. 255).
- **2.4(c) The data-processing bound for a homomorphism** (G5a, new; T1).

### Layer 1: peeling

- **1.1 The peel cut and the secant estimate.** Clauses as filed:
  - (a) the peel cut, and its soundness when box(x) ⊆ box_T;
  - (b) the secant estimate, APP I §10(d) applied at a cut (G4);
  - (c) its form at a pair;
  - (d) peeling at a pair.
  T1. Library: `Peel.lean` (`peel`, `peel_sound`, `secant`, `Pair.secant`, `Pair.peel`).
- **1.2 Peeling a state; surveys.** (a) the headline above; (b) films and blocks of read blocks
  at a model, priced in w_V. T1. Library: `Peel.lean`, `Survey.lean` (`Draw.film_read`,
  `survey`, `Model.survey`).

### Layer 2: slides, lights and bundles of tickets

- **2.3 Slides.** (a) is a citation of Part I §18(f) (G3). (b) the bid of a box at a sound
  stage for |d| ≤ 1. (c) beams below the foot, goodness at a safe stage, and the bid
  d·wr + we. T1. Library: `Slide.lean` (`Sound.slide_many`, `at_zero`, `at_side`, `reset`,
  `slide_good`, `slide`, `slide_price`).
- **2.4 Lights and the data-processing bound.** Clauses:
  - (a) as filed;
  - (b) lights: goodness, the upper bound for s ≤ d, |s| ≤ 1, and the two bounds at (−1, 0);
  - (c) the general form (G5a).
  T1. Library: `DPI.lean` (`dpi`, `light_good`, `light`, `light_lower`, `light_price`).
  Comparison: G5a.
- **2.5 Bundles of non-hero tickets.** At a sound stage of a ready D, for a bundle without hero
  ports, clauses (a)–(e) as filed:
  - (a) wires grow under injective homomorphisms;
  - (b) the wire between disjoint draws is ≤ wr + we;
  - (c) the difference bound, with three disjoint draws and vol ≤ M;
  - (d) the image-difference bound;
  - (e) the image wire bound.
  T1. Library: `Plank.lean` (`Safe.wire_equiv`, `Sound.bundle`, `Sound.bundle_diag`),
  `Shadow.lean` (`Sound.shadow`, `Sound.image`).

### Layer 3: production of sibling copies

- **3.6 Panels.** Boxes, slices, batches and panels; (a) patching; (b)–(e) panel prices at a
  model, with the loss bound (d). T1. Library: `Slice.lean` (`boxes`, `slice`), `Patch.lean`
  (`Stage.pair_patch`, `batch`, `panel`, `panel_model`, `panel_insert`, `panel_erase`,
  `bid_erase`).
- **3.7 The production press.** The press, its stamp (rate b or wr − b, error fines), its port,
  tiles, tickets and cut, and the predicate "fits". (a) the give and the tape; (b) the fines
  bound. Definitions and T1. Library: `Press.lean` (`Press`, `stamp`, `port`, `cut`,
  `freeze_tray`, `fines`, `Fit`).
- **3.8 Tiles and the charge.** (a) films and tiles; (b) feasibility, safety, readiness for the
  step, charge = full, the rest panels, and refitting at a side. T1. Library: `Tile.lean`
  (`film_eq`, `tile_le`, `feasible`, `safe`, `ready`, `charge`, `rest_good`, `rest_price`,
  `refit`).
- **3.9 Rotations and switches.** (a) rotations of the draws; (b) a switch of any two minted
  tickets at the post-stage. T1. Library: `Carousel.lean` (`rotate`, `stable`, `Fit.swap`).
- **3.10 Minted tickets are linear.** Clauses (a)–(d) as filed. T1. Library: `Temper.lean`
  (`kernel_score`, `proj`, `image_score`, `pulse`, `linear`).
- **3.11 Siblings absorb each other.** Clauses (a)–(e) as filed; (e) is the soundness of the
  press cut. T1. Library: `Wedge.lean` (`burn_peel`, `foot_le_rest`, `coverage`, `read_gap`,
  `recover`, `kernel_abs`), `Flash.lean` (`cable`, `image_abs`, `sound`).
- **3.12 A further copy; Production.** Clauses:
  - (a) is a corollary or citation of Part III §14(a) (G3);
  - (b) publication of the kernel's frozen right parts;
  - (c) the public-read lemma (G4);
  - (d) the three bounds against a further copy;
  - (e) Production from a fitting press;
  - (f) the headline above.
  T1. Library: `Together.lean` (`Cut.Feasible.pass`, `Fit.pub`, `public_add`, `Together`),
  `Produce.lean` (`Press.Fit.produce`, `Stage.State.produce`).

### Layer 4: execution of a split

- **4.13 Armed splits.** Serials, the purse, the armed split, its stamp, port, head, cut, dues,
  deck and spark, and "loaded". (a) existence of a loaded armed split; (b) typing, liveness,
  feasibility, stability and reloading. Definitions and T1. Library: `Arm.lean` (`serial`,
  `purse`, `Arm`, `cut`, `dues`, `deck`, `spark`, `Loaded`, `load`, `feasible`, `stable`,
  `reload`).
- **4.14 The deck.** Clauses (a)–(d) as filed. T1. Library: `Deck.lean` (`small`, `prep`,
  `boot`, `good`, `H`, `spark`, `fire`, `foot`, `tape`).
- **4.15 The floor.** (a) is a corollary or citation of Part III §13(a) (G3). (b)
  spark + dues ≤ charge + 16fee(vol I). T1. Library: `Floor.lean` (`Ready.T_zip`, `floor`).
  Counterpart: "The local correction at a split" (p. 254).
- **4.16 Launch; the head is linear.** Clauses (a)–(d) as filed; (d) includes soundness of the
  armed cut. T1. Library: `Launch.lean` (`send`, `launch`, `lift`, `linear`, `sound`).
- **4.17 Hot values, gains and the rebate.** Clauses (a)–(d) as filed; (d) bounds
  rebate_B(a) ≤ the cut's rebate + purse. T1. Library: `Collect.lean` (`Stage.Model.project`,
  `hot`, `gain`, `rebate`).
- **4.18 Anchored bids and comparison triples.** Clauses:
  - (a) anchored bids, a general lemma (G4);
  - (b) comparison triples, running triples, μ₁, μ₂, μ₃ and ω;
  - (c) the three bids.
  Definitions and T1. Library: `Tab.lean` (`Tab`), `Trio.lean` (`Trio`, `Runs`), `Match.lean`
  (`match_bid`), `Recoup.lean` (`recoup`), `Hybrid.lean` (`hybrid`). Counterpart: steps 1–3 of
  "The discrepancy after a split" (p. 255).
- **4.19 The estimate; Execution.** Γ(k, i). Clauses:
  - (a) the price of the post-test, ≤ μ₁ + μ₂ + μ₃ − wr(b) + we(b) + 26fee(vol I);
  - (b) the same bound in wallet terms at a pair;
  - (c) the spent bound and Execution from a loaded split;
  - (d) the headline above.
  T1. Library: `Estimate.lean` (`Arm.compare`, `compare`, `quote`, `estimate`), `Execute.lean`
  (`deal`, `estimate`, `spent`, `execution`, `Stage.State.execute`).

§21, the comparison with the manuscript, states no target (G9).

## Suppliers

None of them is in `merge-order/ORDER.txt` except PressureLawsAndTaggedPackets (line 61).

- **SimultaneousFeasibilityOfPrices (Part I)**, target #41540, claimed, with a triage file
  (verdict design). Sections listed under Scope (G2). It must precede this part.
- **SimultaneousFeasibilityOfPricesPartIII**, target #41542, claimed, with no board file yet.
  - It is the main supplier: readiness, stages, the wallet of a stage, the translator calculus,
    cuts and deals, and the twelve laws at a state (§§3–15).
  - It must precede this part.
- **ActivationOfProjectedProducts (Part I)**, design #42699, available, with a triage file. It
  supplies the letter supply (G2) and must precede this part. It also precedes Parts I and III.
- **PressureLawsAndTaggedPackets** (pull request #7656; merge order line 61): 1.6.
  **PressureLawsAndTaggedPacketsPartIV** (design #42520): §1(o), only if Part I's design leaves
  the order facts there.
- **Mathlib** at the pin: additive commutative groups and `AddMonoidHom` (G5a); `Finset` sums,
  for the weights of §17(d).
- **Compared, not applied:**
  - EntropyAndSourceCoding 1.1 (main);
  - the planned addition of PressureLawsAndTaggedPacketsPartV §2 (G5a, prose only).
- **Not suppliers:**
  - SimultaneousFeasibilityOfPricesPartII. There is no edge either way; Part II's triage agrees.
  - ActivationOfProjectedProductsPartIV (homonym only).

**Merge order needed:**
- ActivationOfProjectedProducts, then SimultaneousFeasibilityOfPrices and
  SimultaneousFeasibilityOfPricesPartIII, then this part;
- this part before SimultaneousArithmeticRealizationPartV.

Part II may stand either side of this part.

## Consumers

- **SimultaneousArithmeticRealizationPartV** (#41551), §24(b)–(c). The realization theorem
  applies 5.20 to the expedition of a play (its §§17–20 prove readiness), and then the
  inventory theorem (Part II §17(e)). This is the one application, as in the library.
- **Named only:**
  - SimultaneousArithmeticRealization I–IV (#41546, #41548–#41550), in their Scope and Notation;
  - Parts I–III of this family (Scope; Part I §13, Part III's "why").
- **Through SimultaneousArithmeticRealizationPartV**, the end goals the filing names:
  - TateShafarevichFiniteness (#7619);
  - RankAndOrderOfVanishing (#7620);
  - ZerosOfEllipticLFunctions (#7622).
  Their board packages are in the merge order:
  - TorsorPointsAndPairingIncrementsForTateShafarevichClasses;
  - RankAndOrderOfVanishingForRationalEllipticCurves;
  - TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions.
- **Possible citers of G4 and G5a:** any roadmap on limiting prices of tests that needs a
  data-processing or public-read bound for trace prices. Examples are the
  ActivationOfProjectedProducts family and SimultaneousArithmeticRealizationPartIII, which
  realizes live signals by stations.

## Sources

| Key | Work | Locators | Where read; licence |
| --- | --- | --- | --- |
| OAI26TSF | OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, OpenAI Math Release preprint, December 19, 2026 edition | Theorem 9.9 (p. 238); pp. 240–241 (hypotheses); Section 9.3 from p. 242; Definition 9.20 with (9.1) (p. 246); Definition 9.24 (p. 249); (9.3) and the passages of pp. 251, 252, 254, 255 (G8) | `paper.pdf` in the authors' repository openai/math at commit 25d68c0; Apache-2.0; author-page, certified |
| OAI26lib | The formal library in the same repository, `lean/OAI/NumberTheory/EllipticRank/IPC` | path and declaration per section (Final targets) | same repository and commit; Apache-2.0; author-page, certified |

- Both are recorded in `packages/SimultaneousFeasibilityOfPricesPartIV/sources.toml`, with the
  keys that Parts I and II use for the same works.
- OAI26lib is keyed by the headline file `Bank.lean`. The other 28 files of the *Source:* lines,
  and `IPC/Expedition.lean`, were read at the same commit through the sources service.
- Both are machine-written and not refereed. Every route here is complete from Parts I and III,
  APP I, PL 1.6 and Mathlib, so no other book or paper is needed. No text is missing, and no
  `needs-references.toml` was written.

## Risks

- **R1. Sequencing.** The four suppliers that carry the objects are not ordered: Part I (#41540,
  claimed), Part III (#41542, claimed, no triage file), APP I (#42699, available) and PL-IV
  (#42520). The section gate refuses citations of such roadmaps. This design starts once Parts I
  and III and APP I are accepted and ordered. It then maps every filed citation to their README
  ids (G2). Re-planning their objects here is not an option.
- **R2. Part III's ids are unknown.** The filing cites Part III some eighty times, most often its
  §§4, 8 and 12–14. If Part III's
  design renumbers, splits or generalises stages, cuts or readiness, this design must follow, and
  G3's two corollaries must be re-checked against what Part III's README states.
- **R3. G5b may fail.** If a route of Part III's laws (cash, honors) or of a deal turns out to use
  hypothesis (1), the general bank is not available. The design then states the filed headline
  alone and records why. Nothing else depends on G5b.
- **R4. Ownership of the trace lemmas (G4).** If APP I's design adds a data-processing or
  public-read lemma after this design, the same statement would be planned twice. The report of
  this design records that this part owns §4(c), §12(c) and §18(a). The worker relays that to
  APP I's design.
- **R5. The acceptance test.** The carriers of tests and traces may not be statable at the pins
  (PL's `Suggested.lean`). In that case the headline is recorded as not statable, and the file
  states only the scale budgets (G10). Copying the carriers from Parts I and III would plan them
  twice.
- **R6. Size and constants.** There are twenty sections with some eighty clauses, many with
  explicit fees (16, 21 and 26 fee(vol I), the purse, the fines). I re-derived the budgets of G7.
  The design re-derives every inequality it writes.
- **R7. Unrefereed source.** Everything rests on a machine-written, unrefereed manuscript and
  library, consulted as text; nothing was built. The manuscript's own route differs from the
  library's (tiers, pools, averages; §21). The statements follow the library. The manuscript is
  a comparison only, cited by number and page. A later revision of the repository could move
  pages or declarations, so the commit is pinned in `sources.toml`.
