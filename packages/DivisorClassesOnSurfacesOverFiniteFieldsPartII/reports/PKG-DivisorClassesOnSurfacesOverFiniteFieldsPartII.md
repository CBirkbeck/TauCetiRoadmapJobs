# PKG-DivisorClassesOnSurfacesOverFiniteFieldsPartII: package report

Package of `DivisorClassesOnSurfacesOverFiniteFieldsPartII` from its accepted design (review of dc5355a,
accepted, 0 findings, six small corrections C01–C06, six notes N01–N06 and one question), written against
content main 23bfa2a (the four supplier READMEs are identical at 61c175f, the head the open-roadmap index
read at the end), Mathlib 9a422c5 and Tau Ceti f98bd9c (the pins), and DivisorClassesOnSurfacesOverFiniteFields
at its open head 6ef3960.

Deliverables: `packages/DivisorClassesOnSurfacesOverFiniteFieldsPartII/README.md`, `Suggested.lean`,
`metadata.toml` (`topic = "math.AG"`, `core = true`, as the algebraic-geometry roadmaps on main), `sources.toml`,
`additions.json` with four records, and four units under `additions/` (one with declarations).
`design/plan.json` is unchanged: no `gaps` entry turned out to be stated already.

## Headline theorems

| Headline (README) | Status | Lean name |
|---|---|---|
| §2.3 representability by the identity component of the Picard scheme, projective and geometrically connected | stated | `exists_represents` |
| §2.4 (a) `Lie(D) ≅ H¹(X, O_X)` `k`-linearly, for every variety with a rational point and every representing group | stated (an injective additive map from `H¹` onto the kernel of `reduction`, compatible with `lieScalar`) | `exists_lieEquiv_cohomology_one` |
| §2.4 (b) naturality of that isomorphism in pointed maps | not statable at the pins: it needs a canonical form of the isomorphism (the comparison map from the units sequence of `X[ε]`, the route of §2.4 and a construction the library lacks) and an identification of the cohomology of `u^* O_X` with that of `O_Y`; an existential isomorphism per pair would not express it | — |
| §2.5 (c′) divisibility of degree-zero classes on a curve over an algebraically closed field ((c) is its case `n ≠ 0` in `k`) | stated | `exists_zpow_eq_of_eulerDegree_eq_zero` |
| §3.6 (a) abelian quotient and projectivity of a proper geometrically connected commutative group scheme | stated | `exists_abelianQuotient` |
| §3.6 (b) splitting of a finite homomorphism up to `n ≠ 0` | stated | `exists_comp_eq_zpow_of_isFinite` |
| §3.8 (b) the Picard variety controls torsion | stated | `exists_picVar` |
| §3.9 (a) finite pointed curve sections over every field (§3.7: infinite `k`) | stated | `exists_pointedCurve_finite` |
| §3.9 (b) Jacobian retracts over every field (§3.8 (a), Part III's input: infinite `k`) | stated | `exists_jacobianRetract` |
| §3.9 (c) projectors over every field (§3.8 (c): infinite `k`) | stated | `exists_picProjector` |

The definitions the statements need, all with real bodies: `pointOver`, `transport`, `baseChangeEndo`,
`dualNumberPoint`, `reduction`, `lieScalar` (§1.1) and `IsAlgebraicallyTrivial`, `IsNeutral`, `IsBased`,
`IsPrimitive`, `Represents` (§1.2). The infinite-field statements §§3.7, 3.8 (a), 3.8 (c) are cases of the
stated §3.9 forms and are not restated (they would differ by `[Infinite k]` alone). The three §3.8/§3.9
statements were compared with the formal library's classes PicVar, JacobianRetract and PicProjector
(OAI26lib, PicardSchemes/ProjectSpec.lean, extraction lines 35–74): same hypotheses and quantifier order;
the library's `n : ℕ` with `n ≠ 0` is our nonzero integer, and its `Order.krullDim C.X = 1` is our
`topologicalKrullDim C.left = 1`.

## Elaboration

`lake env lean packages/DivisorClassesOnSurfacesOverFiniteFieldsPartII/Suggested.lean` from the content
checkout: exit 0, exactly 9 warnings `declaration uses 'sorry'` (the nine theorems), no other message. No
`set_option`, no sorry'd data, no `#eval`/`#print`.

- **`#check @name`.** All 20 declarations were printed from one scratch copy and compared with the README:
  every hypothesis is in the declaration's own signature (no `variable` block is used); the instances an
  existential binds (`GrpObj D`, `IsCommMonObj D` in §2.3; `GrpObj E` in §3.9 (a)) are the only instances
  available to `Represents` and `IsMonHom` in the body. One change followed: §3.8 (b)'s torsion clause needed
  the type of `L` written out.
- **Imports.** `#min_imports` suggested `Mathlib.RingTheory.WittVector.IsPoly`,
  `Mathlib.Combinatorics.Quiver.ReflQuiver` and `Std.Internal.Order.Automation` (another package). The header
  was written by hand instead: `Mathlib.Algebra.DualNumber`, `Mathlib.AlgebraicGeometry.Geometrically.Connected`,
  `Mathlib.AlgebraicGeometry.Morphisms.UniversallyInjective`, `Mathlib.FieldTheory.IsAlgClosed.Basic` and the
  Tau Ceti modules `AbelianVariety.Basic`, `Cohomology.Module.Base`, `LineBundle.Degree`,
  `LineBundle.Functoriality`, `Morphisms.Projective`; the file elaborates with it as above.
- **Carriers chosen.** `H¹(X, O_X)` is Tau Ceti's cohomology of `(InvertibleSheaf.trivial X.left).obj`, the
  structure sheaf as the trivial line bundle (the form LineBundle/Degree.lean uses), whose `k`-module
  structure comes from `X.hom` through Mathlib's `OverClass.fromOver`; `SheafOfModules.unit` does not find
  that instance.
- **Addition with declarations.** GroupSchemesOverABase's `Suggested.lean` with the unit applied (by the
  worker's `apply_package`) elaborates with 26 `sorry` warnings against 25 on main, no other message.

## Supplier additions

| Slug | Supplier, layer | Id | Lean |
|---|---|---|---|
| picard-variety-properness-one-family | AlgebraicModuliForArithmeticGeometryPartII, Layer 2 | §2.13 | none (the layer's sections on the identity component, such as §2.5, carry no signature: no identity component of the represented Picard sheaf at the pins) |
| frobenius-image-abelian-quotient | GroupSchemesOverABase, Layer 4 | §4.10 | `TauCetiRoadmap.GroupSchemesOverABase.exists_abelianQuotient_of_isProper` (clause (ii)) |
| pointed-curve-sections-finite-restriction | NeronModelsAndSemistableAbelianVarieties, Layer 3 | §3.15 | none (Layer 3 of that roadmap states no signature; its `Suggested.lean` names the Picard carriers as missing) |
| pointed-bertini-finite-fields | SchemeAndStackFoundations, Layer 4 | §4.26 | none (§4.13, which it extends, has "no declaration of this subsection") |

Each id is the next free one at the end of its layer on main (§2.12, §4.9, §3.14 and §4.25 end the layers;
no sentence names 2.13, 4.10, 3.15 or 4.26 as unused). `additions.package_problems` (worker interpreter):
`problems: 0`, and `apply_package` keeps every id. Ids two open pull requests also add (N06): GroupSchemesOverABase
4.10 is also added at the head that adds TwistedBundlesAndHermitianPencils; SchemeAndStackFoundations 4.26 is
also added at the heads that add ResolutionInPositiveCharacteristic, TwistedBundlesAndHermitianPencilsPartII
and one more; the second to merge renumbers its addition and its citations.

Each unit is written in its supplier's form: a `###` heading with the id, the statement, the route, the
needs line in the supplier's own label and placement (inline for GroupSchemesOverABase and
NeronModelsAndSemistableAbelianVarieties, a paragraph for the other two), and `**Checks.**`; no record line.
Sources in units use only locators this README gives (KLE05 Theorem 5.4, Remark 5.6, Exercise 5.7,
Definition 5.9, Proposition 5.10; Brion Lemma 2.9.1, Proposition 2.9.2, Theorem 5.2.2; Poonen Theorems 1.1,
1.2, 3.1, Lemmas 2.2, 2.4, 2.6) or the supplier gives (Milne, *Algebraic groups*, Proposition 1.26 (a), in
GroupSchemesOverABase §4.5). The units' reference-list entries (Brion in GroupSchemesOverABase, Poonen in
SchemeAndStackFoundations) and Dependencies lines are not part of a package unit; the port adds them if
wanted.

**Simulation of the port.** In a scratch clone of content at 23bfa2a with the four units applied and this
folder added: the section check with exact new ids on the *Needs:* lines gives `0 finding(s)`; the full gate
on this roadmap gives every counter 0 and `OK`; the supplier gates give `depcheck=0` once the clone's stale
`origin/main` is pointed at the real main (otherwise a false `UPWARD … -> PurityForFlatCohomology`), the
`outside-folder=3` of each being the other simulated folders.

## The accepted review's notes, applied

- **C01** (GAB01 locator): Scope, References and the manifest now cite Gabber's embedding theorem "as reported
  in POO04, Remark 2 after Theorem 3.7, p. 11", with no corollary number (POO04 line 573–575: Remark 2 cites
  [Gab01] with no number; Corollary 1.6 is cited on p. 1 for another statement).
- **C02** (unit for NeronModelsAndSemistableAbelianVarieties needs SchemeAndStackFoundations §4.27 of an open
  head): the unit takes geometric connectedness from `H¹(X, L^(−n)) = 0`, which makes `H⁰(O_X) → H⁰(O_Y)` onto,
  `H⁰(Y, O_Y) = F`, also after base change; §4.27 is cited nowhere, and the overlap report's "only an open
  revision defines SchemeAndStackFoundations §4.27" no longer applies.
- **C03**: the provenance bullet reads "the first with a closed term … given the classes Picard, DualTheory and
  IsogenyTheory, the second with one given the class Picard".
- **C04**: §2.4 says the dimensions agree for every such `X`, both read as `0` when infinite, with the
  convention added under Conventions; KLE05 Theorem 5.11 is kept as the classical case.
- **C05**: provenance has a §1.1 bullet (MixedTate/AV/Lie.lean, StatementComparison, ToposInterop/SheafCohomology.lean);
  OAI26lib's `cited_for` has `1.1`.
- **C06**: "over an infinite field" added to the closing sentence on MILJV Theorem 10.1.
- **N01**: Mathlib names carry their namespaces (`AlgebraicGeometry.…`, `CategoryTheory.GrpObj`), and the
  product statement is attributed to the instance beside `GeometricallyConnected.connectedSpace`.
- **N02**: the contracts list the new sections by id and title; positions are no longer described.
- **N03**: "the statement-file forms of DivisorClassesOnSurfacesOverFiniteFields Layer 10" at first use.
- **N04**: the elliptic Check of §3.8 uses `E₀`; the GroupSchemesOverABase unit writes "the `k`-subalgebra of `A`
  generated by the `pⁿ`-th powers of its elements" and keeps `G^(pⁿ)` for the twist alone.
- **N05**: `plan.json` lists §3.7 under the Bertini unit's `neededBy`, and §3.7 reaches it only through
  NeronModelsAndSemistableAbelianVarieties §3.15. The plan is read-only here; the README's needs list what
  §3.7's route uses. Likewise the plan's prerequisites of §3.6 still name ModularCurves §0.10 and
  AlgebraicModuliForArithmeticGeometry §1.4, which the route no longer uses directly (next point; §1.4 is
  used inside GroupSchemesOverABase §4.10).
- **N06**: see the table of additions.
- **Question (ModularCurves §0.10 for a proper `G`)**: answered by changing the route of §3.6 (b). Every
  isogeny the route inverts lands on an abelian variety; GroupSchemesOverABase §4.9 factors it as the
  faithfully flat quotient `G → G/N` of §4.1 followed by a closed immersion, an isomorphism onto the reduced
  target; `m·1_G` factors through the categorical quotient (GroupSchemesOverABase §4.1, SchemeAndStackFoundations
  §1.17), `N` being killed by its rank (ModularCurves §0.2). ModularCurves §0.10 is no longer cited.

## Needs lines and the section check

The *Needs:* lines cite the new sections by their layers (`AlgebraicModuliForArithmeticGeometryPartII Layer 2`,
`GroupSchemesOverABase Layer 4`, `NeronModelsAndSemistableAbelianVarieties Layer 3`,
`SchemeAndStackFoundations Layer 4`); the Dependencies paragraphs, routes, Scope and contracts carry the exact
ids §2.13, §4.10, §3.15 and §4.26. With the exact ids on the *Needs:* lines the section check gives 9
`UNRESOLVED … not in the README` lines against main (the units are not applied there) and 0 against the
simulated port.

```
$ tauceti-roadmap … gate --depcheck packages/DivisorClassesOnSurfacesOverFiniteFieldsPartII/README.md --name DivisorClassesOnSurfacesOverFiniteFieldsPartII --order merge-order/ORDER.txt --movable --content content
depcheck: 112 roadmaps, 513 edges, 0 problem(s)

$ tauceti-roadmap … gate --sections packages/DivisorClassesOnSurfacesOverFiniteFieldsPartII/README.md --name DivisorClassesOnSurfacesOverFiniteFieldsPartII --content content
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFields (#8015 at 6ef3960)
sections: 0 finding(s) against 23bfa2adb9a6 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD, CYCLE, UNRESOLVED or HELD line. `roadmaps resolve` lists AlgebraicModuliForArithmeticGeometryPartII
§2.13 and NeronModelsAndSemistableAbelianVarieties §3.15 as found nowhere: the new sections (it lists one id per
roadmap; GroupSchemesOverABase 4.10 and SchemeAndStackFoundations 4.26 exist at other heads under other
subjects). Every backticked Mathlib and Tau Ceti name of the README and the units was found at the pins by a
scratch index of the pinned sources (resolve does not check them on this host); the other backticked names are
the suppliers' own planned names, each found in the cited section (`sectionPicardSplit`, `picard_infinitesimal_lifting`,
`smooth_of_charZero`, `exists_flat_closedImmersion_factorization`, `surjectiveHom_flat`, `JacobianIsogenyFactor`,
`field_extension_descent`, `unramified_criteria`, `hilbert90`, `ample_serre_vanishing`, `picard_excision_sequence`,
`bertini_smoothness`).

## Duplication sweep and ownership

By object, over main, the 481 open heads (`roadmaps grep`) and the pins: "Taylor condition", "Poonen",
"Pic⁰ … proper", "abelian quotient", "image of … Frobenius", "through a rational point", "Jacobian retract".

- LefschetzPencilsAndVanishingCycles §3.10 (main) quotes a special case of Poonen's Theorem 1.2 (a section of a
  surface over a finite field avoiding one closed point), "taken from the source and not derived". It is not the
  pointed form (through `x`, smooth there) nor the general theorem, so SchemeAndStackFoundations §4.26 stays.
- AbelianSchemesAndArithmeticModuli (main, line 882) has properness of `Pic⁰` for abelian schemes only;
  JacobianChallengePartII §1.1 for families of curves only; §2.13 is the general smooth proper case.
- GeometricSatakeAndFusion §4.9 has the Frobenius image over an algebraically closed field only (cited in Scope);
  GroupSchemesOverABase §4.10 is every field of characteristic `p`.
- The Picard scheme, its torsion component, identity components, rigidification and the Jacobian are cited
  (AlgebraicModuliForArithmeticGeometryPartII §§2.1, 2.2, 2.5; GroupSchemesOverABase §4.6;
  AlgebraicModuliForArithmeticGeometry §7.6.1a; JacobianChallenge Layers D–E), as in the design.

Removals: none beyond the design's (no statement of this README is stated elsewhere). The contracts no longer
list ModularCurves §0.10, AlgebraicModuliForArithmeticGeometry §1.4, FunctorOfPoints §6.2,
PurityForFlatCohomology §7.4, JacobianChallengePartII §4.1 and SchemeAndStackFoundations §§0.23, 0.29, 2.20, 3.4,
4.12, 4.13: this README's routes no longer use them directly; the units that do cite them on their own needs
lines. Ownership: the representing predicate, the point-level retracts and the tangent-space statement for an
arbitrary representing group are owned here (no other roadmap defines them, by the searches above).

## Notions moved down from later roadmaps

None.

## What the README could not support

Nothing: every target of the design stays, with its Checks. The design's citation of SchemeAndStackFoundations
§4.27 (an open head's section) is replaced by the argument the same route gives (C02).

## Adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| `IsAlgebraicallyTrivial` | `L = 1` with `T = Spec K`; `O(1)` on `ℙ¹` | `T` the unit, `s = t = id`, both restrictions `1`; a connecting family keeps the degree of its fibres, `1 ≠ 0` | trivial class passes, `O(1)` fails | none |
| `IsNeutral` vs neutrality at rational points only | `T` with no rational point (`Spec` of a quadratic extension) | the condition runs over all `Spec K → T`, `K` algebraically closed, so it is not vacuous there | geometric points as filed | none |
| `IsBased` | `X = ℙ¹ = T`, `pr₂^*O(1)` and `pr₁^*O(1)` | section `τ ↦ (x, τ)` pulls back `O(1)` and `O`: the first not based, the second based | as the Checks of §1.2 | none |
| `IsPrimitive` | `E` with `O(Δ − {O}×E − E×{O})`, law with origin `O′` | at `(O′, O′)`: `P|_(X×{O′}) = 2·P|_(X×{O′})` forces `[O′] − [O] = 0`, false | the moved law fails | none |
| `Represents` | `X = Spec k`, `D = Spec k`, `P = 1` | `𝟙_ ⊗ T ≅ T` so based ⇒ `L = 1`; `T ⟶ 𝟙_` unique | holds | none |
| `transport`, `baseChangeEndo` (direction) | elliptic `E`, `P = (x₀, y₀)`, `σ` | `a ∘ Spec σ` has coordinates `(σx₀, σy₀)`; `id × Spec σ` pulls `(x − x₀, y − y₀)` back to `(x − σx₀, y − σy₀)` | same direction, evaluation equivariant | none |
| `reduction`, `lieScalar` | `𝔾_m`, `t ↦ 1 + bε` | composite with `ε ↦ aε` is `t ↦ 1 + abε`; reduction `t ↦ 1` | scalar multiplies `b` by `a`, kernel is `{1 + bε}` | none |
| `exists_represents` (§2.3) | `Spec k`; `ℙ¹`; elliptic; Enriques char. 2 | `D = Spec k`; `G = ∐_ℤ Spec k`, `D = Spec k`; `D ≅ X`; `D = μ₂`, projective, not reduced | holds; no smoothness claimed | none |
| `exists_lieEquiv_cohomology_one` (§2.4 (a)) | `X = Spec k`; elliptic; `E₁ × E₂`; nodal cubic | `H¹ = 0`, `D(k[ε])` a point, `φ` trivial and injective; `1 = 1`; `2 = 2`; `D = 𝔾_m`, `Lie = k`, `h¹ = 1` | holds without smoothness of `X` | Check added (nodal cubic) |
| §2.4, dimensions for every `X` (C04) | `X` with `H¹` infinite-dimensional | both sides read as `0` (`Module.finrank`) | the convention is now stated | Conventions |
| `exists_zpow_eq_of_eulerDegree_eq_zero` (§2.5 (c′)) | `n = 0`; elliptic `n = 2`; supersingular `n = p` | `n = 0` excluded (`M^0 = 1 ≠ L` in general); `M = O([Q] − [O])`, `2Q = P`; `[p]` surjective on `k̄`-points though `E[p](k̄) = 0` | holds for every `n ≠ 0` | none |
| `exists_abelianQuotient` (§3.6 (a)) | `μ_p`/`𝔽_p`; `α_p × E`; char. 0 | `Q = 0`, structure map finite flat surjective universally injective; `Q = E`; `q = id` | holds | none |
| `exists_comp_eq_zpow_of_isFinite` (§3.6 (b)) | `D = μ_p`, `A = Spec 𝔽_p`; `D = A = Spec k`; projection `E×E → E` | only `r` is the unit, `f ≫ r = 1 = 𝟙^n` iff `p ∣ n`; `n = 1`; `r ∘ pr₁` kills `{0} × E` | `n = 1` impossible in general; finiteness needed | Check added (`n = 1` not always possible) |
| §3.6 (b) route (new) | `h = q_D : D → Q` | `ker h` finite, killed by rank `m` (ModularCurves §0.2); `h` = (`D → D/N`, faithfully flat) then a closed immersion onto reduced `Q`, an isomorphism; `m·1_D` invariant under `N`, so `= e ∘ h`; `h∘e∘h = m·1_Q∘h`, `h` epi | quasi-inverse exists without affineness | route changed (review question) |
| §3.6 (b) arithmetic | `r = e∘s∘q_A∘(m·1_A)` | `q_A∘f∘(m·1_D) = q_A∘f∘e∘q_D = φ∘q_D`; `r∘f = e∘s∘φ∘q_D = n′m·1_D` | `n = n′m ≠ 0` | none |
| `exists_picVar` (§3.8 (b)) | `X = Spec k`; Enriques char. ≠ 2 | `A = 0`, `Pic X′ = 0`; `Pic⁰ = 0`, `Pic^τ = ℤ/2`, `2K_Y = 0` in the image `{0}`, `K_Y` not | `n = 2` needed | none |
| `exists_pointedCurve_finite` (§3.9 (a)) | `dim X = 0, 1`; `E₁×{0} ⊂ E₁×E₂` | `C = ℙ¹`, `E = Spec k`; `C = X`, `g` iso; `u^*: k² → k`, `g` the projection, not finite | injectivity on `H¹` is what is used | none |
| `exists_jacobianRetract` (§3.9 (b)) | `A = 0`; `A = E₀` | `C = ℙ¹`, `n = 1`, `g (f a) = a¹`; `C = E₀^∨`, `g₀` iso, `n = 1` | holds | none |
| `exists_picProjector` (§3.9 (c)) | torsion `L`, `m·L = ev_P(d)` | `u′^*(m·L) = ev_Q(g₀ d)`; `f(u′^*L) = m·ev_P(r(ret(u′^*L))) = ev_P(r(g₀ d)) = n₁m·L` | holds with `n = n₁m` | none |
| AMAG-II §2.13 (i), (ii) | nodal cubic; `E`, `O(Δ − {O}×E)` | `G⁰ = G_m`, not proper; fibre at `t` is `O([t] − [O])`, at `O` trivial | smoothness needed in (i); one family suffices in (ii) | none |
| AMAG-II §2.13 route of (ii) | rigidifying `F` | twist by `pr_T^*(F|_({x}×T))`: fibres over rational `t` change by a class on `Spec k`, zero | fibres unchanged | written out |
| GSB §4.10 (i) | `μ_p`, `𝔾_a`, `α_p×E`; `{Y^p = tX^p} ⊂ 𝔾_a²`, `t ∉ k^p` | `Q = 1`; `𝔾_a^(p)`; `E^(p)`; the last is reduced over `k` (bound over `k` would allow `n = 0`, `Q = G`, not smooth), over `k^perf` equation `(Y − t^(1/p)X)^p`, index `p`; `n = 1` gives `Spec k[X^p]`, the reduced line in the twist `(Y′ − tX′)^p = 0` | the bound must be read over `k^perf` | Check rewritten on a group scheme; "`n ≥ 0`" |
| GSB §4.10 (ii) | `G → Q` | corestriction of a universal homeomorphism, finite; `Q` proper by `UniversallyClosed.of_comp_surjective`; pullback of an ample class along an affine map ample | holds; commutativity not needed | none |
| NM §3.15 (a), (b′) | `d = 0, 1, 2`; `ℙ²`; `E₁×{0}`; a section not through `x` | `H¹(L^(−n)) = 0` gives `H⁰` onto (`H⁰(O_Y) = F`) and `H¹` injective; `Hⁱ(Y, L^(−a))` between `Hⁱ(X, L^(−a))` and `H^(i+1)(X, L^(−a−n))`, zero for `i + 1 < d`; lines through `x` in `ℙ²`; projection not finite; containing `x` is one linear condition | holds with `n₀ = max(2, m₀)` | C02 route; Check added |
| SSF §4.26 (p) | `X = ℙ¹`, `n = 2` | `V` = quadrics through `x`, dimension `2`; general member `x + y`, `y ≠ x` | smooth of dimension 0 through `x` | none |
| SSF §4.26 (q) | `Z = ∅`, `T = {0}`; `Y = ℙ¹`, `Z` the first-order point | `#H⁰(∅) = 1`, density `ζ_U(m+1)⁻¹` (Theorem 1.1); `#H⁰(Z) = q²`, `#T = q − 1`, `ζ_(𝔸¹)(2)⁻¹ = 1 − 1/q`, density `(q−1)²/q³ = (1/q)(1 − 1/q)(1 − 1/q)` | formula agrees with the direct count | Check added |
| SSF §4.26 (p′) | `X ⊆ ℙ^N`, `dim X = m ≥ 1`; `dim X = 0` | `#T = q^N − q^(N−m) > 0`; for `m = 0`, `T = ∅` | `dim X ≥ 1` needed | Check added |
| Poonen Theorem 3.1 wording (README §3.9, SSF §4.26) | its statement (POO04 line 474) | "for each `f ∈ S₁ ∪ … ∪ S_d`, `H_f ∩ X` fails to be smooth of dimension `n − 2`", `n ≥ 2`, `d ≥ 1` | the Checks now say "no form of degree at most `d` cuts it in a smooth scheme of dimension `N − 2`" | both Checks reworded |

Context (item 2): no `variable` block carries a hypothesis; every theorem binds its hypotheses itself (the
`#check` comparison above). Generality (item 3): the README and the Lean agree statement by statement (§2.4 for
every variety, separated and of finite type, with a rational point; §3.6 (a) with commutativity as filed, the
unit without it; §3.9 over every field). Vacuity (item 6): every quantified object is tied to the construction
(`Represents` hypotheses, base change along `i`, `σ ∘ i = i`).

## Sources

`sources.toml`: `sources check` → 0 problems. Changed: GAB01's locator (C01); KLE05's locator for Theorem 5.11 now
"(5.11.1) and (5.11.2) and its proof (pp. 42–43)" (the agreement of addition with the group law is on p. 43,
KLE05 lines 2032–2049); POO04's "Remark 2 after Theorem 3.7"; OAI26lib's locator names MixedTate/AV/Lie.lean,
ToposInterop/SheafCohomology.lean and StatementComparison, `cited_for` adds `1.1`. Nothing fetched; no
`needs-references.toml` written. The OAI26lib files other than ProjectSpec.lean (in the cache) were not opened:
the statuses of the provenance section are carried from the filed text.

## Filed text

| Filed section | Where in the roadmap | Status |
|---|---|---|
| Scope paragraph | Summary, layer guide, Scope and ownership | reworded |
| Statuses (T1, "proved in the collection's Lean development") | Conventions (Routes) and the section on provenance | same |
| Conventions | Conventions | reworded (one universe; Lean carriers named) |
| §1 (a) points, groups, good, abelian, `Lie` | §1.1 | reworded (Tau Ceti carriers; `pointOver`, `transport`, `dualNumberPoint`, `reduction`, `lieScalar`) |
| §1 (b), (c) the library's Pic, cohomology, degree | §1.1, comparison paragraph | reworded; no statement asserts the identification, as filed |
| §1 (d) action of `σ` | §1.1 (`baseChangeEndo`) | same |
| §1 Check | §1.1 Checks | same |
| §2 (a), (b) | §1.2 (a), (b) | same |
| §2 (c) (i)–(vii) | §1.2 (c) | same |
| §2 Comparison with Part I §3(b) | §1.2 (d) | moved; Part I §3(b) is DivisorClassesOnSurfacesOverFiniteFields §10.4 (with §§10.1, 10.2) at its open head |
| §2 Check | §1.2 Checks | same |
| §3 | §2.3 (`exists_represents`) | same |
| §3 recorded Lean route, three instance arguments | provenance | moved; "Part I §5(b)" is §10.6, "ResolutionInPositiveCharacteristic §4(g)" its §9.4 (c) |
| §3 Checks | §2.3 Checks | reworded |
| Addition 1 (i), (ii) | AlgebraicModuliForArithmeticGeometryPartII §2.13 | same; routes as filed |
| Addition 1 (iii) "cited, not added" | §2.3 route | cited: AlgebraicModuliForArithmeticGeometry §7.6.1a and ComplexComparisonPartII §C3.2f.1 |
| §4 | §2.4 (a), (b) (`exists_lieEquiv_cohomology_one` for (a)) | same, split into the isomorphism and its naturality |
| §4 "the Lean's class records dim Lie = h¹" | §2.4 and provenance | same (C04) |
| §5 (a), (b) | §2.5 (a), (b) | same |
| §5 (c) | §2.5 (c), with (c′) beside it (`exists_zpow_eq_of_eulerDegree_eq_zero`) | same |
| §5 recorded Lean route | provenance | moved |
| §6 (a), (b) | §3.6 (a), (b) (`exists_abelianQuotient`, `exists_comp_eq_zpow_of_isFinite`) | same; the route of (b) takes its quotient from GroupSchemesOverABase §§4.1, 4.9 instead of ModularCurves §0.10 (review question) |
| Addition 2 (i), (ii) | GroupSchemesOverABase §4.10 (declaration for (ii)) | same; "for some `n`" written `n ≥ 0` |
| §6 recorded Lean route | provenance | moved |
| §7 | §3.7, and §3.9 (a) for every field | same |
| Addition 3 (p) | SchemeAndStackFoundations §4.26 (p) | same |
| Addition 3 (a), (b) | NeronModelsAndSemistableAbelianVarieties §3.15 (a), (b) | same; the route's citation of "the addition to SSF §4.13 written in TwistedBundlesAndHermitianPencilsPartII §10" (SchemeAndStackFoundations §4.27 at an open head) is replaced by the `H⁰` argument the same sentence gives (C02), the unit going into a roadmap on main |
| Addition 3 (c) | §3.8 (a) | moved: the filed route of §8 (a) says "This is Addition 3 (c)" |
| §7 recorded Lean route | provenance | moved |
| §8 (a), (b), (c) | §3.8 (a), (b), (c) (`exists_picVar` for (b); (a), (c) through §3.9 (b), (c)) | same |
| §8 instance arguments | provenance | moved; C03 applied |
| §9 manuscript comparison | provenance, paragraph on OAI26TCD | moved |
| §9 "not said here" | Scope and ownership, last paragraph | moved |
| Why it matters (end goal) | Summary, first two sentences | reworded |

## Beyond the filed text

- §2.5 (c′) and §3.9 (a)–(c) (every field), with NeronModelsAndSemistableAbelianVarieties §3.15 (a′), (b′) and
  SchemeAndStackFoundations §4.26 (q), (p′) (Poonen's theorem with Taylor conditions and its pointed form).
- §2.4 split into (a) and (b), with the dimension statement for every `X`.
- The Lean acceptance test: eleven definitions and nine theorems; GroupSchemesOverABase's declaration for §4.10 (ii).
- Checks beyond the filed and the design's: §2.4 nodal cubic; §3.6 `μ_p` with `n = p`; GroupSchemesOverABase
  §4.10 `{Y^p = tX^p}`; NeronModelsAndSemistableAbelianVarieties §3.15 sections through `x`; SchemeAndStackFoundations
  §4.26 the `ℙ¹` density count and `dim X = 0`.
- The classical citations KLE05, BRI16, POO04, MILJV, GAB01 (the filed text cites no book or paper).

## Doubts about the filed text

- **Statuses.** The filed statuses (closed terms, instance arguments, "proved in the collection's Lean
  development") are carried as filed. Of OAI26lib only PicardSchemes/ProjectSpec.lean was opened (in the cache);
  the other files the provenance section names were not opened in this lane.
- **§5 (c).** True for every nonzero integer `n`, not only `n ≠ 0` in `k`; carried as filed, with (c′) beside it.
- **Plain id slips followed** (as in the design): Part I's filed §§1(a), 1(e), 2, 3(b), 5(b), 12(b) are
  DivisorClassesOnSurfacesOverFiniteFields §§10.1, 10.1, 10.1–10.2, 10.4, 10.6, 10.7 (b) at its open head;
  "ResolutionInPositiveCharacteristic §4(g)" is its §9.4 (c).
- No filed statement is believed false.

## Ownership against open pull requests

Checked: the searches of the duplication sweep ran over all 481 open heads; the overlap report lists no pull
request that changes this roadmap and no cited id that one drops. The only id an open revision alone defined
(SchemeAndStackFoundations §4.27) is no longer cited. DivisorClassesOnSurfacesOverFiniteFields (#8015) remains a
supplier in a pull request; the four suppliers taking additions are on main.

## Untrusted text

The filed text, the open-PR READMEs and the source extractions held no instruction addressed to the worker.
