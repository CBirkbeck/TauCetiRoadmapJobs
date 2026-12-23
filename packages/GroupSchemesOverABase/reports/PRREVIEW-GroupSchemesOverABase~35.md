# Review of GroupSchemesOverABase (pull request #7673 at 2c3f882)
**Verdict:** accepted

**Summary.** An incremental re-review of the 46 lines changed since `825b153`: the route of 4.10 now names the three library facts that carry it from the local ring at the unit to a neighbourhood, and the divisibility clause has its Lean statement, `exists_comp_zsmul_id_eq`. Both repairs are correct: the declarations named exist at the pins with hypotheses the route meets, the new theorem elaborates, says what the README says and is closed by no single tactic. The title and description agree with this folder at this head. Accepted, with two small corrections and one format note, all on lines this pull request does not change, none blocking; nothing is left for a human to decide.

## C01 — Untouched text: three Dependencies and *Needs:* lines list another roadmap's sections in a form the repository's tools misread

In the Dependencies of Layer 6 (README, lines 1141–1142) and the *Needs:* line of 7.5 (line 1212), "ReductiveGroups §8.1, 9B and Layer 9D", "SchubertGeometry S3 and S7", "EquivariantIntersectionTheory 1.1 and 1.3" and "ReductiveGroups §8.2, 9B" each list a second id with no sign of its own. The tools that build the merge order read such an id as possibly this roadmap's and drop it when this roadmap has a section of that number: 1.3 is one (Smoothness), so the edge to EquivariantIntersectionTheory 1.3 is lost today, and the others are lost if a section 9B or S7 is ever added here.

These lines are on main and this pull request, which only appends 4.10, rightly leaves them alone; the repair is for a separate pull request: "ReductiveGroups §§8.1, 9B and ReductiveGroups Layer 9D", "SchubertGeometry §§S3 and S7", "EquivariantIntersectionTheory §§1.1 and 1.3", "ReductiveGroups §§8.2, 9B".

## C02 — Untouched text: the guide to the layers (README, line 54) and the module docstring of `Suggested.lean` (lines 17–33) do not mention 4.10

The guide says Layer 4 "ends with Perrin's approximation"; it ends with 4.10. The docstring's list of headline theorems stated stops at 4.9 and names none of `surjective_zsmul_id`, `etale_zsmul_id`, `exists_comp_zsmul_id_eq`. Both are old lines an addition to this folder may not change, so the repair is for a separate pull request: one clause in each ("… and multiplication by invertible integers (4.10)"; "4.10, `surjective_zsmul_id`, `etale_zsmul_id` and `exists_comp_zsmul_id_eq`").

## N01 — The roadmap's own lists were not extended for 4.10

`## Downstream consumers` has no entry for TwistedBundlesAndHermitianPencils, whose §0.1 uses 4.10, and "From Tau Ceti" in the supplier contracts lists none of the six Tau Ceti declarations on 4.10's *Needs:* line. One appended line in each would keep the lists complete.

## Previous findings

- none: the previous report (of `825b153`) had no finding. Its non-blocking remarks: C01 (route names no provider for the open loci and regularity) repaired, lines 869–880 and the *Needs:* line; C02 (divisibility clause without a declaration) repaired, `exists_comp_zsmul_id_eq` added and named at line 862; C03 and N01 stand, written again above as C02 and N01.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 4.10 divisibility, `exists_comp_zsmul_id_eq` | `𝔾_m/ℂ`; `μ_p/𝔽̄_p`; `𝔾_a` char `p`, `n = p+1`; `n = 0`; `n = −1`; non-reduced `G` | `ℂ^×` divisible; `μ_p(k) = 1`, `y = x`; `[p+1] = id`, `y = x`; `(0 : k) ≠ 0` false; `y = −x`; fibre of `[n]` over `x` nonempty, locally of finite type, has a `k`-point | holds | none |
| same, hypotheses dropped | `𝔾_m/ℝ`, `n = 2`, `x = −1`; constant `ℤ/2`, char ≠ 2, `n = 2` | `−1` not a square; nonzero point not in image `{0}`; `IsAlgClosed`, `ConnectedSpace` exclude both | hypotheses needed, present | none |
| Lean form of a `k`-point | tensor unit of `Over (Spec k)`; `y ≫ (n • 𝟙 G).hom.hom.hom = x` | unit is the terminal object `Spec k`; composite is `[n]∘y` in `Over (Spec k)`; equality of morphisms, not of underlying points | README's clause | none |
| Route: regular local ring | `isRegularLocalRing_stalk_of_smooth` for `H → Spec k` | wants `Smooth f`, base locally noetherian with regular stalks: `Spec k`, stalk `k` | met | none |
| Route: flat locus open | `Scheme.Hom.isOpen_setOf_flat_stalkMap` for `[n] : H → H` | wants target locally noetherian, `f` locally of finite type: `H` locally of finite type over `k`, `[n]` a `k`-morphism | met; README's "`H` being locally noetherian" is the right hypothesis | none |
| Route: unramified locus open | `Algebra.isOpen_unramifiedLocus` | wants `EssFiniteType R A`; ring-level, so "applied on affine opens" is needed and said | met | none |

The rows for the untouched statements stand as in the previous review, of `825b153`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.10 | GroupSchemesOverABase §4.5 | yes | yes: over perfect `k`, `G_red` a smooth closed subgroup on the same space | own section; 4.10 cites no other roadmap |
| 4.10 | GroupSchemesOverABase §4.6 | yes | yes: `G⁰` quasi-compact, geometrically irreducible | own section |

- Library declarations opened at the pins (3, the ones the change names): `AlgebraicGeometry.Scheme.Hom.isOpen_setOf_flat_stalkMap` (`TauCeti/AlgebraicGeometry/Morphisms/Flat/Locus.lean`), `TauCeti.AlgebraicGeometry.isRegularLocalRing_stalk_of_smooth` (`TauCeti/AlgebraicGeometry/Morphisms/Smooth/Regular.lean`), `Algebra.isOpen_unramifiedLocus` (`Mathlib/RingTheory/Unramified/Locus.lean`); names and namespaces as the README writes them.
- Source locators: the change adds none; the seeded sample falls in the changed text only at 4.10, which gives no locator and is derived in its route.
- Automatic checks: all passed. Run here: `depcheck: 90 roadmaps, 375 edges, 0 problem(s)`; `sections: 0 finding(s) against 784cd2cc8ac9 (CYCLE, UNRESOLVED and HELD block)`. The check of citation signs reports the four lists of C01, all on lines of main.
- Elaboration: 28 `sorry` warnings, no error. One-tactic probe on `exists_comp_zsmul_id_eq` (`infer_instance`, `simp`, `rfl`, `exact ⟨x, by simp⟩`): none closes it.
- Signatures: the new declaration carries every binder itself; elaborated type has `Field k`, `IsAlgClosed k`, `LocallyOfFiniteType`, `ConnectedSpace`, `(n : k) ≠ 0`, as the README's clause.
- Record: against the merge base 111 insertions, 0 deletions, one heading added (4.10), three declarations added, none removed; no fingerprint of an existing unit changes. No change outside the three folders of the pull request.
- Pull request's text against this folder: "adds §4.10 and its three declarations, with the Tau Ceti import they need" — three declarations and one import (`TauCeti.CategoryTheory.Monoidal.Cartesian.CommGrp`) at this head; "new sections at the end of a layer … nothing else in those folders changes" — holds; GroupSchemesOverABase is named among the dependencies and as a supplier addition. No sentence about this folder is contradicted.
- Filed text: none found.

Overlap check: read ReductiveGroups (main and open heads), PurityForFlatCohomology, ReductiveGroupsPartIII; nothing shared. No other open pull request changes this roadmap.

Source independence: changed passages only; 3 passages compared (the reworded clause, the extended route, the new docstring) with 2 texts, the docstrings of the Tau Ceti files named above; none shared; the change adds no source locator; arrangement not compared, no layer added, removed or reordered.

Research link: SGA 3's relative theory of group schemes and reductive groups (Demazure–Grothendieck 1970), with the specialization inequalities of SGA 3 Exp. X and the Grothendieck–Serre conjecture as context; 4.10 supplies the divisibility step of TwistedBundlesAndHermitianPencils §0.1 toward the Tate conjecture for divisors. Rests on the README and the consumer's README.

Scope: mainstream mathematics — 4.10 is the standard divisibility of connected commutative algebraic groups by integers prime to the characteristic. Milne, *Algebraic Groups*, Cambridge Univ. Press (Cambridge Stud. Adv. Math. 170, 2017; venue read in its front matter) states the cases: `𝔾_m` (§5b, p. 99), abelian varieties (8.21), unipotent groups (Lemma 15.2).

## Not verifiable

- none

## Filed text

Filed text: none found.

## Source issues

- none

## For the human reviewers

- none
