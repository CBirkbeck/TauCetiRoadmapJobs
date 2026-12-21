<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41841#issuecomment-7924363408 -->
Review (codex) of 1577161

Verdict: needs_changes

**Source independence:** the source passages listed in the ten sample rows, together with the three StacksMorphisms passages and StacksVarieties 0FD9, were compared with the corresponding prose; no copied prose was identified in those comparisons. OAI26lib supplies all 10 sections' principal Locator blocks. Its full collection arrangement was not audited: only Main.lean's import list and the fetched files were read. The layer dependencies do force covers before projection and painting, and parametrization before Chern classes before the lattice. This is a partial wording/arrangement check, not the requested complete independence certification.

**Research link:** the positioning, spectral pencil and Hermitian endpoint support the surface deformation input to the Tate-conjecture programme of OpenAI (2026), OAI26TCD Introduction and the design's downstream-consumer paragraph. The source introduction also states the intended global-function-field Birch–Swinnerton-Dyer application.

**Scope:** in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions”, covers the non-refereed OpenAI formal collection: positioning, pencil, Chern-class and endpoint declarations were opened. The field is algebraic geometry; the construction connects to the Tate and function-field BSD programme in OAI26TCD. Its bottom layer uses native schemes and line bundles. This scope decision does not certify the proofs or unresolved suppliers.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

1. **F01** (P1) The flags and panels used by the design have no available supplier section.

   An implementer cannot obtain the flag, split-flag and panel interfaces used in 1.2 and 3.1. In `packages/TwistedBundlesAndHermitianPencilsPartII/design/README.md`, lines 282–288, 316, 615–624 and 651 cite RankGapsOnThickCrosses §§1.1–1.2; line 879 also consumes §1.1. The repository's main tree and indexed open heads contain no roadmap of that name, `roadmaps show RankGapsOnThickCrosses` confirms that absence, and the supplied board-package index has no package entry. Its name is in the merge order, but that does not supply the missing statements. These are substantive inputs: the conclusion that an attached sheet is a panel cannot be checked against any available definition of a panel.

   Make the cited supplier text available under its intended ownership and resolve these sections against it. If that text is unavailable, state the necessary interfaces in an explicitly owned section of this roadmap, recording the ownership change; do not replace them with a contract asking another roadmap to provide them. Preserve the filed citations' intended content. This finding concerns the missing text, not the mere fact that a supplier is unmerged.

2. **F02** (P2) The endpoint-quadric examples require a square root of −1 in the ground field.

   The examples claim a sheet over fields where its required rational corner points do not exist. The Layer 1 example, lines 338–339, and the Layer 3 example, lines 726–730, assume only characteristic different from 2 and use corner values ±i with i² = −1; the Check of 4.1 repeats these values. Take k = 𝔽₃: at c_W the fibre has coordinate algebra 𝔽₃[T]/(T²+1), and the values of T²+1 at 0, 1, 2 are 1, 2, 2. Thus it has zero k-points, whereas a degree-two sheet needs two distinct k-points there by 1.2, lines 273–276. The quadric is smooth, but it is not the stated sheet over k.

   Add “containing an element i with i² = −1” to these examples, or take k algebraically closed. With that hypothesis the two roots i and −i are distinct, and the displayed ink vanishes at (1:−1) and (1:i) as claimed. Keep the general theorem 4.1(b) over arbitrary fields unchanged.

3. **F03** (P2) The blow-up route uses generators of the twisted ideal as generators of the untwisted Rees algebra.

   The purported graded algebra map in the proposed SchemeAndStackFoundations §4.27 is not defined globally. Lines 1198–1200 identify the degree-j piece with (I·H)^j ⊗ H^(−j) = I^j, then send the basis of O_X^(n+1) to the sections t_i of I·H. Those sections belong to the wrong degree-one sheaf. On X = ℙ² with I the ideal of a rational point and H = O(1), the two linear forms through that point generate I(1), but H⁰(X,I) = 0. No map from O_X² to I sending its basis to those forms exists.

   Use the twisted graded algebra ⊕_j I^j ⊗ H^j for the symmetric-algebra quotient, and explicitly identify its relative Proj with the blow-up by invariance of Proj under this grading twist. Its tautological bundle then becomes b^*H ⊗ O(−E), as required. On the example above this gives the pencil of lines through the point; using the untwisted tautological bundle instead would give O(−E). Apply the same repair to the corresponding `plan.json` gap detail.

4. **F04** (P2) A blow-up chart is not an affine space over a chart of its base.

   The smoothness argument in the proposed SchemeAndStackFoundations §4.27 would incorrectly make the blow-up morphism smooth. Line 1201 says that local coordinates make its charts affine spaces over the charts of X. Already for X = 𝔸² and its origin, one blow-up chart maps by (u,t) ↦ (u,ut). The fibre over (0,0) is 𝔸¹, the fibre over (1,0) is a point, and the fibre over (0,1) is empty. This is not an affine-space morphism over that base chart.

   Replace that sentence by the étale-coordinate argument: an étale neighbourhood of the smooth rational point maps to 𝔸^m, and its point blow-up is the corresponding étale base change of the blow-up of 𝔸^m at the origin. The standard charts of the latter are affine m-spaces over k, so the resulting charts are smooth over k. For the displayed two-dimensional example the chart is indeed 𝔸²_k, while its map to the base still has the three different fibres just computed. Repair the same sentence in `plan.json`.

5. **F05** (P2) The design replaces the filed universe-zero convention with an unrestricted statement.

   The filed specification's Convention (i), board issue 40708, restricts schemes to universe 0. The design's Convention (i), lines 65–66, instead says that no universe restriction is part of any statement. This strengthens the filed scope without retaining the filed version. It also exceeds the formal signatures opened here: OAI26lib, `Cover.lean`, lines 20–26, and `Sheet.lean`, lines 27–28, use `Scheme.{0}`.

   Keep the general library goal, but explicitly carry the filed universe-zero statements as the specialization of the general targets, and distinguish that specialization from the universe-general extension when claiming a result is proved in the source development. This preserves both the filed contract and the desired generality. Update the baseline/convention description in the plan consistently.

**Summary.** Changes are needed: the flags-and-panels supplier cannot be resolved, repeated examples omit a field hypothesis, and the blow-up route has two incorrect assertions. The design also replaces the filed universe convention without retaining the filed version. There are five findings, no small corrections and no format notes; the source and ownership verification below is partial, not a certification of every locator or dependency.

## Verified sound

This is a design review: no `Suggested.lean` is present in the submitted design. Elaboration: **not available (this lane does not elaborate)**. There are consequently no sorried declarations to probe for padding, no import header to check and no elaborated signatures to certify. The package stage must assess the positioning, pencil, endpoint Chern-class and endpoint-lattice headlines against the pins; the abstract digit theorem is also a substantial statable theorem, not a boundary-case test.

The complete README and filed numbered targets were read. The plan's ten layer sections and four proposed supplier additions were inspected; it has no explicitly flagged unverified-locator field. No computational algorithm, sorry'd data, `set_option`, or machine path was found in the design text. No design file was edited, and the sources manifest was left identical to its original content.

### Computed adversarial witnesses

These are computations supporting the reviewed portions, not a claim that every auxiliary assertion has been certified. Source matches and supplier limitations are recorded separately.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Conventions (ii), corner names | c_Y=(0:0:1), c_W=(0:1:0) | at c_Y: (x,y,w,z)=(0,0,1,1); at c_W: (0,1,0,1) | corner/axis assignments agree | none |
| 1.1 cover and spectral-cover definition | P=1, P=T−a, P=T² over a field | quotient ranks 0,1,2; spectra empty, Spec k, one nonreduced point respectively | rank-zero and rank-one boundaries agree | none |
| 1.1 characteristic polynomial | u=(2,3) on k×k, k=ℚ | det(T−u)=(T−2)(T−3)=T²−5T+6; evaluations at 2,3 both 0 | characteristic rather than minimal polynomial is intended | none |
| 1.1 local isomorphism criterion | values 2,3; repeated value 2 | Vandermonde determinants 3−2=1 and 2−2=0 | distinct-value hypothesis separates the failure | none |
| 1.2 sheets | T²−y²−w² in characteristic ≠2; endpoint over 𝔽₃ | first book has corner roots ±1; endpoint W-polynomial takes values 1,2,2 and has 0 roots, not 2 | first example passes; second fails | R02 |
| 2.1 adjustment | h=1,d=65,m=9,n=4 | 81−65=16=4²; (9H−4E)²=81−16=65; (H−E)²=0 | signs and numerical threshold agree | none |
| 2.2 projection | ℙ² with O(2); disconnected double identity cover | O(2)²=4=degree; two source components give two line components in D | degree and connectedness control agree | none |
| 2.3 projected sheet | already spectral smooth degree-two sheet over ℂ | multiplication by T has characteristic polynomial P; ν=id; corner residue maps k→k have rank 1 | recovers an already spectral sheet | none |
| 3.1 good locus | (O,2) on Spec ℤ, then pullback to 𝔽₂ | stalk element 2 at (2) is nonzero but nonunit; residue value 0; good locus D(2), fibre good locus empty | distinguishes a nonzero germ from a generator | none |
| 3.2 marks | d=2, z=1, roots Y=(0,1), W=(2,3) over ℚ | δ=(−1)(1)(−1)(1)=1; m_Y,0 at u=0,1 equals 1,0 | ordered-pair sign agrees | none |
| 3.2 endpoint restrictions | (μ_A,μ_Z)=(1,0),(0,1) | first restriction base(A)+P_A−base(A)+T^d−T^d=P_A; second P_Z | pencil has its two prescribed endpoint books | none |
| 4.1 characteristic boundary | d=p | F_p=(T−x+y+w)^p; all partial derivatives 0 | failure of smoothness when d=0 in k agrees | none |
| 4.1 change of variables | q=2, c²+c=1 | coefficient of b³ is c²+c+1=0; difference is X²b+Xb² | sign and characteristic-two normalization agree | none |
| 4.1 parametrization branch | D=0 | v=r, r^q+r=0, U=−b′; v^q+v+DU=0+0=0 | no division by D on this branch | none |
| 4.2 Chern classes | ℙ² over algebraically closed k, n invertible; Spec ℝ,n=2 | Pic(ℙ²)/n=ℤ/n=H²(ℙ²,μ_n), Brauer n-torsion 0; Br(ℝ)[2]=ℤ/2 | positive case and missing-factorization control agree | none |
| 4.3 digits | A=ℤ², j=first projection, x=(8,5), ℓ=2,t=3,r=3 | take L=(0,1), v=7,b=(1,−2): 3(0,7)+8(1,−2)=(8,5) | digits need not be bounded independently of t | none |
| 4.3 composite-base digit argument | x=(9,5), ℓ=3,t=2,r=2 | v=7,b=(1,−1): 2(0,7)+9(1,−1)=(9,5) | coprime multiplier works | none |
| 4.3 t=0 | any x, modulus 1 | all digits 0, choose b=cx, giving cx=0+1b | boundary is consistent, not a headline target | none |
| proposed AVB addition | k[ε]/ε², u=ε, map ε↦0 | vector-space rank 2; kernel of map has dimension 1; only corner value 0 | local-isomorphism negative control works | none |
| proposed SSF blow-up addition | ℙ², point ideal I, H=O(1) | H⁰(I)=0; dim H⁰(I(1))=2 | claimed graded map has wrong degree-one target | R03 |
| proposed SSF blow-up route | chart (u,t)↦(u,ut) | fibres over (0,0),(1,0),(0,1): 𝔸¹, point, empty | not an affine space over base chart | R04 |
| proposed SSF connectedness addition | two disjoint planes; smooth curve with two simple zeros | divisor has 2 components in both cases; connected-source/depth-2 hypotheses fail respectively | negative controls agree | none |
| proposed AMAG addition | point blow-up, L=H−E, N=H | L²=0; (L+p^*N)²=(2H−E)²=4−1=3 | Segre tensor convention agrees | none |

### Source sample actually opened

Fourteen files from OAI26lib were retrieved through the sources service, including Position.lean in addition to the thirteen listed below. They were read as text; their proofs and transitive class instances were not built. The existing manifest key was reused. The initial fetch of Position.lean needed author-page classification; retrieval succeeded with OpenAI as author, so no reference request remains outstanding.

| target | source passage opened | verified portion and limitation |
|---|---|---|
| 1.1 | OAI26lib Cover.lean, IsCover and pull/surjective/dim, lines 20–53 | finite, flat, constant rank; positivity for surjectivity and dimension. Book and local-isomorphism files were not checked. |
| 1.2 | OAI26lib Sheet.lean, Sheet, lines 27–38 | integral X and D, d≥2, injective field-valued corner lists and points. Projection.lean was not checked. |
| 2.1 | OAI26lib Adjust.lean, Saved.next, squares, adjust, lines 59–118 | positive h, four-square route, threshold h(8h)², sufficiently large d, birational map and very ample output. Surgery.lean was not checked. |
| 2.2 | OAI26lib Position.lean, Surface.position and position, lines 25–63 | algebraically closed field, positive exponent, isomorphism on a nonempty open, smooth X and D. The ambient Bertini class is explicit; its discharged instance was not checked. |
| 2.3 | OAI26lib Projected.lean, integral_of_iso and projected, lines 28–34 and 98–106 | integral descent setup and projected sheet with identical corner data; Spectral class explicit. The full local isomorphism proof was not certified. |
| 3.1 | OAI26lib Gauge.lean lines 20–24, 30–57, 76–93; Family.lean lines 28–73; Paint.lean lines 23–47, 98–103 | normalization, multiplicative gauge, pullback, attachment, cartesian containment and pulled-back marks. Native-sheaf comparison with the missing supplier remains unresolved. |
| 3.2 | OAI26lib Pencil.lean, pencil, lines 23–33 | arbitrary field, two spectral endpoint data, a base, distinct places and a family containing both. Interpolate.lean and Ink.lean were not checked. |
| 4.1 | OAI26lib HermitianSurfaces/Param.lean, change_vars and Model.factor, lines 100–103, 158–179 | arbitrary possibly imperfect K, algebraically closed k, Frobenius twist and q>1. The finite-field generalization is an added argument, not this source signature. |
| 4.2 | OAI26lib HermitianSurfaces/Chern.lean, lines 46–54 and c1, lines 80–95 | n invertible, q>1, smooth sheet, equation and root datum, with Generic and EtHomotopy inputs. |
| 4.3 | OAI26lib HermitianSurfaces/Digits.lean, lattice_digits, lines 82–112; HermitianSpec.lean, Sheet.Lattice, lines 25–31; HermitianSurfaces/Proof.lean, lines 14–22 | quantifier order, finite C, kernel divisibility, degree-zero torsion, positive multiplier and bounded digits; the endpoint instance explicitly depends on Spectral, Generic, EtHomotopy and finiteness. Lattice.lean and the assembly discharge were not checked. |

StacksVarieties Lemma 48.3, tag 0FD9, printed p.111, extraction lines 5173–5178, has exactly the connectedness, properness, regular-section and depth-at-closed-points hypotheses claimed for the proposed addition. Its proof invokes 0FD8. StacksMorphisms Lemma 38.7(2), tag 0892, printed p.85, lines 3866–3869, supports pullback of ampleness along an affine morphism. Definition 39.1, tag 01VM, printed p.86, lines 3919–3925, uses arbitrary quasi-coherent projective bundles; the roadmap explicitly restricts its chosen witness to a finite free module. Lemma 44.7, tag 01WE, printed p.103, lines 4697–4713, uses closed immersions and the Segre embedding, accurately described as the closed-immersion case.

### Library and ownership evidence

At the pinned Mathlib, `Module.FinitePresentation.of_finite_of_flat_of_rankAtStalk_constant` in `Mathlib/RingTheory/LocalProperties/Invertible.lean:39` assumes a finite flat module and a common natural rank at maximal ideals. It supports the non-Noetherian improvement in 1.1(e). `AlgebraicGeometry.Scheme.Hom.finrank_pullback_snd` in `Mathlib/AlgebraicGeometry/Morphisms/FlatRank.lean:157` has the finite and flat hypotheses used in 1.1; `one_le_finrank_iff_surjective` is at line 202.

The following pinned Tau Ceti statements were opened, with their hypotheses, and are appropriately consumed rather than re-planned:

- `AlgebraicGeometry.Scheme.Hom.isFinite_of_isAmple_pullback`, `TauCeti/AlgebraicGeometry/LineBundle/FinitePullback.lean:39`: proper f and ample pullback.
- `AlgebraicGeometry.Scheme.Hom.flat_of_locallyQuasiFinite_to_projectivePlane`, `TauCeti/AlgebraicGeometry/ProjectiveSpectrum/ProjectivePlane.lean:40`: normal integral source, dimension at least two, locally quasi-finite and locally finite type, target built from a three-dimensional vector space.
- `AlgebraicGeometry.Scheme.Hom.smoothOfRelativeDimension_blowupToBase_comp_of_closedPoint`, `TauCeti/AlgebraicGeometry/Blowup/Point/Smooth.lean:40`: smooth relative dimension two and an étale residue-field morphism at the closed point.
- `AlgebraicGeometry.Scheme.IdealSheafData.exists_blowupExceptionalIsoProjectiveLine_of_closedPoint`, `TauCeti/AlgebraicGeometry/Blowup/Point/ExceptionalCurve.lean:127`: regular local ring of dimension two, with the exceptional ideal restricting to O(1).

The main roadmaps StableReduction §4.1 and SchemeAndStackFoundations §4.11 own generic blow-ups/modifications; the new embedding statement is intended for that existing foundation. AlgebraicModuliForArithmeticGeometry §1.4 owns relative very ampleness, while its Part II §§1.7 and 2.12 own numerical positivity and finite-field torsion. The four proposed additions must remain supplier additions, not become duplicate theories in this roadmap. A full duplication search of every proposed addition against all pinned declarations was not completed.

Overlap check: read the opening scopes of TwistedBundlesAndHermitianPencils, MinimalModelProgramDictionary, AlgebraicModuliForArithmeticGeometryPartII, K3SurfacesAndSymplecticBoundedness, TateShafarevichFiniteness, LogCalabiYauPairs and DynamicalDegreesOfRationalMaps; Kummer/relative classes belong to Part I, numerical positivity and torsion to AlgebraicModuliForArithmeticGeometryPartII, general K3/Picard theory to K3Surfaces and its sequel, generic blow-ups to StableReduction/SchemeAndStackFoundations, and the positioned-sheet/pencil/endpoint construction to this Part II. No competing owner of that construction was identified in those scopes; complete section-by-section overlap certification remains outstanding.

### Supplier citations

The table distinguishes a verified supply from a located section whose full contract was not audited. “Located” alone is not certification. Proposed additions were read in the design, not treated as sections already present on main.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | AlgebraicVectorBundles §§4.1–4.2 | located | not fully checked | linear schemes and relative Spec |
| 1.1 | proposed AlgebraicVectorBundles §4.3 | in design | yes, as proposed | spectral covers, characteristic polynomial and local criterion; not yet in supplier |
| 1.2 | RankGapsOnThickCrosses §1.1 | no | no | R01 |
| 1.2 | RankGapsOnThickCrosses §1.2 | no | no | R01 |
| 1.2 | StableReduction §2.5 | yes | yes for line bundles and relative ampleness | main README, section beginning line 477 |
| 1.2 | AlgebraicModuliForArithmeticGeometry §1.4 | yes | yes | main README, section beginning line 516 |
| 2.1 | SchemeAndStackFoundations §0.3 | located | not fully checked | relative Proj |
| 2.1 | SchemeAndStackFoundations §4.11 | yes | yes for blow-ups/modifications | main section |
| 2.1 | SchemeAndStackFoundations §5.9 | yes | yes for the surface pairing | main section |
| 2.1 | proposed SchemeAndStackFoundations §4.27 | in design | route needs correction | R03–R04 |
| 2.1 | StableReduction §4.1 | yes | yes | Rees algebra, exceptional ideal and projectivity, main README line 813 |
| 2.1 | AlgebraicModuliForArithmeticGeometry §1.4 | yes | yes | relative very ampleness |
| 2.1 | proposed AlgebraicModuliForArithmeticGeometry §1.11 | in design | yes for its stated finite trivial-bundle witnesses | Segre/Veronese argument |
| 2.1 | CyclotomicClassGroupsAndStickelberger §4.3 | located | not fully checked | numerical intersections are explicitly among its subjects |
| 2.1 | NeronModelsAndSemistableAbelianVarietiesPartII §4.0 | located | not fully checked | rational-surface blow-up prerequisites |
| 2.2 | SchemeAndStackFoundations §4.13 | located | not fully checked | regular schemes and Bertini |
| 2.2 | proposed SchemeAndStackFoundations §4.28 | in design | yes | Stacks 0FD9 verified |
| 2.2 | ModularCurves §0.9 | located | not fully checked | regularity and flatness; pinned plane-flatness theorem separately verified |
| 2.2 | StableReduction §2.5 | yes | yes for the stated projective geometry | pinned finiteness theorem separately verified |
| 2.2 | CyclotomicClassGroupsAndStickelberger §4.3 | located | not fully checked | projection formula audit incomplete |
| 3.1 | RankGapsOnThickCrosses §1.1 | no | no | R01 |
| 3.1 | RankGapsOnThickCrosses §1.2 | no | no | R01 |
| 4.1 | SchemeAndStackFoundations §0.9a | located | not fully checked | smoothness certificate and integrality |
| 4.2 | TwistedBundlesAndHermitianPencils §1.1 | yes, open head 7673 | located, not fully checked | Kummer finite level |
| 4.2 | TwistedBundlesAndHermitianPencils §1.2 | yes, same head | located, not fully checked | ℓ-adic limit |
| 4.2 | TwistedBundlesAndHermitianPencils §1.3 | yes, same head | located, not fully checked | kernel of κ |
| 4.2 | TwistedBundlesAndHermitianPencils §3.1 | located | not fully checked | generic-point injectivity is independently present in Purity §7.9 |
| 4.2 | RankGapsOnThickCrosses §1.1 | no | no | R01 |
| 4.2 | EtaleCohomologyFoundations §F.0.4 | yes | yes | universal homeomorphism invariance, main README lines 445–461 |
| 4.2 | EtaleCohomologyFoundations §F.3 | located | not fully checked | finiteness |
| 4.2 | EtaleCohomologyFoundations §F.10.2 | yes | yes | later paragraph explicitly states absolute Frobenius identity; not confused with geometric Frobenius |
| 4.2 | LefschetzPencilsAndVanishingCycles §2.5 | yes | homotopy invariance located | complete affine-vanishing specialization not audited |
| 4.2 | SchemeAndStackFoundations §2.22 | located | not fully checked | Brauer comparison |
| 4.2 | PurityForFlatCohomology §7.9 | yes | yes | regular noetherian integral case, main README lines 2610–2614 |
| 4.2 | PurityForFlatCohomology §8.10 | yes | yes | intersection inside function-field cohomology, lines 3251–3254 |
| 4.3 | TwistedBundlesAndHermitianPencils §1.1 | located | not fully checked | Kummer divisibility |
| 4.3 | TwistedBundlesAndHermitianPencils §4.3 | located | not fully checked | relative classes |
| 4.3 | SchemeAndStackFoundations §3.3 | located | not fully checked | curve degree |
| 4.3 | AlgebraicModuliForArithmeticGeometryPartII §1.7 | yes | yes | arbitrary-field Nakai–Moishezon, main README line 331 |
| 4.3 | AlgebraicModuliForArithmeticGeometryPartII §2.12 | yes | yes | proper scheme over an algebraic extension of a finite field, main README line 596 |
| 4.3 | EtaleCohomologyFoundations §F.3 | located | not fully checked | finiteness |
| proposed AVB §4.3 | AlgebraicVectorBundles §§4.1–4.2 | located | not fully checked | total space and relative Spec |
| proposed SSF §4.27 | StableReduction §4.1 | yes | yes | untwisted Rees algebra and exceptional ideal; R03 distinguishes the twist |

The other proposed-addition Needs references (§§0.3, 4.11, 4.13, 5.9 and §1.4) are internal to their intended suppliers; their existence was located, but their complete proof-input coverage was not certified. Blanket assertions that all cross-roadmap citations were resolved would therefore be unwarranted.

### Mechanical direction and section checks

Dependency-order output:

```text
candidate: TwistedBundlesAndHermitianPencilsPartII is not in the merge order yet; checked as if placed after TwistedBundlesAndHermitianPencils (the intake inserts it when its design is accepted)
depcheck: 68 roadmaps, 255 edges, 0 problem(s)
```

Section-check output:

```text
UNRESOLVED: TauCetiRoadmap/TwistedBundlesAndHermitianPencilsPartII/README.md:316: RankGapsOnThickCrosses §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/TwistedBundlesAndHermitianPencilsPartII/README.md:316: RankGapsOnThickCrosses §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/TwistedBundlesAndHermitianPencilsPartII/README.md:651: RankGapsOnThickCrosses §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/TwistedBundlesAndHermitianPencilsPartII/README.md:651: RankGapsOnThickCrosses §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/TwistedBundlesAndHermitianPencilsPartII/README.md:879: RankGapsOnThickCrosses §1.1: no roadmap has that name
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: TwistedBundlesAndHermitianPencils (#7673 at 825b153)
sections: 5 finding(s) against 784cd2cc8ac9 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD or CYCLE line was produced. The five unresolved occurrences are one ownership/interface issue, R01.

### Downstream use

Downstream use: positioning, 5 clauses: integral smooth projective surface → 2.1 convention; arbitrarily large degree → 2.1(b); degree p^e+1 → 2.2(d); birational morphism → 2.1(a) and 2.2(d); smooth sheet and D → 2.2(a)–(d), with the flag-interface obstruction R01.

Downstream use: pencil with attached initial sheet, 5 clauses: projected spectral sheet → 2.3; identical corner values → 2.3; two endpoint fibres over ℙ¹ → 3.2(c)–(d); attachment through ν → 3.1(d),(e)(ii); panel flag → 3.1(e)(i), whose supplier is unresolved in R01.

Downstream use: endpoint specification, 5 clauses: degree p^e+1 → 4.1(c); smooth X,D → 4.1(b); finite-level Chern surjectivity → 4.2(b); finitely many bundles trivial on D and a fixed multiplier → 4.3(a),(c); every t, every root datum and coprime r → 4.3(b),(e). The finite-field torsion input is actually stated in AlgebraicModuliForArithmeticGeometryPartII §2.12(b).

### Filed specification

The following comparison concerns board issue 40708. The numbered mathematical results have their designated places; this records the comparison made, not certification of every source status.

| filed section | design location | comparison |
|---|---|---|
| §7 | 1.1 | reworded; original (d)(iv),(v) retained beside stronger (e),(f) |
| §8 | 1.2 and Convention (ii) | reworded; extra base-scheme statement 1.2(a) |
| §9 | 2.1 | reworded; degree adjustment and one-step statement retained |
| §10 | 2.2 | reworded; original statements retained beside (e),(f) |
| §11 | 2.3 | reworded; projected sheet and local isomorphism retained |
| §12 | 3.1 | reworded using invertible sheaves; normalized-germ supplier comparison remains unverified |
| §13 | 3.2 | reworded; base, painting and pencil retained |
| §14 | 4.1 | reworded; original algebraically closed case retained beside (e) |
| §15 | 4.2(b),(c) | reworded; explicit distinction between H²(𝔾_m) and its Brauer subgroup |
| §16 | 4.3 | reworded; digit bounds, multiplier and order of quantifiers retained |

Filed text: 10 sections compared, together with the conventions; departures: R05.

### Beyond the filed text

The explicit additions are 1.1(e),(f), 1.2(a), 2.2(e),(f), 4.1(e), 4.2(a), the promotion of the filed ℓ-adic consequence into 4.2(c), and the new Checks. The general-base finite-locally-free argument is supported at the pin; connectedness is supported by Stacks 0FD9; the field extension in 4.1(e) uses surjectivity of the finite-field trace and splitting of T^q+T. These additions were assessed mathematically at the level recorded above. The universe extension also needs the explicit fidelity repair R05.

Source independence: the source passages listed in the ten sample rows, together with the three StacksMorphisms passages and StacksVarieties 0FD9, were compared with the corresponding prose; no copied prose was identified in those comparisons. OAI26lib supplies all 10 sections' principal Locator blocks. Its full collection arrangement was not audited: only Main.lean's import list and the fetched files were read. The layer dependencies do force covers before projection and painting, and parametrization before Chern classes before the lattice. This is a partial wording/arrangement check, not the requested complete independence certification.

Research link: the positioning, spectral pencil and Hermitian endpoint support the surface deformation input to the Tate-conjecture programme of OpenAI (2026), OAI26TCD Introduction and the design's downstream-consumer paragraph. The source introduction also states the intended global-function-field Birch–Swinnerton-Dyer application.

Scope: in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions”, covers the non-refereed OpenAI formal collection: positioning, pencil, Chern-class and endpoint declarations were opened. The field is algebraic geometry; the construction connects to the Tate and function-field BSD programme in OAI26TCD. Its bottom layer uses native schemes and line bundles. This scope decision does not certify the proofs or unresolved suppliers.

## Not verifiable

- This review does not certify every locator. The unchecked files are explicitly identified in the sample table; in particular, the class-discharge claims in Convention (iii), all auxiliary locator declarations, and all manuscript comparisons remain to be checked. The initial manifest extraction for OAI26lib contains Main.lean only; fourteen additional source files were retrieved, but a full collection audit was not completed.
- The complete source-independence pass, including five further passages beyond the locator sample and the dominant source's full arrangement, remains incomplete. No unavailable or paywalled source was encountered among the successfully fetched files; this is unfinished checking, not an access refusal.
- RankGapsOnThickCrosses §§1.1–1.2 and §1.5 cannot be opened in the supplied repository/head/package inventory. The claimed normalized-family versus native-sheaf comparison cannot be verified without them.
- Complete supplier-section semantics, all pinned declaration names, all library duplication checks and the absence of competing ownership beyond the scopes read are not certified. Rows marked “not fully checked” must not be inherited as sound in another round.
- No Lean elaboration, `#check` audit or one-tactic probe was performed: not available in this design lane, and no acceptance-test file is part of this design.
- No previous review or maintainer review notes were supplied. There is no prior computed table on which this report relies.

## Source issues

- none

## For the human reviewers

- The dominant source OAI26lib's full collection arrangement was not checked. Only the files identified in the sample table and Main.lean were read; the complete independence audit remains outstanding.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "15771617702ce7c7bcb828783245ab8068849a50", "job": "REV-DESIGN-TwistedBundlesAndHermitianPencilsPartII", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-4"} -->
