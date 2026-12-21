# FIX-PKG-EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII~2: repair report

The review `REV-PKG-EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII` raises one finding (F01, P2) and one small correction (C01). Its body also refers to F01 as "R01" in places. Both are applied. Only `packages/EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII/README.md` changed, in four lines. `Suggested.lean`, `metadata.toml`, `sources.toml`, `design/plan.json` and `additions.json` are untouched, and there are no files under `additions/`.

## F01 (P2) — applied

The finding is correct. The third step of 17.2's route applies EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII §13.4 as a proof input. That is the only step that turns 𝒮 into a field count. The section's *Needs:* line did not list it, so a scheduler reading that line alone could reach 17.2 before §13.4.

Changes:
- README line 338 (17.2 *Needs:*): `…; ArithmeticStatisticsPartV §3.9; Mathlib …` → `…; ArithmeticStatisticsPartV §3.9; EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII 13.4; Mathlib …`.
- README line 383 (Layer 17 *Dependencies*): "…and ArithmeticStatisticsPartV §3.9, with Mathlib, and its route applies the count of …PartII §13.4" → "…, ArithmeticStatisticsPartV §3.9 and EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII 13.4, with Mathlib".
- README line 595 (`### From TauCetiRoadmap.EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII`, §13.4 entry): it now gives §13.4's hypotheses (a, n ≥ 1, real X ≥ 1) and says how 17.2 applies it.

**Verification against the supplier.** EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII exists only as an accepted design on the board (`packages/EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII/design/README.md`). It is listed before this roadmap in `merge-order/ORDER.txt` (line 134 against line 317). Its §13.4 ("(d) Malle's upper bound with an explicit constant") assumes 𝒮. It states: for all naturals d, a, n with a, n ≥ 1 and every real X ≥ 1, at most A(d, n)·X^(1/a + 1/n) embedded fields of degree at most d with abs(disc K) ≤ X satisfy Ind(a).

17.2 applies it with:
- d = n, the degree of the transitive group G;
- a = ind(G), which is at least 1 because `malleIndex G` is the infimum of `permIndex` over the non-identity elements of G, a nonempty set since G ≠ ⊥, and a non-identity permutation has index at least 1;
- n′ ≥ 1 in place of n, and X = x ≥ 1.

The fields counted by Z(ℚ, G; x) have degree n, have abs(disc K) ≤ x, and satisfy Ind(ind(G)) by 16.2. So they form a subset of the set §13.4 bounds. The hypotheses cover the use.

Part II names Part III only among its consumers (its design README, lines 740–741 and 761), so the edge makes no cycle.

**Pattern search.** Every mention of the second part was read (`grep "second part\|PartII §"`). Only 17.2's route applies a Part II theorem as a proof input. The other mentions are comparisons with explicit formulas written out, or quotations:
- 14.2(a)/(c), and the Checks of 14.1 and 14.2: §10.1;
- 15.2's Checks and 15.3's closing paragraph: §§13.1 and 13.3;
- the remark of 17.1: §§12.2, 12.3 and 13.6;
- 17.3's "Hence" clause: §13.6;
- 18.1's consequence: §§13.1–13.4;
- 18.6(i): §13.5, with B written out;
- the Checks of 17.2 and 18.2–18.6, and the worked examples: §§8.3, 9.1, 13.2–13.5.

Their proofs need only the explicit formulas they write, so no other *Needs:* line changes.

**Form of the citation (a departure from the sign rule, recorded).** The section check reads this README against content main alone. Part II is on neither main nor an open pull request. So both new citations use the bare form `EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII 13.4`, with the full name and one id, on the *Needs:* line and in the Dependencies paragraph. Prose (the route, line 333) keeps `§13.4`.

Measured on scratch copies:
- the signed form on the *Needs:* line gives `UNRESOLVED: …README.md:338: EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII §13.4: no roadmap has that name`;
- the bare form on that line also gives the same `UNRESOLVED` while the Dependencies paragraph keeps a signed occurrence;
- the bare form in both places gives 0 findings.

The worker's dependency reader (`depgraph.supplier_edges`, run against the merge order) now assigns line 338 to the Part II edge: lines [338, 383, 590] against [383, 590] before. All other supplier edges are identical, and `sign_problems` is `[]`. Restore the `§` signs once Part II reaches main.

## Small correction C01 — applied

README line 564 (`## Scope and ownership`): "It does not plan: the proof of 𝒮; any statement over a base field other than ℚ; …" → "…; counting and torsion statements over a base field other than ℚ; …".

The correction is true. 14.1 and 14.2(a)–(c) are stated for an arbitrary extension L/K of number fields, the Lean theorem `log_rootDiscr_le_add_mul_sum_log_absNorm_add_sum_log` carries general `K`, and the Conventions already say "Layer 14 holds for every extension of number fields". The other places that mention a base field were checked:
- Conventions "Generality";
- 18.2 and 18.6, which specialise AnalyticNumberTheoryPartII §5.7 "at the base ℚ";
- the Check of 15.2 on the finiteness theorems "over any base field".

None of them conflicts with the new wording. Every counting and torsion statement here (Layers 15, 17 and 18) is over ℚ.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 17.2 *Needs:* now includes Part II §13.4 at (d, a, n) = (n, ind(G), n′) | G = C₃ ⊂ S₃, n′ = 2; G = S₃, n′ = 1; G = ⊥ (excluded); n ≤ 1 | C₃: ind = 2, §13.4 gives A(3, 2)·x^(1/2 + 1/2) = A(3, 2)·x, as in Layer 17's Examples. S₃: ind = 1 (a transposition), §13.4 at a = 1 is §13.3, A(3, 1)·x². G = ⊥: `malleIndex` = sInf ∅ = 0, which would break a ≥ 1, but it is excluded by `G ≠ ⊥`. n ≤ 1: Perm(Fin n) is trivial, so no G ≠ ⊥ exists. | hypotheses of §13.4 (a, n′ ≥ 1, X ≥ 1) covered in every admissible case | citation added |
| x = 1 boundary of 17.2 through §13.4 | n = 2, 3 | a field of degree ≥ 2 has abs(disc) ≥ 3 (Mathlib `NumberField.abs_discr_gt_two`), so Z(ℚ, G; 1) = 0 ≤ A(n, n′)·1 | consistent | none |
| §13.4 contract entry (line 595) | a = 1; a ≥ d ≥ 2 | a = 1: X^(1 + 1/n) is §13.3's exponent. a ≥ d ≥ 2: only ℚ satisfies Ind(a) (base §1.1), so the count is 1 ≤ A(d, n)·X^(1/a + 1/n) for X ≥ 1 | entry matches the design text | hypotheses written out |
| Scope sentence (line 564) | 14.1 at ℚ(ζ₈)/ℚ(i); 18.2 at the base ℚ | 14.1 relative example: 2.25·log 2 ≥ log 4, over the base ℚ(i). 18.2 counts over ℚ only | the old wording excluded 14.1; the new wording excludes only the counts | wording corrected |

## Checks

- **Elaboration.** `lake env lean packages/EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII/Suggested.lean`, run from the content checkout, exits 0 with exactly seven warnings, `declaration uses 'sorry'`, at lines 238, 255, 272, 303, 340, 352 and 366. No `TauCeti.*` object file was missing.
- **Signatures.** I put `#check @…` for all 32 declarations in one scratch copy and elaborated it once: exit 0, the same seven warnings, no errors. `Suggested.lean` did not change, and no elaborated type changed. 17.2's theorem `malleCount_le_fieldCountConstant_mul_rpow` keeps:
  - `ShortTangentStatement`;
  - `[IsAlgClosed A]` and `[CharZero A]`;
  - `MulAction.IsPretransitive ↥G (Fin n)` and `G ≠ ⊥`;
  - `1 ≤ n'` and `1 ≤ x`.

  These are exactly the hypotheses the §13.4 instance needs.
- **Dependency check** (`gate --depcheck … --movable`), verbatim: `depcheck: 55 roadmaps, 193 edges, 0 problem(s)`. There is no UPWARD or CYCLE line.
- **Section check** (`gate --sections`), verbatim: `sections: 0 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- **Citations** (`roadmaps resolve`): one lead, unchanged from before, at line 53: `EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII §10.1` is in prose. Part II is an accepted board design earlier in the merge order, and its §10.1 is at its design README line 429. No Lean name is unresolved.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 17.2 | EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII §13.4 | accepted design only (`packages/EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII/design/README.md`, §13.4), earlier in the merge order | yes | given 𝒮, a, n ≥ 1, X ≥ 1: at most A(d, n)·X^(1/a + 1/n) fields of degree ≤ d with abs(disc) ≤ X satisfying Ind(a); used at d = n, a = ind(G) ≥ 1, n′ |

## Ownership and gate failures

- No target, definition or construction was added, so no ownership question arises.
- No notion moved down.
- No gate failures were listed for this round.

## For the maintainer

- **Restore the signs when Part II lands.** 17.2's *Needs:* line and the Layer 17 Dependencies paragraph cite EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII in the bare form `… 13.4`. Once that roadmap reaches main, restore the `§`. If its numbering changes when it is packaged, this citation and the prose citations of its §§8.3, 9.1, 10.1, 12.2, 12.3 and 13.1–13.6 follow it.
- **No names changed.** No name that other roadmaps cite changed, and no section id changed.
- **No suspicious instructions.** The review text held none.
