# FIX-RT-PressureLawsAndTaggedPacketsPartVI~1

This round settles red-team round 1 of PressureLawsAndTaggedPacketsPartVI, passes a and b, both at head 0bee914.

Neither review raises a finding (no R- or F-numbered remark). Both have the verdict "accepted". The reviews make small corrections and format notes:
- pass a: C01, C02, N01;
- pass b: C01, N01, N02.

Each has a section below, headed by its qualified id. `RT-PressureLawsAndTaggedPacketsPartVI~1a/C01` and `RT-PressureLawsAndTaggedPacketsPartVI~1b/C01` make the same remark, so one section settles both. I checked every correction and note, found each one true, and applied all of them: C02 differently, since its suggested text omits the hypothesis D ≥ 1. None is disputed.

Files changed:
- `packages/PressureLawsAndTaggedPacketsPartVI/README.md`, six lines:
  - one Check of 1.2;
  - clause (a) of 1.5 and its route;
  - the route of 3.9(d) and one Check of 3.9;
  - one Example of Layer 3.

These files are unchanged:
- `Suggested.lean` (it still declares nothing);
- `metadata.toml` and `sources.toml`;
- `additions.json` (`{"additions": []}`);
- `design/plan.json` (its `gaps` list is empty).

No `*Needs:*` line, no Dependencies paragraph and no supplier contract changed.

## RT-PressureLawsAndTaggedPacketsPartVI~1a/C01, RT-PressureLawsAndTaggedPacketsPartVI~1b/C01 (small correction) — applied

Change (3.9, Check "Bins telescope"): "f_0 is the box of x between t_0 and t_1, and f_1 the high cut of x at t_1" → "At every watch, Take_w(l, t_1, x, f_1) … At a watch with the two slopes of (d), f_0 matches the box of x between t_0 and t_1, …", then the negative control below.

Evidence: the claim is true. f_0 = x − y_1 matches box(l, t_0, t_1) only where high(l, t_0) fixes the point slices of e(x). Likewise, f_1 = y_1 matches box(l, t_1, t_2) only where high(l, t_2) kills them. These are the two slope hypotheses of 3.9(d). Pass a's witness also holds: take a nonzero point slice in Mark(−l, −c·r_p) with c < t_0. By 1.3(e) both high(l, t_0) and high(l, t_1) kill it, since c·r_p < t_0·r_p ≤ t_1·r_p. So the box is 0 at that point, while s_p e(f_0) = s_p e(x) ≠ 0.

## RT-PressureLawsAndTaggedPacketsPartVI~1a/C02 (small correction) — applied differently

Change (Layer 3, Examples): "…, and the fuel constant C = 10⁶ + D it gives at H = 10⁶ (3.12(a))" → "…; a mode z that digitizes at (10⁶, D) with D ≥ 1 has Fuel(z, 10⁶ + D) (3.12, Checks)". The hypothesis D ≥ 1, which the suggested text omits, is added.

Evidence: the claim is true. Fuel(z, C) needs z to digitize at (10⁶, D), that is, a family Digits(z, 10⁶, D, w, S) for every w and every finite S. The Check of 3.11 exhibits one family only. The suggested text omitted D ≥ 1, without which Fuel(z, 10⁶ + D) is false: the definition of Fuel asks for some D′ ≥ 1 with 10⁶ + D′ ≤ C. With D = 1/2, Fuel(z, 10⁶ + 1/2) would need D′ ≥ 1 with D′ ≤ 1/2.

## RT-PressureLawsAndTaggedPacketsPartVI~1a/N01 (format note) — applied

Change (1.5(a)): the list of maps linear for R gains "e_(G,U) for every frame G and U ⊆ M_G, hence below(c), above(c) and slab(a, b) for all reals". The route of (a) gains the reason. The blade clause keeps its hypotheses c ≠ 0 and a, b ≠ 0, which port closure (1.3(a)) needs.

Evidence: the claim is true. Blades are linear for R by definition, but the list of linear maps did not name the horizontal cuts. They are linear for R for these reasons:
- each e_(G,U) is K-linear (Conventions) and keeps admissible sums (1.2(a));
- below(c) = cut_h(c) and above(c) = cut_(−h)(−c) are e_(G,U) in the frame of h;
- slab(a, b) is their composite.

## RT-PressureLawsAndTaggedPacketsPartVI~1b/N01 (format note) — applied

Change (1.2, Check "Scalar is a condition"): "it is not scalar, and it is not an ideal, as (b) requires of an ideal" → "it is not scalar (1/2·1 ∉ ℤ), hence not an ideal, since by (b) every ideal port is scalar".

Evidence: the claim is true. The old clause read the implication of (b) backwards. With c = 1/2 and x = 1, c·x = 1/2 ∉ ℤ, so ℤ in the point stage over ℚ is not scalar, hence not an ideal.

## RT-PressureLawsAndTaggedPacketsPartVI~1b/N02 (format note) — applied

Change (route of 3.9(d)): "The b − a cuts … a ≤ k < b … b − a ≤ e^(2g − g)" → "The b − a − 1 cuts … a < k < b (none when b = a + 1) … b − a − 1 ≤ e^(2g − g)". The statement of 3.9(d) is unchanged.

Evidence: the claim is true. z_a = x, so the cut at t_a is never used. The batch rule of PressureLawsAndTaggedPacketsPartV §2.4(c) covers n = 0: 0 ≤ e^(a−b), and the empty family is Win(0, ⊤) by its first rule.

## Pattern search

I grepped the README for "box of", "high cut of", "fuel constant", "digit expansion", "linear for R", "cuts of (b)" and "as (b) requires". Nothing else repeats these patterns:
- The other uses of box and take matchings are unconditional, and correctly so: 3.13(b) uses 1.4(d) on two takes, and 2.8(a) carries its slope hypotheses.
- 3.10 step 3 uses 3.9(d) only through its statement, which is unchanged.


## Checks

**Elaboration.** `lake env lean packages/PressureLawsAndTaggedPacketsPartVI/Suggested.lean`, run from the content checkout, exits 0 with no output. The file is unchanged and declares nothing, so there is nothing to `#check`. The `#check @name` comparison has no rows.

**Dependency check** (full output):

```
depcheck: 103 roadmaps, 447 edges, 0 problem(s)
```

There is no UPWARD, CYCLE or `moved:` line. The merge order this job was given now lists PressureLawsAndTaggedPacketsPartV (line 63) directly above this roadmap (line 64).

**Section check** (full output):

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd)
sections: 0 finding(s) against 5006ff29e224 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

There is no CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED line.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.2 | PressureLawsAndTaggedPacketsPartV 2.3 | yes, in its accepted design on the board | yes: (e) ports, ideals, cap | Only a Check changed; *Needs:* unchanged |
| 1.5 | PressureLawsAndTaggedPacketsPartV 2.3 | yes, in its accepted design | yes: (d) stages, whose action is by K-linear e_(G,U); (e) hues | The new clause also rests on 1.2(a), already on the *Needs:* line |
| 3.9 | PressureLawsAndTaggedPacketsPartV 2.4 | yes, in its accepted design | yes: (c) "n tasks each with Get(a) give Get(b) of all of them when n ≤ e^(a−b)", and "the empty family is Win(0, ⊤)" in its route | Used with n = b − a − 1 |

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.5(a): e_(G,U), below(c), above(c), slab(a, b) are linear for R | c = 0; point stage with c = 1 and c = −1; slab(1, 2) | below(0) = e_(G,{⟨v,·⟩<0}) is still an e_(G,U), so it is linear. In the point stage it is the zero map: 0 ∉ {k : k_1 < 0}. below(1) = id and below(−1) = 0, both K-linear and keeping Tot. slab(1, 2) = above(1) ∘ below(2) = 0 ∘ id = 0 | holds for all reals. The blade clause still needs c ≠ 0 for port closure (1.3(a)) | added clause |
| 3.9 Check, f_1 matches the high cut at every watch | a = 0, b = 2 | f_1 = y_1, and Take_w(l, t_1, x, y_1) from the cut of (b) with no slope hypothesis | holds | reworded |
| 3.9 Check, boxes under the two slopes | Slope_w(l, s, x), s > t_0; Slope_w(−l, r, x), −r < t_2 | high(l, t_0) fixes s_p e(x) (1.4(b), t_0 < s); high(l, t_2) kills it (1.4(b), −r < t_2). So s_p e(f_0) = s_p e(x) − high(l, t_1)s_p e(x) = box(l, t_0, t_1)s_p e(x), and s_p e(f_1) = high(l, t_1)s_p e(x) − 0 = box(l, t_1, t_2)s_p e(x) | holds | reworded |
| 3.9 Check, negative control | r_p = 1, t_0 = 0, t_1 = 1, c = −1 | The slice lies in Mark(−l, 1). −1 < 0·1 kills it under high(l, 0); −1 < 1·1 kills it under high(l, 1). The box is 0 − 0 = 0, while s_p e(f_0) = s_p e(x) − 0 ≠ 0. Consistency: Slope_w(l, s, x) with s > 0 > c would put the slice in Mark(l, s) ∩ Mark(−l, −c) with s − c > 0, which is {0} by the clash of 1.3(e). So such a watch indeed fails the first slope | box fails exactly as stated | added |
| 3.9(d) route with b − a − 1 cuts | b − a = 1; b − a = 2 | b = a + 1: no cut. f_a = z_a − z_(a+1) = x − 0 = x; at a watch with the slopes, box(l, t_a, t_(a+1)) = id − 0 on point slices. b = a + 2: one cut y_(a+1). 1 ≤ e^g for g ≥ 1 | holds | reworded |
| Layer 3 Example, Fuel(z, 10⁶ + D) | D = 7; D = 1/2 | D = 7: Fuel(z, 10⁶ + 7), as in the Check of 3.12. D = 1/2: z digitizes at (10⁶, 1) by monotonicity of the bound e^(D+w), so Fuel(z, 10⁶ + 1) holds. Fuel(z, 10⁶ + 1/2) would need D′ ≥ 1 with 10⁶ + D′ ≤ 10⁶ + 1/2, which is false | D ≥ 1 is needed | reworded with D ≥ 1 |
| 1.2 Check, ℤ in the point stage over ℚ | c = 1/2, x = 1 | 1/2·1 = 1/2 ∉ ℤ, so ℤ is not scalar. By (b) an ideal port is scalar, so ℤ is not an ideal. Directly: 1·(1/2) ∉ ℤ | holds | reworded |

## Beyond the filed text

- 1.5(a): the clause that e_(G,U) for every frame G and U ⊆ M_G, below(c), above(c) and slab(a, b), for all reals, are linear for R. The filed list of linear maps stays whole inside it.
- 3.9: the negative control added to the Check "Bins telescope".

## For the maintainer

- No name that other roadmaps cite changed. No section, clause letter or id moved.
- PressureLawsAndTaggedPacketsPartIX cites 1.3(d), 1.6(a)–(b), 2.7, 3.11(a), 3.12(c) and 3.13(b). None of these was touched.
- Both reviews note for the human reviewers that PressureLawsAndTaggedPacketsPartV is still an accepted design only. Nothing in this round depends on it beyond what earlier rounds recorded.
- Ownership against open pull requests: unchanged by this round. No new construction was introduced; the added clause concerns the stage's own e_(G,U).

## Filed text

| Filed section | Where | Verdict |
| --- | --- | --- |
| §2 Admissible sums and ports | 1.2 | reworded: one Check only; the statements are unchanged (~1b/N01) |
| §5 Linear maps, blades, forms and doubles | 1.5 | same, with an added clause in (a) (e_(G,U), below, above and slab are linear for R) and its route; the filed list is kept (~1a/N01) |
| §9 Integer signals: cuts, scatters and bins | 3.9 | reworded: the route of (d) uses the b − a − 1 cuts at a < k < b where the filed route has b − a cuts at a ≤ k < b, and one Check now carries the slope hypotheses. The statements, (d) included, are as filed (~1a/C01, ~1b/C01, ~1b/N02) |
| §§11–12 (Layer 3 Examples) | Layer 3, Examples | reworded: the Example on fuel (~1a/C02). No filed statement changed |
