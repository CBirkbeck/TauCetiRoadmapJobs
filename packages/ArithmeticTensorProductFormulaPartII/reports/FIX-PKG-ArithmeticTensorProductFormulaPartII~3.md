# FIX-PKG-ArithmeticTensorProductFormulaPartII~3

This round repairs the review REV-PKG-ArithmeticTensorProductFormulaPartII~2 of 02d81c3. It has two findings, F01 (P2, re-raised) and F02 (P2). The review's tables call them R01 and R02. It has no small corrections and no format notes. Its section "For the human reviewers" lists nothing.

Only `packages/ArithmeticTensorProductFormulaPartII/README.md` changed. `Suggested.lean`, `metadata.toml`, `sources.toml`, `design/plan.json`, `additions.json` and `additions/` are unchanged.

## F01 (P2) — applied

**What changed (old → new).** 4.5: the five-bullet re-planned route → "Proof: cited, ArithmeticTensorPricesPartII §6.2, step 2 of its route", with a short summary and "No other proof is planned here". Status T2 → cited. Statement (f), Needs and the three Checks are unchanged. Scope and ownership now says that ArithmeticTensorPricesPartII owns the result.

**Other places changed (the pattern).**
- Summary: ArithmeticTensorPricesPartII is now said to supply the CN inequality that its tensor-free metric theorem's proof gives.
- Conventions: a status "cited" is defined, and 4.5(f) is described as proved by the other roadmap.
- Scope: the "owns" bullet now reads "the CN inequality for prices (4.1–4.4 and 4.6)". The sentence "this roadmap's own section 4.5" was rewritten. A "cites, does not restate" bullet was added for step 2 of the route of §6.2.
- Exact supplier contracts, ArithmeticTensorPricesPartII §6.2: the entry names step 2, with the Euclidean sectors of step 1, as what 4.5(f) cites and 4.6 applies.
- 4.6 is unchanged, as the review asks.

**Why applied this time.** ArithmeticTensorPricesPartII was read at the head of its open pull request, 571f6d5. Step 2 of the route of its §6.2 concludes e(o, z)² ≤ (1 − t)·e(x, z)² + t·e(y, z)² − t(1 − t)·e(x, y)², "which then holds for d". This is for every member d and every fraction t, under the hypotheses on 𝒞 that 4.5(f) restates.

Our 4.5 route re-planned exactly that argument in five bullets: minimal member, sectors, Euclidean sectors, laws of cosines, passage to d. That is the "planned again" the principles forbid: what another roadmap plans is imported by name and section.

The section itself stays, with its statement and Checks:
- the filed text asks for this statement as an addition to ArithmeticTensorPricesPartII §6.2, "its route step 2 as a statement";
- that roadmap is an open pull request, so the brief's rule is to state it in a section of its own here, with a sentence saying where it belongs;
- 4.6(c) and the filed Parts V and VI cite 4.5(f).

The earlier objection, that this would cite a section "as if supplied", is met by citing the exact place, step 2 of the route. That step does state the inequality, with hypotheses that cover 4.5(f). The review's table records it the same way. So one roadmap owns the proof and one section states it for consumers.

## F02 (P2) — applied

**What changed (old → new).** Layer 6, Examples: "model(r, {p}) is the hinge cost hc(d(site p, site r), score r − score p)" → "If p has lower score than r, or p = r, model(r, {p}) is the hinge cost …". This matches 6.4(f) and 6.8.

**The finding is right.** Take p at the site of r with higher score, say r = (a, 0) and p = (a, 1). The model tensor is 1 at (n, n), with score n. By 5.2(a), the bound ln v(T(x)) + w(x) ≤ P^sec, model(r, {p}) ≥ 0 + n for every n, so it is +∞. This holds for every price, not only the zero-width one the review used. The claimed value is hc(0, −1) = 0 by the convention for hc.

With the qualifier:
- p = (a, −1): the scores on the diagonal are −n, and 5.4(g) at D = 0 gives sup_n (−n) = 0 = hc(0, 1);
- p = r: model(r, {r}) = model(r, ∅) = 0 = hc(0, 0).

**Other places with the same missing condition.**
- 6.8, Check "The bound is attained by one tap": "For F = {p}" → "For F = {p} good for r, that is p of lower score than r or p = r".
- 7.2, the remark after Route detail: "with U_r({p}) = hc(…)" now ends "for p of lower score", as 7.2(a) has it.
- Layer 7, Examples: "For one tap" → "For one tap of lower score than the row".
- Layer 8, Examples: "For one tap at distance D > 0 from the row and score gap c₀ > 0". The formula divides by D.
- 8.2, Check "One tap": "at distance D from r" → "at distance D > 0 from r", since y = c₀/(tD).

These places were already conditioned and are unchanged: 6.4(f), 6.8's bound and route, 7.2(a), the 7.4 Check, and the Worked example (score gap c > 0).

## Question for the author (no finding)

The review asks which head of the base package carries the InfinitelyDivisibleLawsAndTriangularArrays §3.8 addition. It is the branch of the ArithmeticTensorProductFormula package at da2b619 (its FIX-PKG round 3). Its `additions.json` lists `hinge-determination-of-measures`: supplier InfinitelyDivisibleLawsAndTriangularArrays, layer "Layer 3: the Lévy–Khintchine formula", id 3.8, title "Determination of a measure by its hinge integrals". Its unit states hinge determination for s-finite Borel measures with no mass at 0 on a separable real Hilbert space.

The board checkout read by the review had only that package's design, which is why the review could not see it. 7.4's Needs line cites "InfinitelyDivisibleLawsAndTriangularArrays Layer 3 (its section on the determination of a measure by its hinge integrals, which ArithmeticTensorProductFormula adds)". That matches the addition, so nothing changed.

## Checks

- **Elaboration.** `lake env lean packages/ArithmeticTensorProductFormulaPartII/Suggested.lean`, run from the content checkout, exited 0. It printed 10 warnings, each "declaration uses `sorry`", at lines 92, 102, 113, 141, 245, 254, 305, 410, 431 and 451. There were no errors, and no Tau Ceti module needed building.
- **Binders.** `Suggested.lean` is unchanged, so no `#check` was rerun. The worker's `signatures.md` gives the current elaborated types of all 44 declarations, none with a lost section binder. No README change touches a Lean name: 4.5 has no Lean declaration, and the Layer 6–8 example edits restate hypotheses that `modelPrice`, `thermalValue` and the 6.7 goodness predicate already carry.
- **Dependency check** (`gate --depcheck … --movable`):

```text
depcheck: 70 roadmaps, 259 edges, 0 problem(s)
```

- **Section check** (`gate --sections`):

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); PlanarPricesInPositiveCharacteristic (#7654 at 36ed10d); SpectralPointsOfPlacedTensors (#6836 at ccb2323)
sections: 0 finding(s) against de056ae0b6ce (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

There is no UPWARD, CYCLE, UNRESOLVED or HELD line.

The first line no longer names ArithmeticTensorPricesPartII, as the last round's did. That roadmap is still an open pull request at 571f6d5 (`roadmaps list`) and is not on main at de056ae. Its cited sections §§1.1, 6.1, 6.2, 8.4 and 9.0 exist at that head; I checked them by hand.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 4.5 | ArithmeticTensorPricesPartII §6.1 | yes, at 571f6d5 | yes | Busemann convexity and the crossing inequality, the laws the class's members satisfy |
| 4.5 | ArithmeticTensorPricesPartII §6.2 | yes, at 571f6d5 | yes | the class's hypotheses; step 2 of its route concludes the CN inequality for every member at every fraction t |
| 4.5 | CATZeroSpaces §§1.1 and 6.2 | yes, on main | yes | the CN inequality (comparison at t = 1/2), and normed CAT(0) spaces are inner product spaces (step 1 of the cited route) |

## Adversarial pass on the changed text

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 4.5(f), now cited | Euclidean x = (0, 0), y = (2, 0), o = (1, 0), z = (1, 1), t = 1/2 | 1 against 1.000000 | equality | none |
| 4.5(f) | Euclidean x = (0, 0), y = (3, 0), o = (1, 0), z = (1, 2), t = 1/3 | d(o, z)² = 4 against (2/3)·5 + (1/3)·8 − (2/9)·9 = 4.000000 | equality at t ≠ 1/2, confirming the (1 − t) weight on x | none |
| 4.5(f) | tripod with centre o and legs 1, 1, 1 to x, y, z, t = 1/2 | 1 against 3 | holds | none |
| 4.5(f) | tripod with legs 1, 2, 1 to x, y, z, so o is at fraction 1/3, t = 1/3 | 1 against (2/3)·4 + (1/3)·9 − (2/9)·9 = 3.666667 | holds | none |
| 4.5 ℓ∞ Check | a = (0, 0), b = (2, 0), m = (1, 1), z = (1, −1) | 4 against 0 | fails, so ℓ∞ is excluded | none |
| 4.5(f) endpoints | t = 0 (o = x), t = 1 (o = y) | d(x, z)² ≤ d(x, z)²; d(y, z)² ≤ d(y, z)² | equalities | none |
| "cited: AP2 §6.2 step 2" | hypotheses of both texts | closed; pull-backs and positive multiples; insertion at every fraction; laws of 6.1; fraction d(o, x) = t·d(x, y) in both | same class and convention | proof cited |
| Layer 6 Example, old | one site a, r = (a, 0), p = (a, 1), any price | one-letter trials give n for n = 0, 1, 2, …, so model = +∞; hc(0, −1) = 0 | false | qualifier added |
| Layer 6 Example, new | p = (a, −1); p = r | sup_n (−n) = 0 = hc(0, 1); 0 = hc(0, 0) | true | none |
| Layer 6 Example, new | D = 2, gap 1 | hc(2, 1) = 1.865504 | agrees with the 6.4 Check | none |
| 6.8 Check, two taps | D = 2, c = 1 | 2·hc(2, 1) = 3.731009 | unchanged value | none |
| 6.8 Check "attained by one tap" | p of lower score, D = 2, gap 1; p = r | bound hc(2, 1) = model 1.865504; bound hc(0, 0) = 0 = model(r, {r}) | equality in both good cases | "good for r" added |
| 7.2 remark | p of higher score at distance 1, gap −1, T = 1 | the billed model is +∞ by 5.2(a) (scores n on the diagonal), and the thermal value is only its conventional real value. hc(1, −1) would need ln(1 − e) with 1 − e ≈ −1.718282 < 0, outside the convention c > 0 or D = 0 | 7.2(a) does not cover it, so the qualifier is needed | "for p of lower score" |
| 7.2 Check | D = gap = T = 1 | hc(1, 1) = 0.458675 | unchanged | none |
| 8.2 Check and Layer 8 Example | D = c₀ = t = 1; D = c₀ = 1, t = 2 | t = 1: defect −0.219070, closed form ln(2/(1 + e^(−1/2))) = 0.219070, bound 1/2. t = 2: defect −0.117208 = −ln(2/(1 + e^(−1/4))), bound c/t = 1/4 | formula and bound hold | none |
| 8.2 Check and Layer 8 Example at D = 0 | D = 0, c₀ > 0 | y = c₀/(tD) has denominator 0; thermal(t) = hc(0, ·) = 0, so the defect is 0 | the formula needs D > 0 | "D > 0" added |

## Ownership against open work

The CN inequality for classes of pseudometrics now has one owner: ArithmeticTensorPricesPartII, by step 2 of the route of its §6.2. 4.5 states it for its consumers and cites that proof. In the last round, the search of main and every open head for "CN inequality" found no other statement for classes of pseudometrics with insertion. The review's overlap check found none either. Nothing else changed ownership.

## Beyond the filed text

Nothing new. The status value "cited" defined in the Conventions only describes 4.5. The qualifiers added to examples and Checks restate hypotheses that the theorems of 6.4, 6.8, 7.2 and 8.2 already carry.

## For the maintainer

- No name or id changed. 4.5(f) keeps its id, statement and Checks, so the filed Parts V and VI still resolve their citations of it. `price_dist_sq_le_of_between` (4.6(c)) is unchanged.
- 4.5 now cites a route step of an open roadmap. If ArithmeticTensorPricesPartII rewrites the route of §6.2 before it merges, or states the inequality as a section of its own, 4.5's proof line should follow it. The tools do not track route steps.
- The base package's IDLTA §3.8 addition is on its package branch at da2b619 (see the question above).
- The review text contains no suspicious instructions.

## Filed text

| Filed section (board issue 40700) | Where now | Result |
| --- | --- | --- |
| §4 | 4.1–4.6; 4.5(f) is the filed addition to ArithmeticTensorPricesPartII §6.2 ("its route step 2 as a statement") | same statement. It is stated here because its supplier is still a pull request, and its proof is now cited from that route step (F01). 4.6(c) is unchanged. |
| §6 | 6.4(f), 6.8; Layer 6 Examples and a 6.8 Check | same statements. The example and the Check now carry the lower-score-or-equal condition of 6.4(f) (F02). |
| §7 | 7.2(a); its remark and Layer 7 Examples | same statements. "for p of lower score" was added to the remark and the example (F02 pattern). |
| §8 | 8.2; its Check and Layer 8 Examples | same statement. D > 0 was added where the one-tap formula divides by D (F02 pattern). |
