Verdict: design
Name: AbelianDualityAndLifting
Base: none
Owner: none

## Scope

AbelianDualityAndLifting is Part I of a two-part roadmap; Part II is the open board target
TARGET-AbelianDualityAndLiftingPartII (#45397: universal vector extensions in cocycle form, lifting
along henselian surjections, models over weakly complete rings), which consumes this part and is
not merged into it. The family serves DivisorClassesOnSurfacesOverFiniteFields (DIV, roadmap PR
#8015): the formal library behind DIV §10.7 (the joints of the formal route; filed "top §12(a)")
proves its statements on abelian varieties over global function fields through the classes
restated here. Like DivisorClassesOnSurfacesOverFiniteFieldsPartII (DIV-II, PR #8589), this
roadmap restates, in the shape the formal library OAI26lib gives them, statements about the
library's own abelian varieties and abelian schemes, each with a route through the tree.

The roadmap owns:

- **Objects over a base (filed §1).** Commutative groups over an arbitrary scheme `S` given by
  their points over every ring-valued point of `S` (the base-`S` form of DIV-II §1.1); good groups;
  abelian schemes in the library's sense (good and projective in the sense of DIV §10.1); sections
  over `s : X → S`; Cartesian arrows. Pairings `P ∈ Pic(G ×_S H)` with their values `P(x, y)`,
  pullback, exchange and base change; biadditivity; duality by `P` over a field (DIV-II §1.2(b));
  dual pairs (fibrewise duality only); rows, same row, faithful pairings, adjoint pairs, the
  consequences of the representing predicate of DIV-II §1.2; tangent modules `Tan(G, s)` by dual
  numbers. The comparison of library abelian schemes with ASAM §A0.1 abelian schemes (one
  direction argued, the converse only for those with a closed immersion into `S × ℙ^N_ℤ`).
- **`h¹(A, O_A) = dim A` (filed §2)** for every abelian variety over every field, as the two
  classes (upper bound, lower bound) of the library.
- **The isogeny class (filed §3)**, fourteen fields over a field, two of them over a locally
  Noetherian base.
- **The class of the dual (filed §4, headline)**, sixteen fields.
- **Frobenius and Verschiebung (filed §5)** along the `n`-fold absolute Frobenius: existence and
  uniqueness of `V`, the adjunction of `F` and `V` for a biadditive class, the degree of `V`.
- **Biextensions by `𝔾_m` (filed §6)** in the library's frame coordinates (gaps, unit families,
  gauges, bends), their classes, row extensions, and the two extension criteria (divide, realize).
- **Openness of duality (filed §7).**
- **Eight additions to roadmaps on main** (filed Additions 1–8, homes ASAM, ShimuraCompactifications,
  GroupSchemesOverABase and SchemeAndStackFoundations), planned as gaps of the design, with the
  clauses that are already stated cited instead (see Suppliers).

Boundaries.

- Every general theorem with a home is cited and applied, not planned again: the dual abelian
  scheme, Poincaré bundle, Mumford map, polarizations, isogenies over a base, Cartier-dual kernels,
  Weil pairings and torus extensions (AbelianSchemesAndArithmeticModuli (ASAM) Layers A0–A3, A6,
  §§A4.4, A4.5a, A7.2); Frobenius and Verschiebung of flat finitely presented commutative group
  schemes at level `p` (ShimuraCompactifications §6.18); Picard functors of pointed varieties,
  their representability, the tangent class, abelian quotients and splitting (DIV-II §§1.1, 1.2,
  2.3, 2.4, 3.6); projectivity, `Dual(D, L)` and (R₀) (DIV §§10.1, 10.4, 10.6); tangent spaces by
  dual numbers (FunctorOfPoints §5.1); the pinned Tau Ceti API of isogenies and images of abelian
  varieties and abelian schemes (Suppliers).
- Nothing on Néron models, weakly complete rings, universal vector extensions, crystals or `Ш`:
  those are Part II and the sibling targets listed under Consumers.
- Resolution enters only as provenance: the closed term of the class of the dual passes through
  the library's representability class, whose term uses (R₀) of DIV §10.6 (derived from (R) by
  ResolutionInPositiveCharacteristic §8.1; the filing's "§3" is stale). No statement here assumes
  (R) or (R₀), and the T1 routes through ASAM need neither.
- The two filed remarks naming FunctionFieldLeadingTermsPartIV (§§1(a), 4) point to a consumer
  (that target cites this roadmap's §1); they belong under Downstream consumers only.

Organisation and numbering. Layers as filed: Layer 1 (objects and `h¹`): 1.1, 1.2; Layer 2
(isogenies and duality over a field): 2.3, 2.4; Layer 3 (Frobenius, biextensions, spreading over a
base): 3.5, 3.6, 3.7. The filed `§N` becomes the section with minor id `N`, and filed clause letters
and field labels are kept (`§1(g)` = 1.1(g), `§4 (torsion)` = 2.4 (torsion), `§6(e)` = 3.6(e)).
Fourteen sibling targets cite this roadmap by filed `§N(x)` and by "Addition n" (Consumers), so both
the numbering and the addition numbers must survive the design.

Statuses as filed: T1 (route complete from Mathlib, Tau Ceti, the cited roadmaps with the
additions, earlier sections) reaching the library's statements only through the identifications of
DIV-II §1.1, which are not proved anywhere; T2 (exact statement, the library's route). The library
works in universe 0 (`k : Type`, `Scheme.{0}`): a statement made in one universe must say that
"proved in the collection's Lean development" refers to the universe-0 case.

## Final targets

Locators are files and declarations of OAI26lib at commit 25d68c0, folder
lean/OAI/AlgebraicGeometry/FunctionFieldBSD (FF below), closed terms in FF/Assembly/BirchSwinnertonDyer.lean
(ASM). All filed line locators were checked against that commit (report).

**As filed (the library's shape).**

1. *The class of the dual (2.4, headline; FF/AbelianVarieties/DualSpec.lean, class DualTheory;
   closed term DualTheory.functionBSD, taking RigidTheory, PicCore.Picard, PicCore.Tangent and
   AVUpper).* For every field `k` and abelian varieties over `k`: (existence) every `A` has `(D, P)`
   with `A`, `D` in duality by `P`; (pair) duality makes `(A, D, P)` a dual pair over `Spec k`;
   (swap) `D`, `A` are in duality by `P^t`; (dim) `dim D = dim A`; (isogenous) some isogeny
   `A → D`; (polar) every `L ∈ Pic A` has `f : A → D` with `P(x, f y) = (x+y)^*L − x^*L − y^*L`
   for all sections; (diagonal) for such `f`, `(1, f)^*P = L + [−1]^*L`; (injective rows) on
   `D(k)`, and after every base change `S → Spec k`; (torsion) `n ≠ 0`, `nL = 0` give `y ∈ D(k)`
   with `ny = 0` and row `L`; (universal) every biadditive `Q` on `A × B`, `B` an abelian variety,
   is `(1 × g)^*P` for exactly one `g : B → D`; (product) duality of finite product families;
   (descent) duality descends along every field extension for biadditive `P`; (split) a closed
   immersion `i : A → B` has `r` with `r ∘ i = [n]`, `n ≠ 0`; (cube) the parallelogram identity
   for every `L` and all sections; (multiplication) over every locally Noetherian `S`, `[n]` is an
   isogeny of every abelian scheme, `n ≠ 0`. (The library takes `n` natural in torsion, split and
   multiplication; the integer forms follow with `[−1]`.)
2. *The isogeny class (2.3; FF/AbelianVarieties/IsogenySpec.lean, class IsogenyTheory; closed term
   IsogenyTheory.functionBSD, no class argument).* The fourteen fields of filed §3: image, flat,
   finite, finiteness criterion, surjectivity criterion, dim, killed, quasi-inverse, positive degree,
   rank, residue degree, degree of a composite (over a field), étale multiplication and the
   fibrewise criterion (over a locally Noetherian base).
3. *`h¹ = dim` (1.2; FF/InfinitesimalLifting/HopSpec.lean, classes AVUpper and AVLower; closed
   terms AVUpper.functionBSD given RigidTheory, AVLower.functionBSD given the tangent class and the
   class of the dual).* For every field `k`, every abelian variety `A` and every point `x`:
   `h¹(A, O_A) ≤ rdim_x(A)` and `rdim_x(A) ≤ h¹(A, O_A)`.
4. *Frobenius and Verschiebung (3.5).* (a) For `p = 0` on `S`, `G` smooth over `S`, `c : H → G`
   Cartesian along `F_S^n`: a homomorphism `V_c` with `V_c ∘ F_c = [pⁿ]_G`, `F_c ∘ V_c = [pⁿ]_H`,
   natural, and unique with the first identity (FF/RelativeFrobenius/Versch.lean). (b) For `S`
   locally Noetherian, abelian schemes `A`, `D`, `P` biadditive and Cartesian arrows along `F_S^n`:
   `(1 × V_d)^*P = (F_a × 1)^*P′` and `(1 × F_d)^*P′ = (V_a × 1)^*P` (FrobSpec.lean, class
   FVAdjunction; closed term given RigidTheory). (c) Over a field of characteristic `p`, `V_a` is an
   isogeny of degree `(pⁿ)^dim A` (VerschSpec.lean, class VerschDegree; closed term given
   RigidTheory, the class of the dual and (b)).
5. *Biextensions and the extension criteria (3.6).* (a)–(d): the frame dictionary, biextensions
   `(L, l, r)`, gauges, bends, classes (biadditive; a bend gives an adjoint pair; given RigidTheory,
   every biadditive class on two abelian schemes is a biextension class and bends exist for matching
   classes), row extensions with their operations and the lifting criterion, all over `Spec k`
   locally Noetherian, `k` a commutative ring. (e) (ExtensionSpec.lean, class ExtensionCriteria;
   closed term given RigidTheory and the class of the dual) for a biextension `B` of `(A, D)` whose
   class makes a dual pair and `n ≠ 0`: (divide) a lift of `A[n] → A` to a row extension of `B^t`
   at `y` gives `z` with `nz = y`; (realize) every character `c` of `A[n]` gives `y` with `ny = 0`,
   `y = 0` only if `c = 0`, and a homomorphism `A → E` over `[n]` restricting to `c`.
6. *Openness of duality (3.7; PairSpec.lean, class PairSpreadTheory; closed term given RigidTheory
   and the class of the dual).* For `S` locally Noetherian with `p = 0`, abelian schemes `A`, `D`,
   `P` biadditive and a field point `u` with `A_k`, `D_k` in duality by `P_k`: an open `U ∋ u(*)`
   over which every base change is a dual pair.
7. *Objects and bridges (1.1).* The definitions of filed §1 and the proved clauses (c)–(g), with the
   coverage statement (every proper geometrically integral group object over a field is a library
   abelian variety, by JacobianChallenge §E.2).

**General forms (final targets beside the filed ones).** The filing itself writes the general
statements as Additions 1–8 (Suppliers gives each home and what is already stated). Two further
generalisations should be made explicit by the design:

- *G1, the isomorphism and duality loci are open and closed.* For abelian schemes `A`, `B` over any
  `S` and a homomorphism `f`, the set of `s` with `f_s` an isomorphism is open and closed, and `f`
  is an isomorphism over it; so over a connected base one isomorphic fibre makes `f` an isomorphism.
  Route: open by Addition 1; stable under specialisation because, for `S` locally Noetherian, a
  specialisation is realised by a discrete valuation ring, the inverse on the generic fibre extends
  uniquely over it (ASAM §A1.8(2)), and uniqueness of extensions makes both composites the
  identity; an open subset of a locally Noetherian scheme stable under specialisation is closed;
  the general base by Noetherian approximation. Applied to the classifying homomorphism (Addition
  2), the duality locus is open and closed, so for `S` locally Noetherian filed §7 holds with `U`
  the connected component of `u` and with no hypothesis on the characteristic. The filed openness
  (Additions 1, 2 and §7) stays a final target as filed.
- *G2, base hypotheses the library adds.* The general forms drop: "locally Noetherian" in §3
  (étale multiplication; Addition 6, any base) and §4 (multiplication; ASAM §A3.2(1), any base);
  "locally Noetherian" in §5(b) (the route by descent characters uses Addition 3(i) and ASAM
  §A0.3(1), both over any base of characteristic `p`); "over a field" in §5(c) (Addition 3(ii):
  `V` is an isogeny of degree `p^{ng}` over any base); "Spec of a locally Noetherian ring" in §6
  (Addition 7, any scheme `S`); "`p = 0`" in §7 (Addition 2).

## Suppliers

On main (all earlier than any open roadmap):

- AbelianSchemesAndArithmeticModuli: §A0.1 (abelian schemes, points API), §A0.3 (universal
  functions, rigidified Picard), §A1.1, §A1.2 (rigidity), §A1.3 (invariant differentials), §A1.5
  (cube), §A1.8 (extension over Dedekind bases, for G1), §§A2.1–A2.5 (Raynaud representability,
  dual and Poincaré bundle with base change and products, Mumford map, ample cohomology,
  polarizations), §A2.10, §§A3.1–A3.3, §A3.5 (dual isogeny, Cartier-dual kernel, Weil pairing with
  the evaluation convention), §A4.4, §A4.5a, §A6.1, §A6.3, §A6.5, §A6.16, §A7.2 (torus extensions,
  inverse-Poincaré sign).
- AlgebraicModuliForArithmeticGeometry §7.2 (`universal_functions`, the base form of (Rig)).
- SchemeAndStackFoundations §1.15 (torsors), §3.8 (`invariant_differentials`), §4.1
  (`smooth_lifting_torsor`, `etale_iff_formallyEtale`).
- GroupSchemesOverABase Layer 5 (home of Addition 6).
- FunctorOfPoints §§4.4, 5.1 (tangent spaces by dual numbers, module structure,
  `tangentSpaceEquivDifferentials`); filed §1(g) must cite it.
- ModularCurves §0.2 (Cartier duality; Deligne's theorem that a finite locally free commutative
  group scheme is killed by its rank), §0.10 (quotients).
- JacobianChallenge §§E.1, E.2, E.3, E.5, E.7 (`multiplication_etale_iff`).
- EllipticSurfacesAndUniruledness §0.4 (coherent Künneth; the library's route of §2(a) only).
- ShimuraCompactifications §6.18 (`F`, `V` at level `p`, uniqueness of `V`).
- NeronModelsAndSemistableAbelianVarieties §1.11 (prose, in Addition 8's home description).

Open roadmap pull requests earlier in the merge order (cite at their heads; numbering has moved):

- DivisorClassesOnSurfacesOverFiniteFields (PR #8015, order 536): §10.1 (projectivity; filed
  "top §1(a)"), §10.4 (`Dual(D, L)`; filed "§3(b)"), §10.6 ((R₀); filed "§5(b)", prose only),
  §10.7 (joints; filed "§12(a)", prose only).
- DivisorClassesOnSurfacesOverFiniteFieldsPartII (PR #8589, order 538): §1.1 (points, groups over a
  field, good, abelian variety, Lie, Pic, `H¹`; filed "DIV-II §1"), §1.2 (families, representing
  and duality predicates, clauses (b), (c)(iv), (c)(v); filed "§2"), §2.3 (representability class;
  filed "§3"), §2.4 (tangent class; filed "§4"), §3.6 (splitting; filed "§6").
- ResolutionInPositiveCharacteristic (PR #7690): §8.1 ((R) ⇒ (R₀); filed "§3"), prose only.

Merge order: after DivisorClassesOnSurfacesOverFiniteFieldsPartII; before Part II and every
consumer below.

Pinned libraries (each checked at the pin):

- Mathlib: `AlgebraicGeometry.IsFinite.of_isProper_of_locallyQuasiFinite`,
  `AlgebraicGeometry.Scheme.Hom.isLocallyConstant_finrank`,
  `AlgebraicGeometry.descendsAlong_isomorphisms_surjective_inf_flat_inf_quasicompact`,
  `AlgebraicGeometry.isCommMonObj_of_isProper_of_geometricallyIntegral`.
- Tau Ceti, filed: `AlgebraicGeometry.Scheme.Hom.flat_of_flat_pullback_fiberι`,
  `AlgebraicGeometry.Scheme.Hom.finrank_relativeFrobenius_of_smoothOfRelativeDimension`,
  `AlgebraicGeometry.Scheme.relativeFrobeniusCommGrpHom`,
  `TauCeti.AlgebraicGeometry.EllipticCurveGeom.verschiebung`,
  `TauCeti.AlgebraicGeometry.EllipticCurveGeom.etale_mulBy_left_of_forall_intCast_ne_zero`,
  `TauCeti.GroupScheme.factorisationDual`, `TauCeti.tangentKer`,
  `TauCeti.derivationLinearEquivTangentKer`.
- Tau Ceti, found here and to be cited by the design: `TauCeti.AlgebraicGeometry.AbelianScheme`
  with `TauCeti.AlgebraicGeometry.AbelianScheme.isIsogeny_iff_isFinite_and_surjective` (finite and
  surjective is an isogeny over any base: the flatness step of §3's fibrewise criterion) and
  `TauCeti.AlgebraicGeometry.AbelianScheme.isClopen_setOf_baseChange_eq`;
  `TauCeti.AlgebraicGeometry.AbelianVariety.flat_of_surjective` (§3 flat),
  `TauCeti.AlgebraicGeometry.AbelianVariety.image` with `toImage` and `imageι` (§3 image),
  `TauCeti.AlgebraicGeometry.AbelianVariety.isIsogeny_of_surjective_of_dim_eq` (§3 surjectivity
  criterion), `TauCeti.AlgebraicGeometry.FiniteFlatCommGroupScheme.pow_eq_one_of_finrank` (§3
  killed, over any base); `AlgebraicGeometry.Scheme.iterateFrobenius` (Addition 4);
  `TauCeti.AlgebraicGeometry.LineBundleClass.pairing` with `LineBundleClass.ParallelogramLaw`
  (§4 polar and cube); the frame torsor of an invertible sheaf (Tau Ceti
  LineBundle/FrameTorsor.lean) and the Mumford correspondence (GroupScheme/Mumford/Class.lean,
  PicardFunctor/Mumford.lean) for the dictionary of §6(a).

The additions, each searched in the libraries, the supplier's own text and all roadmaps (report):

- *Addition 1 (ASAM §A1.2, clause (5)): openness of the isomorphism locus.* Not stated anywhere;
  only the scheme-level fibrewise isomorphism criterion is cited externally (EGA IV₄ 17.9.5, in
  GroupSchemesOverABase §7.4). Record the whole statement, with G1 as its sharp form.
- *Addition 2 (ASAM §A2.2, a clause): openness of the duality locus.* Not stated (§A2.2's
  `normalizedPoincare` is uniqueness only). Whole statement.
- *Addition 3.* (i) ASAM §A3.5 already states `ker f^∨ ≅ H^D` with the fibre-coordinate convention
  (sections of a descended rigidified bundle transform by the character): cite it. The rest (every
  rigidified bundle with trivial pullback, not only points of `A^∨`, and the descent of the trivial
  bundle by a character along the `H`-torsor through SSF §1.15) is the addition. (ii) `F^∨ = V`,
  `V^∨ = F` on abelian schemes with degrees `p^{ng}`: stated nowhere. ASAM §A4.5a (and
  FiniteFlatGroupsAndIntegralPadicHodgeTheory) have only the finite-group form (`V` as Cartier dual
  of `F` of the dual); Tau Ceti has the elliptic Verschiebung as the factorisation dual of relative
  Frobenius, not as a Picard dual. Whole clause (ii).
- *Addition 4 (ShimuraCompactifications §6.18, iterates).* §6.18 has level `p` only; Tau Ceti has the
  iterated absolute Frobenius and the degree `p^g` at `n = 1`. The iterates are the addition.
- *Addition 5 (ASAM §A7.2).* (i) ASAM §A3.5 for `f = [n]` gives `A^∨[n] ≅ A[n]^D`; the addition is
  its identification with the boundary (push-out) map. (ii) The splitting clauses: whole.
- *Addition 6 (GroupSchemesOverABase Layer 5).* The field case is GroupSchemesOverABase §4.10
  `etale_zsmul_id` at the head of open PR #7673 (not on main); abelian schemes are ASAM §A3.2(1);
  over a field JacobianChallenge §E.7; elliptic curves Tau Ceti (above). The statement over an
  arbitrary base is the addition.
- *Addition 7 (ASAM, after §A2.3): biextensions by `𝔾_m`.* No roadmap, Mathlib or Tau Ceti
  declaration defines biextensions with their two partial laws: ASAM §A2.3 has only the identities
  of the Mumford bundle and speaks of "the Poincaré biextension" informally;
  HeightsRationalPointsAndObstructions owns a comparison `CasselsTate.biextension_comparison`, not
  the notion; AbelianSchemesAndArithmeticModuliPartII P2.7 mentions the partial law in a remark.
  Whole addition.
- *Addition 8 (SchemeAndStackFoundations §3.8): tangent modules of a group scheme over a base.*
  FunctorOfPoints §5.1 (on main) already states the tangent space of a functor by dual numbers,
  its module structure, and `tangentSpaceEquivDifferentials` (for `X` over `Spec R` and an
  `A`-point, the tangent space is `Hom_A(x^*Ω_{X/R}, A)`); applied to `G ×_S Spec R` at its zero
  section with SSF §3.8 this gives the kernel of reduction as `Hom_R(s^*ω_G, R)`. DIV-II §1.1 records
  over a field that this addition is the group law. Cite those; the addition is what remains: the
  group law equals the tangent addition for group schemes over a scheme (neither affine), and for
  `G` smooth the identification with the sections of `Lie(G) = Hom(ω_G, O_S)` over affine opens,
  compatible with restriction.

## Consumers

Board targets that cite this part (by filed § and Addition number):

- AbelianDualityAndLiftingPartII (#45397): §§1(a), 1(b), 1(f), 2, 2(b), 4 (existence, pair, polar,
  swap), the instance arguments.
- NeronModelsAndHeights (#45398): §§1, 1(a), 1(g), 4; NeronModelsAndHeightsPartII (#45399): §§1, 4.
- TransferToTheTorus (#45400): §§1, 1(a), 1(g) with Addition 8, 4, 7.
- CrystalsAndSyntomicWindows (#45401): §§1, 1(a), 1(g), 3, 5(a), 5(c); Part II (#45402): §§1(a),
  1(b), 1(f), 1(g), 4, 6, 6(a), 6(c); Part V (#45405): §3; Part VI (#45406): §§1, 1(b); Part VII
  (#45407): §1, §1(g) with Addition 8.
- AbelianDualityOnTori (#45408): §§1(b), 3, 4, 6(a), 6(b), 6(d), 6(e); Part II (#45409): §§1(b),
  4, 5, 5(b), 5(c), 6(a)–6(d).
- FunctionFieldLeadingTerms (#45410): §1 (Addition 6); Part II (#45411): §§1, 1(g), 4, 6, 6(c);
  Part IV (#45413): §§1, 1(a) (and it states the comparisons that §§1(a), 4 point to).

Through these the family reaches DivisorClassesOnSurfacesOverFiniteFields §10.7 (prose there).

## Sources

- **OAI26lib** (certified, author page): OpenAI, the formal library of github.com/openai/math,
  folder lean/OAI at commit 25d68c0, Apache-2.0, machine-written and unrefereed, read as text. Cited
  by file and declaration (unbackticked names), as the filed Source lines do.
- **OAI26TCD** (certified, author page): OpenAI, *The Tate conjecture for divisors in positive
  characteristic*, preprint, December 19, 2026 edition, same repository and commit. Provenance
  only: Proposition 13.2 with its proof (pp. 62–63), §13.2.2 (p. 64) and Lemma 13.7 with its proof,
  where the Poincaré biextension is extended to the Néron model and used bilinearly (p. 65), §13.3.1
  (p. 68), §13.4.1 with the rational projector from a polarization (p. 70). No statement of this part
  has a counterpart there.
- **EGA4-4** (certified, Numdam): Grothendieck–Dieudonné, EGA IV₄, Publ. Math. IHÉS 32 (1967),
  Corollaire 17.9.5 (p. 80), the fibrewise isomorphism criterion, for Additions 1, 2 and G1.
- **SGA7VII** (uncertified, paywalled, cited by locator): Grothendieck, *Biextensions de faisceaux de
  groupes*, SGA 7 I, Exposé VII, Lecture Notes in Mathematics 288 (1972), for Addition 7.
- The suppliers' own sources carry the cited theorems (Faltings–Chai, Conrad's *Polarizations*,
  Kass, Milne for ASAM; SGA 3 VII_A for ShimuraCompactifications §6.18; KLE05 for DIV-II §1.1).
- No legal source was found stating `F^∨ = V` for abelian schemes (Oda 1969 on Numdam and Milne's
  *Abelian varieties* notes of 2008 were checked and do not); Addition 3(ii) carries its own route.

## Risks

- **Additions to roadmaps on main.** Eight planned additions to ASAM, ShimuraCompactifications,
  GroupSchemesOverABase and SchemeAndStackFoundations. At the design stage they are `gaps`
  entries; at the package stage the section check applies no addition, so Needs lines must cite the
  home layer ("ASAM Layer A1 (…)") and keep the exact `§` ids in prose. Consumers cite "Addition n
  of §1": the design must keep that label so their citations resolve before and after the port.
- **Suppliers at open heads.** DIV (#8015) and DIV-II (#8589) are draft PRs whose numbering differs
  from the filed text (mapping above); the design must re-read them at their heads.
  GroupSchemesOverABase §4.10 exists only at PR #7673; cite it in prose until that PR merges.
- **Consumer named in Scope.** The FunctionFieldLeadingTermsPartIV remarks must stay under
  Downstream consumers; naming it in Scope or on a Needs line would make a supplier edge and a cycle.
- **Identification gap.** T1 routes prove the statements for the tree's line classes and
  cohomology; the library's own objects are reached only through DIV-II §1.1's identifications, which
  nothing proves. The statuses must say so, as DIV-II does.
- **Signs.** ASAM §A3.5 (inverse evaluation) and §A7.2 (inverse Poincaré) fix sign conventions; the
  filed (realize) uses "the negative of the point of `c`" and identifies the row extension at `y` with
  `E_{−y}`. The design must check every sign against those conventions.
- **G1 route.** Closedness under specialisation needs ASAM §A1.8(2) over a discrete valuation ring
  and Noetherian approximation for general bases; if the design does not adopt G1 it should say why.
- **Acceptance test.** The headline is a sixteen-field class stated for the library's own objects
  (functors of points, pairings on `Pic`); `Suggested.lean` should state it on Tau Ceti/ASAM carriers
  (`TauCeti.AlgebraicGeometry.AbelianVariety`, `TauCeti.AlgebraicGeometry.AbelianScheme`,
  `TauCeti.AlgebraicGeometry.LineBundleClass`) with only simple definitions, and avoid sorry'd data
  for sections, Cartesian arrows and frames.
- **Size.** Seven sections, three of them classes with 14–16 fields, and eight additions; it is
  large but has no foundations far above the library: every general theorem has a home on main or in
  a draft PR of the family.
