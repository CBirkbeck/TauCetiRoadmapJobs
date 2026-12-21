# FIX-PKG-ArithmeticTensorProductFormula~5

Repair of the review REV-PKG-ArithmeticTensorProductFormula~4 of the package `packages/ArithmeticTensorProductFormula`. The review has two findings (F01, F02), no small corrections and no format notes. Its scope warning and its section for the human reviewers raise no finding, and nothing changes because of them.

## F01 (P2) — applied

Verified. A view of X = ∅ with one site a has only the full relation at a, so its support is empty. But `Quotient (V a)` of an empty type is empty, so `ClassTuple V` (all sites) has 0 elements, while the tuples over the empty support are 1. So "those outside the support contributing one class each" is false for X = ∅ whenever there is at least one site. For nonempty X it is true: the full relation on a nonempty set has exactly one class.

Change (§3.2, the paragraph on Suggested.lean):
- Old: "`ClassTuple`, run over all sites, those outside the support contributing one class each; …"
- New: "… run over all sites; …". Then: for nonempty X each site outside the support contributes one class, so the tuples correspond to those over the support, with the same data at every site, and the two expansions have equal price by law (4), applied both ways. For X = ∅ both expansions are 0, of price −∞ by law (1).

I added a §3.2 Check, "Tuples of the empty set", with the review's instance: sizes 1 and 0, and price −∞ both ways. The Lean definition is unchanged, as the review asks. The `ClassTuple` docstring ("one class at each site") describes a tuple and is true.

Pattern search: "one class", "outside the support", "tuples of classes", "X = ∅" and "empty layout" across the README and Suggested.lean.
- §2.2 (the support-indexed product and its empty-layout Check) already restricts the bijection to nonempty X.
- The routes of §2.4 and §2.5 treat X = ∅ separately through law (1).
- §8.2 "One class" is about label classes, a different object.
- No other occurrence.

## F02 (P2) — applied

Verified. The opening asked only for "a tariff with nonarchimedean absolute value". But §2.1 requires a nonarchimedean |·| only when the flag is off, and §2.4 and `isPrice_iff_isLocalPrice` (`hC : C.arch = false`) need the flag off.

The review's counterexample is right. Take K = 𝔽₂ with the trivial absolute value, the flag on, λ = 1 and W = 0. Then P(T) = ln √(number of nonzero entries) is a price at this tariff:
- laws (1)–(3) hold because supports multiply under ⊗;
- law (4) is ‖AT‖₂ ≤ ‖A‖_op·‖T‖₂;
- law (5) holds at width c_C = ½ because block members have disjoint supports;
- law (6) holds because moving a leg changes no entry.

At one site, P(e₁) = P(e₂) = 0 and P(e₁ + e₂) = ½ ln 2. A local price for the trivial absolute value at width 0 must give max(0, 0) = 0 there (ArithmeticTensorPrices §8.4, and §9.1: all legs at one site give the entry size 0).

Change:
- Summary, line 7: "At a tariff with nonarchimedean absolute value |·| and scale λ" → "At a nonarchimedean tariff, one whose archimedean flag is off, with absolute value |·| and scale λ".
- Same pattern, line 9: "for every nonarchimedean tariff" → "for every nonarchimedean tariff (flag off)". The term is defined only in §2.1, so a reader of the opening could take it in the same wrong sense.
- I added a negative-control Check to §2.4, "The flag, not the absolute value, decides", carrying this counterexample.

Pattern search for "nonarchimedean absolute value", "nonarchimedean tariff" and "flag off" across the README, Suggested.lean and additions/: every other occurrence uses "nonarchimedean tariff" in the sense of §2.1 (flag off). The Lean statements carry `C.arch = false` explicitly: `isPrice_iff_isLocalPrice` and `exists_abs_volumePerRow_switch_sub_le`. No other change.

## Checks

**Elaboration.** `lake env lean packages/ArithmeticTensorProductFormula/Suggested.lean`, run from the content checkout, exited 0. Its only output is nine warnings ``declaration uses `sorry` ``, at lines 91, 101, 392, 405, 533, 542, 555, 569 and 608, the nine headline theorems. No Tau Ceti module needed building.

**Signatures.** `Suggested.lean` is unchanged in this round, so `#check` was not re-run. The elaborated signatures in the worker's signatures file still apply.
- The three declarations it flags as having lost a binder are `pad`, `groupAlong` and `toBits`. They lack a `Field K`, which their bodies do not use: rearranging coordinates and dividing a price by ln 2 need no field structure.
- The two dictionaries keep `C.arch = false`, respectively `C.arch = true`.

**Dependency check:**

```text
depcheck: 66 roadmaps, 235 edges, 0 problem(s)
```

**Section check:**

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: SpectralPointsOfPlacedTensors (#6836 at ccb2323); ArithmeticTensorPricesPartII (#6991 at 571f6d5)
sections: 0 finding(s) against 73c82ecef7e1 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Citation leads.** ArithmeticTensorPrices §§8.6, 8.7 and MeanWidthAndCauchyFormulas §3.4 are the ids of this package's own supplier additions (`additions.json`), unchanged this round. `Tariff.vecNorm` is declared in `Suggested.lean`.

**Gate failures listed by the brief:** none.

**Ownership.** No new construction, target or citation was added, so no ownership search was needed. No `*Needs:*` line changed.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §3.2: for nonempty X, the all-site tuples ≅ the support tuples, preserving data | X = {0,1}, sites {a, b}, ~_a equality, ~_b full; X = {00,01,10} with a first letter, b second, plus site c full | first: support {a}, all-site tuples 2·1 = 2, support tuples 2; second: 2·2·1 = 4 against 2·2 = 4 | bijection; the factor at each site compares classes, a permutation of operator norm 1 for both norms, charge(1) = 0 | sentence rewritten |
| §3.2: X = ∅ | one site a; S = ∅ | one site: all-site 0, support 1, both expansions 0, price −∞; S = ∅: all-site 1 = support 1, expansion 0 (empty sum), price −∞ | price −∞ in every case; the one-class claim fails only with a site | sentence qualified, Check added |
| §3.2 new Check | X = ∅, one site | \|Quotient (⊤ on ∅)\| = 0, so 0 tuples against 1 empty tuple | true, and it separates the all-site carrier from the support-indexed one | added |
| Summary line 7, (d) of §2.4 | 𝔽₂, trivial \|·\|, flag on, λ = 1, W = 0, atom_a({1,2}) | P(e₁) = ln 1 = 0, P(e₂) = 0, P(e₁+e₂) = ln √2 = 0.3465735903 = ½ ln 2; soft_(1/2)(0,0) = ½·ln(e⁰+e⁰) = ½ ln 2 (law 5 holds); a local price at width 0 needs soft₀(0,0) = 0 ≠ ½ | the old hypothesis admits a counterexample; the flag-off hypothesis excludes it (flag off forces max norm, so P = entry size 0) | reworded |
| same, flag off | 𝔽₂, trivial, flag off, λ = 1, W = 0, entry size | P(e₁+e₂) = ln max(1,1) = 0 = max(0,0) | dictionary holds | none |
| §2.4 new Check, law (3) | a ∈ {0, 1} | a = 1: charge(1) = 0, P unchanged; a = 0: P(0) = −∞ = charge(0) + P(T) | holds | added |
| §2.4 new Check, law (5), larger family | three disjoint members with 1, 2, 3 nonzero entries | P_i = ½ ln 1, ½ ln 2, ½ ln 3; soft_(1/2) = ½ ln(1+2+3) = ½ ln 6 = P(sum) | holds | none |
| §2.4 new Check against §2.5 | same tariff, flag on | P/ln 2 = log₂‖T‖₂, the ℓ² size of the §2.5 Checks at λ = 1, W = 0 | consistent: this price lies on the archimedean side of the dictionary | none |
| Summary line 9 | none new: term clarified only | `exists_abs_volumePerRow_switch_sub_le` has `C.arch = false` | agrees with the Lean statement | "(flag off)" added |

## Beyond the filed text

- §2.4: the Check "The flag, not the absolute value, decides" (a negative control for the dictionary).
- §3.2: the sentence relating the all-site tuples of `ClassTuple` to the support-indexed tuples, and the Check "Tuples of the empty set".

## Notes for the maintainer

- No Lean declaration, section id, `*Needs:*` line or supplier addition changed. No name that another roadmap cites changed.
- The review's scope warning, and its note for the human reviewers on the generality of the invariant-measure and hinge additions, are left for humans.

## Filed text

| filed section | where in the roadmap | disposition |
|---|---|---|
| §2 ((d): "Let C be nonarchimedean", the flag off) | §2.4; the Summary's second headline | same. The statement of §2.4 is unchanged. The Summary's paraphrase now carries the filed hypothesis (flag off) instead of a weaker one (F02) |
| §3 ((a): expansions on the layout of tuples of classes) | §3.2 | same. The definition is unchanged; only the added explanation of the Lean carrier was qualified for X = ∅ (F01) |

No other filed section was touched.
