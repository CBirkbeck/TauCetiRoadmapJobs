Triage (claude) of REPORT-CyclotomicHeckeAlgebras~1 at 56b665d
Verdict: confirmed

## Evidence

**What the roadmap asserts.** `TauCetiRoadmap/CyclotomicHeckeAlgebras/README.md` §0.1, second "Build"
bullet (unchanged on main at `56b665d`): "the algebra map from Tau Ceti's
`TauCeti.TypeAHeckeAlgebra k v n` when `q = v²`, sending `T_i` to `v T_i`". The source of the map is
the type-A algebra and the target is `H_n(q)`, so the only reading is: the type-A generator goes to
`v` times the affine generator.

**The two normalizations, read in the pinned files.**

- Pinned Tau Ceti, `TauCeti/Algebra/TypeAHeckeAlgebra/Finite.lean`, `TauCeti.TypeAHeckeAlgebra.Rel.mul_self`:
  `T i * T i = (q - q⁻¹) • T i + 1`, i.e. with parameter `v`: `T² = (v − v⁻¹) T + 1`.
- `TauCetiRoadmap/CyclotomicHeckeAlgebras/Suggested.lean`, `AffineHeckeAlgebra.Rel.quadratic`:
  `T i * T i = (q − 1) T i + q`, as in the README Conventions (`(T_r − q)(T_r + 1) = 0`).

**Computation (mine).** Let `T` be an affine generator at `q = v²`, so `T² = (v² − 1) T + v²`, and
`S = c T` for a scalar unit `c`. Then `S² = c (v² − 1) S + c² v²`. The type-A relation
`S² = (v − v⁻¹) S + 1` requires `c (v² − 1) = v − v⁻¹` and `c² v² = 1`. `c = v⁻¹` satisfies both.
`c = v` gives `S² = v (v² − 1) S + v⁴`, so the type-A relation would force
`(v² − 1)² T + (v⁴ − 1) = 0` in `H_n(v²)`.

**Counterexample (mine).** `k = ℚ`, `n = 2`, `v = 2`, `q = 4`. The assignment `T ↦ 4`, `X₁ ↦ 1`,
`X₂ ↦ 4` satisfies every relation of `AffineHeckeAlgebra.Rel` (`16 = 3·4 + 4`; `T X₁ T = 16 = q X₂`;
the `X` commute and are units; no braid, distant or `T_X_distant` relation occurs for `n = 2`), so it is an algebra map
`H_2(4) → ℚ`. Under it `(v² − 1)² T + (v⁴ − 1) = 9 T + 15` goes to `51 ≠ 0`. Hence `2 T` does not
satisfy `S² = (3/2) S + 1` (indeed `(2T)² ↦ 64`, `(3/2)(2T) + 1 ↦ 13`), and there is no algebra map
`TypeAHeckeAlgebra ℚ 2 2 → H_2(4)` with `T ↦ v T`. The §0.1 statement is false as written.

**Consistency with the rest of the roadmap (checked).**

- Conventions, "Hecke algebras": "for `q = v²` the element `v T` of it [the type-A algebra] satisfies
  the quadratic relation here" is correct: `(vT)² = v²(v − v⁻¹)T + v² = (v² − 1)(vT) + v²`. This is the
  opposite direction (affine `T` corresponds to type-A `vT`), i.e. type-A `T` corresponds to affine `v⁻¹ T`.
  §0.1 contradicts its own Conventions.
- §0.3 "level one" (`T_r ↦ v T_r`, from the cyclotomic algebra *to* the type-A algebra) and
  `CyclotomicHeckeAlgebra.exists_algEquiv_typeAHeckeAlgebra` in `Suggested.lean`
  (`φ (T i) = q • TypeAHeckeAlgebra.T q i`) are in the correct direction and are not affected.
  `Suggested.lean` pins no statement of the §0.1 map, so no pin changes.

**From the reporter (read as data).** The merged Tau Ceti commit `a29f6016` adds
`TauCeti/Algebra/AffineHeckeAlgebra/Finite.lean` (newer than the pin), in which
`TauCeti.TypeAHeckeAlgebra.toAffineHeckeAlgebra : TypeAHeckeAlgebra k v n →ₐ[k] AffineHeckeAlgebra k (v ^ 2) n`
is defined by `lift (fun i ↦ (↑v⁻¹ : k) • AffineHeckeAlgebra.T i)`, with
`toAffineHeckeAlgebra_T : toAffineHeckeAlgebra v n (T v i) = (↑v⁻¹ : k) • AffineHeckeAlgebra.T i`
and `toAffineHeckeAlgebra_injective`. I read the statements there; they agree with the computation
above. The verdict rests on the computation and counterexample, not on that file.

## Correction

One item changes, in `TauCetiRoadmap/CyclotomicHeckeAlgebras/README.md`, Layer 0, §0.1, second
"Build" bullet. It should read, in substance:

- the algebra map from Tau Ceti's `TauCeti.TypeAHeckeAlgebra k v n` to `H_n(q)` when `q = v²`,
  sending `T_i` to `v⁻¹ T_i` (equivalently, the element `v T_i` of the type-A algebra goes to the
  affine `T_i`, as in Conventions); the rest of the bullet (the Bernstein relation) is unchanged.

Nothing else changes: Conventions, §0.3 (level one, where the map runs from the cyclotomic algebra to
the type-A algebra and `T_r ↦ v T_r` is right) and `Suggested.lean` stay as they are. If the
bullet is marked completed, it is restated, not removed; the realising declaration in Tau Ceti is
`TauCeti.TypeAHeckeAlgebra.toAffineHeckeAlgebra` (with `toAffineHeckeAlgebra_T`).
