Verdict: design
Name: TransferToTheTorus
Base: none
Owner: none

## Scope

TransferToTheTorus is a one-part roadmap in the function-field family around
DivisorClassesOnSurfacesOverFiniteFields (DIV, roadmap PR #8015). It restates, in the shape the formal
library OAI26lib gives them, families of dual abelian schemes over windows, the leading-term statement
`KT(f)` of a family, and the reduction of that statement from every base to the torus in the projective
line over the prime field `𝔽_p`, by Weil restriction along covers étale over a window. It gives a route
through the tree for every step.

Its place in the family. The filing calls it "a supplier of the top". In the tree this holds only as
provenance. DIV proves its joint §10.7(a) (filed "top §12(a)") through the theorem of Kato and Trihan
(DIV §5.3) and assembles its headline in §10.8 (filed "§13"). DIV cites nothing of this roadmap and comes
earlier in the merge order. The formal library obtains its own form of §10.7(a) (FunctionFieldLeadingTermsPartIV
§10, the one-primary class) from six classes, one of which is the transfer class stated here. So DIV is a
supplier of this roadmap, and the link to §10.7 is written in prose only.

The roadmap owns, in the filed layers:

- **Layer 1, statements (filed §1).**
  - Families over a window (a dual pair over `U`, generic groups, Néron models of both, Cartesian
    arrows, the generic pairing `P_η`).
  - Fractions over a commutative ring: product, inverse, cross-equality, series, logarithmic derivative,
    ghost components, value over a field, and leads with their existence and uniqueness. These are the
    definitions of OAI26lib LFunctions/Defs.lean.
  - Trace sums and L-fractions of a group over a scheme for a prime `p`, with the cross-equality of two
    L-fractions.
  - The leading value `lead(f, d)` and the statement `KT(f)`.
  - The torus class and the transfer class.
  - The headline (filed §1(f)).
- **Layer 2, volumes (filed §2).**
  - Structures of Weil restriction along any morphism, defined on points over commutative squares.
  - Tangent maps and the Lie bundle of a restriction.
  - The density `#G(x)/#Tan(G, x)`, with nilpotent invariance and splitting over rings with finite
    discrete spectrum.
  - The Euler factor `q^χ` under a cover.
  - Local volumes over a fibre.
  - The volume transfer (filed §2(f)), which needs no étaleness and no class.
- **Layer 3, the transfer (filed §3).**
  - Sheets of a finite étale map.
  - Restrictions of smooth groups and of abelian schemes.
  - Restricted Néron models.
  - Norms of line classes, applied from SchemeAndStackFoundations §3.5.
  - Norms of pairings and their duality.
  - Traces and L-fractions under restriction.
  - Heights under restriction.
  - The transfer of `KT` along an étale over-cover.
  - `KT` along covers.
  - Spreading, and the proof of the headline.
- **Additions to roadmaps on main** (planned as gaps of the design; see Suppliers for what is already
  stated):
  - Addition (1), ASAM §A6.30;
  - Addition (2), ASAM §A6.31;
  - Addition (3), NM §1.10;
  - Addition (4)(i) and (ii), SSF §4.1.

  The filed Addition (5) is not an addition. Its part (a) is already stated as
  DivisorClassesOnSurfacesOverFiniteFieldsPartIII 2.3(c), and its part (b) is applied by no statement here
  (Suppliers).
- **The general forms G1–G3** (Final targets).

Boundaries.

- **Hypotheses (1)–(9) of the headline are owned at their homes.** They are cited and never planned here:
  - (1) the torus class: stated here as a definition; its derivation from twelve classes is
    FunctionFieldLeadingTermsPartIII §10, a consumer, named in prose only;
  - (2) NeronModelsAndHeightsPartII §1(c);
  - (3) AbelianDualityAndLifting 3.7 (filed "ADL §7");
  - (4) the Weil restriction class. Its home is ASAM §A6.30. The filed "DIV-II §3" is stale:
    DivisorClassesOnSurfacesOverFiniteFieldsPartII names the Weil restriction instance only in its
    Provenance and states no such class;
  - (5) AbelianDualityAndLifting 2.4 (filed "ADL §4");
  - (6) NeronModelsAndHeights §2(b);
  - (7) NeronModelsAndHeights §3(c);
  - (8) NeronModelsAndHeights §1(d)(i);
  - (9) DivisorClassesOnSurfacesOverFiniteFieldsPartIII 2.3(c) (filed "DIV-III §3(b)").
- **Owned by FunctionFieldLeadingTermsPartIV (a consumer), prose only:** the passage from the incomplete
  L-fraction in `z = p^(1−s)` to the complete L-function and to `q`, and the choice of the predicate `Φ`
  in the transfer class.
- **Owned by suppliers, cited:**
  - NeronModelsAndHeights: volumes `volume(G, E)`, over-covers, the line `Line_p` with its torus and
    window, and Néron models and identity models;
  - NeronModelsAndHeightsPartII: Frobenius polynomials and their trace, absolute degrees, heights,
    witnesses and regulators;
  - DivisorClassesOnSurfacesOverFiniteFieldsPartIII: bases, windows, covers of bases and `Ш`;
  - AbelianDualityAndLifting: groups over a base, pairings, dual pairs and `Tan(G, s)`.
- **Boundary with FunctionFieldLeadingTerms (Part I, #45410).** Its filed §1(a) recalls this roadmap's
  fractions but says it *defines* series, logarithmic derivatives and ghost components. Its §§1(b) and
  3(a) prove the calculus of ghost components and the uniqueness of leads. This roadmap needs the ghost
  components for the predicate `IsL` of filed §1(c), which `KT(f)` uses, and it is earlier in the order.
  So it owns those definitions and the two remarks it states:
  - every fraction over a field has exactly one lead;
  - two L-fractions are cross-equal.

  Part I's calculus is not planned here. Part I recalls the definitions and cites the two remarks. This
  is a boundary, not a merge: the overlap is three definitions and two remarks; all of Layers 2 and 3 is
  this roadmap's alone.
- **Direction of supply with NeronModelsAndHeightsPartII.** NH-II is a supplier, for:
  - its §1 (Frobenius polynomials, hypothesis (2));
  - its §3 (heights and regulators);
  - the existence of a height from identity models (§4(b)).

  Its filed §4(b) step (5) takes filed §3(c) of this roadmap (the restricted model) "by name" and calls
  it "after this roadmap in the order of need". That edge makes a cycle. This roadmap keeps §3(a)–(c)
  and Additions (1)–(3), the first and only T1 use of them, and must not supply NH-II. NH-II's weak
  Mordell–Weil step over `K` has a T1 home that needs no restriction (HeightsRationalPointsAndObstructions
  §1.6, which NH-II §4(a) itself names). There, the restricted-model route of the formal library is
  provenance only. If NH-II's design keeps step (5) as a supplier edge, ownership must move the other
  way (Risks).

Organisation and numbering. Keep the three filed layers. Give each filed clause its own section, with
the minor id equal to the position of its letter, so that the consumers' citations resolve:

| Layer | Filed clauses | Sections |
|---|---|---|
| 1 | `§1(a)`–`§1(f)` | 1.1–1.6 |
| 2 | `§2(a)`–`§2(f)` | 2.1–2.6 |
| 3 | `§3(a)`–`§3(j)` | 3.1–3.10 |

Keep the labels "Addition (1)"–"Addition (4)": CrystalsAndSyntomicWindows cites "Addition (4)(ii) in the
Needs of §2". The README's Conventions must print the map from filed `§k(x)` to section ids. G3, if
stated, is a fourth layer: the field form.

Statuses as filed:
- T1: the route is complete from Mathlib, Tau Ceti, the cited sections and the additions;
- "proved in the collection's Lean development": said only of declarations with closed terms in
  OAI26lib Assembly/BirchSwinnertonDyer.lean.

As in AbelianDualityAndLifting, the library works in universe 0 (`Scheme.{0}`), and its statements are
about its own objects. Such a statement reaches the tree's objects only through identifications (DIV-II
1.1), and the statuses must say so.

## Final targets

Locators are files and declarations of OAI26lib at commit 25d68c0, folder
lean/OAI/AlgebraicGeometry/FunctionFieldBSD; closed terms are in Assembly/BirchSwinnertonDyer.lean (ASM).
Every filed line locator was checked at that commit except WeilRestriction/Smooth.lean, which the host
did not serve (report).

**As filed (the library's shape).**

1. *The headline (1.6, filed §1(f); proved in 3.10, filed §3(j)).*
   - Hypotheses: (1)–(9) as listed under Scope.
   - Statement: the transfer class holds. That is, for every base `B` and every predicate
     `Φ(A, D, P, N, M)` on groups over `Spec K`, pairings and Néron models: if `Φ` holds for the generic
     data of every family `f` over every window of `B` with `KT(f)`, then `Φ(A, D, P, N, M)` holds for
     every dual triple `(A, D, P)` over `K` and all Néron models `N` of `A` and `M` of `D`.
   - Locators: class SpreadKT (LFunctions/KT.lean:37–45); instance WeilRestriction/Transfer.lean:408–420,
     with ten class arguments, the ninth being VolumeTransfer, which 2.6 discharges; closed term ASM:450–462.
2. *The volume transfer (2.6, filed §2(f), no hypothesis).*
   - Data: a cover `f : B → C` of bases, windows `s` of `B` and `t` of `C`, an over-cover of `f` from `s`
     to `t`, a smooth group `G` over `X_B`, and a smooth group `H` over `X_C` with a structure of Weil
     restriction of `G` along `f`.
   - Statement: `volume(H, ends of t) = volume(G, ends of s)`.
   - Generality: no étaleness, properness or abelian variety is needed.
   - Locators: class VolumeTransfer (NeronModels/VolumeTransfer.lean:15–20); instance
     NeronModels/VolumeProof.lean:26–34; closed term ASM:446–448.
   - Its steps are final targets of Layer 2: the Lie bundle of a restriction along an affine map (2.2);
     density invariance and splitting (2.3); the Euler factor (2.4); local volumes over a fibre (2.5).
3. *Transfer of `KT` (3.8, filed §3(h)), given (2), (5), (7), (9) and 2.6.*
   - Data: an étale over-cover `u` of a cover `f : B → C` from `s` to `t`; families `F` over `s` and `G`
     over `t`, whose Néron models carry structures of Weil restriction along `f`; `P` on
     `F.N.G × F.M.G` with origin class `0` and generic fibre `F.P_η`; `Q` a norm of `P` with generic
     fibre `G.P_η`.
   - Statement: `KT(G) ⇒ KT(F)` (WeilRestriction/Transfer.lean:305, KT_transfer).
   - Corollary, *`KT` along covers* (3.9, filed §3(i)), given moreover (4) and (6): if `KT` holds for
     every family over `t`, it holds for every family over `s` (Transfer.lean:330, KT_of_cover).
4. *Restricted Néron models (3.3, filed §3(c)), given (4) and (6).*
   - Data: an étale over-cover `u` of a cover `f : B → C` from `s` to `t`; an abelian variety `A` over
     `K_B` with Néron model `N`; an abelian scheme over `U_s` with a Cartesian arrow to `N.G`.
   - Statement: a restricted model of `N` along `f` over `t` exists, with the generic identifications
     `ρ : A′(K_C) ≅ A(K_B)` and `N′.G(X_C) ≅ N.G(X_B)` (WeilRestriction/Neron.lean:29–65).
5. *Duality, traces and heights under restriction.*
   - (3.5(vii), filed §3(e)(vii), given (5).) Over a Noetherian integral `X` with regular local rings,
     along a finite étale `f`, a norm of the pairing of a dual pair is the pairing of a dual pair
     (Norm.lean:474, IsNorm.dual).
   - (3.6, filed §3(f), given (2).) For `f` finite étale and good groups `R`, a restriction of `A`:
     `tr(R_x) = Σ_(f∘y = x) tr(A_y)`; along a finite étale map of windows, `R` and `A` have the same
     L-fractions for every `p` (Transfer.lean:197, trace_fiber; Transfer.lean:218, isL_window).
   - (3.7, filed §3(g), given (7).) `k = h ∘ (ρ × ρ′)` for heights of a restricted pair and of the
     original pair (Transfer.lean:237, height_agrees).
6. *The vocabulary of the acceptance test (1.1–1.5).*
   - Families: DualAbelianFamily.lean:18–45.
   - Fractions, with the remarks on leads: LFunctions/Defs.lean:20–80.
   - Trace sums and `IsL`: LFunctions/L.lean:24, 27.
   - `lead(f, d)` and `KT(f)`: LFunctions/KT.lean:21–31.
   - The torus class: GmKT, KT.lean:33–34; closed term ASM:424–438, taking twelve classes.
   - The transfer class.

**General forms (final targets beside the filed ones).**

- **G1, the headline without its redundant hypotheses.** The transfer class holds given the torus class
  (1), the Frobenius-polynomial hypothesis (2), and (3), (5), (6) as stated at their homes. Hypotheses
  (4), (7), (8) and (9) are not hypotheses:
  - (4) follows from ASAM §A6.30. Representability is Zariski-local on the Noetherian `X`. Over an
    affine open, `Y` is affine, and a group quasi-projective over the affine `Y` has every finite set of
    points in an affine open, which is the criterion of §A6.30. The representing property gives the
    structure of 2.1 on all commutative squares. OAI26lib's term WeilTheory.functionBSD (ASM:71) has no
    class argument.
  - (9) is DivisorClassesOnSurfacesOverFiniteFieldsPartIII 2.3(c), a T1 statement there.
  - (7) follows from (6) (NeronModelsAndHeights §3(c)).
  - (8)(i) has its own route in NeronModelsAndHeights §1(d)(i).

  The design must also drop (3), (5) or (6) where the home proves it by a T1 route at design time:
  AbelianDualityAndLifting's triage records T1 routes for 2.4 and 3.7. The filed headline stays a final
  target as filed. Read with Kato–Trihan (DIV §5.3) and FunctionFieldLeadingTermsPartIV's comparisons,
  the torus class is itself true. No statement here asserts it.
- **G2, `KT` is invariant, not only inherited.** Under the hypotheses of 3.8, `KT(G) ⇔ KT(F)`. The
  converse uses the same identifications (`Ш` by (9); points by `ρ, ρ′`; volumes by 2.6; L-fractions by
  3.6), together with the existence and uniqueness of heights for `F`: the witness of
  NeronModelsAndHeightsPartII §3(c), and the height from identity models (Suppliers).
- **G3, the field form (Milne's invariance).** Let `L/K` be a finite separable extension of function
  fields of bases (in particular the function fields of a cover of bases, ramified or not), and `A` an
  abelian variety over `L`.
  - Statement: the Birch–Swinnerton-Dyer predicate of DIV §4.5 holds for `A` over `L` if and only if it
    holds for `Res_(L/K) A` over `K`.
  - The predicate uses the complete L-function with all Euler factors (DIV §4.3), Néron–Tate heights
    and the regulator (§4.4), Tamagawa numbers and the Lie Euler characteristic (§4.5).
  - Route: Mil72 §1. Points by ASAM §A6.30. `Ш` by DIV-III 2.3(c). Tate modules are induced (ASAM
    §A6.33), so the local factors agree place by place (Mil72 Proposition 3). Local Néron models are
    restrictions (Addition (3)), and the local factors of the volume agree also at ramified places (2.3,
    2.5; Mil72 Proposition 2). The Lie Euler characteristic by 2.2 and 2.4. Regulators by 3.7 (Mil72
    Proposition 5).
  - Why it is more general: in the family form of 3.8 the over-cover must be étale over the window,
    because a family needs abelian schemes over the window (ASAM §A6.32 (2)). The field form needs only
    separability: along an inseparable extension the restriction is not an abelian variety (Mil72,
    p. 178).
  - No roadmap on main or at an open head states this theorem (report).

## Suppliers

On main (all earlier than any open roadmap):

- AbelianSchemesAndArithmeticModuli:
  - §A6.30 (Weil restriction, the scheme criterion; home of Addition (1) and of hypothesis (4));
  - §A6.31 (splitting over separable field extensions; home of Addition (2));
  - §A6.32 (1) (restriction of an abelian scheme along a finite étale map, used in 3.2(ii)), and (2)
    (the non-example along a non-étale map);
  - §A6.33 (Tate module of a restriction; comparison in 3.8 and G3).
- NeronModelsAndSemistableAbelianVarieties:
  - §1.1 (the Néron mapping property);
  - §1.2 (Néron models);
  - §1.8 (abelian schemes are Néron models);
  - §1.9 (existence over Dedekind bases);
  - §1.10 (étale base change; home of Addition (3)).
- SchemeAndStackFoundations:
  - §2.11 (`finite_pushforward_exact`);
  - §3.3 (`vectorBundleDegree` with `_det`);
  - §3.4 (Picard groups);
  - §3.5 (`lineBundleNorm` with `_det`, `_baseChange` and `lineBundleNorm_divisor`). 3.4, filed §3(d),
    must define `N_f` as this `lineBundleNorm` and use `_det` for the formula
    `N_f(x) = det f_*L_x − det f_*O`. `lineBundleNorm_divisor` gives the degree clause directly, since
    the push-forward of a place keeps its absolute degree.
  - §4.1 (`IsThickening.factor_firstOrder`, `FormallySmooth.of_smooth`, `smooth_iff_formallySmooth`,
    `smooth_lifting_torsor`; home of Addition (4)).
- FunctorOfPoints §5.1: tangent spaces by dual numbers, the base of `Tan(G, s)` in 2.2. AbelianDualityAndLifting's
  triage also requires this citation.
- SelmerIwasawaCohomology §2.27 (points, Selmer groups and `Ш` of a restriction, number fields only;
  comparison in 3.8). CohomologyOfGroupSchemesAndCurrentAlgebras §5.1 (`Lie(Res_(B/k) G_B) ≅ B ⊗ 𝔤` over
  a field of characteristic zero: a special case of Addition (1)(b)). Both are cited in comparisons only.
- AdelicAlgebraicGroups §2.5 (*tamagawa-restriction-scalars*: Tamagawa numbers of reductive groups over
  number fields under restriction): the adelic analogue of 2.6, in prose only. ReductiveGroupsPartII
  RG2.0a (affine Weil restriction; its scope excludes non-affine schemes, among them Néron models).

Open roadmap pull requests earlier in the merge order (cite at their heads; the filed ids are stale):

- DivisorClassesOnSurfacesOverFiniteFields (PR #8015, order 536):
  - §10.4: bases and the function-field notions;
  - §§4.1–4.5: for G3;
  - prose only: §5.3 (Kato–Trihan), §10.6 ((R₀); filed "§5(b)"), §10.7 (joints; filed "§12(a)") and
    §10.8 (filed "§13").
- DivisorClassesOnSurfacesOverFiniteFieldsPartIII (PR #8864, order 537):
  - 1.1: bases, places, windows, covers of bases, finiteness of points over a finite local ring; filed
    "DIV-III §§1, 1(c)".
  - 1.2: the étale sheaf of a group and `Ш`; filed "§2(d)".
  - 2.3: the class ShaOpen; filed "§3(b)". Its clause (c) is hypothesis (9), and it already states
    Addition (5)(a): `Ш(R/K) ≅ Ш(A′/K′)` for every cover of bases and every group of finite type whose
    restriction exists. It handles inseparable `K′/K` through `K′ ⊗_K K_w`.
  - Its addition SchemeAndStackFoundations §3.9 (Pic onto along flat monomorphisms). Filed as "the
    addition to SSF §3.4 written in DIV-III §6"; used in 3.9 and 3.10.
- DivisorClassesOnSurfacesOverFiniteFieldsPartII (PR #8589, order 538): 1.1, points, groups over a field
  and Lie algebras, and the identifications. It states no Weil restriction class (see hypothesis (4)).
- ResolutionInPositiveCharacteristic (PR #7690): §8.1, (R) ⇒ (R₀) (filed "RPC §3"). Provenance only: it
  enters the closed terms of (2), (5), (6), (9), never a route here.

Board targets and designs earlier in the merge order (not yet roadmap PRs; while they are board-only, cite
their ids bare, without `§`, on Needs and Dependencies lines; re-read their ids at design time):

- AbelianDualityAndLifting (DESIGN #45481). Its numbering keeps the filed minor ids:
  - 1.1: groups over a base, good groups, abelian schemes, sections, Cartesian arrows, pairings,
    biadditivity, duality, dual pairs, `Tan(G, s)` with its Addition 8; filed "ADL §1(a), (b), (g)".
  - 2.4: the class of the dual, with the clauses (product) and (descent); filed "§4".
  - 3.7: openness of duality; filed "§7".
- NeronModelsAndHeights (TARGET #45398, claimed):
  - §1(b): `Line_p` with its torus and window;
  - §1(c): over-covers;
  - §1(d)(i): covers étale over the torus;
  - §2(a), (b): Néron models and their class, with quasi-projectivity (2) and the abelian open (3);
  - §3(b), (c): identity models;
  - §4(c): `Lie(G)`, `χ(G)`, `vol_v`, `volume(G, E)`.
- NeronModelsAndHeightsPartII (TARGET #45399, claimed):
  - §1(a)–(d): Frobenius polynomials, the trace (the sum of the geometric-Frobenius eigenvalues on
    `V_ℓ`, which makes `X = p^(1−s)` the right variable), hypothesis (2);
  - its §1 addition (2) to SSF §3.4, used in 3.5(vi);
  - §3(a)–(d): absolute degree, heights, witnesses, regulators;
  - the existence of a height for a dual triple from identity models. The filing cites "steps (1)–(3)
    of the route of §4(b)", which are route steps, not a statement. The design must cite a statement:
    NH-II's addition HeightsRationalPointsAndObstructions §1.11a, or an existence clause of §4(b) that
    does not import weak Mordell–Weil. Failing that, it states the existence here in 3.7 with those
    steps as its route (OAI26lib Heights/Variants.lean:40, Heights/Extension.lean:38, 50, 63).

Merge order: after DivisorClassesOnSurfacesOverFiniteFieldsPartII, AbelianDualityAndLifting,
NeronModelsAndHeights and NeronModelsAndHeightsPartII; before every consumer below.

Pinned libraries (each checked at the pin):

- Mathlib:
  - `PowerSeries.invOfUnit`, `PowerSeries.derivative`, `GaloisField` (1.2–1.3);
  - `AddCommGroup.primaryComponent` (the additive form of `CommGroup.primaryComponent`, for `Ш[ℓ^∞]`);
  - `Submodule.torsion`, `Matrix.reverse_charpoly`;
  - `AlgebraicGeometry.Scheme.Hom.finrank` (constant rank of a normable map).
- Tau Ceti, filed (all at the cited files):
  - `AlgebraicGeometry.Scheme.Hom.cohomologyPushforwardIsoOfIsAffineHom` (2.4);
  - `TauCeti.Algebra.WeilRestriction.instSmooth` (the affine case of Addition (1)(a)), with the affine
    `TauCeti.Algebra.WeilRestriction` and its `homEquiv`, `instFinitePresentation`, the étaleness file
    and `baseChangeAlgEquiv`;
  - `TauCeti/RingTheory/WeilRestriction/BaseChangeSplitting.lean` (the affine splitting over a field);
  - `NeronMappingProperty.pullback` (smooth base change of the Néron property);
  - `IsDedekindDomain.HeightOneSpectrum.adicCompletionSemilocalEquiv`,
    `TauCeti.isDedekindDomain_integralClosure_adjoin`, `TauCeti.IsIntegralClosure.finite_adjoin`
    (filed for Addition (5); no longer needed once (5)(a) is cited);
  - `FiniteLocallyFreeSheaf.FixedRank.vectorBundleDegree`.
- Tau Ceti, found here:
  - `TauCeti.FunctorOfPoints.weilRestriction` with `weilRestrictionBasePointsEquiv` (presheaf Weil
    restriction, `R(X) = G(Y)` on points);
  - `TauCeti.FunctorOfPoints.isSheaf_weilRestriction` (Zariski sheaf property, for the gluing in G1);
  - `AlgebraicGeometry.Scheme.Hom.exists_split_of_isFinite_of_etale` (finite étale schemes over a field
    split after a finite Galois extension; the field case of Addition (2)).

The additions, each searched in the libraries, the supplier's own text and all roadmaps (report):

- **Addition (1), to ASAM §A6.30 (smoothness and Lie module of a restriction).**
  - (a) is stated only for affine schemes (Tau Ceti `instSmooth`; ReductiveGroupsPartII RG2.0a). The
    scheme case is the addition.
  - (b) is stated only over a field of characteristic zero, for `G_B` coming from the base
    (CohomologyOfGroupSchemesAndCurrentAlgebras §5.1).
  - No library or roadmap has tangent spaces of a Weil restriction. Record the whole of (b).
- **Addition (2), to ASAM §A6.31 (étale-local splitting over any base).**
  - Stated over fields only: ASAM §A6.31 (separable), the Tau Ceti splitting files.
  - The first clause is Stacks, tag 04HN, which no roadmap states.
  - Record the whole statement.
- **Addition (3), to NM §1.10 (Néron models under restriction along a finite flat cover).**
  - NM §1.10 is étale base change; Tau Ceti has smooth base change.
  - RationalTwoTorsionTwoConverse §4.5 (3), at an open head, uses the local case for an elliptic curve
    along a ramified quadratic extension as a route step, without a general statement.
  - (b)'s first clauses are ASAM §A6.32 (1). Record (a) whole and the rest of (b).
  - Source: BLR90 §7.6; Mil72 Proposition 2 for the local case.
- **Addition (4), to SSF §4.1.**
  - (i) Points of a smooth scheme over a finite local ring: no statement anywhere. Whole addition, by
    `smooth_lifting_torsor`; Mil72 p. 180 uses the same count.
  - (ii) Jouanolou's affine torsor under a vector bundle: no statement anywhere (MotivesAndAlgebraicCycles
    mentions "a Jouanolou torsor" in prose). Whole addition; source Jou73 Lemme 1.5.
  - No T1 route of this roadmap needs (ii): 3.2(i) needs neither (ii) nor quasi-projectivity. It is the
    device of the formal library's route and is cited by CrystalsAndSyntomicWindows Parts I and III, so
    keep it as filed, applied to the recorded route of 3.2(i).
- **Addition (5), to SIC §2.27.**
  - (a) is DIV-III 2.3(c): cite it, not an addition. Every finite extension of global function fields is
    the extension of function fields of a cover of bases.
  - (b), points and Selmer groups for separable extensions of function fields, is applied by no
    statement or route here (the comparison remark of 3.8 needs only (a)). Do not write it unless a
    section applies it.

## Consumers

Board targets that cite this roadmap (filed `§` ids, which the design's map must carry):

- FunctionFieldLeadingTerms (#45410): §§1(a)–(c), the fractions of §1(b) (recalled in its §§1(a), 3(a)),
  and `IsL` of §1(c) in its §5.
- FunctionFieldLeadingTermsPartII (#45411): §1(a).
- FunctionFieldLeadingTermsPartIII (#45412): §§1(a), (c)–(f); it derives the torus class (§1(e)).
- FunctionFieldLeadingTermsPartIV (#45413): §§1(a)–(f), 2(f) (VolumeTransfer, SpreadKT, GmKT).
- CrystalsAndSyntomicWindows (#45401) and Part III (#45403): §2, Addition (4)(ii), at SSF §4.1.
- CrystalsAndSyntomicWindowsPartV (#45405): §1(c), the trace sum.
- CrystalsAndSyntomicWindowsPartVII (#45407): §1(a).
- NeronModelsAndHeightsPartII (#45399) names §3(c) in its §4(b) step (5): the cycle of Scope and Risks.
  NeronModelsAndHeights (#45398) names §§2(e), (f), 3(c), (h)–(j) as users of its over-covers (correct
  direction). AbelianDualityAndLifting lists this roadmap among its consumers.

Through FunctionFieldLeadingTermsPartIV §10 the family reaches the formal library's form of DIV §10.7(a);
that is prose there.

## Sources

- **OAI26lib** (certified, author page; same key as the family's manifests). OpenAI, the formal library of
  github.com/openai/math, folder lean/OAI at commit 25d68c0, Apache-2.0, machine-written and unrefereed,
  read as text.
  - Cited by file and declaration (the filed Source lines). All were checked at that commit except
    WeilRestriction/Smooth.lean (HTTP 503 on four attempts): its filed locators 14 (nilLift) and 33
    (smooth) are unverified.
  - The closed terms: SpreadKT ASM:450–462 with ten arguments; VolumeTransfer ASM:446–448 with none;
    GmKT ASM:424–438 with twelve; ShaOpen ASM:199–211, through Resolution.Available.
  - WeilTheory ASM:71 and BaseTools ASM:185 have no class argument. Neron and FFPoly.Available pass
    through Resolution.Available, and DualTheory through PicCore.Picard.
- **OAI26TCD** (certified, author page; same key). OpenAI, *The Tate conjecture for divisors in positive
  characteristic*, December 19, 2026 edition. Provenance only: its one mention of restriction of scalars
  is in the paragraph after Definition 3.7 (Roots along a divisor), printed p. 20. It concerns invariants
  of a finite diagonalizable group along a finite free algebra. The filing's "printed text l.1037" is a
  line of the filer's own extraction and must not be cited in the README.
- **Mil72** (certified, author page, OCR of the published scan). J. S. Milne, *On the arithmetic of
  abelian varieties*, Invent. Math. 17 (1972), 177–190. It is the classical source for the whole
  reduction and for G3, with matching locators:

  | Locator | Content |
  |---|---|
  | §1 (a) Points, p. 178 | Points of the restriction |
  | Remark, p. 178 | Inseparable restriction is not an abelian variety |
  | Proposition 2, p. 180 | Local Néron models and local factors, ramified case included |
  | Proposition 3, p. 181 | L-functions |
  | Proposition 5 and Corollary, pp. 181–182 | Heights and regulators |
  | Lemma, p. 182 | `P_M(q^(−1)) = #M(k)/q^d` for smooth connected commutative `M` |
  | Theorem 1, p. 182 | BSD for `A` over `L` iff for `Res_(L/K) A` over `K` |
  | Corollary, p. 183 | Reduction to a rational function field |
- **Stacks** (certified, open repository): tag 04HN, finite étale morphisms are étale-locally split, for
  Addition (2).
- **BLR90** (uncertified, paywalled, cited by locator). Bosch–Lütkebohmert–Raynaud, *Néron Models*,
  §7.6: Theorem 4, Proposition 5, and Proposition 6 (Néron models under Weil restriction), for
  Additions (1) and (3). The number of Proposition 6 was not checked against the text.
- **Jou73** (uncertified, paywalled, cited by locator). Jouanolou, LNM 341 (1973), Lemme 1.5, for
  Addition (4)(ii).
- No text is requested: `needs-references.toml` is not written. The filing cites no paper. The routes of
  §§2–3 and of the additions are written in the filing, and Mil72 and Stacks cover the known statements.

## Risks

- **The cycle with NeronModelsAndHeightsPartII.** NH-II's filed §4(b) step (5) takes filed §3(c) by name,
  while this roadmap needs NH-II §§1, 3 and the existence of heights.
  - Preferred resolution: NH-II routes weak Mordell–Weil over `K` through HeightsRationalPointsAndObstructions
    §1.6 and keeps the restricted-model route as provenance.
  - Otherwise ownership of filed §3(a)–(c), with Additions (1)–(3), must move to NH-II, before its §4(b).
    3.3 needs only NeronModelsAndHeights §§1–2, ASAM, NM and SSF. In that case this roadmap cites them
    there and keeps §§1, 2, 3(d)–(j).
  - The design must check NH-II's triage or design at its head and must never write NH-II as a consumer
    on a Needs line. A maintainer should see this.
- **Suppliers not on main.** AbelianDualityAndLifting, NeronModelsAndHeights and NeronModelsAndHeightsPartII
  are board-only, with their numbering still to be fixed: cite bare ids until each is a roadmap PR.
  DIV, DIV-II and DIV-III are draft PRs whose numbering differs from the filed text (the map under
  Suppliers). The filed "DIV-II §3" for hypothesis (4) points at nothing.
- **Additions to roadmaps on main.** Four additions (to ASAM twice, NM, SSF) are `gaps` entries at the
  design stage. Needs lines name "<Supplier> Layer k"; the exact `§` ids go in Dependencies and routes.
  Consumers cite "Addition (4)(ii)", so the label must survive.
- **Consumers named in the filing.** FunctionFieldLeadingTermsPartIII and PartIV (the torus class, the
  passage to the complete L-function, `Φ`) and CrystalsAndSyntomicWindows appear in the filed Scope and
  routes. They belong under Downstream consumers only: on a Needs line they make cycles.
- **The FunctionFieldLeadingTerms boundary.** If Part I's design keeps "defined here" for series, ghost
  components and lead uniqueness, the family has two owners of the same definitions. This roadmap's
  README should state its ownership in Scope, and Part I's design should recall them.
- **Acceptance test.** Every headline is about the library's own objects:
  - functors of points, Cartesian arrows, families;
  - `Ш` (DIV-III 1.2), heights and regulators (NH-II), volumes (NeronModelsAndHeights);
  - none of which is in the pinned libraries.

  `Suggested.lean` must state headlines that need only simple definitions:
  - the lead and cross-equality facts of 1.2 (Mathlib polynomials and power series);
  - the point count of Addition (4)(i) and the density facts of 2.3 (Mathlib schemes, Tau Ceti
    thickenings);
  - the identification `R(X) ≅ G(Y)` of a Weil restriction structure;
  - G3 or the headline only if their notions can be defined simply.

  It must have no sorry'd data, import only the Mathlib and Tau Ceti modules it uses, and have no
  `set_option`.
- **Identification gap.** T1 routes prove the statements for the tree's objects. The library's objects are
  reached only through DIV-II 1.1's identifications, which nothing proves; the statuses must say so.
- **Hypothesis (2) stays a hypothesis.** NeronModelsAndHeightsPartII says no part of the family proves the
  Frobenius-polynomial hypothesis; G1 cannot remove it unless its home addition is T1.
- **G3 size.** The field form adds a layer that compares with DIV §§4.1–4.5 (complete L-functions,
  Tamagawa numbers, the Lie Euler characteristic over the constant field). The volume of 2.6 is in the
  prime-field normalisation, so the comparison must track `q` against `p`, as filed 3.10 remarks.
- **Unverified locators.** WeilRestriction/Smooth.lean (two locators). BLR90 Proposition 6 (paywalled).
- **Size.** Three layers, 22 sections and four additions, with every general theorem homed on main or in a
  family PR. No foundation is far above the library. The heaviest new pieces are Addition (1)(b) (Lie
  module of a restriction over a scheme) and the norms of pairings (3.5).
