<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41289#issuecomment-7916356174 -->
Review (codex) of be7bc8e

Verdict: needs_changes

**Source independence:** 20 passages compared using 5 sources; no copied expression found. Largest share OAI26lib, 28 of 39 source appearances in the README's numbered-section Locator paragraphs (28 OAI26lib, 10 OAI26TCD, 1 LIE08). Source file arrangement and OAI26TCD's contents were read: independent mathematical organization.

**Research link:** OpenAI (2026), OAI26lib, develops regular alphabets, the threshold and vacuum comparisons for its function-field argument; OAI26TCD §§3–6 gives the related two-curve constructions in its Tate-conjecture argument. Lieblich (2008) connects the bridge's weighted modules to Brauer and period-index theory. This rests on the source passages read.

**Scope:** in scope by a maintainers' decision — Decision 1 (“Roadmaps whose headline targets and central notions”) covers OpenAI/math's unrefereed board, batch, threshold and vacuum development. The field is algebraic geometry; native schemes and cohomology provide the lowest rung. The bridge connects with Lieblich, Compositio Mathematica 144 (2008), whose venue was checked in the preceding review.

1. **F01** (P2) The affine projection formula does not retain the filed generality.

   The filed text, §2, Needs, board issue 40650, asks for the projection formula for an affine `f : X → Y`, quasi-coherent `M` on `X`, and **every quasi-coherent `N` on `Y`**. The introduction of `packages/RankGapsOnThickCrosses/additions/finite-locally-free-direct-images.md`, lines 3–10, instead cites a formula for arbitrary `f` and finite locally free `E`. Its remaining targets, lines 16–30, do not supply the omitted case. The cited `AlgebraicGeometry.Scheme.Hom.pushforwardTensorPullbackIso`, in `TauCeti/AlgebraicGeometry/VectorBundle/ProjectionFormula.lean`, line 187 at the pin, explicitly takes `E : FiniteLocallyFreeSheaf Y`. SchemeAndStackFoundations §0.4, `TauCetiRoadmap/SchemeAndStackFoundations/README.md`, lines 362–396, supplies quasi-coherent direct images but does not state the general affine projection formula. This is a departure from the filed specification, even though the finite-locally-free formula suffices for the present bundle consumers. The same narrowing occurs in the accepted design, and none of the earlier mathematical corrections authorizes it.

   For `Y = Spec ℤ`, `X = Spec ℤ[t]`, `M = O_X` and `N` associated to `ℤ/2`, both sides of the filed formula are `𝔽₂[t]`; `N` is not locally free, so the cited declaration cannot express this instance. Add the general affine formula to the existing §0.32 unit and retain its library citation for the existing special case. On affines its route is the natural module isomorphism `M ⊗_B (B ⊗_A N) ≅ M ⊗_A N`, followed by the quasi-coherent correspondence and gluing. This includes the displayed torsion example without imposing flatness on `N`.

**Summary.** The three previous findings are repaired, and the consumer file and integrated supplier signatures elaborate. One blocking finding remains: the filed affine projection formula for arbitrary quasi-coherent coefficients has been replaced by a finite-locally-free version. There are two small corrections and no format notes.

## C01 — Three supplier identifiers collide with another open addition.

`packages/RankGapsOnThickCrosses/additions.json`, line 1, assigns SchemeAndStackFoundations §§0.32–0.34 to finite direct images, the diagonal, and Frobenius thickenings. In PR #4629, `TauCetiRoadmap/SchemeAndStackFoundations/README.md`, lines 2662, 2680 and 2706, those identifiers instead name G-rings under strict henselization, universal injectivity tested at closed points, and weakly normal rings. The second to merge renumbers its additions and their citations. This is a numbering collision, not a dependency on that revision or a second owner of these particular results.

## C02 — The two-point split-evaluation Check tests only the zero bundle.

The Check of §6.2(ii), `packages/RankGapsOnThickCrosses/README.md`, lines 1376–1377, is true but gives no positive-rank example without integrality. Write a bundle on the two points as `(V,W)`. Its section space is `V ⊕ W`; evaluation at the first point has kernel `W`, and evaluation at the second has kernel `V`. Split evaluation therefore forces `V = W = 0`, and evaluation-completeness is just the surjection `0 → 0`.

A nonzero replacement would be two projective lines meeting in a rational node, with `M = O_X`. Here `H⁰(O_X) = {(a,b) : a=b} ≅ k`, evaluation is `O_X → O_X`, and `Hom(O_X,N) → Hom_k(k,H⁰(N))` identifies with the identity on `H⁰(N)`. This checks the absence of an integrality hypothesis on a nonintegral proper scheme with a nonzero bundle.

## Verified sound

The review read all 28 numbered consumer sections, all eleven supplier units, both Lean contributions, the metadata and manifest, and the seven numbered sections of the filed text. It rechecked the repaired passages and the fifteen selected source targets. Unchanged computations from the preceding review were used only where their values were explicit; the additional computations below cover previously abbreviated cases. No computational algorithm, sorry-valued data, option override, upward supply, or second copy of this roadmap was found. `core = true` agrees with its algebraic-geometric content. No maintainer notes were supplied.

**Previous findings.**

| previous finding | disposition | repaired passage and verification |
|---|---|---|
| F01, sheaf generators versus generators of global sections | repaired | The regularity addition, lines 77–78, now chooses “a finite set of its generators as an `A`-module”. Lines 80–85 use multiplication to span subsequent section spaces and identify the kernel's `H¹` with a zero cokernel. In the previous `ℙ¹` example the full degree-4 and degree-5 bases span dimensions 5 and 6; their degree-6 products span all 7 dimensions. The old endpoint choices span only 2 and 6 in degrees 4 and 6. |
| F02, omitted normalized presentation | repaired | README §1.5, lines 353–354, requires “`z(p) = 1` if `z(p)` is a unit; otherwise `y(p) = 1` if `y(p)` is a unit; otherwise `x(p) = 1`.” Lines 366–381 give existence, pullback and the tilt comparison, expressly restricting the latter to `φ_x = φ`. Normalizing `(1,1,1)` over `ℚ` gives `(1/2,1/2,1/2)` and `z=1`; the characteristic-3 example distinguishes unequal line isomorphisms. |
| F03, lost filed proof statuses | repaired | README §4.2, lines 1166–1167, says “Status: T2; proved in OAI26lib, in its presentation and with the facts of Convention (iii) as a class hypothesis, by eventually_approx.” OAI26lib `UniformRankGap/Approx.lean`, `eventually_approx`, lines 496–520, has the stated eventual bound and a closed proof term. The section statuses and the definitions of T1, T2 and “proved in OAI26lib” at README lines 1703–1711 retain the distinction between that source proof and the native construction. |

The repeated-pattern pass checked the global-generation arguments in §§3.1, 6.2 and 6.4 and the detection addition: none again infers that arbitrarily chosen sheaf generators span global sections. The intrinsic versus family equations in §§1.1–1.5 consistently use specified isomorphisms; the new comparison does not falsely identify all intrinsic tilts with family tilts. Statuses were compared across all seven layers, including the outlined bridge and point-system comparison. The repaired twist interval and the vector-bundle-only induction for iterated pushes remain intact.

**Source sample.** File locators below are within OAI26lib's `lean/OAI/AlgebraicGeometry/FunctionFieldBSD` unless another directory is named. Line numbers refer to the read source extraction; theorem names are the stable locators. Source text was read at commit `25d68c0`. No author-marked unverified locator remained. Manuscript counterparts are checked as counterparts, not used as proofs of different statements.

| target | source opened | outcome |
|---|---|---|
| 1.1 Flags | `SurfaceFlags/Basic.lean`, `BFlag`, lines 44–57, pullback lines 107–132; `Spec.lean`, `D`, `K`, `generatesD`, lines 26–46 | Intrinsic sections, their zero schemes and the normalization comparison agree. No regularity of `x` is silently assumed for an arbitrary flag. |
| 1.2 Flags over a base, split flags and panels | `SurfaceFlags/Spec.lean`, `Over`, `Split`, `Surface`, `Panel`, lines 53–84; `Point.lean`, marked sections | Degree `d≥2`, the flat/finite conditions and the two split fibres match. OAI26TCD Definition 3.5, printed p.19, has two branches; the README explicitly distinguishes its one-curve panel. |
| 1.4 Frobenius tilts and the existence of boards | `SurfaceFlags/Frobenius.lean`, `absTilt`, lines 81–94, `high_tilt`, lines 132–174, `high_board`, lines 176–182 | Perfect-field smooth rank and finite-field descent are retained; only finitely many relevant marks descend. The source's smoothness restriction is disclosed. |
| 1.5 Presentation by families of germs | `SurfaceFlags/Basic.lean`, `BFlag`; `Board.lean`, `Panel.Tilt`; `NumberTheory/Transcendence/Geo/Proj/Line.lean`, `LineBundle`, lines 35–38, `frame_iff`, lines 70–72; `LineScheme.lean`, `Line`, line 33; `LinePull.lean`, `lineMap`, lines 31–62 | Local unit frames and strict family pullback are the source model. The native comparison is correctly identified as a new argument. Its equality condition on the two isomorphisms is necessary. |
| 2.3 Twisted bundles | `Gerbes/TB.lean`, `Charge`, lines 59–60, `Reg`, `Hom`, `Iso`, lines 71–79; `Model.lean`, `Neutral.vb`; `Tensor.lean` | Multiplication order, neutrality, morphisms as sections and inverse-transpose dual match. Constant finite rank is retained. |
| 2.8 Lifting of roots, and levels | `Gerbes/LiftRoot.lean`, root lifts and `lift_curv`, lines 23–86; `LiftGerb.lean`, lines 19–69; `UniformRankGap/Level.lean`, `LevelPush.lean` | Surjectivity is used for reflection and uniqueness, not added unnecessarily to the initial lifting statement. The cochain convention uses algebraically closed indexing fields. OAI26TCD §3.5.1, printed p.22, supports the stated Frobenius/pointing counterpart. |
| 2.10 Change of point system | `Gerbes/Rings.lean`, `R0`, `R1`, `R2`; supplier addition 2.27 | The source constructs the large rings only. The README calls the union-system comparison its own outline; it does not claim the raw rings are isomorphic. |
| 3.1 Regularity, applied | `Gerbes/ClassBound.lean`, `eventually_prod_bound`, lines 36–57, `bound_nil`, lines 59–63; `CoherentSheaves/IterBound.lean`, `bound_iter`, lines 22–43 | The nonempty tensor family and constants independent of rank are retained. The iterate estimate uses `q≥2`. OAI26TCD Definition 4.1, p.22, and Lemma 4.2, p.23, use the disclosed different regularity convention. |
| 3.2 Trades | `Gerbes/ClassSlab.lean`, retract argument, lines 33–45, `trade_radicial`, lines 65–79; `ClassTrade.lean` | Nilpotent comparison gives Euler equality for the two named neutral bundles; the nonempty, proper and finite-flat qualifications cover the use. OAI26TCD Lemma 5.3, p.26, has a related diagonal filtration, not this general statement. |
| 4.2 Regular alphabets | `UniformRankGap/Approx.lean`, cost/row construction, lines 325–391, `eventually_approx`, lines 496–520; `HermitianEndpoint/Frob.lean`, `frobD` | The exponent is chosen before thickness and gauge, and the bound is eventual in `n`. Only balanced looms get ambient bounds; members get shore bounds. |
| 5.2 The barrier | `UniformRankGap/Barrier.lean`, `NoSec`, `Barrier`, lines 37–44, `barrier`, lines 80–96; `BrauerRestriction/RankOne.lean`, `Slab.Threshold`, `Slab.RankOne` | The no-generic-line hypothesis, calm shore restrictions and opposite charges are present. OAI26TCD Lemma 5.5, p.28, has the explicitly different two-curve form. |
| 6.2 Split evaluation and the supply | `UniformRankGap/EvalEventual.lean`, `EvalSplit`, lines 35–37, `VB.eventually_evalSplit`, lines 122–128; `EvalComplete.lean`, `of_probes`, lines 49–67, `fwd_of_probes`, lines 105–114; `Supply.lean`, `probe`, `push_probes`, `fill`, `supply` | Algebraic closure, contractivity and the order of the uniform choices agree. The rank factor is `q^(2m)`. OAI26TCD Lemma 5.4, printed p.27 and proof p.28, supports only the stated reference-bundle counterpart. C02 concerns one Check. |
| 6.4 Correction of rows | `UniformRankGap/Correct.lean`, `marked_frame`, lines 34–50, `correctable`, lines 58–70 | The infinite-field avoidance argument and dual generation produce a frame at every marked point. OAI26TCD display (5.2), p.27, is an injection near a single crossing, as disclosed. |
| 7.1 Charged data, graph bundles and the ahead condition | `ThickenedCross/GapData.lean`, `nh`, `VacuumBase`, `ChargedData`, `Ahead`, lines 35–80; `GraphBundle.lean`, lines 23–38 | Neutrality, the zero-rank convention, and the distinction between the vacuum and charged row zero are explicit. The graph uses the induced self-map on the reduced divisor. |
| 7.2 Slot and graph comparisons | `UniformRankGap/ShoreEuler.lean`, lines 29–51; `Shift.lean`, lines 31–48; `MotionCompare.lean`, lines 32–58; `TiltPush.lean` | The negative conormal twist, rank-square factor, top-cohomology inequality direction and the `Over` hypothesis for preserving scalar dimensions agree. |

Additional source checks: StacksEtale 03PO, 04C2, 03QP, 04FZ and 04HX give respectively the algebraically closed geometric-point convention, integral exactness, finite stalk formula, fully faithful integral universally injective pushforward, and strict-local identification. LIE08 Definitions 2.2.1.6 and 3.1.1.1, Remark 3.1.1.2 and Lemma 3.1.1.12, arXiv v4 printed pp.5–8, support the pullback inertia action and the cocycle/weight comparison. Its cited finite-push arguments are used through the addition's explicit descent route, not asserted as a theorem with broader hypotheses. Nitsure Lemma 2.1(b), printed p.10, gives `H^i(F(r))=0` for `r≥m−i`; the reference was absent from the package manifest and has been added by the sources service under `Nit05`. Existing source entries are preserved.

**Adversarial computations.** Values are from direct calculations, not inferred from a successful `sorry` build. “Retain” means no mathematical change is needed on that instance. The table covers the sample, all headlines, the repaired patterns and the supplier constructions; it is not an exhaustive catalogue of the API.

| statement | instances tried | values computed on the two sides | result | change |
|---|---|---|---|---|
| 1.1 flag/zero schemes | `ℙ²`, coordinate sections; zero exponent | Three coordinates have common zero set `∅`; `(x,y,y)` has `[0:0:1]`. `x^0=1` gives `D₀=∅`; `x²` gives local length 2 along D. | Distinguishes generation and thickness | retain |
| 1.2 panel degree | plane divisors from `O(a)` | Degree of `[y:w]` on D is `a²`: 1 at `a=1`, 4 at `a=2`; a split conic panel has `2d=8` marks. | `d≥2` excludes the first example | retain |
| 1.3 thickening rank | characteristic 2, perfect field | `k[u,v]/u²` over `k[v²]` has basis `1,u,v,uv`, rank 4; reduced `k[v]` has rank 2. | Thick map uses `r²`, reduced curve uses r | retain |
| 1.3 power compatibility | independent y,w in characteristic 3 | `(y+w)²−y²−w²=2yw`, nonzero; with `y=w=1`, value 2. | The additional z equation is substantive | retain |
| 1.4 Frobenius | `ℙ²/𝔽₄`, scalar `ω∉𝔽₂`; exponent 0 | F sends ω to `ω²≠ω`, F² fixes it; ranks 4 and 16. Identity rank 1 sends a parameter to `t∉(t²)`. | Base-field and positive-exponent restrictions needed | retain |
| 1.4 descent | marks with degrees `i!` over `𝔽̄_p` | Any fixed finite field misses marks whose degrees do not divide its degree; finitely many required marks have a finite common extension. | Finite data, not the whole infinite mark family, descends | retain |
| 1.5 normalization | `Spec ℚ`, x=y=w=1 | Original z=2; normalized x=y=w=1/2 and z=1. | F02 repaired | retain |
| 1.5 tilt comparison | `t↦2t³,v↦v³` over `𝔽₃` | Rank 9; `φ_x T^*x=2·2t³=t³`; family pullback is `2t³≠t³`. | Equal φ's cannot be omitted | retain |
| 2.2 curvature sign | scalar edges 2,3,5 | Curvature `5/(3·2)=5/6`; its coboundary uses the inverse convention `6/5`. | Direction fixed by the definition | retain |
| 2.3 matrix order/dual | `U=[[1,1],[0,1]]`, `V=[[1,0],[1,1]]` | UV=`[[2,1],[1,1]]`, VU=`[[1,1],[1,2]]`; transpose reverses order, inverse-transpose restores it. | Noncommutative control | retain |
| 2.3/2.4 zero and empty cases | rank 0; empty scheme | Unique 0-by-0 transport has every charge; on ∅ raw bundles of different ranks are isomorphic but the classes retain their rank labels 1 and 2. | Rank tag is necessary | retain |
| 2.7 bridge | two points; neutral gerbe; weight 1 at n=3 | Fixed matrix size r gives `(r,r)`, not `(1,2)`; inertia acts by ζ, not ζ². For the root of `O(1)` the inverse cocycle gives class `−1=2 mod 3`. | Constant rank and band sign agree | retain |
| 2.7 generic Brauer clause | ℝ and ℂ | Over ℝ the norm quotient is `{±1}`: split +1, quaternion −1; over ℂ the Brauer group is 0. | Nontrivial zero-class criterion | retain |
| 2.8 roots | dual numbers, characteristic 3 | `(1+2ε)²=1+ε`, reduction 1; the opposite root reduces to −1. | Lifting and fixed-reduction uniqueness agree | retain |
| 2.9 loom | q=2, weights `(1,−1,−1)` versus `(2,−1,−1)` | Weighted sums 0 and 2; charges 1 and `g²`. | Balancedness does work | retain |
| 2.10 point systems | algebraically closed point, one versus two copies | Raw degree-zero rings k and k²; equalizers k and diagonal k; H¹=H²=0 in both. | Cohomology comparison, not raw-ring equality | retain |
| 3.1 dual-sided bound | `O(5)` on `ℙ¹` | Regularity begins at −6, dual regularity at 4; bound begins at 4. `O(1)⊗O(1)` has bound 1 although each factor has bound 0. | Dual and tensor error term needed | retain |
| 3.1 product indexing | empty tensor product on a positive-genus curve | Empty product O has `h¹=g>0`, while the proposed zero-size bound would be 0. | Nonempty family retained | retain |
| 3.2 trade | Frobenius fibre `k[t]/t³` | Graded lengths `1+1+1=3`; bonus rank 3 and Euler value `3=1·3`. | Nilpotent Euler comparison | retain |
| 3.3 motion | scale 2, two positions, cost 3 | Rank multiplier `2⁴=16`; excess `8↦3+ceil(8/2)=7≤8`, `0↦3≤8`. | Rank and bounded recurrence agree | retain |
| 4.1 rows | p=2, e=1, n=2, rank-one letters | Push rank 4, number of positions 4; row rank `4⁴=256` on both sides. | Square rank used consistently | retain |
| 4.2 eventual cubic bound | q=2, x=3, c=0 | At n=12, `1729>1728`; at n=13, `2029≤2197`, shore cost `1183≤2197`. | Eventual qualification essential | retain |
| 5.1 threshold/rank one | generic matrix `[[2,6],[1,3]]`; neutral unit bundle on a thick plane line | Determinant 0, factor `(1,1/2)^T(2,6)`; replace 3 by 4 and determinant is 2. On `4D`, restriction of 1 is 1, `H⁰(O(−4))=H¹(O(−4))=0`; neutral charge is curvature 1. | Rank-one and restriction steps nonvacuous | retain |
| 5.2 barrier | charge g=1, bundles O | Section 1 survives all positive thickenings on both sides; neither section count vanishes. | No-generic-line hypothesis required | retain |
| 6.1 evaluation | `O(1),O` on `ℙ¹` | `dim H⁰(O(1))=2`, fibre rank 1; `Hom(O(1),O)=0` but `dim Hom_k(k²,k)=2`. | Evaluation-completeness is not automatic | retain |
| 6.2 split evaluation | characteristic-2 Frobenius on `ℙ¹` | `F_*O(1)=O²`; section and fibre dimensions both 2 and evaluation is identity; `O(1)` alone has kernel dimension 1. | Positive test of splitting | retain |
| 6.2 scalar hypothesis | `ℙ¹_{𝔽_(p²)}` over `𝔽_p` | `(ω^{p^n},−1)` maps to `ω^{p^(2n)}−ω=0`, despite being nonzero at every point. | Algebraic closure cannot simply be dropped | retain |
| 6.2 supply density | q=2, fixed extra exponent m=1 | Push multiplies rank by 4 and preserves h⁰; `h⁰≥r` gives density at least `r/(4r)=1/4>0`. | Correct rank-square normalization | retain |
| 6.2 two-point Check | M=(V,W) on two points | Fibre kernels W and V; both zero forces M=0, then realization map `0→0`. | True but vacuous | C02 |
| 6.3 detection | O on fourth thickening of a line in `ℙ²` | H¹ dimension 3; three coordinate targets dimension 1 each; joint rank 3, individual rank 1 and kernel dimension 2. | Joint detection, not automatic vanishing | retain |
| 6.3 normalization | rank 2 with six sections; doubled bundle; zero bundle | `6/2=12/4=3`; zero-rank value defined as 0. | Scaling and totalization agree | retain |
| 6.4 frames | x,y,x+y | At `(1,1)` over ℚ values 1,1,2; every vector over `𝔽₂` gives at least one zero. | Infinite-field hypothesis does work | retain |
| 7.1 ahead | pair warp with row 0 and row i≠0; empty indices | Weight `1−1=0`; vacuum pair is `V⊗V`, charged pair `E₀⊗Eᵢ`; empty index sets in the comparison give `0≤0`. | Vacuum and row zero remain distinct | retain |
| 7.2 divisor Euler sign | double line in `ℙ²` | `χ(O_(2D))=χ(O_D)+χ(O_D(−1))=1+0=1`; opposite sign gives 3. | Negative conormal twist | retain |
| 7.2 shift and top comparison | fourth plane line; injection `O(−4)→O(−3)` | `h¹(O_(4D))=h²(O(−4))=3`; top dimensions 3 and 1, inequality `1≤3`. | Equality and inequality directions correct | retain |
| SSF 0.32 projection, R01 | `A=ℤ,B=ℤ[t],N=ℤ/2,M=B` | Both affine tensors give `𝔽₂[t]`; N has 2-torsion and cannot be finite locally free over ℤ. | Filed case omitted | R01 |
| SSF 0.32 duality | `A=k[s,t]/(s,t)²` | `dim A=dim A*=3`; minimal A-generators 1 versus 2. For `k[t]/t²` the dual needs 1 generator. | Dualizing module cannot be removed | retain |
| SSF 0.33 diagonal | `t↦t³` in characteristic 3 | Fibre product `k[t,u]/(u−t)³`; diagonal ideal has cube 0 and nonzero square. | Thickening, not isomorphism | retain |
| SSF 0.34 Frobenius | dimension 2, perfect characteristic 2; imperfect line | Surface rank 4, reduced curve rank 2; over `𝔽₂(s)` the affine-line absolute rank is 4, basis `1,s,t,st`. | Perfect-field qualification needed | retain |
| SSF 2.26 stalks | `Spec ℂ→Spec ℝ`; inseparable degree 3 | Complex point has two lifts and stalk ℤ². Over `𝔽₃(t)^sep`, same-field lift set is empty but actual stalk is ℤ; algebraic closure supplies one lift. | Algebraically closed indexing repairs the pitfall | retain |
| SSF 2.27 cochains | one-point site | Alternating differentials `0,id,0,id`; H⁰=ℤ and positive cohomology 0. Omitting a supporting point sends a skyscraper's ℤ stalk to 0. | Conservativity hypothesis substantive | retain |
| SSF 2.28 nilpotent Euler | `k[ε]/ε²` | Filtration lengths 1 and 1, Euler 2 on both sides. | Nilpotent filtration correct | retain |
| SSF 2.29 injections | `O(−2)→O` on `ℙ¹` | h¹ values 1 and 0; Euler difference `1−(−1)=2`, the cokernel length. | Top cohomology and Euler directions agree | retain |
| AMAG 1.8 repaired resolution | a=0, C₀=4, d=2 on `ℙ¹` | Endpoint sections span 2<5 in degree 4, 6<7 in degree 6; full monomial bases span 5 and 7, so the latter H¹ cokernel is 0. | F01 repaired | retain |
| AMAG 1.8 tensor/pullback | `O(2)⊗O(−3)`; degree-3 map with `O(−2)` | Regularity thresholds −3,2,0; `−3+2+1=0`. Pullback threshold 5; naive `3·1=3` fails, `3·(1+1)=6≥5`. | Uniform constants not padding | retain |
| AMAG 1.8 iterates | F^n on `ℙ¹` in characteristic 2 | For n>0, push of O is `O⊕O(−1)^(2^n−1)`, with bound 0; at n=0, O also has bound 0. | One constant covers all n | retain |
| AMAG 1.9 negative vanishing | `O(a)` on `ℙ¹`, b=a−1 for its dual | At n=−b−2 the twist is O(−1), h⁰=0; next twist is O, h⁰=1. | Sign and threshold correct | retain |
| HRPO 2.30 weight | degree-2 cover, μ₃-weight 2; empty cover | Rank 1 pushes to 2, inertia remains ζ², not ζ⁴=ζ; empty-cover rank `0=0·1`. | Degree does not multiply weight | retain |

**Supplier audit.** Main is at `c1c913c51960`; the entries below were resolved against that checkout and the package's prospective additions. “Addition” does not mean an already proved library theorem. In this report only, SSF abbreviates SchemeAndStackFoundations, AMAG AlgebraicModuliForArithmeticGeometry, HRPO HeightsRationalPointsAndObstructions and ECF EtaleCohomologyFoundations. The consumer's layer-and-subject citations resolve by its explicit contract table. Each cross-roadmap Needs citation, including those of the additions, is recorded below.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.4 | SchemeAndStackFoundations §0.9 | main, line 767 | yes | finite-presentation descent |
| 1.4 | SchemeAndStackFoundations §0.29 | main, line 2458 | yes | absolute/relative Frobenius |
| 1.4 | SchemeAndStackFoundations §0.34 | addition | yes | line powers and smooth rank |
| 1.5 | SchemeAndStackFoundations §2.5 | main, line 4827 | yes | sheaf of families of germs, topological Godement term |
| 2.1 | SchemeAndStackFoundations §2.27 | addition | yes | cochain rings |
| 2.2 | SchemeAndStackFoundations §2.27 | addition | yes | local primitives |
| 2.3 | SchemeAndStackFoundations §2.27 | addition | yes | local GL cocycles |
| 2.5 | SchemeAndStackFoundations §0.32 | addition | yes | ordinary push and ranks |
| 2.5 | SchemeAndStackFoundations §2.26 | addition | yes | finite stalks |
| 2.6 | AlgebraicModuliForArithmeticGeometry §1.8 | addition | yes | generation and bounds |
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
| 3.1 | AlgebraicModuliForArithmeticGeometry §1.8 | addition | yes | uniform estimates |
| 3.2 | SchemeAndStackFoundations §0.33 | addition | yes | nilpotent section |
| 3.2 | SchemeAndStackFoundations §2.28 | addition | yes | filtration Euler characteristic |
| 4.1 | SchemeAndStackFoundations §0.34 | addition | yes | cartesian thickening square |
| 4.2 | SchemeAndStackFoundations §0.34 | addition | yes | same square |
| 5.1 | AlgebraicModuliForArithmeticGeometry §1.8 | addition | yes | tensor estimate |
| 5.1 | AlgebraicModuliForArithmeticGeometry §1.9 | addition | yes | negative vanishing |
| 5.1 | SchemeAndStackFoundations §2.28 | addition | yes | divisor filtration |
| 5.2 | AlgebraicModuliForArithmeticGeometry §1.9 | addition | yes | vanishing of kernel layers |
| 5.2 | SchemeAndStackFoundations §2.28 | addition | yes | restriction kernel |
| 6.2 | AlgebraicModuliForArithmeticGeometry §1.8 | addition | yes | generation and push |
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

The additions' same-supplier prerequisites were opened in `TauCetiRoadmap/<Supplier>/README.md`: SSF §§0.2 (line 196, relative spectra/modules), 0.4 (362, quasi-coherent push), 0.12 (1292, strict local rings, detailed identification at 1350–1377), 0.23 (2046, universal homeomorphisms), 0.29 (2458, Frobenius), 2.1 (4650, site functors), 2.2 (4740, Leray), 2.5 (4827), 2.6 (4913), 2.11 (5389, finite exactness/integral base change) and 2.15 (5597, field comparison); AMAG §1.5 (551, with `cmRegularity` at 620); HRPO §2.6a (1018, weights). The supplied new units provide the additional same-supplier prerequisites. These sections state what the mathematical routes use. R01 is the separate filed affine formula, not a failure of the bundle projection formula used in these routes.

The required dependency and section checks returned:

```text
depcheck: 66 roadmaps, 235 edges, 0 problem(s)
sections: 0 finding(s) against c1c913c51960 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

There was no UPWARD, CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED diagnostic. These checks do not test the filed quantifier lost in R01. The added-unit chains are SSF 0.32 before 0.33/0.34, SSF 2.26 before 2.27, and AMAG 1.8 before 1.9 before 1.10. All providers precede the consumer; no new dependency on an open revision is needed.

**Ownership and library audit.** The roadmap service was searched by objects, including Godement resolutions/cochains, finite duality, uniform regularity, radicial trades, matrix thresholds and twisted direct images; main and the available open heads were inspected, together with the board-package index. There is no existing RankGapsOnThickCrosses folder on main. The general sites, cohomology, duality and finite-push inputs are supplier additions, not parallel foundations left in this consumer. The source-specific flags, looms, motions and barrier have no other owner among the inspected roadmaps. Existing Serre vanishing, affine cohomology, base change, bundle push and matrix-minor facts are cited rather than restated. R01 concerns the generality of one such citation.

Overlap check: read PressureLawsAndTaggedPackets (PR #7656, scope near line 1318), TateShafarevichFiniteness (PR #7619, scope line 322), SchemeAndStackFoundations (main and PRs #2450, #4629, #5447), PurityForFlatCohomology (scope line 79), StackPointsAndResidualGerbes (scope line 1808). Shared site, Frobenius and coherent-sheaf foundations belong to SchemeAndStackFoundations; classification of banded gerbes belongs to AlgebraicModuliForArithmeticGeometry, and weighted modules to HeightsRationalPointsAndObstructions. Purity with supports and residual gerbes remain with their respective roadmaps and are different objects. The pressure and Sha roadmaps share terminology or arithmetic motivation, not these boards, looms or threshold. The results/headings list has no additional entry. The three identifier collisions are C01; no dropped cited identifier or conflicting change to this consumer was found.

The pinned libraries are Mathlib `9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52` and Tau Ceti `f98bd9c3c208db35fc8f57a4d28b8c152fb83008`. The following declarations were opened at those pins; file paths are relative to the respective library repositories. Short declaration names in the table are under the namespace stated by the cited file.

| pinned file and line | declaration | content checked |
|---|---|---|
| `Mathlib/AlgebraicGeometry/Morphisms/Flat.lean`, 42; `Finite.lean`, 42 | `AlgebraicGeometry.Flat`, `AlgebraicGeometry.IsFinite` | Affine ring-map flatness; finite includes affineness, not flatness. |
| `Mathlib/AlgebraicGeometry/Morphisms/FlatRank.lean`, 89 | `Scheme.Hom.finrank` | Pointwise rank, used under finite-flat hypotheses. |
| `Mathlib/AlgebraicGeometry/Morphisms/UniversallyInjective.lean`, 48, 60 | `UniversallyInjective`, `universallyInjective_eq_diagonal` | Universal injectivity and the diagonal criterion, without a hidden finite-type assumption. |
| `Mathlib/AlgebraicGeometry/Sites/EtalePoint.lean`, 64, 124 | `Scheme.pointSmallEtale`, `Scheme.isConservative_pointSmallEtale` | Separably closed fields and a family meeting every scheme point; algebraic closures qualify. |
| `Mathlib/CategoryTheory/Sites/Point/Skyscraper.lean`, 222 | `Point.skyscraperSheafAdjunction` | Point fibre/right-adjoint input to Godement, not the complete étale construction. |
| `Mathlib/CategoryTheory/Sites/SheafCohomology/Basic.lean`, 60 | `CategoryTheory.Sheaf.H` | Ext from the constant integer sheaf, with sheafification/Ext instances. |
| `Mathlib/Algebra/Category/ModuleCat/Sheaf/Generators.lean`, 46 | `SheafOfModules.GeneratingSections` | Epi of sheaves; not a claim that the chosen sections span H⁰. |
| `Mathlib/AlgebraicGeometry/Modules/Sheaf.lean`, 168, 185 | `Scheme.Modules.pushforward`, `pullback` | Native module functors used in the seven added signatures. |
| `Mathlib/LinearAlgebra/Matrix/Kronecker.lean`, 273; `Rank.lean`, 132 | `Matrix.kronecker`, `Matrix.rank` | Product-index matrix and naturalized image rank; finite indices avoid infinite-cardinal truncation. |
| `TauCeti/AlgebraicGeometry/LineBundle/Basic.lean`, 170 | `InvertibleSheaf` | Full subcategory of invertible module sheaves, not normalized germs. |
| `TauCeti/AlgebraicGeometry/LineBundle/Ample.lean`, 140 | `LineBundleClass.IsAmple` | Quasi-compactness and affine nonvanishing opens from positive powers; no properness hidden. |
| `TauCeti/AlgebraicGeometry/LineBundle/Power.lean`, 319; `Pullback.lean`, 214 | `InvertibleSheaf.tensorZPow`, `pullback` | Integer powers and functorial pullback of invertible sheaves. |
| `TauCeti/AlgebraicGeometry/VectorBundle/FiniteLocallyFree.lean`, 80; `Dual/Basic.lean`, 68 | `Scheme.Modules.isFiniteLocallyFree`, `FiniteLocallyFreeSheaf.dual` | Local freeness plus finite presentation; dual is internal Hom into O. |
| `TauCeti/AlgebraicGeometry/Cohomology/Basic.lean`, 73 | `Scheme.Modules.Cohomology` | Zariski sheaf cohomology after forgetting module structure. |
| `TauCeti/AlgebraicGeometry/Cohomology/Ample.lean`, 75 | `InvertibleSheaf.eventually_subsingleton_cohomology_tensor_tensorPow_of_isAmple` | Serre vanishing for the individual coherent module, not a uniform rank-independent operation bound. |
| `TauCeti/AlgebraicGeometry/Cohomology/FiniteCover.lean`, 100 | `Scheme.Modules.subsingleton_cohomology_of_isAffineOpen_of_card_le` | Finite affine-cover cohomological bound with the stated separatedness input. |
| `TauCeti/AlgebraicGeometry/Cohomology/PushforwardAcyclic/Affine.lean`, 41, 113 | `Scheme.Hom.cohomologyPushforwardIsoOfIsAffineHom`, `eulerCharBelow_pushforward_of_isAffineHom` | Affine quasi-coherent comparison; Euler equality uses compatible field structure. |
| `TauCeti/AlgebraicGeometry/Modules/Quasicoherent/Pushforward/BaseChange.lean`, 147 | `Scheme.Modules.isIso_pushforwardBaseChange_app_of_isAffineHom` | Arbitrary affine base change of quasi-coherent direct images. |
| `TauCeti/AlgebraicGeometry/VectorBundle/ProjectionFormula.lean`, 187 | `Scheme.Hom.pushforwardTensorPullbackIso` | Finite locally free coefficient, arbitrary scheme morphism; the distinction in R01. |
| `TauCeti/AlgebraicGeometry/VectorBundle/Pushforward.lean`, 236, 517 | `Scheme.Modules.isFiniteLocallyFree_pushforward`, `FiniteLocallyFreeSheaf.rank_pushforward_unit_apply` | Finite flat locally finitely presented push and rank of the pushed unit. |
| `TauCeti/AlgebraicGeometry/IdealSheaf/MulSequence.lean`, 213 | `Scheme.IdealSheafData.shortExact_mulSequence` | Multiplicative ideal sequence consumed by the divisor unit. |
| `TauCeti/AlgebraicGeometry/EffectiveCartierDivisor/Cohomology.lean`, 131, 282 | `FiniteLocallyFreeSheaf.eulerCharBelow_pullback_subschemeι_mul` and its line-bundle specialization | Ambient-bundle divisor Euler formulas; the arbitrary thickening/nilpotent filtration target is additional. |
| `TauCeti/AlgebraicGeometry/Sites/Etale/GeometricPoint.lean`, 199 | `Scheme.GeometricPoint.ofPoint` | Uses the separable closure of the residue field, as the small point-system comparison says. |
| `TauCeti/RingTheory/Henselian/Strict.lean`, 99 | `TauCeti.IsStrictlyHenselianLocalRing` | Henselian local ring plus separably closed residue field. |
| `TauCeti/CategoryTheory/Abelian/FunctorialResolution.lean`, 128, 225 | `CategoryTheory.NatTrans.resolution`, `quasiIso_toResolution_app` | Abstract resolution and augmentation, still requiring the geometric Godement functor. |
| `TauCeti/Topology/Sheaves/Godement/Basic.lean`, 437 | `TauCeti.Topology.godementResolution` | Sheaves on a topological space; it does not construct the small étale cochain rings. |
| `TauCeti/Algebra/CrossedProduct/Comparison.lean`, 274 | `TauCeti.brauerCohomologyEquiv` | Field Brauer group as continuous H² with separable-closure units. |
| `TauCeti/LinearAlgebra/Matrix/Rank.lean`, 330 | `Matrix.rank_le_iff_forall_det_submatrix_eq_zero` | Finite rows/columns over a field and minors of size p+1. |

**Elaboration, binders and padding.** `lake env lean` on `packages/RankGapsOnThickCrosses/Suggested.lean`, from the pinned content project, exited 0 without warnings. The file has no declarations: the three overview headlines (bridge, threshold, regular alphabets), plus the barrier, are named in its module docstring with their missing carriers. The absent Godement ring construction, cochain bundles/levels, and weighted gerbe modules are substantial constructions; native matrices or a free predicate would not substitute for them. The generic site's cohomology and topological Godement API do not already construct these carriers. No statable consumer headline was found missing.

The AMAG addition was appended to a copy of that supplier's actual `Suggested.lean`, with its imports in the header. It elaborated with only `sorry` warnings: five existing supplier theorems and the five added theorems. All seven added declarations were also printed with `#check @name`; the properness, Noetherian base, ampleness, finite-local-freeness and positive scale hypotheses remained in their types. The constant in pullback precedes the varying map and scale, whereas the push constant may depend on the fixed map; the iterate constant precedes n. The two definitions have real bodies and agree with the prose. No binder or generality change was needed.

Each of the five added sorried theorems was probed on the integrated copy with `simp`, `rfl` and `infer_instance`, using `fail_if_success solve` to check that none closed the goal. The probe elaborated. The exact-lemma comparison at the pins found Serre existence, finite push, duality and affine cohomology, but none supplying these uniform generation/tensor/pullback/push/iterate conclusions; no one-lemma proof or padding was identified. The consumer has zero sorried theorems to probe. All seven added names occur in their supplier unit, and the consumer's other backticked names resolve to libraries, source declarations, or mathematical notation. No borrowed fully qualified declaration name was found.

Downstream use: bridge, 8 clauses: noetherian X and invertible n → §2.7; cocycle and unit roots → §§2.1–2.2 and SSF addition 2.27; local primitives → §2.7(i); band and class → AMAG §§4.2 and 4.20; constant rank and weight → §2.7(ii) and HRPO §2.6a; tensor/dual/push → §§2.3, 2.5 and HRPO addition 2.30; generic restriction → §2.2; Brauer comparison → SSF §2.15 and `TauCeti.brauerCohomologyEquiv`. The missing native carriers are listed in the consumer docstring.

Downstream use: threshold/barrier, 7 clauses: proper integral Cohen–Macaulay X and integral Cohen–Macaulay D → §5.1; dual-sided uniform bounds → AMAG addition 1.8; opposite charges and same-index tensor equality → §5.1; nonzero thin sections → §5.1; negative vanishing and divisor layers → AMAG addition 1.9 and SSF addition 2.28; generic rank one → §5.1 and the pinned minor criterion; eventual no-sections alternative → §5.2. The cochain-bundle carrier is absent at the pins and named in the docstring.

Downstream use: regular alphabets, 7 clauses: perfect-field board → §§1.2–1.4; level and weights → §2.8; arbitrary finite-range alphabet → §4.1; exponent before thickness and gauge → §4.1; n²-fold row → §4.1; transported badness → §2.8(ii)–(iii); shore and balanced-loom bound n³−c → §§2.9, 3.3, 4.2. The definitions and quantifier order are supplied, with no numerical stand-in in Lean.

The three downstream statements cannot be written against the pins without the missing constructions, so no artificial scratch headline was introduced. The independently statable foundational regularity theorems were tested in the integrated supplier file instead.

**Filed specification.** Seven numbered sections of board issue 40650, their Needs, routes and statuses, and the standing conventions were compared. Earlier mathematical corrections remain in force; restored source statuses do not imply that the external proof has been imported into Tau Ceti.

| filed section | package location | comparison |
|---|---|---|
| 1 | §§1.1–1.5 | Native formulation plus the restored normalized presentation and comparison; corrected Frobenius degree, finite-data descent and positive-exponent conditions retained; status carried. |
| 2 | §§2.1–2.10; SSF 0.32, 2.26–2.27; HRPO 2.30 | Cochain operations, ranks, weights, bridge, roots and looms carried; inertia sign resolved through the cited convention. General affine projection formula NOT CARRIED: absent from the accepted design and the package, R01. |
| 3 | §§3.1–3.3; AMAG 1.8; SSF 0.33, 2.28 | Uniform bounds, trades, motions and their statuses carried; repaired vector-bundle iterate proof retained. |
| 4 | §§4.1–4.2 | Alphabet quantifiers, balanced-loom bound and T2/proved status carried. |
| 5 | §§5.1–5.2; AMAG 1.9; SSF 2.28 | Threshold and barrier carried with their different T2/T1 statuses and the source's RankOne class/instance distinction. |
| 6 | §§6.1–6.4; AMAG 1.10; SSF 0.34 | Supply, vacuum, correction and their statuses carried; uniform detection supplied. |
| 7 | §§7.1–7.2; SSF 2.29 | Charged/vacuum data and exact slot/graph comparisons carried; rank-zero and distinct row-zero conventions retained. |

Filed text: 7 sections compared; departures: R01.

**Beyond the filed text.** The native-carrier comparisons, point-system comparison, explicit band-sign computation, arbitrary-charge generic Brauer criterion, general uniform regularity proofs, finite duality, and the expanded negative-control Checks are additional material. Their ownership, hypotheses and mathematical routes were reviewed above. Supplier movement preserves the named general inputs except for R01.

**Wording and arrangement.** The fifteen sampled passages and five further passages (integral direct images, the Godement route, finite duality, regular resolutions and negative vanishing, including their associated Lean formulation where present) were compared with the relevant source text. No copied prose, translated passage, reused table or exercise list was found. Formula and standard-hypothesis coincidences were distinguished from expression. The added Lean declarations are native formulations with different names and carriers from the external development. The source file organization and the manuscript's contents, printed p.7, were compared with the layers: the manuscript runs from rank tests through cross matrices, estimates, opposite charges and Frobenius graphs, whereas this roadmap starts from boards/cochains, imports general foundations and separates motions, alphabets, obstruction, evaluation and comparisons. Dependencies force the cochain-to-bound-to-motion-to-alphabet chain and threshold-before-barrier; there is no one-to-one reproduction of source chapters.

Source independence: 20 passages compared using 5 sources; no copied expression found. Largest share OAI26lib, 28 of 39 source appearances in the README's numbered-section Locator paragraphs (28 OAI26lib, 10 OAI26TCD, 1 LIE08). Source file arrangement and OAI26TCD's contents were read: independent mathematical organization.

Research link: OpenAI (2026), OAI26lib, develops regular alphabets, the threshold and vacuum comparisons for its function-field argument; OAI26TCD §§3–6 gives the related two-curve constructions in its Tate-conjecture argument. Lieblich (2008) connects the bridge's weighted modules to Brauer and period-index theory. This rests on the source passages read.

Scope: in scope by a maintainers' decision — Decision 1 (“Roadmaps whose headline targets and central notions”) covers OpenAI/math's unrefereed board, batch, threshold and vacuum development. The field is algebraic geometry; native schemes and cohomology provide the lowest rung. The bridge connects with Lieblich, Compositio Mathematica 144 (2008), whose venue was checked in the preceding review.

## Not verifiable

- The external OAI26lib development was read as text, not compiled or audited axiom by axiom. Its inspected closed proof terms substantiate the source-status statements, not native Tau Ceti proofs.
- The published LIE08 text was not compared with arXiv v4. The package explicitly uses the latter's numbering. No missing-source request remains outstanding.
- Object searches cannot certify the absence of every mathematically equivalent formulation throughout the repositories. The ownership conclusion is confined to the searched objects, the reopened providers and the listed closest scopes.

Automatic checks set aside as false positives: the three “only an open revision defines” interpretations for SSF §§0.32–0.34 refer to this package's own additions and are collisions covered by C01. The five unresolved addition citations (SSF §§2.26–2.29 and HRPO §2.30) resolve in the supplied units. The earlier signature-extraction error mentioning `sheaf` does not reproduce: the actual consumer file elaborates successfully.

## Source issues

- **Misprint** in Nit05 at Lemma 2.1(c), proof, printed p.11: the source says spaces of global sections are generated by their global sections; it should be the twisted sheaves are globally generated; affects the proof.

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "codex", "head": "be7bc8e926799d1470b346c19f9ffbc4bb3c9bfc", "job": "REV-PKG-RankGapsOnThickCrosses~3", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-4"} -->
