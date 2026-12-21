# FIX-PKG-RankGapsOnThickCrosses~4

Repair of the review REV-PKG-RankGapsOnThickCrosses~3 (one finding, two small corrections).
Files changed: `packages/RankGapsOnThickCrosses/additions/finite-locally-free-direct-images.md`,
`packages/RankGapsOnThickCrosses/additions.json` (the title of that unit) and
`packages/RankGapsOnThickCrosses/README.md`. `Suggested.lean`, `metadata.toml`, `sources.toml`,
`design/plan.json` and the other units are unchanged.

## F01 (P2) — applied

Verified. The filed §2 *Needs* asks, as an addition to SchemeAndStackFoundations §0.4, for
`f_*(M ⊗ f^*N) ≅ f_*M ⊗ N` with `f` affine, `M` quasi-coherent on `X` and **every** quasi-coherent
`N` on `Y`. The §0.32 unit only cited Tau Ceti's
`AlgebraicGeometry.Scheme.Hom.pushforwardTensorPullbackIso`, whose coefficient is
`E : FiniteLocallyFreeSheaf Y` (`TauCeti/AlgebraicGeometry/VectorBundle/ProjectionFormula.lean`,
line 187 at the pin). The reviewer's instance holds: for `ℤ → ℤ[t]`, `M = O`, `N = ℤ/2`, both
sides are `𝔽₂[t]`, and `ℤ/2` is not finite locally free.

No other owner states the general formula. The pinned Tau Ceti has the canonical projection
morphism `AlgebraicGeometry.Scheme.Hom.tensorPushforwardHom` (`Modules/Pullback/Basic.lean`, line
793). It proves that morphism invertible only for finite locally free `E`
(`AlgebraicGeometry.Scheme.Hom.isIso_tensorPushforwardHom`, `VectorBundle/ProjectionFormula.lean`,
line 137). SchemeAndStackFoundations on main (§§0.1–0.4) and at the heads #2450, #4629 and #5447
state no projection formula for quasi-coherent modules. QuasicoherentSheavesOnPrestacks §4.2 (#2450)
and PrismaticCohomologyPartII §4.0 state derived formulas on prestacks, which is a different
statement. AlgebraicModularFormsAndSerreWeights only applies the formula. No board package states it.

Old → new (SSF §0.32 unit): new target *affineProjectionFormula*: for `f` affine, `M`, `G`
quasi-coherent, `tensorPushforwardHom G M : G ⊗ f_*M → f_*(f^*G ⊗ M)` is an isomorphism. No flatness
or finiteness is asked of `G`. The new text also has a route (sections over affine opens of `Y`),
four Tau Ceti and one Mathlib name on *Needs*, two Checks (`ℤ/2`; `𝔸² ∖ {0}`, where the formula
fails), and a title that names the formula.

The finite locally free case stays cited: the unit says that for finite locally free `G` the
morphism is invertible for every `f`, and that it is the forward map of the cited isomorphism. Tau
Ceti's `pushforwardTensorLeftIso_hom_app` (line 119) confirms this.

Pattern search: every other use of the projection formula in the README (§§2.5, 3.2, 3.3, 6.2(iii),
7.2(v)) and in the units (AMAG 1.8 push rule, AMAG 1.10(c), HRPO 2.30) has a vector-bundle or
line-bundle coefficient, which both forms cover. The only text that described §0.32 as giving the
finite locally free form alone was the README's supplier-contract line for §0.32. It now lists the
affine formula for every quasi-coherent coefficient (*affineProjectionFormula*). The title-based
citations ("its section on direct images along finite locally free morphisms", README §6.2 and
units 1.10 and 2.30) still identify the unit, whose title keeps those words.

## Small corrections and notes

- C02 applied. README §6.2 Check: "on `Spec k ⊔ Spec k` every vector bundle with split evaluation
  is evaluation-complete" → `M = O_X` on two projective lines meeting in one rational point
  (`xy = 0` in `ℙ²_k`). There `H⁰(O_X) = {(a, a)} ≅ k`, evaluation is the identity, and
  `Hom(O_X, N) → Hom_k(k, H⁰(N))` is the identity of `H⁰(N)`. The bullet ends with one clause
  saying that on two points a bundle `(V, W)` with split evaluation is zero (the kernels are `W`
  and `V`).
- C01 is right and needs no edit here. The unit ids SSF §§0.32–0.34 are the next free ones on main
  (`c1c913c`: Layer 0 still ends at §0.31), and the worker's check accepts no other id. #4629 adds
  its own §§0.32–0.34, so the second to merge renumbers its additions and their citations.

## Checks run

- `lake env lean packages/RankGapsOnThickCrosses/Suggested.lean` (from the pinned content
  checkout): exit 0, no output. `Suggested.lean` is unchanged and declares nothing. Its docstring
  names the headlines that are not statable at the pins, so the `#check @name` comparison has no
  declaration to compare. The AMAG addition `.lean` is unchanged and was not re-elaborated. The new
  target is prose in an SSF unit: SSF's acceptance test does not state such API lemmas, and an
  `IsIso` instance statement would be padding.
- Dependency check: `depcheck: 66 roadmaps, 235 edges, 0 problem(s)`. No UPWARD or CYCLE line.
- Section check: `sections: 0 finding(s) against c1c913c51960 (CYCLE, UNRESOLVED and HELD, NO-NEEDS
  and UNSECTIONED (a roadmap new to main) block)`.
- `roadmaps resolve` on the README: five leads, namely SSF §§2.26–2.29 and HRPO §2.30. These are
  this package's own additions. No Lean name was found nowhere.
- The Tau Ceti names newly cited in the unit were opened at the pin:
  - `AlgebraicGeometry.Scheme.Hom.tensorPushforwardHom` (`Modules/Pullback/Basic.lean:793`);
  - `AlgebraicGeometry.Scheme.Hom.isIso_tensorPushforwardHom` (`VectorBundle/ProjectionFormula.lean:137`);
  - `AlgebraicGeometry.Scheme.Modules.isQuasicoherent_pullback` (`Modules/Pullback/Basic.lean:1167`);
  - `AlgebraicGeometry.Scheme.Modules.bijective_μ_sectionsFunctor` (`Modules/Tensor/AffineSections.lean:131`, quasi-coherent factors, affine open);
  - `AlgebraicGeometry.Scheme.Hom.isBaseChange_pullbackTildeSections` (`Modules/Tilde/PullbackSections.lean:102`, `f : X ⟶ Spec R`, affine open of `X`).

  Mathlib `AlgebraicGeometry.IsAffineHom` is at `Mathlib/AlgebraicGeometry/Morphisms/Affine.lean:46`.

Supplier citations of the changed unit (its roadmap citations are unchanged):

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| SSF addition 0.32 | SchemeAndStackFoundations §0.2 | main | yes | `relativeSpec_modulesEquiv`, for *finiteFlatDualizing* |
| SSF addition 0.32 | SchemeAndStackFoundations §0.4 | main | yes | qcqs direct images are quasi-coherent, used in the new route |

## Adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| *affineProjectionFormula* | `Spec ℤ[t] → Spec ℤ`, `M = O`, `G = ℤ/2` | `ℤ/2 ⊗ ℤ[t] = 𝔽₂[t]`; `(ℤ[t] ⊗ ℤ/2) ⊗_{ℤ[t]} ℤ[t] = 𝔽₂[t]`; `1 ⊗ t^i ↦ (1⊗1) ⊗ t^i` | iso, `G` torsion | Check |
| same, non-affine | `j : 𝔸² ∖ {0} → 𝔸²`, `M = O_U`, `G = O/(x)` | source `k[x,y] ⊗ k[x,y]/(x) = k[y]`; target `Γ({x=0, y≠0}, O) = k[y, y⁻¹]`; map is the inclusion, `y⁻¹` missed | fails, so affineness is needed | Check |
| same, both factors non-flat | `Spec k → Spec k[x]` (`x ↦ 0`), `M = k`, `G = k[x]/(x)` | `k[x]/(x) ⊗_{k[x]} k = k`; `(k ⊗_{k[x]} k[x]/(x)) ⊗_k k = k` | iso (underived, no Tor) | none |
| same, degenerate | `X = ∅`; `G = 0`; `f = id` | `f_*M = 0`, both sides 0; both sides 0; unit of `id` is the identity, so the map is `id_{G⊗M}` | iso | none |
| same vs Tau Ceti | `G` finite locally free, `f` arbitrary | forward map of `pushforwardTensorLeftIso` is `tensorPushforwardHom` (`pushforwardTensorLeftIso_hom_app`) | the two isomorphisms agree | stated |
| §6.2(ii) Check | `X = V(xy) ⊂ ℙ²_k`, `M = O_X` | `0 → O_X → O_{L₁} ⊕ O_{L₂} → O_{pt} → 0` (`(x) ∩ (y) = (xy)`); `h⁰ = 2 − 1 = 1`; evaluation `O → O` identity; `Hom(O_X, N) = H⁰(N) = Hom_k(k, H⁰(N))` | holds with no integrality, nonzero bundle | Check replaced |
| §6.2(ii), two points | `(V, W)`, `H⁰ = V ⊕ W` | kernel at point 1 is `W`, at point 2 is `V`; split forces `V = W = 0` | old Check vacuous | clause added |
| §6.1 Check consistency | `O_X` on two points, `H⁰ = k²` | rank 1 < 2, so not split; §6.1 asks for `H⁰(O_X) = k` | consistent | none |

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| §2 *Needs*, SSF §0.4 addition: `f_*(M ⊗ f^*N) ≅ f_*M ⊗ N` for `f` affine, `M` quasi-coherent, every quasi-coherent `N` | SSF addition §0.32, *affineProjectionFormula* (a new unit at the end of SSF Layer 0, as the other §0.4 items of that addition) | moved and reworded: `N` is called `G`, and the statement is invertibility of Tau Ceti's canonical projection morphism. It was earlier listed NOT CARRIED and is now carried. |
| §6 (b)(ii) (evaluation-completeness from split evaluation) | §6.2(ii) | same; only its Check changed |

## Beyond the filed text

- The route of *affineProjectionFormula* and its two Checks (torsion coefficient; failure for
  `𝔸² ∖ {0} → 𝔸²`).
- The words "the projection formula" and "affine" in the title of SSF addition §0.32.

## Doubts about the filed text

None.

## For the maintainer

- The title of the SSF addition §0.32 changed (in the unit and in `additions.json`). Its id is
  unchanged, and no other roadmap cites it.
- C01: #4629 adds its own SSF §§0.32–0.34. The second to merge renumbers its additions and their
  citations.
- No untrusted text asked for any action.
