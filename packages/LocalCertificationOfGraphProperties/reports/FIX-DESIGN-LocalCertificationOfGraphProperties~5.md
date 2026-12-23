# FIX-DESIGN-LocalCertificationOfGraphProperties~5: repair of the design review

Files changed:
- `packages/LocalCertificationOfGraphProperties/design/README.md`
- `packages/LocalCertificationOfGraphProperties/design/plan.json`

`sources.toml` is unchanged, because no locator was added or changed.

The review has one finding (F01) and one small correction (C01). Both are right and both are applied. Nothing is disputed and nothing is marked not actionable.

## F01 (P2) — applied

The instance holds; I recomputed it.
- **Triangle.** Take k = 2 and number the triangle with port 0 of v_i towards v_(i−1). Then flip(v_i, 0) = (v_(i−1), 1) at all three vertices.
- **6-cycle.** Number the 6-cycle so that its edges carry, in turn, the port 0 at both ends and the port 1 at both ends. This is a port numbering, since u_i meets the edges of parity i − 1 and i. Here flip(u, 0) has back port 0 at all six vertices.
- **The test.** The one-label test "the back port at port 0 is 1" accepts the triangle and rejects the 6-cycle. So it certifies non-bipartiteness on their isomorphism class, which contains "both".

Old (3.2, first Check): "So by 1.7 no local test certifies non-bipartiteness on a class containing both".

New: "… on a class of port maps with k ≥ 2 ports that contains the port map of the triangle, under a port numbering and inputs, and that of the 6-cycle with the numbering and the inputs pulled back along the covering v ↦ v mod 3 (1.4)".

The inputs are named because a covering of 1.4 pulls them back.

Further edits:
- **New Check in 3.2.** The instance is now a negative-control Check ("the numbering … matters"). It ends with the reason 1.7 is not contradicted: every port 0 of the triangle has back port 1, and every port 0 of the 6-cycle has back port 0.
- **plan.json, 3.2.** The test "bipartiteness" now carries the amended clause, and a test "numbering matters" (non-example) is added.

Pattern:
- **Check of 1.7.** It said "The 6-cycle covers the triangle" without naming the ports. It now opens "With the ports of the Checks of 1.1 on both cycles, the 6-cycle covers the triangle (the Checks of 1.4)". The plan's test "hexagon over triangle" matches.
- **Uses that need no change.**
  - The statement of 3.2 and its closure under lifts use graph coverings (`SimpleGraph.Hom.IsCovering`), which ignore ports.
  - The route of 1.7 already pulls the inputs back along the Checks of 1.4.
  - The Layer 1 Examples cite "the port map of the m-cycle" (1.2).
  - No other sentence says that one graph covers another.

## C01 — applied

After the Needs line of 3.2, a new paragraph outside the Needs line: "The first two Checks below also use 1.7; the statement and its route do not."

1.7 is kept off the Needs line, as elsewhere in the roadmap. A Check's cross-references are not needs; for example, the Check of 3.3 points to 3.5. The Dependencies paragraph of Layer 3 stays as it is.

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 3.2 first Check, as it stood | k = 2; triangle with port 0 back; 6-cycle with edge ports (0,0), (1,1) in turn | back port at port 0: 1 at v₀, v₁, v₂; 0 at u₀, …, u₅; the one-label test accepts 3/3 vertices and 0/6 vertices | false for the class of these two | F01 |
| 3.2 first Check, amended | triangle with port 0 back, pulled back to the 6-cycle along u_i ↦ v_(i mod 3) | pulled-back port of u_i towards u_(i−1) = port of v_(i mod 3) towards v_((i−1) mod 3) = 0, so the cyclic numbering; the test above accepts all 6 vertices, as 1.7 requires | holds | none |
| 3.2 first Check, amended | triangle with v₀: 0→v₁, 1→v₂; v₁: 0→v₀, 1→v₂; v₂: 0→v₀, 1→v₁ | edge ports v₀v₁ (0,0), v₁v₂ (1,1), v₂v₀ (0 at v₂, 1 at v₀); pulled back: u₀u₁ (0,0), u₁u₂ (1,1), u₂u₃ (0,1), then repeating; the environment at u_i equals that at v_(i mod 3) for every labelling λ ∘ φ | holds | none |
| 3.2 first Check, amended | k = 1 | the triangle has degree 2 > 1, so it has no port map with 1 port (1.2) | k ≥ 2 needed | stated |
| 3.2 first Check, amended | inputs x on the triangle, other inputs on the 6-cycle | a covering of 1.4 requires x_H = x_G ∘ φ; with other inputs the 6-cycle need not cover the triangle | pulled-back inputs needed | stated |
| 3.2 new Check (numbering matters) | the class of copies of the two port maps; a covering B → A | the class is closed under isomorphism, since isomorphisms keep ports; P = the copies of the triangle; complete (1 labelling, accepted at 3/3) and sound (rejected at 6/6); a covering needs back port j = 0 at flip_A(φ(u), 0), but every such back port is 1 | holds | added |
| 1.7 Check, amended | ports of the Checks of 1.1, m = 3; input 1 at v₀ | the pulled-back numbering is the cyclic one (Checks of 1.4); input 1 at u₀ and u₃, which are opposite; environments agree | holds | ports named |
| 3.2 sentence on 1.7 (C01) | statement, route and the three Checks of 3.2 | the statement and route use 1.1, 1.3–1.5, ExpanderGraphs §5.1 and the covering name, not 1.7; Checks 1 and 2 cite 1.7, Check 3 does not | holds | added |

## Checks

Dependency check (`gate --candidate`):

```
candidate: LocalCertificationOfGraphProperties is not in the merge order yet; checked as if placed after NoPatchRuleByDiagonalizationPartII (the intake inserts it when its design is accepted)
depcheck: 90 roadmaps, 367 edges, 0 problem(s)
```

No UPWARD or CYCLE line.

Section check (`gate --sections`):

```
sections: 0 finding(s) against 7f7bbca815e3 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Other runs:
- **Plan validation.** `validate_plan` returns `['plan.json: target 3.4 has no locator and no recorded gap']`.
  - The plan at the round's base returns the same line, so it predates this round.
  - Target 3.4 is written in the roadmap and cites no source (`"source": null`, since round 2), as its README locator says.
  - `design_summary`: 4 layers, 28 targets, 55 tests (54 before; one test added), 0 gaps.
- **Citation check.** `roadmaps resolve` found no cross-roadmap citation and no Lean name that is found nowhere.
- **No elaboration.** The design has no `Suggested.lean`, and no Lean name was added or removed.
- **Gate failures.** None were listed for this round.

## For the maintainer

- No section id, heading or Lean name changed, so no other roadmap's citation is affected.
- There is no supplier addition and no new supplier. Ownership was not re-examined because no construction was added.
- The review's section for the human reviewers raises two questions: the licence of OAI26lib, and how close the planned names are to the library's. Neither changes anything here.
- The review contains no suspicious text.

## Beyond the filed text

- 3.2: a negative-control Check on the triangle and an alternately numbered 6-cycle, and a sentence saying that its first two Checks use 1.7.
- 1.7: its Check names the port numbering of the covering.

## Filed text

| Filed section | Where in the roadmap | Status |
| --- | --- | --- |
| §8 (its Check) | 3.2, first Check | corrected: F01. Filed: "so by §2(d) no local test certifies it on a class containing both". New: "… on a class of port maps with k ≥ 2 ports that contains the port map of the triangle, under a port numbering and inputs, and that of the 6-cycle with the numbering and the inputs pulled back along the covering v ↦ v mod 3 (1.4)". With the alternate numbering of the 6-cycle, a one-label local test certifies non-bipartiteness on the class of the two. |
| §2(d) | 1.7 | same. Its Check, which is not filed text, now names the ports of the covering; the filed route already points to the §1 Check for them. |
