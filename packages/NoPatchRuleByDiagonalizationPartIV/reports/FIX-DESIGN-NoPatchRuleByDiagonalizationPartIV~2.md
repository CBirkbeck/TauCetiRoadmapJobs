# FIX-DESIGN-NoPatchRuleByDiagonalizationPartIV~2

Repair of the review REV-DESIGN-NoPatchRuleByDiagonalizationPartIV (head 45e6cc4). There are two findings, F01 and F02, and one small correction, C01. The only file changed is `packages/NoPatchRuleByDiagonalizationPartIV/design/README.md`; `plan.json` and `sources.toml` are unchanged.

## F01 (P2) — disputed

The bare form (`NoPatchRuleByDiagonalization 1.4`, with the full name repeated before every id) stays on the 16 *Needs:* lines and in the 6 Dependencies paragraphs. Prose keeps its `§`.

Evidence:

1. **The signed form fails the gate now.** I first applied the repair as asked. The section check of this brief then printed 18 lines `UNRESOLVED: …: NoPatchRuleByDiagonalization §1.4: no roadmap has that name`, plus §3.1, §3.2, §3.4, §2.1 and §1.3, on README lines 41, 106, 196, 221, 243, 256, 401, 422, 454, 486 (2), 539, 597 (2), 612, 634, 747 and 769. The brief makes each of these a defect of the README. The base is a board package (REV-PKG stage), neither on main nor in an open pull request, so no signed citation of it can resolve yet.
2. **The misreading the finding predicts does not happen once the base is in the tree.** To test this, I made a throwaway clone of the content checkout (main 9339924) and added:
   - the base's accepted design README as `TauCetiRoadmap/NoPatchRuleByDiagonalization/README.md`;
   - BooleanCircuitsAndBitArithmetic (#7729 at 65baa15) and ArithmeticTensorPricesPartII (#6991 at 571f6d5);
   - this README, once in the bare form and once in the signed form.

   Then I ran the content repository's own `.github/scripts/check_sections.py --roadmap NoPatchRuleByDiagonalizationPartIV` and read `gen_goals.Closure(...).stated_edges` for every unit of this roadmap. The results:
   - Both forms: `0 CYCLE, 0 UNRESOLVED, 0 HELD, 0 NO-NEEDS, 0 UNSECTIONED, 0 SLUG`.
   - Both forms give 116 stated edges, and the two edge lists are identical (empty diff).
   - Both forms include all 18 edges to the base, e.g. `PartIV.1.1 -> NoPatchRuleByDiagonalization.1.4`, `PartIV.4.6 -> …3.1`, `PartIV.6.3 -> …3.2` and `…3.4`, `PartIV.6.5 -> …2.1`, `PartIV.8.1 -> …1.3`.
   - The bare form has no false internal edge. 1.1's only edges go to BooleanCircuitsAndBitArithmetic 1.5 and the base's 1.4, not to this roadmap's 1.4, so the cycle 1.1 → 1.4 → 1.3 → 1.1 does not arise. 6.5's only edge goes to the base's 2.1, and 8.1's only edge to the base's 1.3.

   The tools read an id written directly after the roadmap's full name as that roadmap's. The case the brief warns about is a further id with no sign of its own in a list after one opener (`OtherRoadmap 1.3, 7.1`). This README never writes that: every id has its own copy of the name before it.
3. The sign check (`signs --names ORDER.txt`) gives `0 problem(s)` for both forms.

So the bare form has the same edges as the signed form once the base is readable, and it is the only form that passes the section check while the base is a board package. When this roadmap is ported and the base can be read, the signs can be restored with no change of edges.

## F02 (P2) — applied differently

The finding is right that both comparisons were imprecise: "the two's-complement encoding on n + 2 bits" can be read as BooleanCircuitsAndBitArithmetic §7.2's third bullet, whose test is the constant 1. But its suggested text is false. "BooleanCircuitsAndBitArithmetic states no test for this subset" does not hold, because §7.2's fourth bullet, at the head 65baa15 that the review itself read, states the test for {z : |z| ≤ 2^n} on n + 2 bits. Its Check says that for n = 0 that test rejects only (0, 1), of toInt −2.

The changes:

- **3.4.** Old: "The tests here are the validity tests of the numeral encoding and of the two's-complement encoding on n + 2 bits of BooleanCircuitsAndBitArithmetic §7.2". New: the test for {0, …, m − 1} is that of its numeral encoding. The signed test is that of its two's-complement encoding of {z : |z| ≤ 2^n} on n + 2 bits, which accepts 2^(n+1) + 1 of the 2^(n+2) words. Its encoding of [−2^(n+1), 2^(n+1)) uses every word, and its test is the constant 1.
- **2.1** (the same imprecision, repaired too). Old: "the two's-complement encoding of … §7.2 with §4.2". New: "the two's-complement encoding of {z : |z| ≤ 2^n} on n + 2 bits of BooleanCircuitsAndBitArithmetic §§4.2 and 7.2", the restriction of its encoding of [−2^(n+1), 2^(n+1)).

No other comparison in the README has this defect. The pattern search covered:

- 1.8's comparison with BooleanCircuitsAndBitArithmetic §7.1 (lookup);
- 2.1's numeral, product, option and sum comparisons with §§7.2–7.3, which already note the payload of at least one bit;
- 3.3's comparisons with §§5.3–5.5;
- the list of comparisons under Scope.

I re-read each of these against the head.

## Small corrections

- **C01 (applied).** 2.3 now says, after its bullets, that the first three hold by unfolding the definitions. The code bits of the identity are the inputs, at cost 0. Those of a map into c∘f are those of its composite with f. Those of a map into a product or a family are those of its components. The content of 2.3 lies in the bullet on options and sums. Checked at OAI26lib:
  - `Codec.Easy.id` is `Bit.src c` (D/DSL.lean, OAI26lib line 403);
  - `easy_restrict_iff`, `easy_equiv_iff` and `easy_subtype_iff` are `Iff.rfl` (D/DSLLogic.lean, lines 490–497 of the worker's extraction);
  - `easy_prod_iff` and `easy_pi_iff` split the index set (lines 530–537 and 577–579);
  - `Easy.some` needs a tactic proof (line 614).

  No bullet was removed, and `Suggested.lean` does not exist at the design stage.

## Questions for the author (no finding; nothing changed)

- **6.5 and NoPatchRuleByDiagonalizationPartII.** The board recorded this roadmap as the owner. 6.5 already says that Part II cites it, and Part II has no design yet.
- **The base's §1.4 mentions "sorting" for Part IV.** That text is in the NoPatchRuleByDiagonalization package and cannot be edited from here. The one-word correction (sorting is Part V's) is for that package's next round.
- **D/DSLRealize.lean hypotheses.** This round did not reopen them. They are stated in 5.3 and 6.2 as in the filed text, and no finding concerns them.

## Checks

The dependency check on the final README:

```
candidate: NoPatchRuleByDiagonalizationPartIV is not in the merge order yet; checked as if placed after BooleanCircuitsAndBitArithmetic (the intake inserts it when its design is accepted)
depcheck: 72 roadmaps, 254 edges, 0 problem(s)
```

No UPWARD or CYCLE line. One earlier run in this job, with the signed form, printed `73 roadmaps, 264 edges`. Back-to-back reruns of the signed and the bare form from the same path both print `72 roadmaps, 254 edges`, so the count does not depend on the form.

The section check on the final README:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: BooleanCircuitsAndBitArithmetic (#7729 at 65baa15); ArithmeticTensorPricesPartII (#6991 at 571f6d5)
sections: 0 finding(s) against 9339924243d6 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

The sign check: `signs: 0 problem(s)`.

`Suggested.lean`: none at the design stage, so there was no elaboration to run.

## Adversarial pass (changed text)

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 2.1 Comparison: the signed presentation is BCBA §7.2's encoding of {\|z\| ≤ 2^n} on n + 2 bits | n = 0, 1, 2; z = 1, −1 at n = 0; bit order | codes / words: 3/4, 5/8, 9/16; BCBA's [−2^(n+1), 2^(n+1)) encoding: 4/4, 8/8, 16/16. z = −1 ↦ 11, toInt(1,1) = 3 − 4 = −1; z = 1 ↦ 10, toInt(1,0) = 1; BCBA's (1,0,0) has num 1, so least significant bit first on both sides | holds | sentence made precise |
| 3.4 Comparison: numeral test | m = 5 (w = 3), m = 1 (w = 0), m = 0 | m = 5: Σu_i2^i < 5 and [num u < 5] accept the same 5 of 8 words; m = 1: the empty word, no gate (N = 2^w); m = 0: both tests constant 0 (the image is empty; BCBA's bound needs N ≥ 1, the test itself does not) | holds | reworded |
| 3.4 Comparison: signed test | n = 0…5 | accepted 3, 5, 9, 17, 33, 65 = 2^(n+1) + 1 of 4…128, as in 3.4's Check; n = 0: both reject only 01 (toInt −2), BCBA §7.2 Check | holds | reworded |
| 3.4 Comparison: the third bullet's test is constant | w = n + 2 = 2 | BCBA's [−2, 2) encoding uses all 4 words; 01 ↦ −2 is a code there and not here | the distinction is stated | added |
| 2.3 clause (C01) | identity; c∘f; product; family; option | `Bit.src`; `Iff.rfl` ×3; index split I ⊔ J; Σ-index split; `Easy.some` by tactic | the first three by unfolding, the fourth not | clause added |
| Needs lines, bare against signed (F01) | clone of main 9339924 plus the base, BCBA and ATP II, check_sections and Closure edges | 116 = 116 edges, empty diff; 18 edges to the base; 0 edges PartIV.1.1→1.4, 6.5→2.1, 8.1→1.3 | bare form loses nothing | reverted to bare |

## Filed text

| Filed section | Where in the roadmap | Status |
| --- | --- | --- |
| §2(a) (its comparison with BCBA §7(b)(ii) and §4(b)) | 2.1 Comparison | reworded: names BooleanCircuitsAndBitArithmetic §7.2's encoding of {z : \|z\| ≤ 2^n} on n + 2 bits, as the filed reference to a single item of BCBA §7(b) did |
| §2(c) | 2.3 | same; a sentence added saying which bullets hold by unfolding (C01) |
| §3 Route (the comparison of (d) with BCBA §7(b)(i), (ii)) | 3.4 Comparison | reworded: the two encodings named precisely; no filed statement changed |

## Beyond the filed text

- 2.3: the sentence on which bullets hold by unfolding the definitions.
- 3.4: the contrast with BooleanCircuitsAndBitArithmetic §7.2's encoding of [−2^(n+1), 2^(n+1)), whose test is constant.

## Doubts about the filed text

None new.

## For the maintainer

- **F01 may come back.** The bare form is safe at both stages (the clone test above). The signed form must wait until NoPatchRuleByDiagonalization can be read on main or in an open pull request. The port should restore the signs then.
- **No names changed.** No id, heading or name that other roadmaps cite changed, and no supplier addition was made or changed. The plan's `grids-are-panels` stays as it was: it is answered by this roadmap's own 6.5.
- Ownership against open pull requests: unchanged from the design. No new construction was added.

## Suspicious text

None. The review contains no instruction addressed to the reader beyond its findings.
