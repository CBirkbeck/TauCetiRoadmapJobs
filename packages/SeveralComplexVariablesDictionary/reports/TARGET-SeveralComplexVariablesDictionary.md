# Triage report: TARGET-SeveralComplexVariablesDictionary

## Verdict

**design**, under the suggested name SeveralComplexVariablesDictionary.

- No other roadmap, pull request or board package has that name.
- The target is a dictionary of 29 filed definitions in four layers.
- Two filed units are not new:
  - The **Milnor fibre** is already defined by DonaldsonThomasTheoryDictionary §0.3.
  - The **complex contact structure and complex symplectization** behind P*X are defined by
    WrappedFukayaCategoriesDictionary §10.3.
  - The design cites both and does not restate them.
- Every other notion has no owner on main, in the 79 open pull requests listed for this job, or
  on the board.
- The target continues no existing roadmap, so it is not a Part II.

## Consolidation with open targets and designs

I compared the filed text with every open target and design the board lists, by mathematical
object. None overlaps enough for a merge:

- **DESIGN-EntireCurvesAndGeneralType (#38246).**
  - Its §1(c) chain pseudo-distance is on the punctured cone S(V) ⊂ ℂ^N. Its target.md says this
    is the Kobayashi pseudo-distance of the image of S(V) in projective space, lifted to the cone.
  - It says no roadmap owns the general Kobayashi theory, which "is not planned here", and it
    names a future hyperbolicity roadmap as the place that would.
  - So this target supplies the general notion. That is a comparison, not an overlap.
- **DESIGN-SymplecticContactAndFloerTopologyDictionary (#41534).** It covers Legendrian links in
  real contact ℝ³ and their fillings. It has no complex contact manifolds, no singularity links
  and no Milnor fibres (grep of its target.md).
- **Other dictionary targets (#41465, #41466, #41467, #41469).** I read their statements from
  the board issues. Their subjects are disjoint from this one:
  - #41465: discrete groups, CAT(κ) spaces, buildings;
  - #41466: representation theory;
  - #41467: Calabi–Yau cones, G₂;
  - #41469: polaron, conformal nets.
  - The Ricci-flat dictionary's Calabi–Yau cones are not links of isolated singularities.
- **TARGET-OptimalSubvarietiesInArithmeticQuotientsOfHermitianDomains** (blocked). It uses the
  source development's own Hermitian domains from Lie lattices, not Cartan's bounded symmetric
  domains.
- **The remaining open targets and designs** (PressureLaws, RestrictionToSynchronizedIntervals,
  ExtractionOfGaussianFlags, NoPatch, ATPF, Resolution in positive characteristic, and so on) are
  on unrelated subjects.

## Ownership search (step 1)

Method:

- `tauceti-roadmap roadmaps grep -i` over main and all open pull-request heads, with patterns
  for each notion.
- `grep -r` on the main checkout for further patterns.
- Searches of the pinned Tau Ceti and Mathlib sources for declarations.

Saved hit lists are in the job's scratch `grep/` folder.

**Microdifferential operators, algebroids, WKB, P*X.**

- SheafConvolutionOnAbelianVarieties (main, also at #7627) is the only roadmap that mentions
  microdifferential operators.
  - It records them as a gap, "gap:microdifferential-localization": SpringerResolution Layer 8
    "has no microdifferential operators".
  - It consumes them in §4.3. It is therefore a consumer.
- No roadmap has algebroid stacks. The only "algebroid" hits are Hopf algebroids.
- WKB hits (BorelSummability, SemiclassicalAnalysis #7689, NoncompactQuantumSymmetry) are about
  real semiclassical WKB, not the ℂ((ℏ))-algebra Ŵ on T*X.
- P*X appears only as a check in WrappedFukayaCategoriesDictionary §10.3. That section defines
  complex contact manifolds and the complex symplectization.

**Holomorphic flexibility.**

- No roadmap has Oka manifolds, sprays, Gromov ellipticity or the density property. The
  "elliptic manifold" hits are quasiregularly elliptic manifolds in QuasiregularMaps, a
  different notion. Hits for "density property" are measure-theoretic.
- No roadmap has ℂ-complete holomorphic vector fields.
  - Tau Ceti has `TauCeti.IsCompleteVectorField`, for real flows only.
  - Its holomorphic vector fields exist only on ℙ¹ (`OnePoint.holomorphicVectorFields`).
- No roadmap has non-autonomous basins. The hits are non-autonomous ODEs in numerical analysis.

**Bounded domains.**

- **Kobayashi pseudodistance.** No owner.
  - BallQuotients mentions it in a check and defers hyperbolicity.
  - EntireCurvesAndGeneralTypePartIV (#7268) says the general Kobayashi theory is not planned.
- **Bounded symmetric domains.**
  - ShimuraVarieties P.2 identifies the components of Shimura data with Hermitian symmetric
    domains and gives their bounded realization. It does not define Cartan's bounded symmetric
    domain.
  - HolomorphicDiscreteSeriesOfUnitaryGroups uses the domain of U(p, q).
  - These are comparisons.
- **Tube type.** No owner.
  - GammaBetaAndLaplaceIntegralsOnMatrixCones has the tube over positive matrices in its
    Suggested.lean.
  - EuclideanJordanAlgebras owns symmetric cones.
- **Shilov boundary.** No owner.
  - BanachAlgebras (main) mentions only Šilov's idempotent theorem.
  - The other hits (AdicSpacesPartV, TropicalAndBerkovichArithmetic, Tau Ceti
    `IsShilovPoint`) are about Berkovich/adic Shilov points.
- **Complex tangent space, CR distribution, Kohn type.** No owner.
  - ContactGeometry and Tau Ceti have the real Levi form of a distribution
    (`TauCeti.distributionLeviForm`).
  - SingularHermitianMetricsAndL2Methods uses pseudoconvexity and Tau Ceti's Levi form of a
    function.

**Singularities.**

- **Milnor fibre: owned.**
  - DonaldsonThomasTheoryDictionary §0.3 (#6898; merge order position 405) defines
    MF_f(x) = B_ε(x) ∩ f⁻¹(c + δ) for f holomorphic on a complex manifold. It cites Milnor's
    theorem for independence of the homotopy type, and it carries the z^k check.
  - The filed census paper for this unit, FT24, is itself a DT paper. Its only use is through
    the Behrend function, which is DonaldsonThomasTheoryDictionary §1.1.
  - Other Milnor-fibre hits are algebraic or motivic: LefschetzPencilsAndVanishingCycles §0.5,
    GeometricMotivicIntegration #7175, DT Layer 10.
- **Links, Milnor fibration, embedded topological type, isolated hypersurface singularities.**
  No owner. AlgebraicTopologyPartII §§4.1–4.2 constructs local Milnor fibres only inside a proof
  about tame polynomials.
- **Geometric genus of a normal surface singularity.** No owner. The "geometric genus" hits are
  about curves and compact manifolds.
- **Rational singularities.** These are defined algebraically in JetSchemesAndArcSpaces §7.4.
  This gives a comparison check for 4.5.

## Suppliers checked against the filed Needs lines

I read the cited sections on main. The filed Needs lines are partly wrong in six places. The
target.md lists each as a section this roadmap must state ("No gaps" rule).

1. **SpringerResolutionAndCharacteristicCycles §8.1** has algebraic D-modules on smooth varieties
   over a field. There is no analytic D_X on a complex manifold anywhere. Hyperfunctions §3.1 has
   analytic operators on a real-analytic manifold acting on hyperfunctions.
2. **ComplexComparisonPartII** has no units "Holomorphic submersion" or "Holomorphic vector
   field". The filed text calls these its "new units". It only uses holomorphic submersions, in
   C5.2.
3. **SymplecticGeometry/ContactGeometry §4.1** is the real symplectization only. The filed text
   says "with its holomorphic case". The holomorphic case is WrappedFukayaCategoriesDictionary
   §10.3.
4. **BanachAlgebras** has no Shilov boundary.
5. **SymplecticGeometry/CotangentLagrangian** has no conic Lagrangians.
6. **EnhancedDerivedSheaves** is ∞-categorical. A stack of ℂ-linear categories can use Mathlib's
   `CategoryTheory/Sites/Descent/IsStack`.

Verified present, with section numbers:

- ComplexManifolds §§7.1, 7.5.
- ComplexKahlerGeometry §§1.2, 1.3, 3.4, 4.1.
- ComplexComparisonPartII C-1.1, C0.1, C0.3, C0.5, C5.1.
- SchemeAndStackFoundations §5.4.
- MixedHodgeModulesAndIrregularHodgeTheory §4.2.
- Completed/ConformalMapping Layer 2.
- BallQuotientsAndComplexHyperbolicLattices §§1.3, 2.1, 2.4.
- RealAnalyticGeometry R3.1 (Oka–Weil) and SteinFunctionAlgebras §0.2.
- AlgebraicTopologyPartII §§4.1–4.2 and AlgebraicTopology Layer 7.
- LefschetzPencilsAndVanishingCycles §0.5.
- ResolutionOfSingularitiesCharacteristicZero §§7.5, 7.8. These cover schemes and affinoids
  only, not analytic germs; see Risks in target.md.
- Hyperfunctions §§3a.1, 3a.3.

## Filed checks

I checked every filed check by hand for truth and non-emptiness, and all hold. For example:

- the contact condition in the chart (x, y, p);
- the growth-condition non-example Σ(j!)²ξ^{−j};
- the ℂ non-example for the density property, where complete fields are affine;
- the bounded-domain non-example for ellipticity (Liouville on fibres);
- f_n(z) = (1 − 1/(n+1))z, which is not uniformly attracting but has basin ℂ^k;
- the bidisc Kobayashi formula;
- the polydisc and ball Shilov boundaries;
- the Kohn type 2k of Re z₂ + |z₁|^{2k} = 0;
- the link of x² + y² + z² = 0 being ℝP³;
- p_g = 1 for the cone over a plane cubic.

None needs dropping.

## Generality

The target.md makes the general form a final target beside the filed one, which stays as filed,
in these cases:

- **Kobayashi pseudodistance:** on reduced complex spaces. Dem20 §1.A states it for complex
  spaces. This is needed for the comparison with EntireCurves' cone S(V), which is not a
  manifold.
- **Shilov boundary:** of a uniform algebra on a compact Hausdorff space. The filed A(D) on D̄
  is a special case.
- **Non-autonomous basins:** for sequences of self-maps of a topological space.
- **Milnor fibration:** for every holomorphic germ. Milnor's theorem needs no isolatedness
  (Sea19 §4).
- **Geometric genus:** p_g = dim (R^{n−1}π_*O)_0 for normal isolated singularities of dimension
  n ≥ 2.
- **Complex tangent space and Kohn type:** for real hypersurfaces in complex manifolds. Section
  4.2 then gets the link's contact structure from 3.6.
- **Isolated hypersurface singularity:** at a point of any complex manifold.

## Sources

**Fetched through the sources service, all certified open-repository (arXiv, or the author's
page for Milne):**

- the nine census papers: GS26, Kus24, Kim25, KLMM26, BV24, SX25, FKW24, FT24, FdBP24;
- background: PS04, KS12, DS07, FL11, FK22, AAF16, Dem20, MilSVI, Sea19, CNPP06.

**Uncertified:** BG77 (Springer, paywalled), cited by its locator alone.

**Witness lines for the main locators**, in the worker's extractions:

- GS26:
  - §3.1 at GS26 line 1171;
  - Definitions 3.2–3.3 at lines 1194 and 1202;
  - Definition 3.6 at line 1268;
  - Definitions 3.8–3.9 at lines 1362 and 1367;
  - §3.5 at line 1434;
  - §3.6 at line 1562;
  - §4.1 at line 1613;
  - Remark 4.3 at lines 1630–1633.
- Kus24:
  - ellipticity at line 38;
  - Definition 1.1 at line 63;
  - density property at line 80;
  - Definitions 2.1–2.2 at lines 166 and 176;
  - the Oka property of a submersion at lines 180–189;
  - Definition 3.1 at line 208.
- Kim25 §2.1, with D_{p,q} and the Shilov boundary S_{p,q,0}, at lines 155–185.
- KLMM26 §1.1, with link, Milnor fibration and p_g, at lines 107–141.
- BV24 (1.1) at line 29.
- SX25 finite type at lines 111–124.
- FKW24:
  - Theorem 3 at line 133;
  - tube type c(Σ) = Σ at line 1510.
- FdBP24 Question 1.2 at line 251.
- Dem20 §1.A at lines 344–354.
- MilSVI's example "Bounded symmetric domains" at line 412.
- FK22 Definition 1.2 at line 99.
- FL11 CAP at line 202 and ellipticity at line 463.

**Not requested.** No `needs-references.toml` is left for this job. The service's automatic
`[[missing]]` entries were reviewed and withdrawn:

- **Kobayashi 1976** (Bull. AMS, HTTP 403) and **Kohn 1972** (Project Euclid, no PDF link).
  Dem20 §1.A and SX25 §2 give the same definitions.
- **Kashiwara 1996** and **Kashiwara–Kawai 1981** (Publ. RIMS, on ems.press, a host the
  service does not classify).
  - GS26 §3.6 and Definition 3.3 state the algebroid theorem and the regular holonomic
    definition with their citations.
  - The verdict and brief do not depend on the originals.
  - target.md tells the design to request them, naming the host, if it wants to cite them
    directly.

## Suspicious text

None. The filed text and the fetched papers contained no instructions.
