# FIX-PKG-ArithmeticTensorProductFormula~6

Repair of the review REV-PKG-ArithmeticTensorProductFormula~5 of the package `packages/ArithmeticTensorProductFormula`. The review has two findings (F01, F02), no small corrections and no format notes. Its scope warning and its section for the human reviewers raise no finding, and nothing changes because of them.

## F01 (P2) — applied

Verified. §9.1 allows an occupation n when q = 0 or n < q, and `occupationPartition` sums over `{n : ℕ // q = 0 ∨ n < q}`. The hinge identity of 9.5(f) applies at q = 0 for a > 0. Read literally, the opening's "occupations below q" gives the empty sum at q = 0, so Z_0(1) = 0. The true value is 1/(1 − e⁻¹) ≈ 1.581977, and ln Z_0(1) ≈ 0.458675 is the hinge integral, as the Checks of 9.1 and 9.5 compute.

Change (Summary, third headline):
- Old: "Z_q the partition function of occupations below q".
- New: "Z_q the partition function over all occupations n ≥ 0 when q = 0, and over those below q when q ≥ 1".

Pattern search: "below q", "occupation", "Z_q", "Z_0" and "partition function" across the README, `Suggested.lean` and `additions/`. Every other occurrence (the 9.1 definition, 9.1 Checks, 9.5(f)–(g), 11.5, 11.7, 13.1, the worked examples and the `occupationPartition` docstring) already treats q = 0 as the uncapped sum. No other change.

## F02 (P2) — applied

Verified. ArithmeticTensorPrices §9.2(b) gives the wire E_ab(q) the value W({a, b})·log₂ q, so ln 2 times it is W({a, b})·ln q. At the Gaussian width with ‖a − b‖ = 1 and q = 1, that value is 0, and so are the entry size and a cut price. The strict inequality "‖a − b‖·ln q > 0" therefore needs q ≥ 2.

Change (§2.3, last Check):
- Old: "the wire between two distinct points a, b must have value ‖a − b‖·ln q > 0".
- New: "the wire on q ≥ 2 letters between two distinct points a, b must have value ‖a − b‖·ln q > 0".

The general wire formula is unchanged. At q = 2 and distance 1 the Check now separates ln 2 ≈ 0.693147 from 0.

Same pattern, §2.3 first Check (the entry size). The diagonal Σ_(j<q) ⊗_(a∈u) e_j separates the entry size from law (5) only when W(u)·ln q > 0, so q ≥ 2 is needed there too.
- Old: "The diagonal … has entry size 0, while law (5) asks for W(u)·ln q".
- New: "For q ≥ 2 the diagonal … has entry size 0, while law (5) asks for W(u)·ln q > 0".

Pattern search: "ln q", "log₂ q" and "q letters" across the README, `Suggested.lean` and `additions/`. The other wire statements (§2.3 cut prices, §4.4 relocation, the worked examples, the archimedean-local-prices addition and the `Suggested.lean` docstring at law (6)) are equalities or upper bounds. They are true for q = 1 and claim no strict positivity. No other change.

## Checks

**Elaboration.** `lake env lean packages/ArithmeticTensorProductFormula/Suggested.lean`, run from the content checkout, exited 0. Its only output is nine warnings ``declaration uses `sorry` ``, at lines 91, 101, 392, 405, 533, 542, 555, 569 and 608, the nine headline theorems. No Tau Ceti module needed building.

**Signatures.** `Suggested.lean` is unchanged in this round, so `#check` was not re-run, and the signatures in the worker's signatures file still apply. The three declarations it flags as having lost a binder are `pad`, `groupAlong` and `toBits`. Each lacks a `Field K` that its body does not use: rearranging coordinates and dividing a price by ln 2 need no field structure.

**Dependency check:**

```text
depcheck: 66 roadmaps, 235 edges, 0 problem(s)
```

**Section check:**

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: SpectralPointsOfPlacedTensors (#6836 at ccb2323); ArithmeticTensorPricesPartII (#6991 at 571f6d5)
sections: 0 finding(s) against 784cd2cc8ac9 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Gate failures listed by the brief:** none.

**Ownership.** This round adds no construction, target or citation, so no ownership search was needed. No `*Needs:*` line, section id, Lean declaration or supplier addition changed.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Summary: Z_q in the hinge identity | q = 0, a = 1, ‖u‖ = 1; q = 3, a = 0; q = 1, a = 0 | Z_0(1) = Σ_(n≥0) e^(−n) = 1/(1 − e⁻¹) = 1.5819767; ln = 0.4586751 = Σ e^(−n)/n (hinge integral, 9.5 Checks). Z_3(0) = 3. Z_1(0) = 1, ln = 0 = ∫ ⟨e, x⟩⁺ dB_1 (9.5(f)–(g); B_1 = 0, since β_1 = β − β). The old wording at q = 0 gives the empty sum, 0 | the new wording agrees with 9.1, 9.5(f)–(g) and `occupationPartition`; the old one fails at q = 0 | reworded |
| Summary: q = 0, a = 0 | the hinge identity's hypothesis | excluded by "a > 0, or q ≥ 1 and a ≥ 0"; ∫ ⟨e, x⟩⁺ dB_0 = ∞ (9.5 Checks) | the new wording claims nothing there | none |
| §2.3 Euclidean-price Check | ‖a − b‖ = 1 with q = 1, q = 2, q = 3 | q = 1: 1·ln 1 = 0, entry size 0, cut price 0 (no separation). q = 2: ln 2 = 0.693147 > 0. q = 3: ln 3 = 1.098612 > 0 | strict only for q ≥ 2 | "on q ≥ 2 letters" added |
| §2.3 entry-size Check | u = {a, b}, W(u) = 1, nonarchimedean C (c_C = 0), q = 1 and q = 2 | q = 1: the diagonal is e₀ ⊗ e₀, entry size 0, law (5) gives soft_1(0) = 0 (no separation). q = 2: entry size max(0, 0) = 0, law (5) gives soft_1(0, 0) = ln 2 = 0.693147 | separation needs q ≥ 2 | "For q ≥ 2 … > 0" added |
| same, block family | q = 2, members e₀⊗e₀ and e₁⊗e₁ | nonzero only at (0,0) and (1,1); data at a is 0 and 1, distinct | a block family on u, as law (5) requires | none |
| §2.3 cut-price Check (unchanged) | A = {a}, g = 1, q = 1 and 2 | flattening rank q: values ln 1 = 0 and ln 2 = W_A({a, b})·ln q | an equality, true at q = 1 | none |

## Beyond the filed text

None added in this round. The two Checks of §2.3 were already beyond the filed text and are now qualified with q ≥ 2.

## Notes for the maintainer

- No Lean declaration, section id, `*Needs:*` line or supplier addition changed, and no name that another roadmap cites changed.
- The review's scope warning, and its note for the human reviewers on the generality of the invariant-measure and hinge additions, are left for humans.

## Filed text

| filed section | where in the roadmap | disposition |
|---|---|---|
| §2 ((c)–(d): prices, Euclidean prices) | §2.3 Checks | same. The statements are unchanged; two Checks added beyond the filed text now carry q ≥ 2 (F02) |
| §9 (allowed occupations: q = 0 or n < q; Z_q) | §9.1; the Summary's third headline | same. The definition in §9.1 is unchanged; the Summary's paraphrase now matches the filed definition (F01) |

No other filed section was touched.
