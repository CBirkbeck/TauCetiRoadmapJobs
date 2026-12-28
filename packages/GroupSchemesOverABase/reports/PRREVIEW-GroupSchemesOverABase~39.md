# Review of GroupSchemesOverABase (pull request #9810 at 71c17c1)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 25 changed lines since `8c4420f`. The change is one supplier addition, §5.6: if `G` is a smooth commutative group scheme over any scheme `S` and `n` is invertible on `S`, then `[n]` is étale. The statement, its route through SchemeAndStackFoundations §§3.8 and 4.1, and its three Checks are correct, and nothing in Mathlib, the pinned Tau Ceti or another roadmap states it already. There are no findings. Accepted with four small corrections and one format note, none blocking: §5.6 can be stated at the pins but has no declaration; the route relies on a naturality that §3.8 does not state; and two remarks about untouched text are carried over from an earlier review of this folder. Nothing is left for a human to decide.

## C01 — §5.6 can be stated at the pins, but `Suggested.lean` does not state it, and the module docstring now calls all of Layer 5 unstatable

The file already states the field case of 5.6 as `etale_zsmul_id` (4.10). Its docstring says Layer 5 cannot be stated because maximal tori are missing, and that reason does not apply to 5.6. I tested this by adding the following declaration at the end of a copy of the file; it elaborates against the pins with `sorry` as the only warning. You could add it at the end of `Suggested.lean` (the name is only a suggestion):

```lean
theorem TauCetiRoadmap.GroupSchemesOverABase.etale_zsmul_id_of_isUnit (S : AlgebraicGeometry.Scheme.{u})
    (G : CategoryTheory.CommGrp (CategoryTheory.Over S))
    [AlgebraicGeometry.Smooth G.X.hom] (n : ℤ) (hn : IsUnit (n : S.presheaf.obj (Opposite.op ⊤))) :
    AlgebraicGeometry.Etale (n • CategoryTheory.CategoryStruct.id G).hom.hom.hom.left := by
  sorry
```

The docstring bullet "4.4 and Layer 5 (rank invariants, maximal tori over a base, specialization)" is an old line, and an addition may not edit it. Changing it to "4.4 and 5.1–5.5" belongs in a separate pull request.

## C02 — The route of §5.6 relies on the isomorphism of SchemeAndStackFoundations §3.8 being compatible with homomorphisms, which §3.8 does not state

From the action of `[n]` on `ω_G`, the route concludes that `[n]^*Ω¹_(G/S) → Ω¹_(G/S)` is an isomorphism "through `Ω¹_(G/S) ≅ π^*ω_G` (SchemeAndStackFoundations §3.8 …), compatible with the homomorphism `[n]`" (README, lines 1069–1071). §3.8 states only the isomorphism, and so does its source (Stacks, Lemma 047I). The compatibility is true, because the isomorphism is built from the group law and the unit section, and a homomorphism respects both. However, no cited section states it. One clause saying why would close the step. Alternatively, the route could cite 4.10 together with the fibrewise criterion for morphisms between flat schemes of finite presentation.

## C03 — Untouched text: the guide to the layers (README, line 54) and the docstring's list of headline theorems in `Suggested.lean` (lines 17–33) stop before 4.10

The guide says that Layer 4 "ends with Perrin's approximation", but on `main` it ends with 4.10. The docstring list stops at 4.9 and does not name `surjective_zsmul_id`, `etale_zsmul_id` or `exists_comp_zsmul_id_eq`. Both are old lines, so the fix belongs in a separate pull request: "… and ends with multiplication by an invertible integer (4.10)", and a docstring item "4.10, `surjective_zsmul_id`, `etale_zsmul_id` and `exists_comp_zsmul_id_eq`".

## C04 — Untouched text: two lines list another roadmap's sections in a form the repository's tools misread

The Dependencies of Layer 6 (README, lines 1166–1167) read "ReductiveGroups §8.1, 9B and Layer 9D", "SchubertGeometry S3 and S7" and "EquivariantIntersectionTheory 1.1 and 1.3". The *Needs:* line of 7.4 (line 1237) reads "ReductiveGroups §8.2, 9B". The tools treat an id without its own sign as possibly this roadmap's own, and drop it whenever this roadmap has a section with that number. This roadmap has sections 1.1 and 1.3, so the edge to EquivariantIntersectionTheory is already lost. The fix, for a separate pull request: "ReductiveGroups §§8.1, 9B and ReductiveGroups Layer 9D", "SchubertGeometry §§S3 and S7", "EquivariantIntersectionTheory §§1.1 and 1.3", "ReductiveGroups §§8.2, 9B".

## N01 — The roadmap's own lists were not extended for §5.6

None of these lists mentions 5.6:

- the Dependencies of Layer 5 (line 1094);
- the entry **From SchemeAndStackFoundations** of the supplier contracts (line 1589), which lacks §§3.8 and 4.1;
- `## Downstream consumers`, which has no entry for AbelianDualityAndLifting §2.3.

Appending one line to each would keep them complete.

## Previous findings

- The previous report reviewed a different pull request that changes this folder (#8589 at `b7db0ce`). It had no findings.
- Its C01 and N01 concern that pull request's own §4.10 and its lists, so they do not apply here.
- Its C02 and C03 are about untouched text and still stand at this head. They appear again above as C03 and C04, with this head's line numbers; the *Needs:* line in question is 7.4's.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §5.6: `[n]` étale on smooth commutative `G/S`, `n ∈ Γ(S,O)^×` | `𝔾_a/ℤ[1/n]`; `𝔾_m/𝔽_ℓ[ε]`, `n=2`, `ℓ` odd; `S=∅`, `n=0`; `n=±1` | `t↦nt` is an isomorphism; `t↦t²` has derivative `2t`, a unit; `Γ(∅)=0`, so `0` is a unit, vacuous; identity and inversion are isomorphisms | holds | none |
| §5.6, control: `n` not invertible | `[p]` on `𝔾_m/ℤ_p`; supersingular `E/𝔽_p` | kernel `μ_p` is not étale; `[p]` is purely inseparable; the statement does not apply | hypothesis needed and present | none |
| route: `[n]^*` on `ω_G` is `n` | `m∘(id,e)=id`, `m∘(e,id)=id`; `m∘(id,i)=eπ` | `m^*` on `ω` is the diagonal, so `[2]^* = 2`; `1 + i^* = 0`, so `[−1]^* = −1`; by induction, `[n]^* = n` | holds | none |
| route: compatibility of the §3.8 isomorphism with `[n]` | `𝔾_m`, invariant form `dt/t` | `[n]^*(dt/t) = n·dt/t`: the map is `π^*(n)`, consistent; neither §3.8 nor Stacks 047I states naturality | true, not cited | C02 |
| route: torsor step | lifts over affine `T′`; `a′+D ↦ [n]∘a′ + D∘a^*(d[n])` | equivariant for an isomorphism of groups; both torsors are nonempty (`T′` affine), so the map is bijective and the lift unique | holds | none |
| Check 1: `[n]` on `𝔾_m/ℤ[1/n]` | `t ↦ tⁿ` | derivative `n t^(n−1)` is a unit; kernel `Spec ℤ[1/n][t]/(tⁿ−1) = μ_n` | true | none |
| Check 2: `[p]` on `𝔾_a/𝔽_p` | zero map | image `{0}` is not open, so not étale (étale maps are open) | true | none |
| Check 3: `[2]` on constant `ℤ/2` over `ℤ[1/2]` | `S ⊔ S`, sections `0` and `1` | `2·0 = 2·1 = 0`; each copy maps isomorphically onto the zero copy, which is open, so étale; image is one copy, so not surjective | true | none |
| "for `S = Spec k` this is `etale_zsmul_id` of 4.10" | elaborated type of `etale_zsmul_id` | `Γ(Spec k) = k`; `IsUnit (n:k) ↔ (n:k) ≠ 0`; same `Smooth` and `CommGrp` hypotheses | agrees | none |
| §5.6 can be stated at the pins | probe on a copy of `Suggested.lean` | `CommGrp (Over S)`, `IsUnit` in `Γ(S,⊤)`, `n • 𝟙 G`: elaborates, `sorry` the only warning | statable, absent | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.6 | SchemeAndStackFoundations §3.8 | yes, on main and at this head | the isomorphism `Ω¹ ≅ f^*e^*Ω¹` (`invariant_differentials`); not its naturality | C02 |
| 5.6 | SchemeAndStackFoundations §4.1 | yes, on main and at this head | yes: `smooth_lifting_torsor`, a torsor under `Hom(a^*Ω, I)`, nonempty for affine `T′` | |
| 5.6 | SchemeAndStackFoundations §4.1 | yes | yes: `etale_iff_formallyEtale` for `f` locally of finite presentation | |
| 5.6 (prose) | GroupSchemesOverABase §4.10 | yes, on main | yes: `etale_zsmul_id` over a field | comparison only, not on the *Needs:* line |

- Downstream use: AbelianDualityAndLifting §2.3 (étale multiplication), 5 clauses: `S` any scheme → Mathlib `Scheme`; `G` smooth commutative → Mathlib `CommGrp (Over S)` and `Smooth`; `n` invertible → `IsUnit` in `Γ(S, ⊤)`; `[n]` → `n • 𝟙 G` through Tau Ceti `CategoryTheory.CommGrp.instPreadditive`; étale → Mathlib `Etale`. The statement is §5.6, word for word the consumer's clause.
- Source locators checked against the text: §5.6 cites no source and none of the seeded sample falls in the changed text. The route was compared with Conrad, *Reductive group schemes*, printed p. 269 (conrad-rgs lines 11110–11113: the differential of `[n]` is `n` on `Lie`) and with Stacks Lemma 047I (read on the Stacks project site).
- Duplication: there is no general statement on `main`, at the open heads or in the pins. The special cases are 4.10 (over a field), AbelianSchemesAndArithmeticModuli §A3.2 (abelian schemes), JacobianChallenge §E.7, and Tau Ceti `TauCeti.AlgebraicGeometry.EllipticCurveGeom.etale_mulBy_left_of_forall_intCast_ne_zero` (elliptic curves, `AlgebraicGeometry/EllipticCurve/Scheme/Geom/MulBy/Etale.lean`). Tau Ceti's `AlgebraicGeometry/GroupScheme/Etale.lean` has only the kernel criterion.
- Automatic checks: all passed at this head. Run here: `depcheck: 164 roadmaps, 1098 edges, 0 problem(s)`; `sections: 0 finding(s) against 8c4420fa5c26 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `Suggested.lean` (unchanged since the merge base): 28 `sorry` warnings, no error. The probe with the §5.6 declaration and `#check @` of it and of `etale_zsmul_id` also elaborated. The elaborated types match the README, and no binder was lost.
- Record: 25 insertions and 0 deletions, one heading added (§5.6, numbered after 5.5 at the end of Layer 5); no layer or item removed, renumbered or retitled; no fingerprint of this folder changed; no hidden characters, links or comments in the added lines.
- Pull request's text: the title names the roadmap the pull request adds. For this folder the description says "multiplication by an invertible integer in GroupSchemesOverABase" is added as a new section at the end of a layer, with nothing else changed. The head agrees.
- Filed text: none found.

Overlap check: read ReductiveGroups, PurityForFlatCohomology and ReductiveGroupsPartIII (scope and ownership); nothing shared with §5.6. #8589 also changes this folder and conflicts with this head in both files. Its head still has its own §4.10, which it renumbers when it rebases onto `main`. The description orders #8589 first, and §5.6 cites `main`'s 4.10, so it is unaffected. #6810 changes this roadmap and merges cleanly.

Source independence: changed passages only; 3 passages of §5.6 (statement, route, Checks) compared with 2 texts (conrad-rgs p. 269; Stacks 047I), no wording shared. §5.6 adds no source locator. Arrangement not compared: no layer added, removed or reordered.

Research link: §5.6 is the relative form of 4.10, within the roadmap's SGA 3 relative theory (Demazure–Grothendieck 1970). Its key step, that `[n]` has differential `n`, is in Conrad 2014, p. 269. It supplies the isogeny theory of AbelianDualityAndLifting §2.3, which serves the function-field Birch–Swinnerton-Dyer programme of DivisorClassesOnSurfacesOverFiniteFields. This line rests on the README, conrad-rgs and the consumer's README.

Scope: mainstream mathematics — §5.6 is the relative form of the field theorem 4.10. Its key step is in Conrad, *Reductive group schemes* (Société mathématique de France, 2014; the copyright line read on the author's copy). The roadmap rests on SGA 3 (Springer LNM 151–153, 1970, as its references give it). No cited author matches the pull request's author.

## Not verifiable

- none

## Filed text

Filed text: none found.

## Source issues

- none

## For the human reviewers

- none
