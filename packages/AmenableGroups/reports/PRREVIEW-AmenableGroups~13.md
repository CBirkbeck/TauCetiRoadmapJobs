# Review of AmenableGroups (pull request #8410 at fa88cf9)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 46 changed lines since `2d69cd0`. The change is a supplier addition, §9.7 (invariant means on nonempty commutative semigroups) at the end of Layer 9 with its signature at the end of `Suggested.lean`, and it is accepted with no finding: the statement, its route through §9.2 and its three Checks were recomputed and are true, the Lean statement elaborates, says what the README says, and is not closed by one tactic. One small correction (three older passages that list Layer 9 stop at §9.6) and two format notes remain, none blocking; one licence question is left for the human reviewers.

## C01 — The three passages that list what Layer 9 contains stop at §9.6

A reader of the overview is not told that Layer 9 now also owns the invariant means of commutative semigroups, and the module docstring of `Suggested.lean` does not account for the file's last declaration. The passages are the Summary's guide to the layers ("Layer 9 the Markov–Kakutani theorem, its solvable form, Day's fixed point theorem and invariant measures on compact spaces", README lines 60–61), the ownership paragraph of Scope and ownership (lines 1521–1524, ending "(Layer 9)"), and the docstring's list after "The remaining headlines are stated below with `sorry`" (lines 30–39).

A supplier addition leaves old lines as they are, so this is for the next revision of AmenableGroups: add "and invariant means on commutative semigroups (§9.7)" to each of the three lists.

## N01 — The list of Downstream consumers could name PressureLawsAndTaggedPacketsPartII

That roadmap's §1.4 cites §§9.2 and 9.7, and nothing in AmenableGroups records that §9.7 has a consumer. The rules for a supplier addition allow a line under `## Downstream consumers`, for example "PressureLawsAndTaggedPacketsPartII: §§9.2 and 9.7, for invariant means on commutative semigroups (its §1.4)."

## N02 — Untouched text: README §7.6 and §4.3, two notes of earlier reviews still stand

In §7.6 (README line 1134) "once those instances exist" neither plans nor excludes the packaged `AddEquiv` and `OrderIso`; in §4.3 (line 646) "a section `s` of `φ`" is written for a `φ` that need not be surjective. The change affects neither passage; they are for a separate pull request.

## Previous findings

- The previous report had no finding.
- Its C01 (the three lists of Layer 9) is not repaired and cannot be by a supplier addition; carried as C01.
- Its C02 (the description named neither the section nor the declaration) is repaired: the description now reads "Supplier additions: `TauCetiRoadmap/AmenableGroups` (§9.7, a new section at the end of Layer 9, with its Lean statement, cited from this roadmap; nothing else in that folder changes)", which the head bears out (1 heading and 1 declaration added, 0 lines removed).
- Its N01 and N02 are not taken up; carried as N01 and N02.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| §9.7, README statement | one-point `M`; null semigroup `{0, z}` with `x + y = z`; `ℕ`; empty `M` | one point: `m = id` on `ℝ`; null: `m = ev_z`, `m(f(· + a)) = f(z) = m(f)`; empty: `1 = 0` so `m(1) = 0`, excluded by nonemptiness | true |
| §9.7, Lean signature against README | elaborated statement; `rfl` and `Iff.rfl` probes | `(1 : M →ᵇ ℝ) x = 1`; `0 ≤ f ↔ ∀ x, 0 ≤ f x`; translate at `x` is `f (x + a)`; all definitional; binders `AddCommSemigroup`, `Nonempty`, `DiscreteTopology` explicit | agrees |
| §9.7, one-tactic probe | `simp`; `exact?` | `simp` made no progress; `exact?` finds only the statement itself | not padding |
| §9.7, Check 1 (`ℕ`) | `δ_k`, `a = k + 1`; `ev_0`, `a = 1`, `f = δ_0` | `δ_k(x + k + 1) = 0` for all `x`, so `m(δ_k) = m(0) = 0`; `ev_0`: `δ_0(0 + 1) = 0 ≠ 1 = δ_0(0)` (proved in Lean) | true; excludes point evaluation |
| §9.7, Check 2 (empty) | `M = ∅` | `M →ᵇ ℝ = {0}`, `m(1) = m(0) = 0 ≠ 1` | true |
| §9.7, Check 3 (`x + y = y`) | `{u, w}` | `(x+y)+z = z = x+(y+z)`; `u + w = w`, `w + u = u`; `f(· + a) ≡ f(a)`, so `m(f) = f(u)` and `= f(w)`; indicator of `{u}`: `1 ≠ 0` | true |
| §9.7 route, commutation | `τ_a τ_b f` against `τ_b τ_a f` | `f((x + b) + a)` against `f((x + a) + b)`, equal by commutativity and associativity; in the right-zero semigroup `f(a)` against `f(b)` | commutativity used exactly here |
| §9.7 route, compactness and §9.2's hypotheses | `−‖f‖·1 ≤ f ≤ ‖f‖·1`; instances on `WeakDual ℝ (M →ᵇ ℝ)` | `|m f| ≤ ‖f‖`; `T2Space`, `IsTopologicalAddGroup`, `ContinuousSMul ℝ` found by `inferInstance`; `WeakDual.isCompact_closedBall` needs `[ProperSpace ℝ]` only | §9.2 applies |
| §9.7, comparison with §§2.1, 6.3 | commutative group, Convention 3 | `(L_g f)(x) = f(g⁻¹x) = f(x g⁻¹)`: translation by `g⁻¹`; §2.1's invariance is under `f ↦ f(g⁻¹ ·)` | the discrete case of §6.3, as said |
| §9.2 (cited by §9.7) | index type `M`, maps `T_a` | arbitrary index type, maps not invertible, Hausdorff real TVS, no local convexity | covers the use |
| Description, supplier-addition sentence | diff against `2d69cd0` | 1 heading, 1 declaration added; 0 lines removed or changed; no other file of the folder | true |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 9.7 | AmenableGroups §9.2 (this roadmap) | yes | yes: commuting continuous affine self-maps of a nonempty compact convex set of a Hausdorff real topological vector space, arbitrary index type | §9.7 cites no other roadmap |

- Downstream use: PressureLawsAndTaggedPacketsPartII §1.4(b),(c), first route, 5 clauses: nonempty commutative semigroup → §9.7's hypotheses; discrete topology → Lean binder `DiscreteTopology`; normalized positive functional on bounded functions → §9.7; invariance under `f(· + a)` → §9.7 (definitional through `compContinuous`); extension to all functions → Mathlib `LinearMap.exists_extend`, the consumer's own step.
- Supplier-addition rules: §9.7 stands after §9.6 and before `### Examples`, as a `###` heading like §9.6, with the next free id; it has a `*Needs:*` line, no record line and no source line, and its derivation from §9.2 is in its route; no list line and no contents line was added; the declaration is a whole theorem appended after the namespace's `end`, under its fully qualified name, with a docstring.
- Seeded sample: of the fifteen sampled targets only §9.7 lies in the change; it cites no source, so 0 source locators were checked against a text.
- Library declarations opened at the pin: `BoundedContinuousFunction.compContinuous` (Mathlib/Topology/ContinuousMap/Bounded/Basic.lean), `WeakDual.isCompact_closedBall` (Mathlib/Analysis/Normed/Module/WeakDual.lean).
- Duplication: no invariant mean on a semigroup, Banach limit or Markov–Kakutani theorem in Mathlib or Tau Ceti at the pins (search of both trees; Tau Ceti's amenability files have no semigroup statement). Among the roadmaps on main and the open heads, only this pull request's PressureLawsAndTaggedPacketsPartII states invariant means of commutative semigroups, and it cites §9.7.
- Cross-roadmap citations resolved: PressureLawsAndTaggedPacketsPartII's citations of AmenableGroups §§6.3, 9.2 and 9.7 (its §1.4, its Dependencies line, its scope section and its supplier contract), each read against this head: all state what §§6.3, 9.2 and 9.7 state.
- Elaboration of `Suggested.lean`: ten `sorry` warnings and nothing else. Dependency check: `depcheck: 118 roadmaps, 526 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 2d69cd00049e (CYCLE, UNRESOLVED and HELD block)`. No supplier gap; no fingerprint of the folder changes.
- Record: against `2d69cd0` the head removes no heading, layer, item or declaration; `metadata.toml` is unchanged (`topic = "math.GR"`, `core = true`).
- Filed text: none found.

Overlap check: read KestenAmenabilityAndSpectralRadius, AlmostPeriodicityAndBohrSets, ClassicalErgodicTheory, GardenOfEdenTheorem, LocallyCompactGroupsAndGleasonYamabe; nothing shared. The one other open pull request that changes this roadmap merges cleanly with this one and adds no §9.7. PressureLawsAndTaggedPacketsPartII §1.4(c) states the extension to all real functions and cites §9.7, whose owner is AmenableGroups.

Source independence: changed passages only; 6 passages compared (the §9.7 statement, its route, its three Checks, the new docstring) with 0 sources, since none cites a source and Day 1957 could not be read; set beside §9.2 and §9.6 of this README and PressureLawsAndTaggedPacketsPartII §1.4 they share no sentence beyond forced formulas; no layer added, removed or reordered, so contents not compared.

Research link: §9.7 is the amenability of commutative semigroups (Day 1957), the classical application of the Markov–Kakutani theorem of §9.2 (Markov 1936; Kakutani 1938); PressureLawsAndTaggedPacketsPartII §1.4 uses it. This rests on README §§9.2 and 9.7 and that roadmap's text; Day 1957 was not read.

Scope: mainstream mathematics — the added §9.7, that every nonempty commutative semigroup has a translation-invariant mean, is Day's theorem (Illinois J. Math. 1, no. 4, 1957) and the classical corollary of the Markov–Kakutani theorem (Kakutani, Proc. Imp. Acad. 14, no. 7, 1938); venues from the publisher's DOI pages, texts not open.

## Filed text

Filed text: none found.

## Not verifiable

- Day, "Amenable semigroups", Illinois J. Math. 1 (1957): that it states the commutative case, and where. Its Project Euclid page gives no open text; §9.7 cites no source and is derived from §9.2, so no statement depends on it.

## Source issues

- none

## For the human reviewers

- Licence: PressureLawsAndTaggedPacketsPartII §1.4 locates the commutative-monoid case in the openai/math collection. That repository was not opened, so `exists_add_invariant_mean_of_addCommSemigroup`, stated on Mathlib's `BoundedContinuousFunction`, was not compared with it.
- Not tested: §9.7 cites no source and Day 1957 could not be read; its place in the literature rests on the publisher's record and its derivation from §9.2.
