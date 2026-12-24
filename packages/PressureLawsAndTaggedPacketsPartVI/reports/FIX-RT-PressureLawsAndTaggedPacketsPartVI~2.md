# FIX-RT-PressureLawsAndTaggedPacketsPartVI~2

This round settles red-team round 2 of PressureLawsAndTaggedPacketsPartVI, passes a and b, both at head e0881d2.

Neither review raises a finding (no R- or F-numbered remark), and both have the verdict "accepted". So no finding needs a section of its own.
- Pass a makes no small correction and no format note.
- Pass b makes two format notes, N01 and N02.

I checked both notes and found them true. I applied both, and none is disputed. Each still has a short section below, so that the changes can be traced. N01 also had a pattern: the same missing qualifier was repaired in two Checks of 1.1.

Files changed:
- `packages/PressureLawsAndTaggedPacketsPartVI/README.md`, five lines:
  - two Checks of 1.1;
  - one Check of 1.6;
  - two bullets of `## Downstream consumers`.

These files are unchanged:
- `Suggested.lean` (it still declares nothing);
- `metadata.toml` and `sources.toml`;
- `additions.json` (`{"additions": []}`);
- `design/plan.json` (its `gaps` list is empty).

No statement, `*Needs:*` line, Dependencies paragraph or supplier contract changed.

## RT-PressureLawsAndTaggedPacketsPartVI~2b/N01 (format note) — applied

Change (1.6, Check "Likeness is not equality"): "…, although 1 ≠ 0." → "…, although 1 ≠ 0 in a nonzero A."

Evidence: the note is true. The standing hypotheses of a stage allow A = 0, where 1 = 0 and the Check's contrast fails. The twin Check of 1.3 already carries this qualifier.

Pattern: two Checks of 1.1 make the same unqualified use of 1 ≠ 0. They work in the point action A = K, and K is only a commutative ring, so K may be the zero ring. Both now read "In the point action over a nonzero K":
- "The clash of ceilings is strict" asserts 1 ≠ 0;
- "Mixing needs t ≥ 0" needs 1 ≠ 0 for 1 to lie off the ceiling ((G, v − w), −1).

The other uses of 1 ≠ 0 or s(1) = 1 ≠ 0 already sit in a field or a nonzero A:
- the Check "Locating at rate 0" of 1.3 and the point stage of the Layer 1 Examples (both over a field);
- the Check "'Lies on' is not membership" of 1.3 ("in a nonzero A").

## RT-PressureLawsAndTaggedPacketsPartVI~2b/N02 (format note) — applied

Changes (`## Downstream consumers`):
- PressureLawsAndTaggedPacketsPartVIII bullet: it gains "its comparison of the selector with bilinear Fourier multipliers also names the realisation of the selector by recipes (2.8(b))".
- PressureLawsAndTaggedPacketsPartX bullet: it now opens with "the equal cuts of equivalent normals (1.1(a))".

Evidence: the note is true; both filed texts are on the board.
- Part VIII's filed text names "Part VI §§7, 8(b)" in a passage it marks "Compared, not used". The new wording calls it a comparison, not a use.
- Part X's filed text cites "Part VI §1(a): equivalent normals have equal cuts" in a route about slab projections.

Filed §n of this roadmap is carried as minor id n, so these are 2.8(b) and 1.1(a). Clause 1.1(a) is cited here from PressureLawsAndTaggedPacketsPartV §2.3(f). The bullet only records that Part X cites it through this roadmap.

## Checks

**Elaboration.** `lake env lean packages/PressureLawsAndTaggedPacketsPartVI/Suggested.lean`, run from the content checkout, exits 0 with no output. The file is unchanged and declares nothing, so the `#check @name` comparison has no rows.

**Dependency check** (full output):

```
depcheck: 105 roadmaps, 472 edges, 0 problem(s)
```

There is no UPWARD, CYCLE or `moved:` line. In the merge order this job was given, PressureLawsAndTaggedPacketsPartV (line 63) stands directly above this roadmap (line 64).

**Section check** (full output):

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd)
sections: 0 finding(s) against 5006ff29e224 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

There is no CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED line.

## Supplier citations of the changed sections

Only Checks changed in 1.1 and 1.6. Their `*Needs:*` lines are unchanged.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets §1.1 | yes, "Scenes, frames and cells", at the head of its open pull request | yes: scenes, frames, cells | *Needs:* unchanged |
| 1.1 | PressureLawsAndTaggedPacketsPartV 2.3 | yes, "Tripods, normals and stages", in its accepted design on the board | yes: (b) actions over a commutative ring K, the case K = 0 included; (f)(i)–(iv) | That K may be 0 is why the qualifier is needed |
| 1.6 | PressureLawsAndTaggedPacketsPartV 2.3 | yes, in its accepted design | yes: (e) hues, the trivial hue, "lies on" | *Needs:* unchanged |

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1 Check, clash of ceilings strict | K = ℚ; K = 0 | K = ℚ: 1 lies under (n, 0) and (−n, 0), c + d = 0, and 1 ≠ 0, so the clash of (c) needs c + d < 0. K = 0: A = 0 and 1 = 0, so the clash holds trivially and the Check separates nothing | true only over a nonzero K | qualifier added |
| 1.1 Check, mixing needs t ≥ 0 | K = ℚ, v ≠ w, t = −1; K = 0 | K = ℚ: 1 lies under ((G, v), 0) and ((G, w), 1); the bound for ((G, v − w), ·) is 0 + (−1)·1 = −1 < 0, and a nonzero x lies under (n, c) only when c ≥ 0. So 1 is not under it. K = 0: 1 = 0 lies under every ceiling, and the negative control fails | true only over a nonzero K | qualifier added |
| 1.6 Check, likeness is not equality | A = ℚ (point stage); A = 0 | trivial hue {0}: s_p(1) − s_p(0) = 0 ∈ {0} at every point (1.3(d)), so Like(1, 0). In ℚ, 1 ≠ 0; in A = 0, 1 = 0 | true in a nonzero A | qualifier added |
| Consumers: Part VIII names 2.8(b) | Part VIII filed text, its comparison with multipliers | "Part VI §§7, 8(b)" in a passage marked "Compared, not used"; filed §8 is 2.8 here, and 2.8(b) is "recipes realise the selector" | true as a comparison, not a use | sentence added |
| Consumers: Part X takes 1.1(a) | Part X filed text, its route on slab projections | "Part VI §1(a): equivalent normals have equal cuts"; 1.1(a) here states exactly that (cited from PressureLawsAndTaggedPacketsPartV §2.3(f)) | true | item added |

## Beyond the filed text

- None beyond the two qualifiers and the two consumer entries above. The qualifiers narrow three Checks to the case they test; the consumer entries record citations that the filed texts of later parts make.

## For the maintainer

- No name that other roadmaps cite changed. No section, clause letter or id moved.
- PressureLawsAndTaggedPacketsPartIX cites 1.3(d), 1.6(a)–(b), 2.7, 3.11(a), 3.12(c) and 3.13(b). Only a Check of 1.6 changed; its statements did not.
- Both reviews note for the human reviewers that PressureLawsAndTaggedPacketsPartV is still an accepted design only. That point was settled as not actionable in the package repair, and nothing in this round touches it.
- Ownership against open pull requests: unchanged by this round, which adds no construction.

## Filed text

| Filed section | Where | Verdict |
| --- | --- | --- |
| §1 Half-spaces and ceilings | 1.1 | reworded: two Checks are qualified to a nonzero K. The statements are unchanged (~2b/N01) |
| §6 Hues and tracks | 1.6 | reworded: one Check is qualified to a nonzero A. The statements are unchanged (~2b/N01) |
