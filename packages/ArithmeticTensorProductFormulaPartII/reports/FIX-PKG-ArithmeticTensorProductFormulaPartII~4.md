# FIX-PKG-ArithmeticTensorProductFormulaPartII~4

This round repairs the review REV-PKG-ArithmeticTensorProductFormulaPartII~3 of 669ea80. It has two findings, F01 (P1) and F02 (P2), one small correction, C01, and no format notes. Its tables call the findings R01 and R02. Its section "For the human reviewers" raises a licence question for humans. Nothing was changed for it.

Only `packages/ArithmeticTensorProductFormulaPartII/README.md` changed. `Suggested.lean`, `metadata.toml`, `sources.toml`, `design/plan.json`, `additions.json` and `additions/` are unchanged.

## F01 (P1) — applied

**What changed (old → new).** 7.4 *Needs:* and the Layer 7 Dependencies: "InfinitelyDivisibleLawsAndTriangularArrays Layer 3 (its section on the determination …, which ArithmeticTensorProductFormula adds)" → "ArithmeticTensorProductFormula 11.5". The 7.4 route step "Identification" now names ArithmeticTensorProductFormula §11.5(7).

**Same pattern elsewhere.**
- Summary: the determination now comes from ArithmeticTensorProductFormula. The InfinitelyDivisibleLawsAndTriangularArrays clause is gone, and LargeDeviations opens the remaining sentence.
- Scope and ownership: the line "which ArithmeticTensorProductFormula adds to InfinitelyDivisibleLawsAndTriangularArrays Layer 3" is removed. The general determination is added to the ArithmeticTensorProductFormula bullet, which already lists §11.5.
- Supplier contracts: a new entry "§11.5(7) … (7.4). Its case μ′ = B_0 is §11.5(6)" under From TauCetiRoadmap.ArithmeticTensorProductFormula. The section "From TauCetiRoadmap.InfinitelyDivisibleLawsAndTriangularArrays" is removed, because it had only this entry.

InfinitelyDivisibleLawsAndTriangularArrays is no longer named anywhere in the README.

**Evidence.**
- On main, Layer 3 of InfinitelyDivisibleLawsAndTriangularArrays ends at §3.7 ("The Lévy measure from the roots"), and "hinge" does not occur in its README.
- At the head of the base's open pull request, ArithmeticTensorProductFormula §11.5 (7) states the theorem used here. Its hypotheses: H a separable real Hilbert space; μ, μ′ s-finite Borel measures with no mass at 0; hinges integrable for both, with a common integral f(x, a); and a ↦ f(x, a) integrable on (0, ∞).
- The base says it states (7) itself and adds nothing to InfinitelyDivisibleLawsAndTriangularArrays.
- `roadmaps grep` for "by its hinge integrals" finds only that README, so it has one owner.
- Step 1 of "writing an addition" applies: the statement exists in a roadmap earlier in the merge order, so it is cited and nothing is added.

**The hypotheses cover the use in 7.4.**
- E is finite-dimensional, so it is a separable real Hilbert space.
- μ from the central projection and ν_T (1.1, restricted to E ∖ {0}) are s-finite and have no mass at 0.
- Their hinge integrals agree: both equal hc(‖x‖, a/T), by the route step "Central projection" and by 1.5(f).
- These integrals are integrable in a: ∫_0^∞ hc(‖x‖, a/T) da = T·‖x‖²·π²/6, which is ≈ 1.644934 at T = ‖x‖ = 1. At x = 0 they are 0.

**Form.** The Needs line keeps the README's form for the base, the full name with a bare id, as on every other Needs line that cites the base. The base is now in an open pull request (#7719), so the signed form would also resolve. Restoring the signs on all these lines is a pure form change, left for the port.

## F02 (P2) — applied

**What changed (old → new).** 6.3(c), last tap rule: "for a multiplicative map f of A into a commutative K-algebra" → "for a multiplicative map f with f(1) = 1 of A into a commutative K-algebra". The counterexample was added as a negative-control Check under 6.3: "*f(1) = 1 is needed in the last tap rule.*"

**Evidence (recomputed).**
- Take A = K and f(c) = (c, 0) into K × K. This f is multiplicative, and f(1) = (1, 0). Take x = 0.
- f(tap(s, b, 0)) has value (1, 0) at word 0 and (0, 0) at every other word (6.1: values x^n, score b·n).
- tap(s, b, f(0)) has value (0, 0)⁰ = (1, 1) at word 0.
- Take the reader with one word, score 0 and value the second projection. The first bill is the price of the zero tensor, −∞ (5.2(a), first clause). The second bill is ≥ ln v(1) + 0 = 0 (5.2(a), second clause, at the pair of words (0, 0) of score 0).
- With f(1) = 1 the rule holds: f(x⁰) = f(1) = 1 = f(x)⁰, and f(xⁿ) = f(x)ⁿ for n ≥ 1 by induction, so the two devices are equal.
- This agrees with the library's hypothesis `MonoidHomClass` on `tap_map` (OAI26lib RankCircuits/Bose/Tap.lean).

**Same pattern elsewhere.**
- The only other use of "multiplicative" (3.2, "the ℓ¹ norm is multiplicative under ⊗") is unrelated.
- "Images of stocks under K-algebra maps" (6.3(b)) already takes unital maps.
- `Suggested.lean` states no device rule.

This corrects the filed statement §6(c) (see the Filed text row below).

## C01 — applied

3.1, the support bound: "For finite X this is §2.2(b) there, and the support has at most log₂|X| sites" → "For finite X this is §2.2(b) there. For finite nonempty X the support has at most log₂|X| sites, and for X = ∅ it is empty."

This agrees with ArithmeticTensorProductFormula §2.2(b) at its head, which makes the bound for nonempty X and says the support of the empty layout is empty.

## Adversarial pass on the changed text

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 3.1 support bound | X = {0}; X = {0, 1}; \|X\| = 3; X = ∅ | log₂1 = 0 and the support is empty (every relation on a singleton is full); ≤ 1 site; 2 sites would need \|X\| ≥ 2² = 4 > 3, so ≤ 1 ≤ 1.585; the support is empty, and log₂ 0 is undefined | holds once X = ∅ is treated apart | C01 |
| 6.3(c), last rule, f(1) ≠ 1 | f(c) = (c, 0), x = 0, reader = second projection | bills −∞ and ≥ 0 | false without f(1) = 1 | hypothesis added, Check added |
| 6.3(c), last rule, f(1) = 1 | identity; Frobenius x ↦ x^p in characteristic p; n = 0, 1, 2 | f(x⁰) = 1 = f(x)⁰; (xⁿ)^p = (x^p)ⁿ; the devices are equal | holds | none |
| 7.4, identification through base §11.5(7) | T = ‖x‖ = 1; x = 0; dim E = 0 | ∫_0^∞ hc da = π²/6 ≈ 1.644934 < ∞; f(0, a) = 0; E ∖ {0} = ∅, so both measures are 0 | hypotheses of (7) met | citation re-pointed |
| base §11.5(7), its own negative Check | ν = k^(−5/2) dk on (1, ∞) | f(1, 1) = 4/3, but ∫ f(1, a) da = ∞ | integrability in a is a real hypothesis; ν_T meets it | none |

No Check or worked example of the README uses the changed objects in another way. The Layer 2 Check "Integrability in a" and the route of 2.1 already use §11.5(6) of the base, which is unchanged.

## Checks run

Elaboration: `lake env lean packages/ArithmeticTensorProductFormulaPartII/Suggested.lean`, run from the content checkout. It exits 0 with ten warnings, all "declaration uses `sorry`", at lines 92, 102, 113, 141, 245, 254, 305, 410, 431 and 451. `Suggested.lean` is unchanged. The elaborated signatures of its 44 declarations, at this head, show no lost binder, so no `#check` comparison needed redoing.

Dependency check (gate --depcheck):

```text
depcheck: 72 roadmaps, 267 edges, 0 problem(s)
```

Section check (gate --sections):

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); PlanarPricesInPositiveCharacteristic (#7654 at 36ed10d); SpectralPointsOfPlacedTensors (#6836 at ccb2323)
sections: 0 finding(s) against d29c2ff0faec (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Citation resolution: `roadmaps resolve` finds only StandardDistributions §11.6 and §3.11. These are the two units this package adds (`additions.json`), not missing sections.

No gate failures were listed for this round.

## Supplier citation changed

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 7.4 | ArithmeticTensorProductFormula §11.5 (clause (7)) | yes, at the head of #7719 | yes | separable real Hilbert space, s-finite, no mass at 0, hinges integrable in a |

## For the maintainer

- InfinitelyDivisibleLawsAndTriangularArrays is no longer a supplier of this roadmap. `design/plan.json` still names it: its supplier list (InfinitelyDivisibleLawsAndTriangularArrays, "the addition ArithmeticTensorProductFormula makes to Layer 3") and a section need "roadmap:InfinitelyDivisibleLawsAndTriangularArrays §3.8". This brief lets the repair edit only the plan's `gaps` list, so these lines stand. They describe a placement the base has since withdrawn.
- No name that other roadmaps cite changed. No Lean name changed.
- The Needs lines cite the base in the bare form (full name, no `§`). The base is now in an open pull request, so the signed form resolves too. The port can restore the signs mechanically.

## Filed text

| Filed section (board issue 40700) | Where now | Result |
| --- | --- | --- |
| §2 | 2.1(a)–(e) | same statements. The filed addition to "IDL §3.2" (the general determination by hinge integrals) follows its text to where the board has placed it: ArithmeticTensorProductFormula §11.5(7), stated there, no longer an addition of that package to InfinitelyDivisibleLawsAndTriangularArrays (F01). 2.1 uses its case §11.5(6), unchanged. |
| §3 | 3.1 | same statements. The README's support bound, which is not filed text, now holds X = ∅ apart (C01). |
| §6 | 6.3(c) | corrected: F02. Filed: "f(tap(s, b, x)) ≡ tap(s, b, f(x)) for a multiplicative map f of A into a commutative K-algebra". Now: "… for a multiplicative map f with f(1) = 1 of A into a commutative K-algebra". The other rules of §6(c) are the same. |
| §7 | 7.4 | same statements. The filed route's "the addition in §2 gives μ = ν_T" now cites ArithmeticTensorProductFormula §11.5(7) (F01). |

## Beyond the filed text

- 6.3: one negative-control Check, the counterexample for f(1) ≠ 1.
- Exact supplier contracts: the entry ArithmeticTensorProductFormula §11.5(7).
