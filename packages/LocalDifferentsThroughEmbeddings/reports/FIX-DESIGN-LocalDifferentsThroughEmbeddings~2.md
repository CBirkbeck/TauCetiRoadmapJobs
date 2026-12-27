# FIX-DESIGN-LocalDifferentsThroughEmbeddings~2

Repair of the design after the review `REV-DESIGN-LocalDifferentsThroughEmbeddings` (one finding, F01; small corrections C01–C03; format note N01). Files changed: `packages/LocalDifferentsThroughEmbeddings/design/README.md` and `packages/LocalDifferentsThroughEmbeddings/design/plan.json`. `sources.toml` is unchanged (no source added or dropped).

## F01 (P2) — applied

Verified. The filed (A1) (filed text, Needs of §6) opens "Let L/K be a finite extension" and puts separability on the count only; GlobalFields §0.4 on main is stated for every finite extension, with the purely inseparable `𝔽_2(s)/𝔽_2(t)` as its own Check. The two other clauses hold without separability: τ is uniformly continuous for w and Ω is complete, so it extends to L_w; the restriction of |·| to the finite extension τ(L_w) of the complete K_v is the unique extension, |N(·)|^(1/n_w), for every finite extension; and ‖x‖_w = ‖N_(L_w/K_v) x‖_v is GlobalFields §0.4.

Change (README, the entry under `### From TauCetiRoadmap.GlobalFields`): "Let L/K be a finite separable extension … number exactly n_w" → "Let L/K be a finite extension … number exactly n_w = [L_w : K_v] when L/K is separable"; the route's separable-degree sentence now serves "the count alone"; the unique extension is said to hold "separable or not"; added Check: `𝔽_2(s)`, `s² = t`, over `𝔽_2(t)` at P of degree d — one embedding, n_w = 2, ‖P(s)‖_w = 2^(−d) = |τ(P(s))|². Same in `plan.json` `gaps[0]` (`detail`, `needs`); the detail's description of GlobalFields §0.4 now says the map `L ⊗ K_v → Π L_w` is onto with nilradical kernel and an isomorphism when L/K is separable, as §0.4 states it.

Pattern: no other place states the addition with "separable" (grep of README and plan: the remaining "separable" lines are 4.11(c) and `AlgHom.card`, on number fields, and `PadicComplex.separableSpace`). Consumers 3.5(c), 3.5(e), 3.6(c), 3.8(d), 3.8(f) use it at base ℚ, where it is separable: unaffected.

## C01 — applied

"it uses the Notation" → "it uses the Conventions" in the two Downstream-consumer lines (AmbientAbelianVarieties, SmallSectionsOnAmbientAbelianVarieties). Same pattern in `plan.json` `consumers`: "Notation" → "Conventions" for EllipticCurveTorsorPoints, AmbientAbelianVarieties and SmallSectionsOnAmbientAbelianVarieties.

## C02 — applied

Verified: OAI26lib line 88 (`Divisor.small`, under `[PlaceAPI]`, applies `PlaceAPI.approx` with centres `fun _ => 0`), and line 95 (`exists_num_den` calls `Divisor.small`). The filed route has the sentence in (d). Moved "The collection's declaration takes the class as an instance argument and applies statement 1 with b = 0." from the end of the route of 3.8(e) to the end of the route of 3.8(d).

## C03 — applied

Verified: 1.1(b)'s route names DeligneWeightsAndPurity §0.5(iv) only as "for K = ℚ this is …", and 1.1's Needs rightly omit it; 1.2(b) uses (ii). The contract entry now reads "§0.5(ii): … Used in 1.2(b) for pads … §0.5(iv), moving a transcendental, is the case K = ℚ of 1.1(b), named there for comparison." Same in `plan.json` `suppliers` (DeligneWeightsAndPurity `what`).

## N01 — applied

4.12 Needs: "Mathlib `LinearMap.exists_extend`, `Classical.epsilon`" → "Mathlib `LinearMap.exists_extend`; Lean `Classical.epsilon`". Under From Mathlib (actions and cardinals): "…, `LinearMap.exists_extend`; and, from Lean core rather than Mathlib, `Classical.epsilon`." `plan.json` keeps the prerequisite `mathlib:Classical.epsilon`: the plan's prerequisite prefixes are `target:`, `roadmap:`, `mathlib:`, `tauceti:`, `gap:` (no prefix for Lean core occurs in any board plan), and the declaration is available under every Mathlib import.

## The reviewer's questions (not findings; no edit)

- *The clause on what GlobalAndLocalRegisters adds to DeligneWeightsAndPurity.* It is borne out: the board package of GlobalAndLocalRegisters records the addition `dwp-cardinality-embeddings-fixed-fields` to DeligneWeightsAndPurity, Layer DWP.0, id 0.20, and the head of the open pull request that adds GlobalAndLocalRegisters carries DeligneWeightsAndPurity `### 0.20. The cardinality of ℂ_p, isomorphisms extending two embeddings, and fixed fields of automorphism groups`. Left as written (not my sentence to restructure; it is true).
- *The local-field structure on K_v ⊆ ℂ_p in 2.4(a).* For the package: Tau Ceti has the instance `IsDedekindDomain.HeightOneSpectrum.isNonarchimedeanLocalField_adicCompletion` (RingTheory/DedekindDomain/AdicValuation/ValuativeRel.lean, for a finite residue ring), so the definition can be carried through the completion at the prime of v, which the Remark of 2.4 and 2.3(f) already identify with K_v over ℚ_p. The design's statement is unchanged.

## Adversarial pass on the changed statements

| Statement | Instances | Values on each side | Result | Change |
| --- | --- | --- | --- | --- |
| Addition, count (separable) | ℚ(i)/ℚ into ℂ_3, ℂ_5, ℂ_2; into ℂ at the real place | embeddings 2, 1+1, 2, 2; n_w = 2, 1 and 1, 2, 2 | holds | none |
| Addition, count (inseparable) | `𝔽_2(s)`, `s² = t`, over `𝔽_2(t)` at P | K-embeddings L → Ω: 1 (X² − t = (X − √t)² in char 2); n_w = e·f = 2·1 = 2 | fails without separability: the condition is needed, as filed | added as a Check |
| Addition, extension | same inseparable case | τ: s ↦ √t extends to K_v(√t) → Ω, degree 2 over K_v | holds without separability | statement widened |
| Addition, norm clause | ℚ(i) at 2, x = 1+i, c = 1; real place, c = 1; L = K = ℚ(i) at its complex place, c = 2, n_w = 1 | 1/2 = (2^(−1/2))²; ‖x‖_w = \|x\|²; ‖x‖_w = \|τx\|² | holds | none |
| Addition, norm clause (inseparable) | P = t (d = 1); P = t² + t + 1 (d = 2) | ‖s‖_w = 1/2 = \|t\| = \|τ(s)\|²; ‖P(s)‖_w = 1/4 = \|P(t)\| = \|τ(P(s))\|² (P(s)² = P(s²) over 𝔽_2) | holds | widened |
| Addition, degenerate L = K | any v | one embedding, n_w = 1, ‖x‖_v = \|x\|^c (definition of c) | holds | none |
| Addition, route "L/K separable ⇒ L_w/K_v separable" | L_w generated over K_v by L | generators separable over K ⊆ K_v | holds | stated in the route |
| 3.8(d) route sentence (C02) | statement 1 of 3.8(b) with b ≡ 0 | \|x − 0\|_v ≤ exp(a(v)) at every v is "a covers x" (3.7(c)) | holds; matches OAI26lib line 88 | moved from (e) |

No Check or worked example of the roadmap uses an object whose statement changed except the addition's own Checks, recomputed above (the ℚ(i) values are unchanged).

## Checks

Dependency check:

```
candidate: LocalDifferentsThroughEmbeddings is not in the merge order yet; checked as if placed after RestrictionSpacesOfStationsPartIII (the intake inserts it when its design is accepted)
depcheck: 169 roadmaps, 959 edges, 0 problem(s)
```

No UPWARD or CYCLE line.

Section check:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea); EllipticCurveEnvironments (#9292 at 597216f)
sections: 0 finding(s) against 0385967eca9b (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

`roadmaps resolve` on the README: no citation and no Lean name found nowhere. `plan.json` parses as JSON, and the design lane's plan validator returns no error for it.

No gate failures were listed for this round. A design has no `Suggested.lean`; no Lean was elaborated.

## For the maintainer

- The planned GlobalFields §0.5 (`gap:globalfields-embeddings-over-a-place`) is now stated for every finite extension, with the count conditional on separability, as filed; the package writes the unit in that generality. Its expected id §0.5 is still free in GlobalFields on main (Layer 0 ends at §0.4).
- No name or id that other roadmaps cite changed.

## Beyond the filed text

- One Check added to the planned GlobalFields addition: the purely inseparable `𝔽_2(s)/𝔽_2(t)` (count fails, extension and norm clauses hold).

## Filed text

| Filed section | Where | Row |
| --- | --- | --- |
| §6 (its addition (A1)) | planned GlobalFields §0.5, listed under From TauCetiRoadmap.GlobalFields; `plan.json` `gaps` | moved; now as filed: every finite extension L/K, the count when L/K is separable (F01 restored the filed generality the design had narrowed) |
| §8 | 3.8 | reworded; the sentence on the collection's declaration stands in the route of (d), as filed (C02) |

## Doubts about the filed text

None.
