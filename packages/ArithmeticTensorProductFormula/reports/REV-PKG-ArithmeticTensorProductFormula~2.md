<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41351#issuecomment-7915481867 -->
Review (codex) of 919c044

Verdict: needs_changes

> [!WARNING]
> **Possibly out of scope.** The subject is mathematics. Decision 1 covers the OpenAI formal tensor development, its unrefereed publication and research fit. The located sources Pupil/Spin.radial_average and Root/Unique.unique are on Site, whereas §§9.2 and 11.5 are separate headlines for arbitrary finite-dimensional invariant measures and separable Hilbert spaces. No refereed source for those general statements is present in the supplied source set. Native Gaussian, sphere and characteristic-function APIs provide direct library contact.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 20 passages compared with 2 source works, including the seeded sample and five further passages (tariff, comparison, Bose density, homogeneous integration and switch); no copied expressive passage identified. Largest share OAI26lib: 47 of 65 positive source occurrences on the 49 “Locators:” lines. The manuscript order places masks before scored volume; this roadmap's widths → prices → scores → volumes and Bose/features → masks → switch chains follow its Needs edges. The relevant library module/import organization and manuscript section arrangement do not impose a one-to-one chapter plan here.

**Research link:** OpenAI (2026), OAI26RHE §§3.10–3.11 and OAI26lib HeckeWeil/T and HeckeWeil/Prism, use scored tensor prices, Bose integrals and the two-wire estimate in the arithmetic tensor product programme. This connection is supported by the README and the source passages read, not by an independent verification of the full claimed arithmetic application.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

1. **F01** (P2) Four general supplier additions are still recorded as sections of the consumer.

   The earlier roadmaps cannot supply these results from the locations to which the package assigns them. In packages/ArithmeticTensorProductFormula/README.md, the ownership sentences at lines 377, 1049, 1216 and 1592 place, respectively, archimedean local prices and the soft-maximum extensions in ArithmeticTensorPrices Layer 8, invariant-measure integration in MeanWidthAndCauchyFormulas Layer 3, and hinge determination in InfinitelyDivisibleLawsAndTriangularArrays Layer 3. Lines 1845–1850 repeat those assignments. However, packages/ArithmeticTensorProductFormula/additions.json lines 3–6 name ArithmeticTensorProductFormula as supplier for all four. There are no units adding them to those suppliers. I opened the suppliers on main: TauCetiRoadmap/ArithmeticTensorPrices/README.md lines 525–614 still ends Layer 8 at §8.5; TauCetiRoadmap/MeanWidthAndCauchyFormulas/README.md lines 233–315 ends Layer 3 at §3.3; TauCetiRoadmap/InfinitelyDivisibleLawsAndTriangularArrays/README.md lines 411 onward ends its numbered Layer 3 units at §3.7. Their existing statements do not contain these extensions.

   Re-raised: F03. The repair's explanation invokes a section-check limitation, not a change of mathematical ownership. A citation-only probe to an absent supplier section cannot replace the required supplier addition. The rule permitting a local section applies to a completed supplier, an open new supplier, or a consumer-specific result; these three suppliers are active roadmaps on main, and these four statements are explicitly general. Prepare the four addition units at the ends of the identified layers, record their actual suppliers, and cite them from the retained consumer sections. At the inspected heads the proposed ids remain ArithmeticTensorPrices §§8.6–8.7, MeanWidthAndCauchyFormulas §3.4 and InfinitelyDivisibleLawsAndTriangularArrays §3.8, subject to the prescribed reserved-id check. If the checker cannot materialize the additions, report that limitation rather than changing their owner. Keep §1.2 here: its intended supplier, SpectralPointsOfPlacedTensors, is an open new roadmap and falls under the explicit exception. This also settles the still-unfulfilled supplier additions in the filed text §§2, 7 and 9, board issue 40657.

**Summary.** Possibly out of scope: two general analytic headlines exceed the generality of the formal development covered by decision 1. Four of the five earlier findings and the small correction are repaired. The remaining supplier-ownership finding is partly repaired but still blocks acceptance; the Lean file elaborates with ten sorry warnings. There are no new small corrections or format notes.

## Verified sound

The five package inputs, the previous findings and repair, the 49 numbered README sections, and the ten admitted headline signatures were read. The mathematics below records fresh computations; earlier numerical checks were used only as corroboration, not as evidence of new source verification. No package source text was changed. No sorry-valued data, set_option, route-specific prime restriction, computational algorithm, or second copy of this roadmap on main was found. The core classification is appropriate.

### Earlier findings

| earlier remark | outcome | repaired passage and verification |
|---|---|---|
| F01 | repaired | §6.2, lines 871–872: “g ← h (c) gives” and “g ← h (c) and g′ ← h′ (d) give”. GetsAPI.shift and prod both take the original comparison; the new confinement counterexample correctly excludes the unpremised statements. |
| F02 | repaired | §2.5 states all three dictionary clauses; Suggested.lean lines 407–414 now declares isPrice_iff_isArchLocalPrice. groupAlong and IsArchLocalPrice have real bodies and concrete laws. |
| F03 | partly repaired | “Five of its sections state general facts whose subject is a layer of another roadmap” (line 1845) corrects the ownership description but not the addition records: R01. |
| F04 | repaired | §1.4, line 166 explicitly retains “w(S) ≤ 10R” and the corresponding inserted-point bound, followed by the sharper bounds with 4. |
| F05 | repaired | §9.4, line 1280 restores “the case n = 3 of the radial formula of RadonTransform §6.1”, with the independent polar-coordinate derivation. |
| C01 | repaired | §1.2 gives “1·2/1, 2·π/2, 3·(4π/3)/π”; these equal 2, π and 4. |

The restored-premise pattern was checked against the remaining comparison bullets. The constant-10 statements remain targets, not merely Checks. The general-statement ownership pattern occurs in the five sections listed above; the open-supplier exception applies only to §1.2.

### Elaboration, signatures and padding

Running `lake env lean` on the package Suggested.lean from the content checkout exited 0 with exactly ten warnings, all “declaration uses sorry”. No import build was required. A separate copy with `#check @` for all 60 explicit declarations also exited 0. The apparently lost binders in groupAlong, coordData and hubData are not mathematical hypotheses: these definitions need only coefficient data or setoids, not a field structure. The dictionary retains the tariff and its flag; the measure theorem retains completeness, second countability, Borel structure and s-finiteness. No binder correction is needed.

Each of the ten sorry proofs was replaced on a separate copy by attempts using rfl, infer_instance and simp. All ten remained unsolved. None states a boundary case or repeats a README Check. Searches of the pinned sources for the new price predicates, Bose objects and hinge determination found no direct one-lemma replacement. The nearby layer-cake and characteristic-function results do not state the hinge-determination theorem.

| headline | Suggested.lean theorem | result |
|---|---|---|
| §1.2 Gaussian formula | firstIntrinsicVolume_eq_sqrt_two_pi_mul_integral_sup' | stated |
| §1.2 far-point limit | tendsto_firstIntrinsicVolume_insert_smul_sub | stated |
| §2.4 nonarchimedean dictionary | isPrice_iff_isLocalPrice | forward, existence and uniqueness clauses stated |
| §2.5 archimedean dictionary | isPrice_iff_isArchLocalPrice | forward, existence and uniqueness clauses stated |
| §9.2 invariant homogeneous integration | integral_eq_integral_norm_mul_integral_uniformSphereMeasure | stated |
| §9.5 hinge integral | integral_hinge_boseMeasure | stated, including the zero-direction convention |
| §9.5 homogeneous Bose integral | integral_boseMeasure_of_homogeneous | stated for q ≥ 1 |
| §11.5 hinge determination | measure_eq_of_integral_hinge_eq | stated on separable Hilbert spaces |
| §12.1 weighted density bound | boseDensity_bound | stated with the actual constant |
| §13.1 two-wire estimate | exists_abs_volumePerRow_switch_sub_le | constant quantified before all parameters |

### Adversarial computations

Values in this table are computations on the stated definitions or consequences on explicitly indicated instances, not proofs of the general theorems. No repaired formula fails these tests.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 | empty set, singleton, unit segment | 0; 0; √(2π)/√(2π) = 1, equal to segment length 1 | agrees | none |
| 1.2 Gaussian formula | dimensions 0,1,2,3 | at dimension 0: 0 = 0; spherical constants √(2π)Eχ_d = 2,π,4 = dκ_d/κ_(d−1) | agrees | none |
| 1.2 far point | segment of length 1, orthogonal hub J=10 | W=10.52493781; W−J=0.52493781 → 0.5=W(segment)/2 | agrees | none |
| 1.3 | triangle with sides 3,4,5; pair ±x, norm 1 | width 6 ≤ 7=sum of norms; pair width 2=2·1 | agrees | none |
| 1.4 | R=0 and R=1 | 0≤0; sharper upper bound 4≤10 | filed bound follows | none |
| 2.2 | three corners 00,01,10; all four corners; empty indices | missing tuple 11: 0 realizations versus required 1; four corners: 1 each; empty layout: gluing conditional false, empty product cardinality 1 versus index cardinality 0 | distinctions correct | none |
| 2.4 | 3-adic A=3 diag(1,3), scale 1 | op norm 1/3; nats charge −ln3; bits −log₂3; ln2·(−log₂3)=−ln3 | normalization agrees | none |
| 2.5 | T=(3,4), W=0, scale 1 | soft_(1/2)(ln3,ln4)=ln5=1.60943791; wrong width 0 gives ln4=1.38629436 | correction λ/2 required | none |
| 2.5 grouping | dimensions 2 and 3; empty fibre; a zero-dimensional leg | grouped dimensions 6,1,0; index tuple cardinalities 6,1,0 | agrees with supplier | none |
| 2.5 local operator and move | permutation; no columns; moved leg dimensions 1 and 0 | operator norms 1,0; dimension-1 moving cost 0; dimension-0 tensors both zero and values both bottom | agrees | none |
| 3.2–3.3 | binary square, product score versus additive score; cold entry price at scores 0,3 | mixed differences 1 versus 0; scored values max(0,3)=3, or 0 after deleting second entry | detects wrong score and support | none |
| 4.3 | two diagonal unit entries, cut width 1 | log rank(I₂)=ln2=soft₁(0,0)=0.69314718; nonarchimedean correction 0 | agrees | none |
| 4.5 | scalar local map 3 at 3-adic tariff, score 0; homogeneity at scale 0 | charge 3=−ln3 on both sides of local bound; collapsed nonzero cold tensor 0=0·P | agrees | none |
| 4.6 | binary copies, scores 0,1 | a₁=1, a₂=2, a₃=2+ln3=3.09861229≥3; limiting value ln(1+e)=1.31326169 | superadditivity check agrees | none |
| 5.2 | two one-row wires at 0 | tagged sum matrix diag(1,1)=I₂; concatenation matrix (1,1), dimensions 1×2 | operations distinguished | none |
| 5.3 | two-row wire, J=100, r‖a‖=1 | (√10001−100)ln2=0.00346565→0; omitted archimedean correction would leave ln2/2=0.34657359 | subtraction correct | none |
| 6.2 | a≠0, g=wire_a, h=wire_0, s₀ empty | {a} not contained in {0}; comparison false before and after zero shift or product with a one-row wire | repaired premise excludes witness | none |
| 7.1 | A=diag(1,3), 3-adic tariff; shifted wire by 2 | total −ln3=−1.09861229=0+ln|det A|₃; per-row volume 2=0+2 | signs agree | none |
| 7.2 | identity wire, one label; identity face | total split difference 0, bound 0; face volume 0≤0 | boundary consistent | none |
| 7.3 | collapse of I₂, scale 1 | nonarchimedean 0≤ln1=0; archimedean 0≤ln√2−ln2/2=0 | Frobenius normalization correct | none |
| 7.4 | q=(1/2,1/2), c=(0,2); countable c_i=−i | weighted soft at w=100 is 1.00499992→1; log geometric sum 0.45867515; empty family gives bottom, not log0=0 | agrees | none |
| 7.5 | two one-row wires tagged at 0 and a, r‖a‖=1 | entropy correction (1/2)(2ln2)=ln2; direct total 2·(ln2/2)=ln2 | agrees | none |
| 8.1 | cold one-row wire shifted by 1 | fee 1; at J=1 RHS ln(e)=1; at J=0 totalized expression would be 0 | positive-J premise needed | none |
| 9.2 | δ₁+δ₋₁ in dimension 1, f=x⁺; noninvariant δ_e in dimension 3 | 1=2·1/2; noninvariant case 1≠1·1/4 | invariance essential | none |
| 9.4 | zero frequency, height 2 | 2∫₂^∞r^(−3)dr=1/4=τ^(−2) | restored radial citation agrees | none |
| 9.5 | q=1; q=2, f=norm; q=0, unit hinge at 1 | 0=0; 4ln2=2.77258872; Σe^(−n)/n=−ln(1−e^(−1))=0.45867515 | agrees | none |
| 10.3–10.4 | atom scores −1/(n+1); two tagged unit words, width 1 | supremum 0, unattained; exp(ln2)=2=1+1 | agrees | none |
| 11.4 | one variable, polynomial X²+3; hinge threshold 1 | coefficients at degrees 0,1,2 are 3,0,1; extraction score at degree 2 is −2b; excess 0.45867515=lnZ₀(1) | signs agree | none |
| 11.5 | δ₁ versus δ₂ on ℝ, x=1,a=1/2; δ₁ versus δ₁+δ₀ | hinges 1/2 versus 3/2; in second pair hinges equal but mass at 0 differs by 1 | hypotheses distinguish measures | none |
| 11.6 | tap mask, no branches | profile p, normalizer ∫(p−p)=0; packet=tap; idempotence gives tap²=tap | agrees | none |
| 11.7 | empty index family; one-row top c=0 and branch (e,−1) | product 1, excess sum 0, result [0]; nontrivial excess 0.45867515; tied branch (e,0) has infinite positive hinge integral | strictness needed | none |
| 12.1 | (d,p₁,‖p₂‖)=(1,0,0),(1000,1,1),(1000,0,3) | LHS 0.65101122,0.73918527,9.27850610; RHS 189666.05461625 in each case | numerical check agrees | none |
| 13.1 | one row, s=−2; all destinations zero | L=0, call=2, volume=2, error 0; at zero destinations RHS bound 0 and error 0 | boundary and quantifier order consistent | none |

### Seeded source sample

The cached texts were read at commit 25d68c0. Source-file paths in this table are locators within OAI26lib, under lean/OAI/NumberTheory. No new source or manifest entry was needed. The manuscript's printed page numbers were read from its running heads, not inferred from extraction markers.

| target | source opened and conclusion |
|---|---|
| 1.1 | OAI26RHE Definition 3.4, printed p.114; OAI26lib HeckeWeil/T/Defs.lean, width, lines 25–30: same √(2π) normalization. |
| 1.2 | Transcendence/TensorRate/Width.lean, W, lines 24–30 supplies the width definition, not the general intrinsic-volume theorem. HeckeWeil/T/Width/Hub.lean, large_pair and hub_rule, supplies the Site limit. The wider theorem is supported by the explicit Gaussian/spherical derivation and SpectralPointsOfPlacedTensors §8.1. |
| 1.3 | HeckeWeil/T/WidthAPI.lean, WidthRules and width_triangle, lines 20–66: finite-dimensional spaces, arbitrary real dilation, isometric embeddings and the same triangle constant. |
| 2.2 | Transcendence/Tensor/Layout.lean, Layout, atom, prod, Pure: glue takes an element of X, so the empty-layout exception is justified. |
| 2.5 | HeckeWeil/T/Defs.lean, Tariff.F, op and Price, lines 80–127: ℓ² norm, full operator norm and correction λ/2 with flag on. The dictionary is a local derivation, not a theorem purportedly found in this file. |
| 4.3 | HeckeWeil/T/ScoreAPI.lean, score_direct, score_sum_le, score_ghz, lines 111–134: same nonempty containing set, block condition and correction. OAI26RHE Lemma 3.150, p.302 is the geometric special case. |
| 4.5 | Same file, score_bound, score_mv, score_expand and score_hom, lines 164–197: separation, scores and fullness retained in the layer's standing assumptions. Generic sites are an extension of the Euclidean source. |
| 5.2 | HeckeWeil/T/Sum.lean, tags, sumView, sum, concat, lines 30–37 and 122–138: origin included; block diagonal versus common rows agrees. |
| 7.1 | HeckeWeil/T/VolAPI.lean, vol_limit through total_prod, lines 31–77: determinant term λ ln|det|, nonempty assumptions for shifts/products and empty-row normalization agree. OAI26RHE Lemma 3.152, p.304 is narrower. |
| 7.2 | Same file, total_split, vol_face, vol_gets, total_gets, lines 78–98: visibility, fullness of the face and nonempty rows for per-row comparison retained. |
| 7.3 | Same file, vol_transl through vol_hom, lines 100–164: goodness, convex weights, full rows, tiling and Frobenius bound agree. |
| 11.4 | HeckeWeil/Prism/MaskAPI.lean, roots and excess, lines 18–27: coefficient extraction and negative score sign agree. |
| 11.5 | HeckeWeil/Prism/Root/Unique.lean, unique, lines 186–228 proves determination against B₀ on Site. The separable-Hilbert theorem is a generalization with its own route, not a verbatim source theorem; see the scope question. |
| 11.6 | HeckeWeil/Prism/MaskAPI.lean, MaskRules, lines 29–67 and MaskAPI, lines 78–82: goodness and strict main-intercept bounds agree. OAI26RHE pp.177–182 uses the different array-pressure formulation that the README identifies. |
| 11.7 | Same file, via_root_tap and via_roots, lines 68–75; Root/Scalar.lean, TopTap and scalar_eq: bank goodness and below-intercept hypotheses agree; top pair must occur, and distinct ties are excluded. |

### Suppliers and duplication

Current heads were read for SpectralPointsOfPlacedTensors (pull request 6836), ArithmeticTensorPricesPartII (6991) and RadonTransform (6098). Main supplier sections were read in the content checkout. The new grouping uses the native CoordTensor fields, not another tensor object. Existing scalar soft maxima, coordinate tensors and intrinsic volumes remain cited; the new statements concern prices, Gaussian comparisons and Bose integrals.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | LowRankRandomizedAndTensorApproximation §3.1 | README:324 | yes | unnormalized Gaussian width |
| 1.2 | SpectralPointsOfPlacedTensors §8.1 | PR 6836 README:671 | yes | spherical intrinsic-volume formula |
| 1.2 | StandardDistributions §§10.4,12.1 | README:5776,8132 | yes | chi mean, Gaussian polar law |
| 1.3 | SpectralPointsOfPlacedTensors §8.1 | same | yes | intrinsic-volume laws |
| 1.4 | StandardDistributions §10.4 | same | yes | chi mean |
| 2.2 | SpectralPointsOfPlacedTensors §1.3 | PR 6836 README:78 | yes | placed tensors |
| 2.3 | ArithmeticTensorPrices §§8.1,8.4 | README:525,577 | yes | finite soft maximum and widths |
| 2.4 | ArithmeticTensorPrices §§8.3–8.5,9.2 | README:557–631 | yes | local prices and relocation |
| 2.4 | ArithmeticTensorPricesPartII §1.2 | PR 6991 README:66 | yes | translation with norm-valued pair widths |
| 2.4 | SpectralPointsOfPlacedTensors §1.3 | PR 6836 README:78 | yes | grouped placed tensors |
| 2.5 | ArithmeticTensorPrices §§8.1,8.4 | README:525,577 | yes for background | general extension remains R01 |
| 2.5 | SpectralPointsOfPlacedTensors §§1.1,1.3 | PR 6836 README:38,78 | yes | grouping and placement |
| 4.1 | ArithmeticTensorPrices §9.1 | README:618 | yes | simple tensors and entry bound |
| 4.3 | ArithmeticTensorPrices §§8.4,9.2 | README:577,631 | yes | block and sum laws |
| 4.3 | LargeDeviations §6.1 | README:750 | yes | type counts and entropy |
| 4.4 | ArithmeticTensorPrices §9.2 | README:631 | yes | moving legs |
| 4.4 | ArithmeticTensorPricesPartII §§1.1,1.2 | PR 6991 README:42,66 | yes | joint convexity, translation |
| 4.6 | SubadditiveAndMultiplicativeErgodicTheorems §1.1 | README:139 | yes | Fekete; bounded case cited from Mathlib |
| 7.4 | ArithmeticTensorPrices §8.1 | README:525 | yes for finite case | extension remains R01 |
| 7.4,7.5 | OnlineConvexOptimization §3.2 | README:336 | yes | finite Gibbs variational inequality |
| 9.1 | StandardDistributions §1.3 | README:504 | yes | geometric occupations |
| 9.2 | StandardDistributions §12.1 | README:8132 | yes | uniform sphere |
| 9.4 | RadonTransform §6.1 | PR 6098 README:499 | yes | comparison only, not a Needs edge |
| 9.5 | StandardDistributions §§1.3,10.4 | README:504,5776 | yes | geometric moments and chi mean |

Key native declarations opened at the pins:

| declaration | file and line | distinction checked |
|---|---|---|
| Fintype.equivFin | Mathlib/Data/Fintype/EquivFin.lean:79 | equivalence with Fin(card), including empty types |
| TauCeti.CoordTensor | TauCeti/LinearAlgebra/CoordTensor/Basic.lean:99 | dimensions may be zero; no field hypothesis on the carrier |
| Matrix.kroneckerPi | TauCeti/LinearAlgebra/Matrix/Kronecker/Pi.lean:87 | family of local matrices |
| TauCeti.intrinsicVolume | TauCeti/Geometry/Euclidean/IntegralGeometry/IntrinsicVolume.lean:109 | interpolation carrier; does not itself supply the Gaussian theorem |
| TauCeti.Probability.eq_measure_univ_smul_uniformSphereMeasure | TauCeti/Probability/Distributions/Uniform/Sphere/Rotation.lean:82 | s-finite invariant sphere measure; §9.2 supplies finiteness by weighting |
| MeasureTheory.Measure.ext_of_charFun | Mathlib/MeasureTheory/Measure/CharacteristicFunction/Basic.lean:259 | finite measures on a complete second-countable Borel inner-product space; used after weighting in §11.5 |

The dependency check returned:

```text
depcheck: 66 roadmaps, 235 edges, 0 problem(s)
```

The section check returned:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: SpectralPointsOfPlacedTensors (#6836 at ccb2323); ArithmeticTensorPricesPartII (#6991 at 571f6d5)
sections: 0 finding(s) against c1c913c51960 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

The successful checks describe the current graph; they do not supply the missing addition units of R01. No current check output was set aside.

Overlap check: read ArithmeticTensorPricesPartII (6991), ArithmeticTensorPrices (main and revisions 5447, 7134, 7654), PlanarPricesInPositiveCharacteristic (7654), PortfolioTheory and DiscriminantAnalysisAndLogisticRegression, and SpectralPointsOfPlacedTensors (6836); finite soft maxima/local prices → ArithmeticTensorPrices, placement convexity/translation → ArithmeticTensorPricesPartII, grouping/placed tensors/intrinsic volume → SpectralPointsOfPlacedTensors, planar dual-test existence → PlanarPricesInPositiveCharacteristic. The finance and classification roadmaps share no owned object. No dropped citation or conflicting revision of this package was identified. The results/headings closest list is empty.

Downstream use: local-price dictionaries, 6 clauses: tariff and positive scale → §2.1; layouts/native coordinate tensors → §2.2 and CoordTensor; price laws → §2.3; nonarchimedean local prices → ArithmeticTensorPrices §§8.3–8.4; grouping and archimedean laws → §2.5; conversion, extension and uniqueness → §§2.4–2.5 and their two Lean signatures. R01 concerns where the general archimedean predicate is supplied, not its new signature.

Downstream use: Bose integrals and determination, 7 clauses: density and occupations → §9.1; integrability → §9.3; slices → §9.4; hinge evaluation → §9.5(f); invariant homogeneous reduction → §9.2; homogeneous calibration → §9.5(h); equality of measures under zero-mass and integrated-tail assumptions → §11.5 and its Lean signature, with finite weighted characteristic functions supplied by Mathlib Measure.ext_of_charFun.

Downstream use: two-wire estimate, 8 clauses: finite nonempty rows and field → §13.1 signature; tariff and price → §§2.1–2.3; actual tagged switch → §§5.2,13.1 and switchData/switchMatrix; volume and its limit → §§5.3,7.1; masks/root extraction → §§11.6–11.7; density control → §12.1; normalized Gaussian call → §13.1 and gaussianReal 0 1; uniform constant before all parameters → exists_abs_volumePerRow_switch_sub_le. The complete signature elaborates on native carriers.

### Filed text and additions

The following comparisons concern the filed text of board issue 40657. Earlier recorded mathematical corrections are preserved.

| filed section | package | result |
|---|---|---|
| 1 | 1.1–1.4 | reworded; constant-10 bounds restored; sharper bounds retained beside them |
| 2 | 2.1–2.5 | dictionaries and tariff laws carried; requested supplier addition remains R01 |
| 3 | 3.1–3.3 | views, scores, boxes, fibre-sum expansion and scored norms carried |
| 4 | 4.1–4.6 | rules carried; explicit limit retained; generic-site extension includes the filed case |
| 5 | 5.1–5.4 | generators, tags, laws and volumes carried, with recorded empty-layout correction |
| 6 | 6.1–6.2 | corrected: F01; original comparison premise now explicit |
| 7 | 7.1–7.5 | volume rules and entropy carried; soft-maximum supplier addition remains R01 |
| 8 | 8.1–8.2 | fee formulas and positive per-row weights carried |
| 9 | 9.1–9.5 | formulas and PL homogeneous case carried; Radon citation restored; invariant-measure supplier addition remains R01 |
| 10 | 10.1–10.4 | features, matching, routes, sale rules, GHZ and multiplexing carried |
| 11 | 11.1–11.7 | profiles, masks, reads and extraction carried; Hilbert-space uniqueness is an addition |
| 12 | 12.1 | same weighted bound and universal numerical constant |
| 13 | 13.1 | same library switch estimate; stronger manuscript result remains explicitly a comparison |

Filed text: 13 sections compared; departures: R01.

Beyond the filed text: the package adds generic-site formulations, the zero-dimensional Gaussian clause, sharper constant-4 bounds, the Borel homogeneous extension and separable-Hilbert hinge determination, native Lean definitions for the acceptance statements, and negative controls. These were assessed as additions, not replacements of the filed cases.

Source independence: 20 passages compared with 2 source works, including the seeded sample and five further passages (tariff, comparison, Bose density, homogeneous integration and switch); no copied expressive passage identified. Largest share OAI26lib: 47 of 65 positive source occurrences on the 49 “Locators:” lines. The manuscript order places masks before scored volume; this roadmap's widths → prices → scores → volumes and Bose/features → masks → switch chains follow its Needs edges. The relevant library module/import organization and manuscript section arrangement do not impose a one-to-one chapter plan here.

Research link: OpenAI (2026), OAI26RHE §§3.10–3.11 and OAI26lib HeckeWeil/T and HeckeWeil/Prism, use scored tensor prices, Bose integrals and the two-wire estimate in the arithmetic tensor product programme. This connection is supported by the README and the source passages read, not by an independent verification of the full claimed arithmetic application.

Scope: POSSIBLY OUT OF SCOPE — The subject is mathematics. Decision 1 covers the OpenAI formal tensor development, its unrefereed publication and research fit. The located sources Pupil/Spin.radial_average and Root/Unique.unique are on Site, whereas §§9.2 and 11.5 are separate headlines for arbitrary finite-dimensional invariant measures and separable Hilbert spaces. No refereed source for those general statements is present in the supplied source set. Native Gaussian, sphere and characteristic-function APIs provide direct library contact.

## Not verifiable

- The external OpenAI import closure was not built; reading the declarations and routes does not certify the absence of admissions or extra axioms throughout that development.
- The generality of §§9.2 and 11.5 is supported here by their explicit mathematical routes, not by a located external theorem at exactly that generality. The publication/scope question remains for humans.
- Later price-existence constructions are not acceptance targets here. Their completion was not verified; this package explicitly quantifies over prices without constructing the Site instances.
- No exhaustive semantic equivalence search of every theorem at the pins was performed. Direct searches and the relevant native carriers were inspected; the one-tactic tests are negative tests, not proofs of non-duplication.
- The package metadata does not identify a mathematical author with whom ownership of the two analytic generalizations can be compared.
- No sampled text was inaccessible, and no new reference request was necessary.

## Source issues

- none

## For the human reviewers

- Scope: §§9.2 and 11.5 extend OAI26lib Pupil/Spin.radial_average and Root/Unique.unique beyond Site. Decide whether decision 1 covers these additional general headlines or whether a refereed source is required.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "919c044f9ff4cb85984a76692866043b2e7226ef", "job": "REV-PKG-ArithmeticTensorProductFormula~2", "model": "gpt-6-astra", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-3"} -->
