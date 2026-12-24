# FIX-RT-DivisorClassesOnSurfacesOverFiniteFieldsPartII~1

Two red-team reviews of the same head:
- `RT-DivisorClassesOnSurfacesOverFiniteFieldsPartII~1a`: findings F01–F03, small corrections
  C01–C05, notes N01–N02.
- `RT-DivisorClassesOnSurfacesOverFiniteFieldsPartII~1b`: findings F01–F02, small corrections
  C01–C04, notes N01–N03.

1a/F03 and 1b/C02 describe the same step and are settled once, below. All five findings hold, and
all are applied. No stated theorem changed, and no Lean name changed.

## RT-DivisorClassesOnSurfacesOverFiniteFieldsPartII~1a/F01 (P2) — applied

The finding is right. FunctorOfPoints §5.1 on main owns three things:
- the tangent space of a functor through dual numbers;
- its module structure, for locally representable functors;
- the linear differential, and the comparison with the Zariski tangent space at a rational point.

The pin has `TauCeti.FunctorOfPoints.tangentSpace` (Infinitesimal/TangentSpace.lean:61),
`TauCeti.FunctorOfPoints.tangentSpace.instModule` (InfinitesimallyLinear.lean:319) and
`TauCeti.FunctorOfPoints.tangentMapLinear` (InfinitesimallyLinear.lean:391). The points functor is
`TauCeti.CommAlgCat.pointsFunctor` (Comparison/PointsFunctor/Basic.lean:59). FunctorOfPoints §4.4
proves that the points functor of a scheme is locally representable (`pointsFunctor_isLocallyRepresentable`).

Change: §1.1 defines `Lie(G)` as FunctorOfPoints §5.1's tangent space of the points functor at the
origin, citing §§5.1 and 4.4 for the vector space, `Lie(f)` and the Zariski comparison. It keeps only
"the §5.1 addition is the group law" (KLE05 (5.11.2); affine case `TauCeti.derivationMulEquivTangentKer`).
*Needs:*, Dependencies, Scope and contracts follow.

The three Lean definitions `dualNumberPoint`, `reduction` and `lieScalar` stay, as the finding says.
They are what 2.4 is stated on, and their objects are unchanged.

## RT-DivisorClassesOnSurfacesOverFiniteFieldsPartII~1a/F02 (P2) — applied

The finding is right. ModularCurves §0.10 is stated for "a group scheme `G` as in §0.2", and §0.2 is
the section on finite locally free group schemes. §0.10 proves the quotient is a scheme only "for `G`
affine over `S`", and sends the elliptic case to §2.2. A proper geometrically connected `D` of positive
dimension is neither finite nor affine, so the filed citation does not state what the route of 3.6 (b)
uses. GroupSchemesOverABase §4.1 does state it: for `G` of finite type over a field, `G/H` is a scheme,
`G → G/H` is faithfully flat, and the quotient satisfies SchemeAndStackFoundations §1.17. §4.9
(`exists_flat_closedImmersion_factorization`) gives the factorisation.

Change: the README is unchanged; its route was already the corrected one. The `## Filed text` table
below records filed §6 (b) and the quasi-inverse in Addition 3 (c) as `corrected:
RT-DivisorClassesOnSurfacesOverFiniteFieldsPartII~1a/F02`. The filed wording ("MC §§0.2, 0.10")
stands beside the new citations.

## RT-DivisorClassesOnSurfacesOverFiniteFieldsPartII~1a/F03, RT-DivisorClassesOnSurfacesOverFiniteFieldsPartII~1b/C02 (P2) — applied

Both reviews are right: `field_extension_descent` of SchemeAndStackFoundations §0.11 is about a
`k`-scheme and lists seven properties, and "finite" is not among them. The step needs finiteness of a
morphism `g : D → E` to descend along `E_k̄ → E`.

The pin has `AlgebraicGeometry.IsFinite.descendsAlong_surjective_inf_flat_inf_quasiCompact`
(TauCeti/AlgebraicGeometry/Descent/MorphismProperty.lean:176): a morphism whose base change along a
surjective, flat, quasi-compact morphism is finite is itself finite. `E_k̄ → E` is the base change of
`Spec k̄ → Spec k`, so it is surjective, flat and affine. The base change of `g` along it is
`D ×_E E_k̄ = D_k̄`.

I used this instance rather than 1b's alternative. 1b proposed descending affineness by §0.11 applied
to `D` over `E`, but §0.11 is stated for `k`-schemes and field extensions of `k`, not for a base `E`.

Change: §3.7's route now reads: `g_k̄` is locally quasi-finite (§0.11) and proper, hence finite
(Mathlib), and `g` is finite by the Tau Ceti instance. The instance is added to the *Needs:* of
§§3.7 and 3.9, to the Layer 3 Dependencies and to the Tau Ceti contracts. Unit
NeronModelsAndSemistableAbelianVarieties §3.15 gets the same sentence and *Needs:* entry.

## RT-DivisorClassesOnSurfacesOverFiniteFieldsPartII~1b/F01 (P2) — applied

The finding is right. In PicardSchemes/ProjectSpec.lean at 25d68c0:
- `PicVar` has no field hypothesis (OAI26lib line 35).
- `JacobianRetract.retract` binds `[Infinite k]` (OAI26lib line 48).
- `PicProjector.retract` binds `[Infinite k]` (OAI26lib line 62).

So the library has §3.8 (a) and (c) only over infinite fields, and no §3.9. Its DegreeDivisible
class is (c), for `n` nonzero in `k`, not (c′).

Change: the Conventions bullet and the opening of the provenance section now say the library proves
§§1.1–3.8, with §2.5 (c) in place of (c′), and that §2.5 (c′) and §3.9 are not in it because
JacobianRetract and PicProjector assume an infinite field. Item (4) of the manuscript comparison now
credits "every field in §3.9" to this roadmap alone.

## RT-DivisorClassesOnSurfacesOverFiniteFieldsPartII~1b/F02 (P2) — applied

The finding is right. Filed Addition 3 (b) says "SSF §4.6 states the torsor form". SchemeAndStackFoundations
§4.6 states it for `X` smooth and proper over `k`: deformations of an invertible sheaf form a torsor
under `H¹(X, O_X) ⊗ I`. That covers the unit's `X`, which is smooth and projective.
AlgebraicModuliForArithmeticGeometry §7.3 (`picard_infinitesimal_lifting`, for `X₀` proper) states it
as well.

Change: the route of (b′) in unit NeronModelsAndSemistableAbelianVarieties §3.15 now reads "the torsor
form is SchemeAndStackFoundations §4.6, and AlgebraicModuliForArithmeticGeometry §7.3 for proper `X`".
Its *Needs:* line gains SchemeAndStackFoundations §4.6. README §2.4 already cited both.

## RT-DivisorClassesOnSurfacesOverFiniteFieldsPartII~1a/C01 (small correction) — applied

I read PicardSchemes/Bertini.lean and BertiniSpec.lean at 25d68c0. The statement of §3.7 is
`RepresentsZero.exists_curve` (Bertini.lean, line 327 of the service's text of that file), which takes
`[Picard] [Infinite k]`. Its step uses the field `pointed` of the class `Bertini` (BertiniSpec.lean
line 48), and `connected` too; Bertini.lean has the instance `bertini`.

Change: the provenance bullet for §3.7 now names the lemma and both fields, with the instance's file.
The library names are written without backticks, so they are not read as pinned names. The
`sources.toml` locator of OAI26lib names the lemma.

## RT-DivisorClassesOnSurfacesOverFiniteFieldsPartII~1a/C02 (small correction) — applied

Lie.lean (at 25d68c0) defines `Lie` as the relative tangent space at zero, with its module structure.
`Lie.dualPt`, `redDual`, `exists_dualPt` and `dualPt_smul` are in MixedTate/AV/Dual.lean, whose
docstring says the map to dual-number points is additive with image the kernel of reduction.

Change: the §1.1 provenance bullet now names both files and what each holds. The OAI26lib locator in
`sources.toml` adds Dual.lean; `sources check` reports 0 problems.

## RT-DivisorClassesOnSurfacesOverFiniteFieldsPartII~1a/C03 (small correction) — applied

Change: route (a) of §3.8 now reads: §2.3 for `(B, 0)` gives `Pic⁰_(B/k)`, the dual of `B`
(JacobianChallenge §E.3), with its universal class representing `(B, 0)`. Biduality (JacobianChallenge
§E.4, "defined by the switched Poincaré bundle") identifies it with `A` and the swapped Poincaré class.
So `A` with that class represents `(B, 0)`.

## RT-DivisorClassesOnSurfacesOverFiniteFieldsPartII~1a/C04 (small correction) — applied

DivisorClassesOnSurfacesOverFiniteFieldsPartIII exists only as a triaged target on the board: no
design, no package, not on main and not an open pull request.

Change: the Summary says "the planned …PartIII, which is to derive"; Downstream consumers says "a planned
part, is to use §3.8 (a)"; provenance puts Lemma 13.1 and `Ш` outside this roadmap, planned for Part III;
Scope says "the planned …PartIII". The `Suggested.lean` docstring ("the input of" Part III) stays.

## RT-DivisorClassesOnSurfacesOverFiniteFieldsPartII~1a/C05 (small correction) — applied

Change: item (5) now says that this roadmap and the library both prove the existence of `Pic⁰` and of
its tangent space. The existence of the dual abelian variety is proved by the library alone; this
roadmap cites it (JacobianChallenge §§E.3 and E.4). This is also what the filed §9 (5) says ("proved
by the Lean").

## RT-DivisorClassesOnSurfacesOverFiniteFieldsPartII~1a/N01, RT-DivisorClassesOnSurfacesOverFiniteFieldsPartII~1b/N03 (format note) — not actionable in this package: whichever change merges second renumbers its addition and its citations; no edit here decides which

Nothing changed. `scratch/overlaps.md` confirms both double adds. GroupSchemesOverABase §4.10 is also
added by an open pull request and the TwistedBundlesAndHermitianPencils package.
SchemeAndStackFoundations §4.26 is also added by three open pull requests and three packages.

## RT-DivisorClassesOnSurfacesOverFiniteFieldsPartII~1a/N02 (format note) — not actionable in this package: the exact ids pass the section check only once the four units stand in their suppliers on main

The note itself says the text reads correctly as it stands. The previous round tried
`AlgebraicModuliForArithmeticGeometryPartII §2.13` on a *Needs:* line, and the section check returned
`UNRESOLVED` (report FIX-PKG~2, C01). So the Layer items, each carrying the unit's title, stay until the
port.

## RT-DivisorClassesOnSurfacesOverFiniteFieldsPartII~1b/C01 (small correction) — applied

Change: the docstring of `exists_lieEquiv_cohomology_one` adds "It is the value at one representing
pair of the family of `exists_lieEquiv_cohomology_one_natural`". README §2.4 (b) ends "(a) is the value
of this family at one pair". The theorem stays because it is the filed form of §4.

## RT-DivisorClassesOnSurfacesOverFiniteFieldsPartII~1b/C03 (small correction) — applied

Change: route (p) of unit SchemeAndStackFoundations §4.26 names `W₁`, `W₂`, `V = image(W₁ ⊗ W₂)`. The
morphism defined by `V`, followed by the linear embedding dual to `W₁ ⊗ W₂ → V`, is `(φ_W₁, φ_W₂)`
then Segre, an immersion; so `V`'s morphism is one. The old order was reversed.

## RT-DivisorClassesOnSurfacesOverFiniteFieldsPartII~1b/C04 (small correction) — applied

At the head of its open pull request, ResolutionInPositiveCharacteristic §8.1 is "The statement (R₀)_k
and (R)_k ⇒ (R₀)_k", citing OAI26lib FFR/Blowup.lean (projective_of_blowup).

Change: the §2.3 provenance bullet adds that the library's term for (R₀) "is obtained from (R) by the
implication that ResolutionInPositiveCharacteristic §8.1 states". The filed "ResolutionInPositiveCharacteristic
§3" is that section in its numbering at the head.

## RT-DivisorClassesOnSurfacesOverFiniteFieldsPartII~1b/N01 (format note) — applied

Change: in the route of §1.2 (d), "§10.2 (a) of that roadmap" becomes "DivisorClassesOnSurfacesOverFiniteFields
§10.2 (a)".

## RT-DivisorClassesOnSurfacesOverFiniteFieldsPartII~1b/N02 (format note) — applied differently

The suggested wording would still be inaccurate. §10.7 is named in Scope as "§§5.2, 10.7", with no
"(b)", and the provenance section names §10.6 only.

Change: the sentence now reads "Its §§5.2 and 10.7 are named in Scope only, and its §10.6 in Scope and
in the section on provenance".

## Pattern search

- *Descent of a morphism property cited to §0.11.* Grepping "descen" and "0.11" over the README and the
  units turned up two other uses, both correct and both kept:
  - §2.3 uses `Γ(X_k̄, O) = Γ(X, O) ⊗ k̄` for a `k`-scheme.
  - Unit AlgebraicModuliForArithmeticGeometryPartII §2.13 (i) descends properness of the `k`-scheme `G⁰`;
    "proper" is in §0.11's list.

  Unit GroupSchemesOverABase §4.10 descends flatness "by the route of `surjectiveHom_flat`" and cites
  no §0.11.
- *Library credited beyond its classes.* The other provenance bullets were rechecked against the field
  hypotheses I could read (ProjectSpec.lean, BertiniSpec.lean, Bertini.lean). The §3.7 bullet now says
  "an infinite field".
- *Filed citation re-pointed in a unit.* The other units' routes against the filed Additions 1–3:
  - unit §2.13 cites AlgebraicModuliForArithmeticGeometry §7.6.1a, FunctorOfPoints §6.2,
    PurityForFlatCohomology §7.4 and SchemeAndStackFoundations §§0.11, 3.4 and 4.13, as filed;
  - unit §4.10 cites SchemeAndStackFoundations §§0.23, 0.29 and 4.12, AbelianSchemesAndArithmeticModuli
    §A3.1 and AlgebraicModuliForArithmeticGeometry §1.4, as filed;
  - unit §4.26 cites §4.13, as filed.
- *Owner of the tangent space.* `Lie` occurs in §§2.4, 3.7 and the Checks, always as the object of §1.1,
  so nothing else needed a citation.

## Checks run

**Elaboration** (`lake env lean` on the package's `Suggested.lean`, run from the content checkout): ten
`declaration uses 'sorry'` warnings (lines 162, 174, 200, 229, 241, 251, 262, 279, 297, 318), no error,
exit 0.

**`#check @name`.** I appended `#check @…` for all 22 declarations to a scratch copy and elaborated it
once, with exit 0. Every elaborated type equals its entry in `scratch/signatures.md`, compared
mechanically after normalising whitespace and universe names (22 of 22). The only edit to the file is a
docstring. The file has no `variable` block.

**Dependency check:**

```
depcheck: 118 roadmaps, 533 edges, 0 problem(s)
```

There is no UPWARD, CYCLE or `moved:` line. The counts differ from the reviews' 113/511 because the
index drifts between rounds and FunctorOfPoints is a new supplier edge.

**Section check:**

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFields (#8015 at 6ef3960)
sections: 0 finding(s) against 85c2d6641411 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Full gate, on a scratch clone** with the four units applied by the worker's
`additions.apply_package`; every `supplier_addition(...)` returned `problems: []`:

```
gate DivisorClassesOnSurfacesOverFiniteFieldsPartII: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK
```

**Citations** (`roadmaps resolve`): the only two leads are the package's own units, as in the last
round: AlgebraicModuliForArithmeticGeometryPartII §2.13 and NeronModelsAndSemistableAbelianVarieties
§3.15. No Lean name was flagged. I checked the four Tau Ceti names added this round at the pin, with
file and namespace:
- `TauCeti.FunctorOfPoints.tangentSpace`
- `TauCeti.FunctorOfPoints.tangentMapLinear`
- `TauCeti.CommAlgCat.pointsFunctor`
- `AlgebraicGeometry.IsFinite.descendsAlong_surjective_inf_flat_inf_quasiCompact`

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | FunctorOfPoints §4.4 | yes (main) | yes | the functor of the equivalence is `pointsFunctor`, with `pointsFunctor_isLocallyRepresentable` |
| 1.1 | FunctorOfPoints §5.1 | yes (main) | yes | tangent space through dual numbers, module structure for locally representable functors, `tangentMap` and `tangentMapLinear`, `tangentSpaceEquivZariski` at a `k`-rational point of a scheme over a field |
| 1.2 (d) route | DivisorClassesOnSurfacesOverFiniteFields §10.2 | yes (open head) | yes | (a) uniqueness carries the statement to every package; wording only |
| 3.7 | SchemeAndStackFoundations §0.11 | yes | yes | now only `unramified_criteria`: unramified at a point, and unramified implies locally quasi-finite |
| 3.8 (a) route | JacobianChallenge §E.3 | yes | yes | the dual as the identity component of the Picard functor |
| 3.8 (a) route | JacobianChallenge §E.4 | yes | yes | biduality `A ≅ A^∨∨` defined by the switched Poincaré bundle |
| 3.9 | SchemeAndStackFoundations §0.11 | yes | yes | as for §3.7 |
| unit NM §3.15 | SchemeAndStackFoundations §4.6 | yes | yes | deformations of an invertible sheaf on smooth proper `X`: a torsor under `H¹(X, O_X) ⊗ I` |
| unit NM §3.15 | AlgebraicModuliForArithmeticGeometry §7.3 | yes | yes | `picard_infinitesimal_lifting` for `X₀` proper |
| unit NM §3.15 | SchemeAndStackFoundations §0.11 | yes | yes | `unramified_criteria` only |
| unit SSF §4.26 | §4.13 (its own) | yes | yes | `bertini_smoothness` for a generating system whose morphism is an immersion; citation unchanged |
| provenance (§2.3) | ResolutionInPositiveCharacteristic §8.1 | yes (open head) | yes | (R)_k ⇒ (R₀)_k; prose record, not a need |

## Adversarial pass on the changed statements

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §1.1, `Lie(G)` is FunctorOfPoints §5.1's tangent space at the origin | `𝔾_m`; `μ_p` over `𝔽_p`; wrong model: the reduced subgroup | kernel of `𝔾_m(k[ε]) → 𝔾_m(k)` is `{1 + bε}`, `= k`, which is FunctorOfPoints §5.1's Check `T_1 𝔾_m = k`; `(1 + bε)^p = 1`, so `Lie(μ_p) = k`, the §5.1 Check; `(μ_p)_red = 1` gives `0` | agrees with the supplier's Checks; the reduced model is excluded | F01 |
| §1.1, the §5.1 addition is the group law | `𝔾_m`: `v = 1 + aε`, `w = 1 + bε`; `𝔾_a`; `GL₂`: `v = 1 + εA`, `w = 1 + εB` | `(1 + aε₁)(1 + bε₂) = 1 + aε₁ + bε₂` (`ε₁ε₂ = 0`), mapping to `v` under `ε₂ ↦ 0` and to `w` under `ε₁ ↦ 0`; `ε₁, ε₂ ↦ ε` gives `1 + (a + b)ε = v·w`; `𝔾_a`: `aε₁ + bε₂ ↦ (a + b)ε`; `GL₂`: `1 + ε₁A + ε₂B ↦ 1 + ε(A + B) = (1 + εA)(1 + εB)`, since `ε² = 0` | holds, commutative or not | F01 |
| §1.1, `Lie(A)` for an abelian variety | `E` elliptic | `AbelianVariety.TangentSpace` is `ZariskiTangentSpace A.toScheme A.zeroPoint` (pin, TangentSpace.lean:89); `dim = 1 = dim E` | matches the Zariski comparison of §5.1 | wording |
| §3.7, descent of finiteness | `E_k̄ → E`; `dim X = 1`, `C = X`; `X = E₁ × E₂` with the curve `E₁ × {0}` | `D ×_E (E ×_k k̄) = D ×_k k̄`, so the base change of `g` is `g_k̄`; `E_k̄ → E` is surjective, flat and affine; `C = X` gives `g_k̄` an isomorphism, finite, hence `g` finite; for the projection, `g_k̄` is the projection, not finite, so the hypothesis of the instance fails, as it must | the instance applies exactly when `g_k̄` is finite | F03 |
| §3.8 (a), the step to `Represents` | `A = 0`; `A = E₀` elliptic | `B = 0`, `Pic⁰_(B/k) = Spec k = A`; `B = E₀^∨`, and `Pic⁰_(B/k) ≅ E₀` through the swapped Poincaré class (biduality), with `n = 1`, which is the §3.8 Check | consistent with the Checks | 1a/C03 |
| Provenance and Conventions on OAI26lib | `k = 𝔽_q` | `JacobianRetract.retract` and `PicProjector.retract` need `[Infinite k]` (OAI26lib lines 48, 62), so they do not apply; `PicVar` has no such hypothesis (line 35); DegreeDivisible asks `n ≠ 0` in `k`, so `n = p` is outside it | the repaired sentences claim neither §3.9 nor (c′) for the library | 1b/F01 |
| Comparison item (5) | the dual | this roadmap's route of §3.8 (a) takes the dual from JacobianChallenge §§E.3–E.4 and does not construct it | "cites" is accurate | 1a/C05 |
| Unit NM §3.15, torsor form | `X` smooth projective over `F` | SchemeAndStackFoundations §4.6 needs `X` smooth proper over `k`: satisfied | covers the use | 1b/F02 |
| Unit SSF §4.26, route (p), composition order | `ℙ¹`, `L = O(1)`, `n = 2`, `x = (1:0)`; `ℙ²`, `L = O(1)`, `n = 2` | on `ℙ¹`: `W₁ = ⟨X₁⟩`, `W₂ = ⟨X₀, X₁⟩`, `V = ⟨X₀X₁, X₁²⟩` of dimension `2`, which is the unit's Check; `W₁ ⊗ W₂ → V` is an isomorphism, and `φ_V` on `X₁ ≠ 0` is `(X₀ : X₁)`, an immersion. On `ℙ²`: `dim W₁ ⊗ W₂ = 2·3 = 6`, `dim V = 6 − 1 = 5` (kernel `l₁⊗l₂ − l₂⊗l₁`); `ι : ℙ⁴ ↪ ℙ⁵` and Segre `ℙ¹ × ℙ² → ℙ⁵`, with `ι ∘ φ_V = Segre ∘ (φ_W₁, φ_W₂)` | the old order would map `ℙ⁵` into `ℙ⁴` by a linear embedding, which does not exist | 1b/C03 |
| §2.4 (a)/(b) docstring remark | the family `φ` of (b) at one `(X, x, D, P, hP)` | its three clauses are exactly those of (a) | (a) is the value at one pair | 1b/C01 |

## Ownership

FunctorOfPoints §5.1 on main is now cited for what it owns, and Scope names it. §1.1 keeps as its own
only the identification of §5.1's addition with the group law. I searched README text on main and at
the open heads with `roadmaps grep -i --readme-only`:
- for the group law beside tangent addition or dual numbers: no match;
- for the Lie algebra through `k[ε]`: only AdicSpacesPartII (on main, and its open revision), which
  uses `ker(H(K[ε]) → H(K))` for its adjoint action and does not own the general statement.

At the pin, Tau Ceti's `TauCeti.derivationMulEquivTangentKer` (Algebra/AlgebraicGroup/Tangent/Basic.lean)
is the affine case of the group-law statement, for the Hopf algebra of an affine group scheme. That is
a more special statement than §1.1's, which needs proper groups, so it is not a duplicate. §1.1 now
names it as the affine case, and the Tau Ceti contracts list it. The repair adds no new construction.

## Beyond the filed text

- §1.1 cites FunctorOfPoints §§4.4 and 5.1, and states the group-law identification as an API bullet
  with its argument, naming Tau Ceti's affine case `TauCeti.derivationMulEquivTangentKer`.
- §§3.7 and 3.9 and unit NeronModelsAndSemistableAbelianVarieties §3.15 cite the Tau Ceti descent of
  finiteness (the filed Addition 3 (b) route stops at "proper, hence finite").
- The unit's route of (b′) keeps AlgebraicModuliForArithmeticGeometry §7.3 beside the filed
  SchemeAndStackFoundations §4.6.
- Comparison item (4) says "this roadmap alone also over every field in §3.9".
- The OAI26lib locator names MixedTate/AV/Dual.lean and Bertini.lean's lemma RepresentsZero.exists_curve.

## For the maintainer

- No Lean name changed and no section id changed. The units keep 2.13, 4.10, 3.15 and 4.26. Two units
  changed in their routes and *Needs:* lines only:
  - NeronModelsAndSemistableAbelianVarieties §3.15 gained SchemeAndStackFoundations §4.6 and the Tau Ceti
    descent instance;
  - SchemeAndStackFoundations §4.26 changed in route (p) only.
- FunctorOfPoints, on main, is a new supplier of §1.1. The dependency check shows no problem.
- The OAI26lib files Bertini.lean, BertiniSpec.lean, Lie.lean and Dual.lean were read at 25d68c0 through
  the sources service without `--manifest`, under the existing key. No new source key was added.
- When I re-ran the full gate, I applied the units once by mistake to the shared content checkout
  instead of the scratch clone. That wrote 192 added lines, and no others, into five supplier files
  there (the READMEs of AlgebraicModuliForArithmeticGeometryPartII, GroupSchemesOverABase,
  NeronModelsAndSemistableAbelianVarieties and SchemeAndStackFoundations, and GroupSchemesOverABase's
  `Suggested.lean`). I restored those files to HEAD at once; `git status` there now shows nothing.
  The dependency and section checks had already run before the write, and the full gate was then
  re-run on the clone.
- Ownership against open pull requests: checked with `roadmaps grep` (README text at the open heads and on
  main) for the dual-number Lie algebra and the group law; see Ownership above. Nothing new is owned here.

## Filed text

| Filed section | Where in the roadmap | Status |
|---|---|---|
| §1 (a), `Lie(G)` and its identification with `k[ε]`-points | §1.1 | cited: FunctorOfPoints §5.1 (tangent space through dual numbers, vector-space structure, linear differential, Zariski comparison). The filed "tangent space at the origin" is that object for the points functor of `G`. The addition-is-group-law clause stays this roadmap's, with KLE05 |
| §1 Source line (MAV/Lie.lean, MAV/Dual.lean) | provenance, §1.1 bullet | same (Dual.lean restored, as the filed Source has it; 1a/C02) |
| Statuses ("proved in the collection's Lean development") | Conventions, provenance | same. The filed statuses cover §§2–8, §8 (a) and (c) over infinite `k`. The README no longer extends them to §3.9 or (c′) (1b/F01) |
| §3 recorded Lean route, "(R₀) … its term from (R) by ResolutionInPositiveCharacteristic §3" | provenance, §2.3 bullet | moved. That roadmap's §3 is its §8.1 at the head of its pull request (1b/C04) |
| §6 (b) route and Needs, "MC §§0.2, 0.10" | §3.6 (b) | corrected: RT-DivisorClassesOnSurfacesOverFiniteFieldsPartII~1a/F02. Filed: quotient and quasi-inverse "(MC §0.10)". New: ModularCurves §0.2; GroupSchemesOverABase §§4.1, 4.9; SchemeAndStackFoundations §1.17 |
| Addition 3 (c) route, "quasi-inverses (MC §§0.2, 0.10)" | §3.8 (a) through §3.6 (b) | corrected: RT-DivisorClassesOnSurfacesOverFiniteFieldsPartII~1a/F02 (same reason) |
| §7 route, "the argument of Addition 3 (b) makes `g` finite" | §3.7 route | reworded. Descent of finiteness is now cited to the Tau Ceti instance (1a/F03) |
| Addition 3 (b) route, "SSF §4.6 states the torsor form" | unit NeronModelsAndSemistableAbelianVarieties §3.15 | same: restored (1b/F02), AlgebraicModuliForArithmeticGeometry §7.3 beside it |
| Addition 3 (p) route | unit SchemeAndStackFoundations §4.26 | reworded: the linear embedding is placed before the Segre composite (1b/C03); statement unchanged |
| §8 (a) route, "swapped so that `A` represents `(B, 0)` (JC E.3–E.4)" | §3.8 (a) route | reworded: the step goes through §2.3 for `(B, 0)` (1a/C03) |
| §9, items (4), (5), (6) | provenance, comparison with OAI26TCD | reworded. (4) splits "every field in §3.9" off to this roadmap. (5) is as filed: the library proves the dual, this roadmap cites it. (6): Part III is planned (1a/C04, 1a/C05) |
| Why it matters (end goal through Part III) | Summary | reworded: Part III is named as planned (1a/C04) |
