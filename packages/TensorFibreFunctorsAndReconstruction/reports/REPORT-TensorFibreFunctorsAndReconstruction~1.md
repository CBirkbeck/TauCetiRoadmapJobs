Triage (claude) of REPORT-TensorFibreFunctorsAndReconstruction~1 at a1887f0
Verdict: confirmed

## Evidence

**What the roadmap asserts.** `TauCetiRoadmap/TensorFibreFunctorsAndReconstruction/README.md` §1.1 (unchanged between `41ded93` and `a1887f0`) reads: "Define quasi-tensor comparisons and their morphisms with explicit unit identifications, naturality and invertibility; ... Normalize the unit comparisons by natural isomorphism and prove composition, change of comparisons, and equivalence transport." The Conventions give a quasi-fibre functor "a unit identification and natural invertible tensor comparisons" with no unit triangle imposed, and §2.1 starts from "a normalized quasi-fibre functor". So §1.1 must supply: every choice of comparisons can be replaced by one satisfying the two unit triangles. The sentence does not say which natural isomorphism does the normalizing. Its nearest reading, a natural isomorphism of the underlying functors (the "morphisms" the same sentence defines, or the "equivalence transport" it lists), is false; the reading under which it is true (a natural automorphism applied to the tensor comparison, the functor fixed) is §1.1's separate item "change of comparisons", which the sentence does not connect to normalization. `Suggested.lean` pins nothing for this item.

**Checked by hand: an isomorphism of functors cannot normalize.** Let `(F, ε, J)` have unit identification `ε : 1 → F(1)` and comparisons `J_{X,Y} : F X ⊗ F Y → F(X ⊗ Y)`, and let `τ : F ≅ G` be a natural isomorphism.

- If `τ` is required to respect the comparisons of `(G, ε', J')`, then `ε' = τ_1 ∘ ε` and `J'_{X,Y} = τ_{X⊗Y} ∘ J_{X,Y} ∘ (τ_X⁻¹ ⊗ τ_Y⁻¹)`. The left triangle composite of `G` at `X` is then
  `G(λ_X) ∘ J'_{1,X} ∘ (ε' ⊗ id) = τ_X ∘ [F(λ_X) ∘ J_{1,X} ∘ (ε ⊗ id)] ∘ (id ⊗ τ_X⁻¹)`,
  using naturality of `τ` at `λ_X`; by naturality of the unitor of the target this equals `λ_{G X}` if and only if the bracket equals `λ_{F X}`. The right triangle is the same. Hence `G` is normalized exactly when `F` is.
- If `τ` is not required to respect comparisons, then the comparisons on `G` are an independent choice and `τ` does no work: by the previous point, a normalized choice on `G` pulls back along `τ` to a normalized choice on `F` itself.

Either way the normalization is a change of `J` at fixed `F`, never an isomorphism of functors.

**Checked by hand: the counterexample.** On finite-dimensional vector spaces over a field of characteristic not 2, take `F = Id`, `ε = id`, `J_{X,Y} = 2·id`. `J` is natural and invertible; the left triangle composite is `2·λ_X ≠ λ_X`. By the first point above no quasi-tensor functor isomorphic to it, compatibly with comparisons, is normalized.

**Checked by hand: the true statement.** Put `u_X = F(λ_X) ∘ J_{1,X} ∘ (ε ⊗ id) ∘ λ_{F X}⁻¹` and `v_X = F(ρ_X) ∘ J_{X,1} ∘ (id ⊗ ε) ∘ ρ_{F X}⁻¹`, natural automorphisms of `F`. Replacing `J_{X,Y}` by `J_{X,Y} ∘ (id ⊗ u_Y⁻¹)` makes the new left defect the identity (the factor `u_X⁻¹` slides through `ε ⊗ id` and `λ⁻¹` by naturality of the unitor). The new right defect `v'` satisfies `v'_1 = u'_1 = id` because `λ_1 = ρ_1`; replacing the comparison again by `J'_{X,Y} ∘ (v'_X⁻¹ ⊗ id)` kills the right defect and leaves `J'_{1,Y}` unchanged, so the left triangle survives. Both steps precompose `J` with a natural automorphism of the bifunctor `F(-) ⊗ F(-)`; `F` and `ε` are untouched, and no associativity constraint is used. This holds for any functor between monoidal categories carrying such data.

**Taken from the reporter, read as data.** In the diff of TauCeti pull request 70728 (one new file, `TauCeti/CategoryTheory/Monoidal/Functor/QuasiTensor.lean`, no `sorry`; the declarations are newer than the pin), I read the statements of `QuasiTensor` (unit iso, tensor isos, naturality only), `IsNormalized` (the two unit triangles), `IsHom`, `transport`, `transport_eq_iff` (transport is the unique structure making the isomorphism a morphism), `isNormalized_transport_iff` (transport preserves and reflects normalization), `normalize_εIso` and `isNormalized_normalize`. They state what the hand computations above give; I did not elaborate the file. The pull request was open when read, although the job's issue calls it merged. The source ([EGNO] Definitions 5.1.1, 5.12.1–2) was not consulted; the verdict does not depend on it.

**Scope.** The defect is one of wording: the construction §1.1 needs exists and nothing downstream is false. §1.2 ("construct the tensor comparison and normalize it", "freedom to change quasi-tensor comparisons") and §2.1 are consistent with the corrected statement.

## Correction

`TauCetiRoadmap/TensorFibreFunctorsAndReconstruction/README.md`, Layer 1, §1.1: restate the sentence "Normalize the unit comparisons by natural isomorphism" so that it says what is changed and what is kept, for instance:

> Prove that every quasi-tensor structure can be normalized without changing the functor or the unit identification: precomposing the tensor comparison with a suitable natural automorphism of `F(-) ⊗ F(-)` (built from the two unit defects, which agree at the unit object) makes both unit triangles commute. Prove also that an isomorphism of functors compatible with the comparisons preserves and reflects the unit triangles, so normalization is a change of comparisons and cannot be achieved by an isomorphism of quasi-tensor functors.

The rest of §1.1 (composition, change of comparisons, equivalence transport, the `Hom(P,-)` identification) stands. One consequence worth a clause in §2.2, same file: the change of comparisons that normalizes an unnormalized structure is not a normalized twist; the identification of changes of comparisons with normalized twists there is for changes between normalized structures (those whose automorphism is trivial on pairs with a unit input), which is the case §2.1 already assumes.
