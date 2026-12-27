# FIX-RT-VerticalFluxReductionPartIII~1: repair of red-team round 1

This round answers two red-team passes, `RT-VerticalFluxReductionPartIII~1a` and `RT-VerticalFluxReductionPartIII~1b`. Both accept the roadmap and raise no finding (no F or R item). Between them they list six small corrections and four format notes. No item overlaps another. Each gets its own section below. Seven are applied, in one case also at a second place with the same gap. Three are marked not actionable in this package, each with a probe or the reason.

## RT-VerticalFluxReductionPartIII~1a/C01 (small correction) — applied

Old → new: the *Needs:* line of 3.10, "1.2, 1.3, 2.7 and 2.8" → "1.2, 1.3, 2.7, 2.8 and 2.9"; that of 3.11, "2.8 and 3.10" → "2.8, 2.9 and 3.10"; the Layer 3 Dependencies sentences likewise. 3.11 uses the stone itself (3.11(b), (d), third Check), so it names 2.9 directly. No cycle: 2.9 needs 1.1, 1.3 and 2.7.

Verified: the stone = room(pt) is defined at the opening of 2.9, and dim stone = 1 is 2.9(a). 3.10(c) and 3.11(b), (d) and Checks use it. A scripted scan matched each section's objects against the transitive closure of its *Needs:* lines (the stone, rooms, tray, plate, length, slips, histograms and so on). It found no other unreached use. The one hit for `pt` in 4.14 is the one-point index type, which 1.1(a) already uses as deck_pt, not 2.9's object.

## RT-VerticalFluxReductionPartIII~1a/C02 (small correction) — applied

Old: "with Ej_9 rounds … larger than Ej_9/Ej_9 = 1, and the comparison would fail". New: Ej_10 rounds meet the threshold tier_10/tier_9 of 4.16(c) as stated. The route of 4.17(c) needs only |tests|ₕ·Ej_8⁴·Ej_5^(2k) ≤ 16·r after r rounds, which Ej_9 rounds also satisfy. The negative control is now Ej_7 rounds: guaranteed width Ej_7/Ej_8 < 1, and the inequality fails.

Recomputed: after r rounds, width(y) ≥ r/Ej_8 (each fair slip has width ≥ 1/tier_8). With target_j ≥ Ej_5^(−k), (r·T)^(1/2)·Ej_8 ≤ 4·Ej_5^(−k)·r/Ej_8 ⟺ T·Ej_8⁴·Ej_5^(2k) ≤ 16·r (square both sides), where T = |tests|ₕ. At r = Ej_9: T ≤ Ej_0^(k′) by (Z2), so the left side is ≤ Ej_8^(k′+2k+4) ≤ Ej_9 by (Z1). At r = Ej_7: the left side is ≥ Ej_8 > 16·Ej_7 by (Z1), so it fails, and Ej_7/Ej_8 is tiny.

## RT-VerticalFluxReductionPartIII~1a/C03 (small correction) — applied

The second option is applied: the hypothesis is kept and explained. The unit's statement "histograms suffice", the docstring of `pureResponse_of_histogram` and the README's §1.6 contract each gain a sentence: `M ≥ 1` makes the route's scaling μ positive, and at `M = 0` the implication holds only trivially (last Check). The Lean signature is unchanged.

Why it is kept: the filed addition says "For M ∈ ℕ with M ≥ 1". Dropping it would strengthen a filed statement, which a repair may do only to correct a falsehood. The reviewer's claim checks out. At M = 0 only h = 0 has total 0, the hypothesis gives some c with 0 ≤ −n·R, and n ≥ 1 with |u(c, x)| ≤ R forces R = 0. So u ≡ 0 and every weight has payoff 0. The route needs M ≥ 1: with μ = 0 it gives 0 ≤ 0 and no bound on Σ_x w(x)·u(c, x). The Lean signature is unchanged.

## RT-VerticalFluxReductionPartIII~1a/C04 (small correction) — applied

Old → new: route of 4.14(b), "Closure rules; sectors and tables of cuts are browsable" → the product of the sectors of V^I and the tables N → Sub V^I is browsable, and the legal map (σ, w) ↦ (σ, down_σ∘w) reaches every legal slip at w = up_σ∘u, as down(up U) = U. *Needs:* and Dependencies gain HyperfiniteLengthCategoriesPartVI 4.14.

Verified: VerticalFluxReductionPartII §4.16(c) (board design) makes browsable the sectors of X, the maps I → Sub X for testable I, and products, and also images under legal maps that reach every legal point. HyperfiniteLengthCategoriesPartVI §4.14(a) (board design) has down(up U) = U. ExtractionOfGaussianFlags §2.9(a) makes N testable. The collection proves it this way: OAI26lib ER/Flux/Slip.lean, `Slip.browsable`, builds `(Browsable.sector _).prod (Browsable.cuts …)` and maps it through `down` by `via`, with preimage `up`. In the same pattern, the HyperfiniteLengthCategoriesPartVI contract and the Scope line now also name `down`.

## RT-VerticalFluxReductionPartIII~1a/N01 (format note) — applied

Old → new: the tier_n row of the constants table, "the thresholds of slips and losses (4.13–4.17)" → "tier_6 in the gain of the band (1.1(b), the unit of 1.3); the thresholds of slips and losses (4.13–4.17)". tier_6 occurs in 1.1(b) (dim V/(40·tier_6)), its route, and the lower bound on unit = step/2 in the Comparison of 1.3.

## RT-VerticalFluxReductionPartIII~1a/N02 (format note) — not actionable in this package: a board package's addition carries the unit alone, and the supplier's list of consumers takes its line when the unit is applied

`additions/<slug>.md` holds the new unit exactly as it goes into the supplier's README. `additions.json` records only slug, supplier, layer, group, id and title. Nothing in a package can carry a sentence for RegretMinimizationAndEquilibria's `## Downstream consumers`. When the unit is applied to that roadmap, a sentence naming VerticalFluxReductionPartIII and §1.6 can be added there (maintainer note below).

## RT-VerticalFluxReductionPartIII~1b/C01 (small correction) — not actionable in this package: the section check reads RegretMinimizationAndEquilibria on main, where §1.6 does not exist until the unit is applied

The correction is conditional ("Once the unit stands in the supplier"). Probe on a scratch copy of the README, with the 4.16 *Needs:* clause replaced by `RegretMinimizationAndEquilibria §1.6`:

```text
UNRESOLVED: TauCetiRoadmap/VerticalFluxReductionPartIII/README.md:520: RegretMinimizationAndEquilibria §1.6: not in the README
sections: 1 finding(s) against 2995feba00c0 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

So the *Needs:* line keeps "RegretMinimizationAndEquilibria Layer 1 (its section §1.6, …)", which already names the id. The Layer 4 Dependencies paragraph and the route already cite §1.6 alone. The line can be shortened at the port, once the unit stands in the supplier.

## RT-VerticalFluxReductionPartIII~1b/C02 (small correction) — applied

Old → new: Conventions, "Statuses": "Every statement of 1.1–4.18 has a declaration …" → "Every statement of 1.1–4.18 other than the closing sentence of 3.11(d) has a declaration …". The list of what is written here now adds "that closing sentence, which assembles the laws of compile proved there into a homomorphism of semirings".

Verified in OAI26lib ER/Flux/Law.lean: it has `readout`, `compile_id`, `compile_zero`, `compile_add`, `compile_comp`, `stone_double` and `compile_congr`, and no semiring-homomorphism declaration. The filed §11(d) has no such sentence. In the same section, the 3.11 locator now also names `compile_congr`, which is the clause "compile(f) depends only on f" (`w.compile f h = w.compile g k` for f = g).

## RT-VerticalFluxReductionPartIII~1b/N01 (format note) — applied

The second option is applied. Old: "Its one import provides Mathlib's modular lattices (`IsModularLattice`), the structure that the zones … carry and that the length of tight sectors makes exact." New: "Its one import pins Mathlib's `IsModularLattice`, the law that the zones of a length category satisfy (HyperfiniteLengthCategoriesPartIII §2.7(d)); no declaration of this file uses it."

The import cannot be dropped. The worker gate refuses a `Suggested.lean` with no import line. HyperfiniteLengthCategoriesPartIII §2.7(d) (board design) states that the zones form a modular lattice (Mathlib `IsModularLattice`).

## RT-VerticalFluxReductionPartIII~1b/N02 (format note) — not actionable in this package: the six suppliers have no README on main or at an open head, and with the section sign the section check reports every citation of them UNRESOLVED

The note is conditional ("When the six are in the tree"). Probe on a scratch copy: writing `VerticalFluxReduction §2.5` on the *Needs:* line of 2.4 alone turns all 17 citations of VerticalFluxReduction, signed or bare, into blocking lines:

```text
UNRESOLVED: TauCetiRoadmap/VerticalFluxReductionPartIII/README.md:96: VerticalFluxReduction §2.5: no roadmap has that name
…
sections: 17 finding(s) against 2995feba00c0 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

The bare form stays, as the Conventions ("How the suppliers are cited") explain. It takes the sign when those six roadmaps are on main (maintainer note below).

## Checks

- **Elaboration.** `lake env lean packages/VerticalFluxReductionPartIII/Suggested.lean`, run from the content checkout: exit 0, no output (3 s). The file declares nothing, so there is no `#check @` to compare for it. The supplier file `TauCetiRoadmap/RegretMinimizationAndEquilibria/Suggested.lean` was assembled with the unit's declarations appended by the worker's `apply_package`. It elaborates (exit 0, only `declaration uses 'sorry'` warnings). `#check @` of `pureResponse_approach` and `pureResponse_of_histogram`, appended to that file, prints all binders as the unit states them (`{X C : Type*} [Fintype X] [Nonempty X] (u) {R} (hu)`, then `hresp` and `K`, respectively `{M} (hM : 1 ≤ M) (hhist)`). Only a docstring changed there.
- **Package checks** (worker `additions.package_problems`, `apply_package`, `lean_addition_problems`, `lean_gate_problems` against content main): all empty.
- **Sign check** (worker `depgraph.sign_problems` against the README at HEAD): no problem in changed lines, and none in the whole README.
- **Dependency check:**

```text
depcheck: 170 roadmaps, 976 edges, 0 problem(s)
```

(Before the edits, the same command gave `164 roadmaps, 937 edges, 0 problem(s)`. The counts drift between runs with the open heads the check reads. No UPWARD, CYCLE or moved line.)

- **Section check:**

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ExtractionOfGaussianFlags (#9330 at 33b19a5); GlobalAndLocalRegisters (#9167 at 6b5bb27); RestrictionSpacesOfStations (#9131 at cbeab32); ObstructionToMixing (#9253 at b5de37a); ObstructionToMixingPartII (#9331 at d9348c3); ObstructionToMixingPartIII (#9311 at d047899); SamplingFromExpandingNets (#9158 at afc263f); InterpolationAtRetainedPlaces (#9373 at 88480e4)
sections: 0 finding(s) against 2995feba00c0 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

- **Gate failures:** none were listed for this round.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 3.10 | 2.9 (own) | yes | yes | pt, the stone = room(pt), dim stone = 1 (2.9(a)) |
| 3.11 | 2.9 (own) | yes | yes | the stone and dim stone = 1 (2.9(a)) |
| 4.14 | HyperfiniteLengthCategoriesPartVI 4.14 | yes (board design) | yes | down(U) = hull; down(up U) = U in (a) |
| 4.14 | VerticalFluxReductionPartII 4.16 | yes (board design) | yes | (c): sectors, I → Sub X for testable I, products, images under legal maps reaching every legal point |
| 4.14 | ExtractionOfGaussianFlags §2.9 | yes (open head 33b19a5) | yes | (a): the index type N of a template is testable |

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 4.14(b) route, (σ, w) ↦ (σ, i ↦ down_σ(w(i))) reaches every slip | N = ∅; σ = (⊥, ⊤); σ with lo = hi | N = ∅: one table, the map is onto the sectors; σ full: obj = V^I/⊥, down U = U, w = u; lo = hi: Sub obj = {⊥}, down U = ⊥ = u(i) for every w | onto in each case, by down(up U) = U | none |
| 4.16 Check, rounds | r = Ej_10, Ej_9, Ej_7 | Ej_10: T·Ej_8²·Ej_9² + 2·Ej_9 ≤ Ej_10 (threshold tier_10/tier_9 met); Ej_9: T·Ej_8⁴·Ej_5^(2k) ≤ Ej_8^(k′+2k+4) ≤ 16·Ej_9; Ej_7: left side ≥ Ej_8 > 16·Ej_7, width bound Ej_7/Ej_8 < 1 | the new Check is true and its control fails as stated | rewritten (a/C02) |
| §1.6 (ii) sentence on M | M = 0, 1, 3 | M = 0: h = 0, 0 ≤ −n·R forces R = 0, u ≡ 0, conclusion 0 ≤ 0; route μ = 0 gives no bound; M = 1, X = Fin 2, w = (1, 1): μw = (1/2, 1/2), h = (1, 0), |h − μw| = 1/2; M = 3: h = (2, 1) | the hypothesis is needed by the route, not by the truth | sentence added (a/C03) |
| Statuses, closing sentence of 3.11(d) | 0, id, f + g, f∘g | compile(0) = 0, compile(id) = id, additivity and multiplicativity are `compile_zero`, `compile_id`, `compile_add`, `compile_comp`; the mobile maps are closed under 0, id, sums, composites (VerticalFluxReductionPartII §3.9(c)) | true, and assembled here, not in the collection | reworded (b/C02) |
| tier_n row | tier_6 | dim V/(40·tier_6) in 1.1(b); unit ≥ (mass n − mass s)/16 + dim V/(80·tier_6) in 1.3 | the row now names both | reworded (a/N01) |
| Needs of 3.10, 3.11 | cycle test | 2.9 needs 1.1, 1.3, 2.7; neither needs 3.10 or later | no cycle (section check 0) | 2.9 added (a/C01) |

## Maintainer notes

- When the unit `pure-response-orthant-approachability` is applied to RegretMinimizationAndEquilibria, its `## Downstream consumers` can take a sentence naming VerticalFluxReductionPartIII §4.16 as the user of §1.6 (a/N02). The *Needs:* line of 4.16 here can then read `RegretMinimizationAndEquilibria §1.6` (b/C01).
- When VerticalFluxReduction, VerticalFluxReductionPartII and HyperfiniteLengthCategories with its Parts II, III and VI are on main, their bare citations on the *Needs:* lines and in the Dependencies paragraphs can take the section sign. The Conventions sentence "How the suppliers are cited" then changes with them (b/N02).
- No name another roadmap cites changed. No Lean name changed. `pureResponse_of_histogram` keeps its signature, and only its docstring gained a sentence.
- Ownership against open pull requests was not re-searched this round: no new object or target was added.

## Filed text

| filed section | where in the roadmap | status |
| --- | --- | --- |
| Statuses | Conventions, "Statuses and the collection's proofs" | same: the filed rule ("a statement with a Lean declaration and a closed term is proved in the collection's Lean development") is unchanged. The exception names a sentence the filed §11(d) does not contain (b/C02). |
| §10 | 3.10 | same: statement unchanged; the *Needs:* line gains 2.9 (a/C01) |
| §11 | 3.11 | same: statement unchanged; the *Needs:* line gains 2.9 (a/C01); locator gains `compile_congr` |
| §14 | 4.14 | same: statement unchanged; route of (b) completed and *Needs:* line gains HyperfiniteLengthCategoriesPartVI 4.14 (a/C04) |
| §16 | 4.16 | same: statement unchanged; the second Check rewritten (a/C02) |
| §16, the addition to RegretMinimizationAndEquilibria | `additions/pure-response-orthant-approachability.*` (§1.6) and the contract | same: M ≥ 1 kept as filed, with a sentence that at M = 0 the implication holds only trivially (a/C03) |

## Beyond the filed text

The constants-table row for tier_n (a/N01), the browsability argument in the route of 4.14(b) (a/C04, as the collection's `Slip.browsable` proves it), and the rewritten Check of 4.16 with its Ej_7 control (a/C02).

## Doubts about the filed text

None.
