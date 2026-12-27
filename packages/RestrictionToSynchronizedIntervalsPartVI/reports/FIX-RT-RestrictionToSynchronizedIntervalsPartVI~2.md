# FIX-RT-RestrictionToSynchronizedIntervalsPartVI~2

Both red-team passes return "needs_changes". Each has one finding (P2), and each pass's finding is the other pass's small correction:
- pass a F01 = pass b C01 (the bare citations of RestrictionToSynchronizedIntervalsPartV);
- pass b F01 = pass a C01 (the Summary's sentence on suffix saturation).

Pass b also has N01. All three items are true, and all are applied.

- Changed: `packages/RestrictionToSynchronizedIntervalsPartVI/README.md` only.
- Unchanged: `Suggested.lean`, `metadata.toml`, `sources.toml`, `additions.json` (`{"additions": []}`), and `design/plan.json` (its `gaps` list is empty).

## RT-RestrictionToSynchronizedIntervalsPartVI~2a/F01, RT-RestrictionToSynchronizedIntervalsPartVI~2b/C01 (P2) — applied

Signed all 36 bare RestrictionToSynchronizedIntervalsPartV citations: the Needs lines of 1.1, 1.3, 1.6, 1.11 and 2.13–2.17, and both Dependencies paragraphs. Example: "RestrictionToSynchronizedIntervalsPartV 2.7 and RestrictionToSynchronizedIntervalsPartV 2.9" → "RestrictionToSynchronizedIntervalsPartV §§2.7 and 2.9". Every id is unchanged. The Conventions sentence on the bare form no longer names this roadmap.

## RT-RestrictionToSynchronizedIntervalsPartVI~2b/F01, RT-RestrictionToSynchronizedIntervalsPartVI~2a/C01 (P2) — applied

Summary: "every free sub-bar U of X into a free sub-bar V of Y of the same mass" → "… U of X of length β into a free sub-bar V of Y of length β and the same mass", as 2.12(b) has. New 2.12 Check (ℤ/4, f = 2, U = V = 2ℤ/4), listed under Examples.

## RT-RestrictionToSynchronizedIntervalsPartVI~2b/N01 (format note) — applied

Summary, lens-binding bullet: "has length mass(U)·res(s.t·ν_t·log p)" → "has dimension mass(U)·res(s.t·ν_t·log p)". This is dim glaze(U, s, t, p) of 2.15(e). Elsewhere the README writes "has dimension" for dim.

## Evidence for the items above

**Part V citations (2a/F01, 2b/C01).**
- **The open pull request.** RestrictionToSynchronizedIntervalsPartV is open roadmap pull request #9491 (new roadmap, head 0973ba4), listed in `open-pull-requests.md` and in `roadmaps list`. It is earlier in the merge order (line 654; this roadmap is 655).
- **The cited sections.** At that head the sections 1.4 and 2.6–2.10 carry the cited ids, and each states what the routes here use (table below).
- **The rewrite.** A scratch script rewrote each maximal run "N a, N b and N c" into "N §§a, b and c". It touched 18 lines and 36 ids and asserted that no bare id is left.
- **Contract.** The bullet under `### From TauCetiRoadmap.RestrictionToSynchronizedIntervalsPartV` was already signed.
- **Pattern sweep.** No other bare Part V citation remains (`grep 'RestrictionToSynchronizedIntervalsPartV [0-9]'` gives none).
- **The other bare suppliers.** HyperfiniteLengthCategories, its Parts II and III, and RestrictionToSynchronizedIntervalsPartIV still have no open pull request (`roadmaps list`), so they keep the bare form the first round settled.
- **The worker's sign check.** `depgraph.sign_problems` on the new README, with the old one as `before`, gives `[]`; on the whole README it gives 0, before and after.

**Summary sentence (2b/F01, 2a/C01).**
- **The hypothesis in 2.12(b).** It reads "U and V are free of length β and mass m". Filed §12(b) has "free of bar B and mass m". The library's `saturation` takes `u : U.Free B m` and `v : V.Free B m`, with the same `B` as X and Y (OAI26lib, the extraction of RC/HX/BarSaturation.lean, line 66).
- **The counterexample holds.** Take ℤ/4 with f multiplication by 2 and c = 1, so 2·Y = range f. Let U = V = 2ℤ/4 (length 1, mass 1). Then f(U) = 0 ≤ V, but V ⊓ range f = 2ℤ/4. Also f⁻¹(V) = ℤ/4, while U ⊔ 2·X = ker f ⊔ U = 2ℤ/4.
- **The general witness.** Review b's ρ_(β/2) example is excluded once the length is β. A free sub-bar of length β and mass m inside Im_(β/2)(X) has dim ρ_(β/2)(U) = (β/2)·m ≤ dim Im_β(X) = 0 (RestrictionSpacesOfStations §2.9(a)), so m = 0.
- **Computed count.** A scratch script on (ℤ/4)², over all 256 endomorphisms, c ∈ {0, 1}, and U, V ≅ (ℤ/2)^m of the same m ≥ 1 with f(U) ≤ V and 2^c·Y ≤ range f: 1260 cases, saturation fails in 348.
- **Control.** The same script with U, V ≅ (ℤ/4)^m (length β) reproduces the README's existing "2340 cases" with 0 failures.
- **Pattern sweep.** No other sentence states saturation. "Saturation" occurs at the Layer 2 title, 1.4's formal-statements paragraph, the Conventions table, the layer guide, scope, consumers and the comparison, but none states a hypothesis. The `Suggested.lean` docstring names 2.12(b) only as not statable.

**Lens bullet (2b/N01).** 2.15(e): "dim glaze(U, s, t, p) = mass(U)·res(s.t·ν_t·log p)", where glaze(U, s, t, p) = lo(s, t, p)(K_s(U)) and K_s(U) is K_canon(U) at s. The word "length" stays where it names a bar's length or a length category. "Layer 2 computes lengths" and "the length of the lens binding" (layer guide, Layer 2 opening, comparison item 3, `Suggested.lean` docstring) carry no number beside a bar length and are unchanged.

## Supplier citations added or changed

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | RestrictionToSynchronizedIntervalsPartV §2.7 | yes, open head 0973ba4 | yes | definition of bind₂ and bind; (a) freeness of bind₂ |
| 1.1 | RestrictionToSynchronizedIntervalsPartV §2.9 | yes, open head 0973ba4 | yes | knot₂; (c) ey₂(s, p, x)(bind₂(U, p, x)) = knot₂(U, s, p) for wide x |
| 1.3 | RestrictionToSynchronizedIntervalsPartV §1.4 | yes, open head 0973ba4 | yes | (c) crop form dim g(drip(π, U)) = dim ρ_B(f(U)) |
| 1.3 | RestrictionToSynchronizedIntervalsPartV §2.9 | yes, open head 0973ba4 | yes | knot₂, trays and pours |
| 1.6 | RestrictionToSynchronizedIntervalsPartV §2.9 | yes, open head 0973ba4 | yes | (d) OK A with ht A moderate at d: ver₂(s, p, A) keeps knot₂ |
| 1.11 | RestrictionToSynchronizedIntervalsPartV §2.9 | yes, open head 0973ba4 | yes | (c) knot free of bar B, mass mass(U)·res μ_s; (d) Seat j gives drip(pour(s, p, j, m), knot₂) = knot |
| 2.13 | RestrictionToSynchronizedIntervalsPartV §2.7 | yes, open head 0973ba4 | yes | restrict legal and monotone, mass monotone |
| 2.13 | RestrictionToSynchronizedIntervalsPartV §2.9 | yes, open head 0973ba4 | yes | the slot bindings K(U) |
| 2.13 | RestrictionToSynchronizedIntervalsPartV §2.10 | yes, open head 0973ba4 | yes | (c)–(d) reeds: the pair of restrictions maps K^(s)(U) onto the product |
| 2.14 | RestrictionToSynchronizedIntervalsPartV §2.6 | yes, open head 0973ba4 | yes | (a) s.t·log p·share(p, s.a, s.b) = μ_s; (c) Slim gives widths |
| 2.14 | RestrictionToSynchronizedIntervalsPartV §2.7 | yes, open head 0973ba4 | yes | (a) bind(U, p, x) free of bar B, mass mass(U)·res x |
| 2.14 | RestrictionToSynchronizedIntervalsPartV §2.8 | yes, open head 0973ba4 | yes | (f) arcs keep bind(U, p, x) |
| 2.14 | RestrictionToSynchronizedIntervalsPartV §2.9 | yes, open head 0973ba4 | yes | (c) freeness and images of the slot bindings |
| 2.15 | RestrictionToSynchronizedIntervalsPartV §2.9 | yes, open head 0973ba4 | yes | (c) slot bindings free of bar B, mass mass(U)·res μ_s |
| 2.15 | RestrictionToSynchronizedIntervalsPartV §2.10 | yes, open head 0973ba4 | yes | (a) tight intervals; (b) tightening; (d) reeds of slot bindings |
| 2.16 | RestrictionToSynchronizedIntervalsPartV §2.9 | yes, open head 0973ba4 | yes | (c) slot bindings at t free of bar B |
| 2.16 | RestrictionToSynchronizedIntervalsPartV §2.10 | yes, open head 0973ba4 | yes | (b) tightening on the slot s |
| 2.17 | RestrictionToSynchronizedIntervalsPartV §2.9 | yes, open head 0973ba4 | yes | (c) K₂(U₁) free of bar 2B |

## Adversarial pass (statements written or changed)

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Summary, suffix saturation (repaired) | ℤ/4, f = 2, c = 1, sub-bars of length 2 | **Sub-bars:** the only subgroup ≅ ℤ/4 is ℤ/4, so U = V = ℤ/4. **Values:** f(U) = 2ℤ/4 = V ⊓ range f. | holds | length β added |
| same | ρ_(β/2) witness of review b | **Mass:** a length-β sub-bar of Im_(β/2)(X) has (β/2)·m ≤ 0, so m = 0. **Values:** U = V = ⊥, f(U) = ⊥ = V ⊓ range f. | excluded | — |
| same | c = β | **Hypothesis:** excluded by c < β. **Model:** the existing Check finds 252 failures of 2816. | needs c < β | none |
| New Check of 2.12 | ℤ/4, f = 2, c = 1, U = V = 2ℤ/4 | **Hypotheses:** 2·Y = {0, 2} = range f, c = 1 < 2, U and V of mass 1, f(U) = {0} ≤ V. **Conclusions:** V ⊓ range f = {0, 2} ≠ {0}, and f⁻¹(V) = ℤ/4 ⊄ 2ℤ/4 = U ⊔ 2X = ker f ⊔ U. | true as written | added |
| same | (ℤ/4)², all endomorphisms, length-1 sub-bars | **Short sub-bars:** three of mass 1, one of mass 2. **Count:** 1260 cases, of which saturation fails in 348, the preimage claim in 276 and f⁻¹V = ker f ⊔ U in 348. **Control at length 2:** 2340 cases and 0 failures, the README's count. | true as written | added |
| Summary, lens binding | 2.15(e) | **Same quantity:** dim glaze(U, s, t, p) = mass(U)·res(s.t·ν_t·log p), with glaze = lo(s, t, p)(K_canon(U) at s). | holds | wording |
| Needs and Dependencies, Part V | the 18 lines | **Ids:** 36 before and 36 after, the same in order on every line. **Sign check:** none flagged. **Section check:** reads Part V at 0973ba4, 0 findings. | holds | sign |

## Checks

**Dependency check** (the final README):

```text
depcheck: 175 roadmaps, 1034 edges, 0 problem(s)
```

There is no UPWARD, CYCLE or `moved:` line.

**Section check** (the final README):

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RestrictionSpacesOfStations (#9131 at cbeab32); RestrictionSpacesOfStationsPartII (#9230 at c369113); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea); RestrictionToSynchronizedIntervalsPartV (#9491 at 0973ba4); PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3); RestrictionToSynchronizedIntervalsPartIII (#9483 at 538a9fc); RestrictionToSynchronizedIntervals (#9486 at 25ea784)
sections: 0 finding(s) against 8c8c970794fa (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

RestrictionToSynchronizedIntervalsPartV is now read at its open head; at the previous head it was not.

**Negative control.** A scratch copy whose 2.17 Needs line cites RestrictionToSynchronizedIntervalsPartV §2.99 in place of §2.9 gave exactly one finding:

```text
UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVI/README.md:567: RestrictionToSynchronizedIntervalsPartV §2.99: not in the README
sections: 1 finding(s) against 8c8c970794fa (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

So the signed citations are read, and the 0 above is not vacuous.

That run read RestrictionToSynchronizedIntervals at a newer head of #9486 (4b990e9). Between 25ea784 and 4b990e9 the pull request changes only `TauCetiRoadmap/GraphConnectivityAndFlows/README.md` (two lines). Its §4.11(b), cited by 2.14, is unchanged.

**Edges.** The README before this repair, the repaired README and the control copy, run back to back, each gave `depcheck: 175 roadmaps, 1034 edges, 0 problem(s)`. Signing adds no roadmap edge, because RestrictionToSynchronizedIntervalsPartV was already a supplier. It only makes the section ids readable.

## Suggested.lean

- **Unchanged.** No finding touches the one declaration or the module docstring.
- **Elaboration.** `lake env lean packages/RestrictionToSynchronizedIntervalsPartVI/Suggested.lean`, run from the content checkout at the pins, gave exactly one message: `52:8: warning: declaration uses 'sorry'`.
- **Mechanical `#check`.** A scratch copy with `#check @TauCetiRoadmap.RestrictionToSynchronizedIntervalsPartVI.exists_isUnit_add_eq_of_semilocal` printed `∀ (R : Type u_1) [inst : CommRing R] [Finite (MaximalSpectrum R)], (∀ (m : MaximalSpectrum R), Nat.card (R ⧸ m.asIdeal) ≠ 2) → ∀ (a : R), ∃ u v, IsUnit u ∧ IsUnit v ∧ u + v = a`. This is identical to `signatures.md` and to README 1.4(a′), binder for binder. There is no section variable, so nothing changed.

## Notes for the maintainer

- **A new signed supplier.** This roadmap now cites RestrictionToSynchronizedIntervalsPartV in signed form at the ids its open head defines: §1.4 and §§2.6–2.10. That roadmap is a new roadmap, not a revision, and is earlier in the merge order. If it renumbers before merging, these citations follow it.
- **Still bare.** HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII, HyperfiniteLengthCategoriesPartIII and RestrictionToSynchronizedIntervalsPartIV stay in the bare form. They are board designs with no open pull request, and the Conventions say so. Sign them when each gains an open head.
- **Nothing else.** No Lean name changed, no supplier addition and no new source. Ownership is unaffected.

## Beyond the filed text

- In 2.12, the Check "Saturation needs sub-bars of length β", a negative control for the hypothesis that filed §12(b) already has.
- In Layer 2's Examples, its mention.

## Filed text

| Filed section (board issue #42332) | In the roadmap | Status |
| --- | --- | --- |
| §1 | 1.1 | same statement. The filed Needs "Part V §§7, 9" is written RestrictionToSynchronizedIntervalsPartV §§2.7 and 2.9, now signed. |
| §3 | 1.3 | same. The filed "Part V §§4, 9" is written RestrictionToSynchronizedIntervalsPartV §§1.4 and 2.9, now signed. |
| §6 | 1.6 | same. The Part V §2.9 citation is now signed. |
| §11 | 1.11 | same. The Part V §2.9 citation is now signed. |
| §12 | 2.12 | same statement. A Check is added. The Summary's restatement now carries the filed hypothesis "free of bar B and mass m" for U and V. |
| §§13–17 | 2.13–2.17 | same statements. The Part V citations on their Needs lines are now signed. |

No filed statement was changed; there is no `corrected:` row.

## Doubts about the filed text

None.
