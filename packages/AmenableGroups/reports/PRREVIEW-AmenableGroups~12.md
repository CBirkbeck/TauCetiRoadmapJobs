# Review of AmenableGroups (pull request #8410 at fa88cf9)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 46 changed lines since `2d69cd0`. The change is a supplier addition: §9.7 (invariant means on nonempty commutative semigroups) at the end of Layer 9, and its signature at the end of `Suggested.lean`. It is accepted with no finding. The statement, its route through §9.2 and its three Checks are true: I computed each Check, the Lean statement elaborates, it excludes evaluation at a point on `ℕ`, and it gives the consumer's form in PressureLawsAndTaggedPacketsPartII §1.4 by linear extension. There are two small corrections: three older passages that list Layer 9 stop at §9.6, and the description does not name the added section. There are also two format notes, none blocking. One licence question is left for the human reviewers.

## C01 — The three passages that list what Layer 9 contains stop at §9.6

These three passages each list Layer 9 and stop at §9.6:

- the Summary's guide to the layers ("Layer 9 the Markov–Kakutani theorem, its solvable form, Day's fixed point theorem and invariant measures on compact spaces", README lines 60–61);
- the ownership paragraph of Scope and ownership ("namely the Markov–Kakutani theorem … solvable actions on compact Hausdorff spaces (Layer 9)", lines 1521–1524);
- the module docstring of `Suggested.lean` (the list after "The remaining headlines are stated below with `sorry`", lines 30–39).

None of them tells a reader that the layer now also owns the invariant means of commutative semigroups, and the docstring does not account for the file's last declaration. A supplier addition leaves old lines as they are, so the repair belongs to the next revision of AmenableGroups: add "and invariant means on commutative semigroups (§9.7)" to each list.

## C02 — The description's "new sections at the end of a layer" names neither the section nor the declaration added to AmenableGroups

The head adds one section, §9.7 *Invariant means on commutative semigroups*, at the end of Layer 9. It also adds one declaration to AmenableGroups' `Suggested.lean`. A reviewer of AmenableGroups cannot learn either from the sentence "Supplier additions: `TauCetiRoadmap/AmenableGroups` (new sections at the end of a layer, …)". Text that would be right: "Supplier addition: AmenableGroups §9.7, *Invariant means on commutative semigroups*, at the end of its Layer 9, with the signature `exists_add_invariant_mean_of_addCommSemigroup` at the end of its `Suggested.lean`; nothing else in that folder changes."

## N01 — The list of Downstream consumers could name PressureLawsAndTaggedPacketsPartII

That roadmap's §1.4 cites §§9.2 and 9.7, and nothing in AmenableGroups records that §9.7 has a consumer. Under the rules for a supplier addition, a line in `## Downstream consumers` is allowed, for example "PressureLawsAndTaggedPacketsPartII: §§9.2 and 9.7, for invariant means on commutative semigroups (its §1.4)."

## N02 — Untouched text: §7.6 and §4.3, the notes of the earlier reviews still stand

- §7.6 (README line 1134): "once those instances exist" neither plans nor excludes the packaged `AddEquiv` and `OrderIso`.
- §4.3 (line 646): "a section `s` of `φ`" is written for a `φ` that need not be surjective.

This change does not affect either passage. They are for a separate pull request.

## Previous findings

- The previous report had no finding (no R01, R02, …).
- Its C01 and C02 were about the description of an earlier pull request that revised this roadmap, so they do not apply to this one.
- Its N01 (§7.6 and §4.3) is not repaired. That text is untouched and the change does not affect it, so it is carried as N02 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| §9.7, README statement | one-point `M`; `ℕ`; null semigroup `{0, z}`, `x + y = z`; empty `M` | one point: `M →ᵇ ℝ ≅ ℝ`, `m = id` invariant; null: `m = ev_z`, `m(f(· + a)) = f(z) = m(f)`; empty: `1 = 0`, so `m(1) = 0 ≠ 1`, excluded by nonemptiness | true |
| §9.7, Lean signature against README | elaborated type; probes `Iff.rfl` and `rfl` | binders `AddCommSemigroup`, `Nonempty`, `TopologicalSpace`, `DiscreteTopology`; `0 ≤ f ↔ ∀ x, 0 ≤ f x`; `(1 : M →ᵇ ℝ) x = 1`; translate `= f (x + a)`, all by definition | agrees with README |
| §9.7, one-tactic probe | `simp` on the statement | "simp made no progress" | not padding |
| §9.7, Check 1 (ℕ) | `δ_k`, `a = k + 1`; `ev_0`, `a = 1` | `δ_k(x + k + 1) = 0` for all `x`; Lean: `ev_0` has `m 1 = 1` and is positive, and invariance at `δ_0` gives `0 = 1` (proved) | true; negative control holds in Lean |
| §9.7, Check 2 (empty) | `M = ∅` | `M →ᵇ ℝ = {0}`, `m(1) = m(0) = 0` | true |
| §9.7, Check 3 (`x + y = y`) | `{u, w}` | `(x+y)+z = z = x+(y+z)`; `u + w = w ≠ u = w + u`; `f(· + a) ≡ f(a)`; `1_{u}`: `f(u) = 1 ≠ 0 = f(w)` | true |
| §9.7 route, commutation | `τ_a τ_b` against `τ_b τ_a`; right-zero `{u, w}` | `f((x+a)+b)` against `f((x+b)+a)`, equal by commutativity; right-zero case: `≡ f(b)` against `≡ f(a)`, not equal | the route uses commutativity exactly here |
| §9.7 route, compactness | `−‖f‖·1 ≤ f ≤ ‖f‖·1`; WeakDual instances | `|m f| ≤ ‖f‖`; `IsTopologicalAddGroup`, `ContinuousSMul ℝ`, `T2Space` on `WeakDual ℝ (M →ᵇ ℝ)` and `ProperSpace ℝ` found by `inferInstance` | §9.2's hypotheses hold |
| §9.7, comparison with §§2.1, 6.3 | commutative group `G` | `f(g⁻¹x) = f(xg⁻¹) = τ_(g⁻¹) f`; Tau Ceti `amenable_iff_exists_boundedContinuousFunction_mean` uses `compContinuous (mulLeft g⁻¹)` | discrete case of §6.3, as said |
| Consumer 1.4(c) from §9.7 | `M` with `⊥` topology; left inverse of the coercion `(M →ᵇ ℝ) → (M → ℝ)` | `E = m ∘ g`, `E 1 = 1`, `E(f(· + a)) = E f` for bounded `f`: elaborates with no `sorry` beyond §9.7 | interface fits |
| Description, supplier addition | diff against `2d69cd0` | 1 heading and 1 declaration added, 0 removed, 0 changed; no other file of the folder | true but unnamed (C02) |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 9.7 | AmenableGroups §9.2 (this roadmap) | yes | yes: commuting continuous affine self-maps of a nonempty compact convex set in a Hausdorff real TVS, index type arbitrary | no other roadmap is cited by §9.7 |

- Downstream use: PressureLawsAndTaggedPacketsPartII 1.4(b),(c) first route, 5 clauses: nonempty commutative semigroup → §9.7 hypotheses; discrete topology → installed as `⊥`, Lean binder `DiscreteTopology`; normalized positive functional on bounded functions → §9.7; invariance `f(· + a)` → §9.7 (`compContinuous`, definitional); extension to all functions → Mathlib `LinearMap.exists_extend` (`LinearMap.exists_leftInverse_of_injective` in the probe).
- Seeded sample: none of the fifteen sampled targets falls in a changed or affected passage. Source locators checked against a text: 0, because §9.7 cites no source and Day 1957 is not open.
- Library declarations opened at the pin: `BoundedContinuousFunction.compContinuous` (Mathlib/Topology/ContinuousMap/Bounded/Basic.lean); `WeakDual.isCompact_closedBall` (Mathlib/Analysis/Normed/Module/WeakDual.lean, `[ProperSpace 𝕜]`); `LinearMap.exists_extend` (Mathlib/LinearAlgebra/Basis/VectorSpace.lean); the pointwise order `BoundedContinuousFunction.instPartialOrder`; Tau Ceti `amenable_iff_exists_boundedContinuousFunction_mean` and `Amenable.of_commGroup`.
- Cross-roadmap citations resolved: 6. These are PressureLawsAndTaggedPacketsPartII's citations of AmenableGroups §§6.3, 9.2 and 9.7 (README lines 188, 191, 327, 648 and 716–720), and ArithmeticTensorProductFormulaPartIII §11.1's citation of §9.2, which this change leaves alone.
- Duplication: no invariant mean on a semigroup in Mathlib or Tau Ceti at the pins (search for semigroup means, Banach limits and Markov–Kakutani). The roadmaps state none except the consumer's extension, which cites §9.7.
- Elaboration of `Suggested.lean`: ten `sorry` warnings and nothing else. The elaborated type of each of the ten declarations was compared with its README statement, and none has lost a binder.
- Dependency check: `depcheck: 103 roadmaps, 448 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 2d69cd00049e (CYCLE, UNRESOLVED and HELD block)`. The supplier-gap check reported no gap. No fingerprint of the folder changes.
- Record: against `2d69cd0` the head removes no heading, layer, item or declaration and retitles no layer. `metadata.toml` keeps `topic = "math.GR"` and `core = true`.
- Filed text: none found.

Overlap check: read KestenAmenabilityAndSpectralRadius, AlmostPeriodicityAndBohrSets and AmenableTracesOnCStarAlgebras on main, and GardenOfEdenTheorem, LocallyCompactGroupsAndGleasonYamabe, ClassicalErgodicTheory and LocallyCompactAbelianGroups open. None of them shares §9.7's object. AlmostPeriodicityAndBohrSets §10.2 owns the mean on weakly almost periodic functions of a group, and ClassicalErgodicTheory §2.5a owns Følner densities in left-cancellative semigroups. PressureLawsAndTaggedPacketsPartII §1.4(c) states the extension to all real functions and cites §9.7, so §9.7's owner is AmenableGroups.

Step 0 for the addition:
- Field: group and semigroup theory with functional analysis.
- Publication: the statement is Day's theorem that commutative semigroups are amenable (Illinois J. Math. 1, no. 4, 1957), a corollary of §9.2.
- Personal mathematics: §9.7 cites no manuscript or repository, so no author matches `CBirkbeck`.
- Fit: it belongs to the theory of amenable semigroups, and its lowest rung is Mathlib's `WeakDual` and `BoundedContinuousFunction` with Tau Ceti's discrete means.

Source independence: changed passages only. Six passages were compared: the §9.7 statement, its route, its three Checks and the new docstring. None cites a source, and Day 1957 could not be read, so they were set beside the nearest readable texts, §9.6's route in this README and PressureLawsAndTaggedPacketsPartII §1.4. They share no sentence beyond forced formulas. No layer was added, removed or reordered, so the arrangement was not compared.

Research link: §9.7 is the amenability of commutative semigroups (Day 1957), the classical application of the Markov–Kakutani theorem of §9.2 (Markov 1936; Kakutani 1938) on which amenable semigroup theory starts. PressureLawsAndTaggedPacketsPartII §1.4 uses it. This rests on README §§9.2 and 9.7, that roadmap's text and the publisher's record of Day 1957, not its text.

Scope: mainstream mathematics — the added §9.7, that every nonempty commutative semigroup has a translation-invariant mean, is Day's theorem (Illinois J. Math. 1, no. 4, 1957) and the classical corollary of the Markov–Kakutani theorem (Kakutani, Proc. Imp. Acad. 14, no. 7, 1938); venues from the publisher's DOI pages, texts not open.

## Filed text

Filed text: none found.

## Not verifiable

- Day, "Amenable semigroups", Illinois J. Math. 1 (1957): that it states the commutative case, and where. The DOI landing page at Project Euclid has no open PDF.
- Kakutani 1938 and Day 1961: the same, at their Project Euclid landing pages. Markov 1936 was not tried again; earlier reviews found no open copy.

Automatic checks set aside as false positives: in my own run of the full gate, the check of changes outside the roadmap folder flagged the three files of PressureLawsAndTaggedPacketsPartII. That folder is the new roadmap this pull request adds, not a change to another roadmap.

## Source issues

- none

## For the human reviewers

- Licence: PressureLawsAndTaggedPacketsPartII §1.4 locates the commutative-monoid case in the openai/math collection (`Mean.lean`, `invariant`). That repository was not opened, so the new `exists_add_invariant_mean_of_addCommSemigroup`, which differs from it in name and is stated on Mathlib's `BoundedContinuousFunction`, was not compared with it.
- Not tested: §9.7 cites no source, and the refereed text that states it (Day 1957) could not be read. Its scope rests on the publisher's record and on its derivation from §9.2.
