Verdict: part-ii
Name: SimultaneousArithmeticRealizationPartIV
Base: SimultaneousArithmeticRealization
Owner: none

## Scope

This is Part IV of the five-part roadmap whose Part I is SimultaneousArithmeticRealization. The
filed text, which the design reads whole, is `packages/SimultaneousArithmeticRealizationPartIV/filed.md`.

| Part | Roadmap | State on the board |
| --- | --- | --- |
| I | SimultaneousArithmeticRealization | target #41546, claimed; no board file yet |
| II | SimultaneousArithmeticRealizationPartII | target #41548, submitted; no board file in this checkout |
| III | SimultaneousArithmeticRealizationPartIII | target #41549, claimed; no board file yet |
| IV | this roadmap | target #41550 |
| V | SimultaneousArithmeticRealizationPartV | target #41551, available |

The family's headline is the realization theorem (Part V §24(c)): under the world rules WAPI and the
prism statement, every script whose theater has a house has a booking. It is the formal library's
counterpart of Theorem 9.27 "Simultaneous arithmetic realization" of the manuscript OAI26TSF
(p. 260). This part is the counterpart of the manuscript's Section 9.1 (from p. 227): Definitions
9.1–9.4 and Theorem 9.6 "Tensorization of optimal scores" (p. 228), proved there with Lemma 9.7
(p. 231).

**Why `part-ii`.** The target continues the family in the same direction and starts where Parts
I–III stop.
- Part I gives the cell environment, dials, shards, registers, theaters with their units, items,
  demands and scripts, lanes and tones.
- Part II gives packets and their decks, lifts and copies, joint packets and traffic, piles and
  `Rolling`, the clean-start entropy `H₀`, tuned signals, the station `spring(a)`, frames and tracks.
- Part III gives realizations of live signals, costumes, types along cold descent, starters and
  initial supplies.

This part builds on them the calculus of receipts and awards, its tensorization, the competition of
entries, the ledger of a supplier, plays on a common shard, and the bridge from tracks to piles.
Part V consumes all of it. Part I is the Base by the board's convention for the later parts of a
family (the triages of SimultaneousFeasibilityOfPricesPartII–IV, ActivationOfProjectedProductsPartII–V
and PressureLawsAndTaggedPacketsPartIII–V do the same).

**No merge, no duplicate.** I compared the target by object with every open target and design on
the board, with main and the open roadmap pull requests, and with the pinned Mathlib and Tau Ceti.
The report gives the searches. In short:
- *Main and the open heads.* `roadmaps grep` finds no receipt in this sense, no award, near-winner,
  tensorization of optimal scores, series of receipts, ledger of a supplier or library path
  `EllipticRank/Gate`. The name of the family occurs nowhere on main or at an open head.
  ChannelCoding 1.4 ("Memoryless use and tensorization", main) is Shannon capacity: compared, never
  applied.
- *The board.* Only this family and its suppliers name these objects. Parts I–III cite this part
  only in their shared Scope chain (§§8(e), 10(d), 11). Part V (#41551) is the one consumer, and
  restates nothing of this part.
- *Two clauses of §1 are instances of general statements other targets own.* §1(e) is an instance
  of SimultaneousFeasibilityOfPricesPartIII §13(c), and §1(d) is an instance of the general
  data-processing bound of SimultaneousFeasibilityOfPricesPartIV §4 (its triage's G5a). That is
  coordination, not overlap (G3): the rest of this target is another theory.
- *Tau Ceti and Mathlib.* Neither has kits, decks, piles, receipts or traces. Mathlib supplies only
  `sSup`/`sInf` on ℝ with their lemmas, finite averages and finite sums.

**What this part owns.** Four layers, in the filed order, which the dependencies force. Each is
named by its mathematics.

1. **Clean-start lessons and ramps** (filed §§1–2).
   - Covering signals; data processing and the triangle inequality for `H₀` at a clean start (§1).
   - Ramps, doubled shards and stretching, and the volume of the pair register (§2).
2. **Receipts, awards, grading, halving and bills** (filed §§3–7).
   - Receipts, scores, merits, awards and near-winners (§3).
   - Stains and the grading of a packet: image, kernel, repeated image, cuts (§4).
   - Dividing a test cost (§5).
   - Parts, compatible pairs, halving, flatness, split and leaf (§6).
   - Products of receipts, bills, suppliers, invoices and pads (§7).
3. **Tensorization of optimal scores, competition, the ledger and plays** (filed §§8–11).
   - Series and the tensorization theorem (§8), the headline.
   - Entries of an item, top entries and protection (§9).
   - Admissible origins, scopes, social theaters and the ledger (§10).
   - Mask supplies and plays (§11).
4. **Tracks cashed as piles** (filed §§12–13).
   - Rosters, displays and shares (§12).
   - Players, fountains and the twin, matched tracks, runs, screens and pages (§13).

Filed §14 compares the part with the manuscript. It closes the part and states no target.

**Imported by name and section, never restated** (ids in G2):
- *Part I*: §1(a), §1(e) (stock slots), §§7–9, §12(b)–(d), §13(a)–(b), §15(d) (named in the Scope).
- *Part II*: §1(b)–(c), §2(c)–(d), §§3–5, §6(c), (e), §9(d), §10(b), §12(a), §18.
- *Part III*: §4, §7(c), §12(a), §13, §16(b) (named in the Scope).
- *ActivationOfProjectedProducts Part I* (AOPP I): §§1, 6–9, 11–13. *Part II*: §1, §6(b).
- *SimultaneousFeasibilityOfPrices Part I* (SFP I): §§1, 4–6; §§12(e), 13 in the Scope only.
  *Part III* §13(c) and *Part IV* §4 (G3). *Part IV* §20 in the Scope only.
- *PressureLawsAndTaggedPackets* (PL-I, pull request #7656): §2(a) (tests and their order), §4
  (WAPI). *Part III* §§7–9 in the Scope only. *Part IV* §§2–3 (kits, stations, the credit cap, the
  grading of a kit). *Part V* §§1–2 (decks and their entropy calculus).
- *Mathlib*: `sSup`, `sInf`, `csSup_le`, `le_csSup`, `exists_lt_of_lt_csSup`, `csInf_le`,
  `exists_lt_of_csInf_lt`, `Fintype.sum_sigma`, finite averages (all present at the pin).

**Boundaries.**
- *Absorption across tiers* (Definition 9.3), tags, casts, the expedition of a play, quotes and the
  realization theorem are Part V's. This part states no house and no booking.
- *The converse half of Theorem 9.6* (products give at least the sum) has no route in the library
  (filed §14, item 5). It stays out; the closing comparison says so.
- *WAPI* is an instance argument of §§9–11 only, entering through costumes along copies (Part III
  §7(c)). No statement takes the prism statement.
- *Two hypotheses stay open and are named where used*: `Rolling(t)` (Part II §5(d)) and `Social(t)`
  (§10). G4 shows that the only open content of `Rolling(t)` is the traffic of the kit.
- *The theater's field K is Galois over ℚ* because Part I §9 defines theaters so. This part does not
  generalise it; that is Part I's decision.
- *Shannon entropy* occurs only in comparisons: ChannelCoding 1.4 for §8, and statements (i), (ii)
  of the addition that PressureLawsAndTaggedPacketsPartV §2 makes to EntropyAndSourceCoding, for
  §1 and §5.
- *No zero of a zeta function, count of primes, curve or L-function* occurs in any statement.

## Corrections and generality (binding on the design)

**G1. Section ids, and a mapping table.** The tree's READMEs use `layer.section` ids. Part V cites
this part by its filed numbers:

| Citer | Filed sections of this part cited |
| --- | --- |
| SimultaneousArithmeticRealizationPartV (#41551) | §1(a), (d), (e); §2(a)–(c); §3, 3(d); §6; §7(b), (d); §8(e); §9, 9(c); §10, 10(d), (e); §11, 11(a), (c), (d); §12(b); §13(a)–(f) |
| SimultaneousArithmeticRealization I–III (#41546, #41548, #41549) | §§8(e), 10(d), 11 (Scope chain only) |

Recommended scheme, as in the triages of the suppliers: the minor id is the filed number.
- §§1–2 become 1.1–1.2.
- §§3–7 become 2.3–2.7.
- §§8–11 become 3.8–3.11.
- §§12–13 become 4.12–4.13.
- §14 is a closing comparison under its own heading, numbered 14, with no target.

If a check refuses ids that are not contiguous, number contiguously (1.1–1.2, 2.1–2.5, 3.1–3.4,
4.1–4.2). Either way:
- Conventions carries a table from every filed § to its README id;
- the filed clause letters are kept, and a new clause takes the next free letter (G4, G5).

The headline is then cited as 3.8(e), the ledger as 3.10(d) and plays as 3.11(d). The design reports
the table so that Part V's design can map its citations.

**G2. Citations of the suppliers.** The filing cites every supplier by filed number. The README
cites them by README id:

| Filed citation | Owner and README id |
| --- | --- |
| PL-I §2(a) (reads, tests, the order ≤) | PL 1.6 (head of #7656) |
| PL-I §4 (WAPI) | PL 2.1 |
| PL-IV §§2–3 | PL-IV 2.2–2.3 (its triage G1) |
| PL-V §§1–2 (decks, map, prod, rank, ent, Full, FullAt, StartsGE, δ, the triangular law, data processing) | PL-V 1.1–1.2 (its triage G3) |
| AOPP I §§1, 6–9, 11–13 | AOPP I 1.1, 3.6–3.8, 4.9, 4.11, 5.12–5.13 (its triage G1) |
| AOPP II §1, §6(b) | AOPP II 1.1, 2.6(b) (its triage) |
| SFP I §§1, 4, 5, 6; §§12(e), 13 | SFP I 1.1, 1.4, 1.5, 1.6; 3.12(e), 3.13 (its triage G1) |
| SFP III §13(c) | SFP III 4.13(c) (its triage G1, G3) |
| SFP IV §4, with the new general clause | SFP IV 2.4 (its triage G1, G5a) |
| SFP IV §20 | SFP IV 5.20, Scope only |
| Part I §§1, 7–9, 12–13, 15 | by the scheme above: 1.1, 2.7–2.9, 3.12–3.13, 3.15 |
| Part II §§1–6, 9–10, 12, 18 | 1.1–1.2, 2.3–2.5, 3.6, 3.9, 4.10, 4.12, 6.18 |
| Part III §§4, 7, 12, 13, 16 | 1.4, 2.7, 2.12, 3.13, 3.16 |
| ChannelCoding §1.4 | ChannelCoding 1.4 (main), comparison only |
| the addition to EntropyAndSourceCoding, statements (i), (ii) | EntropyAndSourceCoding 1.4 or 1.5 (PL-V's triage G11), comparison only |

The SAR rows assume the same scheme for Parts I–III, whose layers are filed as I: §§1–6, 7–11,
12–15, 16–17, 18–19; II: §§1–2, 3–5, 6–9, 10–13, 14–17, 18–22; III: §§1–4, 5–12, 13–16. None of them
has a triage file yet. While a supplier's README does not exist, the design keeps the filed numbers
with the table to be filled, and says so in its report.

**G3. §1(d) and §1(e) are corollaries of general trace-level statements: cite, never re-prove.**
Part V cites both by this part's numbers, so both stay here as final targets, stated as corollaries.

- *§1(e), the triangle at a clean start*, is SFP III 4.13(c) (for any trace τ, exact A with A@0 = A,
  τ good for G = A + z, and x, x′ live at A: H_τ(G; x − x′) ≤ H_τ(G; z − x) + H_τ(G; z − x′) +
  p_τ(A + z@(−1))). Take τ = start(s ∪ t), A = roots(t, 0), and the signals −x, y, z for x, x′, z.
  - G = roots(t, 0) + tap(z, 0) is a foot of start(s ∪ t) that is known from roots(s ∪ t, 0) and
    conversely, because z covers s. So H_τ(G; ·) = H₀(s ∪ t, ·).
  - −x − y = −(x + y) has the same H₀, and H₀(s ∪ t, x + y) = H₀(t, x + y) (enlarging the root set,
    Part II §6(c)).
  - p_τ(roots(t, 0) + tap(z, −1)) = 0 + (−1)·Σ_(ρ∈s) e(ρ) = −H₀(s, z), by §1(b).
  - SFP III's triage (its G3) reached the same conclusion; I checked each step again.
- *§1(d), data processing at a clean start*, is the general data-processing bound for trace prices
  that SFP IV's triage asks its design to state as a new clause §4(c) (any homomorphism φ: for a
  trace τ, exact A of depths 0, a good G with G@0 ≤ A + x ≤ G@0, y live at A, and a bid p for
  A + x@(−1) + (φ∘x)@0, H_τ(G; φ∘x − φ∘y) ≤ H_τ(G; x − y) + p). Take τ = start(s ∪ t),
  A = roots(t, 0), G = roots(s ∪ t, 0), φ = f, and −y for y.
  - G@0 = G ≤ A + tap(x, 0) ≤ G: x covers s, and x is live at roots(s, 0).
  - −y is live at A: L₀(t, y), and liveness passes to functions and to larger traces (Part II §6(c),
    AOPP I §8).
  - The bid is §1(c), second clause, at −H₀(s, x) + H₀(s, f∘x), lowered by dropping tap(y, 0).
  - f∘x − f∘(−y) = f∘(x + y), as f is additive, and x − (−y) = x + y.
  - Filed SFP IV §4(a) alone (φ = right on labels of K × I) does not cover §1(d). Only the general
    clause does.
- *Fallbacks.* If SFP IV's accepted README states only the φ = right form, §1(d) keeps its filed
  route (T2) and the report says so. If SFP III's README states 4.13(c) in another form, §1(e) keeps
  its filed route (T1 given (a), (b), (d)).
- *§1(a)–(c) stay here.* No other target owns covering signals or the clean-start bid.
- *Direction of supply.* SFP III and SFP IV cite no part of this family. Part V already imports SFP
  IV §20. So both precede this part in the merge order, and no cycle arises.

**G4. `Rolling(t)` is the traffic of the kit (new final target §13(g)).**
- `Rolling(t)` (Part II §5(d)) is the conjunction of two things: the kit has traffic, and
  e(x) ≤ vol(a) for every pile x on every shape a.
- §13(a) proves the second conjunct for every theater, with no hypothesis: a seat of the pile gives
  a track of a clean frame whose entropy is e(x), and tracks have H ≤ vol (Part II §18(a)). Library:
  `Pile.cap` (Gate/Bridge/Link.lean).
- New clause **§13(g)**. For every theater t, `Rolling(t)` holds iff t's kit has traffic.
  Route (T1): one direction is the definition; the other is §13(a)'s cap.
- *Consequence.* Every statement of §§3–11 that assumes `Rolling(t)` holds under traffic alone.
  - The README keeps `Rolling` in the filed statements, so that the library's declarations and Part
    V's citations match.
  - It says once, in Conventions and in the paragraph on open hypotheses, that traffic is the only
    open content of `Rolling`.
  - Part V §14(b) (`Rolling` from a house) then needs only the traffic that the estate supplies
    (Part II §4(b)). The worker's note to Part V's design should say so.
- *Order.* The cap's route uses only §1, §12(b) and suppliers, not §§2–11. A design that wants to
  state §§3–11 under traffic may move the cap to Layer 1. Otherwise §13(g) stays in Layer 4.
- *Unused hypotheses.* Filed §9(c) already drops a `Rolling` that the library takes and does not
  use. The design checks §9(a), §10(a) and §11(b)–(d) the same way and drops what is unused (each
  drop recorded in the report).

**G5. Dyadic splitting in general (new final target §8(f)).** The route from §8(b)–(c) to §8(d) is
pure combinatorics. Stated in general, it is also a statement `Suggested.lean` can state at the pins
(G8).
- *Statement.* Let Λ be a finite set, F a real function on the subsets of Λ, and a, c : Λ → ℝ.
  Assume three things:
  - F(∅) ≤ 0;
  - F({λ}) ≤ a_λ + c_λ for every λ;
  - F(S) ≤ F(T) + F(S \ T) + Σ_(λ∈S) c_λ for every nonempty S ⊆ Λ and every T ⊆ S.

  Then F(S) ≤ Σ_(λ∈S) (a_λ + (d + 1)·c_λ) for every d ∈ ℕ and every S ⊆ Λ with #S ≤ 2^d.
- *Route (T1).* Induction on d.
  - d = 0: S is empty or a singleton.
  - d + 1: for nonempty S, choose T ⊆ S with #T = min(2^d, #S). Then #(S \ T) ≤ 2^d. The split and
    the two hypotheses of induction give the sum with d + 2.
  - No sign condition on a or c is needed. I checked the induction step, including T = S.
- *§8(d) is the instance.* Take F(S) = award(pi(q|S)), a_λ = award(q_λ) and
  c_λ = fee(vol src_λ)/G.
  - The split hypothesis is §8(b) for the subfamily q|S, with §8(c)'s bound
    fee(Σ v)/G ≤ Σ fee(v)/G for nonempty families.
  - The singleton and empty hypotheses are §8(c).
- §8(d) is then stated with a one-line route. Mathlib has `Finset.le_sum_of_subadditive` (no error
  term, no depth) and nothing with this form. Neither does Tau Ceti.

**G6. Locators.**
- *Manuscript.* Cite by printed number and page, never by the lines of build/main.tex, which the
  filing uses. Printed pages equal page positions; I checked the running heads.
  - Section 9.1 starts on p. 227, with Definitions 9.1–9.3.
  - Definition 9.4, Example 9.5 and Theorem 9.6 are on p. 228.
  - "Splitting an input into image and kernel" and "The data processing inequality" are on p. 230.
  - Lemma 9.7 is on p. 231.
  - The proof of Theorem 9.6 starts on p. 233. Theorem 9.27 is on p. 260.
- *Library.* At commit 25d68c0 the filed line numbers are four short in every file I read. For
  example, `Receipt.Series.tensor` is at Cash/Tensor.lean:149 (filed :145), `Receipt` at
  Cash/Receipt.lean:23 (filed :19), `Pile.cap` at Bridge/Link.lean:100 (filed :96), `dpi` at
  Lesson/DPI.lean:91 (filed :87), and `Over.triangle` at Lesson/Triangle.lean:20 (filed :16).
  - The README cites the library by path and declaration name at a pinned commit.
  - Every line number is re-read at that commit, or dropped.

**G7. Homonyms.** The README says once that these words name other objects elsewhere:
- *receipts*: SFP III §14, cuts and deals;
- *bills*: AOPP I §7(b), prices and validity;
- *plays*: SFP I §§14(d), 17(d), threatening plays;
- *stains*: PL-XI §10(d), stains of batches;
- *flights*: PL-XI §10, and the flights of reels in PL-IV;
- *ledger*: PL-XI;
- *cut*: PL-XII, and SFP III's cuts of stages;
- *packet*: PL and other families;
- *series*: not a power series.

Inside this part, three words need care:
- a *part* f : q → a of receipts is not a Part of the roadmap. The README names it "part map" or
  writes "part of receipts" every time;
- an *entry* of a receipt (§3) is not an entry of an item (§9);
- the letter *M* (the environment's largest parameter) is not M_I (the dial's). Notation keeps the
  filed distinction.

**G8. The acceptance test.** Almost every statement needs theaters, kits, decks, piles and traces.
None of these exists in Tau Ceti or Mathlib at the pins, and the suppliers that define them have no
Lean yet.
- `Suggested.lean` states what it can: §8(f) (G5), whose objects are finite sets and real functions,
  and the elementary numeric facts that need no carrier (§2(a), 0 ≤ rise(i) ≤ 10N; the fee bound of
  §8(c)).
- It lists the rest under "Not statable at the pins", each with the carriers it lacks, as the PL
  package's `Suggested.lean` does. It has no `sorry`'d data and no `set_option`.

**G9. Statuses.** The filed statuses stand: T1 where the route is complete, and T2 for §1(b)–(d),
§4(a)–(c), §12(c) and §13(c)–(d), where the detailed proof is the library's at the files named.
- With G3, §1(d) becomes T1 given SFP IV 2.4(c) and §1(c), and §1(e) becomes T1 given SFP III
  4.13(c) and §1(a)–(b).
- §8(f) and §13(g) are T1.

## Final targets

Every statement of filed §§1–13 is a final target as filed, with the corrections of G3–G4. These are
the headlines and the new general targets. Each has a locator. "Library" means OAI26lib at
`lean/OAI/NumberTheory/EllipticRank/Gate`.

1. **Tensorization of optimal scores** (§8(e), the headline).
   - *Setting.* t is a theater with `Rolling(t)` (equivalently traffic, G4), r a shard and R a roll.
   - *Series.* P is a series of receipts at (t, r, R):
     - vol src_a ≤ H whenever P(a);
     - for every family of at most H members of P and every lift u, every near-winner of the
       product of the lifted family is flat.
   - *Conclusion.* For every finite family (q_λ) in P with #Λ ≤ H and every entry x of the product
     receipt pi(q): score(x) ≤ Σ_λ (award(q_λ) + fee(vol src_λ)).
   - *Locators.* Library `Receipt.Series.tensor` (Cash/Tensor.lean). Counterpart: the joint upper
     bound of Theorem 9.6, OAI26TSF p. 228; the differences are filed §14 item 4.
2. **The binary split and the dyadic bound** (§8(b)–(d)). Under the same hypotheses:
   - award(pi q) ≤ award(pi(q|π)) + award(pi(q|¬π)) + fee(vol src(pi q))/G for every predicate π;
   - award(pi q) ≤ Σ_λ (award(q_λ) + (d + 1)·fee(vol src_λ)/G) when #Λ ≤ 2^d;
   - #Λ ≤ 2^(J^5).
   - Library `Series.binary`, `Series.single`, `lot_fee`, `void`, `Series.depth`, `len_depth`.
3. **Dyadic splitting for real set functions** (new §8(f), G5; T1). No library declaration; it
   abstracts the induction of `Series.depth`.
4. **Awards** (§3(c)–(d)). Assume `Rolling(t)`. Then for a receipt q at (t, r, R):
   - merit(x) ≤ award(q) ≤ L·vol(src);
   - awards do not grow under lifts and do not shrink when the noise decreases;
   - score(x) ≤ award(q) + dust^5 when vol(src) ≤ H²;
   - some lift and near-winner of it reach the award within dust^64;
   - finitely many receipts at one (t, r, R) have simultaneous δ-near-optimal entries on one common
     lift (no hypothesis).
   - Library `Receipt.award_upper`, `merit_award`, `award_lift`, `award_replace`, `score_award`,
     `champion`, `play_all` (Cash/Receipt.lean). Counterpart: the first sentence of Theorem 9.6.
5. **Cuts of a packet** (§4(d)). If the kit has traffic, (f, g) : D → A × B is additive and
   injective, and ε > 0, every packet has a cut with the filed entropy identity and height bound.
   Library `cut` (Ord/Grade.lean). T1 given the T2 clauses §4(a)–(c).
6. **Dividing a test cost** (§5(b)–(c)). For a full deck x, a sub-deck κ ≤ x with ent(map(κ, g)) = 0,
   and decks a, b:
   ent(a + map(κ, f)) + ent(b + map(x, g)) ≤ ent(prod(a, b) + map(x, (f, g))) + δ(x);
   with its form for cuts. Library `deck_divide`, `Cut.divide` (Ord/Cut.lean).
7. **Halving, split and leaf** (§6(b)–(e)). Assume `Rolling(t)`.
   - Compatible parts of receipts give, for every δ > 0, a halving of every entry with slack δ.
   - For a flat entry x with vol(src_a), vol(src_b) ≤ H²:
     score_q(x) + dust^64 ≤ award(a) + award(b) + fee(vol src_q)/G.
   - The one-sided leaf bound holds as filed.
   - Library `Compatible.halve`, `Compatible.split`, `leaf` (Cash/Part.lean).
8. **Top entries and protection** (§9(c)–(e)).
   - An item with an initial supply has a top entry on some shard, of loss ≤ 1/N.
   - Protection. Assume `Rolling(t)`, let p be a top entry, and let q be an entry on any shard with
     ht(x_q) ≤ ht(x_p) and b_q ≤ b_p + eps^16. Then e(x_q) ≤ e(x_p) + eps^8.
   - Library `winner`, `bound`, `protect` (Tag/Competition.lean).
9. **The ledger** (§10(c)–(d)). Assume WAPI, `Rolling(t)` and `Social(t)`.
   - The class of receipts a supplier serves is a series.
   - If m honors every coupon d_λ (#Λ ≤ H), every entry x of invoice(m, Π_λ d_λ) has
     score(x) ≤ Σ_λ S(d_λ) + Σ_λ fee(vol src(d_λ)), where S(Π_λ d_λ) = Σ_λ S(d_λ) is SFP I 1.6(b)'s
     value of a coupon.
   - Library `series`, `ledger` (Cash/Batch.lean).
10. **Plays** (§11(c)–(d)). Assume WAPI and `Rolling(t)`. If every item of a script has an initial
    supply and every shard carries a full-rate, height-0 pile on the pair register, then:
    - some shard carries a mask supply;
    - a mask supply at r gives a play at some shard: a mask supply there and a near-winner of the
      receipt of every demand's bill.
    - Library `fill`, `Mist.play` (Cash/Play.lean). Counterpart: Theorem 9.6, first sentence,
      without tiers (filed §14 item 3).
11. **Clean-start data processing and triangle** (§1(d)–(e)), stated as the corollaries of G3.
    Library `Over.dpi` (Lesson/DPI.lean) and `Over.triangle` (Lesson/Triangle.lean).
12. **Piles have entropy at most volume, and `Rolling` is traffic** (§13(a) and new §13(g), G4).
    Library `Pile.cap` (Bridge/Link.lean).
13. **Matched tracks** (§13(c)). Every track of a frame has a matched pile:
    - with e(p) = H(x);
    - with the height bound by the root heights less the weighted earnings;
    - with the joint bound against displays.
    - T2. Library Bridge/Release.lean, Bridge/Share.lean.

## Suppliers

All are open designs or targets on the board unless marked. Each must precede this part in the
merge order. None is in `merge-order/ORDER.txt` yet, except PressureLawsAndTaggedPackets.

- **SimultaneousArithmeticRealization** I, II, III (#41546, #41548, #41549): the sections of G2.
  This family's own earlier parts.
- **ActivationOfProjectedProducts** Part I (design #42699) and Part II (design #42698): environments,
  roots, traces, the order calculus, start traces, entropy at a foot, seats, batches and rosters;
  solo prices and typed signals at a seat.
- **SimultaneousFeasibilityOfPrices** Part I (design #42751): grids, shapes, Label, Hom, vol,
  products, bundles, the scale (H, dust, fee), rolls, coupons, pads.
- **SimultaneousFeasibilityOfPricesPartIII** (design #42773): the triangle at a trace, 4.13(c) (G3).
- **SimultaneousFeasibilityOfPricesPartIV** (design #42772): the general data-processing bound,
  2.4(c) (G3).
- **PressureLawsAndTaggedPackets** (pull request #7656; position 61 of the merge order): 1.6 (tests
  and ≤), 2.1 (WAPI).
- **PressureLawsAndTaggedPacketsPartIV** (design #42520): kits, stations, the credit cap, the grading
  of a kit (2.2–2.3).
- **PressureLawsAndTaggedPacketsPartV** (design #42579): decks and their entropy calculus (1.1–1.2).
- *For comparison only* (main): ChannelCoding 1.4; EntropyAndSourceCoding Layer 1 with PL-V's
  addition.
- **Mathlib** at the pin: the conditionally complete lattice lemmas on ℝ, finite sums and averages.

## Consumers

- **SimultaneousArithmeticRealizationPartV** (#41551), the one direct consumer. Every row of G1's
  table. It uses:
  - §1(d)–(e) in its tags;
  - §2 for stretching;
  - §§3, 6–7 for near-winners, flatness, bills and pads;
  - §8(e) and §10(d) in absorption and payment;
  - §§9–11 for entries, scopes, `Social`, plays and the ledger;
  - §§12–13 for displays, matched piles, clean frames and screens.
- **Through Part V's realization theorem**, the source collection's three end goals named in the
  filing:
  - TateShafarevichFiniteness, ZerosOfEllipticLFunctions and RankAndOrderOfVanishing (all open pull
    requests). None of them cites this family yet;
  - consumers in prose only, never a *Needs:* edge from this part.

## Sources

- **OAI26TSF.** OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number
  fields*, OpenAI Math Release preprint, December 19, 2026 edition. Held in the authors' repository
  openai/math at commit 25d68c0, file paper.pdf. Licence class `author-page` (Apache-2.0), fetched
  and certified.
  - Not refereed and machine-written. It is cited for counterparts and comparisons only.
  - Locators: Section 9.1 (p. 227); Definitions 9.1–9.4 (pp. 227–228); Example 9.5 and Theorem 9.6
    (p. 228); the passages "Splitting an input into image and kernel" and "The data processing
    inequality" (p. 230); Lemma 9.7 (p. 231); the proof of Theorem 9.6 (from p. 233); Theorem 9.27
    (p. 260).
  - I checked the filed §14 comparison against Definition 9.4 and Theorem 9.6. It describes them
    correctly.
- **OAI26lib.** The Lean library in the same repository, `lean/OAI/NumberTheory/EllipticRank/Gate`,
  in the 26 files the filing lists. Licence class `author-page` (Apache-2.0), certified. Keyed by
  Cash/Tensor.lean.
  - Consulted as text and not built. Cash/Receipt, Bridge/Link, Lesson/DPI and Lesson/Triangle were
    read at the same commit (G6).
  - Single steps cited by locator: `LEX/Roster.lean`, `LEX/Cash.lean`, `Gate/Hinge/Triad.lean` and
    `RankCircuits/DeskTheory/Flight.lean`. Their owners are AOPP I (rosters), SAR Part III
    (realization) and PL-IV (the residual reel of the grading). They are cited in the routes, not
    restated.
- Both keys are the ones the manifests of SimultaneousFeasibilityOfPrices I–IV use. Both are recorded
  in `packages/SimultaneousArithmeticRealizationPartIV/sources.toml`. No book or paper beyond these
  is needed, and nothing is missing.

## Risks

- **No carriers at the pins.** Theaters, kits, decks, piles, traces and receipts exist only in
  suppliers that are themselves designs without Lean. The acceptance test can state only §8(f) and a
  few numeric facts (G8). Everything else waits on Parts I–III, AOPP I–II, SFP I, PL-IV and PL-V.
- **A long supplier chain whose ids are unknown.** Parts I–III have no triage file, and most
  suppliers have no README. Every citation of G2 may need remapping when those designs are accepted.
- **Two corollaries depend on other designs' choices** (G3). §1(d) needs SFP IV's design to adopt
  the general φ of its triage's G5a. Otherwise §1(d) keeps its T2 route here.
- **Status T2 clauses** (§§1(b)–(d), 4(a)–(c), 12(c), 13(c)–(d)) rest on the library's proofs at
  the files named, through the deep reel calculus of PL-IV (flights, residual reels, factories). The
  design cannot complete them from the cited sections alone.
- **Open hypotheses.** `Social(t)` and the traffic in `Rolling(t)` are hypotheses here. Part V
  discharges them from a house: its §14(b) gives `Rolling` under WAPI, and its §14(e) gives
  `Social(t)` under WAPI and the prism statement. If that fails, the statements here remain true but
  conditional. No statement of this part may assume the prism statement to obtain them.
- **The source** is a machine-written, unrefereed preprint with a machine-written library. Locators
  drift between commits (G6). The roadmap must pin a commit and cite declarations by name.
- **Naming.** "part" of receipts against Parts of the roadmap, and two senses of "entry" (G7), are a
  real source of mis-citation.
