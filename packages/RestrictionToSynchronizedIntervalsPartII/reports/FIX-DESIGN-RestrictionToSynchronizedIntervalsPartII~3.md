# Repair report: FIX-DESIGN-RestrictionToSynchronizedIntervalsPartII~3

One review: REV-DESIGN-RestrictionToSynchronizedIntervalsPartII~2, with one finding, F01 (P2). In its body the review also calls this finding R01. It lists no small corrections and no format notes. Files changed: `packages/RestrictionToSynchronizedIntervalsPartII/design/README.md` and `packages/RestrictionToSynchronizedIntervalsPartII/design/plan.json`. `sources.toml` is unchanged: no source was added or dropped.

## F01 (P2) — applied

3.8, PlaceAPI paragraph. Old: "approximation of finitely many targets … at every divisor of degree at least the adelic cost". New: the class's statement on embedding-indexed places: finitely supported targets with b_v = b_w wherever v and w share an absolute value; divisor consistency and degree Σ_v a(v)/[K : ℚ] stated. Added: the ℚ(i) Check and a plan test (3.8.c).

## Evidence for F01

- The class field (OAI26lib RC/Place/API.lean, `PlaceAPI.approx`; worker extraction of that file, lines 24–27) takes a divisor a with adelicCost K ≤ a.deg, and targets b : Place K → K that are zero for all but finitely many places (`hb`) and satisfy b v = b w whenever v.abs = w.abs (`hb'`). It concludes ∃ x ≠ 0 with v.abs (x − b v) ≤ exp (a v) for every v. The collection's proof, RC/Place/Complete.lean `approx` (extraction lines 66–82), uses `hb'` at line 80 to pass from σ to its conjugate.
- Places are embedding-indexed. RC/Place/Height.lean (lines 18–24) has `Place K = arch (σ : K →+* ℂ) | fin (e : Σ p, K →+* ℂ_p)`, and `Place.abs` is the absolute value induced by the embedding. RC/Place/Frame.lean `arch_abs_star` (lines 46–47) says that conjugate embeddings have one absolute value. A divisor (RC/Place/Divisor.lean, lines 24–27) is finitely supported (`cofinite`) and `consistent` (equal at places with one absolute value). Its degree is `psum`, the finite sum over places divided by [K : ℚ] (Height.lean lines 34–35; Divisor.lean lines 163–171).
- Counterexample to the old sentence. K = ℚ(i), a = arch(300). Then a(σ) = a(σ̄) = 300 and deg a = (300 + 300)/2 = 300 (Divisor.lean `arch_arch`, `deg_arch`, lines 240 and 247). The adelic cost is 100·(1 + log 2)² + log 2 = 287.3678846843692, where R_K = log 4/2 = log 2. Take targets 0 at σ and N = 10^131 at σ̄. Then |σ(x)| ≤ e^300 and |σ̄(x) − N| ≤ e^300 give N ≤ |σ̄(x)| + |σ̄(x) − N| ≤ 2e^300, since |σ̄(x)| = |σ(x)|. But N/e^300 = 5.1482002224. So the old sentence describes a false statement; the condition b_v = b_w excludes these targets.
- The pattern: the other six statements the paragraph describes were re-read against the class fields. `unram_norm` needs Unram, i.e. ¬ p ∣ disc K (RC/Place/Frobenius.lean lines 21–22). `frobeniusAt` is a `Classical.epsilon` choice (lines 31–32), so `frobeniusAt_spec` is existence at every v. `eq_frobeniusAt` needs Unram. `frobeniusAt_norm` holds at every v. `diffLog_le` bounds −log|disc K|_p/[K : ℚ] (lines 35–36). `exists_split` is stated for every number field. Each description carries its field's hypotheses; no other edit was needed. No other sentence of the README or the plan describes the approximation statement: lines 31 and 42 of the Conventions and plan target 3.8.c name the class only.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 3.8 | EllipticCurveEnvironments §4.12 | yes, at the head of its open pull request (597216f), heading "4.12 Bases, levels and heights" | yes | A base carries the auxiliary prime ℓ ≥ 11, the finite set 𝔅 of bad primes containing ℓ, and the constant C ≥ 100: the data E, C, ℓ, 𝔅 of 3.8. |
| 3.8 | EllipticCurveEnvironments §4.13 | yes, "4.13 Adequate fields, environments and jobs" | yes | (a) unramified at p in the collection's sense, equal to unramified for Galois K. (b) adequate: Galois, unramified outside 𝔅, [S : ℚ] divides C·ℓ^(kC). (c) environment and job. (d) totally complex, with a square root of −1. These are what 3.8(a) and the route of (g) use. |
| 3.8 | RestrictionSpacesOfStations §1.4 | yes, at cbeab32, "1.4 Kits" | yes | Kit, cost, scaleCost(K) = 2 + log n_K + R_K and Calibrates (some d with a kit of cost ≤ scaleCost^d for every Galois K): the hypothesis of (e), (i), (e′) and the staff of (b). |
| 3.8 | RestrictionSpacesOfStations §1.5 | yes, "1.5 Station fields and internal primes" | yes | Station field, internal station field, kitCost, dg ≥ 1, rd ≥ 0, Ram: as used in (a), (b) and the routes of (a) and (h). |
| 3.8 | RestrictionSpacesOfStationsPartIII §0.14 | yes, at cd41dea, "0.14 Inertia at an embedding and the local differents of a number field" | yes | (a)(iii): for K Galois, Unram(K, p) iff the identity is the only automorphism inertial at v. This is (I), discharged in (c′)–(e′). |
| 3.8 | ExplicitNumberFields §0.7 | yes, on main, "0.7 Serre's bound for relative discriminants" | yes | The root-discriminant form log ρ_E ≤ log ρ_K + (1 − 1/[E:K])·Σ_(p∈P(E/K)) log p + log[E:K], for E/K finite Galois. At K = ℚ it gives the bound on R_E from which (R) follows. |
| 3.8 | HyperfiniteLengthCategories §2.5 | yes, board design, "2.5 Transfer and the quotation" | yes | Transfer of propositions, used to transfer the job bounds of (a) and (R) in (h). |
| 3.8 | HyperfiniteLengthCategoriesPartII §1.1 | yes, board design, "1.1 Laws of orders of magnitude" | yes | The relations ≼_g, ≺_g and their laws, used for log dg ≼ J^8. |
| 3.8 | HyperfiniteLengthCategoriesPartII §1.2 | yes, "1.2 The horizon and the scales" | yes | (d): moderate at a scale, stable under standard powers, as used in (h) and (i). |
| 3.8 | HyperfiniteLengthCategoriesPartII §5.14 | yes, "5.14 The collection's sequences of scales; internal permutations" | yes | (c): the scales QS_i with v(QS_i) equivalent to Q_i, used for J^8 = Q_200^8 being moderate at QS_200. |

The citations are unchanged by this repair: 3.8's *Needs:* line is unchanged. The table is given because 3.8 changed.

## Checks

Dependency check (final README):

```text
candidate: RestrictionToSynchronizedIntervalsPartII is not in the merge order yet; checked as if placed after InterpolationAtRetainedPlacesPartII (the intake inserts it when its design is accepted)
depcheck: 161 roadmaps, 937 edges, 0 problem(s)
```

No UPWARD or CYCLE line.

Section check (final README):

```text
UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartII/README.md:70: HyperfiniteLengthCategories §2.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartII/README.md:70: HyperfiniteLengthCategories §2.5: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartII/README.md:70: HyperfiniteLengthCategories §3.6: no roadmap has that name
… (70 further UNRESOLVED lines of the same form)
UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartII/README.md:469: RestrictionToSynchronizedIntervals §6.18: no roadmap has that name
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: EllipticCurveEnvironments (#9292 at 597216f); RestrictionSpacesOfStations (#9131 at cbeab32); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea); RankAndOrderOfVanishing (#7620 at 12317da); RestrictionSpacesOfStationsPartII (#9230 at c369113); InterpolationAtRetainedPlacesPartII (#9347 at a2333eb); ExtractionOfGaussianFlags (#9330 at 33b19a5)
sections: 74 finding(s) against baa8938363b6 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

All 74 lines are UNRESOLVED "no roadmap has that name". By roadmap: HyperfiniteLengthCategories 33, HyperfiniteLengthCategoriesPartII 35, HyperfiniteLengthCategoriesPartIII 2, HyperfiniteLengthCategoriesPartVI 1, RestrictionToSynchronizedIntervals 3. The count and the kind are the same as before this repair. There is no CYCLE, HELD, NO-NEEDS or UNSECTIONED line. These five suppliers are board designs with no content pull request yet, so the content check cannot resolve their names. They are earlier in the merge order, and every cited id exists as a heading in their designs. The review set these lines aside for the same reason. No edit of this package removes them, and this repair changes no *Needs:* line.

## Gate failures listed in the brief

None were listed.

## Adversarial pass (statements added or changed)

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| PlaceAPI approximation, old wording (finitely many targets only) | K = ℚ(i), a = arch(300), targets 0 at σ and 10^131 at σ̄ | deg a = 300 > cost 287.3679; the required bounds force 10^131 ≤ 2e^300, but 10^131/e^300 = 5.148 > 2 | false | compatibility condition added |
| PlaceAPI approximation, new wording | the same targets | b_σ = 0 ≠ 10^131 = b_σ̄ while σ and σ̄ have one absolute value | excluded by the hypothesis | none |
| new wording | K = ℚ, a = arch(100), targets 0 everywhere; then target 1/2 at the archimedean place only | cost = 100·(1 + 0)² + 0 = 100 ≤ deg a = 100/1 = 100. x = 1: abs(1) = 1 ≤ e^100 and abs_p(1) = 1 ≤ e^0 at every p. With target 1/2: abs(1 − 1/2) = 1/2 ≤ e^100 | holds; for ℚ each place has its own absolute value, so the compatibility condition is empty | none |
| new wording, degree normalisation | ℚ(i), arch(300); ℚ, arch(100) | (300 + 300)/2 = 300, matching `deg_arch`; 100/1 = 100 | the divisor of degree 300 is above the cost only with the 1/[K : ℚ] normalisation; without it the degree would read 600 | normalisation stated |
| new wording, divisors | a divisor with a(σ) = 300, a(σ̄) = 0 on ℚ(i) | not a divisor of the class (σ and σ̄ have one absolute value) | the consistency condition is carried, as in the class | stated |
| the new Check | ℚ(i) as above | cost 100·(1.693147)² + 0.693147 = 287.3679; e^300 = 1.94·10^130; N/e^300 = 5.148 | consistent with the new wording and with the class | Check added (3.8), plan test added (3.8.c) |
| (c)–(e), (g)–(i), (c′)–(e′) | unchanged; their routes use only (I) and (R) | (I) and (R) are unram_iff and rdLog_le; approx is not used | unaffected | none |

## Beyond the filed text

Relative to the filed text, this repair adds:

- the full statement of PlaceAPI's approximation field in the description of the class in 3.8;
- the negative-control Check on it in 3.8;
- the plan test on target 3.8.c.

## Doubts about the filed text

None new.

## Notes for the maintainer

- Neither the names nor the ids that other roadmaps cite have changed. RestrictionToSynchronizedIntervalsPartVIII and the other consumers are unaffected.
- Lean: a design has no `Suggested.lean`, so nothing was elaborated.
- Ownership: the repair adds no object. PlaceAPI stays named by its locator in the collection's library, as before.
- Suspicious text: none found in the review or in the files read.

## Filed text

| Filed section | Where | Status |
| --- | --- | --- |
| §8 and Deep terms (PlaceAPI as the hypothesis of (c)–(e)) | 3.8, the PlaceAPI paragraph and (c)–(e) | same: (c)–(e) and their status are unchanged. Only the description of the class's approximation statement changed, and that is text beyond the filed text |
