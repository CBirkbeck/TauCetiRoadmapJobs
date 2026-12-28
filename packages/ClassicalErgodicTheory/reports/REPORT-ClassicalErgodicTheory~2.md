Triage (claude) of REPORT-ClassicalErgodicTheory~2 at 7614413
Verdict: confirmed

## Evidence

What the roadmap asserts. `TauCetiRoadmap/ClassicalErgodicTheory/README.md` §3.5 item 2 ("Point
realization", README lines 1330–1338; the roadmap folder differs between `9c0ef690386a` and
`7614413` only in `PROGRESS.md` and `STATUS.md`) takes a jointly measurable family `T : ℝ → X → X`
of measure-preserving maps of a standard Borel space with a σ-finite measure, with the group law
almost everywhere for each pair of times, and asks for a conull flow `Φ` (item 1: a measurable
conull set `X₀` carrying a measurable flow) with `Φ t = T t` almost everywhere for every `t`. The
anchor then says "Prove uniqueness of `Φ` up to null sets", with no statement of what is unique.
`TauCetiRoadmap/ClassicalErgodicTheory/Suggested.lean` pins only existence
(`exists_conullFlow_realization`, section `AEFlows`); it has no uniqueness statement, so the pin is
not affected.

The anchor has two readings, and neither is a correct obligation.

- Time by time: two realizations `Φ`, `Ψ` satisfy `Φ t = Ψ t` almost everywhere for each `t`. This
  is immediate from `Φ t = T t = Ψ t` almost everywhere and is no theorem.
- As flows: two realizations agree, for all times at once, on a conull (invariant) set. This is the
  only reading with content, and the one "uniqueness of `Φ`" for a flow suggests. It is false.

Counterexample, worked by hand. On `ℝ` with Lebesgue measure let `σ` exchange `0` and `1` and fix
every other point, and put `Φ t x = σ (t + σ x)`. `σ` is a measurable involution equal to the
identity off two points, so `Φ` is a measurable flow on all of `ℝ` (the conjugate of translation by
`σ`) that preserves Lebesgue measure. For fixed `t`, `Φ t x = t + x` unless `x ∈ {0, 1, -t, 1 - t}`,
so `Φ t` is translation by `t` almost everywhere: `Φ` and the translation flow both realize
`T t x = x + t`. But they differ at some time at every point: for `x ∉ {0, 1}`,
`Φ (-x) x = σ 0 = 1 ≠ 0`; for `x = 0`, `Φ 2 0 = σ 3 = 3 ≠ 2`; for `x = 1`, `Φ 2 1 = σ 2 = 2 ≠ 3`.
So the set of points at which the two flows agree for all times is empty, not conull. The reason is
general: every orbit of translation meets the null set `{0, 1}`.

Declarations named by the report. They are newer than the pin (a grep of the pinned Tau Ceti finds
none of them), so I read them in the merged commit `468cf83` of `TauCetiProject/TauCeti`, as data:

- `TauCeti.exists_conullFlow_ae_eq_translation_forall_exists_ne`
  (`TauCeti/Examples/Dynamics/Ergodic/ConullFlow.lean`): there is `Φ : ConullFlow volume` on `ℝ`
  with carrier `univ`, `∀ t, Φ.timeMap t =ᵐ[volume] (t + ·)` and `∀ x, ∃ t, Φ.timeMap t x ≠ t + x`.
  Its proof is the swap of `0` and `1` above, with the same three cases. The statement is the
  refutation of the second reading.
- `TauCeti.ConullFlow.exists_measurableEquiv_of_forall_ae_eq`
  (`TauCeti/Dynamics/Ergodic/ConullFlow/Uniqueness.lean`): for `[MeasurableEq X] [SFinite μ]` and
  conull flows `Φ`, `Ψ` with `∀ t, Φ.timeMap t =ᵐ[μ] Ψ.timeMap t`, there are measurable conull sets
  `s ⊆ Φ.carrier`, `s' ⊆ Ψ.carrier`, invariant under `Φ` and `Ψ` respectively, and `θ : s ≃ᵐ s'`
  with `θ x = x` for almost every `x` and `θ (Φ t x) = Ψ t (θ x)` for all `t` and all `x ∈ s`.

I checked the mathematics of the second statement independently. By Fubini, for almost every `x`,
`Φ v x = Ψ v x` for almost every `v`. Call `x` matched to `y` if `Φ v x = Ψ v y` for almost every
`v`; then `y = Ψ (-v) (Φ v x)` for almost every `v`, so `y` is unique, and by translation
invariance of Lebesgue measure on `ℝ` the relation is carried to itself by `(Φ t, Ψ t)`. The
matched points form invariant conull sets, `θ` is the matching, and `θ x = x` wherever `x` is
matched to itself, which is almost everywhere. In the counterexample `θ = σ`. So the corrected
statement is true, it is the strongest form of "unique up to null sets" available, and it holds
under the roadmap's hypotheses (standard Borel, σ-finite).

Taken from the reporter and checked: the account's first point, about the "Route" sentence of the
same item. It is outside the anchor, but it is in the item the correction restates, so I checked it
by hand. On `X = ℝ \ {0}` let `T t x = x + t` for `t ≠ -x` and `T (-x) x = 1`. The family is
jointly measurable (it is changed on the closed set `t = -x`), each `T t` differs from translation
at one point, so it preserves Lebesgue measure and the group law holds almost everywhere for each
pair of times, and `T 0 = id`. For `u ≠ -x`, `T (t - u) (T u x) = T (t - u) (x + u)`, which is
`x + t` if `t ≠ -x` and `1` if `t = -x`; in both cases it is `T t x`. So the route's
almost-everywhere constant value is defined for every `t` and `x` and equals `T t x`: the route
changes nothing. But `T 1 (T (-x) x) = T 1 1 = 2` while `T (1 - x) x = 1`, so the group law fails
at every point, and no nonempty set of points carries the route's `Φ` as a flow. The theorem itself
stays true here (conjugate translation of `ℝ` by a measurable bijection `ℝ \ {0} → ℝ` moving only
the positive integers), and the merged `TauCeti.exists_conullFlow_realization`
(`TauCeti/Dynamics/Ergodic/ConullFlow/Realization.lean`, read in the same commit) proves it by
another route: encode `x` by the class of the curve `t ↦ T t x` in a standard Borel space with an
`ℝ`-action and transport that action back after a modification on a null set. So the route
sentence is wrong as a proof, while the pinned statement is right.

## Correction

`TauCetiRoadmap/ClassicalErgodicTheory/README.md`, Layer 3, §3.5 item 2 ("Point realization"). The
existence statement and its pin in `TauCetiRoadmap/ClassicalErgodicTheory/Suggested.lean` stand
unchanged. Two sentences of the item are restated.

1. Replace "Prove uniqueness of `Φ` up to null sets." by the precise statement: if two conull flows
   `Φ` and `Ψ` on `(X, μ)` have `Φ t = Ψ t` almost everywhere for every `t` (in particular if both
   realize the same `T`), then there are measurable conull sets `s ⊆ X₀(Φ)` and `s' ⊆ X₀(Ψ)`,
   invariant under `Φ` and `Ψ` respectively, and a measurable equivalence `θ : s ≃ s'` with
   `θ x = x` for almost every `x` and `θ (Φ t x) = Ψ t (θ x)` for all `t` and all `x ∈ s`
   (`ConullFlow.exists_measurableEquiv_of_forall_ae_eq`). Add that `θ` cannot in general be taken to
   be the identity: the two flows need not agree for all times on any conull set, as for translation
   of `ℝ` conjugated by the exchange of `0` and `1`
   (`exists_conullFlow_ae_eq_translation_forall_exists_ne`); this belongs in the item or in a check
   of §3.5.

2. Restate the "Route" sentence, which does not produce a flow (the family on `ℝ \ {0}` above is
   left unchanged by it and violates the group law at every point). A correct route: let `B` be the
   conull set of `x` with `T (-u) (T u x) = x` for almost every `u`; send `x` to the class, up to
   equality for almost every `t`, of the curve `t ↦ T t x`, a point of a standard Borel space `C` on
   which `ℝ` acts by translation of the parameter; this map is injective on `B`, intertwines `T t`
   with the action almost everywhere, and identifies `B` with a measurable conull subset of `C` for
   the image measure; that subset need not be invariant, so transport the action of `C` to a conull
   subset of `X` through a measurable equivalence that fixes almost every point (when the image is
   countable almost every point of `C` is fixed and the identity flow serves). A null set of `X` is
   used to make room for points that the orbits need and `X` lacks.

No other item of §3.5 changes: item 1's independence of ergodic invariants from null-set
modifications, and items 3–4, use only the time-by-time almost-everywhere agreement, which holds.
