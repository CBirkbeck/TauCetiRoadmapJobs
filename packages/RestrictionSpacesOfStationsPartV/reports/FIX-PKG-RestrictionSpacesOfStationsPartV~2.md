# FIX-PKG-RestrictionSpacesOfStationsPartV~2

One review (REV-PKG-RestrictionSpacesOfStationsPartV), one finding, F01. The review also calls it R01 in its tables. It lists no small corrections and no format notes.

## F01 (P2) — applied

The finding is right. In the 3.13 Check *The sign of the twist*, the drag falls by ≈ fare(p, e)·ν_s > 0, but the depth is a residue. For e = 1, fare(p, 1)·ν_s = (log p)·ν_s/n is tiny: log p and ν_s are moderate (F2, F5) and 1/n is tiny (F4). So res = 0 and dep(a.twist 1) = dep(a) (HyperfiniteLengthCategoriesPartII §2.6(b): res x = res y iff x ≈ y). The old claim "the twist lowers the depth", and the opposite-sign claim "dep(a.twist e) > dep(a)", are therefore both false at e = 1. Theorem 3.13(d) is correct and stays as it is.

Change (README 3.13, Checks): the old wording was "drag falls by ≈ fare·ν_s > 0: the twist lowers the depth; the opposite sign would give dep(a.twist e) > dep(a)". It is replaced by:
- the depth is nonincreasing for e > 0, and decreases strictly exactly when res(fare(p, e)·ν_s) > 0;
- e = 1 leaves the depth unchanged, whichever sign (d) has;
- a sign witness at the live slot with band (1, 2) and thickness 1, with e = n.

This is the review's suggested repair. I added the inputs each step rests on (3.10(b), 2.8, F2, F4, F5, HyperfiniteLengthCategoriesPartII §2.6(b)) and the contradiction that rules out the opposite sign.

How the witness was verified:
- RestrictionSpacesOfStationsPartII §1.1, Checks: the slot with band (1, 2) and thickness 1 is live (board design text, `packages/RestrictionSpacesOfStationsPartII/design/README.md`, the Check *The live cap*).
- ν_s = 1·(1 − 1/2) = 1/2, and load(n) = 1 is moderate at d, so canon.twist n is valid (RestrictionSpacesOfStationsPartII §1.6(b)).
- fare(p, n)·ν_s = (log p)/2 ≥ 1/4 by F2. HyperfiniteLengthCategoriesPartII §2.6(b) says res is monotone on moderate elements and fixes rationals, so res((log p)/2) ≥ 1/4 and dep(canon.twist n) ≤ −1/4. At p = 2, (log 2)/2 = 0.3465736.
- Under the opposite sign, (d) would give dep(canon.twist n) = +res((log p)/2) > 0. But B_s(canon.twist n) = p^n·B_s(canon) ≤ B_s(canon) (3.10(b), 2.8), so drag(canon.twist n) ≤ drag(canon) = 0 by (c). The drag is moderate, because canon.twist n is light. Hence its residue, which is dep(canon.twist n), is ≤ 0. Contradiction.

Pattern search: I grepped the README for every other place that infers a sign after taking a residue ("lowers", "strictly", "res(", "res h").
- Summary (line 11): "twisting … lowers its depth by res(fare(p, e)·ν_s)". This states the exact equation of 3.13(d) and is true when the residue is 0, so no change.
- 1.5(e), 3.14(e)/(g) and 4.19(f): each assumes res h > 0 or res(…) < res x as a hypothesis, rather than inferring it from a positive real. No change.
- The Layer 3 Examples line does not mention this Check. No change.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Check: depth nonincreasing for e > 0 | e > 0, load(e) moderate at d; a valid | fare(p, e)·ν_s = load(e)·log p·ν_s > 0 and moderate, so res ≥ res 0 = 0, and dep(a.twist e) = dep(a) − res(…) ≤ dep(a) | holds | new text |
| Check: strict iff residue > 0 | e = 1 versus e = n | e = 1: (log p)·ν_s/n tiny, so res 0 and the depths are equal; e = n at band (1, 2), t = 1: res((log p)/2) ≥ 1/4 | holds; e = 1 refutes the old Check | replaced |
| Check: e = 1, either sign | stated sign versus opposite sign | dep(a) − 0 = dep(a) + 0 | both give equality, so this case tests only the residue convention | new text |
| Check: the sign witness | live slot (1, 2), t = 1; a = canon; e = n; p = 2 | ν_s = 0.5; load = 1; fare·ν_s = (log 2)/2 = 0.3465736; dep(canon.twist n) = −0.3465736 (its image in R) < 0 = dep(canon) | holds | new text |
| Check: opposite sign excluded | the same witness | opposite sign gives +0.3465736 > 0; (c) gives drag(canon.twist n) ≤ drag(canon) = 0, so res ≤ 0 | contradiction, so the sign convention is pinned | new text |
| Witness slot is live | band (1, 2), t = 1 | s.b = 2, 1/s.a = 1, s.t = 1, all ≤ slotCap (RestrictionSpacesOfStationsPartII §1.1, Check) | holds | none |
| Junk value: an invalid or unstowed mode | \|load(shift a)\| > v(buoy) | stow(a) = canon, so dep = 0 | the new Check is restricted to valid a | none |

## Checks run

- Elaboration (`lake env lean` on `packages/RestrictionSpacesOfStationsPartV/Suggested.lean`, from the content checkout): exit 0. Exactly five warnings, "declaration uses `sorry`", at lines 65, 75, 86, 97 and 110, and nothing else. `Suggested.lean` was not changed in this round, so no binder changed and no `#check @name` comparison was needed. The elaborated signatures given to this round still apply.
- Dependency check:

      depcheck: 140 roadmaps, 698 edges, 0 problem(s)

- Section check:

      sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3)
      sections: 0 finding(s) against 179c54176f6d (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

- No gate failures were listed for this round. `additions.json` stays `{"additions": []}`. `design/plan.json`, `sources.toml` and `metadata.toml` are unchanged.

## For the maintainer

- The only change is one Check bullet of README 3.13. No Lean name, section id, `*Needs:*` line or statement changed, so other roadmaps are not affected.
- The new Check cites RestrictionSpacesOfStationsPartII §1.1 (its Check on the live cap) and HyperfiniteLengthCategoriesPartII §2.6(b). Section 3.13 already needs both on its *Needs:* line. They are read here from the board designs of those roadmaps.
- No new source was cited. Ownership against open pull requests did not arise, because nothing new is owned.

## Beyond the filed text

The replaced Check is added text, not part of the filed §13. It now states that the depth is nonincreasing (strictly decreasing only when the residue is positive), gives the e = 1 case, and gives the sign witness at the slot with band (1, 2), thickness 1 and e = n.

## Filed text

None touched. Filed §13(d) (dep(a.twist e) = dep(a) − res(fare(p, e)·ν_s) when load(e) is moderate at d) is carried unchanged at 3.13(d).
