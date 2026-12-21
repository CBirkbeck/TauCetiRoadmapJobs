# FIX-PKG-ArithmeticTensorProductFormulaPartII~2

Repair of the review REV-PKG-ArithmeticTensorProductFormulaPartII of 8387504: one finding (F01, P2), no small corrections and no format notes. The review calls the same finding R01 in its tables. Its section "For the human reviewers" lists nothing.

File changed: `packages/ArithmeticTensorProductFormulaPartII/README.md` (one sentence added to the Scope and ownership paragraph on 4.5). `Suggested.lean`, `metadata.toml`, `sources.toml`, `design/plan.json`, `additions.json` and `additions/` are unchanged.

## F01 (P2) — disputed

**The claim.** The general CN inequality of 4.5(f) "already belongs to" ArithmeticTensorPricesPartII §6.2, route step 2. The review asks that 4.5(f) become a citation of that step, with ArithmeticTensorPricesPartII named as its owner.

**What is right.** The mathematics agrees. Step 2 of the route of ArithmeticTensorPricesPartII §6.2 concludes the inequality for every member d of a class with the hypotheses of 4.5(f), with the same fraction convention: o at fraction t has d(o, x) = t·d(x, y), and the weight (1 − t) falls on x. The review's Euclidean witness gives 1 ≤ 1 on both sides. No statement of 4.5 or 4.6 is false.

**Why the ownership move is not applied.** ArithmeticTensorPricesPartII was read at the head of its open pull request, 571f6d5:

- §6.2 states (a) and (b) only. Its "Prove:" paragraph (`TauCetiRoadmap/ArithmeticTensorPricesPartII/README.md` lines 569–579) concludes (a), membership of the Euclidean plane, and (b), the Kirszbraun-type extension. Its Lean is `IsWireMetricClass.dist_mem`, which "states (a)" (line 581; `Suggested.lean` lines 585–594, docstring "README 6.2(a)").
- The inequality for every member appears only inside the route: in step 2 (line 588), and as a tool in step 4 (line 590).
- That roadmap's Scope lists the CN inequality among what it does not restate (CATZeroSpaces §§1.1, 2.1, 6.2; line 979). It lists "the curvature of price spaces beyond 6.1–6.2" as owned by no roadmap (line 988). A search of all roadmaps for "CN inequality", on main and at the open heads, finds no other statement of the inequality for such classes.

A route does not bind the proof: "A proof sketch names a route and its inputs; it does not make the route mandatory." An implementer may prove (a) and (b) another way and never state the inequality for a general member. A citation of §6.2 for (f) would cite a section that does not state what 4.6 uses. The review rules call that "written as if supplied" (P2).

The filed text asks for exactly the statement 4.5 makes:

- Its §4 Needs read "with the addition to AP2 §6.2 (its route step 2 as a statement): every member d of a class 𝒞 as in 6.2 satisfies the CN inequality …".
- Its "Why it matters" lists "the CN clause of the tensor-free metric theorem (ArithmeticTensorPricesPartII §6.2)" among the general additions its Needs carry.

So the filer read the route step as something ArithmeticTensorPricesPartII does not state, and filed its statement as an addition. Filed additions are carried as filed. Because the supplier is a roadmap still in a pull request, the brief's rule applies: "state the statement in this roadmap, in a section of its own, with a sentence saying in which roadmap and layer it belongs". That is what 4.5 does in its opening paragraph and in Scope and ownership. The review's sentence "it does not prevent consuming the result it already states" assumes a statement that §6.2 does not contain.

**No second proof is scheduled.** 4.5's Needs line cites ArithmeticTensorPricesPartII §§6.1 and 6.2, so 4.5 comes after §6.2. If §6.2 is proved along its route, its step 2 is the proof of 4.5(f). Its route sentence already says so: "Route: steps 1 and 2 of the route of ArithmeticTensorPricesPartII §6.2." Downstream, the filed Parts V and VI of this family cite this roadmap's CN clause 4.5(f) (Downstream consumers), so it needs a stated owner.

**What changed (old → new).** Scope and ownership, the paragraph on 4.5. A sentence was added after "…and says where it belongs.": "ArithmeticTensorPricesPartII §6.2 states its parts (a) and (b) only; the inequality appears there inside their proof, as step 2 of its route, and no statement of that roadmap carries it. 4.5 needs §6.2, so it comes after it, and a proof of §6.2 along that route proves 4.5 with the same argument." Statements, Checks, Needs and Lean are unchanged.

## Checks

- **Elaboration.** `lake env lean packages/ArithmeticTensorProductFormulaPartII/Suggested.lean`, run from the content checkout: exit 0. Output: 10 lines, each "declaration uses `sorry`", at lines 92, 102, 113, 141, 245, 254, 305, 410, 431 and 451. No errors. No Tau Ceti module needed building.
- **Binders.** `Suggested.lean` is unchanged. The worker's `signatures.md` was compared again: 44 declarations, none with a lost section binder. No `#check` rerun was needed.
- **Dependency check** (`gate --depcheck … --movable`):

```text
depcheck: 70 roadmaps, 259 edges, 0 problem(s)
```

- **Section check** (`gate --sections`):

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); ArithmeticTensorPricesPartII (#6991 at 571f6d5); PlanarPricesInPositiveCharacteristic (#7654 at 36ed10d); SpectralPointsOfPlacedTensors (#6836 at ccb2323)
sections: 0 finding(s) against 18fd259ddd45 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD, CYCLE, UNRESOLVED or HELD line.

## Adversarial pass on the changed text

The new sentence is a claim about a supplier and about scheduling, not new mathematics. Every 4.5 Check was recomputed against it.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| "§6.2 states (a) and (b) only; no statement of that roadmap carries the inequality" | ArithmeticTensorPricesPartII README and Suggested.lean at 571f6d5, searched for `t(1 − t)`, "CN" and squared distances | matches only in route steps 2 and 4 of §6.2, in Scope line 979 and contracts line 1035 (citations of CATZeroSpaces), and the chord inequality in the route of 9.0(b); the Lean's only §6.2 theorem is `IsWireMetricClass.dist_mem` = (a) | true | sentence added |
| "4.5 needs §6.2, so it comes after it" | 4.5's Needs line; section check | Needs: ArithmeticTensorPricesPartII §§6.1 and 6.2; CATZeroSpaces §§1.1 and 6.2; Mathlib `InnerProductSpace.ofNorm`. Section check: 0 findings | true | none |
| "a proof along that route proves 4.5": same hypotheses and convention | class: closed, pull-backs, positive multiples, insertion at every fraction, laws of 6.1, in both texts. Fraction t at o: d(o, x) = t·d(x, y) in both. Endpoints t = 0 (o = x) and t = 1 (o = y) | t = 0: d(x, z)² ≤ d(x, z)² + 0 − 0; t = 1: d(y, z)² ≤ 0 + d(y, z)² − 0; both equalities in both texts | conventions agree | none |
| 4.5 Check, Euclidean | x = (0, 0), y = (2, 0), o = (1, 0), z = (1, 1), t = 1/2 | 1 against (1/2)·2 + (1/2)·2 − (1/4)·4 = 1 | equality | none |
| 4.5 Check, tripod | centre o, legs of length 1 to x, y, z | 1 against (1/2)·4 + (1/2)·4 − (1/4)·4 = 3 | holds | none |
| 4.5 Check, ℓ∞ | a = (0, 0), b = (2, 0), m = (1, 1), z = (1, −1); d∞(a, m) = 1 = d∞(m, b), d∞(a, b) = 2 | 4 against (1/2)·1 + (1/2)·1 − (1/4)·4 = 0 | fails, so ℓ∞ is excluded, as the Check says | none |

## Ownership against open work

The CN inequality for classes of pseudometrics was searched by object (`roadmaps grep 'CN inequality'`, main and every open head). It is in CATZeroSpaces §1.1 on main (midpoints in CAT(0) spaces), in ArithmeticTensorPricesPartII only inside the §6.2 route, and in metric-space settings of other roadmaps: ContinuousRankLatticesAndFiltrationsPartII, HarmonicMapsDictionary, CATZeroSpacesPartII and others. None of them states it for a class of pseudometrics with insertion. 4.5 stays this roadmap's own section, cited by the filed later parts.

## Beyond the filed text

Nothing new. The repair adds one sentence to Scope and ownership, explaining why 4.5(f) is stated here.

## For the maintainer

- No name or id changed. 4.5(f) and 4.6(c) keep their ids and statements. `price_dist_sq_le_of_between` is unchanged. No roadmap on main or at an open head cites this roadmap yet. Parts V and VI of the family are filed with citations of the CN clause here.
- If ArithmeticTensorPricesPartII ever states the inequality for every member as a section of its own, 4.5(f) should become a citation of that section. Today no statement there carries it.
- The review text contains no suspicious instructions.

## Filed text

| Filed section (board issue 40700) | Where now | Result |
|---|---|---|
| §4 | 4.1–4.6; 4.5(f) the filed addition to AP2 §6.2 ("its route step 2 as a statement") | same: 4.5(f) stays this roadmap's own section, stated here because its supplier is still a pull request. A Scope sentence says why it is not carried as a citation of §6.2's route (F01 disputed). |
