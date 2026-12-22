# FIX-RT-ArithmeticTensorProductFormulaPartIII~2

This repairs red-team round 2 (passes a and b) on `packages/ArithmeticTensorProductFormulaPartIII`. Both passes accept. Between them they list no finding (no R or F item). Pass a has one small correction. Pass b has one small correction and two format notes. The items do not overlap. Each one gets a section below, although only a disputed item strictly needs one.

## RT-ArithmeticTensorProductFormulaPartIII~2a/C01 (small correction) — applied

Change in 1.1, "The extended family": the algebraic closure of K_v carries "its spectral norm … extends that of K_v". It now carries the spectral norm over K_v with the normalised |·|_v of the first bullet, whose norm extends |·|_v. Over Mathlib's completion (norm |·|_v^(d_v)) this is the 1/d_v power of the spectral norm. A new Check adds 1 + i and √2 over ℚ₂(i).

Evidence. Mathlib's norm on the completion at a finite place is `adicAbv` (`NumberField.FinitePlace.norm_embedding`, Mathlib/NumberTheory/NumberField/Completion/FinitePlace.lean:192). Its base is N(v), so it equals |·|_v^(d_v). `spectralNorm_extends` (Mathlib/Analysis/Normed/Unbundled/SpectralNorm.lean:567) extends whatever norm K carries. So for v above 2 in ℚ(i), Mathlib's spectral norm gives 1/2 at 1 + i, while a coefficient field needs 2^(−1/2).

The library (OAI26lib, `big` in HeckeWeil/T/Defs.lean, OAI26lib lines 256–269) takes the spectral norm over its own `v.place.Completion`. That norm satisfies `Place.norm_algebraMap`, so it is normalised. The repair therefore makes the README agree with the library.

The filed §1(a) says "an algebraic closure of K_v with its spectral norm". Read with K_v normalised, as a coefficient field must be, it means the same: no departure.

## RT-ArithmeticTensorProductFormulaPartIII~2b/C01 (small correction) — applied

Change in the 6.3 Check *The plane*. Old: "this is the square-device part of ArithmeticTensorPricesPartII §9.0(b), for each minimal element". New: §9.0(b) "states square devices for one dual-test price with Euclidean wires, which its route takes minimal (its route steps 3 and 5); (iii) gives them to each minimal element."

Evidence, at the open head of ArithmeticTensorPricesPartII (README §9.0):
- (b) is an existence statement: "there are a dual-test price H on ℝ² over K … which has square devices".
- Route step 3 picks a minimal H by Zorn's lemma, and step 5 builds the devices for that H.

The statement (b) does not say minimal; only its route does. So I made the reviewer's suggested wording a little more exact.

Same pattern: the other §9.0 citations are 5.1, its Check, 5.3, its Check, and the 6.3 route paragraph. Each matches its use: definitions, (c), and route steps 3 and 5. No other change.

## RT-ArithmeticTensorProductFormulaPartIII~2b/N01 (format note) — applied differently

Each use the reviewer named is a real prerequisite of a statement or route, apart from the 9.1 Check. So I added the sections to the *Needs:* lines and the matching Dependencies sentences, rather than calling the uses remarks.
- 1.3: the *Needs:* line gains §1.4. The definition (d) cites the compact space of 1.4, and the claim "Clause 5 follows from clause 1 and 1.4" is proved from it.
- 1.4: the *Needs:* line gains §§1.1 and 3.1.
  - 3.1 is needed because the books clause ("the same holds for books that obey the rules") is a result: 9.2(iii) uses it for compactness.
  - 1.1 is needed, by the same pattern, because "In particular … the tariff of a coefficient field" uses 1.1.
- 9.1: the use of 3.3 is in a Check, which is not a need. No change.

Repairing the pattern: I scanned every section mechanically for own ids used outside the *Needs:* line, and found four more in statements or routes.
- 3.3 uses "the unit of 1.4" in its route: +§1.4.
- 14.1 uses "an anchor (4.2)" in its statement: +§4.2.
- 15.1 has thermal families (1.3) in its statement: +§1.3, as the filed §15 Needs "§§1, 2, 7, 14" has.
- 16.1 compares with "the anchor of 7.2": +§7.2.

The other ids the scan found are not needs:
- uses in Checks: 4.2 (1.4), 9.2 (3.3), 15.1 (2.1);
- forward pointers: 1.3(e) → 15.2, 2.1 → 15.3, 15.3 → 16.1;
- 7.2's sentence on the library's call of 5.2, which reaches 7.2 through 5.3.

No cycle: `gate --sections` reports 0 findings (below).

## RT-ArithmeticTensorProductFormulaPartIII~2b/N02 (format note) — applied

Change in 4.1(a). Old: "Replacing e by 2 multiplies every rate by ln 2 and gives the same predicate." New: "With 2 in place of e the predicate is the same: a rate a′ in base 2 is the rate a′·ln 2 in base e, since 2^(n·a′) = e^(n·a′·ln 2), and the sign of Σ_(v∈s) n_v·a_v does not change."

Same pattern, checked and left as they are, because they already read in one direction:
- 7.2's Check "−1 bit … is −ln 2 nats";
- 7.2's route "a_v = b_v/(t·ln 2)", the base-2 rate of the library's natural-log bound;
- 16.2's Check *Units*.

## Checks

**Elaboration.** `lake env lean packages/ArithmeticTensorProductFormulaPartIII/Suggested.lean`, run from the content checkout, exits 0 with no error. It prints four warnings, one "declaration uses `sorry`" for each theorem, at lines 264, 286, 494 and 509. `Suggested.lean` is unchanged in this round.

**`#check` pass.** No declaration changed, so the 43 elaborated types are those of the worker's signature list. I compared them again with the README statements I touched. None of the changes is in a statement that `Suggested.lean` carries: the extended family, the 6.3 Check, the base-2 sentence and the *Needs:* lines have no Lean counterpart. No binder is affected.

**Dependency check** (`gate --depcheck … --movable`):

```
depcheck: 74 roadmaps, 265 edges, 0 problem(s)
```

There is no UPWARD or CYCLE line.

**Section check** (`gate --sections`):

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PlanarPricesInPositiveCharacteristic (#7654 at 36ed10d)
sections: 0 finding(s) against 7638f847f8c5 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Citations** (`roadmaps resolve`): it lists only this package's own additions, PadicFunctionalAnalysis §1.5 and ConvexAnalysisAndDuality §3.9. Lean names found nowhere: none.

**Additions.** `additions.json`, `additions/` and `design/plan.json` are unchanged.

**Gate failures listed in the brief.** None.

### Supplier citations of the changed text

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.3 (Check) | ArithmeticTensorPricesPartII §9.0 | yes (open head) | yes, as now worded | (b) states existence for one price; route steps 3 and 5 make it minimal and give its devices |
| 1.1 | Mathlib `NumberField.FinitePlace.norm_embedding`, `spectralNorm.nontriviallyNormedField`, `spectralNorm_extends`, `isNonarchimedean_spectralNorm` | yes (pin) | yes | FinitePlace.lean:192; SpectralNorm.lean:567, 639, 768 |

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 extended family, normalised spectral norm | ℚ(i), v above 2 (ramified, d_v = 2), at 1 + i | Mathlib's spectral norm: 1/2; normalised: (1/2)^(1/2) ≈ 0.707107 = \|1 + i\|_v, since (1 + i)² = 2i and \|2\|_v = 1/2 | repaired | 1.1 text and new Check |
| same, outside K_v | √2 over ℚ₂(i); it is not in ℚ₂(i), since −2 is not a square in ℚ₂ | spectral value of X² − 2 is \|2\|^(1/2): normalised (1/2)^(1/2) = 2^(−1/2), Mathlib (1/4)^(1/2) = 1/2 = (2^(−1/2))² | the d_v-th power, as claimed | new Check |
| same, d_v = 1 | K = ℚ at p = 5; ℚ(i) at v above 5 (split) | N(v) = 5, so adicAbv(5) = 1/5 = \|5\|_5, and the 1/d_v power is the identity | the two norms agree, as they should | none |
| same, inert | ℚ(i) at v above 3 (d_v = 2) | adicAbv(3) = N(v)^(−1) = 1/9; normalised 1/3 = \|3\|_3 | consistent | none |
| "the spectral norm of a power is the power of the spectral norm" | monic f of degree n, coefficients a_i | spectral value max_i ‖a_i‖^(1/(n−i)); for ‖·‖^r it is max_i (‖a_i‖^(1/(n−i)))^r = (max …)^r, since x ↦ x^r is increasing | true | none |
| "a positive power of an ultrametric absolute value is one" | r = 1/2 | \|x + y\|^r ≤ max(\|x\|, \|y\|)^r = max(\|x\|^r, \|y\|^r); multiplicativity is kept; nontrivial, since \|p\|^r < 1 | true | none |
| 6.3 Check | §9.0(b) at the head; E = ℝ² | (b): ∃ one H with square devices; steps 3 and 5 make it minimal and give it devices; (iii): every minimal element | the old Check overstated (b) | reworded |
| 4.1 base-2 sentence | a′ = −1 bit; a = 1 nat | 2^(−n) = e^(−n·0.693147), so base-e rate −0.693147 = a′·ln 2; e^n = 2^(n·1.442695), so base-2 rate 1/ln 2 ≈ 1.442695, not ln 2 ≈ 0.693147 (the misreading of the old text). The 7.2 Check (−1 bit = −ln 2 nats) and ArithmeticTensorPricesPartII §9.0's "−1 nat is −1.443 bits" agree | sign kept since ln 2 > 0 | reworded |
| *Needs:* additions | DFS over own edges: 1.3→1.4; 1.4→{1.1, 3.1}; 3.3→1.4; 14.1→4.2→4.1→1.1; 15.1→1.3; 16.1→7.2 | 1.1 and 3.1 need only Part I; 1.4 does not need 1.3 or 3.3; 4.2 does not need 14.1; 7.2 does not need 16.1 | no cycle (gate: 0 findings) | added |

## Filed text

| filed section | where | status |
|---|---|---|
| §1 (coefficient fields, compatible prices, thermal families) | 1.1, 1.3, 1.4 | reworded: the spectral norm of the extended family is now over the normalised K_v, which is the filed "algebraic closure of K_v with its spectral norm" with K_v a coefficient field (a/C01); a Check added; the 1.3 and 1.4 *Needs:* lines gain §1.4 and §§1.1, 3.1 (b/N01) |
| §3 (books and the recognition of the direct-sum law) | 3.3 | same: its *Needs:* line gains §1.4 (b/N01 pattern) |
| §4 (the adelic height inequality; anchors) | 4.1 | same: the filed "replacing e by 2 gives the same predicate" is kept; only the README's added clause about rates is made exact (b/N02) |
| §6 (minimal flats over a number field) | 6.3 | same: a Check's comparison with a supplier reworded (b/C01) |
| §14 (thermal families from an anchor) | 14.1 | same: its *Needs:* line gains §4.2 (b/N01 pattern) |
| §15 (the arithmetic statements given flats) | 15.1 | same: its *Needs:* line gains §1.3, within the filed "§§1, 2, 7, 14" (b/N01 pattern) |
| §16 (what the manuscripts state) | 16.1 | same: its *Needs:* line gains §7.2 (b/N01 pattern) |

## Beyond the filed text

- The Check "*The extended family is normalised too*" in 1.1, and the sentence in 1.1 that realises the normalised spectral norm through Mathlib's completion.
- The own-section needs §1.4 (in 1.3 and 3.3), §§1.1, 3.1 (in 1.4), §4.2 (in 14.1) and §7.2 (in 16.1). The filed Needs lists of §§1, 3, 14 and 16 do not name them. They are prerequisites the statements and routes already use.

## For the maintainer

- No name that other roadmaps cite changed, and no Lean name changed. The supplier additions are untouched.
- The Mathlib normalisation in a/C01 holds for any later part that takes the extended family over Mathlib's completion: `spectralNorm_extends` extends `adicAbv` = |·|_v^(d_v), not |·|_v.
- Ownership against open pull requests: no new object was introduced, so no new ownership question arises. The overlap report lists no open pull request that changes this roadmap.
