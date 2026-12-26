# FIX-DESIGN-ObstructionToMixing~2: repair of the design review

One review, REV-DESIGN-ObstructionToMixing (head 6eb895b): two findings (F01, F02, both P2), two small corrections (C01, C02), no format notes. Files changed: `packages/ObstructionToMixing/design/README.md`, `packages/ObstructionToMixing/design/plan.json` (one Check text), `packages/ObstructionToMixing/sources.toml` (one locator). The review's section for the human reviewers (the licence of openai/math) lists no finding, and nothing was changed for it.

## F01 (P2) — disputed

The bare form `HyperfiniteLengthCategoriesPartIII 3.9` stays on the *Needs:* lines and in the Dependencies paragraphs, and so does the Conventions item at line 39. Restoring the signs would not put these suppliers into the section graph. It would replace a check with 0 findings by one with 40 blocking findings. The bare form already records every edge that the signed form would.

Evidence:

- **The suppliers are board designs only.** HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII and HyperfiniteLengthCategoriesPartIII are accepted board designs (`packages/HyperfiniteLengthCategories*/design/README.md`; ORDER lines 528, 526 and 529). They are not on content main (2fbaa0e). `roadmaps list` shows no open roadmap pull request for them, and the job's list of open pull requests does not name them.
- **Signed copy.** I signed all 80 length-category ids on the *Needs:* lines and in the Dependencies paragraphs of a scratch copy (`HyperfiniteLengthCategories §2.4`, …) and ran the section check on it. Result: `sections: 40 finding(s)`, every one of them `UNRESOLVED: … no roadmap has that name`. The first is line 93, `HyperfiniteLengthCategoriesPartIII §0.21`; others are at line 357, `HyperfiniteLengthCategories §2.4` and `§2.5`. This brief counts every such line as a defect of the README. The review does call the missing readability a checker limitation, and that is true, but signing does not work around it: it turns the limitation into blocking findings.
- **No edge is lost (clone test).**
  - Setup: a scratch shared clone of content main (2fbaa0e). It holds the three accepted length-category designs, and ContinuousRankLatticesAndFiltrationsPartIII and ActivationOfProjectedProductsPartII at their pull-request heads (#7443, #8982). I added this README there as `TauCetiRoadmap/ObstructionToMixing/README.md` and read the stated edges with the repository's own graph builder (`gen_goals.GoalTree`, `Closure.stated_edges`).
  - Result: the bare README and the signed copy give identical lists, 134 stated edges each (`diff` empty) and 0 unresolved. 40 of those edges go to the length-category designs, for example 0.29 → HyperfiniteLengthCategoriesPartIII 0.21 and 2.10 → HyperfiniteLengthCategories 2.5 and 4.10.
  - A third copy has every length-category id deleted. Its other 94 edges are exactly the non-length-category edges of the bare README. So no bare id is read as this roadmap's own, including 2.8, 3.13 and 3.14, which are also sections of this roadmap.
- **Dependency check.** The bare and the signed form give the same result when run back to back: `depcheck: 140 roadmaps, 696 edges, 0 problem(s)`. Both place the roadmap after ActivationOfProjectedProductsPartII, which comes after all three length-category roadmaps in the order.

The section numbers and the mathematical owners are as the review asks, and they are unchanged. The signs go back once the three designs can be read on main or in an open roadmap pull request (at the package or the port).

## F02 (P2) — applied

The 1.5 Locators line said "a power of √d·PQ, of ε and of BR with exponent p + 2", which attaches the exponent p + 2 to BR. It now reads: the mass of a lane is a constant times `(√d·PQ)^(−p−2)·ε^g·(BR)^d`, p = d + g; BR enters with exponent d and the radius with exponent −(p + 2); the exponents d of B and d + 8 of P in the price are these at six tag coordinates, p + 2 = d + 8.

Evidence for the change:

- OAI26TSF §12.4.2, p. 342 (worker extraction, OAI26TSF lines 17023–17033) has exactly this formula.
- The filed §5 Source line has the same formula. The design's rewording had moved the exponent, so the change brings 1.5 back to the filed text.
- I kept the factor ε^g, which the review's suggested wording leaves out. The other wording differences from the review's text are only of form.

**Same pattern elsewhere.** The 3.15 Locators line writes the row count as J = ⌈I(1 + t)^(p+2)/(1 − u)^d⌉: the P-ratio has exponent p + 2 and the B-ratio exponent d. This agrees with the corrected 1.5 and with OAI26TSF p. 343 (line 17101), so it was left unchanged. No other line of the README or the plan compares these exponents.

## Small corrections

- **C01, applied.** The spectator paragraph runs over two pages:
  - It begins on p. 342 (OAI26TSF line 17038).
  - Its conclusion, the drop jh/2 + o(h) with j = 3, is on p. 343 (lines 17064 and 17079–17082).
  - The 1.6 Locators now cite pp. 342–343. The OAI26TSF entry of `## References` and the manifest locator in `sources.toml` now give that paragraph as pp. 342–343. The widths paragraph and Definition 12.14 stay at p. 342.
  - Pattern check: the remaining "p. 342" citations (1.5 mass formula; 5.25 Definition 12.14) are correct (lines 17007 and 17027–17033).
- **C02, applied.** The 2.12 Check "(a) for one subobject" now says that (a) with #ι = 1 reads r − e ≤ dim D. It adds that the hypotheses give the stronger bound r ≤ D(X, Y) ≤ dim X ≤ dim D, and the witness: at r = e = dim D = 1, 0 ≤ 1 and 1 ≤ 1. The same Check in plan.json (test "one subobject" of 2.12(a)) was reworded the same way. The n = 1 Check of 0.29 already reads r ≤ v(D) − v(⊥), which is correct for its first form n·r − C(n, 2)·e, so it is unchanged.

## Adversarial pass on the changed text

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.5 comparison with the lane mass | BR = 2, d = 2, g = 6 (p = 8) | width factor (BR)^d = 4; with the old exponent p + 2, 2^10 = 1024; radius exponent p + 2 = 10 = d + 8 | the corrected exponents match the price B^d/P^(d+8) at g = 6 | F02 text |
| 1.5 against 3.15 | J = ⌈I(1 + t)^(p+2)/(1 − u)^d⌉ with 1 + t = P′/P, 1 − u = B′/B | the P-ratio enters at power p + 2 and the B-ratio at power d, which are the exponents of (√d·PQ)^(−p−2) and (BR)^d | consistent | none |
| 1.5 against the filed §5 Source line | filed formula c_p(√d·PQ)^(−p−2)ε^g(BR)^d | same factors and exponents as the new text | consistent | none |
| 1.6 locator | page markers of the extraction around the paragraph | paragraph starts on p. 342 (line 17038); running head "343" at line 17064; jh/2 + o(h) and j = 3 at lines 17079–17082 | pp. 342–343 | C01 |
| 2.12(a), #ι = 1 | r = e = dim D = 1; V one-dimensional, X = D = V, Y = ⊥ | weak form 1·(1 − 1·1) = 0 ≤ 1; D(X, Y) = 1 − 0 = 1 = r ≤ dim D = 1 | both hold; the second is the stronger one | C02 |
| 0.29, n = 1 (same object) | v = dim, v(⊥) = 0 | first form 1·r − 0·e = r ≤ dim D | agrees with the new 2.12 Check | none |

## Checks

Dependency check, on the final README:

    candidate: ObstructionToMixing is not in the merge order yet; checked as if placed after ActivationOfProjectedProductsPartII (the intake inserts it when its design is accepted)
    depcheck: 140 roadmaps, 696 edges, 0 problem(s)

No UPWARD and no CYCLE line. An earlier run of the same command on the same README and the same content main printed `138 roadmaps, 693 edges, 0 problem(s)`. The count of roadmaps varied between runs (133 to 140) with no change on my side, and every run reported 0 problems.

Section check, on the final README:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ContinuousRankLatticesAndFiltrationsPartIII (#7443 at 941929c); ActivationOfProjectedProductsPartII (#8982 at 63c359e)
    sections: 0 finding(s) against 2fbaa0e8bd10 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

`sources check` on `sources.toml`: 0 problems. `plan.json` parses as JSON.

There are no gate failures listed for this round. `Suggested.lean` is not a deliverable of the design stage, so no Lean was elaborated.

## For the maintainer

- No section id, clause or name that other roadmaps cite has changed.
- The two gap entries (0.28 and 0.29, both planned in this roadmap) are unchanged.
- No new source; no `needs-references.toml`.
- Ownership against open pull requests was not re-checked, because this round adds no construction.
- The length-category citations should be signed once HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII and HyperfiniteLengthCategoriesPartIII are on main or in open roadmap pull requests.
- The review contained no instruction to the worker; nothing was quoted as suspicious.

## Beyond the filed text

Nothing new this round. The reworded 2.12 Check is one the design had added.

## Doubts about the filed text

None.

## Filed text

| Filed section | Where | Status |
| --- | --- | --- |
| §5 | 1.5 | reworded. The manuscript comparison again carries the filed exponents, (√d·PQ)^(−p−2)·ε^g·(BR)^d; the design's rewording had moved p + 2 onto BR (F02). |
| §6 | 1.6 | reworded. The manuscript locator is now pp. 342–343 (C01); the filed text gives a line of build/main.tex, not a page. |
| §12 | 2.12 | reworded. The statements are unchanged; only the design's one-index Check was reworded (C02). |
