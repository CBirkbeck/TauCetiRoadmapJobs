# Review of QuadraticLieAlgebras (pull request #10633 at 13e07f0)
**Verdict:** needs changes

**Summary.** Changes are needed: three findings, all P2. The six findings and four small corrections of the previous review are repaired, and the mathematics of all fourteen sections holds on every instance I computed, with one exception: the last sentence of 0.2 on `L ≃ L*` is false without finite dimension. The other two findings concern Layer 4 against the pinned library: the exponential-coordinates headline is statable today (Tau Ceti has the exponential map on `GroupLieAlgebra I G`) and is absent from `Suggested.lean`, and 4.1 restates two clauses Tau Ceti already proves in this generality. There are one small correction and three format notes; nothing is left for a human to decide beyond the final approval.

## R01 (P2) — The headline "in exponential coordinates the metric is the cosh formula" is statable at the pins, and the module docstring's reason for leaving it out does not hold.

The first headline of the Summary has two halves; `Suggested.lean` states the metric on the group and the algebraic identity `form_leftTrivialization`, but not the statement that joins them (4.2: `g` "is the pullback by `exp : L → G` of the metric of §4.1"). The docstring says this "needs the exponential map of RepresentationTheory/LieGroups". The pinned Tau Ceti has that map on the tangent carrier: `mulInvariantExp : GroupLieAlgebra I G → G` in `TauCeti/Geometry/Lie/Exponential/Basic.lean` (with `lieExp` on left-invariant derivations beside it, and its differential, `LeftInvariantDerivation.mfderiv_lieExp_apply`, in `TauCeti/Geometry/Lie/Exponential/Derivative/Formula.lean`). With the one extra import `TauCeti.Geometry.Lie.Exponential.Basic`, the following elaborates in the file's `Group` section with `[T2Space G]` added (`sorry` the only warning):

```lean
theorem expMetric_eq_pullback (Q : InvariantScalarProduct ℝ (GroupLieAlgebra I G))
    (x u v : E) :
    Q.form
        (mfderiv I I ((mulInvariantExp (I := I) (G := G) x)⁻¹ * ·) (mulInvariantExp (I := I) x)
          (mfderiv 𝓘(ℝ, E) I (fun y : E ↦ mulInvariantExp (I := I) (G := G) y) x u))
        (mfderiv I I ((mulInvariantExp (I := I) (G := G) x)⁻¹ * ·) (mulInvariantExp (I := I) x)
          (mfderiv 𝓘(ℝ, E) I (fun y : E ↦ mulInvariantExp (I := I) (G := G) y) x v)) =
      expMetric (GroupLieAlgebra I G) Q.form x u v := by
  sorry
```

Smallest change: add this theorem (or the same statement through the metric `g` of `exists_biInvariant_metric`), and drop the second sentence of the docstring's paragraph on results not stated. The paragraph on the Lorentzian classification stands: the oscillator algebras do need the double extension as a Lie algebra.

## R02 (P2) — Section 4.1 asks for two results the pinned Tau Ceti already proves for arbitrary bilinear forms, and neither 4.1, 4.3 nor the scope section names the library's and RiemannianGeometry's positive-definite case.

An implementer of 4.1 would re-prove library theorems, and a reader cannot tell what of Layer 4 is new. At the pin:

- `TauCeti.leftInvariantBilinearForm` and `TauCeti.contMDiff_leftInvariantBilinearForm` (`TauCeti/Geometry/Manifold/Riemannian/LieGroup/LeftInvariant.lean`) are the left translate of any continuous bilinear form `b` on `T₁G`, by exactly the formula of `exists_biInvariant_metric`, and its smoothness (`C^m` on a `C^n` Lie group, `m + 1 ≤ n`); no positivity is assumed. This is the first clause of 4.1.
- `TauCeti.Lie.lieInvariant_iff_adjoint_invariant` (`TauCeti/Geometry/Lie/Adjoint/InvariantForm.lean`) proves, on a preconnected Lie group and for any continuous bilinear form, that invariance under the Lie algebra is equivalent to `Ad`-invariance. This is "`B` is `Ad`-invariant, which holds for connected `G`".
- For positive-definite `B`, right-invariance, `∇_X Y = ½⁅X, Y⁆`, `R(X, Y)Z = −¼⁅⁅X, Y⁆, Z⁆` and the Ricci tensor are in the library (`TauCeti.leftInvariantMetric_inner_mfderiv_mul_right`, `CovariantDerivative.IsLeviCivitaConnection.apply_mulInvariantVectorField` and `curvatureTensor_one`, and `Riemannian/LieGroup/Ricci.lean`), and RiemannianGeometry §1.3 on main states them. The scope section names only LieGroups §5A and §7.4.
- The series `θ_x` of 4.2 is `oneSubExpNegDivSelf ℝ (ad x)` of `TauCeti/Analysis/Normed/Algebra/OneSubExpNegDivSelf/Basic.lean`, with its summability and `exp`-identities.

Smallest change: in 4.1 cite the first two by name, as 0.1–0.2 now do for their library clauses, and keep as targets what is new (symmetry and nondegeneracy of the left translate, right-invariance from `Ad`-invariance for an indefinite form, inversion, the converse); add one clause to `## Scope and ownership` saying that the positive-definite case of 4.1 and 4.3 is RiemannianGeometry §1.3 and Tau Ceti's, and that this roadmap states every signature; list the declarations under `### From Tau Ceti`. `exists_biInvariant_metric` stays: the nondegenerate metric is not in the library.

## R03 (P2) — The last sentence of the statement of 0.2 is false for an infinite-dimensional Lie algebra, and the paragraph does not say that it is meant in finite dimension.

The sentence is "`L` admits a quadratic structure iff there is an isomorphism of `L`-modules `L ≃ L*` whose associated bilinear form is symmetric" (0.2, after the colon list that opens "In finite dimension prove"). The Conventions put 0.2 "over a field", and `InvariantScalarProduct` has no finiteness. Instance: the abelian Lie algebra on a countably infinite basis `eᵢ` with `B(eᵢ, eⱼ) = δᵢⱼ` is quadratic, and `dim L* > dim L`, so no linear isomorphism `L ≃ L*` exists. In finite dimension the equivalence is true. The first half of the sentence ("An isometric embedding of the adjoint into the coadjoint module is the same datum as the form") also needs rewording: the coadjoint module carries no form, so "isometric" has no meaning there.

Smallest change: "A symmetric invariant form is the same datum as a homomorphism of `L`-modules `L → L*` equal to its transpose, and it is nondegenerate iff that map is injective; for finite-dimensional `L`, a quadratic structure exists iff there is an isomorphism of `L`-modules `L ≃ L*` whose form is symmetric."

## C01 — The source line of 2.3 gives Medina–Revoy §3.3 for the classification, which that section states with a reference to Medina's article and does not prove.

Medina–Revoy §3.3, p. 558, constructs the algebras `A(λ₁, …, λ_p)`, proves nothing about uniqueness, and says that they are the only non-simple indecomposable algebras of index one "cf. [3]", which is Medina, *Groupes de Lie munis de métriques bi-invariantes* (MedinaRevoy85 line 233). The README's reference list has that article, but no section cites it. Would 2.3 cite it for the classification, and keep §3.3 for the construction and the isometry classes (which §3.3 does state)? The route written in 2.3 is self-contained, so no result depends on this.

## N01 — Four Lean names (`bracket_leibniz`, `quadratic_quotient_freeNilpotent`, `exists_surjective_freeNilpotent`, `form_leftTrivialization`) appear nowhere in the README, so 1.1, 3.1 and 4.2 cannot be matched to their formal statements; name each once where it is stated.

## N02 — `exists_leviComplement` is `TauCeti.exists_leviComplement`; the README gives it without its namespace in 2.2 and under `### From Tau Ceti`.

## N03 — The scope section cites "RepresentationTheory/LieGroups §5A"; that roadmap has `Layer 5A` and a section `5A.1`, and no section `5A`.

## Previous findings

- R01 (library duplicates in Layer 0): repaired. `center_eq_orthogonal_derived` is gone; 0.1–0.2 cite `LieAlgebra.InvariantForm.orthogonal`, `lieInvariant.compl₁₂`, `lieInvariant.baseChange`, `orthogonal_derivedSeries_one_eq_center`; `### From Mathlib` and `### From Tau Ceti` list them.
- R02 (vacuous nilpotent statement): repaired. `quadratic_quotient_freeNilpotent` and `exists_surjective_freeNilpotent` state the two directions with type `d`, index exactly `t`, `rad B ≤ [n, n]` and `C^t ⊄ rad B`.
- R03 (Medina–Revoy absent): repaired. `medina_revoy` with `IsIndecomposable` is stated.
- R04 (no locators): repaired. Every section has a `*Source:*` line; those of Layers 0–3 and Ovando §4 were checked against the texts (below).
- R05 (inversion): repaired: "and that inversion is then an isometry".
- R06 (Killing form in characteristic `p`): repaired: "In characteristic zero the Killing form of a semisimple algebra …".
- C01–C04, N01–N02: repaired (`form_leftTrivialization` replaces the two one-line statements; the docstring names what is not stated, see R01 for one of the two reasons; the Needs of 2.3 and 4.1 are complete; the scope names LieGroups §7.4; names and base rings are given).
- The question on the simple case of 2.3 is answered by the argument now in 2.3, which I checked step by step (row 2.3 below).

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.1 descent, radical of pullback | `I ≤ rad B`; surjective `f` | descends iff `I ≤ rad B`; radical of quotient form `rad B / I`; pullback radical `f⁻¹(rad B)` | true | none |
| 0.2 dimension formula, splitting, Checks | `⁅x,y⁆ = y`; Heisenberg | `0 + 1 ≠ 2`; `1 + 1 ≠ 3`; so no structure | true | none |
| 0.2 `L ≃ L*` sentence | countable-dimensional abelian, `B = δᵢⱼ` | quadratic; `dim L* > dim L`, no isomorphism | false without finite dimension | R03 |
| 1.1 construction | invariance on `(x,x',a)`, `(a,a',f)`, `(a,x,x')`; Jacobi on `(a,x,x')` | `B_w(πa x,x')` both sides; `f(⁅a,a'⁆)` both sides; `−B_w(⁅πa,πa'⁆x,x')` both sides | true | none |
| 1.1 Check, diamond | `e,p,q,c`, any field | `⁅e,p⁆=q`, `⁅e,q⁆=−p`, `⁅p,q⁆=B(q,q)c=c`; centre `Kc`; `(ad e)² = −1` on `⟨p,q⟩` | true | none |
| 1.2 recognition | `w' = (s ⊕ I)ᗮ` | `B(⁅a,x⁆,a') = −B(x,⁅a,a'⁆) = 0`, `B(⁅a,x⁆,i) = 0`; `I`-part of `⁅x,x'⁆` pairs with `a` to `B(πa x,x')` | true; matches source §2.1 | none |
| 1.3 one-dimensional extensions | solvable indecomposable, `dim ≥ 2` | centre `= [L,L]ᗮ ≠ 0`; non-isotropic central `z` gives nondegenerate ideal `Kz` | true | none |
| 2.1 minimal ideals | `I ∩ Iᗮ ∈ {0, I}` | `0` forces `I = L` simple or a line; else `⁅I,I⁆ ⊆ ⁅I,Iᗮ⁆ = 0` | true; Prop. 1.3 | none |
| 2.2 Medina–Revoy; `medina_revoy` | line; simple; `sl₂ ⊕ sl₂`; hyperbolic plane | finrank 1; `IsSimple`; no isotropic ideal and decomposable; `B(e+f,e+f) = 2 ≠ 0` so decomposable | true; Théorème I | none |
| 2.3 Lorentzian classification | `d(λ)`; scaling; simple case | index `0 + 1`; `e ↦ μe, c ↦ c/μ` gives `d(μλ)`; `B ↦ tB` by `p,q ↦ √t`, `c ↦ tc`; Jacobi sum forces `dim p ≤ 2` | true; §3.3 | C01 |
| 3.1 correspondence; both Lean theorems | `d=0`; `d=1`; `t=1`; Heisenberg | `C^t = 0` for `d=1, t≥2`; `B(z,·) = 0`; abelianisation of quotient has rank `d`; `lcs (t−1)` of quotient nonzero iff `C^t ⊄ I` | true; Prop. 4.1, Thm 4.2 | none |
| 3.2 isometry classes, Checks | `n_{2,3}`; `n_{3,2}` | Gram pairs `x–v: −λ`, `y–u: λ`, `z–z: λ`; `λ ↦ det(g)²λ`; `c ↦ det(g)c`, one class | true; Cor. 4.3, 5.3, 5.7(i) | none |
| 4.1 metric on the group; `exists_biInvariant_metric` | library at the pin | left translate and smoothness, and `ad ⇔ Ad` on connected groups, already proved for any bilinear form | true; partly in library | R02 |
| 4.2 local metric; `form_leftTrivialization` | series; adjoint | `θ₋ₓθₓ = (e^A−1)(1−e^{−A})/A² = 2(cosh A−1)/A² = 1 + A²/12 + A⁴/360`; zero of `(1−e^{−μ})/μ` iff `μ ∈ 2πiℤ∖0`; symmetry of `B` not needed | true | R01 |
| 4.3 connection, curvature, Ricci | README convention | `¼⁅X,⁅Y,Z⁆⁆ − ¼⁅Y,⁅X,Z⁆⁆ − ½⁅⁅X,Y⁆,Z⁆ = −¼⁅⁅X,Y⁆,Z⁆`; `Ric(Y,Z) = −¼ tr(ad Z ad Y)` | true; Ovando §4 | R02 |
| 4.4 symmetric, Ricci-flat | nilpotent; compact, `B = −κ`; diamond | `κ = 0`; `Ric = g/4`; signature `(3,1)` | true | none |
| `IsIndecomposable` against the Conventions | finite dimension | `Disjoint I Iᗮ` iff `I` nondegenerate iff `L = I ⊕ Iᗮ` | same notion | none |
| `bracket`, `bracket_leibniz` | third component | `−f'∘ad a + f∘ad a' + φ(x,x')` equals `a·f' − a'·f + φ(x,x')` | agrees with 1.1 | none |
| one-tactic probe, six theorems | `rfl`, `simp`, `simp` with the file's definitions | none closes | no padding | none |
| exponential-coordinates headline | probe statement with `mulInvariantExp` (R01) | elaborates with one more import and `[T2Space G]` | statable, absent | R01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.3 | RepresentationTheory/LieGroups §7.1 | yes, on main | yes: Cartan involution `θ` of a real semisimple algebra with `−B(X, θY)` positive | gives `κ < 0` on `k`, `κ > 0` on `p` |
| 3.1 | NilpotentLieHeightsAndFiltrations §5.3 | yes, on main | yes: `FreeLieAlgebra R X ⧸ lowerCentralSeries R _ _ s` with its universal property | index convention agrees with `FreeNilpotent` |
| 4.1 | RepresentationTheory/LieGroups §§0.1, 0.2, 1.1–1.3 | yes | yes: Lie algebra, `lieExp`, `Ad`, `d Ad = ad`, `Ad (lieExp X) = exp (ad X)` | library has the consequence used (R02) |
| 4.2 | RepresentationTheory/LieGroups §§1.4, 3.3, 4.2, 5.3 | yes | yes: left-trivialized `d exp` with `exp(−s ad X)`, BCH germ, Lie's third theorem, nilpotent BCH group | sign convention is the README's `θ_x` |
| 4.3 | SemiRiemannianFoundations §§2.4, 2.5, 3.2 | yes | yes: Levi-Civita connection of a nondegenerate metric, curvature and contractions, geodesic predicate of a connection | none |
| 4.3 | RepresentationTheory/LieGroups §0.3 | yes | yes: one-parameter subgroups | none |

- Downstream use: Medina–Revoy theorem (2.2), 6 clauses: quadratic structure → 0.2; indecomposable → Conventions, `IsIndecomposable`; double extension → 1.1, recognised by 1.2; simple → Mathlib `LieAlgebra.IsSimple`; characteristic zero, finite dimension → Mathlib; Levi complement → `TauCeti.exists_leviComplement`.
- Downstream use: bi-invariant metric and its exponential-coordinate formula (Summary, 4.1–4.2), 6 clauses: group and Lie algebra → Mathlib `GroupLieAlgebra`; metric → `TauCeti.Manifold.ContMDiffNondegenerateMetric`; left translate → `TauCeti.leftInvariantBilinearForm` (not cited, R02); `ad ⇒ Ad` → `TauCeti.Lie.lieInvariant_iff_adjoint_invariant` (not cited, R02); `exp` → `mulInvariantExp` (R01); `d exp` → LieGroups §1.4.
- Downstream use: nilpotent correspondence (3.1), 4 clauses: free nilpotent algebra → NilpotentLieHeightsAndFiltrations §5.3; lower central series → Mathlib `LieModule.lowerCentralSeries`; radical → 0.1; type and index → Layer 3 opening.
- Source locators checked against the text: 22 (Medina–Revoy 11, Benito–de-la-Concepción–Laliena 6, Figueroa-O'Farrill–Stanciu 2, Ovando §4 for 4.1, 4.3 and 4.4).
- Library declarations opened at the pin: the 12 the README names (all exist with the hypotheses used; `LieDerivation.IsKilling.exists_eq_ad` in `Mathlib/Algebra/Lie/Derivation/Killing.lean`), and those of R01 and R02.
- Cross-roadmap citations resolved on main: 16 section ids in 3 roadmaps, plus LieGroups Layer 5A, §7.4 and AffineLieAlgebras in the scope section.
- Automatic checks: all passed. Dependency check: `depcheck: 165 roadmaps, 1141 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`. `Suggested.lean` elaborates with `sorry` the only warning (6 theorems); elaborated types compared with the README, no binder lost.
- Pull request text: title and description agree with the head; `metadata.toml` has `math.RA` and `core = true`; nothing changes outside the folder.
- Filed text: none found.

Overlap check: read RealSemisimpleLieGroups, SemiRiemannianFoundations, AdoIwasawa, LorentzianGeometry, RepresentationTheory/LieGroups and RiemannianGeometry §1.3; nothing shared except the positive-definite bi-invariant metric, owned by RiemannianGeometry §1.3 and LieGroups §7.4 (R02). No roadmap on main or open states quadratic Lie algebras, double extensions or oscillator algebras.

Source independence: 22 passages compared with 4 sources, none shared (Medina–Revoy is in French and its statements are reformulated; the Benito–de-la-Concepción–Laliena results are categorical there and prose here); largest share MedinaRevoy85, 11 of about 27 locators; contents compared with MedinaRevoy85 §§1–4: independent (its Proposition 1.3 is in Layer 2, its §2 is split between Layers 1 and 2, its §4 is absent, Layers 3–4 are not in it).

Research link: Layer 2 is the structure theorem of Medina and Revoy (1985), as restated by Figueroa-O'Farrill and Stanciu (1996); Layer 3 is the equivalence of Benito, de-la-Concepción and Laliena (2017); Layer 4 follows the survey of Ovando (2016), §4. Rests on the sources read.

Scope: mainstream mathematics — Medina–Revoy, Ann. Sci. École Norm. Sup. (4) 18 (1985), read on Numdam; Benito–de-la-Concepción–Laliena, Linear Algebra Appl. 519 (2017), refereed, co-authored by the pull request's author as the description states; Figueroa-O'Farrill–Stanciu, J. Math. Phys. 37 (1996); the last two read on arXiv.

## Filed text

Filed text: none found.

## Not verifiable

- Medina, *Groupes de Lie munis de métriques bi-invariantes*, Tôhoku Math. J. 37 (1985): the journal's page offered no file; the classification of 2.3 was checked by the argument in the README and against Medina–Revoy §3.3 and Ovando, Theorem 3.3.
- O'Neill, Chapter 11, and Helgason, Chapter II, Theorem 1.7 (Layer 4): no open copy; 4.1–4.4 were checked by computation, against Ovando §4, and against the pinned library's statement of the differential of the exponential.
- The numbering of Benito–de-la-Concepción–Laliena was checked in arXiv v2 only, not in the journal version.
- Cahen–Wallach, Favre–Santharoubane, Atiyah–Bott, Goldman, Witten, Milnor: cited for context in the Summary; not opened.

Automatic checks set aside as false positives: none failed.

## Source issues

- none

## For the human reviewers

- none
