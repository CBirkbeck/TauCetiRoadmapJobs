# FIX-DESIGN-ResolutionInPositiveCharacteristicPartIII~3

This round repairs the design of ResolutionInPositiveCharacteristicPartIII against the review REV-DESIGN-ResolutionInPositiveCharacteristicPartIII~2: one blocking finding, one small correction and two format notes. Files changed: `packages/ResolutionInPositiveCharacteristicPartIII/design/README.md` and `packages/ResolutionInPositiveCharacteristicPartIII/design/plan.json`. `sources.toml` is unchanged.

## F01 (P2) — applied

Old → new: 1.3 had two parts, (a), an embedding of groups of finite rational rank into ℝ*, and (b), the realisation, both proved through the Hahn embedding. It is now the filed statement (b) alone. Its route specialises ResolutionInPositiveCharacteristicPartV §1.3(c) to R = O in three steps. (a) and its Hahn route are deleted. Needs, Dependencies, 1.6, Scope, contracts, Summary and plan follow.

**The finding is right.** I read ResolutionInPositiveCharacteristicPartV at the head of its open pull request (#7897 at 7146d9a).

- *What that section states.* §1.3(c), *domination*, takes fields k ⊆ K with trdeg(K/k) finite and a local k-subalgebra R of K. It gives a log valuation x : K → 𝕍 with these properties:
  - its values at nonzero elements are infinitesimal;
  - x ≤ 0 on R;
  - f⁻¹ ∈ R whenever f ∈ R and x(f) = 0.
- *Its Lean form.* Its `Suggested.lean` states it as `exists_dominating_valuation (k K : Type u) … (R : Subalgebra k K) [IsLocalRing R]`.
- *The filed statement is the case R = O.* A valuation ring O ⊇ k is a local k-subalgebra: Mathlib `ValuationSubring.isLocalRing`, Mathlib/RingTheory/Valuation/ValuationSubring.lean:142. The derivation in the new route:
  - x is trivial on k: c and c⁻¹ lie in O, so x(c) ≤ 0 and −x(c) ≤ 0.
  - O ⊆ O_x.
  - Suppose f ∈ O_x ∖ O. Then f⁻¹ ∈ O, and 0 ≤ x(f⁻¹) ≤ 0. The second condition then puts f in O, a contradiction.
- *Conversely.* Part V's (c) follows from the filed statement and Mathlib `LocalSubring.exists_le_valuationSubring` (Mathlib/RingTheory/Valuation/LocalSubring.lean:115). So the two are one theorem.
- *The two routes.* They coincided step for step: ℤ-independence of classes, `hahnEmbedding_isOrderedAddMonoid`, t^{c_i} ↦ ε^i, and LocalFieldsRamificationPartII §5.3.
- *No cycle.* Part V §1.3 needs its §1.2, LocalFieldsRamificationPartII §5.3, Mathlib and Tau Ceti. Its §1.2 needs ResolutionInPositiveCharacteristic §§3.1 and 3.3, at #7690. Neither text cites this roadmap.

**Clause (a).** The review allowed it to stay or go. I deleted it:

- After the change no section uses it; 1.6 uses only the realisation.
- Its proof is steps 3–4 of the route of Part V §1.3(c). Keeping it here would plan the same Hahn embedding into ℝ* twice, which is the duplication this finding is about. Part V, the supplier, cannot cite it from here.
- The ℵ₁-saturation paragraph is kept as a comparison. It now says that Part V builds v from the Hahn embedding, and that the countable value group also embeds by SaturationAndQuantifierElimination §§0.4 and 3.2.

**Where the pattern recurs, all changed.**

- *1.3.* Statement: "all of whose values" → "whose values at nonzero elements", as Part V words it. *Needs:* LocalFieldsRamificationPartII §5.3 and four Hahn/ℝ* declarations → ResolutionInPositiveCharacteristicPartV §1.3 and Mathlib `ValuationSubring`. One new Check, *Domination carries the equality*, shows that the step O_v ⊆ O needs the second condition. The three old Checks stay.
- *1.6 route.* "1.3(b)" → "1.3".
- *Layer 1 Dependencies.* "1.3 needs 1.1 and LocalFieldsRamificationPartII §5.3" → "… and ResolutionInPositiveCharacteristicPartV §1.3".
- *Scope.* The realisation left "owns". Under "Elsewhere" it is now the case R = O of Part V §1.3, which 1.3 states and derives. "A second route to 1.3(a)" → "a second route to the embedding behind 1.3".
- *Supplier contracts.*
  - From ResolutionInPositiveCharacteristicPartV: a new bullet for §1.3(c). It records the hypotheses that are used, including that Part V takes k and K in one universe; 1.3 applies it to the image of k in K.
  - From LocalFieldsRamificationPartII, §5.3: it no longer says "(1.3)". It now names its real uses, which are the routes of the two planned additions and that of Part V §1.3.
- *Summary.* The Part V supplier line adds "the domination of local subalgebras by valuations with infinitesimal values".
- *plan.json.* For 1.3: the statement, hypotheses, prerequisites (`roadmap:ResolutionInPositiveCharacteristicPartV §1.3`, `mathlib:ValuationSubring`; the Hahn declarations and LocalFieldsRamificationPartII §5.3 dropped), API and one test. The Part V supplier entry gains `§1.3`. The LocalFieldsRamificationPartII and SaturationAndQuantifierElimination entries follow, and so does the plan summary.

## C01 (small correction) — applied

Old → new: every present-tense mention of ResolutionInPositiveCharacteristicPartIV now calls it planned. Summary: "Its route belongs to the planned …". In 4.2: "The route belongs to the planned …", and "It is to be stated again in the planned …". Downstream consumers: "a planned part of the family, is to state …". Scope: the route "is outside this roadmap", planned for that later part.

Verified: ResolutionInPositiveCharacteristicPartIV is nowhere.

- It has no folder on main (ef64191).
- No open pull request adds it: `roadmaps list` shows only #7690 and #7897 for this family.
- No board package has that name (the packages are ResolutionInPositiveCharacteristic, PartII, PartIII and PartV).
- `merge-order/ORDER.txt` does not list it.

I did not write the review's words "has no owner on main yet". The brief rules out both process words ("yet") and claims about what the rest of the project contains. The sentence names the planned owner instead. The content follows the filed text, which has Part IV restate §12 and begin its route.

## N01 (format note) — applied

Old → new: in 5.1(ii), "with four properties" was followed by three bullets. The first bullet is split: *uniformity* ((σ, m, d, μ) is a uniform orbit on X) and *agreement* (μ_x = m_x on L). This restores the four items of the filed §15 and OAI26lib's separate fields `orbit` and `eqOn_marks`. I chose the split over writing "three".

Pattern: I checked every other counted list. 1.5 has four properties, 2.4(i) three conditions, 3.4 two, 3.6(ii) three, 4.1 three and 4.3(ii) four. Each count matches its list.

## N02 (format note) — applied differently

Old: "Throughout, k is a perfect field of characteristic p > 0 …". New: "In the headline theorems, K is a field over a field k, and valuations are … log valuations …, trivial on k and with values in … ℝ*. In the first three, k is perfect of characteristic p > 0, A ⊆ K is a finitely generated k-subalgebra with fraction field K, and n = trdeg(K/k)."

Why not the suggested wording:

- "In the headline theorems" alone would still be wrong for the fourth headline, ultralimits (1.6). It assumes neither perfectness nor a characteristic: K need only be essentially of finite type over an arbitrary field k.
- 1.6 does need the log valuations to be trivial on k. The old Summary bullet left that out, and the standing sentence now supplies it.
- I checked the new sentence against each headline:
  - 5.4: g_x is trivial on k by 1.1(c), since g ≥ v on A ⊇ k.
  - 4.4 and 2.3(ii): both are stated over a perfect k for valuations trivial on k.
  - 1.6: as above.

## Checks

Dependency check (`gate --candidate … --order merge-order/ORDER.txt`):

```
candidate: ResolutionInPositiveCharacteristicPartIII is not in the merge order yet; checked as if placed after RealizationAndSimpleMindedCollections (the intake inserts it when its design is accepted)
note: supplier ResolutionInPositiveCharacteristicPartV of ResolutionInPositiveCharacteristicPartIII is not in the merge order; it must be inserted before ResolutionInPositiveCharacteristicPartIII
depcheck: 138 roadmaps, 682 edges, 0 problem(s)
```

There is no UPWARD and no CYCLE line. The `note:` is about the merge-order copy given to this job. The supplier was already there before this round: it is an open pull request that adds a new roadmap folder.

Section check (`gate --sections`):

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ResolutionInPositiveCharacteristicPartV (#7897 at 7146d9a)
sections: 0 finding(s) against ef641917ab37 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Other checks:

- *Citation resolver.* `roadmaps resolve` (a lead, not a verdict) finds nowhere only DerivedDeRhamCohomology §0.28 and DefectOfValuedFields §8.5. Both are planned additions. ResolutionInPositiveCharacteristicPartV §1.3 resolves at #7897.
- *Plan validator.* The worker's `lanes.design.validate_plan` returns no problems. `design_summary`: 5 layers, 24 targets, 59 tests, 6 gaps (6 for suppliers).
- *Gate scans.*
  - The only README hits are `scan_tex_residue` (`_{`, `^{` in Unicode formulas). They were there before this round, and their number fell from 147 to 145 because the deleted route of (a) had two.
  - `scan_no_imports` concerns the absent Lean file.
  - `board.file_problems` is empty for README.md, plan.json and sources.toml.
- There is no `Suggested.lean` at the design stage, so nothing was elaborated.

Supplier citations of the changed sections:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.3 | ResolutionInPositiveCharacteristicPartV §1.3 | yes, at the head of #7897 (7146d9a), heading *Centred valuations and domination* | yes: its clause (c) holds for every local k-subalgebra R of K with trdeg(K/k) finite; R = O is the use, and 1.3's route derives O_v = O and triviality on k | Part V takes k and K in one universe; 1.3 applies it to the image of k in K |
| 5.1 | ResolutionInPositiveCharacteristicPartV §2.2 | yes, at the same head | yes: tropical bound pairs and the closure of common-maximum formulas, used by the *formulas* property | only the bullet split of N01 changed in 5.1 |

## Adversarial pass on the changed statements

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.3 (the case R = O) | O = k[t]_(t) ⊂ k(t) | Part V's route gives v = −ε·ord_t; v(t) = −ε ≤ 0; v(1/t) = ε > 0, so 1/t ∉ O_v; O_v = O | true | F01 |
| 1.3 | O = K | v ≤ 0 on K forces v(f) ≤ 0 and v(f⁻¹) = −v(f) ≤ 0, so v = 0 on K^× and O_v = K; second condition: every nonzero f is a unit of K | true | none |
| 1.3 | n = 0, K algebraic over k | K is integral over k ⊆ O and O is integrally closed, so O = K and v = 0 (Part V's Check *Algebraic extensions*) | true | none |
| 1.3 | lexicographic O ⊂ k(s, t), Krull values (1, 0) at s, (0, 1) at t | v(s) = −ε, v(t) = −ε²; v(s/t^m) = −ε + m·ε² < 0 and s/t^m ∈ O; t/s has Krull value (−1, 1) < 0, so t/s ∉ O, and v(t/s) = ε − ε² > 0 | true | none |
| 1.3, derivation step 2 | c ∈ k^× | v(c) ≤ 0 and v(c⁻¹) = −v(c) ≤ 0, so v(c) = 0 | true | F01 |
| 1.3, derivation step 3 | f ∈ O_v ∖ O, hypothetical | f⁻¹ ∈ O, so v(f⁻¹) ≤ 0; v(f) ≤ 0 gives v(f⁻¹) ≥ 0; so v(f⁻¹) = 0, and the second condition gives f = (f⁻¹)⁻¹ ∈ O | contradiction, so O_v ⊆ O | F01 |
| 1.3, new Check (negative control) | v = 0 on K^×, O = k[t]_(t) ⊂ k(t) | v ≤ 0 on O holds; v(t) = 0 with t ∈ O and t⁻¹ ∉ O fails the second condition; O_v = K ≠ O | the Check holds and separates the conditions | F01 |
| Part V §1.3(c) used at R = O | its Lean `exists_dominating_valuation` | `R : Subalgebra k K` with `[IsLocalRing R]`: O ⊇ k is a subalgebra, local by `ValuationSubring.isLocalRing`; `x f ≤ 1` is v ≤ 0 in the multiplicative reading; infinitesimal = `0 < ArchimedeanClass.mk`, which is abs(a) < r for every real r > 0 (Part V's Conventions; ours) | hypotheses cover the use | contract bullet |
| 1.3 for K over k (1.6) | k → K an algebra map, k′ its image | k ≅ k′, and algebraic independence over k and over k′ coincide, so trdeg(K/k′) = trdeg(K/k); "trivial on k" equals "trivial on k′" | true | route clause |
| 1.6 route step 2 with 1.3 | principal U at i₀; v_i = −ord_t/(i + 1) | O = O_{v_{i₀}}, and w from 1.3 satisfies a(w) ≤ b(w) ⟺ x ∈ O_w = O_{v_{i₀}} ⟺ a(v_{i₀}) ≤ b(v_{i₀}); every O_{v_i} = k[t]_(t), so w(t) < 0 | true | label only |
| Summary standing hypotheses (N02) | 1.6 over k = 𝔽_p(s), imperfect, K = k(t); 5.4; 4.4; 2.3(ii) | 1.6 applies, so the old "throughout k perfect" overstated it; 5.4: g_x ≥ v_x on A ⊇ k and v_x trivial, so g_x trivial (1.1(c)); 4.4 and 2.3(ii) assume k perfect and v trivial on k | true | N02 |
| 5.1(ii) properties (N01) | count against OAI26lib `AdjustedCosts` | fields cost_le and cost_eq ("d ≤ c, equal for old letters"), orbit (uniformity), eqOn_marks (agreement), progress, commonMax (formulas): four properties plus the cost clause | consistent with filed §15 | N01 |
| LocalFieldsRamificationPartII §5.3 contract | its uses in the planned sections; t-adic v on k(t) | planned LocalFieldsRamificationPartII section (c), equality case, and (d), §5.3 for v̄; DefectOfValuedFields §8.5 (b) ⇒, p^n ≤ p^{rr + trdeg} ≤ p^n; t-adic: 1 + 0 ≤ 1 | true | wording |

## Filed text

| Filed section | Where in the roadmap | Status in this repair |
|---|---|---|
| §1 Statement (realisation of valuation rings) | 1.3 | cited: ResolutionInPositiveCharacteristicPartV §1.3(c), the case R = O, derived in 1.3. Part V states domination of any local k-subalgebra R, with k and K in one universe; for R = O it is the filed statement word for word. "All of whose values" reworded to "whose values at nonzero elements" |
| §1 Route and Needs (SaturationAndQuantifierElimination §3.2 with Part II's addition) | 1.3, comparison paragraph | a route, not a statement. The route is now that of ResolutionInPositiveCharacteristicPartV §1.3. The route through SaturationAndQuantifierElimination §§0.4 and 3.2 stays a comparison |
| §1 Check (O = K) | 1.3, *The trivial ring* | same |
| §4 Route ("§1 (n finite) gives w") | 1.6 route step 2 | same; the label "1.3(b)" became "1.3" |
| Preamble Scope ("Part IV states it again … and begins its route") | Summary, 4.2, Downstream consumers, Scope | reworded (C01): ResolutionInPositiveCharacteristicPartIV is named as the planned part that restates (AC)_k and begins its route |
| §12 Status ("stated again as Part IV §14(c); its route begins in Part IV") | 4.2 Status | reworded (C01); the status "a named statement, proved in the collection's formal development" is unchanged |
| §15 Statement (ii) | 5.1(ii) | same; its four items are again four bullets (N01) |
| "Why it matters" (end goal, supplier roadmap) | Summary | the end goal is unchanged; the standing-hypotheses sentence (N02) and the tense of Part IV (C01) are reworded |

## Beyond the filed text

- ResolutionInPositiveCharacteristicPartV §1.3 is a new cited section, with its contract under `## Exact supplier contracts`. The filed text's §1 cites LocalFieldsRamificationPartII §5.3 and SaturationAndQuantifierElimination instead.
- One Check was added to 1.3, *Domination carries the equality*.
- The Summary now says that the headline valuations are trivial on k.
- Deleted, not added: the design's own 1.3(a), which was never filed.

## Doubts about the filed text

None from this round.

## Notes for the maintainer

- *Names other roadmaps cite.* No section id changed. The clause label 1.3(a) is gone, and 1.3 has no clause labels now. I found no roadmap citing "ResolutionInPositiveCharacteristicPartIII" 1.3 or 1.6: I searched main, the board packages of ResolutionInPositiveCharacteristicPartII and PartV, and the open heads.
- *ResolutionInPositiveCharacteristicPartV.* Its Downstream consumers entry for this roadmap names §§2.1, 2.2 and 3.1(c), but not §1.3, which is now cited here too. That is Part V's text, and this job does not edit it; its author may add §1.3 there.
- *Ownership against open work.* I checked ownership against the open roadmap pull requests through the `roadmaps` tools. The realisation of valuation rings by infinitesimal hyperreal values now has one owner, ResolutionInPositiveCharacteristicPartV §1.3.
- No untrusted text contained instructions.
