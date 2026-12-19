# FIX-PKG-ArakelovDegreesOnArithmeticGaussianGeometries~3

One review (REV-PKG-ArakelovDegreesOnArithmeticGaussianGeometries~2) with one finding, F01 (P2). Its Summary calls the same finding R01. There are no small corrections and no format notes. The finding is correct and is applied. Only `packages/ArakelovDegreesOnArithmeticGaussianGeometries/README.md` changed (four lines). `Suggested.lean`, `metadata.toml`, `sources.toml`, `design/plan.json`, `additions.json` and `additions/` are unchanged.

## F01 (P2) — applied

1.1, Check "The correction term" now assumes "M has mass 1, so that r(W) = o and r(W²) = o² (ArithmeticGaussianGeometries §2.1(d))" and gains a mass-0 negative control (every term 0). Check "Scalars" now assumes mass 1 and nonzero integers q, q′. Layer 1 Examples: "diag(1, ℓ) and (1 0)" → "… at mass 1".

## Evidence for F01

I read ArithmeticGaussianGeometries §2.1 at the head of its board pull request. Its clause (d), r(W^ι) = o^ι, is stated "if M has mass 1". Its clause (e) and the route give only r(W) ⊆ o with lr(r(W)) = mass. Since 1.1 now allows any mass, the Check's values rel(o², o ⊕ ℓ·o) = 1 need mass 1. At mass 0 they are rel(0, 0) = 0.

## Pattern elsewhere

- *Scalars* (1.1). It cites ArithmeticGaussianGeometriesPartII §3.2(e). That section stands under its Layer 3's standing hypothesis of mass 1, and it assumes an integer q ≠ 0. The Check now states both. Without them, q = 0 gives v(0) = ∞ and S ∩ ker 0 = S, so the kernel term is not 0.
- *s = 0* (1.1). It uses only r(0) = 0 (§2.1(a)), which holds at every mass. No change.
- The Checks of 1.2 and 1.3, and 1.4 with Layers 2–7, are not affected. 1.2 and 1.3 assume mass 1, and 1.4 and Layers 2–7 work on 𝔄, which has mass 1.
- The sentence "1.1 holds for M of every mass" stays. It is about the statement, and the statement is unchanged.
- *Needs:* and Dependencies already list ArithmeticGaussianGeometries §2.1 and ArithmeticGaussianGeometriesPartII Layer 3, so no line changed.

## Checks run

**Elaboration.** I ran `lake env lean` on `packages/ArakelovDegreesOnArithmeticGaussianGeometries/Suggested.lean` from the content checkout. There were no errors and eight warnings, all `declaration uses sorry`:

```
Suggested.lean:917:8: warning: declaration uses `sorry`
Suggested.lean:1009:8: warning: declaration uses `sorry`
Suggested.lean:1056:8: warning: declaration uses `sorry`
Suggested.lean:1094:8: warning: declaration uses `sorry`
Suggested.lean:1106:8: warning: declaration uses `sorry`
Suggested.lean:1122:8: warning: declaration uses `sorry`
Suggested.lean:1156:8: warning: declaration uses `sorry`
Suggested.lean:1198:8: warning: declaration uses `sorry`
```

No `TauCeti.*` object file was missing, so nothing was built.

**Signature pass.** I made a scratch copy of the file and added `#check @name` for all 11 of the roadmap's own declarations. It elaborated in one run with no error. The types are those of the file as reviewed, since the file did not change. `IsSaturatedRealisation.imageDefect_cocycle` still has no mass hypothesis, which matches 1.1(b) at every mass. No binder is lost.

**Dependency check** (after the edit):

```
depcheck: 46 roadmaps, 158 edges, 0 problem(s)
```

There is no UPWARD or CYCLE line. No supplier was added.

**Ownership against open work.** No new construction was added. The new text cites only sections the README already cited.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1, Check "The correction term" | ArithmeticGaussianGeometries §2.1(d) | yes (board package, head of its pull request) | yes | r(W^ι) = o^ι if M has mass 1 |
| 1.1, Check "The correction term" | ArithmeticGaussianGeometries §2.1(a) | yes | yes | r(0) = 0; pure, nested and of equal local rank 0 forces equality (route of (a)) |
| 1.1, Check "The correction term" | LatticeSystemsWithRealScalingAndPlaces §7.2 | yes (open head) | yes | rel(o^ι, p·o^ι) = v(det p) for det p ≠ 0 |
| 1.1, Check "Scalars" | ArithmeticGaussianGeometriesPartII §3.2(e) | yes (open head) | yes, at mass 1 | ldef_r(q·t, S) = ldef_r(t, S) + v(q)·rank(tS) for integer q ≠ 0, under Layer 3's mass 1 |

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Check "correction term" at mass 1 | ℓ = 2, t = diag(1, 2), s = (1 0), S = W² | st = (1 0): rel(o, o) = 0; ldef(s, W²) = 0; ldef(t, W²) = rel(o², o ⊕ 2o) = v₂(2) = 1; S ∩ ker(st) = 0 ⊕ W, ldef(t, 0 ⊕ W) = 1; 0 + 1 = 0 + 1 | holds | mass 1 stated |
| same at mass 0 | zero system, r = 0 | rank(S) ≤ card ι·0 = 0, r(S) = 0; all four terms rel(0, 0) = 0; 0 + 0 = 0 + 0 | (b) holds, the values 1 fail | negative control added |
| same at mass m ∈ (0, 1) | general r | ldef(t, W²) = rel(r(W), ℓ·r(W)) = v(ℓ)·lr(r(W)) = m, kernel term m: 0 + m = 0 + m | not used by the Check, which takes mass 1 | none |
| Check "Scalars" | q = 2, q′ = 3, scalar condition at 2, S = W | left: ldef(6, W) + ldef(3, 0) = 1 + 0; right: ldef(2, 3W) + ldef(3, W) = 1 + 0 | holds | none |
| same with q = 0 | q = 0, q′ = 2, at 2 | left: ldef(0, W) + ldef(2, W ∩ ker 0) = 0 + 1; right: ldef(0, 2W) + ldef(2, W) = 0 + 1; the Check's value (v(0) + 1)·1 = ∞ is wrong, and the kernel term is not 0 | (b) holds, the Check fails | q, q′ ≠ 0 stated |
| Examples line of Layer 1 | mass 1 against mass 0 | kernel term 1 against 0 | true at mass 1 | "at mass 1" added |
| Check "s = 0" | mass 0 and mass 1 | ldef(0, ·) = rel(r(0), 0) = 0 at every mass; both sides ldef_r(t, S) | holds | none |

## For the maintainer

- No section id, heading, layer or Lean name changed. No other roadmap's citation is affected.
- ArithmeticGaussianGeometries §2.1 was read at the head of its board pull request (`[Package] ArithmeticGaussianGeometries: submission`). The board checkout has no README for that package.
- I found nothing suspicious in the review text.
