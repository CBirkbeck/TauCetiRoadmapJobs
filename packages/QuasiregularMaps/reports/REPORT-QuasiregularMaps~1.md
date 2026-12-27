Triage (claude) of REPORT-QuasiregularMaps~1 at dce219a
Verdict: confirmed

## Evidence

**What the roadmap asserts.** `TauCetiRoadmap/QuasiregularMaps/README.md` §2.5 (Layer 2) says: "A
continuous `f` is `K`-quasiregular iff every point has an open neighbourhood `U` with `f|_U`
`K`-quasiregular." The sentence is the same on main as at the commit the reporter read. Its terms
are fixed by §2.1 of the same file:

- `K` is any real number ("For a real `K`, call `f : M → N` `K`-quasiregular when `1 ≤ K`, `f` is
  continuous, `f ∈ W^{1,n}_loc(M, N)`, and …"), so `1 ≤ K` is a clause of the definition, not a
  standing convention on `K`. The sentence of §2.5 puts no condition on `K`.
- The empty manifold is in scope: §2.1 states "every map out of an empty manifold is
  `1`-quasiregular", and §2.5 itself treats `M = ∅` in the next sentence (the `max(1, ·)` of the
  cover formula) and in its third check.

So the sentence asserts the equivalence for every real `K` and every `M`, including `M = ∅`.

**Counterexample, checked by hand.** Take `M = ∅`, any `N`, `f` the empty map (continuous) and
`K = 0` (any `K < 1` works). The right-hand side quantifies over the points of `M` and holds
vacuously. The left-hand side is false, because §2.1 requires `1 ≤ K`. The equivalence fails;
only the direction "locally `K`-quasiregular implies `K`-quasiregular" is affected.

**It is the only failure.** If `M` is non-empty, some point has a neighbourhood `U` with `f|_U`
`K`-quasiregular, which gives `1 ≤ K` by §2.1, and the remaining clauses (continuity, the class
`W^{1,n}_loc`, the almost-everywhere inequality) are local, by the route §2.5 gives. If `1 ≤ K`
and `M = ∅`, both sides hold (§2.1). So the statement is right in substance and wrong exactly for
`M = ∅`, `K < 1`.

**Consistency with the rest of §2.5.** The cover formula `K_O(f) = max(1, sup_i K_O(f|_{U_i}))`
and the set identity of §2.3 (`f` is `K`-quasiregular iff `1 ≤ K` and `K_O(f) ≤ K`) give, for an
open cover, `f` `K`-quasiregular iff `1 ≤ K` and every `f|_{U_i}` is `K`-quasiregular. The
roadmap's own formulas therefore produce the corrected statement, with the `1 ≤ K` the anchor
drops. `Suggested.lean` does not pin this item, so no pinned statement changes.

**From the reporter (read as data).** The pinned Tau Ceti has no `IsKQuasiregularMap`; I read the
two named declarations in the merged commit `eeb26446` of `TauCetiProject/TauCeti`
(`TauCeti/Geometry/Manifold/Quasiregular/Opens.lean`). Their statements are as the report says:
`isKQuasiregularMap_iff_of_iSup_eq_top` has, for a family of opens with supremum `⊤`,
`IsKQuasiregularMap oM oN K f ↔ 1 ≤ K ∧ ∀ i, IsKQuasiregularMap (oM.restrict (U i)) oN K (f ∘ (↑))`,
and `isKQuasiregularMap_of_forall_exists_opens` assumes `1 ≤ K` and the pointwise neighbourhood
hypothesis. Neither assumes `f` continuous. The verdict rests on the counterexample above, not on
these names.

## Correction

One item changes: `TauCetiRoadmap/QuasiregularMaps/README.md`, Layer 2, §2.5, the locality
sentence. Nothing in `Suggested.lean` changes.

The sentence should state: for `K ≥ 1`, a continuous `f` is `K`-quasiregular iff every point of
`M` has an open neighbourhood `U` with `f|_U` `K`-quasiregular. Equivalently, for every real `K`,
`f` is `K`-quasiregular iff `1 ≤ K` and every point has such a neighbourhood; the hypothesis
`1 ≤ K` is automatic when `M` is non-empty. The cover form may be recorded beside it: for an open
cover `(U_i)` of `M`, `f` is `K`-quasiregular iff `1 ≤ K` and every `f|_{U_i}` is
`K`-quasiregular.

A check worth adding to §2.5, next to the existing one on the empty cover: for `M = ∅` and
`K = 0` the neighbourhood condition holds vacuously while no map is `0`-quasiregular, so `1 ≤ K`
cannot be dropped.
