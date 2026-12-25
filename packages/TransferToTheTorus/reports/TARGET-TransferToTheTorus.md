# TARGET-TransferToTheTorus: triage report

**Verdict: `design`.** Name TransferToTheTorus, no base, no owner. The brief for the design job is
`packages/TransferToTheTorus/target.md`. This report says what I searched, what I found, and why I reached
the verdict.

## 1. Why this verdict

- **A new one-part roadmap.** The filing names TransferToTheTorus as a roadmap with one part. It continues
  no existing roadmap in its own direction. It sits in the function-field family next to
  AbelianDualityAndLifting, NeronModelsAndHeights I–II, FunctionFieldLeadingTerms I–IV and
  CrystalsAndSyntomicWindows I–VII, all filed as separate board targets.
- **Not a duplicate.** Nothing on main, at any open roadmap head, on the board or in the pinned libraries
  states any of these (§3):
  - the volume of a Weil restriction of a smooth group along a cover of bases;
  - restricted Néron models over windows;
  - norms of pairings and their duality;
  - traces and L-fractions under restriction;
  - heights under restriction;
  - the transfer of the leading-term statement;
  - the reduction to the torus over `𝔽_p`.

  Milne's invariance of BSD under restriction of scalars, the classical counterpart, is stated nowhere in
  the tree either; it became G3.
- **Not a merge.** Every sibling target that touches these objects cites this roadmap as a supplier by
  filed `§` id (§2).
  - The one real overlap is small: FunctionFieldLeadingTerms Part I defines series, logarithmic
    derivatives and ghost components of fractions, and proves the uniqueness of leads, which this filing
    also states. I settled it as an ownership boundary rather than a merge (target.md, Scope).
  - It is three definitions and two remarks. Layers 2 and 3 of this roadmap have no counterpart in
    Part I, which plans cells, lattice towers and the twisted length test.

## 2. Consolidation: open targets and designs compared by object

I read the issue bodies of #45397–#45413 read-only with `gh issue view` and saved them in scratch. Then I
grepped them for `TransferToTheTorus`, `Weil restriction`, `restricted model`, `VolumeTransfer`,
`SpreadKT`, `PolyFrac`, `IsLead`, `ghost`.

- **FunctionFieldLeadingTerms (#45410).**
  - Its §1(a) "recalls" this roadmap's §1(b), then "defines here" the series, logarithmic derivative and
    ghost components. Its §1(b) proves their calculus. Its §3(a) recalls the leads and proves uniqueness.
    Its §5(a) uses `IsL` of §1(c).
  - So the overlap is the three definitions and the two remarks; ownership is set in target.md.
  - Its §§2, 4, 6–21 (determinant fractions, descent of rationality, cells, lattice towers, length test)
    are not planned here.
- **FunctionFieldLeadingTerms Parts II–IV (#45411–#45413).** They cite §§1(a)–(f) and 2(f) and do not
  restate them. Part III derives the torus class from twelve classes; Part IV owns the passage to the
  complete L-function and the choice of `Φ`. Consumers.
- **NeronModelsAndHeights (#45398).** It owns the line, over-covers, base tools, Néron models, identity
  models and volumes, and names this roadmap among its users (§1(c): "used by TransferToTheTorus §§2(e),
  (f), 3(c), (h)–(j)"). Supplier, correct direction.
- **NeronModelsAndHeightsPartII (#45399).** It owns Frobenius polynomials, local factors, heights,
  regulators and the Mordell–Weil package, and lists this roadmap as a user of §§1(c) and 3.
  - But its §4(b) route step (5) takes "the restricted model of TransferToTheTorus §3(c)" by name and says
    it "comes after this roadmap in the order of need".
  - That is a supply cycle, because this roadmap needs NH-II §§1, 3 and the existence of heights.
  - I recorded it with a preferred resolution: NH-II routes weak Mordell–Weil over `K` through
    HeightsRationalPointsAndObstructions §1.6, which its own §4(a) names as home, and keeps the restriction
    route as provenance. The fallback is to move §3(a)–(c) with Additions (1)–(3) to NH-II.
  - The formal library's own order agrees with the fallback: WeilRestriction/Neron.lean feeds
    WeilRestriction/Weak.lean (theorem `weak` at Weak.lean:59, with classes WeakMW, Neron, BaseTools,
    WeilTheory), which feeds the Mordell–Weil package.
  - NH-II is claimed (its triage is in progress), so I could not settle this from here. It is the first
    Risk in target.md.
- **CrystalsAndSyntomicWindows I, III, V, VII (#45401, #45403, #45405, #45407).** They cite Addition (4)(ii)
  "in the Needs of §2, at SSF §4", §1(c) (the trace sum) and §1(a) (families). Consumers. Parts II, IV and
  VI do not cite this roadmap.
- **AbelianDualityAndLifting** (DESIGN #45481; its triage is on the board) lists this roadmap as a consumer
  of its §§1, 1(a), 1(g) with Addition 8, 4 and 7. I adopted its id map: filed §N becomes the section
  with minor id N, so §1 = 1.1, §4 = 2.4, §7 = 3.7. AbelianDualityAndLiftingPartII (#45397, triage
  submitted at board PR #45497) and AbelianDualityOnTori I–II (#45408–#45409) do not cite this roadmap.
- **The other open targets and designs** do not plan Weil restriction, Néron models over function fields,
  L-fractions or BSD over function fields. Those are PreparationAtComplexPlaces, TensorizationAndEdgeCollisions,
  AbelianTorsorPoints, SmallSections, the AmbientAbelianVarieties family, EllipticCurveTorsorPoints and
  EllipticCurveEnvironments, RestrictionToSynchronizedIntervals, the
  ExtractionOfGaussianFlags/VerticalFluxReduction/InterpolationAtRetainedPlaces families, ObstructionToMixing,
  GlobalAndLocalRegisters, the HyperfiniteLengthCategories and RestrictionSpacesOfStations families, the
  ResolutionInPositiveCharacteristic parts, and the blocked targets.
- `board-packages-index.txt` lists no package under review. `open-pull-requests.md` has no
  "TransferToTheTorus". Main has no such folder. The name is free.

## 3. Ownership and the additions: what I searched

Tools:
- `roadmaps grep -i --readme-only` (main and the 505 open heads) with these regexes:
  - `(Weil restriction|restriction of scalars|Res_).{0,80}(smooth|Lie)` (201 lines);
  - `(Weil restriction|restriction of scalars).{0,120}N[ée]ron` and the reverse (18 lines);
  - `(Weil restriction|…).{0,100}(Birch|BSD|Tamagawa|leading|regulator|height)` and the reverse (51 lines);
  - `jouanolou` (119 lines);
  - `ghost component` (80 lines);
  - points over finite local rings (no match);
  - norms of pairings (no match).
- `grep -r` on the pinned Mathlib and Tau Ceti.
- Reading the supplier sections at main or at their heads (`roadmaps show`).

- **Weil restriction in the tree.**
  - ASAM §§A6.30–A6.33 on main (read):
    - A6.30: the scheme criterion "every finite subset of each fibre in an affine open", with BLR §7.6
      Theorem 4 cited;
    - A6.31: separable field extensions;
    - A6.32: (1) abelian schemes along finite étale maps of constant degree, (2) the tangent-bundle
      non-example;
    - A6.33: the Tate module as an induced module.
  - None states smoothness of a restriction of schemes, its Lie module, splitting over a general base, or
    Néron models. ReductiveGroupsPartII RG2.0a is affine only and says so.
  - Tau Ceti has:
    - affine Weil restriction (RingTheory/WeilRestriction: Basic, Smooth with `instSmooth`, Etale,
      Splitting, BaseChangeSplitting, Finite, Functor);
    - presheaf and Zariski-sheaf Weil restriction (FunctorOfPoints/Moduli/WeilRestriction);
    - ideal sheaves (IdealSheaf/WeilRestriction.lean).

    It has no tangent spaces of restrictions (grep for tangent/dual numbers in those files: none).
  - CohomologyOfGroupSchemesAndCurrentAlgebras §5.1 (read) has `Lie(Res_(B/k) G_B) ≅ B ⊗ 𝔤` over a field
    of characteristic zero only.
  - So Addition (1) is the scheme case of (a) and the whole of (b).
- **Splitting (Addition (2)).**
  - Over fields: Tau Ceti AlgebraicGeometry/FiniteEtale/Splitting.lean
    (`Scheme.Hom.exists_split_of_isFinite_of_etale`, over a field) and RingTheory/Etale/Splitting.lean.
  - Mathlib has `Algebra.IsFiniteSplit` but no étale-local splitting over a ring.
  - On main, a search for "disjoint union of copies", "04HN" and "étale-locally split" found only other
    contexts.
  - Stacks tag 04HN (fetched) is the first clause. The addition stays whole.
- **Néron models under restriction (Addition (3)).**
  - NM §1.10 on main (read) is étale base change, with the ramified non-example. Tau Ceti
    `NeronMappingProperty.pullback` (Neron/BaseChange.lean:72) is smooth base change.
  - The only other hit is RationalTwoTorsionTwoConverse §4.5 (3), at the head of #3403. It uses the local
    case for an elliptic curve along a ramified quadratic extension as a route step ("Weil restriction
    along the finite flat O_(F′)/O_(F_v) preserves smoothness and the Néron mapping property").
  - Also GeometricSatakeAndFusionPartII and ShimuraVarietiesPartII mention restriction of lft Néron
    models of tori in definitions of R-smoothness. None is a general statement.
  - (b)'s abelian clause is ASAM §A6.32 (1). Addition (3)(a) is whole.
- **Points over finite local rings (Addition (4)(i)).** No roadmap match. In Tau Ceti/Mathlib, a search
  for files with `Nat.card`/`Fintype.card`, local or Artinian rings and smoothness gave nothing relevant.
  The tool is SSF §4.1 `smooth_lifting_torsor` (read). Whole addition.
- **Jouanolou's device (Addition (4)(ii)).** The 119 hits are Busé–Jouanolou resultants, Jouanolou's
  Bertini theorems and SGA 5. MotivesAndAlgebraicCycles README line 786 says only that "a globally chosen
  Jouanolou torsor is not a prerequisite". Tau Ceti's one hit is a determinant file. Whole addition, with
  Jou73 Lemme 1.5 (paywalled) as source.
  - I noted that no T1 route of this roadmap needs (ii): the filed §3(b)(i) says quasi-projectivity is not
    needed and only the Lean's route uses (ii). It stays because CrystalsAndSyntomicWindows I and III cite
    it here.
- **`Ш` of a restriction (Addition (5)).**
  - SelmerIwasawaCohomology §2.27 on main (read) is for number fields.
  - But DivisorClassesOnSurfacesOverFiniteFieldsPartIII 2.3(c), at head #8864 (read), already states
    `Ш(R/K) ≅ Ш(A′/K′)` for every cover of bases and every group of finite type whose restriction
    exists. Its route goes through `finite_pushforward_exact` and `K′ ⊗_K K_w` reduced, which covers
    inseparable `K′/K`.
  - So (5)(a) is a citation. It is also exactly hypothesis (9) (OAI26lib ShaOpen.transfer,
    TateShafarevich/Spec.lean:41–43).
  - (5)(b) is applied by no statement here.
- **Norms of line classes.** SSF §3.5 on main (read) has `lineBundleNorm` with `_det`, `_baseChange` and
  `lineBundleNorm_divisor`. The filed `N_f` is that norm by `_det`. The degree clause also follows from
  `lineBundleNorm_divisor`, since push-forward keeps absolute degrees. SSF §3.3 (read) has
  `vectorBundleDegree` with `_det`.
- **Norms of pairings.** No match anywhere.
- **Volumes and Tamagawa numbers under restriction.**
  - AdelicAlgebraicGroups §2.5 *tamagawa-restriction-scalars* (main, read): reductive groups over number
    fields, adelic Tamagawa numbers. An analogue, not this statement.
  - The other hits (HermitianFormsAndLattices, OrbitMeasuresOnAdelicGroups, EndoscopicTransfer…) apply it.
- **BSD under restriction of scalars.** No hit at any head or on main for BSD, Tamagawa numbers or
  regulators under restriction of scalars of abelian varieties. DIV, DIV-II and DIV-III mention
  restriction only as above. Mil72 is cited by no roadmap. So G3 has no owner.
- **Fractions and ghost components.** All 80 `ghost component` hits outside the function-field family
  are Witt-vector ghost maps. WeilConjectures §1.4 (read) has the zeta function of a variety as a
  determinant fraction, a different object.

## 4. The filed ids against the suppliers' current text

- **DivisorClassesOnSurfacesOverFiniteFields at #8015.** Filed "top §12(a)" is §10.7(a); "§13" is §10.8;
  "§5(b)" is §10.6.
  - I read §10.7: it proves (a) from (c), the theorem of Kato and Trihan (§5.3), and does not use this
    family.
  - So the filed "supplier of the top" is provenance, and DIV is a supplier of this roadmap.
- **DivisorClassesOnSurfacesOverFiniteFieldsPartIII at #8864.** Filed "§§1, 1(c)" is 1.1 (bases, windows,
  covers, finiteness of points). "§2(d)" is 1.2 (`Ш`). "§3(b)" is 2.3, the class ShaOpen: torsion, ends,
  transfer. "§6" (Pic surjectivity) is its addition SchemeAndStackFoundations §3.9, recorded in its
  `additions.json`.
- **DivisorClassesOnSurfacesOverFiniteFieldsPartII at #8589.** It has no §3 Weil restriction class; I
  grepped it for "Weil". The Weil restriction instance appears only in its Provenance ("whose home is
  ASAM §A6.30"). So hypothesis (4) is homed at ASAM §A6.30, and G1 removes it.
- **ResolutionInPositiveCharacteristic.** Filed "RPC §3" is §8.1, as AbelianDualityAndLifting's triage
  found.
- **NeronModelsAndHeightsPartII §1.** I checked the convention of the trace. Its Frobenius polynomial has
  roots with `|α|² ≤ 1/#k`, the eigenvalues of a geometric Frobenius on `V_ℓ` (its §1(b)(iv) and (d)). So
  `tr` is the sum of the geometric-Frobenius eigenvalues on `V_ℓ`, as filed §1(c) says. The local factor
  `det(1 − X^(d_u) Frob_u | V_ℓ)` at `X = p^(1−s)` is then the standard factor at `s`, and the lead at
  `X = 1` is at the point of BSD.
  - FunctionFieldLeadingTerms Part I's gloss "minus its coefficient of X^(deg − 1)" is the same number by
    NH-II §1(d).
  - I also checked by hand the filed Checks of §§1, 2, 3(d) and 3(f) (the zero family; `(1, 1 − X)` with
    `g_n = 1` and lead `(−1, 1)`; the ramified `𝔾_m` density `(#κ − 1)/#κ`; `c = 0` and `absdeg = e` for
    `ℙ¹_(𝔽_q) → ℙ¹_(𝔽_p)`; the swap of two summands with trace 0). They hold.

## 5. Pinned libraries: names checked

- **Tau Ceti, filed, all present at the pin:**
  - `AlgebraicGeometry.Scheme.Hom.cohomologyPushforwardIsoOfIsAffineHom` (PushforwardAcyclic/Affine.lean:40;
    the filing says :41, but at this pin line 39 is its docstring and line 40 the declaration);
  - `TauCeti.Algebra.WeilRestriction.instSmooth` (WeilRestriction/Smooth.lean:58);
  - `NeronMappingProperty.pullback` (Neron/BaseChange.lean:72);
  - `IsDedekindDomain.HeightOneSpectrum.adicCompletionSemilocalEquiv` (Semilocal.lean:348);
  - `TauCeti.isDedekindDomain_integralClosure_adjoin` (IntegralClosure.lean:173; also :192
    `isFractionRing_integralClosure_adjoin`, :249 the height-one spectrum equivalence);
  - `TauCeti.IsIntegralClosure.finite_adjoin` (MvPolynomial.lean:137);
  - `FiniteLocallyFreeSheaf.FixedRank.vectorBundleDegree` (VectorBundle/Degree.lean:206 at this pin; SSF
    §3.3 cites :82, an older pin).
- **Tau Ceti, found:** `TauCeti.FunctorOfPoints.weilRestriction`, `weilRestrictionBasePointsEquiv`,
  `isSheaf_weilRestriction`, `AlgebraicGeometry.Scheme.Hom.exists_split_of_isFinite_of_etale`.
- **Mathlib:** `PowerSeries.invOfUnit`, `PowerSeries.derivative`, `GaloisField`,
  `CommGroup.primaryComponent` (additive `AddCommGroup.primaryComponent`), `Submodule.torsion`,
  `Matrix.reverse_charpoly` (Charpoly/Coeff.lean:292), `AlgebraicGeometry.Scheme.Hom.finrank`
  (Morphisms/FlatRank.lean:89).
- **SSF names:** `IsThickening.factor_firstOrder`, `FormallySmooth.of_smooth`, `smooth_iff_formallySmooth`,
  `smooth_lifting_torsor` (§4.1), `finite_pushforward_exact` (§2.11), `lineBundleNorm` `_det` and
  `_baseChange` (§3.5), all in SSF on main.

## 6. The formal library: locators checked

I fetched 29 OAI26lib files at commit 25d68c0 through the sources service, into a scratch manifest (one
key per file, so the package manifest keeps the single key OAI26lib), and listed their declarations.

- File line = extraction line − 4. Witnesses: `oai-LFunctions-Defs-lean` lines 24, 35, 41, 44, 47–59, 61,
  65, 68, 76, 80; `oai-LFunctions-KT-lean` lines 25, 29–35, 37–38, 41–49; `oai-WeilRestriction-Transfer-lean`
  lines 412–424; `OAI26lib` assembly file lines 203–215, 428–442, 450–452, 454–466.
- Every filed line locator matched in these files:
  - DualAbelianFamily.lean;
  - LFunctions/Defs.lean, L.lean, KT.lean;
  - WeilRestriction/Definition.lean, Spec.lean, Weak.lean, Sheets.lean, Split.lean, Abelian.lean,
    Neron.lean, Generic.lean, Norm.lean, Transfer.lean;
  - NeronModels/BaseChange/Lie.lean, Local.lean, Split.lean, Euler.lean, Fiber.lean;
  - NeronModels/VolumeTransfer.lean, VolumeProof.lean;
  - TateShafarevich/Spec.lean, GlobalFunctionFields/Spec.lean;
  - Heights/Reg.lean, Variants.lean, Extension.lean;
  - Assembly/BirchSwinnertonDyer.lean.
- **WeilRestriction/Smooth.lean** gave HTTP 503 on four attempts. Its locators 14 and 33 are unverified,
  as target.md says.
- The SpreadKT instance has ten class arguments, VolumeTransfer the ninth. GmKT's closed term takes
  twelve. WeilTheory and BaseTools have closed terms with no class argument (assembly lines 75–77 and
  189–191). ShaOpen's goes through Resolution.Available.
- The manuscript OAI26TCD has "restriction of scalars" once: in the paragraph after Definition 3.7, on
  printed p. 20 (`OAI26TCD` line 1079). The filing's "l.1037" is the filer's own line count.

## 7. Sources

`packages/TransferToTheTorus/sources.toml`:
- OAI26lib (certified, keyed by WeilRestriction/Transfer.lean) and OAI26TCD (certified), with the family's
  keys.
- Mil72: certified from the author's page; an image scan read by OCR. Its §1 covers the whole reduction:
  - Theorem 1, p. 182 (`Mil72` line 245);
  - Proposition 2, p. 180 (line 140);
  - Proposition 3, p. 181 (line 174);
  - Proposition 5 and Corollary, pp. 181–182 (lines 204, 217);
  - the Lemma, p. 182 (line 229);
  - the inseparable remark, p. 178 (lines 45–56).
- Stacks tag 04HN (certified; `Stacks` line 926).
- BLR90 and Jou73: uncertified (paywalled), cited by locator.

No text is missing. I wrote no `needs-references.toml`; the service created none.

## 8. Suspicious text

None. No issue, file or page asked for any action outside the job.

## 9. Citation check of the brief

`roadmaps resolve` on target.md (main 8a9057b and 507 open heads) lists five citations found nowhere.
All are expected:
- FunctionFieldLeadingTermsPartIII §10, FunctionFieldLeadingTermsPartIV §10, NeronModelsAndHeights §2
  and NeronModelsAndHeightsPartII §1 are board targets that are not yet roadmaps.
- HeightsRationalPointsAndObstructions §1.11a is the addition NeronModelsAndHeightsPartII plans, named
  as such in target.md.

No Lean name was found missing.
