Verdict: part-ii
Name: SimultaneousFeasibilityOfPricesPartII
Base: SimultaneousFeasibilityOfPrices
Owner: none

## Scope

This is Part II of the four-part roadmap whose Part I is SimultaneousFeasibilityOfPrices. The
filed text, which the design reads whole, is `packages/SimultaneousFeasibilityOfPricesPartII/filed.md`.

| Part | Roadmap | State on the board |
| --- | --- | --- |
| I | SimultaneousFeasibilityOfPrices | target #41540, claimed; no triage file yet |
| II | this roadmap | target #41541 |
| III | SimultaneousFeasibilityOfPricesPartIII | target #41542, available |
| IV | SimultaneousFeasibilityOfPricesPartIV | target #41543, available |

The family restates the source collection's formal library (OAI26lib, `EllipticRank/Inv`) for
two closed theorems:
- the **inventory theorem**: a wallet bank gives the contract of prices and heights (this part,
  §17(e));
- the **wallet bank of a ready expedition** (Part IV §20).

Together they are the library's counterpart of Theorem 9.9 "Simultaneous feasibility" of
OAI26TSF (p. 238).

**Why `part-ii`.** The target continues Part I in the same direction and starts where Part I
stops. Part I owns, and only states, the vocabulary:
- shapes, tokens, tables, palettes, extras and the contract (Part I §§1–7);
- bookkeeping of slot lists (§§8–10);
- wallets, the twelve wallet laws and wallet banks (§§11–12);
- books, probes, the separation step and the threat of an unsolved book (§§14–17);
- price lemmas at a sound wallet (§§18–20).

Part I recalls the inventory theorem in its §13 without a status and sends its route here.
This part proves it, along the library's route:
1. a wallet bank has a *seal* for every book (§§1–7);
2. states near a seal carry *quoted* tables (§§8–10);
3. every play has a *doubling schedule* (§§11–12);
4. *executing* the schedule from the seal against a threatening play contradicts the seal's
   near-minimal potential (§§13–17).

Part I is the Base by the board's convention for the later parts of a family, as in the
ActivationOfProjectedProductsPartII triage.

**No merge, no duplicate.** I compared the target with every open target and design on the
board, and with main and the open roadmap pull requests, by object:
- wallet banks and states of a bank, with their potential;
- gaps and preservation between wallets, forward balls and towers of readiness;
- seals and calm probes;
- pre-quotes, smoothing windows and the heated table;
- cargo routes, the deficit and doubling schedules;
- instructions, acts, equity and checkpoints;
- the inventory theorem itself.

Findings:
- *Only the family and its consumer name these objects.* No open target or design except
  Parts I, III and IV of this family and SimultaneousArithmeticRealization I–V names a wallet
  bank or the inventory theorem. None but Parts I and IV cites the library folder `Inv`.
  - Part I restates other `Inv` files: `Quote/{Mix, Convex, Expect}`, disjoint from this part's
    seven `Quote` files.
  - Part IV restates files of `IPC`. Of `Inv` it names only `{Scale, Palette, Bundle, Wallet,
    Bank}`, which are Part I's. Part III cites no `Inv` file.
- *SimultaneousArithmeticRealizationPartV* (#41551, §24(c)) applies the inventory theorem. It
  locates `Gate/Curtain` and `Gate/Audience`, the theorem's one application, which this part
  only locates. It is the consumer.
  - Its "seal" (`Gate/Tag/Seal.lean`, the note of a seat) is a homonym (G6).
- *SimultaneousNearMinimizers* (#41572) cites only Part I §16 (separation). It is not an
  overlap.
- *Main and the open heads.* `roadmaps grep` finds no wallet, inventory theorem, doubling
  schedule, catalyst lemma, vector addition system or Petri net on main or at any open head.
  - DiscreteTimeFinance 1.4 (main, the first fundamental theorem on a finite space) is compared
    after §17, not applied. The filing says so, and I agree: there is no probability space or
    martingale measure here, and the absence of a profitable play is derived, not assumed.
- *Tau Ceti and Mathlib.* Neither has anything on wallets.
  - Tau Ceti's Ekeland principle, `LowerSemicontinuous.exists_add_mul_dist_le_and_lt_add_mul_dist`
    (`TauCeti/Topology/MetricSpace/Ekeland.lean`), is the metric form of a near-minimiser
    principle. It needs a complete metric space and lower semicontinuity. §3 here is a discrete,
    approximate, asymmetric principle on forward balls (G4). It is compared, not applied.
  - Mathlib supplies `Finset.expect` (𝔼), multisets with truncated subtraction, `sInf` and the
    telescoping `Finset.sum_range_sub`.

**What this part owns.** Five layers, in the filed order, which the dependencies force. Each
layer is named by its mathematics.

1. **States of a wallet bank and their geometry** (filed §§1–4).
   - Plenty ports, rich and special lots, preservation and gaps (§1).
   - Claims, states, the potential, forward balls `x ≤_d y`, walks, filing and batches (§2).
   - Settling a bounded score (§3).
   - Peeling inside a ball (§4).
2. **Readiness, towers and the seal** (filed §§5–7).
   - Witnesses, readiness, calm probes and towers (§5).
   - Minting one layer of stamps (§6).
   - The tower of a cabinet and the seal; every wallet bank has a seal for every book; facts
     at near states (§7).
3. **Quoted tables near a seal** (filed §§8–10).
   - Alignment and pre-quotes (§8, T2).
   - Smoothing windows (§9).
   - The heated table, quoted for the book (§10).
4. **Cargo routes and doubling schedules** (filed §§11–12).
   - Cargo, routes, the deficit and the burden (§11).
   - Doubling and the schedule of a play (§12).
5. **Execution and the inventory theorem** (filed §§13–17).
   - Instructions and their net risk (§13).
   - Sales, targets and rebates (§14).
   - Holdings, equity and one act (§15).
   - Checkpoints and the run (§16).
   - Redemption, the contradiction and the inventory theorem (§17).

Two pieces end the part and state no target:
- the comparison with DiscreteTimeFinance 1.4 (after §17);
- the comparison with the manuscript (§18, nine items).

**Imported by name and section, never restated.** From Part I, by the ids its design adopts
(G3), at filed numbers:
- §4(a)–(c), §5, §6(b)–(c), §7 (in particular (c), (e)–(h));
- §8(a), (d), §9(f);
- §§11–12 (all clauses);
- §14(a), (b), (d), §15(a)–(b), §17(b)–(d);
- §18(a)–(f), §19(d), §20(a)–(d).

From Mathlib: `Finset.expect`, `Multiset` with `tsub`, `sInf` on ℝ, `Finset.sum_range_sub`.

**Boundaries.**
- *The bank of a ready expedition is not here.* Expeditions, stages and the twelve laws at a
  stage are Part III. Peel, produce and execute for an expedition, and Part IV §20, are Part IV.
  No statement of this part involves a number field, an environment, WAPI or a deep term.
- *Composing the two headlines* ("every ready expedition has a contract") is
  SimultaneousArithmeticRealizationPartV §24(b)–(c). It is not restated here or in Part IV.
- *The separation step and the threat* (Part I §§16–17) are Part I's. §17(e) here applies
  Part I §17(d) and §14(d).
- *The bank of an arena* (ActivationOfProjectedProducts Part IV) does not occur. It is named
  once in Conventions as a homonym, with no section citation and no Needs edge (G7).

## Corrections and generality (binding on the design)

**G1. Section ids, and a mapping table.** Other targets cite this part by its filed numbers:

| Citer | Filed sections cited |
| --- | --- |
| SimultaneousFeasibilityOfPrices (Part I, #41540) | §17(e) (Scope, §13); §7(e) and §17(d) (§13); §§2–17 (§5, the working scales T, F, R); the comparison after §17 (§13) |
| SimultaneousFeasibilityOfPricesPartIII (#41542) | §17(e) (Scope) |
| SimultaneousFeasibilityOfPricesPartIV (#41543) | §17(e) (Scope, Known sources) |
| SimultaneousArithmeticRealizationPartV (#41551) | §17(e) (§24(c)) |
| SimultaneousArithmeticRealization I–V (#41546, #41548–#41551) | the inventory theorem as "SimultaneousFeasibilityOfPrices §13" (see G2) |

Recommended scheme, as in the triages of PressureLawsAndTaggedPacketsPartII and
ActivationOfProjectedProductsPartII: the minor id is the filed number.
- §§1–4 become 1.1–1.4.
- §§5–7 become 2.5–2.7.
- §§8–10 become 3.8–3.10.
- §§11–12 become 4.11–4.12.
- §§13–17 become 5.13–5.17, and the comparison §18 becomes 5.18 with no target.

If a check refuses ids that are not contiguous, use 1.1–1.4, 2.1–2.3, 3.1–3.3, 4.1–4.2 and
5.1–5.6. Either way, Conventions carries a table from every filed § to its README id, and the
filed clause letters are kept. The headline is then cited as 5.17(e) and the seal as 2.7(e).

**G2. One owner for the inventory theorem.** The statement "for every palette, extra and
wallet bank, the contract holds" is filed twice: Part I §13 recalls it without a status, and
§17(e) here states it with its route.
- *The theorem is owned here*, at 5.17(e). It cannot be proved before §§1–17.
- *Part I §13 must not be a second sorry'd theorem.* Part I's design may:
  - name the statement as a proposition (a definition, like the activation inequality as a
    predicate in ActivationOfProjectedProductsPartII §15(c)), which this part then proves; or
  - keep §13 as prose pointing forward.
- *Citations.* SimultaneousArithmeticRealization I–V cite the theorem as
  "SimultaneousFeasibilityOfPrices §13". Those that **use** it (Part V §24(c)) must cite this
  part's 5.17(e), and come after this part in the merge order. Those that only name it in a
  Scope may cite either. The worker's report to those targets says so.

**G3. Citations of Part I.** Part I is a claimed target with no triage file. Every citation of
Part I here is by filed number. The design:
- cites Part I by the ids Part I's accepted design adopts;
- keeps a table in Conventions from the filed numbers to those ids;
- if Part I's design is not accepted when this design runs, keeps the filed numbers with the
  table to be filled, and says so in the report.

The objects are Part I's and are not restated, even where a route reads their clauses:
- the twelve wallet laws (cash, honors, noop, core, rate, cap, diag, wire laws, …);
- Production and Execution;
- Quoted, Solved, plays and threats.

**G4. Three elementary statements in their natural generality.** In each case the filed form
stays a final target, as its instance. I checked each general form and each instantiation; the
design re-checks the constants.

*G4a. Settling on a graded relation (general form of §3).*
- Setting: S is a set, and `≼_r` (r ≥ 0 real) are relations on S with:
  - `x ≼_0 x`;
  - `x ≼_r y` and `y ≼_s z` give `x ≼_(r+s) z`;
  - `x ≼_r y` and r ≤ s give `x ≼_s y`.
- Data: x ∈ S, reals D, C ≥ 0, ε > 0, δ ≥ 0, N ∈ ℕ with N·δ ≤ D and N·ε > 2C, and f : S → ℝ
  with |f(y)| ≤ C whenever `x ≼_D y`.
- Conclusion: some y with `x ≼_D y` has f(y) ≤ f(z) + ε for every z with `y ≼_δ z`.
- Route: otherwise build y_0 = x, …, y_N with `x ≼_(nδ) y_n` and f(y_n) ≤ f(x) − n·ε; then
  f(x) − f(y_N) ≥ N·ε > 2C, against the bound at x and at y_N.
- Filed §3 is the instance where:
  - `≼_r` is the forward ball of §2, which has the three properties by §1(b) (the library's
    `below_refl`, `Below.trans`, `Below.mono`);
  - D = d/4, δ = d/F^3, N = F^2, ε = 1/F and C = T^20;
  - N·δ = d/F ≤ d/4 and N·ε = F > 2T^20.
- §2(e) is the same principle at radius 0 with an infimum; the README may say so.
- Compared, not applied: Tau Ceti's Ekeland principle (above).

*G4b. Smoothing windows with parameters (general form of §9).*
- Setting:
  - ι is finite; K ≥ 0 is real; N, k ≥ 1 and R are natural numbers; ρ is a multiset on ι;
  - c is a real function on multisets of ι with c(0) = 0 and |c(s + {i}) − c(s)| ≤ K whenever
    #s ≤ R;
  - spins are (m, β) with m < k and β : ι → {0, …, N − 1};
  - back and marg are as filed, and B = #ι·(N − 1) + (k − 1)·#ρ bounds #back.
- (a) |marg(s) − Σ_(i∈s) marg({i})| ≤ K·(#s)²/N whenever B + #s + 1 ≤ R.
- (b) If moreover B + #ρ + 1 ≤ R and k·#ρ + #ι·N ≤ R, then
  |k·Σ_(i∈ρ) marg({i}) − c(k·ρ)| ≤ k·K·(#ρ)²/N + 2·#ι·N·K.
- Routes: the filed shift (bound 2K/N), step (bound 2K·#s/N) and telescoping in m, with these
  constants.
- Filed §9 is the instance:
  - parameters K = M^24, N = T^7, R = T^60, #ι ≤ M^3, #ρ ≤ 2T and T^12 ≤ k ≤ T^30, so that
    B ≤ T^34;
  - (a) for #s ≤ 2T: K·(#s)²/N ≤ 4M^24/T^5 ≤ 2/T^3;
  - (b): 4k·M^24/T^5 + 2M^27·T^7 ≤ k/T^2, as k ≥ T^12.
- The general form involves no palette.

*G4c. The catalyst lemma for additive reachability (general form of §11(a)).*
- Setting: on an additive commutative monoid A, relations `c ⇒_κ d` labelled by κ in an
  additive commutative monoid, with:
  - (i) `c ⇒_κ d` gives `c + e ⇒_κ d + e`;
  - (ii) `c ⇒_κ d` and `d ⇒_λ e` give `c ⇒_(κ+λ) e`.
- Conclusion: if `c + a ⇒_κ c + b`, then `c + n·a ⇒_(n·κ) c + n·b` for every n ≥ 1.
- Route: induction on n, applying the hypothesis for c + b.
- Filed §11(a) is the instance:
  - A = cargos (multisets of tokens), labels (s, f, i) ∈ ℕ³;
  - routes are closed under (i) and (ii) by induction on their generation.
- Monotonicity of delivery uses the order of multisets.

The design states each general form as the section's first clause, or as a lemma in the same
section, with the filed form as the next clause. No other section has a special case to lift:
- the inventory theorem is already stated for every palette, extra and wallet bank;
- the remaining sections are stated for every state, seal, book and play.

**G5. Locators.**
- *OAI26TSF* is cited by printed number and page, never by lines of `build/main.tex`, which
  §18 of the filing uses. Pages are printed numbers, checked against the running heads:
  - Theorem 8.40 "Successive tests": p. 196;
  - 9.2: from p. 237; Theorem 9.9: p. 238;
  - the hypothesis "A score bound for several demands on one input": p. 241;
  - 9.3: pp. 242–260;
  - Definition 9.17: p. 242; Definition 9.18: p. 243; Definition 9.23: p. 248;
    Definition 9.25: p. 249; Definition 9.26: p. 257;
  - the conclusion of the proof of Theorem 9.9: pp. 259–260.
- *OAI26lib* is cited by path and declaration, at commit 25d68c0. Line numbers go in reports
  only. I checked these filed line locators against the library at that commit, and they
  agree:
  - `Theorem.lean`: `Palette.inventory`;
  - `Lock.lean`: `Bank.seal`;
  - `Lock/Score.lean`: `State.settle`, `Ready.bound`, `Ready.decreases`, `Tower`;
  - `Lock/Seal.lean`: `Seal`, `Seal.Near`, `peel`, `atoms`;
  - `Lock/State.lean`: `Bill.claim`, `State`, `pot`, `Below`;
  - `Quote/Smooth.lean`: `Window`, `shift`, `step`, `linearize`, `additive`, `telescope`,
    `batch`;
  - `Route/Schedule.lean`: `Schedule`, `schedule`, `budget`;
  - `Execute/Close.lean`: `Seal.seed`, `Seal.deny`.
- Library identifiers are written in plain type, never as Lean names of this roadmap.

**G6. Homonyms, said once in Conventions.**
- *State.* A state here is a good wallet with an owned dormant bill (§2). The "states" of
  Part III (states of a stage, whose wallets are the good wallets of Part IV §20) are other
  objects. Call these "states of the bank" where both could be meant.
- *Tower.* The tower (C, μ, x, d) of §5 is not Part I §5's "tower of scales".
- *Seal.* The seal of §7 is not the seal of SimultaneousArithmeticRealizationPartV
  (`Gate/Tag/Seal.lean`).
- *Route.* A route a → c of cargo (§11) is an object, while "Route." heads every proof route.
  Write "cargo route" for the object.
- *Ray.* The ray of a window (§§9–10) is not the rays of ExtractionOfGaussianFlags.
- *Bank.* "Bank" is always the wallet bank. The bank of an arena (ActivationOfProjectedProducts
  Part IV) is named once, as a homonym (G7).
- *Quote.* Pre-quotes and quoted tables (§8, Part I §14(b)) are Part I's notions. The "quotes"
  of an expedition's extra are Part III §7's.

**G7. No edge to ActivationOfProjectedProducts.** The filing cites ActivationOfProjectedProducts
Part I §1(a) (Scope) and Part IV §1(d) (Notation) only to say what does not occur. No statement
or route here needs them.
- The README names them in prose, without a Needs line or section id.
- So this part takes no supply edge from that family; its order relative to it comes through
  Part I alone.

**G8. `Suggested.lean`.** The headlines need Part I's definitions: palettes, extras, wallet
banks, the contract, books, plays and threats.
- Following the families on main that import a sibling's `Suggested.lean` (for example the
  roadmaps that import `TauCetiRoadmap.BranchingRandomWalks.Suggested`), this file imports Part
  I's `Suggested.lean` and restates none of it. This needs Part I's design to define those
  objects there. The design checks this against Part I's accepted file.
- Seal and Schedule are structures carrying data, and the library states existence as
  `Nonempty`. So does `Suggested.lean`, with no sorry'd data.
- The general forms of G4 need Mathlib alone, and are stated there in any case.
- If Part I's file cannot be imported at the time of the design, `Suggested.lean` states the
  G4 lemmas and says in its header which headlines wait for Part I. It does not copy Part I's
  definitions.

**G9. Comparisons state no target.** Neither the DiscreteTimeFinance 1.4 comparison nor §18 is
a target. Comparison item 6 of §18 cites Theorem 8.40 and the hypothesis of p. 241 by number and
page (G5).

## Final targets

Notation and status words are as filed. T1: complete route. T2: exact statement, with the
library's steps in order. Paths are under `lean/OAI/NumberTheory/EllipticRank/Inv` (OAI26lib at
commit 25d68c0). Each item restates every clause of the filed section in the design's own
words, with the corrections above. The summaries below fix hypotheses and objects; they are not
full clause lists. Throughout:
- P is a palette with scale J, l, G, M, B, L;
- T = M^J, F = T^J, R = F^J, H = R^J;
- E is an extra and W a wallet bank for (P, E) (Part I §12(e)).

### Headlines

- **5.17(e) The inventory theorem.**
  - Statement: for every palette P, every extra E for P and every wallet bank W for (P, E),
    the contract of (P, E) holds (Part I §7(h)). That is, every finite set of at most M tickets
    has one table p and one height function h with Blanket(p), Cap(h) and every ticket of the
    set holding.
  - Route: by the reduction to books (Part I §14(d)) it suffices that every book is solved. An
    unsolved book has a threatening play (Part I §17(d)) and a seal (2.7(e)), and 5.17(d)
    forbids both. T1.
  - Library: `Theorem.lean` (`Palette.inventory`).
- **2.7(e) Seals.** Every wallet bank has a seal for every book. T1. Library: `Lock.lean`
  (`Bank.seal`).
- **5.17(d) Seal against threat.** A seal of W for a book B and a threatening play of B do not
  both exist. T1. Library: `Execute/Close.lean` (`Seal.deny`).
- **4.12(f) Schedules.** Every play of a book has a schedule, and every schedule satisfies the
  bounds filed in (f): mass and tank, the start cargo on B, counts, volumes and the credit
  budget. T1. Library: `Route/Schedule.lean` (`schedule`, `budget`).
- **1.3 Settling.** G4a in general, and the filed instance. T1. Library: `Lock/Score.lean`
  (`State.settle`).
- **3.9 Smoothing windows.** G4b in general, and the filed (a), (b). T1. Library:
  `Quote/Smooth.lean` (`Window`, `additive`, `batch`).
- **4.11(a) Catalyst.** G4c in general, and the cargo form. T1. Library: `Route/Route.lean`
  (`repeat_catalyst`).

### Layer 1: states of a wallet bank and their geometry

- **1.1 Plenty, preservation, gaps.** Clauses (a)–(d) as filed: rich lots are available; gaps
  compose and are monotone; a move on an available lot gives a gap of its size, or 0 if
  special; preservation from t to t. T1. Library: `Lock/Plenty.lean`, `Lock/Geometry.lean`
  (`Preserves`, `Gap`, `Move.gap`, `Move.gap_special`).
- **1.2 Claims, states, the potential.** Definitions of claim, owned bills, states, pot,
  forward balls `x ≤_d y`, safety, walks, filing, batches and the void bill. Clauses (a)–(h)
  as filed:
  - the cash law bounds the claim by spent;
  - safe states lift moves to walks;
  - walks are short in the ball;
  - a near-infimum at radius 0;
  - batch and filing claims;
  - a state of potential ≤ 0;
  - filing an owned bill.
  T1. Library: `Lock/State.lean`, `Lock/ClaimBatch.lean`, `Execute/File.lean`.
- **1.3 Settling a bounded score.** As above. T1.
- **1.4 Peeling inside a ball.** (a)–(c) as filed, at a safe state with d·M^5 ≤ r ≤ H. T1.
  Library: `Lock/Peel.lean` (`Safe.peel`, `peel_pi`, `loss`).

### Layer 2: readiness, towers and the seal

- **2.5 Witnesses, readiness, calm probes, towers.** The definitions, and (a)–(c) as filed:
  - facts at a d-ready state;
  - the probe bound M^12 and monotonicity in the ball;
  - stabilisation of at most T^10 probes in a tower.
  T1. Library: `Lock/Ready.lean`, `Lock/Score.lean`.
- **2.6 Minting one layer.** Tasks, feeding, print blocks and certified stamps. (a) one mint at
  a d-ready safe state; (b) a round over at most T^4 tasks in a tower. T1. Library:
  `Lock/Mint.lean` (`Ready.mint`), `Lock/Round.lean` (`Tower.round`).
- **2.7 The tower of a cabinet and the seal.** trim, the basic mask, splice, seals and near
  states. Clauses:
  - (a) the depth-0 tower;
  - (b) one layer;
  - (c) a tower for every cabinet at potential ≤ R^20;
  - (d) stabilised towers;
  - (e) seals, the headline;
  - (f) facts at a state near a seal.
  T1. Library: `Lock/Layer.lean`, `Lock/Tower.lean`, `Lock/Seal.lean`, `Lock.lean`.

### Layer 3: quoted tables near a seal

- **3.8 Alignment and pre-quotes.** (a)–(d) as filed: aligned tables agree with the wallet on
  small blocks and satisfy Blanket's offered clause, Cut, Adds on cold joints and the blank
  bound; pre-quotes are convex; warm-up spreads are pre-quotes; pre-quotes under which every
  hot joint adds are quoted. **T2**; the side conditions are the library's. Library:
  `Quote/Aligned.lean`, `Quote/Masking.lean`, `Quote/Mapped.lean`, `Quote/Pre.lean`.
- **3.9 Smoothing windows.** As above. T1.
- **3.10 The heated quote.** The scene, the fare and the heated table hot = 𝔼 over spins of
  pre-tables. (a)–(e) as filed: hot is a pre-quote, its hot costs are marginals, it is quoted
  for B, the row bound k/T^2, and the batch bound 1/T^400. T1. Library: `Quote/Window.lean`,
  `Quote/Heat.lean`.

### Layer 4: cargo routes and doubling schedules

- **4.11 Cargo, routes, the deficit.** Load, unload, lots, demand, stride, cargo routes with
  counters, delivery, credit, deficit and burden. Clauses:
  - (a) route calculus with the catalyst (G4c);
  - (b) volume and support;
  - (c) credit satisfies Cap;
  - (d) a capped h with debts = burden;
  - (e) the bookkeeping inequalities.
  T1. Library: `Route/Cargo.lean`, `Route/Route.lean`, `Route/Deficit.lean`.
- **4.12 Doubling and the schedule.** Seeds, gain, injection, due and start(u). Clauses:
  - (a)–(e) the doubling deliveries;
  - (f) schedules, the headline.
  T1. Library: `Route/Grow.lean`, `Route/Schedule.lean`.

### Layer 5: execution and the inventory theorem

- **5.13 Instructions and net risk.** Stubs, fusion, f-priced and f-covered instructions,
  carries, charges and batches. (a)–(d) as filed. T1. Library: `Execute/Represents.lean`,
  `Execute/Split.lean`, `Execute/Piece.lean`, `Execute/Resets.lean`, `Execute/Batch.lean`,
  `Execute/Deck.lean`.
- **5.14 Sales, targets and rebates.** Faces, proceeds, target_x(r), rows and fast payoffs.
  Clauses:
  - (a) payoff bounds for aligned tables;
  - (b) monotonicity along 0-gaps;
  - (c) target + 1/T ≤ fast payoff for a threat;
  - (d)–(e) rebate lower bounds.
  T1. Library: `Execute/Proceeds.lean`, `Execute/Target.lean`, `Execute/Rebate.lean`.
- **5.15 Holdings, equity and one act.** Free bundles, weight(i) = L − i·l², equity, holding and
  acts. Clauses:
  - (a) presentation independence;
  - (b) weight bounds;
  - (c) existence of an act;
  - (d) the effect of an act on gaps, potential, haze, delta and equity.
  T1. Library: `Execute/Hold.lean`, `Execute/Move.lean`, `Execute/Equity.lean`.
- **5.16 Checkpoints and the run.** Capital, allowance, haze and checkpoints. Clauses:
  - (a) stocking a cargo;
  - (b) the first checkpoint;
  - (c) one step;
  - (d) every route from start(u) ends at a checkpoint;
  - (e) the final allowance bound.
  T1. Library: `Execute/Stock.lean`, `Execute/Checkpoint.lean`, `Execute/Run.lean`,
  `Execute/Close.lean` (`Seal.seed`).
- **5.17 Redemption, the contradiction, the inventory theorem.** Clauses:
  - (a) redemption against weight·delta;
  - (b) the near-minimality bound at a holding;
  - (c) a bill collecting k·proceeds;
  - (d) seal against threat;
  - (e) the inventory theorem, with the filed Check (an empty E(m) excludes every wallet bank).
  T1. Library: `Execute/Face.lean`, `Execute/Redeem.lean`, `Execute/Close.lean` (`Seal.deny`),
  `Theorem.lean`.

The comparison after 5.17 and 5.18, the manuscript, state no target (G9).

## Suppliers

- **SimultaneousFeasibilityOfPrices (Part I)**, target #41540 (claimed; no triage or design file
  yet). It is the only supplier of objects and laws. The sections, at filed numbers, are listed
  under Scope; G3 governs their ids. It must precede this part in the merge order.
- **Mathlib**, at the pin: `Finset.expect`, `Multiset` with truncated subtraction, `sInf` on ℝ,
  `Finset.sum_range_sub`.
- **Indirect, through Part I only** (not cited here):
  - PressureLawsAndTaggedPackets (pull request #7656), for tests and their order;
  - PressureLawsAndTaggedPacketsPartIV §1;
  - ActivationOfProjectedProducts Part I §3(d) (stitching);
  - ConvexAnalysisAndDuality 1.4, with Part I §16's addition.
- **Compared, not applied:**
  - DiscreteTimeFinance 1.4 (main);
  - Tau Ceti `LowerSemicontinuous.exists_add_mul_dist_le_and_lt_add_mul_dist` (Ekeland), for
    §3.

No ActivationOfProjectedProducts section is a supplier (G7). Parts III and IV are not
suppliers.

**Merge order.** None of this family is in `merge-order/ORDER.txt` yet. The order needed is:
- SimultaneousFeasibilityOfPrices, then this part;
- this part before SimultaneousArithmeticRealizationPartV.

Parts III and IV do not depend on this part and may stand either side of it.

## Consumers

- **SimultaneousArithmeticRealizationPartV** (#41551), §24(c). The realization theorem composes
  the inventory theorem (5.17(e)) with the wallet bank of a ready expedition
  (SimultaneousFeasibilityOfPricesPartIV §20). This is the one application, as in the library:
  `Gate/Curtain.lean`, `Gate/Audience.lean`.
- **Through it**, the end goals the filing names, all open roadmap pull requests:
  - TateShafarevichFiniteness (#7619);
  - RankAndOrderOfVanishing (#7620);
  - ZerosOfEllipticLFunctions (#7622).
  Their board packages are in the merge order:
  - TorsorPointsAndPairingIncrementsForTateShafarevichClasses;
  - RankAndOrderOfVanishingForRationalEllipticCurves;
  - TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions.
- **Named only, not consumers in the merge order:**
  - Part I §13 (forward pointer, G2);
  - Parts III and IV (Scope);
  - SimultaneousArithmeticRealization I–IV (Scope, G2).

## Sources

| Key | Work | Locators | Where read; licence |
| --- | --- | --- | --- |
| OAI26TSF | OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, preprint, December 19, 2026 edition | Theorem 9.9 (p. 238) in 9.2 (from p. 237); 9.3 (pp. 242–260) with Definitions 9.17 (p. 242), 9.18 (p. 243), 9.23 (p. 248), 9.25 (p. 249), 9.26 (p. 257); the hypothesis "A score bound for several demands on one input" (p. 241); Theorem 8.40 (p. 196) | `paper.pdf` in the authors' repository openai/math at commit 25d68c0; Apache-2.0; author-page, certified |
| OAI26lib | The formal library in the same repository, `lean/OAI/NumberTheory/EllipticRank/Inv` | path and declaration per section (G5) | same repository and commit; Apache-2.0; author-page, certified |

Both are recorded in `packages/SimultaneousFeasibilityOfPricesPartII/sources.toml`, with the
keys the other packages of the board use for the same works. Both are machine-written and not
refereed. No other book or paper is needed: the routes of §§1–17 are complete from Part I and
Mathlib, except the T2 route of §8. No text is missing, and no `needs-references.toml` was
written.

## Risks

- **The base is not designed yet.** Part I (#41540) is claimed with no triage file. Every
  object here is Part I's: palettes, wallets, the wallet laws, banks, books, plays, threats and
  price lemmas. Its ids are unknown.
  - If Part I's design renames, generalises or splits these objects, this design must follow.
  - The design should start once Part I's design is accepted, or carry the filed numbers under
    G3.
- **`Suggested.lean` depends on Part I's.** The headlines are statable only with Part I's
  definitions (G8). If Part I's `Suggested.lean` does not define banks, contracts, books and
  threats, only the G4 lemmas can be stated here. Copying Part I's definitions instead would
  plan them twice.
- **Size and constant-chasing.** Seventeen sections and some sixty clauses carry inequalities
  among the scales. The library closes them with a tactic (`pay`) that displays none.
  - I re-derived the scale inequalities of §§2(c)–(d), 3, 5(a), (c), 6(a)–(b), 7(c)–(d), 9,
    12(f), 15(b), 16(e) and 17(d), and they hold.
  - The design must still re-derive each inequality it writes. §8 stays T2.
- **Vacuity.** The theorem's hypothesis is the existence of a wallet bank. The filed Check shows
  that no wallet bank exists when some E(m) is empty. Wallet banks are built only by Part IV §20,
  from ready expeditions (Part III §6). The README must say this and claim nothing more about
  when the hypothesis holds.
- **Manuscript and library differ.** The library's proof differs from the manuscript's 9.3
  (§18, nine items).
  - The manuscript uses minimax and Farkas' lemma, periods of growing size, and scores kept
    stable by levels.
  - The library uses one threat, doubling and a seal.
  - The statements follow the library. The manuscript is a comparison only, cited by number and
    page.
- **Sources.** Both are unrefereed, machine-written texts from the authors' own repository
  under Apache-2.0. They are legal to read, and the needed passages were read. A later revision
  of the repository could move pages or declarations, so the commit is pinned in
  `sources.toml`.
