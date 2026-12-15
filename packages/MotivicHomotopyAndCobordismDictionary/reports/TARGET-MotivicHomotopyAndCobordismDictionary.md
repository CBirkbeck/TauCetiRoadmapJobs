# TARGET-MotivicHomotopyAndCobordismDictionary

**Verdict:** design. **Name:** MotivicHomotopyAndCobordismDictionary (kept).
**Base:** none. **Owner:** none.

The filing is board issue 34606. I read the full issue body, because the brief
truncates the definition list. It lists 24 definitions in 14 layers, 6
research papers, and rules: one place per notion, no gaps, a numbered section
per definition.

## What I searched

**Roadmaps on main.** I searched every README in the content checkout,
including nested and Part II roadmaps. The search was by mathematical object:

- "motivic", "A¹-homotopy", "SH(", "MGL", "algebraic cobordism",
  "Levine–Morel", "slice filtration", "very effective", "KQ", "hermitian",
  "Hopf", "Ω-spectrum", "Thom space", "orientation", "Brown–Peterson",
  "Morava", "homotopy t-structure", "Nisnevich", "DM(".
- After false positives ("every effective …") are removed, the only motivic
  hits are the adjacent owners listed below.
- I also checked roadmaps whose names suggest overlap:
  - MotivicStructuresInModuliOfCurves, MotivicEtaleKTheory,
    SchemeKTheoryOperationsPartII and GeneralAlgebraicKTheory(PartII) have no
    motivic homotopy content.
  - MotivicEtaleKTheory covers higher Chow groups and regulators only.
  - EtaleHomotopyTypes covers Isaksen pro-spaces, with no realisation functor.

**Open PRs.** `roadmaps list` gives 316 PRs.

- PR 5440 (ModelCategoryTheory: BousfieldLocalization, MonoidalModelCategories,
  EnrichedHomotopyTheory): I read the sections cited. They cover §1.1 local
  objects, §2.1 existence, §3.2 simplicial presheaves, and monoidal model
  categories. None covers spectra in a general model category or anything
  motivic.
- PR 2270 (InfinityCategoryTheory: StableInfinityCategories §11.1 t-structures,
  PresentableInfinityCategories): a supplier only.
- No open PR mentions SH(S), MGL, algebraic cobordism or motivic spectra.

**Board packages and targets.**

- TriangulatedGenerationAndDecompositionsDictionary (issue 34611, not
  designed) owns compactly generated triangulated categories, localising
  subcategories (its Layer 8) and generated t-structures (its Layer 11). It is a
  possible supplier and has no motivic content, so there is no overlap.
- TensorTriangularGeometryDictionary's target has no motivic content.
- The remaining open sibling targets (Hyperkähler, HarmonicMaps, DT, Einstein,
  FluidInterfaces, WrappedFukaya) are unrelated.
- The package folder for this name held only `reports/`.

**Libraries.**

- Mathlib has localisation, `HomotopicalAlgebra` model categories, `SSet`,
  presheaves and sheaves, triangulated categories and `TStructure`.
- Tau Ceti has:
  - `TauCeti.AlgebraicGeometry.Scheme.nisnevichTopology` and
    `IsNisnevichCovering`;
  - `ChowGroup`;
  - `grassmannian`;
  - projective bundles;
  - `TauCeti.SymmetricSpectrum` (simplicial, topological).
- Neither library has motivic spaces or spectra, formal group laws beyond the
  elliptic-curve formal group, Milnor–Witt K-theory, or Grothendieck–Witt
  spectra of schemes.

## What I found: adjacent owners, all narrower or different

| Roadmap | What it owns | Relation to this target |
|---|---|---|
| SchemeKTheoryOperations §6.9 (last paragraph) | H•(S), ℤ×Gr, Morel–Voevodsky K-representability | Regular Noetherian separated S only, and only as preliminaries. Narrower than T5/T8; the filing says to cite it. T5/T8 state the general form and record agreement as a check. |
| SchemeKTheoryOperations §6.7 | Pointed sheaf models | Zariski small-site sheaves on X, not the motivic model. |
| MotivesAndAlgebraicCycles §§4.1–4.11, 4.18 | Transfers, DM_eff (big, triangulated), DM_gm (InvertTensor), Chow bridge | No big stable DM(k,R), no functor from SH. These become T23–T24. |
| MotivesAndAlgebraicCyclesPartII §10.1 | DM_et(k,ℤ) by `tensorInversion` | The precedent for T23. §10.2 mentions SH_et only inside a proof. |
| KTheoryFiniteLocalFields §6.12a | Hu–Kriz–Ormsby C₂-equivariant motivic categories and algebraic/hermitian K spectra | Built inside a proof for char-0 fields of finite virtual cd₂. Narrower, proof-internal; not an owner. |
| GeometryOfNumbersAndQuadraticArithmetic §§6.8a, 6.10 | GW of dg categories with duality, Bott sequence, 4-periodicity | Supplier of T25. |
| HermitianKTheoryOfPoincareCategories §§0.2, 0.5, 1.3 | GW and L spectra of rings, Karoubi periodicity | Rings only; supplier. |
| BordismFormalGroups F1.2, F3.1, F3.3, F5.1 | Lazard ring, p-typicalisation and BP_*, K(n), invariant ideals | Topological; supplier. |
| GeneralizedCohomology G2.2–G2.4, G2.11, G3.9, G4.2–G4.3, G5.3 | Topological symmetric spectra, E∞, localisation, Thom spaces, orientations, Thom spectra | Supplier and realisation target. |
| RefinedTraceMethods, EllipticKTheory, K3BlochGroups | Only mention the motivic spectral sequence or cite Gepner–Snaith | Not owners. |

**No owner anywhere** (main, open PRs, packages, Mathlib, Tau Ceti) for:

- SH(S), motivic T-spectra, Ω-spectra or stable motivic weak equivalences;
- MGL, KGL, KQ, kq or MR;
- the motive functor or the big DM;
- oriented cohomology theories, algebraic cobordism, algebraic BP/P(m)/K(m) or
  the degree pairing;
- A¹-homotopy sheaves over a general base, or A¹-connectedness;
- Hopf elements or Betti realisation;
- the homotopy t-structure, the slice filtration or very effective spectra.

**Merge-order positions** (board `merge-order/ORDER.txt`):

| Position | Roadmap |
|---|---|
| 41 | SchemeKTheoryOperations |
| 60 | GeometryOfNumbersAndQuadraticArithmetic |
| 71 | HermitianKTheoryOfPoincareCategories |
| 98 | KTheoryFiniteLocalFields |
| 99 | MotivesAndAlgebraicCycles |
| 149 | MotivicEtaleKTheory |
| 419 | MotivesAndAlgebraicCyclesPartII |

GeneralizedCohomology, BordismFormalGroups, ModelCategoryTheory,
EnhancedDerivedSheaves, AlgebraicVectorBundles and SchemeAndStackFoundations
are on main.

## Why the verdict

- **Not a duplicate.** No owner states any of the 24 notions.
- **Not a Part II.** No roadmap develops motivic homotopy theory. SKO §6.9 is a
  preliminary inside a K-theory roadmap, so extending it as a Part II would
  plan motivic homotopy theory under a K-theory roadmap.
- **No merge.** TGD shares only supplier notions (localising subcategories,
  generated t-structures). No other open target touches the subject.
- **Design.** A new dictionary with two strands (oriented theories over a field;
  motivic homotopy over a Noetherian base). target.md lists 30 targets: the
  filing's 24 definitions plus additions forced by the no-gaps rule (Ω* and
  free theories, the general unstable category, Grassmannian colimits,
  realisations, symmetric T-spectra, Λ-localisation, KGL, the big DM with the
  motive functor, GW^[n] of schemes).
- **Name.** Unused by any roadmap on main, by any open PR (checked against the
  full `roadmaps list` output) and by any board package other than this one.

## Catches (corrections to the filing, carried into target.md)

1. **Layer order.** The filed order is not a dependency order. SH(k) is defined
   in Layer 13 but used in Layers 1, 3, 7, 9 and 11, and KQ (Layer 14) comes
   after kq (Layer 12). target.md derives new layers from the dependencies.
2. **Orientation sign.** PPR08 Definition 1.2.1 normalises the restriction of
   the Chern orientation to ℙ¹ to the negative of the suspended unit. NSO09
   §6.2 and the filing use the unsigned class. One convention must be fixed
   (T20).
3. **Hopf elements.** η depends on chosen identifications 𝔸²∖0 ≃ S^(3,2) and
   ℙ¹ ≃ S^(2,1) (DI13 Remark 2.8, Example 2.12, Proposition 4.10). DI13 Remark
   4.3 needs 2 invertible for its change of coordinates, so the hypotheses for
   ν and σ are stated (T17). The filed real-realisation check is restated
   unstably as a degree ±2 self-map of S¹.
4. **P(m) range and BP definition.** Vishik defines P(m) for 0 ≤ m ≤ ∞ with
   P(0) = BP (Vis24 §3.2); the filing has 1 ≤ m ≤ ∞. "Equivalently the image
   of Quillen's idempotent" is a theorem resting on Levine–Morel universality,
   so it is recorded, not definitional. The coefficient checks (BP Check 3,
   P(m) Check 2) rest on Ω*(k) ≅ 𝕃 in char 0, and are marked as cited-theorem
   checks.
5. **Unowned prerequisites.** "Algebraic cobordism" and "free oriented
   cohomology theory" appear in the filed Needs lines but have no owner. Under
   the no-gaps rule they become T2.
6. **Ind-schemes not needed.** The filed "Needs: Ind-scheme" for MGL is
   unnecessary: Gr(n,∞) is a sequential colimit of motivic spaces (MV99 §4
   Proposition 3.7).
7. **R-equivalence not needed.** "R-equivalence" in the A¹-connected Needs line
   is not needed for the definition; the Asok–Morel comparison is a recorded
   theorem. The filed genus ≥ 1 check is valid through A¹-rigidity (AM11
   Lemma 2.1.9, Lemma 2.1.11, Example 2.1.10).
8. **Very effective non-example.** The filed check "Σ^(−1,0)𝟙 is not very
   effective" has no elementary proof over a general base. It is restated over
   a field as a cited-theorem check (Hoy15 Theorem 2.3 plus the unit map to
   KGL). SO12 Definition 5.5 and the remark after it confirm that very
   effective spectra are not triangulated.
9. **Recorded theorems, not definitions.** Morel's description of the homotopy
   t-structure over a field, and the heart being homotopy modules, are
   recorded theorems; the definition is the generated t-structure over any
   base (Hoy15 §2.1).
10. **Stable equivalences.** Hovey's general theorem does not give Jardine's
    description of stable equivalences by stable homotopy sheaves for the
    motivic model category. So the S-local (mapping-space) definition the
    filing uses is right, and PPR09K Definition A.29 is recorded as equivalent
    via its Theorem A.30.
11. **KQ needs a scheme-level GW^[n].** The filing's KQ "Needs" cites
    GeometryOfNumbersAndQuadraticArithmetic §6.8a as "Grothendieck–Witt
    spectrum of a Poincaré ∞-category". §6.8a is in fact dg categories with
    duality (Schlichting); Poincaré ∞-categories are in
    HermitianKTheoryOfPoincareCategories, for rings. A scheme-level GW^[n] (T25,
    Sch17 Definition 9.1) is needed. Regular separated Noetherian schemes have
    an ample family of line bundles, so Schlichting's definition covers Sm_S
    over regular S.
12. **Pic-orientation out of scope.** The filed orientation's "Pic = B𝔾_m when E
    is not A¹-invariant" clause belongs to AHI25's non-A¹-invariant MS_S (AHI25
    §6 Definition 6.5, Remark 6.10), which is out of scope. AHI25 is a consumer
    only in part.
13. **Motive functor moved.** The filing puts the motive functor inside the SH
    definition. It needs the big DM(k,R), which MotivesAndAlgebraicCycles does
    not have (only triangulated DM_eff and small DM_gm). It is split out as
    T23.

## Sources

I fetched all sources with `sources fetch` into scratch manifests and merged
them into `sources.toml`. There are 27 works, 26 certified and 1 uncertified,
and `sources check` reports 0 problems.

**Witness lines for the main locators** (the line numbers are those of the
fetched text):

- **Definitions of the spectra:**
  - PPR09K line 1414 (Definition A.25), line 1461 (Definition A.28), line 1478
    (Definition A.29), line 1689 (Theorem A.38);
  - PW18 line 853 (Definition 7.1);
  - ARO20 line 114 (Definition 2.1) and lines 109–111 (hypotheses, (1.6));
  - SO12 line 688 (Definition 5.5) and lines 693–695 (not triangulated);
  - Bac17 lines 334–351 (§3, Proposition 4).
- **Hermitian K-theory of schemes:**
  - Sch17 line 3912 (Definition 9.1), line 4091 (Theorem 9.8);
  - PW18 lines 267–268 (base hypotheses).
- **Oriented theories and algebraic cobordism:**
  - Lev02 lines 19–41 (oriented cohomology theory, c₁ via the zero section),
    lines 46–62 (Borel–Moore version), lines 110–138 (four-step construction
    of Ω_*);
  - LP09 lines 101–106 (ω_*, Theorem 1).
- **SH(S) as an ∞-category:**
  - BH21 line 952 (§4.1);
  - Rob15 line 4656 (Definition 5.10).
- **Consumers:**
  - LS25 lines 23–27 (A¹-connectedness as used). LS25 cites AM11 Theorem 2.3.6
    and Remark 2.4.8. I have not matched these numbers against the arXiv v5
    numbering I read (Theorem 2.4.3, Corollary 2.4.4, Remark 2.2.3), which the
    manifest locator records. The design should cite by the version in the
    manifest.
  - AHI25 line 1307 (Definition 6.5), line 1364 (Remark 6.10).

**Problems on the way:**

- **Wrong works from guessed identifiers, dropped.**
  - `arXiv:math/0107109` is Voevodsky's "Reduced power operations in motivic
    cohomology", not the slice paper. The correct Voevodsky slice paper (Contemp.
    Math. 293) was fetched from the IAS Voevodsky archive as author-page and is
    keyed Voe02.
  - DOI 10.4310/HHA.2009.v11.n1.a12 resolved to an unrelated Friedman paper, so
    the Panin entry was dropped (not needed).
  - The book DOI 10.1007/3-540-36824-8 fetched Levine's ICM 2002 survey (arXiv
    math/0304206). That entry is re-keyed Lev02 without the book DOI.
- **LM07 uncertified.** Levine–Morel, *Algebraic Cobordism* (Springer 2007) is
  paywalled. It is recorded as uncertified with section-level locators.
  Definition 1.1.2 is confirmed through Vis24 §2 and Vis19 Definition 2.1.
- **Jardine and Voevodsky ICM not cited.** Jardine, *Motivic symmetric spectra*
  (Doc. Math. 5, 2000) and Voevodsky's ICM 1998 address are open access, but the
  only reachable host (ems.press) is in no licence class; the Bielefeld and EMIS
  mirrors redirect or refuse. Neither is cited: PPR09K Appendix A (including
  Jardine's Theorem A.38), Hov01 and PPR08 supply the content. So no
  needs-references request is filed.
- **Morel's ICTP notes not cited.** The URL returns 404. The content comes
  from MV99 §3.2, AM11 and Hoy15.

## Suppliers in open PRs (the gate may not flag these)

- PR 5440, ModelCategoryTheory: BousfieldLocalization §§1.1, 2.1, 3.2;
  MonoidalModelCategories. Used for T5 and T12.
- PR 2270, InfinityCategoryTheory: StableInfinityCategories §11.1;
  PresentableInfinityCategories. Used for T27–T29.
- Board target TriangulatedGenerationAndDecompositionsDictionary (not
  designed): Layers 8 and 11. This is an optional alternative to PR 2270 and EDS.

## Suspicious text

None. The issue body and the fetched texts contained no instructions.
