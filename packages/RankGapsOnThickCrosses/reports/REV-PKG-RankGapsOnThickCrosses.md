<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41289#issuecomment-7911920956 -->
Review (codex) of b26a502

Verdict: needs_changes

**Source independence:** 21 passages compared with 5 sources; no copied expression found. Largest share OAI26lib, 35 of 50 source appearances in Locator paragraphs. Its formal-file arrangement and the OAI26TCD contents were compared: the roadmap has its own dependency-driven organisation.

**Research link:** OAI26lib (OpenAI, 2026) carries the board, regular-alphabet, threshold and vacuum statements used in its function-field development. OAI26TCD §§3–6 gives their different two-curve counterparts in its Tate-conjecture argument. LIE08 §§3–4 connects the twisted-module bridge to Brauer groups and period-index problems. This rests on the sources read, not only the README’s motivation.

**Scope:** in scope by a maintainers’ decision — Decision 1 (“Roadmaps whose headline targets and central notions”) covers OpenAI/math’s unrefereed board, batch, threshold and vacuum development. The field is algebraic geometry; native schemes and cohomology provide the lowest rung. The bridge connects with Lieblich, Compositio Mathematica 144 (2008), whose venue was checked on the publisher’s page.

1. **F01** (P2) The general inputs assigned to active suppliers need supplier additions, rather than a second ownership declaration here.

   A consumer of these general results would have to depend on this specialised roadmap even though their stated owners are earlier, active roadmaps on main. In `packages/RankGapsOnThickCrosses/README.md`, §0.3, lines 235–237, assigns the small étale Godement construction to SchemeAndStackFoundations §2.5 but keeps its general resolution, acyclicity and comparison theorems here. Section 0.4, lines 301–304, does the same for general ample-line regularity and AlgebraicModuliForArithmeticGeometry §1.5; §0.10, lines 582–595, does it for finite locally free direct images of weighted twisted modules and HeightsRationalPointsAndObstructions §2.6a. The ownership list at lines 2016–2017 expressly claims the general inputs, while `packages/RankGapsOnThickCrosses/additions.json` is empty.

   I checked those suppliers on main: `TauCetiRoadmap/SchemeAndStackFoundations/README.md`, §2.5, line 4827, supplies the topological Godement construction, not this small étale extension; its scope at line 10111 owns shared site foundations. The same ownership is present in its open revisions, for example PR #2450, `TauCetiRoadmap/SchemeAndStackFoundations/README.md`, line 10160. `TauCetiRoadmap/AlgebraicModuliForArithmeticGeometry/README.md`, §1.5, line 620, supplies projective-space regularity, not the stated uniform generalisation; `TauCetiRoadmap/HeightsRationalPointsAndObstructions/README.md`, §2.6a, line 1018, supplies weighted twisted modules. These are active roadmaps under `TauCetiRoadmap/`, not completed roadmaps or new folders existing only in a pull request. Thus the exception allowing supplier work to remain in the consumer does not apply. Put these general extensions in additions at the ends of the suppliers’ corresponding layers (SchemeAndStackFoundations Layer 2, AlgebraicModuliForArithmeticGeometry Layer 1, HeightsRationalPointsAndObstructions Layer 2), and cite their new sections. Apply that ownership rule to the other Layer 0 units explicitly assigned those natural homes; retain this roadmap’s specialised applications. This is a placement and ownership finding, not a claim that the existing supplier sections already prove the extensions.

2. **F02** (P2) The regular-resolution route omits the last `d − 1` degrees from its stated twist range.

   The resolution used to justify the uniform tensor and pull-back estimates cannot have the stated twists by the construction described. In the regular-resolution paragraph of §0.4, `packages/RankGapsOnThickCrosses/README.md`, lines 368–370, the summands are said to be `L^(−c)` with `a ≤ c ≤ a + C′`, obtained from sections of `M ⊗ L^(a+C′+e)` for `0 ≤ e < d`. Such a section gives a map from `L^(−a−C′−e)`, so its `c` is `a + C′ + e`. With `a = 0`, `C′ = 3`, `d = 2`, `e = 1`, the construction gives `c = 4`, outside the asserted upper bound 3. On `ℙ¹` with `L = O(1)` and `M = O`, this is an actual nonempty block: `h⁰(O(4)) = 5`, supplying five summands `O(−4)`.

   Use two constants: take sections in degrees `a + C₀ + e`, and bound the resulting twists by `a ≤ c ≤ a + C₀ + d − 1`, with `C₀ ≥ 0` large enough for the preceding generation and multiplication statements. This repairs the displayed instance (`4 ≤ 4`) and still gives a constant depending only on the polarised scheme. No change to the headline theorem or its Lean signature is required.

**Summary.** Changes are needed for two P2 findings: general supplier work is retained as this roadmap’s own work, and the regular-resolution route gives an incorrect range for its twists. The acceptance file elaborates with only its five expected `sorry` warnings; its hypotheses survive elaboration, and none of its theorems is one-tactic padding. There are no small corrections or format notes.

## Verified sound

I read all 38 numbered sections, their routes, Checks and dependencies, all seven declarations in `Suggested.lean`, and the metadata, source manifest and empty additions manifest. There was no preceding package review or maintainer note to reconcile. The proposed continuations are expressly proposed, rather than asserted to exist. The package is not a second copy of a roadmap on main. The review found no route-specific prime restriction, computational algorithm, sorry-valued data, option override, hidden instruction or machine path in the submitted mathematical files. `topic = "math.AG"` and `core = true` agree with the subject.

The four headline families in the opening summary are the bridge (§2.7), uniform regularity (§0.4), the rank-one threshold (§5.1), and regular alphabets (§4.2). The barrier (§5.2) is also covered by the Lean docstring. The five uniform-regularity signatures state generation, tensor products, pull-back, finite flat pushforward and a bound uniform in every iterate. The other headline families require the small étale Godement cochain rings and their twisted objects, or boards, levels and batches. Those missing constructions are named individually in the module docstring, lines 30–47. The pinned topological Godement resolution is not their carrier.

**Elaboration and padding.** Running `lake env lean` on `packages/RankGapsOnThickCrosses/Suggested.lean` from the pinned content checkout returned exit 0. The only warnings were `declaration uses sorry` for the five theorems at lines 79, 91, 103, 118 and 133. The imported Tau Ceti object files were present; no build was needed. I elaborated a separate copy with `#check @name` for both definitions and all five theorems: all seven types retain the stated hypotheses. In particular, both Noetherian bases and both properness assumptions survive in pull-back, its constant precedes the varying map and scale, and the iterate constant precedes `n`. The dual in `HasBound` is the native internal Hom into the tensor unit. I separately tried `simp`, `rfl` and `infer_instance` on each of the five sorried theorems: all fifteen attempts failed. The relevant library searches gave no lemma proving one of these uniform conclusions in one application. The two definitions are used by the five headlines; there is no boundary-case or Check padding.

| Lean theorem | README target | One-tactic outcome | Signature check |
|---|---|---|---|
| `exists_generatingSections_of_isRegularAt` | §0.4(b) | all three fail | coherent module, proper Noetherian base, ample line, `C` before module and bound |
| `exists_isRegularAt_tensor` | §0.4(c) | all three fail | first factor finite locally free, second coherent, additive integer bounds |
| `exists_isRegularAt_pullback` | §0.4(d), bundle form | all three fail | two polarised schemes, `C` before every `g` and positive `q` |
| `exists_hasBound_pushforward` | §0.4(e) | all three fail | finite and flat; proper Noetherian target; positive scale; actual line-bundle isomorphism |
| `exists_hasBound_pushforward_iterate` | §0.4(e), iterates | all three fail | `q ≥ 2`; one constant for every natural iterate, including zero |

**Sources.** All five cited works are recorded in the source manifest. No locator was marked unverified by the author. I read the cached texts and obtained the additional OAI26lib files through the sources service, at the manifest’s commit. The following table records the 15 seeded targets. A formal source locator is a file and declaration, not a printed page. References to the manuscript below use its printed pages, checked against the page headings.

| Sampled section | Text opened at its locator | Comparison |
|---|---|---|
| §0.1 | OAI26lib `CoherentSheaves/BoundPush.lean`, `Regular.fwd`, `Map.IsPush.regular_iff` | Supports the affine cohomology/regularity use. The README expressly derives finite duality itself; it does not attribute that extra result to this file. The finite projective algebra calculation supplies the dualising module, including the non-Gorenstein case. |
| §0.3 | StacksEtale 03PO, 04FM, 03PU, 040S, 04HX, 03QU, 03QC | Geometric points, conservativity, strict henselisation and field cohomology have the claimed hypotheses. The Godement theorem is derived from these inputs; the cited topological supplier is not silently treated as an étale theorem. R01 concerns where this extension is owned. |
| §0.4 | Nit05 Lemma 2.1, printed p. 10; OAI26lib `Bound`, `BoundExists`, `BoundEval`, `BoundTensor`, `BoundPull`, `BoundPush`, `IterBound`, `NilBound` | Definition, rank-independent constants, positive scale and iterate quantifiers agree. Nit05 is explicitly limited to projective space over a field. The independent ample-line route has the range error R02. |
| §0.6 | OAI26lib `CoherentSheaves/CutEuler.lean`, `IsHypersurface.euler_cut`, `VB.euler_thick`; `NilBound.lean`, `euler_eq_nil` | Successive conormal twists are negative. Nilpotent-filtration Euler additivity is for coherent graded pieces of a vector bundle, with properness giving finite cohomology. |
| §1.4 | OAI26lib `SurfaceFlags/Frobenius.lean`, `absTilt`, `high_tilt`, `high_board` | Perfectness, surface rank, finite-field descent and the distinction between absolute and base-changed Frobenius are retained. The README separately derives its flag-level version. |
| §2.1 | OAI26lib `Gerbes/Rings.lean`, `R0`, `R1`, `R2`, `v0`, `v1`, `e01`, `e02`, `e12` | Coface order and product-of-stalks construction agree. The use of algebraically closed indexing fields is explicit, rather than replacing them by one chosen point per scheme point. |
| §2.6 | OAI26lib `Gerbes/ClassMeasures.lean`, `TC.Bound`; `ClassFrame.lean`, `TC.Ready`, `TC.Subframe`, `eventually_ready`, `Ready.subframe`, `Subframe.mul`; `CoherentSheaves/Bound.lean` | The bound includes the dual. Readiness is generation of the twisted dual; its monotonicity has the globally generated line hypothesis. |
| §2.9 | OAI26lib `ThickenedCross/Warp.lean`, `Surf.Warp`, `scale`, `weight`; `Warps.lean`, `pair`, `full`; `UniformRankGap/Approx.lean`, `loom`, `neutral_loom`, `Batch` | On a board the scale is positive. There is a plain position; balanced weights use the scale; the correction by `c` gives exactly neutral charge. |
| §2.10 | OAI26lib `Gerbes/Rings.lean`; §0.3’s comparison construction | The file supplies the large rings, as the locator says; it does not claim a point-system equivalence theorem. Projection, the common union of point systems, and local neutralisation give the separately stated route. |
| §4.1 | OAI26lib `UniformRankGap/Approx.lean`, `Approx`, lines 325–336; `Master.lean` | Finite range of the alphabet; one sufficiently high Frobenius exponent before every positive thickness and every compatible gauge; `card J = n²`; badness preservation and batch conclusion all agree. |
| §5.1 | OAI26lib `BrauerRestriction/RankOne.lean`, `Slab.Threshold`, `Slab.RankOne`; `RankOneProof.lean` | Integral proper CM scheme and CM divisor, dimension restrictions, opposite charges, product equality with the same indices, two bounds and two nonzero sections are retained. The generic rank-one step uses minors. |
| §5.2 | OAI26lib `UniformRankGap/Barrier.lean`, barrier definition and theorem; OAI26TCD Lemma 5.5, printed p. 28 | The no-generic-line hypothesis is essential. The manuscript is correctly described as a counterpart on a different configuration, not as the same theorem. |
| §6.3 | OAI26lib `UniformRankGap/Shadow.lean`, `Panel.Shadow`; `ThickenedCross/GapData.lean`, `Bounded`, `nh`, `neuler`, `VacuumBase`; `EvaluationRecovery/Eval.lean`, `TestsSections`, `TestsH`, `ScalarGood`, `EvalGood`; `Vacuum.lean`, `vacuum`; `ShadowVac.lean`, `VacPush.shadow` | Rank-zero normalisations are explicitly zero; the vacuum theorem uses positive rank. The order “large A, then large C”, the scalar exponents and both H¹ detection conditions match. |
| §7.1 | OAI26lib `ThickenedCross/GapData.lean`, `ChargedData`, `Ahead`; `GraphBundle.lean`, `warpD`, `graphBundle`, `neutral_graphBundle` | The vacuum is separate from row zero; the slot inequality and graph inequality have their different stated directions. Pull-back occurs only at twisted positions. |
| §7.2 | OAI26lib `UniformRankGap/TiltPush.lean`, `rank_tcPush`, `tcD_push`, `Over.eulerD_push`, `Over.euler_push`; `ShoreEuler.lean`, `Shift.lean`, `MotionCompare.lean`; `Gerbes/ClassFrame.lean`; `CoherentSheaves/SubframeEuler.lean`, `CutEuler.lean`; OAI26TCD Lemma 5.3(ii), printed p. 26 | Surface push rank is the square of scale; the inverse-image thickness is multiplied by scale. The Euler filtration, top-cohomology subframe inequality and shift have the stated direction. The manuscript’s asymptotic estimate is distinguished from these exact comparisons. |

Further source checks included §0.2 (StacksEtale 04C2, 03QP, 0959, 0EYP, 04FZ, 04DZ, 03SI and 03QC), §2.7 (LIE08 Definitions 2.2.1.6 and 3.1.1.1, Remark 3.1.1.2 and Lemma 3.1.1.12), and §0.10 (LIE08 Lemma 3.1.3.5 and Proposition 4.1.1.1, proofs). The standing Noetherian hypothesis of LIE08 §3.1.3 was included when checking its proof. The source does not prove a new arbitrary-base theorem merely by omitting that standing hypothesis. The package retains Noetherianity in §0.10.

**Adversarial computations.** The following are explicit tests of the sampled sections, the headlines and the other layers, rather than claims that an admitted Lean statement is proved. Projective-line and projective-plane fixtures test the general input or displayed formula; a line in the plane is not represented as a panel of degree at least two.

| Statement | Instances tried | Values computed on the two sides / wrong variant | Result and change |
|---|---|---|---|
| §0.1 finite duality and rank | `A = k[s,t]/(s,t)²`; `k[ε]/ε²`; rank-2 input | `dim A = dim A* = 3`, but minimal numbers of A-generators are `1` and `2`; in the dual-number case both are `1`. Push rank `3·2 = 6`. | Sound; the dualising factor cannot be dropped. R01 is ownership, not a numerical failure. |
| §0.2 finite stalks and geometric lifts | `Spec ℂ → Spec ℝ`; inseparable degree 3 extension of `𝔽₃(t)^sep` | First stalk is `ℤ²`, not `ℤ`. For the separably closed indexing field the second lift set is empty: its product is `0`, whereas the actual stalk is `ℤ`; algebraic closure gives one lift and `ℤ`. | Sound negative control for the field condition. |
| §0.3 Godement resolution | One separably closed point; closed-point skyscraper omitted from a point system | Alternating differentials are `0, id, 0, id`; `H⁰ = A`, `H¹ = 0`. Omitting the closed support gives `ℤ → 0`, with kernel `ℤ`. | The resolution and conservativity tests agree; ownership repair R01. |
| §0.4 regularity and dual | `ℙ¹`, `O(5)` and `O(−5)` | Least regularities `−6` and `4`; least two-sided bound `4`. For `O(−1)`, `H¹(O(−2)) = k`, while `H¹(O(−1)) = 0`; regularity threshold `0`, CM threshold `1`. | Sound; excludes the one-sided bound and wrong shift. |
| §0.4(b) generation headline | `ℙ¹`, `O(a)`, least regularity `b = −a−1` | At `t=b+1`, the twist is `O(0)` and is generated; at `t=b`, it is `O(−1)` with `h⁰=0`. Thus `C=1` works for this family and `C=0` does not. | Sound nontrivial constant. |
| §0.4(c) tensor headline | `O(2) ⊗ O(−3)` on `ℙ¹` | Input least regularities `−3, 2`; output `O(−1)` has least regularity `0`; `−3+2+1=0`. | Sound additive bound with a fixed shift. |
| §0.4(d) pull-back headline | Degree-3 self-map of `ℙ¹`, `M=O(−2)` | Input least regularity `1`; output `O(−6)` least regularity `5`; `3(1+1)=6 ≥ 5`, whereas `3·1=3 < 5`. | Sound; a uniform shift is needed. |
| §0.4(e) push and iterate headlines | Frobenius on `ℙ¹` in characteristic 2 | `F_*O(1)=O²`, rank `2`, `χ=2`; regularities change from `−2` to `−1`. For `r=2^n`, `F^n_*O=O ⊕ O(−1)^(r−1)` when `n>0`, with bound `0`; at `n=0`, `O` also has bound `0`. | One bound works for these iterates; no rank-dependent constant is introduced. |
| §0.4 resolution route | `a=0,C′=3,d=2,e=1` | Constructed exponent `c=4`; asserted upper bound `3`. Corrected upper bound `3+2−1=4`. | Fails as written; R02. |
| §0.5 negative vanishing | `ℙ¹`, `O(a)`, dual regular at `b=a−1` | At `n=−b−2=−a−1`, `h⁰(O(a+n))=h⁰(O(−1))=0`; at the next integer it is `h⁰(O)=1`. | Sound sign and dual dependence. |
| §0.6 thick-divisor Euler characteristic | Double line in `ℙ²`; dual-number thickening of a point | `χ(O_{2D})=χ(O_D)+χ(O_D(−1))=1+0=1`; positive conormal sign would give `1+2=3`. Point thickening has `χ=2=1+1`. | Sound negative twists and nilpotent filtration. |
| §0.7 nilpotent section | `Spec k → Spec k[ε]/ε²` | Section ideal `(ε)` has square zero; quotient length `1`, ambient length `2`. | Sound; a section need not be an isomorphism. |
| §0.8 Frobenius on thickenings | Smooth surface, `p=2` | Surface rank `4`; inverse image of `(x²)` is `(x⁴)`. The cartesian thickening map has rank `4`; the reduced curve Frobenius has rank `2`. | Sound distinction between surface and reduced-curve rank. |
| §0.9 top cohomology and Euler order | `O(−2) → O` on `ℙ¹` | `h¹: 1 → 0` is onto; `χ: −1 ≤ 1`. | Sound, with opposite directions for top cohomology and curve Euler characteristic. |
| §0.10 weighted push | Two-point finite étale cover and weight 2 on `Bμ₃` | Rank `1` pushes to rank `2`; inertia remains `ζ²`, not `ζ^(2·2)=ζ`. | Sound weight preservation; ownership repair R01. |
| §0.11 cohomology detection | A line `D` in `ℙ²`, `O_{4D}` | `H¹(O_{4D}) ≅ H²(O(−4))` has dimension `3`; multiplication by the three coordinates maps to three 1-dimensional groups. Dual maps span `H⁰(O(1))=k³`, so the joint kernel is `0`. | Sound joint detection; one coordinate alone has a 2-dimensional kernel. |
| §1.1 flag conventions | Coordinate flag on `ℙ²` | `y=z=0` implies `y=w=0`, hence `x≠0`; the three sections have no common zero. At `[1:0:0]`, values are `(1,0,0)`. | Sound use of `z=y+w`. |
| §1.2 panel degree | Smooth conic `D≅ℙ¹` in `ℙ²`, `H=O(2)` | `H|D=O(4)`, so a basepoint-free pair has degree `4`; two disjoint split fibres have `4+4=8=2d` marks. For a line with `H=O(1)`, degree is `1`, excluded. | Sound positive-degree restriction. |
| §§1.3–1.4 tilt and Frobenius | `p=2,e=0,1`; `k=𝔽₄` | Surface ranks `1,4`; identity acts nontrivially on the 2-dimensional `𝔪/𝔪²`, whereas Frobenius acts by `0`. For `α∈𝔽₄∖𝔽₂`, `α²≠α`, but `α⁴=α`. | Sound contractivity and base-linearity distinctions. |
| §§2.1–2.2 cofaces and curvature | Three Čech positions; `u=(2,3,5)`; edge values `(2,3,5)` over `ℚ` | `∂u=(3/2,5/3,5/2)` in edge order `(01,12,02)`; its next coboundary is `1`. For the independent edge values, `curv=5/(3·2)=5/6`, while `∂=6/5`. | Sound inverse convention; interchanging endpoints also gives `2` versus `5` in the failed coface identity. |
| §2.3 matrix order and rank zero | Upper and lower unipotent 2×2 matrices; empty index | Products are `[[2,1],[1,1]]` and `[[1,1],[1,2]]`, not scalar multiples. Inverse transpose restores the prescribed order; empty index gives rank `0` and every charge. | Sound noncommutative and degenerate checks. |
| §2.4 classes on the empty scheme | Index sizes `0` and `1` | Underlying zero-ring modules are isomorphic, but retained ranks are `0≠1`; tensor ranks give `0·1=0` and unit rank `1`. | Sound retained-rank convention. |
| §2.5 direct image | Two disjoint copies of a point, rank-3 input | Push is a block sum of rank `3+3=6=2·3`; neutral global sections have dimension `6` on both sides. | Sound constant-rank push formula. |
| §2.6 readiness | `O(−1)` on `ℙ¹`; `O` on an elliptic curve with `L=O(P)` | First readiness threshold `−1`, bound threshold `0`. On the elliptic curve `h⁰(O)=h⁰(O(P))=1`, but the latter evaluation is zero at P, so readiness changes from true at `0` to false at `1`. | Sound; global generation is needed for monotonicity. |
| §2.7 bridge headline | `n=1`; disconnected ranks `(1,2)`; cube-root gerbe; `K=ℝ` | Neutral gerbe has trivial class. A single index cannot have ranks `(1,2)`. Inverting the band sends `1 mod 3` to `2 mod 3`, not `1`. Over ℝ the norm quotient is `{+1,−1}`; quaternion class is `−1≠+1`. | Sound rank, sign and generic-obstruction controls. |
| §2.8 roots and levels | `ε²=0`, characteristic 3, `n=2`; level `N=1` | `(1+2ε)²=1+ε`; the only level of order 1 has `g=c=1`, and badness is false for every exponent. | Sound prime-to-characteristic and trivial-level cases. |
| §2.9 warps and looms | Board scale `q=2` | Full scales `(2,1,1)` have weight `4`; weights `(1,−1,−1)` sum to `0`, while `(2,−1,−1)` sum to `2`. Corrected charge is `1`; omitting c leaves `Q*g·g^(−2)`. | Sound balancedness and correction factor. |
| §2.10 point-system comparison | Algebraically closed point with one versus two copies of its point | `C⁰` is `k` versus `k²`; equaliser in the latter is diagonal `k`; both have `H⁰=k,H¹=H²=0`. Neutral rank-r endomorphisms are `Mat_r(k)` in either model. | Sound; the raw cochain rings need not be equal. |
| §3.1 product bounds | Empty product on an elliptic curve | Empty tensor is `O`; `h¹(O)=1`, so bound `0` fails although the proposed empty sum is `0`. | Sound exclusion of the empty indexing family. |
| §3.2 radicial trade | Degree-3 Frobenius fibre over a point | `k[t]/t³` has three length-1 graded pieces: bonus rank and Euler characteristic `3`, compared with `χ(k)=1`; `3=1·3`. | Sound nilpotent trade. |
| §3.3 motion and compression | Two positions, scale `2`; step cost `x=3` | Rank factor `2^(2·2)=16`; excess `8` becomes `3+ceil(8/2)=7≤8`, and `0` becomes `3≤8`. | Sound uniform recurrence and square-rank exponent. |
| §4.1 regularisation quantifiers | Neutral rank-1 alphabet; `p=2,e=1,n=2` | Each pushed letter has rank `4`; `card J=4`; row rank is `4^4=256` on both the thickening and the restricting product. Empty input index gives rank `0` for every nonempty row. | Sound index sizes; the exponent threshold precedes thickness, as in the source. |
| §4.2 regular-alphabet headline | `q=2,x=3,c=0`, `n=12,13` | `1+12·12²=1729>1728=12³`; `1+12·13²=2029≤2197=13³`. The shore quadratic is also dominated eventually. | Sound cubic-over-quadratic bound, uniform before the alphabet. |
| §5.1 threshold headline | Generic two-factor tensor and a perturbed matrix | `[[2,6],[1,3]]=(1,1/2)^T(2,6)` has minor `6−6=0` and rank `1`. Changing the last entry to `4` gives minor `8−6=2` and rank `2`. For trivial bundles, nonzero sections `1,1` have tensor `1`. | Sound generic rank-one control; the theorem uses the same-index tensor equality, not just unspecified ranks. |
| §5.2 barrier | Neutral charge, `A=A′=O` | On every nonempty thickening both section spaces contain `1`, so both have dimension at least `1`; neither eventually vanishes. Charge `1` has a generic line. | Sound negative control for the obstruction hypothesis. |
| §6.1 evaluation | `O(1)` and `O` on `ℙ¹` | Evaluation for `O(1)` is `k²→k` on a fibre, kernel dimension `1`; `Hom(O(1),O)=0` but `Hom_k(k²,k)` has dimension `2`. Evaluation for O is an isomorphism. | Sound separation of split evaluation and global generation. |
| §6.2 eventual split evaluation | `F^n_*O(2)` on `ℙ¹` in characteristic 2 | At rank `2`, it is `O(1)⊕O` and has three sections, so evaluation is not injective. At rank `4`, it is `O³⊕O(−1)`, with evaluation `O³↪O³⊕O(−1)` split. | Sound eventual, rather than immediate, statement. |
| §6.3 shadows and vacuum | Rank zero; `O` on the double conic in `ℙ²` | Rank zero gives `h⁰=h¹=χ=nh⁰=nh¹=nχ=0`. Double conic has `h⁰=1,h¹=3,χ=−2`; doubling the bundle gives `(2,6,−4)` and unchanged normalised values `(1,3,−2)`. | Sound total-function convention and normalisation. |
| §6.4 correction | Avoiding three linear equations in two variables | Over ℚ, `(1,1)` gives values `1,1,2` under `x,y,x+y`. Over `𝔽₂`, every vector kills at least one of these three forms. | Sound reason for the infinite-field hypothesis. |
| §7.1 ahead and graph conditions | Pair warp; both indices empty | Balanced signs are `1+(−1)=0`. Every slot and graph normalised quantity is `0`, so the inequalities are `0≤0` in both prescribed directions. | Sound boundary case; vacuum and row zero remain separate inputs. |
| §7.2 Euler layers, shift and push | Smooth conic, `H=O(2)`, `n=2`; scale-2 surface push | `χ(H^s|D_n)=n(4s+1)−2n(n−1)`, so at `s=0,n=2` it is `−2`; the wrong positive sign gives `6`. Lowering s by one loses `4n=8`. `h¹(O_{2D})=h²(O(−4))=3`. A line pushes to rank `4`, with upstream thickness `2n`. | Sound signs, shift, readiness comparison and square-rank normalisation. |

**Pinned-library and duplication audit.** I searched by the constructions (Godement and stalk products, coherent regularity, finite pushforward and duality, weighted twisted modules, split evaluation and the rank-one threshold), not just the proposed names. The following declarations were opened at the pin; the line numbers here identify the actual declaration, not a suggestion from a search service. General uniform regularity is stronger than eventual Serre vanishing and CM regularity on projective space. Finite pushforward of ordinary bundles is already imported; §0.1’s non-Gorenstein duality formula is an additional calculation, not an assertion that duals commute with pushforward.

| Pinned file | Declaration(s) and lines | What it provides / limitation checked |
|---|---|---|
| `Mathlib/AlgebraicGeometry/Morphisms/Finite.lean`; `Morphisms/Flat.lean` | `AlgebraicGeometry.IsFinite`, 42; `AlgebraicGeometry.Flat`, 42 | Affine-finite and flat conditions. Finite presentation needed by bundle pushforward follows over the Noetherian targets in the Lean theorems. |
| `Mathlib/AlgebraicGeometry/Morphisms/FlatRank.lean` | `AlgebraicGeometry.Scheme.Hom.finrank`, 89 | Fibre rank used for surface versus curve degree. |
| `Mathlib/AlgebraicGeometry/Morphisms/UniversallyInjective.lean` | `UniversallyInjective`, 48; `universallyInjective_eq_diagonal`, 60 | Radiciality and the surjective diagonal criterion. |
| `Mathlib/AlgebraicGeometry/Sites/EtalePoint.lean` | `Scheme.pointSmallEtale`, 64 | A separably closed field suffices for a site point; algebraic closure is stronger and needed for the same-field lifts. |
| `Mathlib/CategoryTheory/Sites/Point/Skyscraper.lean`; `Point/Conservative.lean` | `Point.skyscraperSheafAdjunction`, 222; `HasEnoughPoints`, 259 | Stalk adjunction and existence of a small conservative family; not the all-points étale Godement ring construction. |
| `Mathlib/CategoryTheory/Sites/SheafCohomology/Basic.lean` | `CategoryTheory.Sheaf.H`, 60 | Defined through Ext of the constant integer sheaf. |
| `Mathlib/Algebra/Category/ModuleCat/Sheaf/Generators.lean` | `SheafOfModules.GeneratingSections`, 46 | A family whose free-sheaf map is epi, not a uniform regularity theorem. |
| `Mathlib/AlgebraicGeometry/Modules/Sheaf.lean` | `Scheme.Modules.pushforward`, 168; `pullback`, 185 | Native module functors used in all three transport signatures. |
| `Mathlib/LinearAlgebra/Matrix/Kronecker.lean` | `Matrix.kronecker`, 273 | Native tensor matrix convention; rows and columns are finite in the relevant uses. |
| `TauCeti/AlgebraicGeometry/Cohomology/PushforwardAcyclic/Affine.lean` | `cohomologyPushforwardIsoOfIsAffineHom`, 41; `eulerCharBelow_pushforward_of_isAffineHom`, 113 | Affine push comparison for quasi-coherent modules; Euler comparison retains the base-field structure. |
| `TauCeti/AlgebraicGeometry/VectorBundle/ProjectionFormula.lean` | `Scheme.Hom.pushforwardTensorPullbackIso`, 187 | Finite locally free target factor; no claim that an arbitrary factor satisfies the same formula. |
| `TauCeti/AlgebraicGeometry/Modules/Quasicoherent/Pushforward/BaseChange.lean` | `isIso_pushforwardBaseChange_app_of_isAffineHom`, 147 | Cartesian affine base change with quasi-coherent input. |
| `TauCeti/AlgebraicGeometry/VectorBundle/Pushforward.lean` | `isFiniteLocallyFree_pushforward`, 236; `rank_pushforward_unit_apply`, 517 | Finite, flat, locally finitely presented push; rank of the pushed unit. |
| `TauCeti/RingTheory/Henselian/Strict.lean` | `TauCeti.IsStrictlyHenselianLocalRing`, 99 | Henselian local ring plus separably closed residue field, not algebraically closed residue field. |
| `TauCeti/CategoryTheory/Abelian/FunctorialResolution.lean` | `NatTrans.resolution`, 128; `quasiIso_toResolution_app`, 225 | Iterated-cokernel resolution of a natural monomorphism; not acyclicity for every possible endofunctor. |
| `TauCeti/Topology/Sheaves/Godement/Basic.lean` | `godementResolution`, 437; `quasiIso_toGodementResolution_app`, 466 | Topological-space sheaves, not the small étale site. |
| `TauCeti/AlgebraicGeometry/Sites/Etale/GeometricPoint.lean` | `GeometricPoint.ofPoint`, 199 | Uses a separable closure of the residue field. |
| `TauCeti/AlgebraicGeometry/LineBundle/Ample.lean` | `LineBundleClass.IsAmple`, 140 | Quasi-compactness and affine non-vanishing opens from positive tensor powers; no hidden properness or field hypothesis. |
| `TauCeti/AlgebraicGeometry/Cohomology/Ample.lean` | `eventually_subsingleton_cohomology_tensor_tensorPow_of_isAmple`, 75 | Proper Noetherian Serre vanishing, not all five uniform rules. |
| `TauCeti/AlgebraicGeometry/Cohomology/FiniteCover.lean` | `subsingleton_cohomology_of_isAffineOpen_of_card_le`, 100 | Finite affine cover and affine diagonal give a uniform cohomological dimension bound. |
| `TauCeti/AlgebraicGeometry/IdealSheaf/MulSequence.lean`; `EffectiveCartierDivisor/Cohomology.lean` | `shortExact_mulSequence`, 213; `FiniteLocallyFreeSheaf.eulerCharBelow_pullback_subschemeι_mul`, 131 | Divisor sequence and truncated Euler additivity, with finite-dimensional groups and a vanishing cutoff. |
| `TauCeti/AlgebraicGeometry/LineBundle/Basic.lean`; `Power.lean`; `Pullback.lean` | `InvertibleSheaf`, 170; `tensorZPow`, 319; `pullback`, 214 | Full subcategory of invertible module sheaves, integer powers, and native pull-back. |
| `TauCeti/AlgebraicGeometry/VectorBundle/FiniteLocallyFree.lean`; `Dual/Basic.lean` | `Scheme.Modules.isFiniteLocallyFree`, 80; `FiniteLocallyFreeSheaf.dual`, 68 | Native finite-local-freeness predicate; dual is `(ihom E.obj).obj (𝟙_ X.Modules)`. |
| `TauCeti/AlgebraicGeometry/Cohomology/Basic.lean` | `Scheme.Modules.Cohomology`, 73 | Small Zariski cohomology after forgetting the module structure; not a new cohomology theory. |
| `TauCeti/Algebra/CrossedProduct/Comparison.lean` | `TauCeti.brauerCohomologyEquiv`, 274 | Brauer group versus continuous Galois H² with separable-closure units, composed with the field étale comparison. |
| `TauCeti/LinearAlgebra/Matrix/Rank.lean` | `Matrix.rank_le_iff_forall_det_submatrix_eq_zero`, 330 | Finite row/column types over a field; generic-point minors in §5.1 meet these hypotheses. |
| `Mathlib/LinearAlgebra/Matrix/Defs.lean`; `Rank.lean` | `Matrix`, 56; `Matrix.rank`, 132 | Natural-number conversion of column-span rank; finite-dimensional field matrices in §5.1 avoid its infinite-rank junk value. |

The library and roadmap searches found no existing copies of the five uniform conclusions. Their names are different from the OAI formalisation’s declarations, and the submitted native signatures do not reproduce its names and binders. The generalisation of the foundational work nevertheless needs the ownership repair R01. The comparison with main and the listed open heads revealed no dropped supplier id, conflicting change to this package, or second copy of this roadmap. I also read the scopes of the three closest main roadmaps and the five listed revisions of SchemeAndStackFoundations (PRs #2450, #4629, #5447, #6898 and #7182).

Overlap check: read SchemeAndStackFoundations (main and the five listed open heads), PurityForFlatCohomology and StackPointsAndResidualGerbes; shared site/cohomology foundations belong to SchemeAndStackFoundations (R01), while purity with supports and residual-gerbe existence remain with the latter two and are not restated here. The results-and-headings closest-roadmap list is empty. General gerbe classification and weighted modules are imported from AlgebraicModuliForArithmeticGeometry and HeightsRationalPointsAndObstructions; boards, charges as explicit cochains, batches and the thickening estimates are this roadmap’s specialised objects.

**Supplier audit.** Each entry below was resolved on main, rather than against an open revision of an existing roadmap. The numeric references in the last column are lines of that supplier’s `TauCetiRoadmap/<name>/README.md`. “Yes” means the section states the particular input attributed to it, not every extension made by the consumer.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | SchemeAndStackFoundations §0.4 | yes | yes | line 362: quasi-coherent direct images for qcqs maps |
| 0.2 | SchemeAndStackFoundations §2.1 | yes | yes | line 4650: site cohomology and pull-back |
| 0.2 | SchemeAndStackFoundations §2.11 | yes | yes | line 5389: finite exactness and integral base change |
| 0.2 | EtaleCohomologyFoundations §F.0.4 | yes | yes | line 423: universal-homeomorphism invariance |
| 0.3 | SchemeAndStackFoundations §2.1 | yes | yes | line 4650: small étale site and cohomology |
| 0.3 | SchemeAndStackFoundations §2.5 | yes | yes, for its stated topological input | line 4827; the new étale construction is R01 |
| 0.4 | SchemeAndStackFoundations §2.6 | yes | yes | line 4913: coherent cohomology and Serre vanishing |
| 0.4 | AlgebraicModuliForArithmeticGeometry §1.5 | yes | yes, for the projective-space comparison | line 620; general ample-line rules are additional work, R01 |
| 0.5 | SchemeAndStackFoundations §2.20 | yes | yes | line 6140: CM Serre duality, with dualising sheaf |
| 0.6 | SchemeAndStackFoundations §2.6 | yes | yes | line 4913: finite coherent cohomology under properness |
| 0.7 | SchemeAndStackFoundations §0.23 | yes | yes | line 2046: universal homeomorphisms |
| 0.8 | SchemeAndStackFoundations §0.29 | yes | yes | line 2458: Frobenius, including smooth relative rank |
| 0.9 | SchemeAndStackFoundations §2.5 | yes | yes | line 4847: noetherian-space vanishing |
| 0.9 | SchemeAndStackFoundations §3.3 | yes | yes | line 6861: curve degrees and Riemann–Roch |
| 0.10 | HeightsRationalPointsAndObstructions §2.6a | yes | yes, for the weighted-module input | line 1018; pushforward extension is R01 |
| 0.10 | AlgebraicModuliForArithmeticGeometry §4.1 | yes | yes | line 1672: gerbes |
| 0.10 | AlgebraicModuliForArithmeticGeometry §4.2 | yes | yes | line 1746: bands and their compatibility |
| 1.4 | SchemeAndStackFoundations §0.9 | yes | yes | line 767: finite-presentation descent and spreading out |
| 1.4 | SchemeAndStackFoundations §0.29 | yes | yes | line 2458: absolute/relative Frobenius |
| 2.7 | AlgebraicModuliForArithmeticGeometry §4.1 | yes | yes | line 1672: gerbe carrier |
| 2.7 | AlgebraicModuliForArithmeticGeometry §4.2 | yes | yes | line 1746: band, including its identification rather than an unmarked isomorphism |
| 2.7 | AlgebraicModuliForArithmeticGeometry §4.3 | yes | yes | line 1873: neutralisations |
| 2.7 | AlgebraicModuliForArithmeticGeometry §4.20 | yes | yes | line 6952: derived H² classification and class convention |
| 2.7 | HeightsRationalPointsAndObstructions §2.6a | yes | yes | line 1018: weight, tensor, dual and pull-back |
| 2.7 | SchemeAndStackFoundations §2.3 | yes | yes | line 4762: torsors and classes |
| 2.7 | SchemeAndStackFoundations §2.15 | yes | yes | line 5597: field étale/Galois comparison |
| 2.8 | EtaleCohomologyFoundations §F.0.4 | yes | yes | line 423: topological invariance |
| 6.2 | SchemeAndStackFoundations §2.6 | yes | yes | line 4913: Serre vanishing |
| 7.2 | SchemeAndStackFoundations §2.5 | yes | yes | line 4847: cohomology vanishes above dimension |

There are 29 cross-roadmap Needs citations in this table. The other Needs clauses are internal sections or native-library inputs. All four supplier roadmaps are earlier permitted suppliers, and no forbidden supplier is used. There is no `gap:` token or promise that a missing supplier will provide something. The ownership problem is the placement of the general extensions, rather than a missing cited section. The two required mechanical checks returned:

```text
depcheck: 64 roadmaps, 230 edges, 0 problem(s)
sections: 0 finding(s) against 8c9484b1fba1 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Downstream use.** I used the bridge, the threshold/barrier and regular alphabets: these are the non-regularity headlines in the introduction and the inputs named for the proposed continuations. The clause check is against the statements, not merely their names.

Downstream use: bridge, 8 clauses: noetherian scheme and invertible positive n → §2.7 hypotheses; unit cocycle and H² representative → §§0.3, 2.1–2.2; local primitives with n-th power one → §2.7(i) and §2.1 roots; band and class → AlgebraicModuliForArithmeticGeometry §§4.2 and 4.20; constant-rank weight-a modules → HeightsRationalPointsAndObstructions §2.6a and §2.7(ii); tensor/dual/pull/push compatibility → §§2.3, 2.5, 0.10; arbitrary g at the function field → §2.7(iii); Brauer obstruction → SchemeAndStackFoundations §2.15 and `TauCeti.brauerCohomologyEquiv`. The missing cochain and weighted-module carriers named in the Lean docstring are genuine at the pin; the construction is not replaced by a free predicate.

Downstream use: rank-one threshold and barrier, 8 clauses: integral proper CM X and CM Cartier divisor → §5.1 hypotheses; ample twist and dual-sided bound → §0.4; opposite twisted charges and same-index product → §§2.3 and 5.1; two nonzero thin sections → §5.1; uniform negative vanishing and thickening filtration → §§0.5–0.6; generic tensor rank one and curvature → §5.1 and §2.2; no generic line → §5.2 hypothesis; persistent absence of sections on all larger thickenings → §5.2’s restriction-kernel argument. These are listed as not statable in `Suggested.lean`, lines 40–42, because the required cochain-matrix carrier is absent.

Downstream use: regular alphabets, 7 clauses: smooth board and perfect characteristic-p field → §§1.2–1.4 and 4.2; level and charge weights → §2.8; arbitrary finite-range alphabet → §4.1; one sufficiently large exponent before every positive thickness and gauge → §4.1; row of n² letters → §4.1; badness-preserving transported level → §2.8(ii)–(iii); common shore bound and all balanced loom bounds `n³−c` → §§2.9, 3.3 and 4.2. Boards, levels and batches are absent native carriers, as the module docstring says. The existing pinned carrier `Scheme` alone would not state this conclusion without the prohibited ad hoc encoding.

Uniform regularity is directly statable and elaborates in the five displayed signatures. Its simple predicates were also checked at their fully explicit types; their definitions contain no silent properness or local-freeness assumption, and every theorem that needs those assumptions supplies them.

The publication venue of LIE08 was verified separately: *Compositio Mathematica* 144(1) (2008), pp. 1–31, on the [publisher’s article page](https://www.cambridge.org/core/journals/compositio-mathematica/article/twisted-sheaves-and-the-periodindex-problem/37FEECA08722B5BF91AA247D95E71B6E). The theorem comparisons above use the author’s specified arXiv version. The package author’s personal identity was not supplied; the central nonstandard notions are attributed to OpenAI/math and are covered by decision 1, rather than treated as the package author’s new definitions without a source.

**Wording, arrangement and scope.** I compared 21 passages across the five sources: the 15 sampled sections, plus §§0.2, 2.3, 2.7, 3.2, 4.2 and the uniform-regularity module description. I found no copied source passage, renamed clause-by-clause prose passage, table, figure or exercise list. Formulae and standard names account for the necessary common wording. The longest-source count below counts each source once per `Locator:` paragraph: 38 such paragraphs contain 50 source appearances, of which 35 are OAI26lib.

OAI26lib is a collection of formal files, rather than a book with chapters. I compared the cited file groups and the import structure exposed by `UniformRankGap/Master.lean` with the roadmap. CoherentSheaves supplies Layer 0, SurfaceFlags supplies Layer 1, Gerbes spreads across Layers 0, 2 and 3, and UniformRankGap spans Layers 2–7. There is no one-to-one run of source sections reproduced as roadmap layers. I also read the manuscript’s contents (OAI26TCD printed p. 7): its §§3–7 do not correspond one-to-one to these layers. The mathematical ordering is supported by the actual Needs edges: boards before levels; levels/warps before motions; motions before regular alphabets; threshold before barrier; reservoir supply before vacuum; and shadow/warp data before graph comparisons. The package explicitly distinguishes its one-curve configuration from the manuscript’s two-curve cross.

Source independence: 21 passages compared with 5 sources; no copied expression found. Largest share OAI26lib, 35 of 50 source appearances in Locator paragraphs. Its formal-file arrangement and the OAI26TCD contents were compared: the roadmap has its own dependency-driven organisation.

Research link: OAI26lib (OpenAI, 2026) carries the board, regular-alphabet, threshold and vacuum statements used in its function-field development. OAI26TCD §§3–6 gives their different two-curve counterparts in its Tate-conjecture argument. LIE08 §§3–4 connects the twisted-module bridge to Brauer groups and period-index problems. This rests on the sources read, not only the README’s motivation.

Scope: in scope by a maintainers’ decision — Decision 1 (“Roadmaps whose headline targets and central notions”) covers OpenAI/math’s unrefereed board, batch, threshold and vacuum development. The field is algebraic geometry; native schemes and cohomology provide the lowest rung. The bridge connects with Lieblich, Compositio Mathematica 144 (2008), whose venue was checked on the publisher’s page.

## Not verifiable

- The published Compositio version of LIE08 was not compared with the preprint. The package explicitly cites the numbering of arXiv math/0511244v4, and that version was read; no locator conclusion here assumes that the two versions have identical numbering.
- The complete OAI26lib development was not compiled or its axioms independently certified. Its cited statements, surrounding hypotheses and the relevant proof passages were read. The package itself says it does not rely on that development’s proofs, and supplies its own routes.
- Remote semantic library search was unavailable; local pinned sources and object searches were used. This is not treated as evidence that an unsearched theorem is absent.

Automatic checks set aside as false positives: none.

## Source issues

- **Misprint** in Nit05 at Lemma 2.1(c), proof, printed p. 11: the source says the spaces of global sections at large twists are globally generated; it should be the twisted sheaves themselves; affects the proof.

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "codex", "head": "b26a5028fbff8526cf491c8c1be4561f2d1f0d73", "job": "REV-PKG-RankGapsOnThickCrosses", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-4"} -->
