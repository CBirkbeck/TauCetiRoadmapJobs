# PORT-DivisorClassesOnSurfacesOverFiniteFieldsPartII: port report

- **Branch:** `roadmap/divisor-classes-on-surfaces-over-finite-fields-part-ii`.
- **Head commit:** `fc80de9` ("DivisorClassesOnSurfacesOverFiniteFieldsPartII: roadmap (README, Suggested.lean,
  metadata)"). It sits on `fbd91c3`, the worker's commit of the four supplier additions.
- **Folder:** `TauCetiRoadmap/DivisorClassesOnSurfacesOverFiniteFieldsPartII/{README.md,Suggested.lean,metadata.toml}`.
  Nothing outside the folder changed in this commit.

**Build** (`lake build TauCetiRoadmap.DivisorClassesOnSurfacesOverFiniteFieldsPartII.Suggested`, on the committed
file):

```
Build completed successfully (9478 jobs).
```

There are 10 warnings, all `declaration uses 'sorry'`, at lines 162, 174, 200, 229, 241, 251, 262, 279, 297 and 318.
There is no other warning and no error.

**Gate** (after the commit):

```
gate DivisorClassesOnSurfacesOverFiniteFieldsPartII: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK
  note: section check: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFields (#8015 at 6ef3960)
```

Before the commit, the only failure was `dirty=1` (the uncommitted folder).

## Draft pull request body

DivisorClassesOnSurfacesOverFiniteFieldsPartII serves the finiteness of the Tate–Shafarevich group `Ш(A/K)`, with the rank and leading-coefficient formula of Birch and Swinnerton-Dyer, for every abelian variety `A` over a global function field `K`, which DivisorClassesOnSurfacesOverFiniteFields states given named inputs. It is reached through the planned DivisorClassesOnSurfacesOverFiniteFieldsPartIII, which is to derive one of those inputs, the finiteness of one primary part of `Ш(A/K)`, from the Brauer group of a surface and the Jacobian retracts built here. To that end this part builds, over an arbitrary field, the Picard functor of a pointed variety, the group scheme that represents it and its tangent space, the abelian quotient of a proper group scheme, and the retraction of every abelian variety through the Picard group of a pointed curve.

**What this part builds.** Over an arbitrary field `k`, it defines the Picard functor of a pointed variety
`(X, x)`: classes on `X × T` that vanish along `{x} × T` and are algebraically trivial on every geometric fibre.
It also defines the predicate that a commutative group scheme with a universal class represents this functor.
It then proves:
- the identity component of the Picard scheme of a smooth projective geometrically connected pointed variety
  represents the functor, and is projective and geometrically connected;
- the tangent space of every representing group is `H¹(X, O_X)`, naturally in pointed maps;
- every proper geometrically connected commutative group scheme is projective and maps onto an abelian variety
  by a finite, flat, surjective, universally injective homomorphism;
- a finite homomorphism between two such groups splits up to a nonzero integer;
- (Jacobian retracts) for every abelian variety `A` there are a pointed smooth projective curve `C` and an
  integer `n ≠ 0` such that, for every field `K` over `k`, additive maps `A(K) → Pic(C_K) → A(K)` compose to
  multiplication by `n` and commute with the endomorphisms of `K`.

These hold over every field, finite fields included.

**Supplier additions.** It adds four sections to its suppliers:
- AlgebraicModuliForArithmeticGeometryPartII §2.13: properness of the Picard variety, and algebraic triviality
  by one family;
- GroupSchemesOverABase §4.10: Frobenius images and abelian quotients of proper group schemes;
- NeronModelsAndSemistableAbelianVarieties §3.15: pointed curve sections with finite restriction of Picard
  varieties;
- SchemeAndStackFoundations §4.26: Bertini theorems through a rational point and over finite fields.

## Roadmaps this one depends on that are still pull requests

- **DivisorClassesOnSurfacesOverFiniteFields.** It adds a new roadmap folder and is earlier in the merge order.
  §1.2 needs its §§10.1, 10.2 and 10.4 for the comparison (d). Scope and the section on provenance also name its
  §§5.2, 10.6 and 10.7, in prose. I read all six sections at that pull request's head (6ef3960); each exists.

No other supplier is a pull request. GroupSchemesOverABase §4.10 and SchemeAndStackFoundations §4.26 are this
branch's own supplier additions (commit `fbd91c3`), not citations of other open work. The overlap report lists
them as "only an open revision defines" because other open pull requests add different sections under the same
ids (see Unresolved).

## The accepted review's remarks, applied

The accepted review is REV-PKG~2 of d786a40: no findings, small corrections C01–C02, notes N01–N02.

- **C01 (whole supplier layers on six *Needs:* lines): applied.** The four units now stand in their suppliers in
  this branch, so the *Needs:* lines cite their exact ids, and the parenthesised layer descriptions are gone:
  - §2.3: AlgebraicModuliForArithmeticGeometryPartII §§2.1, 2.2 and 2.13;
  - §2.5: AlgebraicModuliForArithmeticGeometryPartII §2.13;
  - §3.6: GroupSchemesOverABase §§4.1, 4.5, 4.6, 4.9 and 4.10;
  - §3.7: NeronModelsAndSemistableAbelianVarieties §3.15;
  - §3.8: AlgebraicModuliForArithmeticGeometryPartII §§2.5 and 2.13;
  - §3.9: SchemeAndStackFoundations §§0.11 and 4.26 and NeronModelsAndSemistableAbelianVarieties §3.15.

  The Dependencies paragraphs and the supplier contracts already used these ids. The section check passes (0
  findings), and the dependency check reports 0 problems.
- **C02 (the library credited with §3.9): already applied in the package.** The Conventions (Routes) bullet and
  the opening of the section on provenance both say §§1.1–3.8, with §2.5 (c) in place of (c′), and say that
  §2.5 (c′) and §3.9 are not in the library. Nothing changed.
- **N01 (two adders of one id):** remains; see Unresolved.
- **N02 (supplier reference lists and consumer lines):** not done in the port, because the port edits no other
  roadmap's folder; see Unresolved.

## Fixes from the reviewer's read of the README

- **§1.2, API: the generality of `Represents` now matches the Lean.** The Lean predicate takes any group scheme
  (`[GrpObj D]`), but §1.2 (b) spoke of a commutative group scheme. A new API bullet says the predicate makes
  sense for every group scheme, and that a group scheme representing `(X, x)` is commutative:
  - the bijections `D(T) → Pic⁰_x(T)` of (c) (i) are homomorphisms by primitivity alone;
  - the groups `Pic⁰_x(T)` are commutative;
  - so the group law of `D` is commutative by Yoneda.

  Witness, for `T = D`: the point `μ` maps to `pr₁^*P · pr₂^*P` and the point `μ ∘ swap` to `pr₂^*P · pr₁^*P`.
  These are equal in the commutative group `Pic(X × D × D)`, so `μ = μ ∘ swap` by injectivity. Every theorem
  in Lean adds `[IsCommMonObj]` where the README says "commutative", so no statement changes.
- **Overview, neighbours paragraph:** "properness of its identity component" became "properness of its identity
  component for smooth `X`". This is the hypothesis of AlgebraicModuliForArithmeticGeometryPartII §2.13 (i), and
  the nodal cubic Check of that unit shows it is needed. The paragraph was rewrapped.
- **§3.7, route:** one over-long line was rewrapped. The text is unchanged.

Nothing else in the README changed. The section order was already the required one:
1. overview;
2. Conventions;
3. Layers 1–3;
4. Downstream consumers;
5. the section on provenance, in the position JacobianChallengePartII gives its "Existing formalizations outside
   Tau Ceti";
6. Scope and ownership;
7. Exact supplier contracts;
8. References.

The overview runs to 586 words, a little over the guide's "about 500". It holds the end-goal chain, three
headline bullets, the neighbours and the layer guide, and I did not cut statements from it.

## What moved from the Lean to the README

Nothing. The package's `Suggested.lean` already has the required form:
- ten headline theorems with `sorry`;
- twelve definitions with real bodies on native carriers;
- no sorry'd data, no `set_option`, and no `variable` block;
- specific Mathlib and Tau Ceti imports.

The committed file is byte-identical to the package's (`git diff --no-index` is empty). No statable headline is
missing:
- §3.7, §3.8 (a) and §3.8 (c) are the infinite-field cases of `exists_pointedCurve_finite`,
  `exists_jacobianRetract` and `exists_picProjector`, and the module docstring says so;
- §1.2 (c) and §2.5 (a), (b) are formal API and stay README targets.

**Signature check.** I appended `#check @name` for all 22 declarations to the file, built it once with the
brief's build command, and restored the file. All 22 elaborated types matched their entries in
`scratch/signatures.md` after normalising whitespace, universe names and namespace prefixes. I also read them
against the README statements, for example:
- `exists_comp_eq_zpow_of_isFinite` carries `[IsProper]`, `[GeometricallyConnected]` and `[IsCommMonObj]` on
  both `D` and `A`, plus `[IsMonHom f]` and `[IsFinite f.left]`;
- `exists_zpow_eq_of_eulerDegree_eq_zero` takes `n : ℤ` with `n ≠ 0`.

No binder was lost, and nothing changed.

## Supplier replacements and duplication removals

**Supplier replacements: none in this port.** C01 replaced the layer-level citations by the exact ids of the
four units.

**Library names.** I checked every library declaration the README names at the pins, with file:
- Mathlib:
  - `AlgebraicGeometry.isCommMonObj_of_isProper_of_geometricallyIntegral` (AlgebraicGeometry/Group/Abelian.lean:131);
  - `AlgebraicGeometry.IsFinite.of_isProper_of_locallyQuasiFinite` (ZariskisMainTheorem.lean:373);
  - `AlgebraicGeometry.GeometricallyConnected.connectedSpace` (Geometrically/Connected.lean:91);
  - `AlgebraicGeometry.smooth_of_grpObj` (Group/Smooth.lean:63);
  - `AlgebraicGeometry.UniversallyClosed.of_comp_surjective` (Morphisms/UniversallyClosed.lean:77).
- Tau Ceti:
  - `TauCeti.AlgebraicGeometry.Smooth.geometricallyIntegral_of_section` (Morphisms/Smooth/GeometricallyIntegral.lean:63);
  - `TauCeti.geometricallyConnected_of_section` (Geometrically/Connected.lean:130);
  - `AlgebraicGeometry.IsFinite.descendsAlong_surjective_inf_flat_inf_quasiCompact` (Descent/MorphismProperty.lean:176, an instance);
  - `TauCeti.derivationMulEquivTangentKer` (Algebra/AlgebraicGroup/Tangent/Basic.lean:565);
  - `TauCeti.AlgebraicGeometry.AbelianVariety.TangentSpace` (AbelianVariety/TangentSpace.lean:89) and `finrank_tangentSpace_eq_dim`;
  - `TauCeti.AlgebraicGeometry.rigidifiedPicardFunctor` (PicardFunctor/Rigidified.lean:70);
  - `TauCeti.AlgebraicGeometry.picardScheme` (PicardFunctor/Scheme.lean:82);
  - `TauCeti.CommAlgCat.pointsFunctor` (FunctorOfPoints/Comparison/PointsFunctor/Basic.lean:59);
  - `TauCeti.FunctorOfPoints.tangentSpace` (Infinitesimal/TangentSpace.lean:61) and `tangentMapLinear`;
  - `TauCeti.AlgebraicGeometry.IsRegular.of_smooth` (Scheme/Regular/Scheme.lean:92).

  The Lean file uses the cohomology names `cohomologyPullback`, `cohomologyMap` and `pullbackTrivialIso`, and the
  build resolves them.

**Duplication sweep, by object.** I ran `roadmaps grep -i --readme-only`, which searches the open heads and
main, for:
- "neutral based" / "Pic⁰_x";
- "represents (X, x)";
- "Jacobian retract";
- "abelian quotient";
- "proper … group scheme … projective";
- "curve section";
- "tangent space of the Picard";
- "algebraically trivial".

I also grepped the pinned Tau Ceti for the degree-zero, rigidified and Frobenius objects. **Nothing is owned
twice**; nothing was removed. The closest hits, and why each is narrower:
- AbelianSchemesAndArithmeticModuli A2.2 (main): the dual abelian scheme over a base, `Pic⁰` of an abelian
  scheme. §1.2 states a predicate for any pointed variety, and the existence of duals is cited from
  JacobianChallenge §§E.3–E.4.
- RelativeJacobiansAndIntegralCurveModels §3.4 (main): it uses a supplied Lie-map identification for `Pic⁰` of
  curve models, and does not state §2.4's general form.
- JacobianChallengePartII §§1.1 and 4.1 (main): properness of `Pic⁰` for curve families, and chains of families.
  Already distinguished in Scope.
- Tau Ceti `TauCeti.AlgebraicGeometry.relativePicardDegreeZeroFunctor` and its rigidified form
  (PicardFunctor/PicZero/Basic.lean, Rigidified.lean): the degree-zero subfunctor for families of curves. It does
  not address algebraic triviality on general varieties or representability.
- No Tau Ceti declaration states divisibility of degree-zero classes, for `exists_zpow_eq_of_eulerDegree_eq_zero`.
  The only Frobenius-image material is elliptic-curve-specific.

Ownership against the open pull requests was checked through these searches (at the open heads) and
`scratch/overlaps.md`. No open pull request changes this roadmap or drops an id it cites.

## Unresolved

- **Two adders of one id (REV-PKG~2 N01).** In each case the second to merge renumbers its addition and its
  citations.
  - GroupSchemesOverABase §4.10 is also added, on another subject, by the open pull request of
    TwistedBundlesAndHermitianPencils, and by that roadmap's board package.
  - SchemeAndStackFoundations §4.26 is also added by the open pull requests of ResolutionInPositiveCharacteristic,
    TwistedBundlesAndHermitianPencilsPartII and TwistedBundlesAndHermitianPencilsPartV, and by the board packages
    of ResolutionInPositiveCharacteristic, TwistedBundlesAndHermitianPencilsPartII and
    TwistedBundlesAndHermitianPencilsPartV.
- **Supplier lists the units leave incomplete (REV-PKG~2 N02), for the worker.** The units were applied in
  `fbd91c3` without list lines:
  - Brion (BRI16) is not in the References of GroupSchemesOverABase;
  - Poonen's *Bertini theorems over finite fields* (POO04) is not in the References of SchemeAndStackFoundations;
  - none of the four suppliers has a Downstream-consumers line for this roadmap.

  Each is one line in a list the supplier-addition rule allows. The port may not edit those folders.
- **OAI26lib statuses.** The statuses in the section on provenance (closed terms, instance arguments, "no class
  argument") are carried from the filed text. I did not open the formal library. An earlier lane checked only
  PicardSchemes/ProjectSpec.lean, Bertini.lean, BertiniSpec.lean, Lie.lean and Dual.lean.
- **Overview length:** 586 words, against a guide of about 500 (see above).

## Dependency check

```
depcheck: 116 roadmaps, 526 edges, 0 problem(s)
```

There is no UPWARD, CYCLE or `moved:` line.

## Section check

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFields (#8015 at 6ef3960)
sections: 0 finding(s) against ee1648fd958d (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.3 | AlgebraicModuliForArithmeticGeometryPartII §2.13 | yes (this branch, line 609 of its README) | yes | (i) `G⁰` proper for smooth proper `X` with `H⁰ = k`; (ii) over an algebraically closed field, `G⁰(k)` is the classes joined to `O_X` by one family over a connected scheme of finite type |
| §2.3 | AlgebraicModuliForArithmeticGeometryPartII §§2.1, 2.2 | yes (main) | yes | unchanged |
| §2.5 | AlgebraicModuliForArithmeticGeometryPartII §2.13 | yes | yes | (ii) for the curve over an algebraically closed field |
| §3.6 | GroupSchemesOverABase §4.10 | yes (this branch, line 854) | yes | (ii): in characteristic `p`, a proper geometrically connected `G` maps finitely, flatly, surjectively and universally injectively onto an abelian variety, and is projective |
| §3.6 | GroupSchemesOverABase §§4.1, 4.5, 4.6, 4.9 | yes (main) | yes | unchanged |
| §3.7 | NeronModelsAndSemistableAbelianVarieties §3.15 | yes (this branch, line 1637) | yes | (a): over infinite `F`, a pointed curve with `u^*` injective on `H¹(O)` |
| §3.8 | AlgebraicModuliForArithmeticGeometryPartII §§2.5, 2.13 | yes | yes | `Pic^τ` of finite type; (ii) for `X_K` |
| §3.9 | SchemeAndStackFoundations §4.26 | yes (this branch, line 9116) | yes | (p′): over a finite field, for large `n`, a section of `L^n` through `x` with smooth zero scheme of pure dimension `dim X − 1` |
| §3.9 | NeronModelsAndSemistableAbelianVarieties §3.15 | yes | yes | (a′): the curve over every field |
| §3.9 | SchemeAndStackFoundations §0.11; JacobianChallenge §§E.3, E.4 | yes (main) | yes | unchanged |
| §1.2 (API bullet added) | none | — | — | the argument uses only (c) (i) of the same section |

## Adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| `pointOver` | `i = id_k`; `i : k → K` | `pointOver id = Spec k` over itself, the unit, so its points are the rational points; for `K/k`, the morphisms `Spec K → G` over `Spec i` are `G(K)` | determines `G(i)` | none |
| `transport` | `σ = id`; `K = 𝔽_(p²)`, `σ` Frobenius, `G = 𝔾_m`; elliptic `E` | `Spec id = 𝟙`, so the identity; `a ∈ K^×` goes to `σ(a) = a^p`; `(x₀, y₀)` goes to `(σx₀, σy₀)` (the ring map composed with `σ`) | direction is `σ`, not `σ⁻¹` | none |
| `baseChangeEndo` | `σ = id`; `E`, point ideal `(x − x₀, y − y₀)` | `pullback.map` with `𝟙`s is `𝟙`; `id ⊗ σ` sends the ideal to `(x − σx₀, y − σy₀)`, so `[P]` pulls back to `[σP]` | evaluation `P ↦ O([P] − [O])` commutes with `σ`; the §1.1 Check holds | none |
| `reduction`, `dualNumberPoint` | `𝔾_m` | `a + bε ↦ a`; the kernel is `{1 + bε}` | the kernel is `Lie(𝔾_m) ≅ k` | none |
| `lieScalar` | `a = 0, 1, 2` on `Lie(𝔾_m)` | `ε ↦ 0` sends `1 + bε` to `1`; `ε ↦ ε`, identity; `ε ↦ 2ε` gives `1 + 2bε` (not `1 + b/2·ε`) | scalar acts by `a` | none |
| `Lie`, wrong model | `μ_p`, char. `p` | `(1 + bε)^p = 1 + pbε = 1` for all `b`, so `Lie(μ_p) = k`; `(μ_p)_red = 1`, `μ_p(k̄) = 1` give `0` | definition by dual numbers sees the non-reduced structure | none |
| `IsAlgebraicallyTrivial` | `Spec k`; `ℙ¹`, `O(1)`; `E` over `k̄`, `O([P] − [O])`; empty `T` | `Pic = 0`, trivial; connected families have constant degree, `1 ≠ 0`, so not trivial; the family `O(Δ − {O} × E)` on `E × E` at `t = P` and `t = O`; `ConnectedSpace ∅` is false, so `T ≠ ∅` | one-step algebraic equivalence | none |
| `IsNeutral` | `T = ∅`; `T = Spec k[ε]` with a class vanishing on `X` | vacuous, `Pic(X × ∅) = 0`; a geometric point of `Spec k[ε]` factors through `Spec k`, so the fibre is the restriction to `X`, `0`, trivial | as in the route of §2.4 | none |
| `IsBased` | `T = Spec k`; `pr₂^*O(1)` on `ℙ¹ × ℙ¹` | `Pic(Spec k) = 0`, so every class is based; restriction to `{x} × ℙ¹` is `O(1) ≠ 0` | basedness excludes `Pic T`; the Check holds | none |
| `IsPrimitive` | `B = Spec k`; `E` with law of origin `O′ ≠ O` | `m = pr₁ = pr₂ = id` gives `Q = Q·Q`, so `Q = 0`; at `(O′, O′)`, `P_(O′) = 2P_(O′)`, so `O([O′] − [O]) = 0`, false | primitivity fixes the group law; `P` vanishes on `X × {0}` | none |
| `Represents` | `X = Spec k`, `D = Spec k`, `P = 0`; `D = 𝔾_a` | `Pic⁰_x(T) = 0`, one map `T → Spec k`; `T = Spec k` has `#𝔾_a(k)` maps, uniqueness fails | only `Spec k` | none |
| `Represents` for a non-commutative `D` (new API bullet) | `T = D`, points `μ` and `μ ∘ swap` | `μ ↦ pr₁^*P·pr₂^*P`, `μ ∘ swap ↦ pr₂^*P·pr₁^*P`; equal in `Pic(X × D × D)` (commutative), so `μ = μ ∘ swap` by injectivity | a representing group is commutative; the README now matches the Lean `[GrpObj D]` | added API bullet |
| §1.2 (c) (i) | `f, f′ : T → D` | `(1 × μ(f, f′))^*P = (1 × (f, f′))^*(pr₁^*P·pr₂^*P) = (1 × f)^*P·(1 × f′)^*P` | homomorphism, with no commutativity used | none |
| §1.2 (c) (ii) | `g` with `(1 × g)^*P = Q` | `(1 × gm)^*P = (1 × m)^*Q = pr₁^*Q·pr₂^*Q = (1 × m(g × g))^*P`; both neutral and based | `gm = m(g × g)` by uniqueness | none |
| §1.2 (c) (iii) | `u`, `u(y) = x` | `(u × 1)^*P` restricted to `{y} × D` is `P` restricted to `{x} × D`, `0`; fibres are `u_K^*(P_t)`, the pullback of a connecting family | neutral, based, primitive | none |
| §1.2 (c) (iv) | `X = E`, `(E, P)` and `(E, (1 × [−1])^*P)` | the isomorphism `[−1]`, since `(1 × [−1])^*P = P⁻¹ ≠ P` | unique, not the identity | none |
| §1.2 (c) (v) | `T′` over `K` | `X_K ×_K T′ = X ×_k T′`; `K`-morphisms `T′ → D_K` = `k`-morphisms `T′ → D`; geometric points agree | preserved | none |
| §1.2 (c) (vi) | `K` algebraically closed; `X = E` over `ℚ`, `K = ℚ` | `Pic(Spec K) = 0`, so every class is based; a connected `K`-variety with a rational point is geometrically connected; image is `E(ℚ) ≅ Pic⁰(E_ℚ)` | holds | none |
| §1.2 (c) (vii), subgroup bullet | families over `T`, `T′` | `pr₁₃^*F ⊗ pr₂₃^*F′` on `X × T × T′`: `L ⊗ L′` at `(s, s′)`, `0` at `(t, t′)`; `T × T′` connected (geometrically connected factor) | subgroup | none |
| §1.2 (d) | DivisorClassesOnSurfacesOverFiniteFields §10.4 at its head | `0`-family: `0` on `{0} × T` and algebraically trivial at every `Ω`-point (`Ω` algebraically closed); `Dual(D, L)`: `0`-family, universal, primitive | is `IsBased` ∧ `IsNeutral`, and `Represents (A, 0)` | none |
| H⁰ bullet of §1.2 | `X` proper, geometrically connected and reduced | `H⁰(X, O) = k`, flat base change gives `O(T)` for affine `T`, glue | `sectionPicardSplit` applies | none |
| §2.3 `exists_represents` | `Spec k`; `ℙⁿ`; `E`; `E₁ × E₂`; Enriques, char. 2, `μ₂` type | `D = Spec k` (projective, in `ℙ⁰`); `Pic = ℤ`, `D = Spec k`; `D ≅ E`; `D ≅ E₁ × E₂`, `dim 2`; `D = μ₂`: finite, connected, projective, not reduced | holds; smoothness rightly not asserted | none |
| §2.3 route, `H⁰ = k` | `X_k̄` | `H⁰(X_k̄, O)` finite, reduced (smooth), connected spectrum, so `k̄`; hence `B = k` | holds | none |
| §2.4 (a) | `ℙ¹`; `E`; `E₁ × E₂`; nodal `y² + xy = x³`; Enriques `μ₂` | `H¹ = 0 = Lie(Spec k)`; `1 = 1`; `2 = 2` (Künneth); `D = 𝔾_m`, `Lie = k`, `p_a = 1`; `Lie(μ₂) = k`, `h¹ = 1` | dimensions agree | none |
| §2.4, nodal cubic `F = y² + xy − x³` | char. `0`, `2`, `3` | `F_x = y − 3x²`, `F_y = 2y + x`; char. 0: second critical point `(−1/6, 1/12)` with `F = −1/432 ≠ 0`; char. 2: `F_x = y + x²`, `F_y = x`, so origin only; char. 3: `F_x = y`, `F_y = 2y + x`, origin only; tangent cone `y(y + x)`, two distinct rational lines | one split node in every characteristic | none |
| §2.4 (b) | `u = id`, `g = id`; `Y = Spec k`, `u` constant, `E = Spec k`; `u = [−1]` on `E` | `φ_X(c) = φ_X(c)`; `u^*c ∈ H¹(Spec k) = 0` and `φ_X(c) ≫ g = 1 = φ_Y(0)`; `[−1]^* = −1` on `H¹(O_E)` and `Lie([−1]) = −1` | natural; the trivial family fails injectivity when `H¹ ≠ 0` | none |
| `cohomologyOnePullback` | `u = id` | `cohomologyPullback` along `𝟙` and the unit comparison `pullbackTrivialIso` compose to the canonical identification | the standard `u^*` | none |
| §2.5 (a), (b) | `ℙ¹`; `E` with origin `x`; `σ : t ↦ t²` on `K = k(t)` | image `{0}` in `Pic ℙ¹_K = ℤ`, `g = 0`; `g(O([z])) = z` as `deg(O([z]) − [x′]) = 0`; degree and `[x′]` unchanged under base change along `σ` | retraction additive and equivariant | none |
| §2.5 (c), (c′) | `n = p` on supersingular `E` over `k̄`; `n = 0`; `n = −1`; genus 0 | `[p]` finite surjective, onto on `k̄`-points, though `E[p](k̄) = 0`; `M⁰ = 1 ≠ L` for `L ≠ 0`, so `n ≠ 0` is needed; `M = L⁻¹`; `Pic⁰ = 0` | (c′) for every `n ≠ 0`; (c) is its case | none |
| §3.6 (a) | `Spec k`; `E`; `μ_p` over `𝔽_p`; `α_p × E`; char. 0 | `Q = 0`, `q = id`; `Q = E`; `Q = 0`, `μ_p ⊂ 𝔸¹ ⊂ ℙ¹` projective; projection, `D(k̄) = E(k̄)`; `D` smooth (Cartier), `q = id` | holds | none |
| §3.6 (b) | `f` an isomorphism; `[2]` on `E`; `μ_p → Spec 𝔽_p`; `pr₁ : E × E → E`; the route | `r = f⁻¹`, `n = 1`; `r = [2]`, `n = 4`; `r = 0`, `rf = 0 = p·1 ≠ 1`, so `n = p`; `r ∘ pr₁` kills `{0} × E`; `r ∘ f = e ∘ s ∘ q_A ∘ f ∘ (m·1_D) = e ∘ s ∘ φ ∘ q_D = n′ e q_D = n′m·1_D` | `n = n′m ≠ 0`; finiteness needed | none |
| §3.6 (b), finiteness of `e` | `q_D ∘ e = m·1_Q` finite, `q_D` separated | finite implies affine and integral; with `q_D` separated, `e` is affine and integral, and of finite type | `e` finite | none |
| §3.7 / §3.9 (a) | `dim X = 0`; `dim X = 1`; `ℙ²`; `E₁ × {0} ⊂ E₁ × E₂` | `C = ℙ¹`, `D = E = Spec k`; `C = X`, `g` an isomorphism; a line through `x`, `H¹ = 0`; `u^* : k² → k`, `g` the projection, not finite | injectivity on `H¹` gives finiteness | none |
| §3.7 route, unramified at `0` | `Lie(g)` injective | `Ω_(D/E) ⊗ k(0) = coker(m_E/m_E² → m_D/m_D²) = 0`, residue fields `k = k` | unramified at `0`; translations over `k̄` | none |
| §3.8 (a) / §3.9 (b) | `A = 0`; `A = E₀` | `C = ℙ¹`, `n = 1`, `A(i)` a point; `g₀` an isomorphism, `s = g₀⁻¹`, `n = 1` | holds | none |
| §3.8 (b) | `ℙ¹`; `Spec k`; Enriques, char. ≠ 2 | `A = 0`, `Pic = ℤ`, torsion `{0}`, `n = 1`; `A = 0`, `Pic = 0`; `Pic⁰ = 0`, `Pic^τ = ℤ/2`, `2K_Y = 0` in the image, `K_Y` not | `n = 2` needed there | none |
| §3.8 (c) / §3.9 (c) | torsion `L`, `mL = ev_P(d)`; `X = Spec k` | `ret(u′^*L) = e` with `ev_Q(e) = u′^*L` (degree 0); `ev_Q(me) = u′^*(mL) = ev_Q(g₀ d)`, so `me = g₀ d`; `f(u′^*L) = ev_P(r(me)) = ev_P(n₁d) = n₁mL`; `Pic X′ = 0`, `f = 0` | `n = n₁m` | none |
| §3.9 over a finite field | jets at `x ∈ X ⊂ ℙ^N`, `dim X = m` | `#H⁰(Z, O_Z) = q^(N+1)`; `#T = q^N − q^(N−m) > 0` for `m ≥ 1`; positive density, so sections exist in every large degree; Poonen, Theorem 3.1: no single degree serves every `X`, constants excluded by "between 1 and `d`" | degrees depend on `X`, as the route chooses them | none |
| Convention: `h¹ = 0` when infinite | proper `X` | `H¹(X, O)` finite-dimensional, so the convention never bites in §§2.3–3.9; in §2.4 the equality holds for both sides read as `Module.finrank` | consistent | none |
| Convention: projectivity | `ℙ¹ × ℙ¹` (Segre); Hironaka's proper non-projective threefold | closed in `ℙ³`; excluded by `IsProjective` | the strong sense, as filed | none |

## Filed text

| Filed section | Where in the roadmap | Status |
|---|---|---|
| Scope paragraph | overview, layer guide, Scope and ownership | reworded |
| Statuses (T1, T2; "proved in the collection's Lean development") | Conventions (Routes), section on provenance | same; the library is credited with §§1.1–3.8, not §3.9 or §2.5 (c′), which are not filed |
| Conventions (fields, universe, varieties, strong projectivity, roadmap abbreviations, file abbreviations) | Conventions | reworded: one universe, and the Lean carriers named |
| §1 (a) points, groups, good, abelian, `Lie` | §1.1 | cited: FunctorOfPoints §5.1 for the tangent space through dual numbers. The group-law clause stays this roadmap's own |
| §1 (b), (c) the library's `Pic`, cohomology, degree, and what would identify them | §1.1, comparison paragraph | reworded; no statement asserts the identification, as filed |
| §1 (d) action of `σ` | §1.1 (`baseChangeEndo`) | same |
| §1 Check, Source, status | §1.1 Checks; provenance | same; moved |
| §2 (a), (b) | §1.2 (a), (b) | same; the port adds the API bullet that a representing group is automatically commutative (a consequence, not a change of the definition) |
| §2 (c) (i)–(vii), route | §1.2 (c), route for (c) | same |
| §2 comparison with Part I §3(b) | §1.2 (d) | moved: Part I §3(b) is DivisorClassesOnSurfacesOverFiniteFields §10.4, with §§10.1–10.2, at its open head |
| §2 Check, Needs, Source | §1.2 Checks, *Needs:*, provenance | same; moved |
| §3 statement | §2.3 (`exists_represents`) | same |
| §3 route | §2.3 route | same; the *Needs:* line now cites AlgebraicModuliForArithmeticGeometryPartII §2.13 by id (C01) |
| §3 recorded Lean route, three instance arguments | provenance | moved; "Part I §5(b)" is DivisorClassesOnSurfacesOverFiniteFields §10.6, and "ResolutionInPositiveCharacteristic §§3, 4(g)" are its §§8.1 and 9.4 (c) at its open head |
| §3 Checks | §2.3 Checks | reworded |
| Addition 1 (i), (ii) (to AlgebraicModuliForArithmeticGeometryPartII) | AlgebraicModuliForArithmeticGeometryPartII §2.13, at the end of its Layer 2 | moved: filed "to AMAG-II §2.5", the unit takes the next free id at the end of the layer; statements and routes as filed |
| Addition 1 (iii), "cited, not added" | §2.3 route | cited: AlgebraicModuliForArithmeticGeometry §7.6.1a and ComplexComparisonPartII §C3.2f.1, as filed |
| §4 | §2.4 (a), (b) (`exists_lieEquiv_cohomology_one`, `exists_lieEquiv_cohomology_one_natural`) | same, split into the isomorphism and its naturality |
| §4 "the Lean's class records `dim Lie = h¹`" | §2.4, provenance | same |
| §5 (a), (b) | §2.5 (a), (b) | same; *Needs:* cites AlgebraicModuliForArithmeticGeometryPartII §2.13 by id (C01) |
| §5 (c) | §2.5 (c), with (c′) beside it (`exists_zpow_eq_of_eulerDegree_eq_zero`) | same |
| §5 recorded Lean route | provenance | moved |
| §6 (a) | §3.6 (a) (`exists_abelianQuotient`) | same; *Needs:* cites GroupSchemesOverABase §4.10 by id (C01) |
| §6 (b) | §3.6 (b) (`exists_comp_eq_zpow_of_isFinite`) | statement same; route corrected: RT-DivisorClassesOnSurfacesOverFiniteFieldsPartII~1a/F02. Filed: quotient and quasi-inverse by "MC §§0.2, 0.10"; corrected: ModularCurves §0.2, GroupSchemesOverABase §§4.1, 4.9, SchemeAndStackFoundations §1.17 |
| Addition 2 (i), (ii) (to GroupSchemesOverABase) | GroupSchemesOverABase §4.10, at the end of its Layer 4, with the declaration for (ii) in its `Suggested.lean` | moved: filed "to GSB §4.5"; statement same ("for some `n`" written `n ≥ 0`); the citation of Brion's Lemma 2.9.1 says how its bound is read (RT~2b/C02) |
| §6 recorded Lean route, Check | provenance; §3.6 Checks | moved; same |
| §7 | §3.7, and §3.9 (a) for every field | same; *Needs:* cites NeronModelsAndSemistableAbelianVarieties §3.15 by id (C01) |
| §7 route | §3.7 route | reworded: descent of finiteness cited to the Tau Ceti instance (RT~1a/F03) |
| Addition 3 (p) (to SchemeAndStackFoundations §4.13) | SchemeAndStackFoundations §4.26 (p), at the end of its Layer 4 | moved: filed "after `bertini_smoothness`", the unit takes the end of the layer; statement same |
| Addition 3 (a), (b) (to NeronModelsAndSemistableAbelianVarieties §3.10) | NeronModelsAndSemistableAbelianVarieties §3.15 (a), (b), at the end of its Layer 3 | moved: filed "after `JacobianIsogenyFactor`"; statements same |
| Addition 3 (a), route step (3): "geometrically connected (the addition to SSF §4.13 written in TwistedBundlesAndHermitianPencilsPartII §10)" | NeronModelsAndSemistableAbelianVarieties §3.15, route of (a) | NOT CARRIED: absent from the accepted design. The design review replaced the citation by the `H⁰(Y, O_Y) = F` argument the same step gives; the cited section exists only at the head of an open revision of SchemeAndStackFoundations |
| Addition 3 (b), "SSF §4.6 states the torsor form" | NeronModelsAndSemistableAbelianVarieties §3.15, route of (b′) | same (RT~1b/F02), with AlgebraicModuliForArithmeticGeometry §7.3 beside it |
| Addition 3 (c) | §3.8 (a) | moved (the filed route of §8 (a) says "This is Addition 3 (c)"); its quasi-inverse step corrected: RT-DivisorClassesOnSurfacesOverFiniteFieldsPartII~1a/F02, as for §6 (b) |
| §7 recorded Lean route, Check | provenance; §3.7 Checks | moved; same |
| §8 (a), (b), (c) | §3.8 (a), (b), (c) (`exists_picVar` for (b); (a) and (c) as the infinite-field cases of `exists_jacobianRetract`, `exists_picProjector`) | same; *Needs:* cites AlgebraicModuliForArithmeticGeometryPartII §2.13 by id (C01) |
| §8 route | §3.8 route | reworded: the step to `Represents` goes through §2.3 for `(B, 0)` and biduality (RT~1a/C03) |
| §8 instance arguments, Check | provenance; §3.8 Checks | moved; same |
| §9 manuscript comparison | provenance, paragraph on OAI26TCD | moved; reworded: items (4)–(6) (RT~1a/C04, C05) |
| §9 "not said here" | Scope and ownership, last paragraph | moved |
| Why it matters (end goal) | overview, first two sentences; draft pull request body | reworded: the end goal and the chain through the planned Part III |
| Known sources; licence | References; provenance | reworded: cited by printed number and file |

## Beyond the filed text

- §2.5 (c′) and §3.9 (a)–(c), the forms over every field. With them come:
  - NeronModelsAndSemistableAbelianVarieties §3.15 (a′), (b′);
  - SchemeAndStackFoundations §4.26 (q), Poonen's theorem with Taylor conditions, and (p′).
- §2.4 split into (a) and (b), with the naturality stated in Lean through `cohomologyOnePullback`.
- In this port: the §1.2 API bullet that a group scheme representing `(X, x)` is commutative.
- The Lean acceptance test: twelve definitions and ten theorems. The declaration for GroupSchemesOverABase
  §4.10 (ii) is in that roadmap's `Suggested.lean`.
- The citation of FunctorOfPoints §§4.4 and 5.1 for `Lie`, and of the Tau Ceti descent of finiteness in
  §§3.7, 3.9 and the unit §3.15.
- Checks beyond the filed ones:
  - §2.4: the nodal cubic, `E₁ × E₂` and Enriques `μ₂`;
  - §3.6: `μ_p` with `n = p`, and `α_p × E`;
  - §3.7: `E₁ × E₂`;
  - §3.8: Enriques, and an elliptic `A`;
  - §3.9: Poonen's Theorem 3.1;
  - unit GroupSchemesOverABase §4.10: `{Y^p = tX^p}`.
- Scope: the sentence on LefschetzPencilsAndVanishingCycles §3.10.
- The classical citations KLE05, BRI16, POO04, MILJV and GAB01. The filed text cites no book or paper.

## Doubts about the filed text

- **§5 (c).** True for every nonzero integer `n`, not only for `n` nonzero in `k`. It is carried as filed, with
  (c′) beside it.
- **Statuses.** I did not open the formal library. The statuses of the section on provenance are carried as
  filed; an earlier lane checked PicardSchemes/ProjectSpec.lean, Bertini.lean, BertiniSpec.lean, Lie.lean and
  Dual.lean.
- **Plain id slips followed, as in the package:**
  - Part I's filed §§1(a), 1(e), 2, 3(b), 5(b), 12(b) are DivisorClassesOnSurfacesOverFiniteFields §§10.1, 10.1,
    10.1–10.2, 10.4, 10.6, 10.7 at its open head;
  - "ResolutionInPositiveCharacteristic §§3, 4(g)" are its §§8.1 and 9.4 (c).
- **"MC §0.10" in §6 (b).** It is stated for finite locally free groups, with a scheme quotient for affine `G`
  only, so it does not cover the proper `D`. Corrected as RT~1a/F02, as recorded above.
- No filed statement is believed false.

## Untrusted text

The filed text, the package reports, the open-head READMEs read through `roadmaps show` and `roadmaps grep`,
and the pinned sources held no instruction addressed to this job.


Pull request: #8589 (roadmap/divisor-classes-on-surfaces-over-finite-fields-part-ii at fc80de9)
