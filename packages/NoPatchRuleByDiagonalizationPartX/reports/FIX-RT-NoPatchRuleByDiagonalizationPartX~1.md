# FIX-RT-NoPatchRuleByDiagonalizationPartX~1

Repair of red-team round 1: passes a (`RT-NoPatchRuleByDiagonalizationPartX~1a`) and b (`RT-NoPatchRuleByDiagonalizationPartX~1b`), both on head 3b7d188 and both with the verdict "accepted".

Neither review raises a finding (no F or R ids). Between them they list five small corrections (a/C01–C03, b/C01–C02) and four format notes (a/N01–N03, b/N01). I checked each one against the sibling roadmaps at their open heads and against OAI26lib. All the corrections hold and are applied, and so are a/N02 and a/N03. The two notes on the section signs of NoPatchRuleByDiagonalizationPartIX (a/N01 and b/N01, which overlap) are not applied in this round, for the reason given in their section. Each item has a section below, so that the outcome of every one can be checked.

## RT-NoPatchRuleByDiagonalizationPartX~1a/C01 (small correction) — applied

Verified. ArithmeticTensorPricesPartII's `Suggested.lean` (open head) has `CrossingRule`, which is the two-error rule on coordinate tensors, and `not_crossingRule : ¬ CrossingRule`. NoPatchRuleByDiagonalizationPartVI's file has the label rule `CrossingRule`, the rule `TwoErrorCrossingRule`, and `crossingRule_iff_twoErrorCrossingRule`. It states no negation.

Old → new, module docstring of `Suggested.lean`: "the failure of the crossing rule with its two-error form (README 4.2) is the statement of ArithmeticTensorPricesPartII §8.1" → the two-error failure (the corollary in 4.2) is ArithmeticTensorPricesPartII §8.1, `not_crossingRule`; the failure of CR on labels (the first statement of 4.2) is equivalent to it by NoPatchRuleByDiagonalizationPartVI §1.1(a), `crossingRule_iff_twoErrorCrossingRule`, and is not stated here.

Same pattern elsewhere: the README convention "Formal statements" gains the matching clause.

## RT-NoPatchRuleByDiagonalizationPartX~1a/C02 (small correction) — applied

Verified. The Summary's third and fourth headlines are 4.1(b) and 4.2. These are the statements of NoPatchRuleByDiagonalization §5.2 (`not_patchRule`) and of ArithmeticTensorPricesPartII §8.1 (`not_crossingRule`), which are open roadmaps earlier in the merge order. Under "cite, do not restate" they stay out of `Suggested.lean`.

I applied the reviewer's second option. The two Summary bullets now say:
- the patch-rule failure "is the closing theorem of NoPatchRuleByDiagonalization, and this part closes its argument";
- the two-error failure "is a theorem of ArithmeticTensorPricesPartII, which this part closes with every input proved".

## RT-NoPatchRuleByDiagonalizationPartX~1a/C03 (small correction) — applied

Verified. Section 1.3 defined no presentation of packets. Even so, 2.1 (word(k, u)), 2.1's cost clauses and step 3 of 3.3 use one, and step 5 of 1.3's route gives its length. The library defines it as `packetCodec := publicCodec.prod (Codec.signed _)` (OAI26lib, D/PhaseBProfile.lean, lines 283–287 of its extraction).

New bullet in 1.3, after the orders: the *packet presentation* is the product (NoPatchRuleByDiagonalizationPartIV §2.1) of the public-coordinate presentation and the signed presentation of {z : |z| ≤ 2^(a₀)} by a₀ + 2 digits (NoPatchRuleByDiagonalizationPartIV §2.1). It is injective, with length at most (B(10^200) + 4) + (a₀ + 2).

The *Needs:* line of 1.3 already cites NoPatchRuleByDiagonalizationPartIV §2.1.

## RT-NoPatchRuleByDiagonalizationPartX~1b/C01 (small correction) — applied

Verified. At the open head of NoPatchRuleByDiagonalization, its §1.3 lists `Scale`, `Scale.B`, `Scale.L`, `Scale.N`, `Scale.n`, `Scale.D`, `Scale.Processor`, `Scale.Input` and `Scale.neighbour`. `Scale.inputBits` is named in the Lean sentence of its §4.2.

Old → new, README convention "Formal statements": "`Scale.Processor`, `Scale.Input` and `Scale.inputBits` (its §1.3)" → "`Scale.Processor` and `Scale.Input` (its §1.3) and `Scale.inputBits` (its §4.2)". No other place attributes `inputBits` to §1.3: the Lean docstring of `Scale.inputBits` cites no section.

## RT-NoPatchRuleByDiagonalizationPartX~1b/C02 (small correction) — applied

Verified: the list form makes this part's 3.4(a) read as an id of Part IX.

Old → new, 4.2 Comparison: "the input (I3_φ) of NoPatchRuleByDiagonalizationPartIX §11.1 and 3.4(a) in the dyadic reading" → "the input (I3_φ) of NoPatchRuleByDiagonalizationPartIX §11.1, and 3.4(a) of this part, in the dyadic reading".

I searched for the same pattern elsewhere: an id of this part listed directly after another roadmap's signed id. The other places either name this part's id in a clause of its own ("and (e_m) is 3.4(a)" in the 4.1 Comparison, the Downstream consumers) or open a Dependencies sentence with this part's ids. None reads ambiguously, so nothing else changed.

## RT-NoPatchRuleByDiagonalizationPartX~1a/N02 (note) — applied

Verified: `phaseB_of_compressionProperty` is proved in two lines from `phaseB_of_compressionClause`, so "each with `sorry`" was wrong for it.

Old → new, module docstring: "each with `sorry`, with the simple definitions they need" → "with the simple definitions they need: the first two with `sorry`, the third derived here from the second".

## RT-NoPatchRuleByDiagonalizationPartX~1a/N03 (note) — applied

The bullet "Numbering" now first says what the lettered numbering is. Old → new: "In the lettered numbering of the plan of the ten parts, §1, …" → "The plan of the ten parts numbers the sections of this part §1 to §11, in the order of the sections below, and the clauses of a section by letters. In that numbering, §1, …".

The rest of the bullet is unchanged. NoPatchRuleByDiagonalizationPartIV's Conventions use the same phrase for its own numbering.

## RT-NoPatchRuleByDiagonalizationPartX~1a/N01, RT-NoPatchRuleByDiagonalizationPartX~1b/N01 (note) — not actionable in this package: the signs can go back only when NoPatchRuleByDiagonalizationPartIX has a README on main or in an open roadmap pull request

Both notes ask for that timing themselves:
- a/N01: "Restore the signs at the port, or as soon as that roadmap's README is on main or in an open pull request".
- b/N01: "when Part IX has a README in the roadmap repository".

Today NoPatchRuleByDiagonalizationPartIX exists only as a design on the board. I tested the signed form: on a scratch copy of the README with `§` put before the five ids, the section check reports
`UNRESOLVED: … README.md:238: NoPatchRuleByDiagonalizationPartIX §4.1: no roadmap has that name`,
and the same for §4.2 (line 303) and for §1.3, §3.3 and §11.1 (line 383): "sections: 5 finding(s)". An UNRESOLVED line is a defect of the README.

In the bare form each id follows the supplier's full name. Reviewer b confirmed that the content reader assigns all five to Part IX and drops none. So no supplier edge is lost while the bare form stays.

## Checks

**Elaboration.** `lake env lean packages/NoPatchRuleByDiagonalizationPartX/Suggested.lean`, run from the content checkout, finished in about 4 s. It gives exactly two warnings, "declaration uses `sorry`", at lines 696 (`value_eq_sum_profiles`) and 709 (`phaseB_of_compressionClause`). There are no errors.

**Signatures.** Only docstrings changed in `Suggested.lean`. Even so, I put `#check @value_eq_sum_profiles`, `#check @phaseB_of_compressionClause`, `#check @phaseB_of_compressionProperty` and `#check @Scale.inputBits` in one scratch copy and elaborated it once. The elaborated types are unchanged and agree with README 1.3(f), 3.4(b), 3.4(a) and the convention on scales. No binder was lost.

**Dependency check** (output):

```
depcheck: 98 roadmaps, 429 edges, 0 problem(s)
```

**Section check** (output):

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: NoPatchRuleByDiagonalizationPartIV (#7992 at ebd31d1); ArithmeticTensorPricesPartII (#6991 at 571f6d5); NoPatchRuleByDiagonalization (#7807 at 665c444); NoPatchRuleByDiagonalizationPartV (#8014 at a594509); NoPatchRuleByDiagonalizationPartVII (#8160 at a61e54b); NoPatchRuleByDiagonalizationPartII (#7944 at 43e69c7); NoPatchRuleByDiagonalizationPartIII (#8230 at 8427a1f); NoPatchRuleByDiagonalizationPartVIII (#8049 at 843b75d); NoPatchRuleByDiagonalizationPartVI (#8013 at 65875e2)
sections: 0 finding(s) against 2d69cd00049e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Gate failures listed in the brief:** none.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.3, packet presentation (new) | A with one coordinate presented by 0 bits; a₀ = 0 | public code length 2 + 0 + 2 = 4; signed codes of 0, 1, −1 are 00, 10, 11 (NoPatchRuleByDiagonalizationPartIV §2.1, Checks); packet code length 4 + 2 = 6; 4 public coordinates × 3 amounts = 12 packets ≤ 2^6 = 64 codes, all distinct (product of injective codes) | injective, length as stated | bullet added |
| same, against step 5 of 1.3 and 2.1 | coordinate presentation fast at cost B(10^200), so of length ≤ B(10^200) | (B(10^200) + 4) + (B(10^220) + 2) ≤ B(10^225); B(10^200) + B(10^225) ≤ B(10^230) = t₀, so word(k, u) fits in t₀ bits | consistent with the Check of 2.1 | none |
| same, against the library | `packetCodec := publicCodec.prod (Codec.signed _)`, `publicCodec := coord.sum bool.option` (D/PhaseBProfile.lean) | the same order of factors, the same summands | agrees | none |
| same, wrong variant | amounts before coordinates in the product | same length; 2.1 uses only that bits(j) determines the packets, so any injective code serves; ≺ on packets is never used | no stated law depends on the order of factors; no Check needed | none |
| Summary, headline 3 | NoPatchRuleByDiagonalization at its open head | §5.2 is its last section (Layer 5: 5.1, 5.2); `not_patchRule (φ : Reading) : ¬ PatchRule φ` | "closing theorem" is accurate; same hypotheses as 4.1(b) (none, every reading) | reworded |
| Summary, headline 4 | ArithmeticTensorPricesPartII at its open head | `not_crossingRule : ¬ CrossingRule`, `CrossingRule` the two-error rule of ArithmeticTensorPrices §5.1 | accurate | reworded |
| ¬CR on labels ⟺ ¬(two-error rule), docstring and convention | NoPatchRuleByDiagonalizationPartVI `crossingRule_iff_twoErrorCrossingRule : CrossingRule ↔ TwoErrorCrossingRule`; its docstring of `TwoErrorCrossingRule` says it is ArithmeticTensorPricesPartII's `CrossingRule` on words | negating both sides of an iff: ¬P ↔ ¬Q | holds; restates what README 4.2 already says | wording added |
| `Scale.inputBits` attribution | NoPatchRuleByDiagonalization §1.3 and §4.2 at the open head | §1.3 names 9 declarations, not `inputBits`; §4.2's Lean sentence names `Scale.inputBits` | corrected | §1.3 → §4.2 |
| 4.2 Comparison | the four inputs (a), (c), (d), (e) of ArithmeticTensorPricesPartII §8.1 | (a) NoPatchRuleByDiagonalizationPartV §8.1, (c) NoPatchRuleByDiagonalizationPartVIII §13.1, (d) NoPatchRuleByDiagonalizationPartIX §11.1, (e) this part's 3.4(a) | unchanged in content | reworded |
| Numbering bullet | filed §1–§11 against the headings | §1–§3 → 1.1–1.3, §4–§5 → 2.1–2.2, §6–§9 → 3.1–3.4, §10–§11 → 4.1–4.2: 11 sections, order kept; the filed clauses are lettered (a), (b), … | "in the order of the sections below" holds | clause added |
| module docstring, "the first two with `sorry`" | the three theorems in file order | `value_eq_sum_profiles` (sorry, line 696), `phaseB_of_compressionClause` (sorry, line 709), `phaseB_of_compressionProperty` (proved by `obtain` and `exact` from the second) | accurate | reworded |

None of the changes touches a Check or a worked example. The Check of 2.1 ("the word fits") and the length in step 5 of 1.3 were recomputed above.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.3 (new bullet) | NoPatchRuleByDiagonalizationPartIV §2.1 | yes, open head | yes: products by juxtaposition (len c + len d), sums (2 + len c + len d), options (1 + len c), and {z : \|z\| ≤ 2^n} by n + 2 digits, each injective | already on the *Needs:* line of 1.3 |
| Conventions, "Formal statements" | NoPatchRuleByDiagonalization §§1.3 and 4.2 | yes, open head | yes: §1.3 the scale declarations, §4.2 `Scale.inputBits` | |
| Conventions, "Formal statements" | NoPatchRuleByDiagonalizationPartVI §1.1(a) | yes, open head | yes: the equivalence of CR with the two-error rule | already cited by 4.2 |
| 4.2 Comparison | NoPatchRuleByDiagonalizationPartIX §11.1 | design on the board only | yes in that design | prose, not a need; unchanged citation |

## Beyond the filed text

- 1.3: the definition of the packet presentation. Filed §4 uses it ("key presentation times packet presentation") and filed §3 lists the library's `packetCodec` among its locators, but neither defines it. It is special to this roadmap, as a presentation of its own packets, and so is owned here. No other roadmap on main or in the open pull requests presents these packets: I searched the siblings by object.
- Summary: the sentences naming NoPatchRuleByDiagonalization and ArithmeticTensorPricesPartII as owners of the two closing statements.
- Conventions: the clause on the failure of CR on labels in "Formal statements", and the explanatory clause of "Numbering".

No source was added or fetched: the new text cites NoPatchRuleByDiagonalizationPartIV §2.1 and no locator of OAI26lib. OAI26lib remains the only entry of `## References`. Of the text written in this round, the packet presentation is the one statement taken from it, as the construction it uses (`packetCodec`). It is a definition of this roadmap with no literature behind it. `sources.toml`, `metadata.toml`, `additions.json` and `design/plan.json` are unchanged (the plan has no `gaps` entry).

## For the maintainer

- No Lean name changed, and no section id was added, removed or renumbered. Other roadmaps cite nothing that changed.
- When NoPatchRuleByDiagonalizationPartIX gets a README on main or in an open roadmap pull request, restore `§` before its five ids. They are on the *Needs:* lines of 3.1, 3.3 and 4.1 and in the Dependencies of Layers 3 and 4: 3.1 cites 4.1, 3.3 cites 4.2, and 4.1 cites 1.3, 3.3 and 11.1.
- Ownership against open pull requests: checked against the sibling heads listed in the brief, for the one construction this round adds (the packet presentation).
- Nothing suspicious was found in the reviews or the fetched texts.

## Filed text

| filed section | where in the roadmap | status |
| --- | --- | --- |
| §3 Jobs, profiles and the factorisation | 1.3 | reworded, as before; one definition bullet added (the packet presentation, which filed §4 uses). No statement, hypothesis or status changed |
| §11 The crossing rule fails in the dyadic reading | 4.2 | reworded, as before; the Comparison's list was reworded so that 3.4(a) reads as this part's. The statement and its citation of ArithmeticTensorPricesPartII §8.1 are unchanged |

The Summary bullets on 4.1(b) and 4.2, and the conventions "Formal statements" and "Numbering", are not filed sections. Their changes leave the statements of filed §§10 and 11 as they were.
