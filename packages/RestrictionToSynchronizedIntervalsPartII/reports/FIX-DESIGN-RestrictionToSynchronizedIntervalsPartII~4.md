# Repair report: FIX-DESIGN-RestrictionToSynchronizedIntervalsPartII~4

There is one review, REV-DESIGN-RestrictionToSynchronizedIntervalsPartII~3. It has one finding, F01 (P2), which its adversarial table also calls R01. It lists no small corrections and no format notes.

Files changed:

- `packages/RestrictionToSynchronizedIntervalsPartII/design/README.md`
- `packages/RestrictionToSynchronizedIntervalsPartII/design/plan.json`
- `packages/RestrictionToSynchronizedIntervalsPartII/sources.toml` (the OAI26lib locator list only)

## F01 (P2) — applied

3.8, PlaceAPI paragraph. Old: a divisor is "a finitely supported real function on places, equal at places with the same absolute value". New: the same, and also "whose radius exp(a(v)) at every finite place v is |y|_v for some y ∈ K", with the locator OAI26lib RC/Place/Divisor.lean, the structure Divisor. Added a ℚ Check and a plan test (3.8.c). The ℚ(i) Check now notes that its radii are realized.

## Evidence for F01

- **The source.** The structure Divisor (OAI26lib RC/Place/Divisor.lean; worker extraction lines 24–28) has four fields: `val`, `cofinite`, `consistent` and `realized : ∀ v : FinPlace K, ∃ x : K, ‖v.2 x‖ = exp (val (.fin v))`. The last round's description had only the first three. The collection's lattice of a divisor uses `realized`. RC/Place/Lattice.lean, `realizes` (extraction lines 65–76), takes at each finite place an element whose absolute value is exp(a(v)): `Classical.epsilon_spec (a.realized v)`, line 74. The degree is `psum`, the sum over the embedding-indexed places divided by [K : ℚ] (RC/Place/Product.lean, extraction line 80; Divisor.lean lines 163–171). That matches the README's Σ_v a(v)/[K : ℚ].
- **The counterexample, recomputed.** Take K = ℚ and let s be the primes p ≤ 113; there are 30 of them. Put a(∞) = 100.3, a(p) = −0.01 for p ∈ s, and a = 0 elsewhere, with every target 0.
  - ℚ has one archimedean place and one place over each prime, so the consistency condition holds.
  - deg a = 100.3 − 0.30 = 100. The adelic cost is 100·(1 + log 1)² + R_ℚ = 100 + 0 = 100.
  - A nonzero x ∈ ℚ with |x|_p ≤ 1 at every p is an integer. |x|_p ≤ e^(−0.01) = 0.99005 < 1 forces p | x for each p ∈ s.
  - Hence |x| ≥ 113# = 31610054640417607788145206291543662493274686990, with log 113# = 107.0698044395382 > 100.3; 113#/e^100.3 = 871.14.
  - So the three-field description states a false approximation.
- **The repair excludes it.** Every nonzero rational has a p-adic absolute value of the form p^k with k ∈ ℤ. Since 1/p ≤ 1/2 < 0.99005 < 1, the value e^(−0.01) is not |y|_p for any y ∈ ℚ.
- **The wording.** "|y|_v for some y ∈ K" is the source's condition, not "an integral power of p". At a ramified place the value group is larger. For example, on ℚ(i) at 2, |1 + i|_2 = 2^(−1/2), so a(v) = −(log 2)/2 is admissible there. A Check states the condition on the actual value group.
- **The pattern.** No other passage of the README or the plan describes a divisor:
  - Conventions lines 31 and 42 name the class only.
  - The routes of (c)–(e), (g)–(i) and (c′)–(e′) use only unram_iff and rdLog_le.
  - Plan target 3.8.c names the class only. Its locator now also names RC/Place/Divisor.lean.
  - The existing ℚ(i) Check uses arch(300), whose finite radii are e^0 = 1 = |1|_v. The divisor is realized, so that Check stands as computed.

## Citations of the changed section

3.8's *Needs:* line is unchanged by this repair. This round I re-opened the main and board-design rows: ExplicitNumberFields §0.7, HyperfiniteLengthCategories §2.5, and HyperfiniteLengthCategoriesPartII §§1.1, 1.2 and 5.14. The section check resolves the open-head rows at the same heads as the last round; for those rows the table repeats the last round's reading.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 3.8 | EllipticCurveEnvironments §4.12 | yes, at the head of its open pull request (597216f) | yes | A base carries the auxiliary prime ℓ ≥ 11, the bad primes 𝔅 ∋ ℓ and C ≥ 100. |
| 3.8 | EllipticCurveEnvironments §4.13 | yes, same head | yes | Unramified at p, adequacy (Galois, unramified outside 𝔅, degree dividing C·ℓ^(kC)), environments and jobs, totally complex with i² = −1. |
| 3.8 | RestrictionSpacesOfStations §1.4 | yes, at cbeab32 | yes | Kits, cost, scaleCost and Calibrates. |
| 3.8 | RestrictionSpacesOfStations §1.5 | yes, same head | yes | Station fields, kitCost, dg ≥ 1, rd ≥ 0, Ram. |
| 3.8 | RestrictionSpacesOfStationsPartIII §0.14 | yes, at cd41dea | yes | (a)(iii) is the inertia criterion (I). |
| 3.8 | ExplicitNumberFields §0.7 | yes, on main, "0.7 Serre's bound for relative discriminants" | yes | At the base ℚ it gives the bound on R_K from which (R) follows. |
| 3.8 | HyperfiniteLengthCategories §2.5 | yes, board design, "2.5 Transfer and the quotation" | yes | Transfer of propositions. |
| 3.8 | HyperfiniteLengthCategoriesPartII §1.1 | yes, board design, "1.1 Laws of orders of magnitude" | yes | The relations ≼ and ≺ and their laws. |
| 3.8 | HyperfiniteLengthCategoriesPartII §1.2 | yes, "1.2 The horizon and the scales" | yes | Moderation at a scale and its stability under standard powers. |
| 3.8 | HyperfiniteLengthCategoriesPartII §5.14 | yes, "5.14 The collection's sequences of scales; internal permutations" | yes | The scales QS_i with v(QS_i) equivalent to Q_i. |

## Checks

Dependency check (final README):

```text
candidate: RestrictionToSynchronizedIntervalsPartII is not in the merge order yet; checked as if placed after InterpolationAtRetainedPlacesPartII (the intake inserts it when its design is accepted)
depcheck: 169 roadmaps, 963 edges, 0 problem(s)
```

No UPWARD or CYCLE line.

Section check (final README, exit status 1):

```text
UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartII/README.md:70: HyperfiniteLengthCategories §2.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartII/README.md:70: HyperfiniteLengthCategories §2.5: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartII/README.md:70: HyperfiniteLengthCategories §3.6: no roadmap has that name
… (71 further UNRESOLVED lines of the same form)
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: EllipticCurveEnvironments (#9292 at 597216f); RestrictionSpacesOfStations (#9131 at cbeab32); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea); RankAndOrderOfVanishing (#7620 at 12317da); RestrictionSpacesOfStationsPartII (#9230 at c369113); InterpolationAtRetainedPlacesPartII (#9347 at a2333eb); ExtractionOfGaussianFlags (#9330 at 33b19a5)
sections: 74 finding(s) against feeef11a0d72 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

- All 74 lines are UNRESOLVED and end "no roadmap has that name".
- By roadmap: HyperfiniteLengthCategories 33, HyperfiniteLengthCategoriesPartII 35, HyperfiniteLengthCategoriesPartIII 2, HyperfiniteLengthCategoriesPartVI 1, RestrictionToSynchronizedIntervals 3.
- The count and the distribution are the same as in the last two rounds. There is no CYCLE, HELD, NO-NEEDS or UNSECTIONED line.
- These five suppliers are board designs with no content pull request, so the content check cannot resolve their names. The review set the lines aside for that reason.
- This repair changes no *Needs:* line.

Other checks on the edited files:

- The design lane's plan validator reports no problem for `plan.json` (`[]`).
- The README scans for process residue, LaTeX, pull-request numbers, private paths, layer ids and target ids report nothing.
- `sources check` reports `sources.toml: 0 problem(s)`.

## Gate failures listed in the brief

None were listed.

## Adversarial pass (statements added or changed)

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| PlaceAPI approximation, three-field divisor (old wording) | K = ℚ; a(∞) = 100.3, a(p) = −0.01 at the 30 primes p ≤ 113, else 0; targets 0 | deg = 100 = cost 100. Needed: log x ≥ θ(113) = 107.0698 and log x ≤ 100.3 | false | realized condition added |
| new wording, same instance | p-adic absolute values on ℚ^× are p^k, k ∈ ℤ | e^(−0.01) = 0.990050 ∈ (1/2, 1) ⊆ (1/p, 1) | not realized: excluded | none |
| new wording, realized divisors on ℚ | a = arch(100); a(∞) = 100 + 5·log 2, a(2) = −5·log 2 | deg 100 = cost in both. x = 1: abs 1 ≤ e^100, every finite abs 1 ≤ 1. x = 32: abs_2 = 2^(−5) = e^(−5·log 2), abs 32 ≤ 32·e^100 | conclusion holds | none |
| new wording, wrong variant "radius a power of p" | ℚ(i) at 2, two embeddings into ℂ_2 with one absolute value | abs_2(1 + i) = 2^(−1/2) = e^(−(log 2)/2), not a power of 2 | the stated condition (an absolute value of an element of K) admits it, as the source does | wording kept as the source's |
| new wording, degenerate divisors | the zero divisor; prin(x) for x ≠ 0 | zero divisor realized by 1, deg 0 < cost ≥ 100. prin(x) realized by x (Divisor.lean `prin`), deg 0 | no approximation claimed: hypothesis false | none |
| existing ℚ(i) Check | arch(300) | finite radii e^0 = 1 = abs(1): realized. deg 300 > cost 287.3679. N/e^300 = 5.1482 > 2 | Check unchanged in value | realization noted |
| new Check | the ℚ instance above | 113# = 3.161·10^46, log 107.0698, ratio to e^100.3 = 871.14 | consistent with the new wording and the source | Check added (3.8), plan test added (3.8.c) |
| (c)–(e), (g)–(i), (c′)–(e′) | routes use only unram_iff and rdLog_le | approximation not used | unaffected | none |

## Ownership and sources

- No construction was added. PlaceAPI stays the collection's class, cited at its source.
- No source was added. The OAI26lib entry's locator list now names Place/Divisor beside Place/{API, Complete}. The file was read at commit 25d68c0 through the sources service cache.

## Beyond the filed text

- The fourth condition (realized finite radii) in the description of a divisor, in 3.8.
- The ℚ negative-control Check on it.
- The plan test on target 3.8.c.

## Doubts about the filed text

None.

## Filed text

| Filed section | Where | Status |
| --- | --- | --- |
| §8 and Deep terms (PlaceAPI as the hypothesis of (c)–(e)) | 3.8, the PlaceAPI paragraph and (c)–(e) | same. (c)–(e) and their status are unchanged. Only the description of the class's divisors changed, and that description is text beyond the filed text. |
