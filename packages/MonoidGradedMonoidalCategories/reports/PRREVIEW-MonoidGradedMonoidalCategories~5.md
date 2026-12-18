# Review of MonoidGradedMonoidalCategories (pull request #6884 at f185ee8)
**Verdict:** accepted

**Summary.** Accepted: no finding. The three findings of the previous review are repaired (the Tau Ceti carrier, automorphisms, duals and gauge changes are now consumed by name; the headline theorems are stated in `Suggested.lean`; no definition has an admitted field), and the mathematics was recomputed: the classification of 2.2, the criteria of 2.3, the unitor, normalization and gauge formulas of 3.1 and the worked example over `F₁₀₁` all hold, and every cited EGNO locator was read in the text. There are six small corrections and three format notes, none blocking. Nothing is left for a human to decide beyond the final approval.

## C01 — The lax direct-sum functor consumed in 2.1 exists only for an index type in the lowest universe

Target 2.1 says to consume `CategoryTheory.GradedObject.totalLaxMonoidal` "for the lax half of the direct-sum functor", but at the pin that declaration is stated for `{I : Type}` with `[HasCoproducts.{0} C]` (`TauCeti/CategoryTheory/GradedObject/Total.lean`), while the roadmap's `S` is a monoid in an arbitrary universe (`k S : Type u` in `Suggested.lean`). An implementer with `S : Type u`, `u > 0`, finds that the citation does not apply. Say in 2.1 that the supplied lax structure covers `S : Type`, and that for general `u` the strong comparison is obtained directly from the pushforward along `S → 1` (which 2.1 already builds) or from a universe-general form of the total functor, as part of this target.

## C02 — The *Needs:* lines of 0.2, 2.1 and 3.1 omit the Tau Ceti declarations their statements consume

Target 0.2 consumes `TauCeti.VecTwisted` and five of its declarations, 2.1 consumes `HasFiniteSupport.mapObj` and `totalLaxMonoidal`, and 3.1 consumes `TauCeti.TwistedGradedObject`, `TauCeti.VecTwisted` and `TwistingCocycle.Gauge` with `Gauge.equivalence` and `Gauge.functorMonoidal`; their *Needs:* lines (lines 81, 137 and 240) list Mathlib and roadmap sections only, whereas the line of 2.3 does list its Tau Ceti inputs. All the names exist at the pin. Add them to the three lines, so that the lines and `### From TauCeti` agree.

## C03 — The cocycle identities of 3.1 use no inverse in `G`, so the group hypothesis is not needed for them

README 3.1 and the eleven cocycle declarations of `Suggested.lean` assume a group `G`. Replacing `[Group G]` by `[Monoid G]` throughout a copy of the file, every one of them (`cocycle_middle_unit` through `normalization_all_units`, with `cochainDifferential` and `normalizationCochain`) still elaborates with its proof unchanged; the only declaration that fails is `diagonalNat_isIso_group`, which needs inverses. The supplier's `TauCeti.GradedObject.TwistingCocycle` is likewise defined over an additive monoid. EGNO states Example 2.3.8 for a group, so the group case is supported as written; but in a roadmap on monoid gradings the scalar identities and the unnormalized unitors would be stated for a monoid at no cost, keeping the group hypothesis for the comparison with the rigid model of 3.2. Either do so, or say in the Conventions that Layer 3 is restricted to groups by choice.

## C04 — Five definitions of `Suggested.lean` are used by no statement

`ScalarObject`, `ScalarHom`, `scalarCategory`, `scalarTensorObject` (Layer 1) and `gaugeTensorScalar` (3.1) occur in no theorem of the file, so as an acceptance test they test nothing: nothing about `C_S(A)` or the tensorator `b⁻¹` is stated. Either state the result they are for (for 1.1, that `scalarTensorObject` extends to a monoidal structure with identity associator, or the tensor-invertibility criterion "`δ_s` invertible iff `s` is a unit"), or leave them to the README, where 1.1 and 3.1 already describe them.

## C05 — The dualizability criterion for a single line is this roadmap's refinement of EGNO Example 2.10.14

The source line of 2.3 cites Example 2.10.14 for "`δ_s` has a left and right dual iff `s` is a unit". The example states the category-level fact (the graded category is rigid iff the monoid is a group, with `δ_g* = δ_{g⁻¹}`), not the object-level criterion. The criterion is true (in the zigzag for `δ_s` the coevaluation lands in the summands `Y_t` with `st = 1` and the evaluation is nonzero only where `ts = 1`, so one `t` is a two-sided inverse), so only the attribution needs a clause, as 2.1 already has for the monoid pushforward: "Example 2.10.14 for the group case; the criterion for one degree is an extension here."

## C06 — The description does not say that the pull request adds a new roadmap, nor name its roadmap suppliers

The description reads as a progress report on proofs. A reader should learn from it that the pull request adds the folder `TauCetiRoadmap/MonoidGradedMonoidalCategories/` as a new roadmap (README, `Suggested.lean`, `metadata.toml`, nothing outside the folder) and that it consumes CohomologyOfGroups §6.1 and PivotalSpherical §§8.1 and 8.2, both on main. One sentence saying so would do; the title says "tensor categories" where the roadmap is titled "monoidal categories".

## N01 — Status narrative in the README and the module docstring

Three passages narrate the state of the proofs rather than state mathematics: in 2.2 "The first now has a completed native proof … remains a target" (lines 142–145); the paragraph after the Check of 2.2, "`diagonalNat_isIso_iff` is now proved … Three admitted … signatures remain" (lines 167–174), which moreover concerns 2.3 and stands in 2.2; and the first paragraph of 3.1 (lines 207–213), which repeats the last sentence. The module docstring has the same register ("have complete proofs", "remaining admitted forms"). A timeless form: name the acceptance statements at each target and drop "now", "completed" and "remain".

## N02 — Typography

Missing spaces in "equations(2.30)–(2.31)" and "scalar1" (3.1), in the reference list ("Examples2.3.6,2.3.8,…", "Exercise2.3.9", "Remark2.3.10", "Remarks2.6.2–2.6.3") and in the docstring ("README3.1"); in 3.1 the sentence "For a group `G` … satisfying `…`, Consume `TauCeti.TwistedGradedObject` …" (lines 216–220) runs two sentences together; the Summary's fourth sentence is one long line with `S→*k` outside a code span.

## N03 — Targets 0.2 and 3.2 carry no source line

Every other target opens with its EGNO locator. For 0.2 the finite-dimensional graded category is in Example 2.3.6, p. 27; for 3.2 the normalized twisted category and its dependence on the cohomology class are Example 2.3.8, p. 28, and Proposition 2.6.1, p. 33.

## Verified sound

Previous findings at this head: R01 repaired ("Consume `TauCeti.VecTwisted k S` at the trivial normalized cocycle", `### From TauCeti` lists every declaration, all found at the pin); R02 repaired (`monoidalNat_character`, `diagonalNat_isIso_iff`, `homogeneousLine_hasRightDual_iff`, `gradingPushforward_monoidal`, `normalization_all_units` are in the file; the docstring names the unnormalized category as not asserted); R03 repaired (no admitted field; `scalarCategory`, `diagonalNat`, `degreeZeroCharacter` have proved laws). C01–C04 and N01–N03 of that review are applied (locators at each claim; PivotalSpherical §8.2 on the *Needs:* line of 2.3; sanity checks marked; the Mathlib instance of 0.1 described as native; `CategoryTheory.ObjectProperty.FullSubcategory`).

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.1 convolution, unit, `δ_s ⊗ δ_t ≅ δ_{st}` | `S` noncommutative; `S = 1` | `(δ_s⊗δ_t)_u = k` iff `u = st`, order kept; unit `k` in degree `1`; EGNO (2.17) | true | none |
| 0.2 finite total dimension | `Multiplicative ℕ`, `k` in each degree; `S = 1` | components of dimension 1, total infinite; `VecTwisted.objects` = finite support ∧ finite projective components, over a field = finite total | true | *Needs:* line (C02) |
| 1.1 `C_S(A)` | `S` noncommutative; `S` a group; `S = ℕ` | interchange needs `A` commutative only; `δ_s⊗δ_t = δ_1` iff `st = 1`, and `δ_t⊗δ_s` iff `ts = 1`: invertible iff unit; EGNO 2.3.6 takes a monoid and `A` multiplicative | true | unused Lean definitions (C04) |
| 1.2 comparison with graded lines | zero endomorphism of `δ_s` | `0 ∉ kˣ`: faithful, not full; invertible maps `δ_s → δ_t` exist iff `s = t`, forming `kˣ` | true; EGNO 2.3.6 | none |
| 2.1 pushforward, `gradingPushforward_monoidal` | `ℤ → C₂`; `S → 1`; unit | `±1 ↦` odd; `(f_!𝟙)_t = ⊕_{f(s)=t} 𝟙_s = k` iff `t = 1`; `(f_!V⊗f_!W)_t ≅ ⊕_{f(sr)=t} V_s⊗W_r`; Lean at module universe `u` | true; EGNO 2.5.2 (groups) | C01 |
| 2.2 `End_⊗(Id) ≅ (S →* k)`, `monoidalNat_character` | `S = 1`; `Multiplicative ℕ`; module universe | `χ = 1` forces `η = id`; `χ(0)=1, χ(n>0)=0` multiplicative since `m+n=0` iff both `0`; Lean fixes modules in `Type u`, so `δ_s` exists and `χ` is unique | true; EGNO 2.5.6 | none |
| `diagonalNat_monoidal`, `diagonalNat_mul` | unit and tensor axioms | proved in file; axioms `propext`, `Classical.choice`, `Quot.sound` only | true | none |
| 2.3 iso iff all `χ(s) ≠ 0`; group case | constant object `ULift k`; `G` group | `χ(s)=0` kills a nonzero vector; `χ(g)χ(g⁻¹)=1`; proved in file at module universe `max u v` | true; EGNO 2.6.2 | none |
| 2.3 `δ_s` dualizable iff `s` unit, `homogeneousLine_hasRightDual_iff` | `ℕ`, degree one; bicyclic monoid `st = 1 ≠ ts` | coevaluation in `Y_t`, `st=1`; evaluation nonzero only for `ts=1`; zigzag needs both | true | attribution (C05) |
| 3.1 cocycle identity and `d b` | against EGNO (2.18), (2.31) | same identity; `d₃μ = μ(h,l)μ(g,hl)/(μ(gh,l)μ(g,h))` on both sides | agrees | none |
| 3.1 `ω(1,1,1)=1`, `ω(g,1,h)=ω(g,1,1)ω(1,1,h)`, unitors | cocycle at `(1,1,1,1)`, `(g,1,1,h)`; triangle | `ω(1,1,1)²·ω = ω(1,1,1)²`; `l_g=ω(1,1,g)⁻¹`, `r_g=ω(g,1,1)`; EGNO Exercise 2.3.9 | true | holds for monoids (C03) |
| 3.1 `ω·d b` normalized, `normalization_all_units` | slots `(1,g,h)`, `(g,1,h)`, `(g,h,1)` | `d b(1,g,h)=ω(1,1,g)/ω(1,1,gh)`; `d b(g,1,h)=ω(1,1,h)⁻¹ω(g,1,1)⁻¹`; `d b(g,h,1)=ω(h,1,1)/ω(gh,1,1)`; each product `1` | true | none |
| 3.1 tensorator `b⁻¹`, unit scalar `b(1,1)` | hexagon; left and right unit axioms | `μ(g,h)μ(gh,l)ω = ω'μ(h,l)μ(g,hl)` gives `ω' = ω/dμ`, so `μ=b⁻¹`; `l'_g = l_g·e/b(1,g)` and `r'_g = r_g·e/b(g,1)` give `e=b(1,1)`; explicit `b(1,1)=1` | true; matches `Gauge.coherence` at the pin | none |
| Worked example 3 | `F₁₀₁`, `C₂`, `c=(2,3,5,7)` | `ω(e,e,a)=3/2`, `l_a=2/3`; `r_a=ω(a,e,e)=2/5`; `ω(a,e,a)=3/5=(2/5)(3/2)`; identity unitors would need `3/5=1` | true | none |
| 3.2 comparison | `R = k` | finite projective = finite-dimensional; same carrier `VecTwisted k G c` | true | source line (N03) |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.3 | PivotalSpherical §8.2 | yes, on main | yes: `Aut_⊗(𝟭) ≃* (G →* Rˣ)` | realised at the pin as `TauCeti.VecTwisted.monoidalAutCharacterEquiv` |
| 3.1 | CohomologyOfGroups §6.1 | yes, on main | yes: normalized cochains, inclusion a natural quasi-isomorphism | additive coefficients; the multiplicative reading with trivial action is stated in the contract |
| 3.2 | PivotalSpherical §8.1 | yes, on main | yes: `VecTwisted R G ω`, duals, equivalence for cohomologous cocycles | none |

- Source locators checked against the text: 11 (EGNO Examples 2.3.6, 2.3.8, 2.5.2, 2.5.6, 2.10.14, Exercise 2.3.9, Remarks 2.6.2 and 2.6.3, Proposition 2.6.1, equations (2.30) and (2.31)); EGNO line 1751, 1795, 1817, 2019, 2045, 2058, 2064, 2086, 2098, 2105, 2573; printed pages 27, 28, 32, 33, 34 read from the running heads.
- Library declarations opened at the pin: Tau Ceti `VecTwisted`, `VecTwisted.objects`, `objects_isMonoidal`, `instMonoidalCategory`, `delta`, `deltaHom`, `bijective_algebraMap_delta`, `rightDual_obj`, `rigidCategory`, `monoidalAutCharacterEquiv`, `TwistedGradedObject`, `TwistingCocycle`, `Gauge`, `Gauge.equivalence`, `Gauge.functorMonoidal`, `HasFiniteSupport.mapObj` and the closure instances for subobjects, quotients and finite products, `totalLaxMonoidal`; Mathlib `GradedObject.map`, `mapObj`, `single`, `Monoidal.tensorObj`, `ιTensorObj`, `tensorObjDesc`, `Core`, `HasRightDual`.
- Cross-roadmap citations resolved: 3 of 3, on main.
- Dependency check: `depcheck: 45 roadmaps, 151 edges, 0 problem(s)`; no change outside the folder.
- Automatic checks: all passed; none set aside.
- Elaboration: `Suggested.lean` elaborates with three `sorry` warnings only (`monoidalNat_character`, `homogeneousLine_hasRightDual_iff`, `gradingPushforward_monoidal`); the 34 signatures were printed with universes and compared with the README, none lost a binder; one-tactic probes (`simp`, instance search) closed none of the three; the proved theorems depend on the three standard axioms only.
- Downstream use: classification of 2.2, 4 clauses: monoidal all-graded category → Mathlib instance, `monoidGradedMonoidal`; monoidal transformation → Mathlib `NatTrans.IsMonoidal`; `S →* k` → Mathlib `MonoidHom`; bijection and multiplicativity → `monoidalNat_character`, `diagonalNat_monoidal`, `diagonalNat_mul`.
- Downstream use: normalization of 3.1, 4 clauses: cocycle → hypothesis `hω`; cochain `b` → `normalizationCochain`; normalized target → `normalization_all_units`, `cochain_change_preserves_cocycle`, then `TauCeti.GradedObject.TwistingCocycle`; unnormalized monoidal category and its equivalence → target 3.1 (a construction, named in the docstring as not asserted). Comparison of 3.2, 2 clauses: finite-total carrier → `TauCeti.VecTwisted`; rigid structure → PivotalSpherical §8.1.

Overlap check: read GrCategoriesAndCrossedModules, ConcreteFusionCategories, PresentationsOfMonoidalCategories, OcneanuRigidity, PivotalSpherical; normalized `Vec_G^ω`, its duals and cocycle equivalence: PivotalSpherical §8.1 (cited); skeletal models of Gr-categories with a coefficient action and normalized cocycle: GrCategoriesAndCrossedModules §1.1 (groups and groupoids; 1.1 here is the monoid, trivial-action, cocycle-free case and the scope paragraph excludes coefficient actions); nothing else shared.

Source independence: 11 passages compared with 1 source (EGNO), none shared beyond formulas; largest share EGNO, 11 of 11 locators; contents compared with EGNO §§2.3, 2.5, 2.6, 2.10: independent (Layers 0 and 1 both draw on Example 2.3.6, Layer 2 on §§2.5, 2.6 and 2.10, Layer 3 returns to §2.3 and §2.6).

Research link: the headline targets are the monoid-graded examples of Etingof–Gelaki–Nikshych–Ostrik 2015 (Examples 2.3.6, 2.5.6, 2.10.14, Remark 2.6.3), the base cases of the pointed tensor categories that PivotalSpherical and ConcreteFusionCategories build on; rests on the README and on EGNO as read.

Scope: mainstream mathematics — Etingof, Gelaki, Nikshych, Ostrik, *Tensor Categories*, American Mathematical Society, 2015, states every headline target; venue read from the authors' final version, which carries the publisher's notice on each page; no source of the pull request's author is cited; the lowest rung is Mathlib's graded-object convolution.

## Not verifiable

- Mac Lane, *Categories for the Working Mathematician*, Chapter VII: cited for background only, no target rests on it; not opened.
- The printed page of EGNO Example 2.10.14 was not read from a running head; the README cites it without a page.

## Source issues

- **Misprint** in EGNO at Remark 2.6.3, p. 34: the source says to divide the cocycle by the coboundary of the 2-cochain with the given boundary values; it should be multiply (or invert the cochain), by the convention of its own (2.31); affects nothing.
- **Misprint** in EGNO at Exercise 2.10.15: the source says the noninvertible transformation was seen in Remark 2.5.6; it should be Example 2.5.6; affects nothing.

## For the human reviewers

- none
