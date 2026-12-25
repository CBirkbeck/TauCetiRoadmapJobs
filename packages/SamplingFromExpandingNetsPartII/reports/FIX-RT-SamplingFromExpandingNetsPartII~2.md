# FIX-RT-SamplingFromExpandingNetsPartII~2: repair report

Both red-team passes of round 2 (RT-SamplingFromExpandingNetsPartII~2a and ~2b) returned "accepted" with no R or F finding. Pass a raises two small corrections and one format note; pass b raises two small corrections and three format notes. Pass a's N01 and pass b's N03 are the same remark and share one section. I checked every item against the supplier designs as accepted on the board's main branch and applied all of them; none is disputed.

## RT-SamplingFromExpandingNetsPartII~2a/C01 (small correction) — applied

The Needs and the Dependencies sentences of 2.12 (§§1.2, 1.3 and 2.6–2.11 → §§1.2, 1.3, 1.5 and 2.6–2.11) and of 3.15 now include §1.5, because levels and 3.15(b) quantify over oaks. Pattern: the route of 3.17 uses oaks, so its Needs become §§1.5 and 3.14–3.16. No cycle arises, since 1.5 needs only 1.2 and 1.3.

## RT-SamplingFromExpandingNetsPartII~2a/C02 (small correction) — applied

3.13, Check "(c) at the edge": "the expected number of decrements … is exactly k" → "the count B of the first Check … has expectation m·p = k (the chain makes min(B, k) decrements), so the stop max(k − B, 0) is at most |B − k|, of second moment m·p(1 − p) ≤ m". Witness below.

## RT-SamplingFromExpandingNetsPartII~2a/N01, RT-SamplingFromExpandingNetsPartII~2b/N03 (format note) — applied

"The other parts" now quotes the family's short forms and puts the roadmap's name after the ids: the family's "Part I §§1–7, …" are the sections 1.1–1.7, … of SamplingFromExpandingNets. The consumer entries no longer cite §21 of ObstructionToMixingPartIII. They now read "its section 21 in the family's numbering" and "the veto of ObstructionToMixingPartIII".

## RT-SamplingFromExpandingNetsPartII~2b/C01 (small correction) — applied

Needs and Dependencies gain three sections: HyperfiniteLengthCategoriesPartIV 2.6 (1.1, "Walls with one step"), HyperfiniteLengthCategoriesPartIV 3.10 (2.7, the Check at const_1) and HyperfiniteLengthCategoriesPartII 2.6 (4.19, "Why [m] is G-small"). A script scan of every section against its Needs line, with Comparisons excluded, found no other missing supplier section. Each of the three states the fact used.

## RT-SamplingFromExpandingNetsPartII~2b/C02 (small correction) — applied

In "The framework" and in the first bullet of the `Suggested.lean` docstring, HyperfiniteLengthCategories §§2.5, 3.6–3.8 and 4.9–4.12 became §§2.4, 2.5, 3.6–3.8 and 4.9–4.12. That design's §2.4 is "Germs at bounded support; internal types", and its clause (c) defines internal types. Its Conventions say that internal types follow §2.4(c).

## RT-SamplingFromExpandingNetsPartII~2b/N01 (format note) — applied

"The framework" gains a clause: "for a type, *hyperfinite* means internally finite (HyperfiniteLengthCategories §3.6(c)), the word SamplingFromExpandingNets §1.7(a) uses". In those designs, §3.6(c) defines "internally finite", and §1.7(a) states Sampling(c, V) for "internally finite internal types I and D". Because the clause is restricted to types, "hyperfinite products" and "hyperfinite sums" keep their suppliers' meaning.

## RT-SamplingFromExpandingNetsPartII~2b/N02 (format note) — applied

Letters: T as an internal family of choirs now lists "3.15, 3.16, 3.17 and 4.19(a)". In 3.17, T : s.I →ᵢ choirs, with s.I slim, hence testable and nonempty. In 4.19(b) the port's net is renamed from p to π (also in F_(π_j i)), so p there is only the laser's fraction. π occurs nowhere else.

## Evidence for the corrections

### Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 3.13 Check "(c) at the edge" | m = 2, p = 1/2, k = 1 | B ∈ {0, 1, 2} with probabilities 1/4, 1/2, 1/4; E B = 1 = k; decrements min(B, 1) = 0, 1, 1, mean 3/4 < k; stop max(1 − B, 0) = 1, 0, 0, E stop² = 1/4 ≤ E(B − 1)² = 1/2 = m·p(1 − p) ≤ 2; 3.13(b) gives E j² ≤ max(1 − 1, 0)² + 2 = 2 | the old sentence was false as worded (3/4 ≠ 1), the new one holds | Check reworded |
| same, general k = p·m | 0 < p < 1, k ≥ 1 | P(B = 0) = (1 − p)^m > 0, so E min(B, k) < k; max(k − B, 0) ≤ \|B − k\| pointwise; Var B = m·p(1 − p) | true | none |
| Needs of 2.12, 3.15 and 3.17 gain §1.5 | the statement of a level, 3.15(b); the route of 3.17 | "every oak F of the input beat" (2.12), "every oak F of the packed beat" (3.15(b)), "F_v … is an oak", "a flag held for the F_v is an oak" (3.17); oak defined in 1.5; 1.5 needs §§1.2, 1.3 | no cycle (1.5 < 2.12 < 3.15 < 3.17) | added |
| 1.1 Needs + HyperfiniteLengthCategoriesPartIV 2.6 | Check "Walls with one step" | pair(F, 1_u) = lift(F, a ↦ moment(1_u, a)) and moment(1_u, a) = lift(1_u, b ↦ dim(a ⊓ b)) = dim(a ⊓ u) − dim(a ⊓ ⊥) by that section's Check lift(1_u, h) = h(u) − h(⊥); so pair(F, 1_u) = moment(F, u) | the Check uses 2.6 | added |
| 2.7 Needs + HyperfiniteLengthCategoriesPartIV 3.10 | Check at F = const_1 | pair(const_1, Y) = moment(Y, ⊤) = tr Y (3.10(c)); fee_i = −tr warm_i − tr cold_i = −tr(warm_i + cold_i) (3.10(a)) = −tr 0 = 0 | the Check uses 3.10(a), (c) | added |
| 4.19 Needs + HyperfiniteLengthCategoriesPartII 2.6 | Check "Why [m] is G-small" | that design's §2.6(b): res(x) = 0 for x outside the moderate elements; m not G-moderate gives res(m) = 0 = b² at b = 0 | the Check uses 2.6(b) | added |
| Framework: internal types at HyperfiniteLengthCategories §2.4 | that design's numbering | §2.4 carries the family number 4 (its Conventions), and the filed "H.I §§5–12" begins at 2.5 = §5 | the filed pointer omitted §4 | citation added |
| Framework: "hyperfinite" for a type | Summary, 1.4(b) blackouts, 2.7, 4.19(b) | 4.19(b) "hyperfinite internal types I and D with \|I\|ₕ = 2^e …" against SamplingFromExpandingNets §1.7(a) "internally finite internal types I and D whose internal cardinalities are powers of 2"; 1.4(b) and 2.7 already have I G-small | same objects | clause added |
| 4.19(b): net p → π | every p in 4.19 | p remains in "all p ∈ ℝˢ", "(P, p, h)", "k ≤ p·q^a" (the fraction); the route of (b) and the Checks use p only as the fraction; π occurs in no other line of the README | clash removed | renamed |
| Letters: T in 3.17 | 3.17 statement | T : s.I →ᵢ (choirs of m rows), s.I slim (SamplingFromExpandingNets §3.18(e)); a slim type is testable and nonempty (SamplingFromExpandingNets §1.2(c)) | matches "an internal family of choirs over a testable nonempty type" | entry extended |
| "The other parts", consumer lines | `roadmaps resolve` on the README | before: 7 leads, including "SamplingFromExpandingNets §§1", "HyperfiniteLengthCategoriesPartVI §§5" and "ObstructionToMixingPartIII §21"; after: 6 leads, all real ids of the board designs (HyperfiniteLengthCategoriesPartIV §3.10, HyperfiniteLengthCategories §§2.4, SamplingFromExpandingNets §1.7, HyperfiniteLengthCategoriesPartII §§1.1, HyperfiniteLengthCategoriesPartIII §§1.2, HyperfiniteLengthCategoriesPartVI §§2.5) | family numbers no longer read as citations | reworded |

A second script compared each section's Needs line with its sentence in the layer's Dependencies paragraph. All 19 sections agree. The one exception is 2.10, whose Dependencies sentence says "the Mathlib declarations named there", as before. A third scan compared the own-section ids each section uses with its Needs line. It reports only the forward pointer "3.17 takes the clock's q" in 3.16's prose, the supplier range "HyperfiniteLengthCategoriesPartIV §§2.6–2.7" in 1.3, and the Comparison bullets (vi) and (vii) of 4.19. None of these is a need.

`Suggested.lean` declares nothing, so there is no elaborated signature to compare and no `#check` file to run. Its only change is in the docstring.

### Supplier citations of the changed *Needs:* lines

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | HyperfiniteLengthCategoriesPartIV 2.6 | yes, in its accepted design on the board | yes | "Layer lifts"; Check: lift(1_u, h) = h(u) − h(⊥) |
| 2.7 | HyperfiniteLengthCategoriesPartIV 3.10 | yes, in its accepted design on the board | yes | (a) tr(X + Y) = tr X + tr Y; (c) moment and pair as lifts |
| 2.12 | §1.5 | yes (this roadmap) | yes | oaks of a beat |
| 3.15 | §1.5 | yes (this roadmap) | yes | oaks of a beat |
| 3.17 | §1.5 | yes (this roadmap) | yes | oaks of a beat |
| 4.19 | HyperfiniteLengthCategoriesPartII 2.6 | yes, in its accepted design on the board | yes | (b) res vanishes off the moderate elements |

## Checks

- Elaboration: `lake env lean packages/SamplingFromExpandingNetsPartII/Suggested.lean`, run from the content checkout, exited 0 with no output (2.9 s).
- Dependency check:

  ```
  depcheck: 134 roadmaps, 667 edges, 0 problem(s)
  ```

  There is no UPWARD, CYCLE or moved line. The counts of roadmaps and edges changed from run to run during this job, between 138/677 and 134/667, and every run reported 0 problems. Two runs made back to back, one on the README and one on a scratch copy with the earlier wording of the consumer line, gave identical counts (135/672). So the drift does not come from the README.
- Section check:

  ```
  sections: 0 finding(s) against dfb5fd60829e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
  ```

No gate failures were listed for this round.

## For the maintainer

- No id or name that another roadmap cites has changed. The consumers cite only §19(b), that is §4.19(b), and its statement differs only in the letter of the port's net, which is bound inside the statement.
- The six suppliers (SamplingFromExpandingNets, HyperfiniteLengthCategories and its Parts II, III, IV and VI) are accepted designs on the board's main branch, and none of them is in the roadmap repository yet. Both mechanical checks therefore see none of the six edges added in this round. I resolved them by hand against those designs (table above).
- There is no supplier addition (`additions.json` stays empty), no plan change, no new construction and no new source. Ownership is unchanged, so this round needed no search against open pull requests.

## Beyond the filed text

- New supplier citations: HyperfiniteLengthCategories §2.4 in "The framework" and in the `Suggested.lean` docstring; HyperfiniteLengthCategoriesPartIV 2.6 (1.1); HyperfiniteLengthCategoriesPartIV 3.10 (2.7); HyperfiniteLengthCategoriesPartII 2.6 (4.19); §1.5 on the needs of 2.12, 3.15 and 3.17.
- The clause in "The framework" that, for a type, "hyperfinite" means internally finite.
- The reworded Check "(c) at the edge" of 3.13.

## Filed text

| filed section | where | status |
|---|---|---|
| Owned elsewhere; notation | Conventions (The other parts, The framework, Letters) | reworded: the filed "H.I §§5–12" for internal types becomes §§2.4, 2.5, 3.6–3.8 and 4.9–4.12 (internal types are that roadmap's §4, which the filed range omits); "hyperfinite" said to mean internally finite; the family-number examples written as quoted short forms; T in 3.17 added to Letters |
| §1 | 1.1 | same statement; Needs gain H.IV §6 (HyperfiniteLengthCategoriesPartIV 2.6) |
| §7 | 2.7 | same statement; Needs gain H.IV §10 (HyperfiniteLengthCategoriesPartIV 3.10) |
| §12 | 2.12 | same statement; Needs gain §5 (1.5) |
| §13 | 3.13 | same statement; a Check (not part of the filed text) reworded |
| §15 | 3.15 | as carried in round 1; Needs gain §5 (1.5) |
| §17 | 3.17 | same statement; Needs gain §5 (1.5) |
| §19 | 4.19 | reworded: (b) writes the port's net as π (filed: "a net p : J′ → internal permutations of I′"), since p is also the laser's fraction in the same statement (~2b/N02); (a) as carried in round 1; Needs gain H.II §6 |
