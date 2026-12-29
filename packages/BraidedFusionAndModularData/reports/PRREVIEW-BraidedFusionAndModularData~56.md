# Review of BraidedFusionAndModularData (pull request #6418 at c41f2cf)
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 32 lines changed since `c6b93de` finds both earlier findings and both earlier small corrections repaired, and the repairs introduce no new problem. The field-general Vafa statement is now an acceptance target that elaborates at the pins and keeps every standing hypothesis, and §0.3 now consumes the commutator construction from BasedRingsAndFusionGradings §§3.2 and 3.4, which state what is used. There are no small corrections and no format notes, and nothing is left for a human to decide beyond the final approval.

## Previous findings

- R01 — repaired: `Suggested.lean` now states `GeneralField.twist_pow_eq_one`, "∃ N : ℕ, 0 < N ∧ ∀ i : SimpleClasses C, tMatrix k C i i ^ N = 1", over algebraically closed characteristic-zero `k`; §4.1 names it as the acceptance target.
- R02 — repaired: §0.3 reads "Consume the commutator subcategory … from BasedRingsAndFusionGradings §§3.2 and 3.4", its needs line cites those sections, and the projective-centralizer identification stays this roadmap's own.
- C01 — repaired: the description's integration paragraph now says "#7707's §1.5 relates the invertible objects of a nondegenerate braided fusion category to `Aut_⊗(id_C)`"; that head's §1.5 is the section on invertible objects and pivotal structures.
- C02 — repaired: the Conventions line reads "Write L²(X)=ᘁ(ᘁX) for the double left dual", states Mathlib's handedness, and says that `Xᘁᘁ` is the double right dual used by PivotalSpherical.

## Verified sound

Here φ=(1+√5)/2, ζ₅ is a primitive fifth root of unity and z³=1 with z≠1.

| Statement | Instances tried | Values computed on both sides | Result | Change |
|---|---|---|---|---|
| `GeneralField.twist_pow_eq_one` (§4.1 over k) | Vec; semion; Fibonacci over an algebraic closure of ℚ | Inverse-twist diagonals (1), (1,−i), (1,ζ₅⁻²); N=1,4,5; fourth and fifth powers equal 1 | Holds | None |
| Same, no modularity | sVec with sign twist | T=diag(1,−1), N=2; S=[[1,1],[1,1]] has determinant 0 | Holds without invertible S | None |
| Same, positivity of N | N=0 | Every entry to the power 0 is 1, so the clause 0<N is what excludes the empty statement | Guard needed and present | None |
| Same, inverse versus forward twist | Semion | θ_g=i, T_gg=−i; i⁴=1 and (−i)⁴=1; orders agree, 4 and 4 | Convention does not change the exponent | None |
| Same, elaborated binders | `#check` of the declaration | `Field k`, `IsAlgClosed k`, `CharZero k`, spherical, braided, finite semisimple, finite-dimensional Hom, simple unit all present; 17 instance arguments | No hypothesis lost | None |
| Complex statement as specialization | k=ℂ | General statement has no essential-smallness argument; the complex one has it as an extra hypothesis, so general at ℂ implies complex | Specialization as claimed | None |
| §0.3, commutator consumed from the supplier | Rep(S₃), D=Vec; ring side ℤ𝟙 in K(Rep S₃) | Category: D^co has simples 1, sign; ring: basis b with bb*∈ℤ𝟙 is {1, sign}, since ρρ*=1+sign+ρ | Supplier's object is the one used | None |
| §0.3, adjoint/commutator inclusions | Rep(S₃), D=Vec | (D^co)_ad=Vec; D=Vec; (D_ad)^co=Vec^co of rank 2; Vec⊆Vec⊆rank 2 | Holds | None |
| §0.3, projective centralizer=(D_ad)′ | Pointed modular C₃, D=C; scalar z² for X=Y=1 | D_ad=Vec, (D_ad)′=C; all 9 pairs have nonzero scalar double braiding, so projective centralizer=C | Holds | None |
| Conventions, L²(X)=ᘁ(ᘁX) | Mathlib notation at the pin | Prefix `ᘁ` is `leftDual`, postfix `ᘁ` is `rightDual`; `ᘁ(ᘁX)` is double left, `Xᘁᘁ` double right; §4.3 transports the right Drinfeld isomorphism to L² | Consistent | None |

The rows for the untouched statements stand as in the previous review, of `c6b93de`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.3 | BasedRingsAndFusionGradings §3.2 | Yes, in this pull request | Yes | Commutator of a based subring in a commutative based ring; comparison with the categorical adjoint and universal grading |
| 0.3 | BasedRingsAndFusionGradings §3.4 | Yes, in this pull request | Yes | Unit, dual and multiplication closure; (S^co)_ad⊆S⊆(S_ad)^co; transfer through the simple basis to braided fusion categories |
| 4.1 | PivotalSpherical §10.1 | Yes | Yes | Spherical-to-ribbon converse for the chosen spherical structure |
| 4.1 | PivotalSpherical §2.1 | Yes | Yes | Scalar traces over the coefficient ring |
| 4.1 | PivotalSpherical §6.8 | Yes | Yes | Pivotalization and its forgetful functor |

- Sources: 2 texts opened for the changed passages. EGNO Theorem 8.18.1 and Corollary 8.18.2(i), printed pp. 233–234 (EGNO lines 11711 and 11723), carry the Vafa statement for pre-modular categories with no nondegeneracy; DGNO Definition 3.23 and Proposition 3.25 (DGNO lines 1216 and 1226) carry the commutator and the projective-centralizer identification. The seeded targets 0.3 and 4.1 fall in the changed passages; the other seeded targets are untouched.
- Library: opened Mathlib `CategoryTheory/Monoidal/Rigid/Basic.lean` (prefix `ᘁ` for `leftDual`, postfix for `rightDual`); the new theorem's elaborated type was read with `#check`.
- Suppliers: 5 citation rows resolved at this head. BasedRingsAndFusionGradings does not need this roadmap (it names it only as a consumer), so the new edge closes no cycle.
- Automatic checks: all passed at this head, including the targeted build and the supplier-gap check. Dependency check, run again: `depcheck: 164 roadmaps, 1134 edges, 0 problem(s)`. Section check, run again: `sections: 0 finding(s) against 6fe03b714302 (CYCLE, UNRESOLVED and HELD block)`.
- Lean: `Suggested.lean` elaborates with 19 `sorry` warnings and nothing else; no `set_option`, no sorry'd data. The new theorem does not close with `simp`, `rfl`, `infer_instance` or `exact ⟨1, one_pos, by simp [tMatrix]⟩`. The block comment's count of nine admitted targets is right.
- Record: no layer or section is added, removed or renumbered since `c6b93de`. The 17 editorial fingerprint entries for this folder are read as editorial; the change they now record in the opening material is the notation line for L², a symbol used only in §4.3, so no unit on the base requires more. Core key present. Nothing changes outside the pull request's own folders and its fingerprint record.
- Description: its opening section describes this head (the new general-field target, the supplier citation in §0.3, the corrected locator, the dual handedness) and says only three files changed since `c6b93de`, which the diff confirms. The overlap facts are unchanged; the description orders the conflicting heads of #6762, #6845 and #7707.
- Filed text: none found.

Overlap check: read PivotalSpherical, ConcreteFusionCategories, ModularCategoryCongruenceAndGalois, TypeAFusionReconstruction, FiniteGroupDoubleSubcategories and BasedRingsAndFusionGradings; the one shared object, the commutator subcategory with its closure and adjoint inclusions, is now owned by BasedRingsAndFusionGradings §§3.2 and 3.4 and cited from §§0.3 and 4.4–4.5 here; nothing else shared.

Source independence: changed passages only: 3 passages (the rewritten sentence of §0.3, the added sentence of §4.1, the new docstring) compared with 2 sources, none shared; largest share EGNO, 27 of 34 bracketed citation groups; the arrangement was not compared again, since no layer is added, removed or reordered.

Research link: EGNO (2015), §§8.18–8.22 and 9.3, develops these results for fusion-category structure and arithmetic. Gelaki–Nikshych (2008), §6, uses the centralizer identities to relate modular central series and prove symmetry of nilpotent terms. The README's cyclotomic theorem supplies FusionArithmeticAndLifting; these connections are stated in the sources and consumer contracts read.

Scope: mainstream mathematics — algebraic tensor-category theory; EGNO, AMS Mathematical Surveys and Monographs 205 (2015), verified from title/copyright pages; Gelaki–Nikshych, Advances in Mathematics 217 (2008), verified from the [arXiv publication record](https://arxiv.org/abs/math/0610726). The additions have published statements, existing library foundations and no source authored by the contributor.

## Filed text

Filed text: none found.

## Not verifiable

- Vafa, *Toward classification of conformal theories* (1988): paywalled, cited by its locator alone; the theorem was checked in EGNO.

## Source issues

- none

## For the human reviewers

- none
