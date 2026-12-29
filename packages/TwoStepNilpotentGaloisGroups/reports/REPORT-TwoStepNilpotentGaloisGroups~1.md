Triage (claude) of REPORT-TwoStepNilpotentGaloisGroups~1 at 4187a28
Verdict: confirmed

## Evidence

**What the roadmap asserts.** `TauCetiRoadmap/TwoStepNilpotentGaloisGroups/README.md`, Layer 0,
§0.1 (last sentence of the first paragraph, unchanged between `c6225219a4ac` and `4187a28`):
"For a field `K`, the fixed field `K^2` of `λ_2(G_K)` is the compositum of the finite Galois
extensions of `K` with Galois group of class at most `2`, and `Gal(K^2/K) ≅ G_K^2` (Mathlib's
`InfiniteGalois` correspondence)." The Conventions bullet "Class-two quotients" fixes
`G_K = Field.absoluteGaloisGroup K`. The statement is made for every field, with no hypothesis of
perfectness or characteristic, and nothing earlier in the layer restricts `K`.

**The pinned definition (checked by me).** In the pinned Mathlib,
`Mathlib/FieldTheory/AbsoluteGaloisGroup.lean` defines
`Field.absoluteGaloisGroup K := AlgebraicClosure K ≃ₐ[K] AlgebraicClosure K`. So the fixed field of
`λ_2(G_K)` is an intermediate field of the algebraic closure, not of a separable closure.
`TauCetiRoadmap/TwoStepNilpotentGaloisGroups/Suggested.lean` uses the same group
(`galAct σ : AlgebraicClosure K ≃ₐ[K] AlgebraicClosure K`).

**Counterexample (worked by me).** Let `K = 𝔽_p(t)` and `x = t^{1/p}` in `AlgebraicClosure K`.
Every `K`-automorphism `σ` satisfies `σ(x)^p = t`, and `X^p − t = (X − x)^p` has the single root
`x`, so `σ(x) = x`. Hence `x` lies in the fixed field of every subgroup of `G_K`, in particular of
`λ_2(G_K)`. But `x ∉ K` is purely inseparable over `K`, so it lies in no Galois extension of `K`,
hence not in the compositum of the finite Galois extensions of class at most `2` (a compositum of
separable extensions is separable). The two fields named in the anchor differ for every imperfect
`K`: the fixed field contains the perfect closure of `K`, the compositum is separable over `K`.

**What is true (proved by me).** Write `Ω = AlgebraicClosure K`, `K^s` for the separable closure
of `K` in `Ω`, `F` for the fixed field of `λ_2(G_K)` in `Ω`, and `M` for the compositum.
- `M ≤ F ∩ K^s`: `M/K` is Galois with group of class at most `2` (it embeds in the product of the
  groups of its finite members), restriction `G_K → Gal(M/K)` is a continuous homomorphism to a
  Hausdorff group of class at most `2`, so it kills `λ_2`.
- `F ∩ K^s ≤ M`: `F ∩ K^s` is normal (both factors are stable under `G_K`, and `Ω/K` is normal)
  and separable, hence Galois; restriction `G_K → Gal(F ∩ K^s/K)` is surjective and trivial on
  `λ_2`, so the group has class at most `2`, and so does that of every finite Galois subextension,
  which therefore lies in `M`.
- So `M = F ∩ K^s`, and `M = F` when `K` is perfect (then `K^s = Ω`), or when the fixed field is
  taken inside a separable closure.
- The second half of the anchor is true only when `K^2` means `M`: restriction
  `G_K → Gal(K^s/K)` is an isomorphism of topological groups (bijective because `Ω/K^s` is purely
  inseparable, continuous between compact Hausdorff groups), and the Galois correspondence for the
  Galois extension `K^s/K` gives `Gal(M/K) ≅ G_K/λ_2(G_K)`. For imperfect `K` the cited Mathlib
  `InfiniteGalois` correspondence does not apply to `Ω/K` itself, since it needs `IsGalois K Ω`.
- Number fields are perfect, so every later use in the roadmap (Layers 1–3 and the Summary, all for
  number fields) is unaffected; `Suggested.lean` contains no statement about `K^2` as a field and
  needs no change.

**From the reporter (read as data).** The two named declarations are not in the pinned Tau Ceti. I
read them in the patch of the merge commit `4376ef2` linked in the issue:
`maximalNilpotentExtension n K Ω` is the supremum of the finite Galois intermediate fields whose
group has trivial `n`-th lower central series term;
`maximalNilpotentExtension_eq_fixedField_inf_separableClosure` states, for `Ω/K` normal, that it
equals `fixedField (closedLowerCentralSeries Gal(Ω/K) n) ⊓ separableClosure K Ω`;
`maximalNilpotentExtension_eq_fixedField` drops the intersection under `[IsGalois K Ω]`; and
`maximalNilpotentQuotientEquivMaximalNilpotentExtension` gives
`maximalNilpotentQuotient n Gal(Ω/K) ≃ₜ* Gal(maximalNilpotentExtension n K Ω/K)` for `Ω/K` normal.
These statements agree with the mathematics above; I did not compile them. The verdict rests on the
counterexample and the proof above, not on these names.

## Correction

One item changes: `TauCetiRoadmap/TwoStepNilpotentGaloisGroups/README.md`, Layer 0, §0.1, the last
sentence of the first paragraph. Nothing is deleted; the sentence is restated as follows (in
substance).

For a field `K`, let `K^2` be the compositum, inside `AlgebraicClosure K`, of the finite Galois
extensions of `K` with Galois group of class at most `2`. Then `K^2/K` is Galois with group of
class at most `2`, `K^2` is the intersection of the fixed field of `λ_2(G_K)` with the separable
closure of `K`, and restriction induces an isomorphism of topological groups
`G_K^2 ≅ Gal(K^2/K)`. When `K` is perfect, in particular for a number field, `K^2` is the whole
fixed field of `λ_2(G_K)`. For imperfect `K` the fixed field is strictly larger (it contains the
perfect closure of `K`).

The parenthetical justification should also be adjusted: Mathlib's `InfiniteGalois` correspondence
applies to a Galois extension, so it is used for the separable closure over `K` (or for
`AlgebraicClosure K` over `K` when `K` is perfect), together with the identification of `G_K` with
the Galois group of the separable closure by restriction. The Summary's description of `G_K^2` for
a number field as the Galois group of the compositum, the Conventions, Layers 1–3 and
`TauCetiRoadmap/TwoStepNilpotentGaloisGroups/Suggested.lean` stay as they are.
