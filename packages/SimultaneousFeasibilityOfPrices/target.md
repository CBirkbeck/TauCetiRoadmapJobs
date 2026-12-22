Verdict: design
Name: SimultaneousFeasibilityOfPrices
Base: none
Owner: none

# Simultaneous feasibility of prices, Part I: shapes, tokens and the inventory contract; wallets and wallet banks; books, threats and price lemmas

This target was filed as board issue #41540. The design reads the whole filed text in
packages/SimultaneousFeasibilityOfPrices/filed.md. This brief records the verdict and binds the
design to the corrections and generality items G1–G10 below. The most important are:
- G1, because seventeen open targets already cite this part by its filed section numbers;
- G2, the map from the filing's supplier citations to README ids, with the split of the order
  facts between PressureLawsAndTaggedPackets 1.6 and PressureLawsAndTaggedPacketsPartIV §1(o);
- G4, the separation lemma of filed §16, which goes to ConvexAnalysisAndDuality as a planned
  addition and is cited from §16, not stated twice;
- G5, a general counting statement that becomes a new final target.

## Scope

**The family.** SimultaneousFeasibilityOfPrices is a new family of four parts. Part I is this
target. Parts II–IV are filed targets with no board file yet:

| Part | Target | Subject |
| --- | --- | --- |
| II | #41541 | Seals of a wallet bank, quotes, schedules, execution; the inventory theorem (§17(e)) |
| III | #41542 | Expeditions, stages and their laws; the sixteen hypotheses of readiness |
| IV | #41543 | Peeling, producing and executing: the wallet bank of a ready expedition (§20) |

The family has two headlines, both closed terms of the formal library without instance
arguments. The *inventory theorem* (Part II §17(e)): for every palette P, every extra E and every
wallet bank for (P, E), the inventory contract of (P, E) holds. The *bank of a ready expedition*
(Part IV §20). Together they are the formal library's counterpart of Theorem 9.9 "Simultaneous
feasibility" of the manuscript M2 (Sources). Part I proves neither. It supplies the vocabulary in
which both are stated, the reduction of the contract to finite books, the threat carried by an
unsolved book, and the price lemmas at a sound wallet, which Parts II and IV use.

**What Part I owns.** Five layers, in the filed order, which the dependencies force. The names come
from the mathematics.

1. *Shapes, tokens and the inventory contract* (filed §§1–7).
   - Grids, shapes over ℤ/m with their signal groups, labels, homomorphisms, products, volumes and
     codes; the counting of slots by colour (§1(b)).
   - Slot lists, contexts with arbitrary alphabets, renamings, clocks, queries and *tables*
     (arbitrary real functions on queries), with `ent` and `rate`; catalogues and lots.
   - Tokens as finite trees of seeds and forks, depth, Fits, the token catalogue and `offer`.
   - The laws Invariant, LocalCore and Local on a table (stitching from ActivationOfProjectedProducts).
   - Blocks, bundles and their prices: full, diff, proj, rebate, minusK, minusI.
   - The tower of scales and its consequences (§5).
   - Rolls with a fair bit, coupons (the manuscript's demands), padding, `ask`, palettes.
   - The inventory contract: good tokens, menus, extras, Blanket, Prices, Cut, the three trades
     with payoffs and Honest, Cap, joints and Adds, tickets, and the contract itself (§7(h)).
2. *Bookkeeping* (filed §§8–10): slot lists, bags, `dot` and finite sums; reindexings, Same
   blocks and the monoid of piles; taps; tapes, scenes, stitching and unmixing, data processing
   (§10(e)), clamps.
3. *Wallets and wallet banks* (filed §§11–13): stamps, ports, the wallet catalogue, masks,
   wallets, bills, availability, moves, mints, warm-ups and quotes; blueprints, loss and fines,
   Production and Execution, the twelve laws Sound, and the wallet bank (§12(e)). §13 recalls the
   inventory theorem as a pointer to Part II §17(e), with the comparison to M2 Theorem 9.9.
4. *Books and threats* (filed §§14–17): cabinets and books, the reduction of the contract to books;
   probes and atoms; separation from the open negative orthant (a citation, G4); excess, blending,
   baskets and plays, and the threat of an unsolved book (§17(d)).
5. *Price lemmas at a sound wallet* (filed §§18–20): cold subadditivity and comparison, starts,
   taps and marginal bounds; exchange, contamination, fog and asks; discrepancy `delta`, `risk`
   and their bounds, with the execution bound §20(d).

**Imported by name and section, never restated** (ids mapped in G2):
- *PressureLawsAndTaggedPackets* (Part I, "PL"; pull request #7656, merge order line 61): 1.6
  (ports, reads, tests as finite multisets of reads, pull-back, retiming and shift, "T determines
  f at depth d", the order `S ≤ T`, and its first facts).
- *PressureLawsAndTaggedPacketsPartIV* ("PL-IV"; design #42520): §1(o), the order on tests.
- *ActivationOfProjectedProducts* (Part I, "APP"; design #42699): filed §3(d), the stitching of
  tests; filed §1(a), environments, named only in the Scope paragraph on the family.
- *On main:* ConvexAnalysisAndDuality 1.4 (and the addition A1 of G4); EntropyAndSourceCoding 1.1
  and DiscreteTimeFinance 1.4, as comparisons only.
- *Mathlib*, each checked at the pin: `Fintype`, `Multiset`, `Quotient`, `ZMod`, linear maps,
  `finsum`, `Finset.expect`, `convexHull`, `geometric_hahn_banach_open`,
  `geometric_hahn_banach_compact_closed`, `Nat.ceil`, `Nat.card_fun`, `Equiv.ofFiberEquiv`; and
  for G6 `Finset.sum_le_card_nsmul`, `Finset.abs_sum_le_sum_abs`, `Finset.abs_expect_le`,
  `Finset.expect_product`, `Convex.sum_mem`.

**Boundaries.**
- *Parts II–IV own everything after this vocabulary*: seals, quotes, schedules, execution and the
  inventory theorem (Part II); expeditions, stages, their laws and readiness (Part III); peeling,
  production, execution and the bank of a ready expedition (Part IV). Part I cites none of them on
  a *Needs:* line (G8).
- *No number field and no deep term* occurs in any statement of Part I. Environments
  (ActivationOfProjectedProducts filed §1(a)) enter only through Part IV §20; Part I names them
  once, in the paragraph on the family.
- *Two banks.* "Bank" is the wallet bank of §12(e) (Inv/Bank.lean, Bank), a structure carrying a
  predicate on wallets. The bank of an arena (ActivationOfProjectedProducts Part IV §1(d);
  Apex/Bank/API.lean, Bank, a `Prop` on arenas) and the manuscript's bank (M2 Definition 8.3,
  p. 168, a finite set of multiplier labels) are other objects. The README says so once.
- *Other homonyms*, checked in the open targets, which the README names once in Conventions:
  the wallets of EllipticCurveTorsorPointsPartIV §18(b) and of GlobalAndLocalRegistersPartV §4(a);
  the shapes of ObstructionToMixing §2 (Geo/Shape.lean); the Gaussian coupons of PL 2.8; the
  rebate of a request of PL 1.7 (related, see G3); the catalogue of
  EllipticCurveTorsorPointsPartV §18; the token lemma of PressureLawsAndTaggedPacketsPartIX.
- *InventoryTheory* (pull request #2932, stock control in operations research) shares only the
  word "inventory".

## Corrections and generality (binding on the design)

**G1. Section ids, and a mapping table.** These open targets cite Part I by its filed numbers
(read in their board issues; the design re-reads them for the exact clause lists):

| Citer | Filed sections of Part I cited |
| --- | --- |
| SimultaneousFeasibilityOfPricesPartII (#41541) | §§1(a), 4–8, 9(f), 11–20, among them 7(h), 12(e), 13, 14(b), (d), 15(a)–(b), 16, 17(b)–(d), 18(b)–(f), 19(d), 20(a)–(d) |
| SimultaneousFeasibilityOfPricesPartIII (#41542) | most of §§1–12, among them 1(a), (c), 6(b)–(c), 7(c), 11(c), 12(d)–(e) |
| SimultaneousFeasibilityOfPricesPartIV (#41543) | §§1(a), (c), 4(a), (c), 5, 11(a)–(b), 12(b)–(e) |
| SimultaneousArithmeticRealization (#41546) | §§1, 2(b)–(c), 5, 6(a)–(c), 7, 7(g)–(h); 12(e), 13 in the Scope |
| SimultaneousArithmeticRealizationPartII (#41548) | §§1, 5 |
| SimultaneousArithmeticRealizationPartIII (#41549) | §§12(e), 13 |
| SimultaneousArithmeticRealizationPartIV (#41550) | §§1, 4–6; 12(e), 13 in the Scope |
| SimultaneousArithmeticRealizationPartV (#41551) | §§5–7, 7(h), 12–13 |
| GlobalAndLocalRegisters (#41566) | §§1–7 |
| GlobalAndLocalRegistersPartIII (#41568) | §§1–4, 5(a), 7, 9, 10 |
| GlobalAndLocalRegistersPartIV (#41569) | §§1, 3, 4, 6(c), 7, 9 |
| GlobalAndLocalRegistersPartV (#41571) | §§2–7, 4(c) |
| InterpolationAtRetainedPlaces (#41808) | §§1, 4–7, 5(b), 6(c) |
| InterpolationAtRetainedPlacesPartII (#41809) | §6(a) |
| InterpolationAtRetainedPlacesPartIII (#41810) | §7 |
| VerticalFluxReductionPartII (#42192) | §§1, 4–7 |
| SimultaneousNearMinimizers (#41572) | §16, for statement (2) of its addition (see G4) |

The tree's READMEs use `layer.section` ids, so the design keeps every filed number recoverable.
- Recommended: the minor id is the filed number. §§1–7 become 1.1–1.7; §§8–10 become 2.8–2.10;
  §§11–13 become 3.11–3.13; §§14–17 become 4.14–4.17; §§18–20 become 5.18–5.20.
- If a check refuses ids that are not contiguous, number contiguously (1.1–1.7, 2.1–2.3, 3.1–3.3,
  4.1–4.4, 5.1–5.3).
- Either way, Conventions carries a table from every filed § to its README id; the filed clause
  letters (a), (b), … and (i)–(iii) are kept, and a new clause takes the next free letter (G5's
  clause is §1(f)). The design reports the table so that the triages of the citers can map their
  citations. This is the arrangement of ActivationOfProjectedProducts and PL-IV (their G1).

**G2. Citations of the suppliers.** The filing cites its suppliers by the numbering of their filed
issues. The README cites them by README id:

| Filed citation | Owner and README id |
| --- | --- |
| PL §2(a) (ports, reads, tests, pull-back, retiming, "determines", `≤`) | PL 1.6 (head of #7656) |
| PL-IV §1: `≤` reflexive, `S ≤ S + T`, pull-backs preserve `≤` | PL 1.6 (stated there) |
| PL-IV §1: `≤` transitive, `0 ≤ T`, `S + T ≤ U` iff `S ≤ U` and `T ≤ U`, `ex(d, f) ≤ T` iff T determines f at depth d, `ex(d, f) ≤ ex(e, f)` for `d ≤ e` | PL-IV §1(o), the new clause of PL-IV's triage G9 (README id 1.1(o) under PL-IV's recommended scheme) |
| ActivationOfProjectedProducts Part I §3(d) (stitching) | APP filed §3(d) (README id 2.3(d) under APP's recommended scheme) |
| ActivationOfProjectedProducts Part I §1(a) (environments) | APP filed §1(a) (1.1(a)); Scope paragraph only |
| ConvexAnalysisAndDuality §1.4 | ConvexAnalysisAndDuality 1.4 on main; the addition is A1 (G4) |
| EntropyAndSourceCoding §1.1 | EntropyAndSourceCoding 1.1 on main; comparison in §20 only |
| PressureLawsAndTaggedPacketsPartV §2 (its addition to EntropyAndSourceCoding) | comparison in §20 only, stated as mathematics (G8) |
| DiscreteTimeFinance §1.4 | DiscreteTimeFinance 1.4 on main; named in §13 as Part II's comparison |

PL-IV and APP are designs without READMEs (R1). When they exist, the design maps the filed
citations to their actual ids and reports any that do not resolve. The *Needs:* lines of §§1, 3, 9
and 10 then cite PL 1.6, PL-IV §1(o) and APP's stitching section, each for what that section
uses.

**G3. Contexts, tables and rebates beside PL 1.7.** The formal library's contexts
(Gems/Catalog.lean, Ctx) are slot lists over an arbitrary type W with an alphabet `α(w)` for each
w, *any type*, and a symbol space Ω with Ω ≃ Π_i α(slot i). Its tests are PL's (the file imports
Flow/Test.lean), and its reindexings are "as in" PL's (Gems/Laws.lean, Ctx.Reindex). PL 1.7's
contexts are finite families of desks of a flow, each with a nonempty finite symbol set. So:
- This roadmap owns contexts in the general form (arbitrary alphabets) and *tables* (any real
  function on queries, no law assumed). It does not restate PL 1.6.
- The README says once that a context of a flow in PL 1.7 is the case W = the desks of the flow,
  α = their symbol sets, and that `ent` and `reveals` of §1(c)–(d) then agree with PL 1.7's.
- PL 1.7's flows carry costs `Q_c` subject to PL 1.8's flow laws; a table is not a flow, and the
  laws of §3 (Invariant, LocalCore, Local) are weaker than PL 1.8's (subadditivity under
  stitching, not additivity on products). The README states the comparison and claims no
  implication it has not checked.
- Rebates. Under LocalCore's cold scaling, `cost(none, proj(x, 0, B)) = B·ent` of the image
  component, so `rebate_p(B, x)` of §4(c) is PL 1.7's rebate of the request placing every place at
  depth B, for that map. The design checks this and records it as a comparison line in §4.

**G4. The separation lemma: an addition to ConvexAnalysisAndDuality, and §16 as a citation.**
ConvexAnalysisAndDuality is active on main. Its 1.4 states Farkas' lemma and names Gordan's
alternative for a finite family (Tau Ceti `TauCeti.exists_forall_dual_pos_iff`); nothing on main
or in an open pull request states the convex-set form (searched; ParetoEfficiencyAndScalarization
#4756 runs the argument inline in the routes of its 2.2 and 2.3, for upper images only). The two
open pull requests that change ConvexAnalysisAndDuality (#5447, a pin bump; #7833, adding 3.9) do
not touch Layer 1.
- **A1, ConvexAnalysisAndDuality Layer 1, a new section after 1.4 (recommended id 1.5,
  "Alternatives for convex sets").** For ι finite and nonempty and `⟨p, x⟩ = Σ_i p_i x_i`:
  - (1) if a convex `s ⊆ ℝ^ι` has no point with all coordinates `< 0`, some probability vector p
    on ι has `⟨p, x⟩ ≥ 0` for all `x ∈ s`;
  - (2) if a compact convex `K ⊆ ℝ^ι` has no point with all coordinates `≤ 0`, some probability
    vector p has `⟨p, x⟩ > 0` for all `x ∈ K`.

  Routes as filed (Needs of filed §16): (1) through `geometric_hahn_banach_open` with the open
  negative orthant, (2) through `geometric_hahn_banach_compact_closed` with the closed one; both
  routes were checked for this triage. The filed Check (`s = {(−1, 0)}`) stays. The classification
  stays: (1) on the image of a linear map gives Gordan's alternative as 1.4 names it, and (2) is
  its strict form.
- **Filed §16 becomes a citation of A1 (1), not a second statement.** It keeps its filed number,
  because Part II cites §16, and records the library's term (Inv/Game/Sep.lean, frequencies). Its
  *Needs:* line cites A1.
- **(2) has a consumer.** The filing says no route of this roadmap uses (2). SimultaneousNearMinimizers
  (#41572, its §11) does use it, through "SimultaneousFeasibilityOfPrices §16, statement (2)".
  The library's counterpart is EllipticRank/Particle/Separate.lean (orthant, through Mathlib
  `geometric_hahn_banach_closed_compact`). The design's report records that SimultaneousNearMinimizers
  should cite A1 (2) directly.
- *Staging.* At the design stage A1 is a planned gap unit (a `gaps` entry). On *Needs:* lines it is
  cited in the layer form `ConvexAnalysisAndDuality Layer 1 (convex sets and cones)`, elsewhere by
  its exact id. The addition files come at the package stage.

**G5. Generality: counting with a finite alphabet per colour (a new final target).** The filed
§1(a)–(b) uses one modulus m for every colour: every signal group is `(slots → ℤ/m)` in disguise.
M2 Definition 9.8 (p. 237) allows, for each type of wire, a finite module over a finite commutative
ring. The counting argument of §1(b) does not use the ring at all. By principle 3 the general
statement becomes a final target beside the filed one, which stays as filed. It is FT2 below, a
new clause §1(f). The design may keep the filed grid as the carrier of all other sections; it is
not asked to restate Layers 2–5 over per-colour alphabets.

**G6. Generic finite sums and averages are Mathlib's.** §8(c) (bounds of a sum by `#ι·r`) and
§17(b) (bounds and products of averages, averages of points of a convex set) are cited from Mathlib
(`Finset.sum_le_card_nsmul`, `Finset.abs_sum_le_sum_abs`, `Finset.abs_expect_le`,
`Finset.expect_product`, `Convex.sum_mem` and the telescoping sums) wherever Mathlib states them.
Only their slot-list forms are stated here, each with the Mathlib lemma it reduces to.

**G7. Checks the design adds.**
- *A scale exists* (§5): `J = l = 2^30`, `L = l^32`, `G = L^32`, `M = G^64 = 2^1966080`, `B = 1`.
  Then `10^6 ≤ J ≤ l`, `l^32 ≤ L`, `L^32 ≤ G`, `G^64 ≤ M ≤ 2^J` (as `1966080 ≤ 2^30`) and
  `1 ≤ B ≤ l`. Negative control: `J = l = 10^6` admits no scale, since then
  `M ≥ G^64 ≥ l^65536 > 2^J`.
- *Counting* (§1(b), FT2): `α` with two slots of colour c and `β` with one: no injective Hom, as
  `m^2 > m`; the flip of two slots of the same colour is an isomorphism with equal volumes.
- *Separation*: the filed Check of §16 goes with A1.
- *Rounding* (§17(d)(ii)): two trades with weights `(1/3, 2/3)` and `T = 3`: multiplicities
  `(1, 2)`, total `3 ∈ [T, 2T]`.

**G8. One direction of supply, and the family paragraph.**
- Part I takes nothing from Parts II–IV, from SimultaneousArithmeticRealization or from the later
  parts of ActivationOfProjectedProducts.
- Forward pointers stay in prose (Summary, §13, "Downstream consumers"), by title and filed number,
  never on a *Needs:* line: §5 (the working scales of Part II §§2–17), §13 (Part II §§7(e), 17(d),
  17(e); Part III §6; Part IV §20), §20 (Part III §13(c)–(d), the counterpart of the triangle
  inequality).
- §13 recalls the inventory theorem *without a status*, with M2's form and the differences as
  filed. It is not a target of Part I and has no declaration in Part I's `Suggested.lean`.
- The §20 comparison with Shannon entropy is stated as mathematics (for independent X, Y with
  finitely many values in an abelian group and a homomorphism φ,
  `H(φ(X)) + H(Y) ≤ H(φ(Y)) + H(X − Y)`, and `2H(X − Y) − H(X) − H(Y) ≥ 0`), citing
  EntropyAndSourceCoding 1.1. It names PressureLawsAndTaggedPacketsPartV's planned addition only in
  prose. If a gate refuses that name, the mathematics stays and the name goes.

**G9. Statuses as filed.** Definitions in §§1–7, 11, 12, 14, 15, 17(a), (c) and 20(a); T1 for
§1(b), §2, §5(b), §§8–10, §11(d), §14(c)–(d), §15, §16 (as a citation of A1, which is T1 from
Mathlib), §17, §§18–20 and the new FT2. Every T1 route is written in the README, from Mathlib, the
cited sections and earlier sections. Each inequality among the scales that a route uses is written
out, since the library's tactic (Inv/Pay.lean, Inv/Grains.lean) displays none.

**G10. Presentation and locators.**
- The README presents the theory in its own organisation, layers named by their mathematics, and
  does not describe itself as a restatement of the manuscript or the library.
- *Manuscript.* Cited by printed number and page, never by lines of `build/main.tex`. The filing's
  LaTeX locators convert as follows (printed page numbers equal page positions; checked):

  | Filed | M2 |
  | --- | --- |
  | l.14241 | Definition 8.3, p. 168 |
  | l.20017, l.20051 | Section 9.2 and Definition 9.8, p. 237 |
  | l.20065, l.20088 | Theorem 9.9 and Definition 9.11, p. 238 |
  | l.20137–20236 | conditions Q1–Q7 and H1–H5, pp. 238–239 |
  | l.20237–20420 | the hypotheses on successive tests, pp. 240–241 |
  | l.20351 | the score bound for several demands on one input, p. 241 |
  | l.20422, l.20461 | Section 9.3 and Definition 9.17, p. 242 |
  | l.20493 | Definition 9.18, p. 243 |
  | l.20747, l.20794 | Definition 9.20 with (9.1), and Definition 9.21, p. 246 |
  | l.20829, l.20841 | (9.2) and Definition 9.22, p. 247 |
  | l.20895 | Definition 9.23 and the proof of (9.2), p. 248 |

- *Library.* *Source:* lines give the path and the declaration names (unbackticked, so that no
  check takes them for pinned names). The filed line ranges were checked at commit 25d68c0 and
  match (Inv/Theorem.lean 14–20, Inv/Bank.lean 37–149 with Bank at 132, Inv/Contract.lean 23–186,
  Gems/Shape.lean 15–248, Gems/Catalog.lean from 15, Gems/Laws.lean 15–43, Gems/Token.lean 12–181,
  Inv/Game/Sep.lean 12–64, Inv/Game/Excess.lean 16–104, Inv/BookReduction.lean 15–130,
  Inv/Wallet.lean 18–170, Inv/API/Same.lean 14–128, Inv/Price/Marginal.lean 22–66,
  Inv/Price/Discrepancy.lean 18–75). The design may keep them beside the names.

## Final targets

Notation as filed: `ex(d, f)` the test with one exact read of f at depth d; a mode is `none`
(cold) or a place; `Σ_l f` sums over the slots of a slot list; `A ~ B` is Same (§9(b)); `slack(v) =
1/M + v/G`, `fee(v) = dust + v/G^64`, `T = M^J`, `H = M^(J^4)`. Library paths are under
`lean/OAI/NumberTheory/EllipticRank` (OAI26lib, commit 25d68c0). No target involves a number field.

**Definitions** (filed §§1(a), (c)–(e), 2(a)–(c), 3, 4, 5(a), 6, 7, 11(a)–(c), 12(a)–(e), 14(a)–(b),
15, 17(a), (c), 20(a)): grids, shapes, labels, Hom and Iso, standard shapes, products, volume,
codes; slot lists, contexts, renamings, clocks, queries, tables, `ent`, `rate`; catalogues, bundle
shapes and lots; tokens, forks, depth, Fits, the token catalogue and `offer`; reindexings,
Invariant, LocalCore, Local; blocks, bundles, full, diff, proj, rebate, minusK, minusI; scales;
rolls, coupons, padding, `ask`, palettes; good tokens and lots, menus, extras, Clamp, Blanket,
Prices, Cut, trades and payoffs, Honest, Cap, joints, Adds, tickets, the contract of (P, E);
stamps, ports, masks, wallets, bills, `needs` and Has, Move, Mint, warm-ups, quotes; blueprints,
loss, fines, Production, Execution, Sound, the wallet bank; cabinets, books, Quoted, Solved;
probes, atoms; debt and excess; baskets, plays, threats; `delta` and `risk`. Locators: the
*Source:* lines of the filed sections. M2 counterparts: Definitions 9.8, 9.11, 9.17, 9.18,
9.20–9.23 and the conditions of Theorem 9.9 (pp. 237–248), with the differences of filed §13.

**FT1. Shapes and counting** (filed §1(a)–(b); T1). Every shape is isomorphic to its code;
volume is nonnegative and additive on products and indexed products; a colour-preserving bijection
of slots gives an isomorphism and equal volumes. An injective Hom from α to β has, for each colour,
at most as many slots of that colour in α as in β; isomorphic shapes therefore have a
colour-preserving bijection of slots and equal volumes. Locators: Gems/Shape.lean (codeIso,
vol_prod, vol_pi, iso, card_le, relabel_of_iso, vol_eq_of_iso); Mathlib `Nat.card_fun`,
`Equiv.ofFiberEquiv`. M2 counterpart: Definition 9.8 (p. 237).

**FT2 (new, G5). Counting with a finite alphabet per colour** (new clause §1(f); T1). Let C be a
finite set of colours and, for each colour c, `A_c` a finite abelian group with at least two
elements. For a finite set S with a colouring, put `Sig(S) = Π_(s∈S) A_(colour s)`, and let `e_c`
keep the coordinates of colour c and set the others to 0. If `F : Sig(S) → Sig(S′)` is injective
and `F ∘ e_c = e_c ∘ F` for every c (no additivity is needed), then S has at most as many slots of
colour c as S′, for every c; if F is bijective, S and S′ have a colour-preserving bijection, hence
equal volumes for any masses. Route: F maps the image of `e_c`, of size `|A_c|^a`, injectively into
that of `e_c` on S′, of size `|A_c|^b`, and `|A_c| ≥ 2`; for a bijection apply this to F and
`F⁻¹` and choose bijections colour by colour (`Equiv.ofFiberEquiv`). FT1's counting is the case
`A_c = ℤ/m`, where 𝕜-linearity gives `F ∘ e_c = e_c ∘ F` (the indicator of c acts as `e_c`). M2
counterpart: Definition 9.8 (p. 237), which allows a finite module over a finite commutative ring
for each type.

**FT3. Tokens** (filed §2; T1). The map from tokens to keys or (fork, child) is a bijection, so
`child(f, b) = child(f′, b′)` forces `f = f′`, `b = b′`, and no child is a seed; induction and
recursion on tokens. `vol(bundle of f) = vol(K) + vol(I)`, at least the volume of each child, and
`Fits_m(t)` gives `vol(t) ≤ m`. Locator: Gems/Token.lean. M2 counterpart: expression trees,
Definition 9.11 (p. 238).

**FT4. The tower of scales** (filed §5(b); T1), with the Check of G7. Locators: Inv/Scale.lean,
Inv/Spacing.lean.

**FT5. Bookkeeping** (filed §§8–10; T1).
- Slot lists, bags, `dot` and sums, with G6 (§8); good tokens, lots and trades are bounded as in
  §8(d).
- Reindexings; Same blocks, an equivalence compatible with ⊔, Π and renamings, preserving the cost
  of an Invariant table; the commutative monoid of piles; taps; the blocks of bundles; rewiring (§9).
- Tapes and scenes; the order facts of §10(b); stitching and unmixing (§10(c)); fares under
  LocalCore (§10(d)); data processing (§10(e)); clamps (§10(f)).
- Locators: the *Source:* lines of §§8–10 (Inv/API, Inv/Price/Marginal.lean). M2 counterpart of
  §10(e): (9.2) (p. 247), stated there for sums with a translator.

**FT6. Availability** (filed §11(d); T1). The calculus of `needs` and Has, native and supplied
ports. Locators: Inv/Wallet.lean, Inv/API/WalletSlots.lean.

**FT7. Reduction to books** (filed §14(c)–(d); T1). Every good token of depth ≤ d lies in a
downward-closed set of at most `(M^2)^d` good tokens; every set of at most T good tokens lies in a
cabinet; if every book is Solved(E), the contract of (P, E) holds. Locators: Inv/Filing.lean,
Inv/BookReduction.lean.

**FT8. Probes and atoms** (filed §15; T1). Locators: Inv/Probe.lean, Inv/Atom.lean.

**FT9. Separation from the open negative orthant** (filed §16): the citation of A1 (1) (G4).
Library: Inv/Game/Sep.lean (frequencies).

**FT10. The threat of an unsolved book** (filed §17; T1).
- (a) The bounds under Blanket and Cap, `excess ≥ −M^30`.
- (b) Blending: every law passes to convex combinations of (p, h), and excess is affine.
- (c) Baskets and plays.
- (d) If the book is not Solved(E): (i) weights on its trades with nonnegative weighted excess
  for all Quoted p and Cap h, by A1 (1); (ii) a multiset of between T and 2T trades with total
  excess at least `−M^32`; (iii) a play that is a threat.
- Locators: Inv/Game/{Excess, Basket, Play, Draft}.lean, Inv/Quote/{Mix, Convex, Expect}.lean.
  M2 counterpart: Definitions 9.17–9.18 (pp. 242–243), where a minimax theorem and Farkas' lemma
  take the place of A1 and the rounding.

**FT11. Prices at a sound wallet** (filed §18; T1). Cold subadditivity and the comparison
principle, starts, taps and marginal bounds, nonnegativity and additivity of werr, toll, bill and
we. Locators: Inv/Price/{Bounds, Blank, Marginal, Rate}.lean. M2 counterparts: the upper bound of
(9.1), Definitions 9.21–9.22 (pp. 246–247).

**FT12. Substitution** (filed §19; T1). Exchange, contamination with its projection bound, fog,
and the two bounds on asks. Locators: Inv/Price/{Exchange, Fog, BatchAsk, Discrepancy}.lean. M2
counterpart: the comparison after Definition 9.23 and the projection bound after the proof of
(9.2) (p. 248).

**FT13. Discrepancy and risk** (filed §20(b)–(d); T1). `delta ≥ 0`, symmetric, and above
`diff − wr y + we y`; the rebate bound `rebate(B, y) ≤ rebate(B, x) + l^2·delta(x, y)`; subadditivity
of `delta` and `risk` over fusions; and, for any wallets, Execution gives
`delta_w′(one(s, K × I), k ⊔ i) ≤ delta_w(a, b) + (risk_w(b, k, i) − 2·proj_alt(b)) +
G^2·(we a + we b + we(k ⊔ i) + fee(vol(K × I)))`. The route of §20(d) was checked for this triage:
the difference of the two sides is at least `(G^2 − 2G)·we a + (G^2 − 2G + 10)·we b +
(G^2 − 2G − 10)·(we k + we i) + (G^2 − 12G)·fee ≥ 0`, as `G ≥ 12`. Locators:
Inv/Price/{Discrepancy, Risk}.lean. M2 counterpart: Definition 9.23 (p. 248), with the comparisons
of filed §20, *Classification* (G8).

**A1 (the addition of G4).** ConvexAnalysisAndDuality 1.5 (recommended id), statements (1) and (2)
with their routes and Check, T1 from Mathlib.

**Not targets.** §13 (the inventory theorem recalled, G8) and the comparisons of §§12, 13 and 20
with M2, one line per difference, by printed number.

## Suppliers

In merge order (merge-order/ORDER.txt). Part I comes after all of them.

- **PressureLawsAndTaggedPackets** (Part I; pull request #7656; merge order line 61): 1.6 (G2).
- **PressureLawsAndTaggedPacketsPartIV** (design #42520, available; **not in the merge order**):
  §1(o), the order on tests (its triage, G9).
- **ActivationOfProjectedProducts** (design #42699, available; **not in the merge order**):
  filed §3(d), stitching; filed §1(a) named in the Scope paragraph only.
- **On main:** ConvexAnalysisAndDuality 1.4, with A1 planned here (G4); EntropyAndSourceCoding
  1.1 and DiscreteTimeFinance 1.4, comparisons only.
- **Comparison only, not a supplier:** PressureLawsAndTaggedPacketsPartV (design #42579), its
  planned addition to EntropyAndSourceCoding (G8).
- **Mathlib:** the names listed under Scope, checked at the pin. **Tau Ceti:**
  `TauCeti.exists_forall_dual_pos_iff` (Gordan's theorem, `Geometry/Convex/Cone/Alternative.lean`),
  named in A1's classification.

## Consumers

- **The family.** SimultaneousFeasibilityOfPricesPartII–PartIV (#41541–#41543), by filed section
  (G1). Part II's inventory theorem stands on §§7, 12, 14 and 17; Part IV's bank on §§4–5 and
  11–12.
- **SimultaneousArithmeticRealization I–V** (#41546, #41548–#41551): shapes, tokens, scales, coupons,
  palettes and the contract; Part V composes the inventory theorem with the bank of a ready
  expedition.
- **GlobalAndLocalRegisters I, III, IV, V** (#41566, #41568, #41569, #41571),
  **InterpolationAtRetainedPlaces I–III** (#41808–#41810) and **VerticalFluxReductionPartII**
  (#42192): the vocabulary of Layers 1–2 and Same blocks.
- **SimultaneousNearMinimizers** (#41572): A1 (2) (G4).
- **ConvexAnalysisAndDuality** gains A1; ParetoEfficiencyAndScalarization (#4756) is a likely
  citer of A1 for the separations in its 2.2–2.3.
- **The source's end goals**, named in the filing's "why" only: ZerosOfEllipticLFunctions,
  RankAndOrderOfVanishing and TateShafarevichFiniteness (open pull requests). None of them cites
  this part.

## Sources

- **OAI26TSF (M2).** OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over
  number fields*, OpenAI Math Release preprint, December 19, 2026 edition.
  - Where: repository openai/math at commit 25d68c0, `paper.pdf` in the preprint's folder.
  - Licence: Apache-2.0; licence class author-page; certified in `sources.toml` (same key as the
    ActivationOfProjectedProducts manifest). Machine-written and not refereed.
  - Locators checked in the PDF text, printed pages equal to page positions: Definition 8.3
    (p. 168); Section 9.2 and Definition 9.8 (p. 237); Theorem 9.9 and Definition 9.11 (p. 238);
    Q1–Q7, H1–H5 (pp. 238–239); hypotheses on successive tests (p. 240); score bound for several
    demands (p. 241); Section 9.3, Definition 9.17 (p. 242); Definition 9.18 (p. 243);
    Definitions 9.20–9.21 with (9.1) (p. 246); (9.2), Definition 9.22 (p. 247); Definition 9.23
    and the proof of (9.2) (p. 248); the conclusion of the proof of Theorem 9.9 (pp. 259–260).
- **OAI26lib.** The formal library in the same repository at 25d68c0. Apache-2.0; author-page;
  certified (same key as the ActivationOfProjectedProducts manifest). Read through the sources
  service: Inv/{Theorem, Bank, Contract, Wallet, BookReduction}.lean, Inv/Game/{Sep, Excess}.lean,
  Inv/Price/{Discrepancy, Marginal}.lean, Inv/API/Same.lean, Gems/{Shape, Catalog, Laws,
  Token}.lean, Apex/Bank/API.lean (the homonym) and Particle/Separate.lean (A1 (2)). The design
  reads the other files of the *Source:* lines at the same commit.
- **The tree.** The roadmaps under Suppliers, read on main or at the heads named.
- No book or paper is needed. No references request was filed: every text was readable.

## Risks

- **R1. Sequencing.** PL-IV (#42520) and ActivationOfProjectedProducts (#42699) are designs,
  neither claimed, ordered nor in a content pull request. Citations of such roadmaps are refused.
  This design waits until both are accepted and ordered, then maps G2's citations to their README
  ids. Re-planning the order on tests or stitching here is not an option.
- **R2. The order facts.** The facts of G2's third row are planned as PL-IV §1(o) by PL-IV's
  triage only. If PL-IV's design does not state them, they have no owner; the design reports it to
  PL-IV and does not state them here.
- **R3. The scope of stitching.** APP filed §3(d) defines stitching inside "a context of the flow of
  a kit". Stitching is a relation on tests on any type, and this roadmap needs it on the symbol
  spaces of its contexts, whose alphabets are arbitrary (G3). If APP's README states it only for
  kit contexts, the design asks APP for the general statement and does not restate it.
- **R4. The acceptance test.** PL's `Suggested.lean` declares tests, flows and the flow laws not
  statable at the pins. Every table, law, contract, wallet, book and price lemma here is over tests.
  Priority for `Suggested.lean`:
  1. FT1–FT2 (shapes over `ZMod`, per-colour counting), FT3 (tokens, an inductive type) and FT4
     (scales), which need no tests;
  2. FT7's counting of tokens into cabinets, and the rounding step of FT10(d)(ii) as a statement
     about weights on a finite set;
  3. optionally, the test-dependent targets over a locally defined structure whose fields are the
     order facts of PL 1.6 and PL-IV §1(o) and stitching (`Prop` fields only, no sorry'd data, no
     `set_option`), a more general statement of the same calculus.

  What remains is recorded as not statable, as PL does. A1 is stated in ConvexAnalysisAndDuality's
  `Suggested.lean` when the addition lands, not here.
- **R5. Unrefereed source.** Everything rests on a machine-written, unrefereed manuscript and
  library, consulted as text; nothing was built. The routes were checked by hand for this triage
  where noted (§§14(c)–(d), 16, 17(d), 20(b), 20(d)). The rest are checked by the design.
- **R6. Citers already use filed numbers** (G1). Renumbering without the Conventions table would
  leave seventeen triages citing ids that do not exist.
- **R7. Size.** Twenty sections with a large vocabulary. §§8–10 may stay as compact as filed
  ("each statement is T1 by unfolding definitions"), with the routes the filing writes.
- **R8. A1 at the design stage.** A1 is a planned addition to an active roadmap on main. The
  section gate applies no addition, so its exact id may read UNRESOLVED at the package stage until
  the unit lands. The layer form on *Needs:* lines (G4) is the arrangement accepted designs use.
