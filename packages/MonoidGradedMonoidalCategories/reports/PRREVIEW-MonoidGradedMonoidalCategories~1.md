# Review of MonoidGradedMonoidalCategories (pull request #6884 at 25846d1)
**Verdict:** needs changes

**Summary.** Changes are needed: three findings. The mathematics that was checked is sound (the cocycle, unitor, normalization and gauge formulas of Layer 3 were recomputed and agree with EGNO, and the classification of 2.2 holds as stated), but the pinned Tau Ceti already contains the finite-support carrier over a monoid, its automorphism classification, its duals and the normalized change of cocycle, and the README plans them again without citing them; the headline theorems are statable at the pins and `Suggested.lean` states none of them; and three definitions of `Suggested.lean` have `sorry` in their bodies. There are four small corrections and three format notes, none blocking. Nothing is left for a human to decide.

## R01 (P2) — Layers 0.2, 2.3 and 3.1 plan again what the pinned Tau Ceti already has, and the README cites no Tau Ceti declaration

An implementer following the README would build a second finite-support graded category beside the one in the library, and then (3.2) a comparison equivalence between the two. The README has no `### From Tau Ceti` section, and its scope paragraph says only that Mathlib owns the graded convolution. At the pin:

- `TauCeti.VecTwisted R G c` (`TauCeti/CategoryTheory/GradedObject/VecTwisted.lean`) is defined for a **monoid** `G` and a commutative ring `R`: finitely supported graded modules with finite projective components, monoidal (`VecTwisted.instMonoidalCategory`, closure under unit and convolution in `VecTwisted.objects_isMonoidal`), linear, with `VecTwisted.delta`, scalar endomorphisms (`VecTwisted.bijective_algebraMap_delta`) and `VecTwisted.deltaHom`. For `R = k` and the trivial cocycle this is the `Vec_S^fd` of 0.2.
- `TauCeti.VecTwisted.monoidalAutCharacterEquiv : Aut_⊗(𝟭) ≃* (G →* Rˣ)` (`…/VecTwisted/MonoidalAut.lean`), again for a monoid `G`, is the sentence of 2.3 "Identify its automorphism subgroup with `S →* kˣ`" on the finite-total category.
- `TauCeti.VecTwisted.rigidCategory` and `VecTwisted.rightDual_obj` are the duals `(V*)_g = (V_{g⁻¹})*` of 2.3 for a group.
- `TauCeti.TwistedGradedObject c C` with `TwistedGradedObject.instMonoidalCategory` (`…/Twisted/Basic.lean`) is the all-graded twisted category of 3.1 for a normalized cocycle, and `TauCeti.GradedObject.TwistingCocycle.Gauge`, `Gauge.equivalence` and `Gauge.functorMonoidal` (`…/Twisted/Equivalence.lean`) are its change of cocycle by a normalized 2-cochain. Its coherence equation, `u i j * u (i + j) k * c.ω i j k = d.ω i j k * u j k * u i (j + k)`, is the README's convention: for `d = c · d b` the tensorator is `u = b⁻¹`.
- `CategoryTheory.GradedObject.HasFiniteSupport.mapObj` (`…/FiniteSupport.lean`) is the sentence of 2.1 that the image of a finite support is finite; the same file has the closure of finite support under subobjects, quotients and finite products used in 0.2; `CategoryTheory.GradedObject.totalLaxMonoidal` (`…/Total.lean`) is the lax half of the direct-sum functor of 2.1.

The smallest change: add `### From Tau Ceti` with these names; in 0.2 take `Vec_S^fd` to be `TauCeti.VecTwisted k S` at the trivial cocycle (or state once why another carrier is needed, and what the one comparison is); in 2.3 cite the automorphism classification and the duals and keep as targets only what is new (endomorphisms with zero values, the all-graded category, "dualizable iff unit"); in 3.1 cite `TwistedGradedObject` and `Gauge` for normalized data and keep the unnormalized unitors, the explicit normalizing cochain and the unit scalar `b(1,1)` as the targets. Target 3.2 then compares with a category that is already the same carrier.

## R02 (P2) — The headline theorems are statable at the pins and `Suggested.lean` states none of them

The file is the roadmap's acceptance test, and as it stands a finished roadmap is tested against three statements that follow by unfolding (C03), while six of its definitions (`scalarTensorObject`, `homogeneousLine`, `gradingPushforward`, `cochainDifferential`, `normalizationCochain`, `gaugeTensorScalar`) are used by no statement. Its docstring names no headline as not statable.

Each of these elaborated against the pinned Mathlib, with `sorry` as the only warning:

- with the file's own imports: `IsIso (diagonalNat χ) ↔ ∀ s, χ s ≠ 0` (2.3), and, for `ω` satisfying the cocycle identity of 3.1, `ω g 1 h * cochainDifferential (normalizationCochain ω) g 1 h = 1` (3.1);
- after adding `import Mathlib.Algebra.Category.ModuleCat.Monoidal.Closed` and `import Mathlib.CategoryTheory.Monoidal.Limits.Preserves` and a binder `[DecidableEq S]`, the instance `MonoidalCategory (GradedObject (Additive S) (ModuleCat k))` is found by `inferInstance`, so the classification of 2.2 can be written: for `η : 𝟭 _ ⟶ 𝟭 _` with `[NatTrans.IsMonoidal η]`, `∃! χ : S →* k, η = diagonalNat χ` (with `NatTrans.IsMonoidal (diagonalNat χ)` beside it); and, with `Mathlib.CategoryTheory.Monoidal.Rigid.Basic`, "`δ_s` has a right dual iff `IsUnit s`" (2.3).

State these (and the strong monoidal structure of `gradingPushforward f`, which needs the same instance), and say in the module docstring which remaining headlines are not statable and what each lacks.

## R03 (P2) — Three definitions of `Suggested.lean` have `sorry` in their bodies

`scalarCategory` (the three category laws), `diagonalNat` (naturality) and `degreeZeroCharacter` (`map_one'`, `map_mul'`) are data whose proof fields are `sorry`, so everything stated with them rests on an admitted definition. Each closes in a line; these elaborated at the pin:

    -- scalarCategory, with `@[ext]` not needed:
    id_comp f := by cases f; simp
    comp_id f := by cases f; simp
    assoc f g h := by cases f; cases g; cases h; simp [mul_assoc]
    -- diagonalNat:
    naturality V W f := by funext s; ext v; simp
    -- degreeZeroCharacter:
    map_one' := by simp
    map_mul' a b := by simp only [toAdd_mul, Nat.add_eq_zero_iff]; split_ifs <;> simp_all

## C01 — The EGNO locators are mislabelled in places, two results have none, and no section carries its own

A reader cannot find the source of a given target: the Summary and the reference list cite "Examples 2.3.6, 2.3.8–2.3.10, 2.5.2 and 2.5.6", but 2.3.9 is an Exercise and 2.3.10 a Remark; the normalizing cochain of 3.1 is Remark 2.6.3 (p. 34), which is not cited; "dualizable iff unit" of 2.3 is Example 2.10.14, not cited; and Example 2.5.2 is stated for a homomorphism of groups, so the monoid case of 2.1 is this roadmap's extension and should be said to be.

Put the locator at each claim: 1.1 and 1.2, Example 2.3.6 (p. 27); 2.1, Example 2.5.2 (p. 32); 2.2, Example 2.5.6 (p. 33); 2.3, Example 2.10.14 and Remark 2.6.2 (p. 34); 3.1, Example 2.3.8 and Exercise 2.3.9 (p. 28), equations (2.30)–(2.31) (p. 33) and Remark 2.6.3 (p. 34).

## C02 — Target 2.3 uses PivotalSpherical §8.2, which neither its *Needs:* line nor the supplier contracts list

The last sentence of 2.3 relates the automorphism classification to "the untwisted case of PivotalSpherical §8.2", but the *Needs:* line of 2.3 names no roadmap and `### From PivotalSpherical` lists only §8.1, so the supplier edge is invisible. §8.2 exists on main and states `Aut_⊗(𝟭) ≃* (G →* Rˣ)`. Add "PivotalSpherical §8.2" to the *Needs:* line and one sentence to the contracts. The description's "Both supplier headings, CohomologyOfGroups §6.1 and PivotalSpherical §8.1" would then read "the three supplier sections, CohomologyOfGroups §6.1 and PivotalSpherical §§8.1 and 8.2".

## C03 — Two of the three theorems of `Suggested.lean` hold by unfolding

`diagonalNat_component` closes by `rfl`, and `degreeZeroCharacter_positive` closes by `simp [degreeZeroCharacter, hn.ne']` and mirrors the Check of 2.2; as targets they ask an implementer for nothing. Mark them as sanity checks of the two definitions, or replace them by the statements they stand for (R02).

## C04 — The first target of 0.1 asks for instances the pinned Mathlib already finds

"Supply the actual coproduct-existence and tensor-preservation instances for `ModuleCat k`" reads as work to do, but at the pin `MonoidalCategory (GradedObject (Additive S) (ModuleCat k))` is found by instance search for `S : Type u`, `ModuleCat.{u} k` and `[DecidableEq S]` once `Mathlib.Algebra.Category.ModuleCat.Monoidal.Closed` and `Mathlib.CategoryTheory.Monoidal.Limits.Preserves` are imported. Say that Mathlib provides the monoidal structure under those imports and that decidable equality of `S`, and keep as targets the component formulas and the isomorphisms `δ_s ⊗ δ_t ≅ δ_{st}`. The sentence of 1.1 "not every object is tensor-invertible" would also be exact as "`δ_s` is tensor-invertible iff `s` is a unit", since for a group every object is.

## N01 — Form of `Suggested.lean`

The module docstring does not have the usual form (title "…: target signatures", the list of headlines not statable); `scalarCategory`, `diagonalNat_component` and `degreeZeroCharacter_positive` have no docstring; `homogeneousLine` chooses decidable equality classically inside its body, which will not match the `[DecidableEq S]` instance the monoidal structure takes, so a binder `[DecidableEq S]` would serve better; the file fixes `k S : Type` where the README is universe-general.

## N02 — A library name without its namespace

`CategoryTheory.FullSubcategory` (Needs line of 0.2) is `CategoryTheory.ObjectProperty.FullSubcategory` at the pinned Mathlib.

## N03 — Wording

The Summary names topics; two to four headline theorems with their hypotheses (the classification of 2.2, the criterion of 2.3, the normalization of 3.1) would let a reader stop there. In the Check of 2.2, `δ_1` is the line in additive degree one, while 0.1 writes `δ_1` for the unit line.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Cocycle identity, Conventions and 3.1 | against EGNO (2.18) with `(g1,g2,g3,g4) = (g,h,l,m)` | both sides `ω(gh,l,m)ω(g,h,lm) = ω(g,h,l)ω(g,hl,m)ω(h,l,m)` | agrees | none |
| 3.1 `ω(1,1,1)=1`, `ω(g,1,h)=ω(g,1,1)ω(1,1,h)` | cocycle at `(1,1,1,1)` and `(g,1,1,h)` | `ω(1,1,1)=ω(1,1,1)²`; `ω(1,1,h)ω(g,1,h)ω(g,1,1)=ω(g,1,h)²` | true | none |
| 3.1 unitors `l_g=ω(1,1,g)⁻¹`, `r_g=ω(g,1,1)` | triangle `r_g = l_h·ω(g,1,h)`; `g=1` | `ω(g,1,1)=ω(1,1,h)⁻¹ω(g,1,h)`; `l_1=r_1=1` | true; EGNO Exercise 2.3.9 | none |
| 3.1 `ω' = ω·d b` normalized | `(g,1,h)` | `d b(g,1,h)=b(1,h)/b(g,1)=ω(1,1,h)⁻¹ω(g,1,1)⁻¹`; product `1`; overlap `b(1,1)=1` both ways | true | none |
| 3.1 tensorator `b⁻¹`, unit scalar `b(1,1)` | EGNO (2.31) with `ω₁=ω, ω₂=ω·d b`; left and right unit axioms | `μ=b⁻¹`; `l'_g=l_g·b(1,1)/b(1,g)`, `r'_g=r_g·b(1,1)/b(g,1)`, so `ε=b(1,1)` both sides | true | none |
| Worked example 3, `F₁₀₁`, `C₂` | `c=(2,3,5,7)` | `ω(e,e,a)=3/2`, `l_a=2/3`; `ω(a,e,e)=2/5=r_a`; `ω(a,e,a)=3/5=(2/5)(3/2)` | true | none |
| 2.2 `End_⊗(Id) ≅ (S →* k)` | `S=1`; `S=Multiplicative ℕ`; `S={0,1}`; infinite-dimensional `V_s` | `{1}`; `χ(0)=1, χ(n>0)=0` is a hom; `χ(0)∈{0,1}`; naturality with `δ_s → V` gives scalar | true; EGNO Example 2.5.6 | state in Lean (R02) |
| 2.3 iso iff all `χ(s)≠0`; group case | `G` group: `χ(g)χ(g⁻¹)=1` | nonzero | true | state in Lean (R02) |
| 2.3 `δ_s` dualizable iff `s` unit | bicyclic monoid, `st=1≠ts` | zigzag needs one `t` with `st=1` and `ts=1` | true; EGNO Example 2.10.14 | cite (C01) |
| 2.1 pushforward | `ℤ → C₂`; `S → 1` | degrees `±1` both odd; finite support has finite image; direct-sum functor | true | cite Tau Ceti (R01) |
| 0.2 finite total dimension | `Multiplicative ℕ`, `k` in each degree; `S=1` | components dimension 1, total infinite; `dim(V⊗W)=ΣΣ dim V_a dim W_b` | true | carrier in Tau Ceti (R01) |
| 1.1, 1.2 | `S` noncommutative; `S` a group | interchange needs `A` commutative only; zero map not in `kˣ`; every object invertible for a group | true up to the wording in C04 | C04 |
| 3.2 comparison | `R=k` | finite projective = finite-dimensional; finite support + f.d. = finite total | true | R01 |
| Lean `cochainDifferential`, `normalizationCochain`, `gaugeTensorScalar` | against Conventions and 3.1 | same formula and orientation | agree | used by no theorem (R02) |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.3 | PivotalSpherical §8.2 | yes, on main | yes: `Aut_⊗(𝟭) ≃* (G →* Rˣ)` | not on the Needs line (C02) |
| 3.1 | CohomologyOfGroups §6.1 | yes, on main | yes: normalized cochains and the quasi-isomorphism of the inclusion | additive coefficients; the multiplicative reading is this roadmap's |
| 3.2 | PivotalSpherical §8.1 | yes, on main | yes: normalized twisted category, duals, equivalence for cohomologous cocycles | realised at the pin as `TauCeti.VecTwisted` (R01) |

- Source locators checked against the text: 8 (EGNO Examples 2.3.6, 2.3.8, 2.5.2, 2.5.6, 2.10.14, Exercise 2.3.9, Remarks 2.6.2–2.6.3, Proposition 2.6.1), authors' final version; EGNO line 1751, 1795, 1817, 2019, 2045, 2086, 2105, 2573.
- Library declarations opened at the pin: Mathlib `GradedObject.monoidalCategory`, `tensorObj`, `ιTensorObj`, `tensorObjDesc`, `single`, `map`, `mapObj`, `NatTrans.IsMonoidal`, `ObjectProperty.FullSubcategory`; Tau Ceti `VecTwisted`, `VecTwisted.monoidalAutCharacterEquiv`, `TwistingCocycle`, `Gauge`, `HasFiniteSupport.mapObj`, `totalLaxMonoidal`.
- Cross-roadmap citations resolved: 3 of 3; ConcreteFusionCategories §§0.1–0.2 read for ownership.
- Dependency check: `depcheck: 43 roadmaps, 145 edges, 0 problem(s)`; no change outside the folder.
- Automatic checks: one failed (admitted proof fields in three definitions), real, raised as R03; the targeted build passed.
- Elaboration: `Suggested.lean` elaborates with `sorry` warnings only; the 15 signatures were compared with the README, none lost a binder; one-tactic probes closed 2 of 3 theorems (C03); 4 headline statements written and elaborated in scratch (R02).
- Downstream use: classification of 2.2, 4 clauses: monoidal `Vec_S` → Mathlib `GradedObject.monoidalCategory` (needs `[DecidableEq S]`, not mentioned in the README); monoidal transformation → Mathlib `NatTrans.IsMonoidal`; `S →* k` → Mathlib `MonoidHom`; the bijection → 2.2.
- Downstream use: normalization equivalence of 3.1, 4 clauses: unnormalized twisted category → 3.1; cochain `b` → `normalizationCochain`; strong monoidal equivalence → Mathlib `Functor.Monoidal`; normalized target → `TauCeti.TwistedGradedObject`. Comparison of 3.2, 2 clauses: `Vec_G^fd` → 0.2 or `TauCeti.VecTwisted`; rigid owner → PivotalSpherical §8.1.

Overlap check: read GrCategoriesAndCrossedModules, ConcreteFusionCategories, TensorGroupActionsAndEquivariantization, OcneanuRigidity, PivotalSpherical; normalized `Vec_G^ω` and its cocycle equivalence: PivotalSpherical §8.1 (cited); tensor functors of pointed categories along a group homomorphism: ConcreteFusionCategories §0.2 (twisted, finite, distinct from 2.1); Gr-category skeletal models with normalized cocycles: GrCategoriesAndCrossedModules §1.1 (groupoids, distinct from 1.1 and 3.1); nothing else shared.

Source independence: 9 passages compared with 1 source (EGNO), none shared beyond formulas; largest share EGNO, 7 of 8 locators; contents compared with EGNO §§2.3, 2.5, 2.6, 2.10: independent (Layer 0–1 split Example 2.3.6, Layer 2 draws on 2.5 and 2.10, Layer 3 on 2.3 and 2.6).

Research link: the headline targets are the monoid-graded examples of Etingof–Gelaki–Nikshych–Ostrik 2015 (Examples 2.3.6, 2.5.6, 2.10.14, Remark 2.6.3), the base cases of pointed tensor categories used by PivotalSpherical and ConcreteFusionCategories; rests on the README and EGNO as read.

Scope: mainstream mathematics — Etingof, Gelaki, Nikshych, Ostrik, *Tensor Categories*, American Mathematical Society, 2015, states every headline target (venue read from the authors' final version, which carries the publisher's notice); no source of the pull request's author is cited; the lowest rung is Mathlib's graded-object convolution.

## Not verifiable

- Mac Lane, *Categories for the Working Mathematician*, Chapter VII: cited for background only, no target rests on it; not opened.
- The printed page of EGNO Example 2.10.14 was not read; it is cited above without a page.

## Source issues

- **Misprint** in EGNO at Remark 2.6.3, p. 34: the source says to divide the cocycle by the coboundary of the 2-cochain with the given boundary values; it should be multiply (or invert the cochain), by its own convention (2.31); affects nothing.
- **Misprint** in EGNO at Exercise 2.10.15: the source says the noninvertible transformation was seen in Remark 2.5.6; it should be Example 2.5.6; affects nothing.

## For the human reviewers

- none
