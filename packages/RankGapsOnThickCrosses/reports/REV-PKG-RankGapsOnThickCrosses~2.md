<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41289#issuecomment-7914251458 -->
Review (codex) of 9bbc64e

Verdict: needs_changes

**Source independence:** 20 passages compared using 5 sources; no copied expression found. Largest share OAI26lib, 27 of 38 source appearances in the README's Locator paragraphs. Its file arrangement and OAI26TCD's contents were compared: no one-to-one source outline reproduced.

**Research link:** OAI26lib (OpenAI, 2026) carries the regular-alphabet, threshold and vacuum development used for its function-field argument; OAI26TCD §§3–6 gives the two-curve counterparts in the Tate-conjecture argument. LIE08 connects the weighted-module bridge to Brauer and period-index theory. This rests on the source passages read.

**Scope:** in scope by a maintainers' decision — Decision 1 (“Roadmaps whose headline targets and central notions”) covers OpenAI/math's unrefereed board, batch, threshold and vacuum development. The field is algebraic geometry; native schemes and cohomology provide the lowest rung. The bridge connects with Lieblich, Compositio Mathematica 144 (2008), whose venue was checked in the preceding review.

1. **F01** (P2) Generators of a sheaf need not span its space of global sections.

   The regular-resolution argument does not justify its asserted surjectivity on global sections. In `packages/RankGapsOnThickCrosses/additions/ample-line-bundle-regularity.md`, lines 76–79, “finitely many generating sections” of each twist are chosen, and their products are then asserted to span every `H⁰(M ⊗ L^n)` from degree `a + C₀`. Here generation means generation of the sheaf, as explicitly defined at lines 23–24 and in Mathlib `SheafOfModules.GeneratingSections` (`Mathlib/Algebra/Category/ModuleCat/Sheaf/Generators.lean`, lines 46–51); it is an epimorphism of sheaves, not surjectivity on global sections.

   On `ℙ¹_k`, take `M = O`, `L = O(1)`, `a = 0`, `d = 2`, `N = 1`, `C₀ = 4`, as in the addition's own Check. Choose `x⁴,y⁴` in degree 4 and `x⁵,y⁵` in degree 5. Each pair generates its sheaf. In degree 4, products with sections of powers of `L²` contribute only the span of `x⁴,y⁴`, of dimension 2; `H⁰(O(4))` has dimension 5. In degree 6 they span `x⁶,x⁵y,x⁴y²,x²y⁴,xy⁵,y⁶`, of dimension 6, whereas `H⁰(O(6))` has dimension 7. The multiplication theorem cannot replace a missing initial spanning set. Change the choice to a finite set of generators of the **base-ring module** `H⁰(X,M ⊗ L^c)` for each indicated `c`, using properness and coherence for finiteness. Those sections generate the sheaf by (b). On the displayed instance this chooses all five and six monomials, and their products span all seven degree-6 monomials. The repaired twist interval itself is correct.

2. **F02** (P2) The filed normalized flag presentation has been replaced without a comparison target.

   A reader cannot recover the filed object from the package's definition alone. The filed text, board issue 40650, Conventions (ii) and §1(a), uses families of germs and imposes three pointwise normalization equations: use the frame in which `z = 1` where `z` is a unit; otherwise `y = 1` where `y` is a unit; otherwise `x = 1`. In `packages/RankGapsOnThickCrosses/README.md`, Conventions (ii), lines 60–64, and §1.1, lines 125–138, these are replaced by intrinsic line bundles and three sections with no common zero. Neither the normalized presentation nor a comparison with it is a target. OAI26lib `SurfaceFlags/Basic.lean`, `BFlag`, lines 44–57, contains precisely the three normalization fields.

   For `Spec ℚ`, trivial lines, `x = y = w = 1`, and zero marks, the intrinsic definition holds, but its displayed germs have `z = 2`, a unit different from 1, and fail the filed normalization. Choosing a different pointwise frame can normalize them; that is the missing comparison, not equality of the two definitions. Keep the intrinsic definition and add the filed normalized presentation with an explicit existence/comparison target, explaining how frames, marks, pullbacks and the tilt equations are transported. This preserves the author's native-carrier formulation and carries the filed object beside it. The omission already occurs in the design; it is not authorized by either of the preceding package findings, and no `corrected:` fidelity row for it was found.

3. **F03** (P1) The package omits the filed proof statuses, including that of the regular-alphabet headline.

   The distinction between an outlined route, a theorem with a proof term in the cited collection, and the additional gerbe bridge is part of the filed specification. Board issue 40650, §4, explicitly files regular alphabets as T2, proved in the collection's Lean development. The package's §4.2, lines 1010–1053, gives the theorem and a route but no such status. Its provenance paragraph, lines 1556–1560, says only that the collection contains “Lean forms of most definitions and statements” and that its proofs are not relied on. This does not carry the more specific filed assertion. The same blanket wording also loses the T1/T2 distinctions in filed §§1–3 and 5–7 and the explicitly outlined, partially formalized status of §2(g).

   The regular-alphabet witness can be checked directly: OAI26lib `UniformRankGap/Approx.lean`, `eventually_approx`, lines 496–520, states the perfect-field theorem and contains its proof term, ending with `Absolute.row_eq`. Restore the filed statuses beside the corresponding claims, including the distinction between the source's exact presentation and any general native reformulation. For §4.2, record that its source form is proved at that declaration and that the displayed route has the filed T2 status. Preserve the bridge's outlined status and the restricted primitive-root comparison rather than labeling the whole bridge formally proved. This requests an accurate record of the source, not trust in its axioms or compilation of the external development.

**Summary.** Changes are needed for a false step in the regular-resolution argument and two departures from the filed specification: the normalized flag presentation is absent, and the filed proof statuses are not carried. The previous ownership and twist-range findings are repaired. Both acceptance files elaborate, and there is one small correction about colliding supplier section numbers and no format notes.

## C01 — Three supplier addition numbers collide with an open revision.

The second to merge renumbers its addition and its citations. The three SchemeAndStackFoundations additions in `packages/RankGapsOnThickCrosses/additions.json`, §§0.32–0.34, use the next numbers on main. PR #4629 uses those same ids for different subjects in `TauCetiRoadmap/SchemeAndStackFoundations/README.md`: G-rings under strict henselization, line 2662; universal injectivity tested at closed points, line 2680; and weakly normal rings, line 2706. These are number collisions, not suppliers of this package's finite-duality, diagonal and Frobenius results. Renumber the later additions and all their citations at merge; no dependency on PR #4629's mathematical statements is needed. The repair report already recognizes this collision.

## Verified sound

The two previous package findings were checked first:

| Earlier finding | Repaired passage checked | Assessment |
|---|---|---|
| F01 / R01, general inputs retained in the consumer | `additions.json` assigns eleven units to SchemeAndStackFoundations, AlgebraicModuliForArithmeticGeometry and HeightsRationalPointsAndObstructions. README Scope says “Stated elsewhere and used here, not restated”; its supplier contracts cite the new ids. | Repaired. All eleven units were read, including the seven moved Lean declarations. Their statements have supplier-level generality. |
| F02 / R02, omitted last `d−1` degrees | Regularity addition, lines 74–79: “`a + C₀ ≤ c ≤ a + C₀ + d − 1`”. Its Check uses five copies of `O(−4)` and six of `O(−5)`. | Repaired: `4 ≤ 4,5 ≤ 5`. R01 above is a distinct error in the expanded spanning argument, not a re-raising of the old interval error. |

For unchanged mathematics outside the new sample I relied on the earlier review's explicit computed rows, rather than its unsupported summaries. Those rows cover the remaining sections: panel degree, Frobenius ranks, empty-scheme ranks, product bounds, evaluation, supply, vacuum, and slot/graph comparisons. I read the changed supplier units, their routes and Checks, the 27 numbered README sections, both Lean texts, metadata, sources and additions manifests. No maintainer notes were supplied. No computational algorithm, restricted-prime shortcut, `set_option`, sorry-valued data, machine path or hidden instruction was found in the mathematical package files. The topic and `core = true` fit algebraic geometry.

**Elaboration and headline coverage.** `lake env lean` on `packages/RankGapsOnThickCrosses/Suggested.lean`, run from the pinned content checkout, returned exit 0 with no warnings. It declares nothing; its docstring names the bridge, threshold/barrier and regular alphabets and identifies the missing étale Godement, weighted-module, board, level and batch carriers. These are the three summary headline families, with the barrier explicitly included. Moving the regularity acceptance tests to their supplier repairs ownership rather than deleting the tests.

I assembled the supplier's existing `Suggested.lean` with the five addition imports in its header and the seven fully qualified declarations appended. Elaboration returned exit 0 with ten `sorry` warnings: five existing supplier theorems and five added theorems. No object-file build was needed. `#check @name` was run on all seven added declarations: neither definition hides a standing hypothesis, and the five theorems retain Noetherian bases, properness, ampleness, local-freeness/coherence, finite flatness and positive scales. The pullback constant precedes the varying map and scale; the iterate constant precedes `n`. No change resulted from this check.

The one-tactic probe tested all five added theorems with `simp`, `rfl` and `infer_instance`, requiring each tactic to close the goal. None closed. The residual goals still ask for the uniform constant. No one-lemma proof of these uniform results was identified in the pinned-object search. There are no sorried theorems in the consumer file to probe. Thus no padding correction is proposed.

| Added theorem | Explicit signature property checked | Probe |
|---|---|---|
| `exists_generatingSections_of_isRegularAt` | `∃ C` before coherent `M`, `b`, and all `t ≥ b+C` | all three fail |
| `exists_isRegularAt_tensor` | locally free first factor, coherent second factor, `a+b+C` | all three fail |
| `exists_isRegularAt_pullback` | two proper Noetherian bases, `q>0`, actual line isomorphism, `C` before `g,q` | all three fail |
| `exists_hasBound_pushforward` | finite flat map, `r>0`, both sides of the bound | all three fail |
| `exists_hasBound_pushforward_iterate` | `q≥2`, one constant for every natural iterate, including 0 | all three fail |

**Source sample.** All fifteen requested sections were compared with the indicated source text. Formal locators refer to the recorded OAI26lib commit, not a newer branch; they have file/declaration locators rather than printed pages. The manuscript's references are counterparts on two curves, not citations claiming identical statements. No author-marked unverified locator was found. The addition still cites Nitsure even though its manifest entry had been removed: the sources service fetched the legal arXiv text and appended `Nit05`, leaving all four existing entries unchanged.

| Sample | Source passage read | Result |
|---|---|---|
| 1.1 Flags | OAI26lib `SurfaceFlags/Basic.lean`, `BFlag`, lines 44–57; `Spec.lean`, `generatesD` | Sections and marks agree after choosing presentations; normalized source fields are missing as recorded in R02. |
| 2.2 Twisted lines | `Gerbes/Gerb.lean`, `TL`, `curb`, `IsGerb`, `TL.curv`; `GenericLine.lean` | Curvature is the inverse multiplicative coboundary; the all-base-change local condition is retained. |
| 2.3 Twisted bundles | `Gerbes/TB.lean`, `Charge`, `Hom`, `Reg`; neutral presentation in `Model.lean` and `Neutral.lean` | Matrix order, sections and charge conventions match; local neutralization is supplied by the added Godement theorem. |
| 2.5 Direct images | `Gerbes/ClassDirect.lean`, `TCFinite`, lines 28–32; `ClassPush.lean`, `comp`, `bc`, `proj`, `charge`, `rank`, lines 67–110 | Constant rank and nonempty target retained; no universally-injective restriction imposed on this general push. |
| 2.6 Bounds/readiness | `Gerbes/ClassMeasures.lean`, `Bound`; `ClassFrame.lean`, lines 23–54 | Dual-sided bound, generated twisted dual, generic subframe, tensor compatibility. |
| 2.7 Bridge | `Gerbes/AbsClass.lean`, `HasClass`, `exists_hasClass`, `br_zero_iff`, `zero_iff`; LIE08 Definitions 2.2.1.6, 3.1.1.1, Remark 3.1.1.2, Lemma 3.1.1.12 | Primitive-root restriction of the formal class comparison is acknowledged. LIE08 fixes pullback inertia and the change-of-band convention; the full stack bridge remains a separate outlined argument, as R03 must record. |
| 2.8 Roots/levels | `Gerbes/LiftRoot.lean`, lines 27–86; `LiftGerb.lean`, lines 23–69; OAI26TCD §3.5.1, p. 22 | Integral/radicial hypotheses, invertible `n`, additional surjectivity for uniqueness and cocycle reflection; manuscript uses pointed gerbes rather than strictly trivial cochains. |
| 2.9 Warps/looms | `ThickenedCross/Warp.lean`, `Warp`; `Warps.lean`, `pair`, `full`; `UniformRankGap/Approx.lean`, `loom`, `neutral_loom`, `Batch` | Positive board scale, plain spindle, weighted balance and torsion correction agree. |
| 2.10 Point systems | `Gerbes/Rings.lean`; added SchemeAndStackFoundations §2.27 | Rings is a locator for the large model, not an external proof of the new comparison theorem. The comparison route uses the common union and identity on derived cohomology. |
| 3.2 Trades | `Gerbes/ClassTrade.lean`, `Trade`; `ClassSlab.lean`, `trade_radicial`, lines 65–79; OAI26TCD Lemma 5.3, p. 26 | Universal injectivity, proper polarised test scheme, neutralized Euler comparison and nilpotent filtration retained. |
| 3.3 Motions | `UniformRankGap/Motion.lean`, `Motion`, `Compress`; `MotionBasic.lean`, lines 47–90; `MotionCompression.lean`; `ShoreCompress.lean` | Square rank factor, synchronized compression, and transported-level motion without a commutation hypothesis agree. |
| 4.1 Regularisation | `UniformRankGap/Approx.lean`, `Approx`, lines 325–336 | Quantifier order: alphabet first, then large exponent, then every positive thickness and compatible gauge; `card J=n²`. |
| 4.2 Regular alphabets | `Approx.lean`, `Cost`, lines 373–391, and `eventually_approx`, lines 496–520; OAI26TCD Lemma 5.3, p. 26 | Cubic versus quadratic estimates agree; the source has an actual proof term, relevant to R03. |
| 5.2 Barrier | `UniformRankGap/Barrier.lean`, `NoSec`, `Barrier`, `barrier`; OAI26TCD Lemma 5.5, p. 28 | No-generic-line obstruction and eventual absence of sections, conditional on the supplied rank-one theorem, are retained. |
| 6.4 Correction | `UniformRankGap/Correct.lean`, `marked_frame`, lines 34–50; OAI26TCD (5.2), p. 27 | Infinite field and finite marked set give simultaneous invertibility. The manuscript display is an analogous injection, not the same panel theorem. |

For the additions I also checked StacksEtale 03PO, 04C2, 03QP and 04FZ against their statements. The finite-stalk formula counts geometric lifts with the same algebraically closed field; integral exactness is not silently restricted to finite morphisms. LIE08 Lemma 3.1.3.5 and Proposition 4.1.1.1 are cited for steps in their proofs: locally free twisted pushforward and multiplication of rank. The general weight/base-change/projection assertions are derived by presentation from the supplier addition. Nit05 Lemma 2.1(b), printed p. 10, gives exactly the projective-space vanishing range used in the regularity comparison, not the general uniform theorem.

**Adversarial computations.** Values below were recomputed; they are tests of the indicated laws, not claimed proofs of their general statements. An affine or projective-line fixture testing a general input is not asserted to be a panel.

| statement | instances tried | values computed on both sides | result | change |
|---|---|---|---|---|
| 1.1 filed normalization | `Spec ℚ`, `x=y=w=1` | no-common-zero test true; `z=2`, filed normalized value `1`, hence `2≠1` | different presentations | R02 |
| 2.2 curvature | edge values `(L01,L12,L02)=(2,3,5)` | curvature `5/6`; coboundary `6/5`; product `1` | inverse convention correct | none |
| 2.3 matrix order | upper/lower unipotent 2×2 matrices | products `[[2,1],[1,1]]` and `[[1,1],[1,2]]`; unequal and not scalar multiples | transpose alone reverses order; inverse transpose works | none |
| 2.3 rank zero | empty index | unique 0×0 invertible matrix; charge equation `0=0`; rank `0` | every charge allowed | none |
| 2.5 push rank | two points to one, rank 3 | rank `3+3=6=2·3`; neutral section dimensions `6=6` | correct | none |
| 2.6 bound/readiness | `O(−1)` on `ℙ¹` | readiness `t≥−1`; bound `b≥0`; `h¹(O(−2))=1`, `h¹(O(−1))=0` | notions distinct | none |
| 2.7 band and class | cube roots of `O(1)` | ordinary root-gerbe class `1`; inverted band class `−1=2 mod 3`; `[g]=2` | sign Check agrees | none |
| 2.7 constant rank | disjoint two points | ranks `(1,2)` cannot equal `(|I|,|I|)`; `(r,r)` can | equivalence correctly restricts constant rank | none |
| 2.8 lifting | dual numbers in characteristic 3, square root | `(1+2ε)²=1+ε`, reduction `1`; second root differs by `−1` | lifting and uniqueness with fixed reduction agree | none |
| 2.9 balanced loom | `q=2`, weights `(1,−1,−1)` | weighted sum `2−1−1=0`, charge `g⁰=1`; `(2,−1,−1)` gives `2` | correction factor essential | none |
| 2.10 point-system comparison | algebraically closed point, one versus two copies | degree-zero rings `k`, `k²`; equalizers `k`, diagonal `k`; both `H¹=H²=0` | comparison need not identify raw rings | none |
| 3.2 radicial trade | Frobenius fibre `k[t]/t³` | graded lengths `1+1+1=3`; bonus rank `3`; Euler `3=1·3` | correct | none |
| 3.3 motions | scale 2, two positions; recurrence cost 3 | rank multiplier `2⁴=16`; excess `8↦3+ceil(8/2)=7≤8`; `0↦3≤8` | correct rank and bounded recurrence | none |
| 4.1 rows | `p=2,e=1,n=2`, rank-one letters | pushed rank `4`; `|J|=4`; row rank `4⁴=256` on both sides | correct | none |
| 4.2 cubic bound | `q=2,x=3,c=0` | at 12: `1729>1728`; at 13: `2029≤2197`; shore cost `7·169=1183≤2197` | eventual, not all n | none |
| 5.1 rank-one threshold | generic matrix `[[2,6],[1,3]]` | determinant `6−6=0`, factor `(1,1/2)^T(2,6)`; replace 3 by 4: determinant `8−6=2` | minors detect rank one | none |
| 5.2 obstruction | `g=1`, both bundles `O` | section `1≠0` survives every positive thickening; neither h⁰ is 0 | obstruction hypothesis necessary | none |
| 6.4 simultaneous frame | forms `x,y,x+y` | at `(1,1)` over ℚ: `1,1,2`; over 𝔽₂ every vector gives at least one 0 | infinite-field argument distinguished | none |
| SSF 0.32 duality | `A=k[s,t]/(s,t)²` | `dim A=dim A*=3`; minimal A-generators `1` versus `2` | dualizing factor cannot be omitted | none |
| SSF 0.33 diagonal | `t↦t³` over characteristic 3 | fibre product `k[t,u]/(u−t)³`; ideal cube `0`, square nonzero | thickening, not isomorphism | none |
| SSF 0.34 Frobenius fibre | characteristic 2, dimension 2 | surface rank `4`; thickening map basis `1,u,v,uv`, rank `4`; reduced curve rank `2` | correct | none |
| SSF 2.26 stalks | `Spec ℂ→Spec ℝ` | two same-field lifts; stalk `ℤ²`, not `ℤ` | correct | none |
| SSF 2.27 Godement | separably closed point with one-point system | differentials `0,id,0,id`; `H⁰=ℤ`, `H^i=0` for `i>0` | correct | none |
| SSF 2.28 Euler filtration | double line in `ℙ²` | `χ=χ(O_D)+χ(O_D(−1))=1+0=1`; wrong sign gives `1+2=3` | negative conormal twist correct | none |
| SSF 2.29 top cohomology | `O(−2)→O` on `ℙ¹` | `h¹:1≥0`; `χ(O)−χ(O(−2))=1−(−1)=2` | opposite directions correct | none |
| AMAG 1.8 range and spanning | `a=0,C₀=4,d=2`, endpoint monomials | exponents `4,5` satisfy interval; chosen degree-4 span `2<5`; degree-6 span `6<7` | interval repaired, spanning false | R01 |
| AMAG 1.8 tensor/pullback | `O(2)⊗O(−3)`; degree-3 map and `O(−2)` | regularities `−3,2,0`; `−3+2+1=0`; pullback threshold `5`, versus `3·1=3`, shifted value `6≥5` | uniform shifts meaningful | none |
| AMAG 1.8 iterates | characteristic-2 Frobenius on `ℙ¹` | `F^n_*O=O⊕O(−1)^(2^n−1)` for n>0, bound `0`; n=0: O has bound `0` | one constant works in this test | none |
| AMAG 1.9 negative vanishing | `O(a)` on `ℙ¹` | dual regular at `b=a−1`; at `n=−b−2`, `h⁰(O(−1))=0`; next twist gives `h⁰(O)=1` | sign and dual dependence correct | none |
| AMAG 1.10 detection | `O` on fourfold line in `ℙ²` | source H¹ dimension `3`; three coordinate target groups each dimension `1`; joint rank `3`, one-coordinate rank `1` | joint injectivity distinguished | none |
| HRPO 2.30 twisted push | two-point cover, μ₃-weight 2 | rank `1↦2`; inertia `ζ²`, not `ζ⁴=ζ`; empty cover rank `0=0·1` | correct | none |

**Supplier and ownership audit.** The current main sections were opened, not remembered from the preceding report. In the following table “addition” means the unit supplied in this package, not an already merged theorem. SSF abbreviates SchemeAndStackFoundations, AMAG AlgebraicModuliForArithmeticGeometry, HRPO HeightsRationalPointsAndObstructions, and ECF EtaleCohomologyFoundations in this report only. The README's Needs lines often use layer-and-subject wording; their intended units are resolved below by the package's explicit contracts. All are earlier permitted suppliers.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.4 | SchemeAndStackFoundations §0.9 | main, line 767 | yes | finite-presentation descent |
| 1.4 | SchemeAndStackFoundations §0.29 | main, line 2458 | yes | absolute/relative Frobenius |
| 1.4 | SchemeAndStackFoundations §0.34 | addition | yes | line powers and smooth rank |
| 2.1 | SchemeAndStackFoundations §2.27 | addition | yes | cochain rings |
| 2.2 | SchemeAndStackFoundations §2.27 | addition | yes | local primitives |
| 2.3 | SchemeAndStackFoundations §2.27 | addition | yes | local GL cocycles |
| 2.5 | SchemeAndStackFoundations §0.32 | addition | yes | ordinary push and ranks |
| 2.5 | SchemeAndStackFoundations §2.26 | addition | yes | finite stalks |
| 2.6 | AlgebraicModuliForArithmeticGeometry §1.8 | addition | yes, subject to R01's route repair | generation and bounds |
| 2.7 | AlgebraicModuliForArithmeticGeometry §4.1 | main, line 1672 | yes | gerbes |
| 2.7 | AlgebraicModuliForArithmeticGeometry §4.2 | main, line 1746 | yes | specified band |
| 2.7 | AlgebraicModuliForArithmeticGeometry §4.3 | main, line 1873 | yes | neutralization |
| 2.7 | AlgebraicModuliForArithmeticGeometry §4.20 | main, line 6952 | yes | derived class on arbitrary sites |
| 2.7 | HeightsRationalPointsAndObstructions §2.6a | main, line 1018 | yes | weighted modules |
| 2.7 | HeightsRationalPointsAndObstructions §2.30 | addition | yes | weighted push |
| 2.7 | SchemeAndStackFoundations §2.3 | main, line 4762 | yes | torsors |
| 2.7 | SchemeAndStackFoundations §2.15 | main, line 5597 | yes | field/Galois comparison |
| 2.7 | SchemeAndStackFoundations §2.27 | addition | yes | Godement cohomology |
| 2.8 | SchemeAndStackFoundations §2.26 | addition | yes | unique lifts |
| 2.8 | EtaleCohomologyFoundations §F.0.4 | main, line 423 | yes | invariance; imports SSF §§0.23a and 2.1 |
| 2.10 | SchemeAndStackFoundations §2.27 | addition | yes | point-system comparison |
| 3.1 | AlgebraicModuliForArithmeticGeometry §1.8 | addition | yes, R01 | uniform estimates |
| 3.2 | SchemeAndStackFoundations §0.33 | addition | yes | nilpotent section |
| 3.2 | SchemeAndStackFoundations §2.28 | addition | yes | filtration Euler characteristic |
| 4.1 | SchemeAndStackFoundations §0.34 | addition | yes | cartesian thickening square |
| 4.2 | SchemeAndStackFoundations §0.34 | addition | yes | same square |
| 5.1 | AlgebraicModuliForArithmeticGeometry §1.8 | addition | yes, R01 | tensor estimate |
| 5.1 | AlgebraicModuliForArithmeticGeometry §1.9 | addition | yes | negative vanishing |
| 5.1 | SchemeAndStackFoundations §2.28 | addition | yes | divisor filtration |
| 5.2 | AlgebraicModuliForArithmeticGeometry §1.9 | addition | yes | vanishing of kernel layers |
| 5.2 | SchemeAndStackFoundations §2.28 | addition | yes | restriction kernel |
| 6.2 | AlgebraicModuliForArithmeticGeometry §1.8 | addition | yes, R01 | generation and push |
| 6.2 | SchemeAndStackFoundations §2.6 | main, line 4913 | yes | Serre vanishing |
| 6.2 | SchemeAndStackFoundations §0.32 | addition | yes | fibres |
| 6.2 | SchemeAndStackFoundations §0.34 | addition | yes | Frobenius fibres |
| 6.3 | AlgebraicModuliForArithmeticGeometry §1.9 | addition | yes | negative vanishing |
| 6.3 | AlgebraicModuliForArithmeticGeometry §1.10 | addition | yes | detection |
| 6.3 | SchemeAndStackFoundations §0.32 | addition | yes | finite flat cover |
| 6.3 | SchemeAndStackFoundations §0.34 | addition | yes | Frobenius cover |
| 6.3 | SchemeAndStackFoundations §2.28 | addition | yes | restriction sequences |
| 7.2 | AlgebraicModuliForArithmeticGeometry §1.9 | addition | yes | lower-degree vanishing |
| 7.2 | SchemeAndStackFoundations §2.5 | main, line 4827 | yes | dimension vanishing |
| 7.2 | SchemeAndStackFoundations §2.28 | addition | yes | Euler filtration |
| 7.2 | SchemeAndStackFoundations §2.29 | addition | yes | top cohomology under subframes |
| AMAG addition 1.8 | SchemeAndStackFoundations §2.6 | main, line 4913 | yes | finiteness and Serre vanishing |
| AMAG addition 1.8 | SchemeAndStackFoundations §0.32 | addition | yes | affine comparison and finite duality |
| AMAG addition 1.9 | SchemeAndStackFoundations §2.20 | main, `cm_serre_duality`, line 6140 | yes | proper CM duality |
| AMAG addition 1.10 | SchemeAndStackFoundations §0.32 | addition | yes | finite flat fibres |
| AMAG addition 1.10 | SchemeAndStackFoundations §2.28 | addition | yes | divisor sequences |
| HRPO addition 2.30 | AlgebraicModuliForArithmeticGeometry §4.1 | main, line 1672 | yes | gerbes |
| HRPO addition 2.30 | AlgebraicModuliForArithmeticGeometry §4.2 | main, line 1746 | yes | bands |
| HRPO addition 2.30 | SchemeAndStackFoundations §0.32 | addition | yes | rank/projection formula |

The additions' same-supplier prerequisites were checked too: SSF §§0.2 (line 196, relative spectra/modules), 0.4 (362, quasi-coherent push), 0.12 (1292, strict local rings), 0.23 (2046, universal homeomorphisms), 0.29, 2.1 (4650, site pullback), 2.2 (4740, Leray), 2.5, 2.6, 2.11 (5389, finite exactness/integral base change) and 2.15; AMAG §1.5 (551, projective-space regularity); HRPO §2.6a. Their added-unit chains are SSF 0.32 before 0.33/0.34, 2.26 before 2.27, and AMAG 1.8 before 1.9 before 1.10. There is no supplier gap token or promised-but-unwritten addition.

The required checks returned:

```text
depcheck: 66 roadmaps, 235 edges, 0 problem(s)
sections: 0 finding(s) against 8c9484b1fba1 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

The ownership search used the roadmap service by object, including Godement, uniform regularity, finite duality, rank-one thresholds and radicial trades, and the listed board-package index. The three apparent “only an open revision defines” hits are the collisions of C01: this package supplies different units itself. No dependency on that revision follows. No second copy of this roadmap on main, dropped cited id, or competing change to this consumer was established.

Overlap check: read PressureLawsAndTaggedPackets (PR #7656, scope line 1315), TateShafarevichFiniteness (PR #7619, scope line 322), SchemeAndStackFoundations (main and PRs #2450, #4629, #5447), PurityForFlatCohomology (scope line 79), StackPointsAndResidualGerbes (scope line 1808). Shared site, Frobenius and coherent-sheaf foundations belong to SchemeAndStackFoundations; banded-gerbe classification belongs to AMAG and weighted modules to HRPO. Purity with supports and residual gerbes remain with their named roadmaps. The pressure and Sha roadmaps share terminology and broad arithmetic motivation, not boards, looms or the threshold. The results/headings list contains no additional roadmap.

The pinned declarations most relevant to the changed interfaces were opened:

| pinned file and line | declaration | content checked |
|---|---|---|
| `Mathlib/AlgebraicGeometry/Sites/EtalePoint.lean`, 124 | `Scheme.isConservative_pointSmallEtale` | family of separably closed fields covering all scheme points; algebraic closure suffices |
| `Mathlib/Algebra/Category/ModuleCat/Sheaf/Generators.lean`, 46 | `SheafOfModules.GeneratingSections` | epimorphism of sheaves; does not assert spanning of global sections (R01) |
| `TauCeti/AlgebraicGeometry/LineBundle/Basic.lean`, 170 | `InvertibleSheaf` | full subcategory of invertible module sheaves, not normalized germs |
| `TauCeti/AlgebraicGeometry/LineBundle/Ample.lean`, 140 | `LineBundleClass.IsAmple` | quasi-compactness and affine nonvanishing opens from positive powers; no properness hidden |
| `TauCeti/AlgebraicGeometry/Cohomology/Basic.lean`, 73 | `Scheme.Modules.Cohomology` | Zariski sheaf cohomology after forgetting module structure |
| `TauCeti/Algebra/CrossedProduct/Comparison.lean`, 274 | `TauCeti.brauerCohomologyEquiv` | additive Brauer/continuous H² comparison with separable-closure units |
| `TauCeti/LinearAlgebra/Matrix/Rank.lean`, 330 | `Matrix.rank_le_iff_forall_det_submatrix_eq_zero` | finite rows/columns over a field, minors of size p+1 |

The seven added Lean declarations use those native module, line, cohomology and internal-Hom carriers, and elaborate in the supplier namespace without a duplicate declaration error. The earlier review's remaining pinned-library comparisons are retained for unchanged interfaces; no claim here that a fresh compilation proves their mathematical truth.

Downstream use: bridge, 8 clauses: noetherian X and invertible n → §2.7; cocycle and unit roots → §§2.1–2.2/SSF addition 2.27; local primitives → §2.7(i); band and class → AMAG §§4.2 and 4.20; constant rank and weight → §2.7(ii)/HRPO §2.6a; tensor/dual/push → §§2.3, 2.5/HRPO addition 2.30; generic restriction → §2.2; Brauer comparison → SSF §2.15 and `TauCeti.brauerCohomologyEquiv`. Missing native carriers are named in the consumer docstring. R03 concerns the status, not a missing predicate substituted for a carrier.

Downstream use: threshold/barrier, 7 clauses: proper integral CM scheme and CM divisor → §5.1; dual-sided uniform bounds → AMAG addition 1.8 (R01); opposite charges and same-index tensor equality → §5.1; nonzero thin sections → §5.1; negative vanishing and divisor layers → AMAG addition 1.9/SSF addition 2.28; generic rank one → §5.1 plus matrix-minor criterion; eventual no-sections alternative → §5.2. The cochain-bundle carrier is absent at the pins and explicitly named in the docstring.

Downstream use: regular alphabets, 7 clauses: perfect-field board → §§1.2–1.4; level and weights → §2.8; arbitrary finite-range alphabet → §4.1; exponent before thickness and gauge → §4.1; n²-fold row → §4.1; transported badness → §2.8(ii)–(iii); shore and balanced-loom bound n³−c → §§2.9, 3.3, 4.2. These are genuine board/level/batch carriers missing at the pins, not readily statable arithmetic stand-ins. R02 concerns the filed presentation of the lowest rung, and R03 its recorded source status.

**Filed specification.** Seven numbered sections of board issue 40650 were compared, including their routes, supplier additions and statuses. The numerical lettering map is stated in the package. Movement of the eleven general inputs to their named suppliers follows the previous ownership finding and changes neither their owner nor their mathematical content. The new source/band sign Check, arbitrary-g Brauer criterion, point-system comparison, and native general regularity arguments are additions beyond the filing. The full source-proof statuses cannot be inferred merely from a source locator.

| filed section | package location | comparison |
|---|---|---|
| 1 | 1.1–1.4 | normalized presentation NOT CARRIED: R02; intrinsic formulation retained as additional formulation; proof status R03 |
| 2 | 2.1–2.9 and supplier additions | cochain operations, charge, bound, level and loom assertions carried; bridge sign resolved with LIE08; proof/outline distinctions R03 |
| 3 | 3.1–3.3, AMAG addition 1.8, SSF additions 0.32–0.33 and 2.28 | bound, trade and motion formulas carried; status R03; repaired resolution range is additional route material |
| 4 | 4.1–4.2 | quantifiers and cubic bound carried; headline status R03 |
| 5 | 5.1–5.2, AMAG addition 1.9, SSF addition 2.28 | threshold and barrier carried; source class/instance and T1/T2 distinction R03 |
| 6 | 6.1–6.4, AMAG addition 1.10, SSF addition 0.34 | supply, vacuum and correction formulas carried; status R03 |
| 7 | 7.1–7.2, SSF addition 2.29 | separate vacuum versus row zero clarified; exact comparison inequalities carried; status R03 |

Filed text: 7 sections compared; departures: R02, R03.

**Wording and arrangement.** I compared the fifteen sampled units and five further passages (integral direct images, Godement route, finite duality, the regular-resolution route, negative vanishing) with the source passages or named inputs discussed above. No copied source prose, table, figure or exercise list was found. Necessary common formulas and the named formal declarations were not treated as copied expression. The five Lean theorems use native Tau Ceti carriers rather than the external formalization's declarations and binders.

The README has 27 Locator paragraphs and 38 source appearances in those paragraphs: OAI26lib 27, OAI26TCD 10, LIE08 1. OAI26lib is a formal file collection, whose cited file groups cut across layers: Gerbes serves Layers 2–3, UniformRankGap serves Layers 2–7, and the general inputs are supplier additions. OAI26TCD's contents, printed p. 7, separates matrix tests, transition matrices, uniform estimates, opposite-charge sections, Frobenius graphs and the square test; the package does not reproduce that run. Dependencies force cochains before levels, levels before looms/motions, compression before regular alphabets, and the threshold before the barrier. This is a mathematical build order, not an independent copied table of contents.

Source independence: 20 passages compared using 5 sources; no copied expression found. Largest share OAI26lib, 27 of 38 source appearances in the README's Locator paragraphs. Its file arrangement and OAI26TCD's contents were compared: no one-to-one source outline reproduced.

Research link: OAI26lib (OpenAI, 2026) carries the regular-alphabet, threshold and vacuum development used for its function-field argument; OAI26TCD §§3–6 gives the two-curve counterparts in the Tate-conjecture argument. LIE08 connects the weighted-module bridge to Brauer and period-index theory. This rests on the source passages read.

Scope: in scope by a maintainers' decision — Decision 1 (“Roadmaps whose headline targets and central notions”) covers OpenAI/math's unrefereed board, batch, threshold and vacuum development. The field is algebraic geometry; native schemes and cohomology provide the lowest rung. The bridge connects with Lieblich, Compositio Mathematica 144 (2008), whose venue was checked in the preceding review.

## Not verifiable

- The external OAI26lib development was read as text, not compiled or certified axiom by axiom. A source proof term is not claimed to be a Tau Ceti proof.
- The published Compositio version of LIE08 was not compared with the arXiv version. All detailed locator checks here use the explicitly cited arXiv v4 numbering.
- The broad repository-wide absence of every conceivable equivalent theorem cannot be certified by object searches. The duplicate-ownership conclusion concerns the objects and closest-roadmap scopes identified above.

Automatic checks set aside as false positives: the three “only an open revision defines” interpretations for SSF §§0.32–0.34; these are this package's independently supplied additions and are number collisions with PR #4629, covered by C01. The consumer's actual Lean file elaborated successfully despite the earlier failed signature-extraction lead.

## Source issues

- **Misprint** in Nit05 at Lemma 2.1(c), proof, printed p. 11: the source says spaces of global sections are generated by their global sections; it should be the twisted sheaves are globally generated; affects the proof.

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "codex", "head": "9bbc64edec84de0cff17748651573e073e9bcdfb", "job": "REV-PKG-RankGapsOnThickCrosses~2", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-31"} -->
