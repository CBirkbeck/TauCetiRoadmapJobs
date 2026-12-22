Verdict: part-ii
Name: DivisorClassesOnSurfacesOverFiniteFieldsPartIII
Base: DivisorClassesOnSurfacesOverFiniteFields
Owner: none

## Scope

DivisorClassesOnSurfacesOverFiniteFields, Part III: the Tate–Shafarevich group as classes over the base
curve, the relative Picard sheaf of a pointed fibration, and the ℓ-primary passage from the Brauer group
of a fibred surface to Ш.

This is the third part of one family. Direction of supply: Part I (the board design
DivisorClassesOnSurfacesOverFiniteFields, board PR #40568, head `6f6dd7cbd`, FIX-DESIGN~9) → Part II
(DivisorClassesOnSurfacesOverFiniteFieldsPartII, triaged as part-ii) → Part III.

Part I §10.7 (b) states the *minimal finiteness joint* as a named input and gives no route to it. The
joint says: for every good base and every abelian variety `A` over its function field `K`, some prime
`ℓ ≠ char K` has `Ш(A/K)[ℓ^∞]` finite. Part I's Scope says the proofs of §10.7 (a) and (b) are outside
Part I. This part writes, in the tree's terms, the route by which the formal library (OAI26lib) proves
that joint. Part I keeps the statement. Part III does not edit Part I, so there is no cycle: Part I
states the joint, and Part III, later in the merge order, proves it under a weaker named hypothesis.

The roadmap owns:

- **The general étale-cohomological steps (filed §§4–8).** Each is stated at the generality the filing
  gives, on Mathlib's small étale site (`AlgebraicGeometry.Scheme.smallEtaleTopology`, `Sheaf.H`):
  - classes trivial at the closed points and Ш (§4);
  - the relative Picard sheaf `R¹f_*𝔾_m`, pointed morphisms and the split low-degree sequence (§5);
  - morphisms inducing isomorphisms of strict localisations, the strict test, and pointed regular fibred
    surfaces (§6);
  - retracts through the relative Picard sheaf as maps of étale sheaves on `Spec K` (§7);
  - classes vanishing at closed points, and the ℓ-primary lift (§8).
- **The ℓ-primary implication (filed §9 (a), with filed MAC §7.2 addition (ii)).** It holds without any
  named input: for a regular proper flat pointed model of a pointed curve over `K`, and a retract up to
  `n` of `A` through the relative Picard sheaf, finiteness of `H²(X, 𝔾_m)[ℓ^∞]` gives finiteness of
  `Ш(A/K)[ℓ^∞]` for every `ℓ` prime to `n`.
- **The assembly (filed §§3 and 9 (b)–(c)).** This is the minimal joint given the strong property of
  TwistedBundlesAndHermitianPencils §4.2, which replaces Part I's named inputs `(P_L)` and (R).
- **The additions to tree homes that the routes need and the tree lacks** (A1–A5 below). Filed additions
  A6 and A7 are mostly owned already; the design adds only what remains after the check described under
  Final targets.
- **Comparisons, not targets.** These compare the formal library's own objects with the tree's (filed §§1,
  2, 3 (b)) and the manuscript with this part (filed §10).

Boundaries.

- **Nothing owned elsewhere is planned again.** The following are cited, not restated:
  - the Tate–Shafarevich group over a global function field with all places, its torsion and
    functoriality, and the agreement of henselian and complete local conditions for abelian varieties
    (Part I §4.2);
  - the statement-file notions (base, completions, restriction data, `Ш(A/K; R)`) with their comparison
    (Part I §10.4);
  - the regular model of a pointed curve over `K` (Part I §5.1 (a), from resolution of excellent
    surfaces, AdicCoefficientsAndComparisonsPartII §0.11);
  - the Artin–Grothendieck comparison `Br(Y) ≅ Ш(J/K)` (Part I §5.1 (b));
  - finiteness of `H²(Y, 𝔾_m)` from divisor Tate at one `ℓ` (Part I §2.2);
  - finiteness of all of Ш given SurfaceTate(p) (Part I §5.2), and its unconditional form planned in
    TwistedBundlesAndHermitianPencilsPartV §13.2 (board design #42011);
  - the strong property and its consequences (TwistedBundlesAndHermitianPencils §§4.2, 4.5, 5.2, 5.3,
    PR #7673);
  - the ℓ-adic Kummer sequence and the kernel of `κ` (the SchemeAndStackFoundations section that PR #7673
    adds, *The ℓ-adic Kummer sequence and the Tate module of the cohomological Brauer group*);
  - Jacobian retracts (Part II §8 (a)).
- **The headline is also a corollary of owned results.** Strong(p) below gives SurfaceTate(p) by
  TwistedBundlesAndHermitianPencils §5.3 (a). Part I §5.2 then gives finiteness of all of Ш, and Part I
  §10.4 carries it to `Ш(A/K; R)`. The design says so in the headline's section. It presents the route
  through §§4–9 as this part's own content: an étale-sheaf proof of the injective ℓ-primary half of the
  Artin–Grothendieck comparison, for every commutative group scheme with a retract. It must not present
  that route as the only proof of the conclusion.
- **No new definition of Ш for abelian varieties.** For a commutative group scheme `A` of finite type
  over `K` that is not smooth, Ш is the étale form (the kernel of `H¹(Spec K, A) → ∏_v H¹(Spec K_v, A)`).
  For abelian varieties it is Part I §4.2's group, by `etale_galois_comparison` (SchemeAndStackFoundations
  §2.15).
- **No named input beyond the strong property.** In the formal library the classes (LB), (EB), (CT) and
  (RE) are hypotheses. They are known theorems with homes:
  - (LB): SchemeAndStackFoundations §§0.9, 2.15;
  - (EB): the section on étale direct images along integral morphisms that RankGapsOnThickCrosses adds to
    SchemeAndStackFoundations (PR #7685);
  - (CT): SchemeAndStackFoundations §§0.9, 2.15;
  - (RE): A4 below.

  They enter as citations, never as hypotheses. The resolution statement (R₀) (Part I §10.6) enters no
  statement here. The library uses it in three places, all recorded only:
  - the model of filed §9 (a) step (1) (ResolutionInPositiveCharacteristic §9.2 (c) at PR #7690);
  - its own route to §4 (filed "Lean's own route");
  - the construction of the Picard functor behind Jacobian retracts.

  Part I §5.1 (a) and A5 replace the first two.
- **The library's objects are compared, not identified by assumption.** The library has its own étale
  site (stalks and germs, Godement cohomology), its own sheaf `A_s` of a group, and its own Ш. The
  comparisons are:
  - for the site: SchemeAndStackFoundations *Godement cochains on the small étale site* (added by
    RankGapsOnThickCrosses, PR #7685), with the library's bridge (StatementComparison/EtalePullback.lean,
    StatementComparison/TateShafarevich.lean) recorded as provenance;
  - for the base, completions and restriction data: Part I §10.4.
- **Universes.** The library has schemes in universe 0 and fields in `Type`. Targets are stated
  universe-polymorphically where Mathlib's étale site allows it. Part I's universe-invariance addition
  to SchemeAndStackFoundations Layer 2 covers the comparison.

Filed ids and the ids the design must use. The filing quotes Part I, ResolutionInPositiveCharacteristic
and TwistedBundlesAndHermitianPencils by numberings their designs have replaced.

| Filed | Tree or board id |
|---|---|
| Part I §1 (a) (strong projectivity); RPC §2 (a) | Part I §10.1 (projective morphisms) = StableReduction §2.9, *H-projective morphisms*, clause (e), added by ResolutionInPositiveCharacteristic (PR #7690) |
| Part I §2 (a) (Picard package) | Part I §10.1 |
| Part I §2 (e) | Part I §10.2 (b) (standard packages); the design checks |
| Part I §3, §3 (b), §3 (f) and "§3's remark" | Part I §10.4 (good bases, completions, abelian varieties, restriction data; `Ш(A/K; R) = Ш(A/K)` for every `R`) |
| Part I §5 (b) ((R₀)) | Part I §10.6; ResolutionInPositiveCharacteristic §8.1 at PR #7690 |
| Part I §9, lemma (★) | Part I §10.2 (b), with Part I's universe-invariance addition to SchemeAndStackFoundations Layer 2 |
| Part I §11 (recorded route of headline (A)) | Part I §10.3 states the headline. Part I records no five-input route, so this part writes it (§9 (c)) |
| Part I §12 (a), §12 (b), §12 Route; §13 | Part I §10.7 (a), (b) and its Route paragraph; §10.8 |
| Part II §1 (a) (commutative group schemes), §8 (a) | Part II's notation and §8 (a). The Part II triage keeps the filed ids; if the Part II design renumbers, it gives a table |
| RPC §3 | ResolutionInPositiveCharacteristic §8.1 ((R)_k ⇒ (R₀)_k), PR #7690 |
| RPC §4 (e), §4 (h); §4 (a)–(d) | ResolutionInPositiveCharacteristic §9.2 (c), §9.3 (b); §§9.1 (a)–(b), 9.2 (a)–(b), PR #7690 (records only) |
| TBHP §5 (b) (the strong statement) | TwistedBundlesAndHermitianPencils §4.2 (strong at ℓ), with §5.2 (Excl ⇒ strong) and §5.3 (a) (strong ⇒ divisor Tate), PR #7673 |
| RankGapsOnThickCrosses §2 (its addition to SSF §2.11) | SchemeAndStackFoundations *Étale direct images along integral morphisms*, numbered §2.26 at PR #7685 |
| "a flat monomorphism induces isomorphisms of local rings" (§6, A3) | SchemeAndStackFoundations *Flat monomorphisms induce isomorphisms of local rings*, numbered §0.32 at PR #7690 |
| MS l.5052–5149 | OAI26TCD §13.1, Lemma 13.1 (p. 62), Proposition 13.2 with its proof (pp. 62–63) |
| Mathlib primaryComponent, GroupTheory/Torsion.lean:450 | `CommMonoid.primaryComponent` and its additive form, GroupTheory/Torsion.lean:268 at the pin; defined for every `p : ℕ`, primality not required |

New SchemeAndStackFoundations sections collide in number:

- §2.26 is used by Part I's design (universe invariance) and by the open roadmap pull requests #7673,
  #7685 and #7710;
- §0.32 is used by the open pull requests #4629, #7685, #7690 and #7710.

The design cites these additions by title and pull request, not by number.

## Final targets

Notation as filed, read on the tree's objects:

- *Base.* A base is a finite field `k` of characteristic `p` and `π : B → Spec k` smooth, projective,
  geometrically connected of dimension one: Part I's Conventions, equivalently a good base of Part I
  §10.4. `K` is its function field, `η : Spec K → B` the generic point, and `v` runs over the closed
  points.
- *Local rings and fields.* `O_v`, `Ô_v`, `K_v`, `κ(v)`; `O^h_v`, `K^h_v` the henselisation and its
  fraction field; `O^sh_x` the strict henselisation at a geometric point.
- *Cohomology* is `Sheaf.H` on Mathlib's small étale site. `𝔾_m` is Tau Ceti `GmEtale`.
- *Group schemes.* A commutative group scheme `A` of finite type over `K` gives an étale sheaf `A_K` on
  `Spec K` (sections over `U` are the `K`-morphisms `U → A`).
- *Ш(A/K)* is the étale kernel described in Scope. For abelian varieties it is Part I §4.2's group.
- *Primary parts.* `M[ℓ^∞]` is the ℓ-primary part of `M`, for any integer `ℓ ≥ 1`.

- **§3 (headline; filed §3 (a); the conclusion of Part I §10.7 (b)).**
  - Strong(p): for every finite field `k` of characteristic `p` and every smooth projective `k`-scheme
    `Y` of dimension at most two, `Y ×_k k̄` is strong at every prime `ℓ ≠ p`
    (TwistedBundlesAndHermitianPencils §4.2). Excl(p) implies it (ibid. §§4.5, 5.2).
  - Prove, given Strong(p): for every base over a finite field of characteristic `p` and every abelian
    variety `A` over `K`, there is a prime `ℓ ≠ p` with `Ш(A/K)[ℓ^∞]` finite. Through Part I §10.4 this is
    the conclusion of Part I §10.7 (b), for all restriction data.
  - Route: §9 (b). The design also records the short route: TwistedBundlesAndHermitianPencils §5.3 (a),
    then Part I §§5.2 and 10.4 (Scope).
  - Locator: OAI26lib, FunctionFieldBSD/TateShafarevich/Spec.lean (class `MinSha`, file lines 24–26).
    Closed term Assembly/BirchSwinnertonDyer.lean, `MinSha.functionBSD` (lines 497–510), from eleven class
    inputs. Compare OAI26TCD Proposition 13.2 (pp. 62–63).
  - Check (filed): `A = 0` gives `Ш = 0`.
- **§4 (Ш as classes trivial at the closed points).** For a sheaf `F` on `B_ét`, `nis(F) ⊆ H¹(B, F)` is
  the subgroup of classes whose pullback to every `Spec κ(v)` vanishes.
  - (a) A ring section `κ(v) → Ô_v` of the residue map exists. Mathlib's lifting along adically complete
    rings, RingTheory/Smooth/AdicCompletion.lean.
  - (b) For every scheme `Y` and `a : Spec Ô_v → Y` with restriction `t` to `Spec κ(v)`, a class of
    `H^n(Y, F)` killed by `t` is killed by `a`. By A2.
  - (c) For `A` a commutative group scheme of finite type over `K` and every map `u : η^{-1}F → A_K`,
    `u` maps `nis(F)` into `Ш(A/K)`.
  - (d) If `u` identifies `F` with `η_*A_K`, then `u` is injective on `H¹` and restricts to an isomorphism
    `nis(F) ≅ Ш(A/K)`. By A5.
  - Locator: OAI26lib TateShafarevich/Nis.lean (filed lines).
- **§5 (the relative Picard sheaf).** For `f : X → S` put `R(f) = R¹f_*𝔾_m`. `edge_f : Pic X → H⁰(S, R(f))`
  is the Leray edge after `hilbert90` (SchemeAndStackFoundations §2.11). The base change of a commutative
  square is `res`. Call `f` *pointed* if it has a section and `𝔾_m → f_*𝔾_m` is an isomorphism. Prove
  filed (a)–(e):
  - (a) the unit is bijective on stalks when `f` induces isomorphisms of strict localisations;
  - (b) for a cartesian square with `f` qcqs and `i` inducing isomorphisms of strict localisations,
    pointedness and `R(f)` base-change;
  - (c) for pointed `f`, `edge_f` is onto and `H¹(S, R(f))` embeds in `H²(X, 𝔾_m)`. By A1;
  - (d) for pointed `f` with `H¹(S, 𝔾_m) = 0`, `edge_f` is bijective;
  - (e) for `g` pointed and `j^*` onto, `res` is onto on `H⁰`.

  Compare AlgebraicModuliForArithmeticGeometry §7.6.1a (`sectionPicardSplit`, fppf) and
  ComplexComparisonPartII §C3.2d.4. Neither states (c)'s embedding.
- **§6 (pointed regular fibred surfaces).** Prove filed (a)–(e):
  - (a) Flat quasi-compact monomorphisms, `η` among them, induce isomorphisms of strict localisations.
  - (b) Such maps between locally noetherian schemes preserve the dimension and regularity of local rings
    (PurityForFlatCohomology §7.4, ModularCurves Layer 0.9). Over `B` the strict local rings are
    noetherian valuation domains.
  - (c) The strict test: a map that passes strongly at every geometric point is a push arrow. Its
    stalkwise form gives surjectivity at a point.
  - (d) A proper flat `f : X → B` with a section and smooth, geometrically connected generic fibre is
    pointed. Use `universal_functions`, AlgebraicModuliForArithmeticGeometry §7.2.
  - (e) For proper `f` with `X` regular, and generic fibre `g` pointed, `res : R(f) → η_*R(g)` is onto on
    stalks. By A3. Flatness, a section and smoothness of `g` are not asked.
- **§7 (the retract as maps of étale sheaves).**
  - (a) For pointed qcqs `f`, the stalk of `R(f)` at `x̄` is `Pic` of the base change to `Spec O^sh_x̄`,
    equivariantly.
  - (b) *Witness* (`C`, `A`, `n`) is the conclusion clause of Part II §8 (a): additive maps
    `A(K′) ⇄ Pic C_{K′}` composing to `n`, equivariant under field endomorphisms over `k`, for every field
    `K′` over `k`.
  - (c) For pointed `C → Spec k` with a Witness, there are étale sheaf maps `a : A_k → R(C → Spec k)` and
    `b` back with `b ∘ a = n`. Use `etale_galois_comparison`, SchemeAndStackFoundations §2.15.
- **§8 (the lift).**
  - (a) On a noetherian scheme, for a sheaf whose stalks vanish at every geometric point with non-closed
    centre, a class vanishing at every closed point is `0`.
  - (b) The ℓ-primary lift of filed §8 (b), with `ℓ ≥ 1` any integer prime to `n`, not assumed prime: if
    `H¹(B, F)[ℓ^∞]` is finite, so is `Ш(A/K)[ℓ^∞]`. It uses A4 with bound `0`.
- **§9 (a) (the ℓ-primary implication; unconditional).**
  - Data:
    - a base;
    - a commutative group scheme `A` of finite type over `K`;
    - a smooth projective geometrically connected curve `C` over `K` with a `K`-point;
    - `n ≥ 1` with a Witness (`C`, `A`, `n`), or directly étale sheaf maps
      `A_K ⇄ R¹g_*𝔾_m` composing to `n`, where `g : C → Spec K`;
    - `f : X → B` proper and flat with `X` regular, a section, and generic fibre `C`.
  - Prove: for every integer `ℓ ≥ 2` prime to `n`, the characteristic included, finiteness of
    `H¹(B, R(f))[ℓ^∞]` gives finiteness of `Ш(A/K)[ℓ^∞]`. In particular finiteness of `H²(X, 𝔾_m)[ℓ^∞]`
    does. Such `f` exists by Part I §5.1 (a).
  - Route: §§4–8 (filed steps (2)–(9)). The filed step (1), a model from (R₀), is replaced by Part I
    §5.1 (a) (G1).
  - When `A = Jac(C)`, this also follows from Part I §5.1 (b), and the design says so. Its own route is
    the sheaf-level one, which needs neither `A = Jac(C)` nor the isomorphism.
  - Locator: OAI26lib TateShafarevich/PrimaryFiniteness.lean (`finite_primary`, private, lines 35–64).
- **§9 (b) (assembly).** Given §9 (a), §9 (c) and Part II §8 (a), §3 holds.
  - Route (filed): `K` is infinite. Jacobian retracts give `C`, a `K`-point, `n ≥ 1` and a Witness. Pick a
    prime `ℓ > n + p`.
  - Locator: PrimaryFiniteness.lean lines 66–75 (the instance).
- **§9 (c) (ℓ-part of the Brauer group of a surface).** For a finite field `k` of characteristic `p`, `Y`
  smooth projective over `k` of dimension at most two and a prime `ℓ ≠ p`: if `Y_{k̄}` is strong at `ℓ`,
  then `H²(Y, 𝔾_m)[ℓ^∞]` is finite.
  - Route: TwistedBundlesAndHermitianPencils §5.3 (a), then Part I §2.2. The ℓ-part alone also follows
    from the Kummer-kernel statement that #7673 adds to SchemeAndStackFoundations, with
    EtaleCohomologyFoundations §F.3.
  - The library instead takes five classes: the strong statement, weights in degree one, Hochschild–Serre,
    descent and finiteness (Assembly/BirchSwinnertonDyer.lean lines 481–488). The design records them as
    provenance. The last four are theorems:
    - weights: DeligneWeightsAndPurity §4.3;
    - Hochschild–Serre: SchemeAndStackFoundations §2.15 and GaloisActionOnEtaleCohomology §2.5;
    - descent: the norm argument of TwistedBundlesAndHermitianPencils §5.3;
    - finiteness: EtaleCohomologyFoundations §F.3.
- **Additions (each in its home's form, at the end of the named layer, cited by title).**
  - **A1. SchemeAndStackFoundations, Layer 2 (after §2.2): the split low-degree Leray sequence.**
    - For a morphism of sites `f` and an abelian sheaf `A`, there is an exact sequence
      `0 → H¹(Y, f_*A) → H¹(X, A) → H⁰(Y, R¹f_*A) → H²(Y, f_*A) → H²(X, A)`.
    - Given a retraction along a section of `f`, the edge map is onto and `H¹(Y, R¹f_*A)` embeds in
      `H²(X, A)`.
    - Tau Ceti has the five-term exactness: `CategoryTheory.Sheaf.H.lerayEdge_one_injective`,
      `exact_lerayEdge_one_lerayFiveTermMap`, `exact_lerayFiveTermMap_lerayTransgression`,
      `exact_lerayTransgression_lerayEdge_two` (all present at the pin). Only the split clause is new.
  - **A2. SchemeAndStackFoundations, Layer 2 (after §2.15): henselian local rings.**
    - For a henselian local ring `R` with residue field `κ`, restriction
      `H^q(Spec R, K) → H^q(Spec κ, i^*K)` is an isomorphism for every bounded-below complex `K` of
      abelian étale sheaves. No torsion hypothesis is needed.
    - On main, §2.15 has only torsion sheaves (Gabber, Stacks Theorem 59.82.7, Tag 09ZI).
    - Tau Ceti has the strictly henselian vanishing (`CommRingCat.isZero_rightDerived_sheafSections_localClosedPoint_succ`;
      Stacks Lemma 59.55.1, Tag 03QO).
    - Degree zero for all sheaves is Stacks Lemma 59.82.6 (Tag 09ZH). The filed route uses Čech cohomology
      of the Galois coverings `Spec R_L → Spec R`.
  - **A3. SchemeAndStackFoundations, Layer 3 (after §3.4): Pic along flat monomorphisms.**
    - For `X` locally noetherian with factorial local rings and `j : Y → X` a flat monomorphism from a
      noetherian scheme, `j^*` is onto on `Pic`.
    - It generalises `picard_excision_sequence`, which treats open immersions.
  - **A4. SchemeAndStackFoundations, Layer 2 (after §2.14): torsion above the non-torsion locus.**
    - Let `X` have noetherian underlying space and `A` have torsion stalks at every geometric point whose
      centre has closure of dimension `> d`. Then `H^i(X, A)` is torsion for `i > d`.
    - On qcqs `X`, torsion stalks give torsion cohomology.
    - The route goes through sheaves of `ℚ`-vector spaces and Stacks Lemma 59.57.6 (Tag 0DV3).
  - **A5. NeronModelsAndSemistableAbelianVarieties, after §6.4b: the localization description over a
    curve.**
    - Setting: `B` integral, regular, of dimension one and of finite type over `ℤ`, with function field
      `K`, and `A` commutative and locally of finite presentation over `K`.
    - `H¹(B, η_*A) → H¹(K, A)` is injective. It carries the classes trivial at every `Spec κ(v)`
      bijectively onto the classes trivial over every `K_v`, and equally over every `K^h_v`.
    - Over a smooth projective geometrically connected curve over a finite field, this identifies
      `nis(η_*A)` with `Ш(A/K)`.
    - §6.4b on main treats number fields, through Néron models. A5 needs neither Néron models nor
      smoothness.
    - Sources: MilneADT II, Lemma 5.5 and (5.5.1) (pp. 201–202); III, Proposition 9.2 (pp. 295–296); I,
      Remark 3.10 (p. 47). The approximation step is SchemeAndStackFoundations §0.15 for `O^h_v → Ô_v`.
  - **A6 (filed GaloisActionOnEtaleCohomology §2.5 addition): check first, add only the remainder.**
    - The first clause (the Frobenius fibre sequence over a finite field for torsion sheaves) is the
      library's class `HS`.
      - This part's routes do not need it once §9 (c) is cited through TwistedBundlesAndHermitianPencils
        §5.3 (a) and Part I §2.2.
      - Part I §3.3's route already derives the limit sequence it needs from SchemeAndStackFoundations
        §2.15.
    - The second clause (`ℚ ⊗ Pic X ≅ (ℚ ⊗ Pic X^s)^G`) is done inline in
      TwistedBundlesAndHermitianPencils §5.3's norm argument; SchemeAndStackFoundations §3.6 has the curve
      case.
    - The design adds A6 only if a route of this part uses it. Otherwise it records A6 as the library's
      class.
  - **A7 (filed MotivesAndAlgebraicCycles §7.2 addition): mostly owned; not added to
    MotivesAndAlgebraicCycles.**
    - Clause (i), rational surjectivity on the arithmetic `H²` ⇒ `H²(Y, 𝔾_m)[ℓ^∞]` finite, follows from
      the Kummer-kernel statement that #7673 adds to SchemeAndStackFoundations, with
      EtaleCohomologyFoundations §F.3. Part I §2.2 proves a stronger form.
    - Clause (ii) is §9 (a) here.
    - MotivesAndAlgebraicCycles §7.2 records the equivalences as separate proof targets, and Part I's Scope
      already says which arrows Part I proves. The design states (i) as a corollary inside this part, or
      cites it, and states (ii) as §9 (a).
- **Generality.**
  - **G1.** §9 (a) holds without (R₀). Part I §5.1 (a) gives the regular, flat, pointed model for every
    pointed curve over `K`. The filed form, which uses the model of ResolutionInPositiveCharacteristic
    §9.2 (c) given (R₀), is a record only.
  - **G2.** A5 as stated above covers every Dedekind scheme of finite type over `ℤ` and every commutative
    `A` locally of finite presentation. On open subschemes of `Spec O_F` and abelian varieties it agrees
    with NeronModelsAndSemistableAbelianVarieties §6.4b's `L_S(A)`. The design writes that comparison and
    states A5 at this generality, with the function-field Ш as the filed case.
  - **G3.** §§8 (b) and 9 (a) take any integer `ℓ` prime to `n`, `p` included.
  - **G4.** The strongest form of the headline is finiteness of all of `Ш(A/K)`, `p`-part included. It is
    owned by Part I §5.2 given SurfaceTate(p), and planned unconditionally (on the
    TwistedBundlesAndHermitianPencils route) in TwistedBundlesAndHermitianPencilsPartV §13.2. It is not a
    target here.
  - The filed headline stays a final target as filed.
- **Comparisons (no targets).**
  - Filed §1: the library's base, places and completions against Part I's Conventions and §10.4. The
    library's base is a good base.
  - Filed §2 (a)–(c): the library's étale site and `A_s`.
    - Godement cohomology is the SchemeAndStackFoundations section *Godement cochains on the small étale
      site* (PR #7685), `etaleGodement_cohomology`.
    - The library's bridge files are recorded as provenance.
  - Filed §2 (d)–(e): the library's Ш against Part I §4.2 and §10.4.
  - Filed §3 (b), the class `ShaOpen`. The design records its three clauses with their homes:
    - Ш is torsion: Part I §4.2;
    - the window comparison: A5 with MilneADT II, Lemma 5.5;
    - Weil restriction: Shapiro's lemma in ProfiniteCohomology.

    It states none of them as a target unless a route needs one.
  - Filed §10: the manuscript against this part.
    - OAI26TCD §13.1, Lemma 13.1 and Proposition 13.2 (pp. 62–63), with the filed differences (i)–(vii).
    - The manuscript's citations of Tate and of Grothendieck's "Le groupe de Brauer III" (p. 63) are not
      cited here.
    - Part I §§5.1–5.2 own that route.

## Suppliers

On content main unless stated. Merge order: this part comes after Part I and Part II (neither is in the
merge order yet). It also comes after TwistedBundlesAndHermitianPencils (#7673, order 307), whose §§4.2,
5.2, 5.3 and SchemeAndStackFoundations addition it cites. It comes after RankGapsOnThickCrosses (#7685,
order 169) if it cites the Godement and integral-direct-image sections, and after
ResolutionInPositiveCharacteristic (#7690, order 463) if it cites the flat-monomorphism section or
StableReduction §2.9. Otherwise the design cites those statements at their homes and names the pull
requests.

- **DivisorClassesOnSurfacesOverFiniteFields (Part I).** Board PR #40568 at `6f6dd7cbd`:
  - §2.2 (finite Brauer group from divisor Tate);
  - §4.2 (Ш and local conditions);
  - §5.1 (a)–(b) (regular models, Artin–Grothendieck);
  - §5.2 (finiteness of Ш);
  - §§10.1, 10.2 (projectivity, packages, universe invariance);
  - §10.4 (statement-file notions, `Ш(A/K; R)`);
  - §10.6 ((R₀), records only);
  - §10.7 (b) (the joint whose conclusion §3 proves).
- **DivisorClassesOnSurfacesOverFiniteFieldsPartII** (triaged): its notation (commutative group schemes
  over a field) and §8 (a) (Jacobian retracts).
- **SchemeAndStackFoundations:**
  - on main: §§0.9, 0.12, 0.13 (`henselization_recognition`), 0.14 (`henselian_smooth_lifting`), 0.15
    (Néron–Popescu), 0.31, 2.1, 2.2 (`leray_spectral_sequence`), 2.5 (`cohomology_filtered_colimits`), 2.11
    (`hilbert90`, `finite_pushforward_exact`), 2.14, 2.15 (`etale_galois_comparison`,
    `etale_cohomology_limits`, `gabber_affine_proper_base_change`), 2.22, 3.4
    (`classGroup_picard_locallyFactorial`, `picard_excision_sequence`), 3.6;
  - additions in open pull requests, cited by title: *The ℓ-adic Kummer sequence and the Tate module of the
    cohomological Brauer group* (#7673); *Étale direct images along integral morphisms* and *Godement
    cochains on the small étale site* (#7685); *Flat monomorphisms induce isomorphisms of local rings*
    (#7690);
  - Part I's universe-invariance section.

  A1–A4 are added here.
- **NeronModelsAndSemistableAbelianVarieties** §6.4b. A5 is added after it. §6.4b is unchanged at the
  open #6719.
- **GaloisActionOnEtaleCohomology** §§2.2, 2.5 (A6 only if needed).
- **MotivesAndAlgebraicCycles** §7.2 (the recorded equivalences, compared, not extended).
- **AlgebraicModuliForArithmeticGeometry** §7.2 (`universal_functions`) and §7.6.1a (`sectionPicardSplit`,
  compared).
- **ComplexComparisonPartII** §C3.2d.4 (compared).
- **PurityForFlatCohomology** §7.4 (factoriality and strict henselisation of regular local rings).
- **ModularCurves** Layer 0.9 (strict henselisation preserves regularity, through PurityForFlatCohomology
  §7.4).
- **EtaleCohomologyFoundations** §F.3.
- **DeligneWeightsAndPurity** §4.3.
- **AdicCoefficientsAndComparisonsPartII** §0.11 (through Part I §5.1 (a)).
- **ProfiniteCohomology** (continuous cohomology, Shapiro's lemma, torsion of positive-degree cohomology).
- **TwistedBundlesAndHermitianPencils** (#7673) §§4.2, 4.5, 5.2, 5.3 (a).
- **ResolutionInPositiveCharacteristic** (#7690) §§8.1, 9.1–9.3 and StableReduction §2.9: records only.
- **Mathlib** (at the pin):
  - `Sheaf.H`, `AlgebraicGeometry.Scheme.smallEtaleTopology`, `pointSmallEtale`,
    `isConservative_pointSmallEtale`;
  - `ContinuousCohomology.tateShafarevich` (RepresentationTheory/Homological/ContCohomology/Sha.lean);
  - `CommMonoid.primaryComponent` and its additive form (GroupTheory/Torsion.lean:268);
  - `AlgebraicGeometry.Flat.isIso_of_surjective_of_mono` (Morphisms/FlatMono.lean);
  - the valuative criterion (ValuativeCriterion.lean);
  - lifting along adic completions (RingTheory/Smooth/AdicCompletion.lean).
- **Tau Ceti** (at the pin):
  - `GmEtale` (AlgebraicGeometry/Sites/Etale/MultiplicativeGroup.lean);
  - the Leray edge and five-term lemmas (CategoryTheory/Sites/SheafCohomology/Leray/Edge/Basic.lean,
    Leray/FiveTerm/Basic.lean);
  - `CommRingCat.isZero_rightDerived_sheafSections_localClosedPoint_succ`
    (AlgebraicGeometry/Sites/Etale/StrictlyHenselian.lean);
  - `TauCeti.AlgebraicGeometry.AbelianVariety`, `LineBundleClass`.

## Consumers

- **Part I §10.7 (b) and §10.8.** Their joint receives a route here, under Strong(p) in place of `(P_L)`
  and (R). Part I does not cite this part, since that would create a cycle. A later revision of the family
  may record the route in Part I's Downstream consumers.
- **Likely consumers of A1–A5.** These are roadmaps on Brauer groups of fibred surfaces and on Ш over
  function fields:
  - the arrows recorded in MotivesAndAlgebraicCycles §7.2;
  - NeronModelsAndSemistableAbelianVarietiesPartII;
  - arithmetic duality over function fields;
  - any roadmap needing étale cohomology of henselian local rings with non-torsion coefficients, or the
    split Leray sequence of a pointed fibration.
- **TwistedBundlesAndHermitianPencilsPartV §13.2** cites Part I, not this part.

## Sources

| Key | Work | Where read | Licence class | Used for |
|---|---|---|---|---|
| OAI26TCD | OpenAI, *The Tate conjecture for divisors in positive characteristic*, Dec 19, 2026 edition | github.com/openai/math at 25d68c0, paper.pdf | author-page (Apache-2.0) | §13.1, Lemma 13.1 (p. 62), Proposition 13.2 with proof (pp. 62–63): §§3, 10 |
| OAI26lib | OpenAI, formal library, folder lean/OAI | github.com/openai/math at 25d68c0 | author-page (Apache-2.0) | locators of §§1–9 (TateShafarevich/Spec.lean `MinSha`; PrimaryFiniteness.lean; Assembly/BirchSwinnertonDyer.lean) |
| MilneADT | J. S. Milne, *Arithmetic Duality Theorems*, 2nd ed. (2006) | author's page, jmilne.org (CC BY-NC-ND 2.5) | open-repository | I Remark 3.10 (p. 47); II Lemma 5.5 and (5.5.1) (pp. 201–202); III Proposition 9.2 (pp. 295–296): §4, A5 |
| Stacks | The Stacks project, Chapter 59 (Étale Cohomology) | stacks.math.columbia.edu | open-repository | Lemma 59.55.1 (03QO), Lemma 59.57.6 (0DV3), Lemma 59.82.6 (09ZH), Theorem 59.82.7 (09ZI): A2, A4 |

All four are recorded in `packages/DivisorClassesOnSurfacesOverFiniteFieldsPartIII/sources.toml`.
Nothing is missing, and no `needs-references.toml` is written.

- The filing's `build/main.tex` lines are replaced by the PDF's printed numbers above. The PDF page
  numbers equal the printed ones.
- The roadmaps of the tree are cited by section, not as sources.
- Tate (Séminaire Bourbaki 306) and Grothendieck ("Le groupe de Brauer III") are Part I §5.1's sources,
  not this part's.
- The routes of A1, A3 and A6 are the filing's own. A design that wants a printed locator for A1 may use
  the spectral-sequence lemmas that SchemeAndStackFoundations §2.2 already cites (Stacks Section 21.14).

## Risks

- **Part I is not merged.** Its design (#40568) is at FIX-DESIGN~9 under review.
  - The cited ids §§2.2, 4.2, 5.1, 5.2, 10.1, 10.2, 10.4, 10.6, 10.7 may move.
  - The design re-reads Part I's head before citing it.
  - If Part I renames or drops §10.7 (b), the headline is re-anchored to Part I §4.2's Ш directly.
- **Part II is only triaged.** §8 (a) is its planned id. The Part II triage asks its design to keep the
  filed ids or give a table.
- **Supplier pull requests.** The design waits for, or cites at their homes:
  - TwistedBundlesAndHermitianPencils #7673 (the strong property, §5.3, the ℓ-adic Kummer section);
  - RankGapsOnThickCrosses #7685 (integral direct images, Godement cochains);
  - ResolutionInPositiveCharacteristic #7690 (flat monomorphisms; records).

  Their new SchemeAndStackFoundations sections collide in number (§§0.32, 2.26), so they are cited by
  title.
- **Second owners.** The filed §§4–9 and A6–A7 reach conclusions that Part I §§2.2, 5.1, 5.2 and
  TwistedBundlesAndHermitianPencils §5.3 already own or imply.
  - The design must not state `Br(Y) ≅ Ш(J/K)`, finiteness of all of Ш, or Brauer finiteness from
    divisor Tate again.
  - Where a conclusion coincides, the design says it does and gives its own route as an independent
    proof of a more general statement (any commutative group scheme with a retract, ℓ-primary).
  - A5 and NeronModelsAndSemistableAbelianVarieties §6.4b overlap on number rings; G2's comparison
    settles it.
- **The headline is a corollary of owned results.** Under Strong(p), TwistedBundlesAndHermitianPencils
  §5.3 (a) and Part I §5.2 give more. A reviewer may ask why the route is needed. The answer, to be
  written in the README, is that §9 (a) is unconditional and general and is not owned.
- **Foundations at the pins.** Statements needing Mathlib's small étale site but not yet available there:
  - higher direct images `R¹f_*𝔾_m` of étale sheaves;
  - stalks as cohomology of strict localisations;
  - the étale sheaf represented by a group scheme;
  - an étale Ш for non-smooth group schemes. Mathlib's `ContinuousCohomology.tateShafarevich` is
    Galois-cohomological.

  `Suggested.lean` may then state the headline only for abelian varieties, through
  `ContinuousCohomology.tateShafarevich`, with the general forms in the README. No sorry'd data and no
  library class.
- **Hypotheses that must not enter.** (R₀) has no proof outside the library in dimension above three
  (Part I §10.6). (CT), (LB), (EB) and (RE) are theorems with homes and enter only as citations. The only
  named hypothesis is Strong(p). Its only known proof is the manuscript's, through the
  TwistedBundlesAndHermitianPencils series.
- **Sources.** Every cited text was read legally (author pages and the Stacks project). The manuscript and
  library are machine-written and unrefereed.
