# FIX-RT-NoPatchRuleByDiagonalization~2: repair of red-team round 2

Reviews: RT-NoPatchRuleByDiagonalization~2a (accepted; notes N01, N02) and RT-NoPatchRuleByDiagonalization~2b (needs_changes; finding F01, notes N01, N02). One finding, four format notes. The two reviews raise no overlapping item. Files changed: `packages/NoPatchRuleByDiagonalization/README.md` and `packages/NoPatchRuleByDiagonalization/Suggested.lean` (docstrings only). `additions.json` stays `{"additions": []}`; `design/plan.json`, `metadata.toml` and `sources.toml` are unchanged.

## RT-NoPatchRuleByDiagonalization~2b/F01 (P2) — applied

Old (Scope and ownership, the paragraph after the ownership lists): "runs a different diagonal argument in its §16, "A diagonal argument on the external wires": against a largest dimension of a spectral flat over a finite field, it builds two tensors on the same external wire ends, … a grid of copies of a universal weighted RAM computation …". New: the sentence rewritten in the roadmap's own words, every fact kept.

New text: "The manuscript OAI26 gives a diagonal argument of another kind in its §16 (p. 77). Supposing that the spectral flats over a finite field have bounded dimension, it compares two tensors with one set of external legs: that of an exact network made of many copies of one weighted run of a universal machine, attached to the legs as a controller program a prescribes, and that of a network in which groups of these copies are replaced by a smaller approximating network; a is selected only after that network is fixed, and the comparison gives Z(a) = Ẑ(a) + I, the first tensor exceeding the second by the identity on the legs. No statement here rests on it."

Evidence that the finding holds: I read OAI26 §16 in its opening paragraphs (printed pp. 77–78; OAI26 lines 3578–3594). The three runs the review names are there word for word: "largest dimension of a spectral flat over a finite field" (line 3579), "two tensors on the same external wire ends" (line 3580) and "copies of a universal weighted RAM computation" (line 3583). The old sentence also followed the source's order of points.

The new sentence, checked clause by clause against the source:
- "bounded dimension": the source supposes that k is the largest dimension (line 3579). Such a largest value exists exactly when the dimensions are bounded.
- "one set of external legs": two tensors on the same wire ends (line 3580).
- "copies of one weighted run of a universal machine": a tick is a universal weighted RAM computation (lines 3583–3584). My first draft said "machine step", which was wrong, since a tick is a whole computation with a time budget (line 3608). I corrected it before submitting.
- "attached … as a controller program a prescribes": line 3584.
- "groups … replaced by a smaller approximating network": X stands for a group of ticks (lines 3587–3589).
- "a is selected only after that network is fixed": "chosen last" and "With X fixed" (line 3591).
- "Z(a) = Ẑ(a) + I … by the identity": the through identity I (lines 3581, 3594).

I compared the new sentence with OAI26 lines 3578–3594 by word n-grams. The longest shared runs are three words: "over a finite" and "a diagonal argument". The section's title is no longer quoted in the sentence; References still gives it as the locator.

Pattern: this text appears nowhere else in the README or in `Suggested.lean`. The References entry for OAI26 keeps the title and p. 77 as a locator and copies no passage. The other sentence of the paragraph, on the two further write-ups, quotes only their titles and stays as it was.

## RT-NoPatchRuleByDiagonalization~2b/N01 (note) — applied differently

Applied for 1.2, not for 1.1 and 5.1.

- 1.2 (applied). The definition paragraph claims that nearness *is* the ε-nearness modulo 2 of ArithmeticTensorPricesPartII §8.1 in the dyadic reading and that of PlanarPricesInPositiveCharacteristic §2.1(iv) modulo m. That identification is part of what 1.2 asserts and needs both definitions. Old: "*Needs:* 1.1; Mathlib `AddCircle`, …". New: "*Needs:* 1.1; ArithmeticTensorPricesPartII §8.1; PlanarPricesInPositiveCharacteristic §2.1; Mathlib `AddCircle`, …". The Layer 1 Dependencies now read "1.2 uses 1.1, ArithmeticTensorPricesPartII §8.1, PlanarPricesInPositiveCharacteristic §2.1 and Mathlib". The ArithmeticTensorPricesPartII entry under Exact supplier contracts now names "its ε-nearness modulo 2, of which 1.2 is the dyadic instance". The PlanarPricesInPositiveCharacteristic §2.1 entry already named 1.2. I checked both definitions at the suppliers' heads:
  - ArithmeticTensorPricesPartII §8.1, "Nearness": |u − u′ − 2z| ≤ ε for some integer z.
  - PlanarPricesInPositiveCharacteristic §2.1(iv): abs(u − u′ − m·z) ≤ ε.
  - At μ_φ = 2 and μ_φ = m these are 1.2's |u − u′ − μ_φ·z| ≤ ε.
- 1.1 (not applied). The citations of ArithmeticTensorPricesPartII §8.1 and PlanarPricesInPositiveCharacteristic Layer 3 are a remark in "Where the readings act" about where the crossing rule and the exact resolutions live. Neither the definitions of 1.1 nor its API uses them. Under the brief's rule that a *Needs:* paragraph holds prerequisites only, they are not needs. Adding PlanarPricesInPositiveCharacteristic Layer 3 would schedule the readings behind the exact resolutions modulo m, which 1.1 never uses.
- 5.1 (not applied). The citations sit in the Check "The two instances", which compares the route of 5.1(a) with the suppliers' routes. A Check is not a prerequisite. The statement and route of 5.1 use only 1.2, 1.3, 3.2, 3.4 and 4.1–4.3, all on its *Needs:* line. Through 4.1–4.3 they already reach ArithmeticTensorPricesPartII §8.1 and PlanarPricesInPositiveCharacteristic §§2.2 and 2.4.

## Small corrections and format notes applied

- **RT-NoPatchRuleByDiagonalization~2a/N01** ("gap" defined but unused). Filed §2 defines gap and filed §5 uses it, so I kept the notation and used it instead of dropping it. In the 4.2 Check "Types A and B", old: "the caps N·B(10^1000 + 10^20) and N·B(10^1000 − 10^899) differ by the factor B(10^20 + 10^899)". New: "the caps N·B(peak + 10^20) and N·B(peak − gap/10) differ by the factor B(10^20 + gap/10) = B(10^20 + 10^899)". The factor is recomputed below.
- **RT-NoPatchRuleByDiagonalization~2a/N02** (L in the patch rule). Old 3.2: "for all L, H > 2M and all large w". New: "for all L, H > 2M (here L and H are bounds on the exponents, not the processor length L of 1.3) and all large w". The docstring of `PatchRule` gained the matching clause "(bounds on the exponents, not the processor length `Scale.L`)". The Lean binder is unchanged.
- **RT-NoPatchRuleByDiagonalization~2b/N02** ("the pin form" named two statements).
  - Conventions, "Formal statements": old "The pin form (3.1(a))", new "The regrouping by pins (3.1(a))", the heading of 3.1(a). "The pin form" now names only 4.2(b), "The pin form of the diagonal", as in its heading and in Scope and ownership.
  - The module docstring of `Suggested.lean` says "the regrouping by pins of README 3.1(a)". Its list of targets that are not restated is now complete, read against the README section by section: the API of 1.1 and 1.4; the comparison with the circle, the calculus and the API of nearness (1.2); large scales (1.3); flows, open lifts and panels (2.1); the comparisons of 2.2; the cuts of 2.3; 3.1(a) and the instances 3.1(b); the instances of 3.2; 3.3(a)(ii) and 3.3(b); the instances of 3.4; looms (3.5); 4.2(a) and 4.2(b); 4.3(a) and (b); and the Checks.
  - The conditional failure 5.1(b), the classes of 4.1 and the compression property of 3.4 were already named in the docstring's previous paragraph.

## Adversarial pass on the changed text

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| 4.2 Check, ratio of the caps of types A and B | B(i) = 2^(iT); peak = 10^1000, gap/10 = 10^899 | B(peak + 10^20)/B(peak − gap/10) = 2^((10^20 + 10^899)T) = B(10^20 + 10^899) | true | wording only |
| 4.2 Check against `Suggested.lean` | `Soup.SmallA` cap `N * B (10 ^ 1000 + 10 ^ 20)`, `Soup.SmallB` cap `N * B (10 ^ 1000 - 10 ^ 899)` | peak + 10^20 = 10^1000 + 10^20; peak − gap/10 = 10^1000 − 10^899 | agree | none |
| 4.2 Check against filed §5 | type A cap N·B(peak + 10^20), type B cap N·B(peak − gap/10) | the same expressions | agree | none |
| 3.2, PR_φ with the clause on L | the Check "The window modulo m" at w ≥ 1 with L, H > 2M, M > 0; at w = 0 | (−L + M)w < 0 < Hw since L > M; at w = 0 both widths are 0 | unchanged and true; the clause changes no quantifier | none |
| 1.2, identification with the suppliers | dyadic: μ = 2, u − u′ = 1.5; mod 3: u − u′ = 2.6 | ATP2 §8.1: \|1.5 − 2·1\| = 0.5, 0.5-near, same as 1.2; PP §2.1(iv): \|2.6 − 3·1\| = 0.4, same as the 1.2 Check | agree | Needs line only |
| Scope, OAI26 §16 sentence | each clause against OAI26 lines 3579–3594 | see the F01 section; "machine step" against "universal weighted RAM computation" (a tick with time budget m, line 3608) | first draft wrong, corrected to "one weighted run of a universal machine" | wording |
| Module docstring, list of targets not restated | each README section 1.1–5.2 against the declarations of the file | stated: `Reading` and its three definitions, `Reading.Near`, `Scale`, Layer 1–3 carriers, `balanced_iff_exists_realises`, `PhaseA`, `PhaseB`, `HostDiagonal`, `not_hostDiagonal_and_phaseA_and_phaseB`, `not_patchRule`; every other numbered target now listed | complete | docstring |

## Checks

- **Elaboration.** `lake env lean` on `packages/NoPatchRuleByDiagonalization/Suggested.lean`, run from the content checkout, gives no errors. It gives the three expected warnings "declaration uses `sorry`" at lines 484, 516 and 522: `balanced_iff_exists_realises`, `not_hostDiagonal_and_phaseA_and_phaseB` and `not_patchRule`. No `TauCeti.*` module is imported.
- **Signatures.** I put `#check @name` for all 61 declarations into a scratch copy of the file and elaborated it once. The elaborated types are identical to the worker's listing, compared with whitespace normalised: 61 of 61, 0 differences. Only docstrings changed, so no binder was gained or lost.
- **Dependency check:**

```text
depcheck: 74 roadmaps, 263 edges, 0 problem(s)
```

- **Section check:**

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ArithmeticTensorPricesPartII (#6991 at 571f6d5)
sections: 0 finding(s) against cffa13300532 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**New supplier citations of the changed sections.**

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | ArithmeticTensorPricesPartII §8.1 | yes (open head 571f6d5, "### 8.1 Failure of the two-error crossing rule", its item "Nearness") | yes | ε-nearness modulo 2: \|u − u′ − 2z\| ≤ ε for an integer z |
| 1.2 | PlanarPricesInPositiveCharacteristic §2.1 | yes (open head, "### 2.1 The residue reading at m", item (iv)) | yes | ε-nearness modulo m: abs(u − u′ − m·z) ≤ ε |

Both are already suppliers of this roadmap and come earlier in the merge order, so no edge of the merge order changes. Neither supplier cites this roadmap (0 occurrences of its name in either README at those heads), so no cycle arises.

## For the maintainer

- No Lean name changed, none was added and none was deleted. No section id changed. Other roadmaps cite nothing here that changed.
- No supplier addition. Ownership is unchanged; no new construction was introduced, so no new ownership search was needed.
- Nothing in either review read as an instruction; no suspicious text.

## Filed text

| filed section | where | status |
|---|---|---|
| §1 (readings; nearness) | 1.1, 1.2 | same: only 1.2's *Needs:* line and the Layer 1 Dependencies gained the two supplier sections whose definitions 1.2 identifies with its own |
| §2 (scales and notation: peak, gap) | Conventions "Notation", 1.3 | same: the filed notation gap is now used in the 4.2 Check |
| §5 (soups and hosts; smallness of types A and B) | 3.1; Check of 4.2 | same: the Check writes the filed caps N·B(peak + 10^20) and N·B(peak − gap/10) |
| §6 (the patch rule) | 3.2 | same: a clause says that L and H are bounds, not the processor length; quantifiers and bounds unchanged |
| §13 (the manuscripts) | Scope and ownership | reworded: RT-NoPatchRuleByDiagonalization~2b/F01. The filed sentence on OAI26 §16 shared runs with the source and is carried in the roadmap's own words; every fact is kept, with the status "nothing here rests on it" |

## Beyond the filed text

- The *Needs:* line of 1.2 cites ArithmeticTensorPricesPartII §8.1 and PlanarPricesInPositiveCharacteristic §2.1, for the identification its definition paragraph already states.
- The ArithmeticTensorPricesPartII contract entry names its ε-nearness modulo 2.

## Doubts about the filed text

None.
