# Triage report: TARGET-NoPatchRuleByDiagonalizationPartIV (#40748)

Verdict: **part-ii**, name NoPatchRuleByDiagonalizationPartIV, base NoPatchRuleByDiagonalization. The binding decisions (C1–C8, G1–G4) are in `packages/NoPatchRuleByDiagonalizationPartIV/target.md`.

## What was searched

- **The filed text**, `packages/NoPatchRuleByDiagonalizationPartIV/filed.md`, read whole: §§1–8, the Checks, the Needs and Source lines, and the form fields.
- **The base.**
  - Part I's design README at the head of its round-3 repair (`packages/NoPatchRuleByDiagonalization/design/README.md` on the branch of DESIGN-NoPatchRuleByDiagonalization, round 3), read in full for Layers 1–3, with its triage `target.md` and its review of round 2.
  - Part I's 1.4 defines the bit language and assigns its calculus to Part IV.
- **Supplier BooleanCircuitsAndBitArithmetic.**
  - Its `target.md` (change 2: the pairwise form owned as §3(e)).
  - Its design README, read for Layers 1, 3, 4, 5, 6, 7, the Downstream consumers and Scope and ownership.
  - Its package review: needs_changes.
  - Its merge-order position, 541.
- **Open targets and designs on the board, compared by object.**
  - The issue texts of Parts II, III, V, VI, VII, VIII, IX and X of this family and of ArithmeticTensorProductFormulaPartIV, read on the board (read only). The citations of "Part IV §" in each were counted, and Part II §7 was read.
  - The board's one-line statements of every other open target and design.
- **Roadmaps on main and at every open head**, with `roadmaps grep` for each of these:
  - slab; grid realization;
  - pairwise agree / agrees pairwise / pairwise form; helper column/word;
  - emitted / emission;
  - the Lean module names DSLLift, DSLGrid, DSLRealize, DSLArithmetic, DSLLogic, SoupCalculus, BoundCore;
  - derivable with width; two's complement;
  - order of monomials / dominance test; gate equations.

  ArithmeticTensorPricesPartII and PlanarPricesInPositiveCharacteristic were read at their heads with `roadmaps show` and searched for slabs, derivability, emissions and graded arithmetic.
- **Merge order.** Positions:
  - ArithmeticTensorPricesPartII 517;
  - PlanarPricesInPositiveCharacteristic 520;
  - BooleanCircuitsAndBitArithmetic 541, the last line.

  Neither Part I nor any other part of this family is in it yet.
- **Pinned libraries.**
  - Batteries: `Int.testBit` and `Int.ofBits` (`Batteries/Data/Int.lean`), `Nat.ofBits` (`Batteries/Data/Nat/Basic.lean`).
  - Mathlib: `Nat.clog` (`Mathlib/Data/Nat/Log.lean`).
  - Tau Ceti: `TauCeti.ComparatorNetwork` and algebraic circuits; no Boolean circuits, derivations or presentations.
- **The Lean source, through the sources service, at openai/math commit 25d68c0.**
  - This commit is the merge of the December 19, 2026 update, checked against the repository's commit list.
  - DSL.lean is in the package manifest as `OAI26lib`.
  - DSLLogic, DSLArithmetic, SoupFast, SoupCalculus, DSLGrid, DSLLift, BoundCore, Bound and Scale are in a scratch manifest.
  - The service refused the raw file of DSLRealize.lean as "not a document"; it was read from its GitHub page at the same commit.

## What was found

1. **Nothing outside this family owns the target.** No roadmap on main or in an open pull request states a slab theorem, grid realisations, pairwise lifting with helper columns, emissions or their calculus, or an order of monomials in scale quantities.
   - ArithmeticTensorPricesPartII §8.1 defines derivability, presentations, fastness, soups and slabs, and has no calculus.
   - PlanarPricesInPositiveCharacteristic §2.2(f) states graded arithmetic as a class. Part IX writes its route on this part's §3.
2. **Part I assigns the calculus here.** Part I's design 1.4 ends with the pointer that the calculus of the formats is written by Part IV. Its other sections own what this part only uses:
   - panels for every b (2.1);
   - local rules with integer weights (3.2);
   - slabs (3.4);
   - looms (3.5).

   But 1.4 also proves part of what the filing restates:
   - monotonicity in w, k and A of derivability, easiness, emission and fastness;
   - cost 0 for A and the constants;
   - the zero emission at cost 0;
   - the word presentation fast at #I.

   That is decision C2.
3. **The filing's Part I locators are stale.** The filing cites Part I as §2 (scales), §3 (bit language), §4(c) (panels), §5 (soups), §6(a) (local rules), §7(e) (slabs), §8 (looms) and §10(b) (graded arithmetic). Part I's design has 1.3, 1.4, 2.1, 3.1, 3.2, 3.4, 3.5 and 4.1. The table is in target.md.
4. **BCBA owns the pairwise form, and has renumbered.**
   - Its triage (change 2) took "the addition to §3" of this filing as its own §3(e); the design numbers it 3.5, with route and Checks.
   - Its Downstream consumers name this roadmap for Layers 1 and 3–7 and 3.5.
   - Its design renumbered §1(c) … §7(b) into 1.1–10.4; the table is in target.md.
   - So the addition is dropped here, and §7(b) is derived from BCBA 3.5 (C1).
5. **BCBA's option and sum codes differ from the filing's (C4).**
   - BCBA 7.3 codes Y ∪ {⊥} as (0, e(y)) with ⊥ ↦ (1, 0, …, 0), and the disjoint union by a tag bit on 1 + max(w, w′) bits.
   - The filing (and the Lean: `Codec.option`, `Codec.sum`) puts flag 1 on Y, sends ⊥ to the zero word, and codes a sum on 2 + len c + len d bits.
   - BCBA 7.3 itself says its bounds hold for the Lean's codes. So the filed identification "are the fixed-width encodings of BCBA §7(b)" is wrong for options and sums and becomes a comparison.
6. **Sibling parts consume this one.**
   - Part V (#40750) cites §§1(c), 2(a)–(b), 3(c), 4(a), 7(c)–(d), 8(a).
   - Part IX (#40917) cites §§2(b), 3(c), 3(e), 4, 4(b), 6(d), 8(a)–(b).
   - Part X (#40922) cites §§1(h), 2(a)–(b), 3(c)–(d), 4(b), 4(e)–(f), 6(d), 7(d), 8(b).
   - Parts II, III, VI, VII and VIII cite nothing of it. Part II §7 (grids G(n, m) are panels) is a supplier of §6(c).
7. **ArithmeticTensorProductFormulaPartIV (#40862)** states circuits for the language of HeckeWeil/Flats/Wire (binary steps with moves). It says in its text that this part and Part V "restate another development of the collection; nothing here uses them". It is a different object, so there is no merge; target.md Risks 5 records it.
8. **The Lean locators agree in substance at commit 25d68c0.** Witnesses, in the worker's extractions:
   - `OAI26lib` (DSL.lean): `Makes` at line 52, `Codec` 67, `Easy` 91, `Fast` 95, the constructions `word` … `signed` 101–191, `weaken` 236, `trans` 270, `union` 278.
   - DSLGrid.lean: `Codec.Fast.slab` at lines 351–355. It concludes a slab `Small ((b+k+6)^4) (w+10)` whose value is the sum over a of wt a where lab a = x, as filed §6(d).
   - DSLLift.lean:
     - `JointPairs` at 139–140 (for all i, j some t with R t agreeing at i and j);
     - `lift` at 205–208, with hypotheses `max 4 w ≤ q` and `Nonempty (c.idx ⊕ Fin k)`, as filed §7(b);
     - `realize` at 274–277, with `0 < k`, as §7(c);
     - `count_eq` at 238 ((len c + k)²) and `width` at 241 (clog + 2q).
   - BoundCore.lean: `G` at 17–22, `dom` at 25–33 (the five cases of §8(a) with `horizon`), `v_eq` at 46, `lt_of_dom` at 74. The filed ranges 13–29 and 37–43 are loose (C6).
   - Scale.lean: `horizon` = 10^5000 at 37; the scale fields `far_large`, `T_large` and `T_small` at 44–46; `B_far_lt_N` at 106.
   - SoupCalculus.lean: `neg` at 103–104 ((k + 2)(k + 3)), `bound_two` at 119, `eval` at 127, `test_zero` at 142.
   - DSLArithmetic.lean: `Low.mul` at 158–159 (k + l + 3n²), the bounded `mul` at 226–228 ((n + 2)(k + l + 3(n + 2))), `fast_fin` at 497 (3(clog + 3)), `fast_signed` at 548 (7n + 37).
   - DSLRealize (GitHub page): `WirePlan`, `trace_iff`, `Makes.realize_from`, `Makes.realize`, `realize`, `realize_easy`, `RealizationLoom` and `Codec.Fast.loom` are all present. The page's line numbers are not file lines, so the filed lines of this file are unchecked.
9. **Hand checks** of filed claims; all hold:
   - The signed test at n = 0: num ≤ 1 accepts 00 and 10; complement num < 1 accepts 11; 01 (value −2) fails; 3 = 2^1 + 1 codes.
   - The sum of two one-point sets is fast at 3(0 + 0) + 5 = 5.
   - Σ_(j≤n) 3j = 3n(n + 1)/2 ≤ 3n² for n ≥ 1.
   - A word of r + 5 bits gives at most 2^(r+5) words, and width r + 6 ≤ w + 10 since r ≤ w + 4.
   - k·2^k ≤ 2^(2k).
   - (n + 3)(k + l + 3) for x < y on n + 3 digits.
   - The five cases of §8(a) under h < T, T^h ≤ B, B^h ≤ N, which gives the general form G1. A scale satisfies these with B = B(1), since B(1)^h = B(h) ≤ B(f) < N.
10. **Part I's pointer names sorting for Part IV.** Part I's design 1.4 lists "sorting" among Part IV's calculus. The filing has none, and Part V's title is "sorting on the hypercube" (C8; a correction for Part I's design, not for this one).

## Why this verdict

- **Not a duplicate.** No roadmap, pull request, package or library owns the calculus, the slab theorem, pairwise lifting with permissions, or the order of monomials.
- **Part II, not a new design.** The target continues Part I in the direction Part I set: Part I defines the language and points here for its calculus. Base is Part I, as for the other later parts of a family on the board.
- **Not a merge.**
  - Parts V, IX and X consume it.
  - Part I's overlap is a few monotonicity facts and presentations, settled by citation (C2).
  - BCBA's overlap, the pairwise form, is settled by BCBA's ownership (C1).
  - ArithmeticTensorProductFormulaPartIV is another language.
  - No open target or design plans these objects.
- **Generality.**
  - The monomial order is stated in a general tower form beside the filed scale form (G1).
  - Every other statement is already for every width and every presented set (G2).
  - The weight bound of the slab theorem is forced by smallness (G3).

## Sources and requests

- One work is cited: `OAI26lib`. It reuses Part I's key and is certified (author-page, the publisher's repository, Apache-2.0), with `sources check` reporting 0 problems.
- No book or paper is cited, and no text is missing, so no `needs-references.toml` is written.

## Suspicious text

None. The filed text, the issue texts and the Lean files contain no instruction addressed to the reader.
