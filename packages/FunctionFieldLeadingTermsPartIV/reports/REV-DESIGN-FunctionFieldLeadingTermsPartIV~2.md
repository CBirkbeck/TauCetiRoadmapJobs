<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48372#issuecomment-8148119123 -->
Review (codex) of 6672818

Verdict: accepted

**Source independence:** 22 passages compared with 3 readable sources, with no copied nonmathematical passage found; largest share OAI26lib, 20 of 25 keyed locator groups before the bibliography (including the assembly locator in the conventions; OAI26TCD 2, MilneADT 1, KT03 2). Source module headings/imports and the manuscript's contents were compared: the organisation is independent. KT03's wording could not be tested.

**Research link:** The function-field Birch–Swinnerton-Dyer formula and its relation to Tate's divisor conjecture are explicit in OpenAI (2026), OAI26TCD Theorem 1.2 and §13. Milne (2006), III Corollary 9.7, gives the Jacobian finiteness/rank/formula equivalence; Kato–Trihan (2003) supplies the conditional theorem named by that manuscript and this design.

**Scope:** in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions”, covers the OpenAI collection's formal BSD, sign and comparison statements despite its unrefereed status. The field is arithmetic geometry. OAI26TCD records Kato–Trihan in Inventiones Mathematicae 153 (2003); MilneADT supplies classical context. Native schemes, polynomial analysis and sheaf cohomology provide the lowest interfaces. No personal-author match was established.

**Summary.** The four previous findings and the previous small correction are repaired. The analytic identities, Frobenius normalisations and leading-term comparisons survive the tests below, and the design retains the filed conditional statements beside its additional general forms. There is one small correction about the direction of a comparison isomorphism and no format note; neither the verdict nor the source's recorded formalisation status claims an elaboration in this lane.

## C01 — The Zariski comparison uses the inverse of the Godement isomorphism.

An implementer reading the composition in §5.12(h), lines 1031–1033 of `packages/FunctionFieldLeadingTermsPartIV/design/README.md`, needs its direction specified. At the pin, `TauCeti.Topology.rightDerivedΓIsoGodement`, in `TauCeti/Topology/Sheaves/Cohomology/Godement/Basic.lean:48`, goes from derived global sections to Godement cohomology. `TauCeti.Topology.moduleCohomologyForgetComparison`, in `TauCeti/Topology/Sheaves/Cohomology/Forget.lean:176`, goes from the underlying abelian group of derived global sections to `Sheaf.H`. They have a common source. Replace “rightDerivedΓIsoGodement … composed with” by “the inverse of rightDerivedΓIsoGodement, after forgetting the module structure, followed by”. This clarifies the existing isomorphism without changing the comparison theorem. On the one-point space with coefficient module `𝔽₂`, the resulting degree-zero composite is the identity of the two-element additive group; both positive-degree groups are zero.

## Verified sound

The review covered the five layers, all 49 targets of `design/plan.json`, both planned supplier additions and all fifteen sampled headings. The README, plan, manifest and filed text were left unchanged. No route restricted to good reduction replaces the general statement: the local factors cover bad places, the torus is followed by transfer over every base, and the one-primary class allows `ℓ = p`. No second copy of a roadmap on main, computational algorithm, machine path, copied nonmathematical passage, sorry-defined data or `set_option` was found in the reviewed design.

The pinned revisions were read from `lake-manifest.json`: Mathlib `9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52`, Tau Ceti `f98bd9c3c208db35fc8f57a4d28b8c152fb83008`. Elaboration: **not available (this lane does not elaborate)**. No `Suggested.lean` is submitted at this design stage; consequently there is no build, elaborated-binder check or one-tactic probe to report. No acceptance of a future Lean file is implied.

The preceding review's computed rows were used only for unchanged statements. The sampled statements, repaired passages and new degree-zero Check were read and tested again. There are no maintainer notes to adjudicate.

Previous remarks, checked individually:

| previous remark | repaired passage in the design README | result and evidence |
|---|---|---|
| F01, source-to-statement comparison | §5.12(c), lines 960–978: “The formal library's `Ш` is carried to the same group”, with source `Ш_God(A/K)`, target `Ш(A/K; R_A)`, coefficient and pullback compatibility, and the universe lift; §5.12(h), lines 1025–1035: “The formal library's cohomology of `Lie N` gives the same numbers.” | Repaired at the filed T2 level. The native comparisons remain, and the source comparisons are now targets rather than an exclusion in the conventions. The source's `big`, `sh`, `sec`, `isoH` and `shaEquiv`, and the Zariski `zar`/`isoZar`, were opened. The identification of the represented sheaf uses the specified families of section germs, not merely abstract isomorphisms of stalk groups. Addition 2 provides the planned naturality. C01 makes the direction of the native Zariski composite explicit. |
| F02, dimension-zero estimate | §3.6 Check, lines 583–584: “the error … vanishes, and the estimate of (a) reads `0 ≤ 1/#k`” | Repaired. Over `𝔽₂`, the error is `0`, the bound `1/2`. The corresponding plan test also retains the nonzero bound. |
| F03, missing degree multiplicity | §2.3 Check, lines 407–414: the omitted multiplicity gives the degree-th root of the correct factor; the two displayed values are `64/81` and `8/9`. | Repaired. The assertion is about the elliptic example, whose polynomial has degree two. Both factors are rational in the trace-zero degree-two example; only the first is correct. The plan no longer claims nonrationality. |
| F04, named assembly correspondences | §5.14, lines 1111–1151, restores the individual classes, including “Crystal.AS”, “Syn.Cartier”, “PulseTheory”, “RestrictedV”, “WeakUniversality”, “Syn.Comparison” and “TailPackage”, their owners, and the full twenty-two-term surface list. | Repaired. The corresponding `.functionBSD` terms occur in the assembly source, including the definition `Crystal.Theory.functionBSD`. The ownership references are provenance, explicitly excluded from the prerequisite graph. |
| C01, Milne comparison | §1.2, lines 286–289: “the vanishing of `L` at `1` to order equal to the rank of `A(K)`” | Repaired. MilneADT III Corollary 9.7(ii), printed p. 298, has precisely the rank equality; the surface and local index-one hypotheses before Proposition 9.6 are retained. |

The repaired patterns were sought elsewhere: no second assertion that a zero error forces a zero bound; no remaining nonrationality claim from the omitted degree multiplicity; no remaining denial of the source-object comparisons; and no replacement of the assembly's named classes by an unnamed count. The final statuses still distinguish native targets, conditional deductions, outlines and closed terms in the separate source development.

The adversarial computations use total division, so `0/0 = 0`; the cardinality of the zero group is one. They are tests of the statements, not proofs of the general theorems. Grouped rows cover clauses with the same test object.

| statement | instances tried | values computed on the two sides | result | change |
|---|---|---|---|---|
| 1.1(a), shift | `q=4`, polynomial `X`, `s=0,1`; zero denominator | values `4,1`, matching `4^(1−s)`; quotient with denominator zero is `0` | convention consistent | none |
| 1.1(b), continuation | all local polynomials `1`; proposed quotients `1/1`, `0/1` | Euler product `1`; proposed values `1,0` | zero candidate fails both equality and nonvanishing | none |
| 1.1(c), leading term | `L(s)=s−1`, and its square | limits at orders `1,0` are `1,0`; square has order `2` and coefficient `1` | excludes a zero leading coefficient and tests addition of orders | none |
| 1.1(d), finite cohomology | `O`, `O(−2)` on `ℙ¹` | `(h⁰,h¹)=(1,0),(0,1)`; higher dimensions zero | Euler characteristics `1,−1` both allowed | none |
| 1.1(e), rank/local factors | zero variety; infinite free module as a rank-function control | local polynomial `1`, rank `0`; infinite rank also gives total `finrank=0` | the separate finite-generation field is necessary | none |
| 1.1(f), regulator | rank zero; rank one with `h(x,y)=2`, `p=2`, `deg B=2` | empty determinant `1`; `2 log 2` versus wrong `4 log 2` | base-characteristic normalisation distinguished | none |
| 1.1(g), formula | constant elliptic curve over `𝔽₂(T)`, trace `1` | `#E(𝔽₂)=2`, `χ=1`, Sha order `1`, regulator `1`; formula `2/4=1/2`, complete `L(1)=1/2` | agreement | none |
| 1.1(h), heights | rank-one pairing and change of sign of a basis | determinants `2,−2`, absolute values `2,2`; zero pair has regulator `1` | bases do not change the regulator | none |
| 1.1(i), finiteness | zero model; constant two-component group as control | Lie cohomology zero and `c_v=1`; control has `c_v=2` at infinitely many places | eventual-one condition is substantive | none |
| 1.1(j), ten fields | zero abelian variety | rank `0`, Sha/torsion orders `1`, local factors/product/formula `1` | no `0/0` in the claimed instance | none |
| 1.1(k), coverage | point, `𝔾_m`, constant `S₃` | point has one component and dimension zero; `S₃` has six geometric components; `𝔾_m` is nonproper | wider false models fail the actual hypotheses | none |
| 1.1(l), internal statement | zero variety and the two line bundles above | claim coefficient `1`; line cohomology dimensions `(1,0),(0,1)` | the line clause has content beyond the zero bundle | none |
| 1.2, primary class | zero Sha, `p=2`, `ℓ=2,3` | both primary groups have order `1`; conclusion coefficient `1` | characteristic prime is included | none |
| 2.3(a), counts | empty scheme; dual-number point over `𝔽₂`; `𝔸¹`, `𝔾_m` over `𝔽₄` | counts `0,1,4,3`; for the open immersion difference `4−3=1=4⁰` | empty and nonreduced inputs need no reducedness restriction | none |
| 2.3(b), point multiplicity | degree-two place, extension degrees `1,2,3,4` | embedding counts `0,2,0,2`, agreeing with divisibility by two | degree factor verified | none |
| 2.3(c),(d), Euler convention | constant elliptic curve, `p=2`, trace `1`, powers `n=1,2` | trace sums `1/2,−9/4`; ghosts of `(1−X/2+X²/2)/(1−X+2X²)` also `1/2,−9/4` | matches arithmetic reciprocal roots | none |
| 2.3(c), repaired Check | `y²+y=x³/𝔽₂`, place `T²+T+1`, `z=1/2` | correct factor `(1+z²/2)⁻²=64/81`; degree-omitted factor `(1+z²/2)⁻¹=8/9` | both rational; they differ | none |
| 2.4(a), logarithm | `F=1/(1−X)`, `z=1/2` | ghosts `1` for `n>0`; sum `log 2`; `exp(log 2)=2=F(1/2)`; zeroth term `0` | starting index and sign agree | none |
| 2.4(b), total quotient | numerator and denominator `1−2X`, `x=1/2` | all ghosts `0`; quotient `0`; cross-multiplied identity `0·1=0` | nonnegativity, not strict pointwise positivity, is correct | none |
| 2.4(c), signed order | `1−X` and its inverse | leads `(1,1)`, `(−1,1)`; both normalised functions equal `1` off `1` | negative orders handled | none |
| 2.4(d), bounded ghosts | `1+X`; control `1−2X` | first ghosts `1,−1,1,…`, lead coefficient `2`; control ghosts `−2^n`, coefficient `−1` | boundedness excludes the negative coefficient | none |
| 2.4(e), removed factor | `F=1−2X`, `G=1/F` | ghost sum `0`, but `G(1)=−1` and lead of `F` is `−1` | hypothesis `G(1)>0` excludes the false conclusion | none |
| 2.5, germ | empty index set; candidates `1`, `1+X` | product `1`; at `z=1/2`, candidate values `1,3/2` | fraction is tied to the product | none |
| 2.5(a), rotation | `d=1,2`, `Q=1+X+X²`; also `𝔽₃`, `d=2`, `z=1` | for `d=2`, both sides `2+2z²`; over `𝔽₃` both `1`; `d=1` leaves `Q` | domain version and positive degree checked | none |
| 2.5(b),(d), contraction | single degree-two factor `1−X`, `F=1/(1−X²)`, `z=1/2` | contracted evaluation `4/3=F(z)`; uncontracted evaluation at `z²` is `16/15` | contraction is essential | none |
| 2.5(c),(d), leading scale | `F=1−X²`, `p=2`, `e=2` | lead before contraction `(1,2)`, after `(1,1)`; analytic coefficient `log 4=2 log 2` | both normalisations agree; `4 log 2` is wrong | none |
| 3.6(a), product estimate | two roots `1/2,1/2` | product `1/4`, linear approximation `0`; error `1/4≤9/4` | induction estimate passes | none |
| 3.6(a), elliptic fibre | `p=2`, trace `1`, `#E=2` | `#E/2=1`, `1−tr(E)=1/2`; error `1/2≤9/2` | reciprocal trace convention checked | none |
| 3.6(a), repaired zero case | `d=0`, `k=𝔽₂` | error `0`; bound `1/2` | repaired text is exact | none |
| 3.6(b),(c), total space | same constant curve over `𝔾_m(𝔽₂)`; empty base | torus count divided by `2` is `1`; main term `1/2`; error `1/2≤9`; empty base gives `0=0` | sum over fibres and finite-base generalisation agree | none |
| 3.7(a),(b), correction | elliptic curve with `p=2`, trace `1`, `n=1,2` | `L=1−X+2X²`, `L(1)=2`; ghosts `−1,3`; arithmetic traces `1/2,−3/4`, so `−2^n·tr=−1,3` | Tate twist and minus sign checked | none |
| 3.7, zero Picard variety | point and `ℙ¹` | `H¹=0`, polynomial `1`, ghosts `0`, value at `1` equals `1` | no spurious correction factor | none |
| 3.8(a), arithmetic field | `ℙ¹/𝔽₂` | trace `1+1/2=3/2=#ℙ¹(𝔽₂)/2`; geometric trace `3` | inverse Frobenius required | none |
| 3.8(a),(d), semilinear field | point; `ℙ¹` with inverse-square field map | point count/trace `1`; linearised map on `ℙ¹` is square Frobenius, count/trace `3=1+2` | semilinear fixed-point convention consistent | none |
| 3.8(b),(c), two terms | `ℙ¹×ℙ¹`, `q=2,4`, `d=1` | normalised counts `9/2,25/4`; main terms `2,4`; differences `5/2,9/4≤3` | bound independent of extension degree | none |
| 3.8(b), curve | elliptic curve above, `q=2,4` | counts `2,8`; `q+gh_n(L)=1,7`; differences `1,1=dim H²` | degree-one subtraction agrees | none |
| 3.9(a),(c), open variety | `𝔾_m⊂ℙ¹`, `q=2,4` | counts `1,3`; main terms `2,4`; absolute differences `1,1` | boundary contributes bounded error | none |
| 3.9(b), corrected ghosts | constant elliptic scheme, `p=2`, trace `1`, `n=1,2` | torus ghosts `1/2,−9/4`, correcting ghosts `−1,3`; sums `−1/2,3/4`, each bounded by `2`; torus lead `1/2` | positive-factor argument has correct sign | none |
| 4.10(a)–(d), cohomology and regulator | `O(−2)` on `ℙ¹`; rank one, pairing `2` | `χ=−1`, higher cohomology zero; rational regulator `2`, real regulator `2 log p` | finiteness and scale agree | none |
| 4.10(e)–(h), restoring ends | constant trace-zero elliptic curve over `𝔽₂(T)`, `N₀=3` | each end factor `3/2`; `u=9/4`; incomplete lead `1/2`; complete lead `(1/2)/(9/4)=2/9`, formula `2/3²=2/9` | tests a case where omitting ends changes the answer | none |
| 4.10(i),(j), complete claim | zero variety | `u=1`, height/regulator `0,1`, Sha/torsion orders `1`; both coefficients `1` | supplied classes give the same ten fields | none |
| 4.11, internal deduction | `A=0`, `p=2`, choose `ℓ=3` | chosen primary order `1`, claim coefficient `1`; line tests above give `χ=±1` | quantifiers match minimal finiteness | none |
| 5.12(c), degree-zero transport | constant `ℤ` on `Spec 𝔽₂`; two geometric-point indices | sections and `H⁰` are `ℤ`; compatible pair is `(m,m)`; first Godement term admits `(0,1)` | first term alone is not cohomology; germ compatibility matters | none |
| 5.12(d),(e), degrees/heights | `O(1)` over `ℙ¹_𝔽₄`, rank-one pairing `2` | absolute degree `2`, real degree `2 log 2=log 4`; regulator `2 log 2` | uses `log p`, not `log q` twice | none |
| 5.12(f), order | `1−2^(1−s)` | quotient by `s−1` tends to `log 2≠0`; meromorphic order `1` | Leading upgrades to the required order | none |
| 5.12(g),(h), components and Lie | zero model; nonsplit multiplicative `I₅` | zero Lie cohomology has cardinal `1=2⁰`; `I₅` fixed geometric components `1`, while component orbits number `3` | rational component count and cohomology cardinality preserved | C01 clarifies map direction |
| 5.12(i),(j), assembled fields | constant trace-zero elliptic curve | common Sha order `1`, torsion orders `3`, `χ=1`, regulator `1`; each formula gives `2/9` | packages and comparisons preserve the value | none |
| 5.13, headline application | same constant curve; zero variety | coefficients `2/9` and `1` on both sides of comparison | native headline agrees with its supplier | none |
| 5.14, assembly provenance | restored source terms and surface list | twenty-two distinct listed surface terms versus twenty-two in the filing; `Crystal.Theory` is a definition in both | source-code provenance verified, not a numerical theorem | none |
| 5.15, published route | constant trace-zero elliptic curve, `ℓ=2,3` | both primary groups order `1`; resulting rank `0` and coefficient `2/9` | agrees with torus calculation and native supplier statement | none |
| Addition 1 | `ℙ¹/𝔽₂`, including extension of the algebraic closure | traces `1,1/2`; sum `3/2=3/2`; squared degree-two eigenvalue norm `1/4=2⁻²` | arithmetic trace and weight agree | none |
| Addition 2 | one-point Zariski space, coefficients `𝔽₂`; identity pullback | degree-zero maps both identity on two elements; positive-degree groups zero; identity square sends `0,1` to `0,1` on both routes | normalisation compatible; general naturality has the universal-δ-functor route | none |

The hypotheses exclude `q=1`, zero coefficient fields, characteristic-prime Kummer coefficients, nonproper inputs to purity, and zero contraction index. The analytic continuation argument explicitly uses nonzero denominators on a right half-plane and a punctured neighbourhood, not cancellation at a totalised pole. The comparison retains the universal quantifiers over heights, regulators, models and continuations; it does not choose data satisfying its own conclusion.

Sampled source verification follows. All OAI26lib references below are to the recorded commit `25d68c071b4859f800ddbe07a3d51f37830104d2`. Names identify declarations in the named source modules; extraction lines are supplementary report evidence, not proposed roadmap locators.

| sampled heading | source opened at its locator | outcome |
|---|---|---|
| 1.1 The predicates of the internal statement | `FunctionFieldBSD/BirchSwinnertonDyer.lean`, `atShift` through `TheoremA`, OAI26lib lines 26–126 | ten fields, total cardinalities, regulator normalisation and quantifiers agree; native carriers and comparisons are explicitly distinguished |
| 1.2 The one-primary class | `LFunctions/KatoTrihan.lean`, `KatoTrihan`; MilneADT III Proposition 9.6 and Corollary 9.7, pp. 297–298, lines 10655–10682 | characteristic prime allowed; Milne's local index-one and rank-equality clauses retained; KT03 limitation below |
| 2.3 Point counts and incomplete product | `LFunctions/Count.lean`, `bound`, `open_bound` (101–104, 129–134); `Closed.lean`, `closedEquiv`; `Euler.lean`, `incomplete` (218–225) | finite-type/qc hypotheses, residue multiplicity and `FFPoly.Available` agree |
| 2.4 Ghost components and positivity | `LFunctions/Analytic.lean`, `eventually_hasSum_log`, `exp_sum_eq`, positivity and lead declarations (45–153) | cross-multiplied identity and nonnegative total quotient agree; general lead-limit field assumptions checked |
| 2.5 Continuation and leading term | `LFunctions/Continue.lean`, `Germ`, `rotation`, `descend`, `shift`, `Germ.continuation`, `unique`, `Germ.leading` (137–175 for the last two conclusions) | contracts numerator and denominator by the constant-field degree; coefficient uses `log p` |
| 3.6 Point counts on the torus | `LFunctions/Sign.lean`, `product_estimate`, `fiber_estimate`, `total_estimate` (41–96) | constants `3^(2d)/q` and `3^(2d)` agree, including `d=0` |
| 3.7 The degree-one correction | `LFunctions/Correction.lean`, `bijective_tate`, `ghost`, `correction` (33–36, 76–80, 106–117); `KummerCohomology/AdicCoord.lean`, `expQ`, `semilinear_expQ`; `PicTate.lean`, `toPicQ`, its pullback and bijectivity results | rational point, Picard hypothesis, invertible prime and twist `q` retained |
| 3.8 Two main terms | `KummerCohomology/Weil.lean`, `semiFixed`, `ArithResults`, `Weil`; `LFunctions/Arith.lean`, `arith_power_lift` (24–36); `MainTerms.lean`, `two_terms` (121–128) | arithmetic/geometric distinction and the separate three Weil fields agree; general finite-field version has the written same proof |
| 3.9 Quasi-projective varieties and sign | `LFunctions/NonProper.lean`, `geom_target`, `smooth_qp` (42–49); `Special.lean`, `GmSign` (25–28); `Sign.lean`, `line_geom` and instance (141–172) | compactification remains conditional on resolution; point-count route is not attributed to the manuscript |
| 4.10 One-primary class from the torus | `LFunctions/BirchSwinnertonDyer.lean`, `finiteCoh`, `polys`, `reg`, `heights`, `unitValue`, `complete`, `good`, `fin`, `scale`, `Results`, `family`, `spread`, `claim`, instance; `LFunctions/KT.lean`, family and transfer classes | all six classes and end-factor division present; theorem form uses the suppliers' native theorems for five classes |
| 4.11 Internal statement | same module, `theoremA`; assembly `TheoremA.functionBSD` | uses minimal primary finiteness and one-primary class, not finiteness as an unstated assumption |
| 5.12 Comparison | `StatementComparison/EtalePullback.lean`, `big`, `sh`, `sec`, `isoH`, `isoH_map`, `isoH_pull`, `isoH_conn` (34–66, 114–129, 187–191); `TateShafarevich.lean`, `shaEquiv` (94–117); `Volume.lean`, `zar`, `isoZar`, `card`, `volume`, `exists_volume` (22–39, 132–155); `BirchSwinnertonDyer.lean`, `formula_eq`, `result`, `for_curve`, `birch` | source sheaf transport and native comparisons are both now stated; T2 outlines retained; C01 concerns only the direction of the native isomorphism |
| 5.13 Headline | `ArithmeticGeometry/FunctionField/BirchSwinnertonDyerTheorem.lean`, closed headline term (17–21) | applies local setup, proper heights and internal theorem as described; does not provide a build in this lane |
| 5.14 Assembly | `Assembly/BirchSwinnertonDyer.lean`, named `.functionBSD` terms; in particular 229–269, 369–394 | restored crystal, syntomic and tail terms found; resolution input remains visible |
| 5.15 Kato–Trihan route | native supplier `DivisorClassesOnSurfacesOverFiniteFields` §10.7(c), with §5.3; KT03 Chapter I main theorem, p. 541, settled uncertified | supplier states the native one-primary implication used here; no claim to have read the paywalled theorem |

OAI26TCD was also opened at Theorem 1.2, printed p. 2; §13.2, pp. 63–65; §13.4, p. 70; and §13.5, pp. 73–74. Its formula, the discussion avoiding use of the leading-coefficient formula, and the positivity by conjugate pairing match the README's limited claims. The printed page headings, rather than PDF page indices, were checked. The manifest records all four works; none was added, renamed or rewritten. KT03 is the only explicitly uncertified source.

Pinned declarations checked by object:

| object | declarations opened at the pins | consequence for ownership/use |
|---|---|---|
| convergence and exponentiation | `HasProd`/`HasSum`, `Mathlib/Topology/Algebra/InfiniteSum/Defs.lean:90`; `HasSum.cexp`, `Mathlib/Analysis/SpecialFunctions/Exp.lean:541` | finite-subset convergence and exponentiation are imported, not a new Euler-product theorem |
| Taylor logarithm and continuation | `Complex.hasSum_taylorSeries_neg_log`, `Mathlib/Analysis/SpecialFunctions/Complex/LogBounds.lean:280`; `Complex.hasSum_taylorSeries_on_ball`, `Mathlib/Analysis/Complex/TaylorSeries.lean:48`; `AnalyticOnNhd.eqOn_of_preconnected_of_eventuallyEq`, `Mathlib/Analysis/Analytic/Uniqueness.lean:224` | provide the analytic inputs, not bounded-ghost positivity itself |
| isolated zeros and order | `AnalyticAt.eventually_eq_zero_or_eventually_ne_zero`, `Mathlib/Analysis/Analytic/IsolatedZeros.lean:112`; `meromorphicOrderAt`, `Mathlib/Analysis/Meromorphic/Order.lean:50` | the nonzero punctured limit in §5.12 is still needed |
| polynomial contraction | `Polynomial.contract`, `coeff_contract`, `Mathlib/Algebra/Polynomial/Expand.lean:186` | coefficient selection; the coefficient identity assumes positive contraction index, as §2.5 does |
| point-count input | `exists_finite_inj_algHom_of_fg`, `Mathlib/RingTheory/NoetherNormalization.lean:295`; `linearIndependent_algHom_toLinearMap`, `Mathlib/LinearAlgebra/LinearIndependent/Lemmas.lean:481` | finite polynomial normalisation and independence of algebra maps; the scheme count is assembled here |
| residue points and embeddings | `Scheme.SpecToEquivOfField`, `Mathlib/AlgebraicGeometry/ResidueField.lean:407`; `FiniteField.natCard_algHom_of_finrank_dvd`, `nonempty_algHom_iff_finrank_dvd`, `Mathlib/FieldTheory/Finite/GaloisField.lean:298` and `:310` | no invented residue-point or finite-field carrier |
| coverage | `isCommMonObj_of_isProper_of_geometricallyIntegral`, `Mathlib/AlgebraicGeometry/Group/Abelian.lean:131`; `AbelianVariety.ofGeometricallyIntegral`, `TauCeti/AlgebraicGeometry/AbelianVariety/Basic.lean:227` | properness and geometric integrality, not a bare group object, are required; projectivity is separately cited |
| total rank, cardinality, product, primary subgroup | `Module.finrank`, `Mathlib/LinearAlgebra/Dimension/Finrank.lean:61`; `Nat.card`, `Mathlib/SetTheory/Cardinal/Finite.lean:42`; `finprod`, `Mathlib/Algebra/BigOperators/Finprod.lean:102`; additive `primaryComponent`, generated from `Mathlib/GroupTheory/Torsion.lean:450` | definitions permit junk values; finiteness and finite support are separate parts of Claim |
| native sheaf cohomology | `Sheaf.H`, `H.equiv₀`, `Mathlib/CategoryTheory/Sites/SheafCohomology/Basic.lean:106`; `Scheme.Modules.Cohomology`, `TauCeti/AlgebraicGeometry/Cohomology/Basic.lean:73` | native cohomology and its degree-zero sections already exist |
| geometric points | `Scheme.isConservative_pointSmallEtale`, `Mathlib/AlgebraicGeometry/Sites/EtalePoint.lean:124` | detects isomorphisms using points covering the base; it does not make arbitrary sheaves with isomorphic stalk groups equal |
| Tate modules | `TauCeti.TateModule`, `TauCeti/Algebra/Module/Torsion/TateModule.lean:137` | compatible torsion families imported for the Picard comparison |
| Godement construction and comparison | `godementResolution`, `TauCeti/Topology/Sheaves/Godement/Basic.lean:437`; `rightDerivedΓIsoGodement`, `TauCeti/Topology/Sheaves/Cohomology/Godement/Basic.lean:48`; `moduleCohomologyForgetComparison`, `TauCeti/Topology/Sheaves/Cohomology/Forget.lean:176` | topological-space construction and coefficient naturality already native; arbitrary scheme-pullback compatibility remains the planned addition |
| formal logarithmic derivative | `PowerSeries` logarithmic-derivative development, `TauCeti/RingTheory/PowerSeries/Derivative.lean:390` | underlying operation already exists; fraction calculus is imported from the preceding parts, not owned anew here |

The duplication audit compared objects, not only proposed names. The review read the scope of the three closest-roadmap lists and searched current roadmap heads for the continuation, ghost-positivity, Frobenius and Godement objects. No second owner of this part's analytic assembly or source-to-statement comparison was found. The base BSD predicate and complete L-function stay with DivisorClassesOnSurfacesOverFiniteFields; this part explicitly recalls those predicates and proves the different analytic and comparison statements. No completed item on main is removed or renumbered by this new design.

Cross-roadmap resolution, at the available heads and board material:

| supplier | sections/content read | use and ownership conclusion |
|---|---|---|
| DivisorClassesOnSurfacesOverFiniteFields, pull request 8015, head a9f7fc6 | README §§4.2, 4.5, 5.3, 10.1–10.2, 10.4, 10.6–10.8; §10.7 at lines 1853–1912; scope at 1963 | owns native BSD, packages, joint and final statement; §10.7(c) supplies the Kato–Trihan route |
| DivisorClassesOnSurfacesOverFiniteFieldsPartII, pull request 8589, head b7db0ce | README §1.2, line 164; §3.8, line 530; scope, line 710 | represents neutral based families; Picard injection and Jacobian retract hypotheses cover §§3.7 and 5.15 |
| DivisorClassesOnSurfacesOverFiniteFieldsPartIII, pull request 8864, head f01f9a3 | README §§1.1–1.3, 5.2(c); §1.2(e), lines 187–190 and qualification at 207–209; scope, line 916 | owns bases and native Sha; expressly does not own the source-site transport, now stated in §5.12 here; minimal finiteness has its named Strong/JR hypotheses |
| NeronModelsAndHeights, pull request 9780, head 9bc9937 | README §§1.1, 2.2–2.3, 3.4; scope, lines 926–980 | owns torus window, models, fixed geometric component count, Lie bundle and volumes; no duplicate construction here |
| NeronModelsAndHeightsPartII | `packages/NeronModelsAndHeightsPartII/design/README.md` §§1.1, 1.6, 2.2, 2.8, 3.3–3.5 (lines 115, 324, 510, 579, 637, 718 for the main interfaces) | local factors include bad reduction; absolute degree and height normalisation agree; native theorem forms used in §§3.7(b), 4.10(j), 5.15 are stated |
| AbelianDualityAndLifting | `packages/AbelianDualityAndLifting/design/README.md` §§1.1, 2.4, lines 130 and 463, with tangent comparison Addition 8 | groups, coverage, duality and Lie/dual-number comparison belong there |
| TransferToTheTorus | `packages/TransferToTheTorus/target.md`, Scope and numbering; its filed §1(a)–(e), assigned §§1.1–1.5 | families, fractions, trace sums, leading value and transfer are assigned to this supplier; final README unavailable, as noted below |
| FunctionFieldLeadingTerms | `packages/FunctionFieldLeadingTerms/target.md`, Scope/Boundaries, and filed §§1–5 | calculus and torus sign predicate belong to Part I; this part proves analytic positivity rather than re-planning that calculus; final README unavailable |
| DeligneWeightsAndPurity | main README §§1.4–1.5 and 4.3, including geometric purity at line 874 | Addition 1 is a general arithmetic-normalisation consequence, with its destination at the end of DWP.4; geometric purity is imported |
| EtaleCohomologyFoundations | main README §§F.2.2, F.3.0, F.3, F.4.2, F.4.5, F.5–F.6, F.10.1–F.10.2b; duality/purity at lines 1922 and 2004 | geometric base change, rational realisation, dimension bound, duality and Frobenius directions support the use for smooth projective schemes and invertible primes |
| SchemeAndStackFoundations | main README §§2.1, 2.5, 2.6, 2.11, lines 4741, 4918, 5004, 5480; Godement cochains in Layer 2 at §2.28 of the RankGapsOnThickCrosses addition, pull request 7685, lines 7088–7164 | native pullback, coherent finiteness and Kummer supplied; the descriptive Godement citation follows the current addition without relying on its previous number; Addition 2 adds full comparison compatibility |
| ResolutionInPositiveCharacteristic | main README §§8.1, 9.4(c), lines 627 and 775; scope, 815 | compactification is conditional on (R₀); the design does not claim general resolution in positive characteristic |
| GL2AutomorphicRepresentationsAndTransfer | main README §§R17.6.3a–b, lines 2974 and 3008 | proper correspondence trace formula and contracting local terms support the semilinear field after composing with Frobenius |
| InverseGaloisAndArithmeticFundamentalGroups; WeilConjectures | main README §IG.0.T3, line 196; WeilConjectures §0.2 | trace formula and closed-point/Frobenius-orbit count are imported |
| SieveMethodsAndPrimePatterns; JacobianChallenge; HeightsRationalPointsAndObstructions | §§5.4; E.2; 0.31, respectively, with the proper-height addition identified through NeronModelsAndHeightsPartII | point-count alternative, projectivity, and the stated boundary between constant-field height theories; no new owner claimed |

Both `gaps` entries name roadmaps already on main and layers they actually have. Addition 1 is for all smooth projective pure-dimensional varieties, not only the torus. Addition 2 is for arbitrary abelian sheaves and morphisms of schemes on the two sites, not only Sha. The README lists both as sections the package will add. The Godement isomorphism and coefficient naturality already present in the pin or in the RankGapsOnThickCrosses addition are acknowledged; the full package with scheme-pullback compatibility is not already supplied by those declarations. Neither planned addition is a missing unit at the design stage, and no supplier file was changed.

The assembly citations were checked as provenance. In particular, the crystals/syntomic Parts I–VII, AbelianDualityOnTori, AbelianDualityAndLiftingPartII and FunctionFieldLeadingTerms Parts II–III are not converted into prerequisites by §5.14. The source-to-native comparisons remain owned here; underlying native objects and generic Godement theory remain with their suppliers. No conflicting open head of this roadmap, dropped cited id or duplicate folder was found in the supplied overlap evidence and the scope comparisons.

Overlap check: read NeronModelsAndHeights, DivisorClassesOnSurfacesOverFiniteFields, DivisorClassesOnSurfacesOverFiniteFieldsPartII, DivisorClassesOnSurfacesOverFiniteFieldsPartIII, TwistedBundlesAndHermitianPencilsPartII, TwistedBundlesAndHermitianPencils, ResolutionInPositiveCharacteristic and TateShafarevichFiniteness; models and volumes belong to NeronModelsAndHeights, native BSD/packages to DivisorClassesOnSurfacesOverFiniteFields, Picard/retracts to its Part II, bases/native Sha/minimal finiteness to its Part III, and conditional compactification to ResolutionInPositiveCharacteristic. The twisted-bundle roadmaps own their surface constructions, and TateShafarevichFiniteness treats number fields; neither shares the analytic targets owned here.

The headline inventory is the Euler product/continuation/leading coefficient (§§2.3–2.5), positive torus lead (§3.9), the one-primary implication and internal statement (§§4.10–4.11, 5.15), and the comparison/headline (§§5.12–5.13). The design's acceptance-test paragraph correctly distinguishes the polynomial/complex analytic statements that can be expressed with simple definitions from the geometric headlines requiring the supplier interfaces. A package must state the former, rather than scalar stand-ins for the latter, and name the latter in its module docstring if still not statable. There is no sorried declaration here to classify as padding. Backticked formulas and source/supplier names in the design are not evidence that an absent acceptance file already declares them.

Downstream use: Euler product and leading continuation, 7 clauses: finite-field base and positive place degrees → DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1; fibre polynomials → NeronModelsAndHeightsPartII §§1.1, 1.6; fraction and `IsL` → TransferToTheTorus §§1.2–1.3; germ equality → 2.3; contraction in the constant-field degree → 2.5(a),(b); independence of chosen continuation → 2.5(c); coefficient `a(log p)^r` → 2.4(c), 2.5(c).

Downstream use: one finite primary part gives the ten-field Claim, 8 clauses: base/abelian variety/Sha → 1.1 and DivisorClassesOnSurfacesOverFiniteFieldsPartIII §§1.1–1.2; arbitrary prime including `p` → 1.2, 5.15(a); Sha finiteness → DivisorClassesOnSurfacesOverFiniteFields §10.7(c); finite generation/dual/heights/regulator → AbelianDualityAndLifting §2.4 and NeronModelsAndHeightsPartII §3.4; models and finiteness → NeronModelsAndHeights §2.2 and 4.10(a); unique local polynomials → NeronModelsAndHeightsPartII §2.2(c); continuation → 5.15(a) reading §10.7(c) through 5.12(f); universal leading formula → 5.12(c)–(h), 5.15(a). The independent torus route is 4.10 under its stated transfer hypothesis.

Downstream use: comparison with the formal headline, 9 clauses: every base/completion → 5.12(a), DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1; every abelian variety → 1.1(k), 5.12(b); source Sha and all restriction data → 5.12(c), Addition 2, DivisorClassesOnSurfacesOverFiniteFields §10.4; heights/regulators/degrees → 5.12(d),(e), NeronModelsAndHeightsPartII §§3.3–3.5; local setup and factors → 5.12(f), NeronModelsAndHeightsPartII §§2.2(g), 2.8; Néron models/component factors → 5.12(g), NeronModelsAndHeights §2.2; source Lie cohomology and volume → 5.12(h), the pinned Godement comparisons and Addition 2; Picard/H¹ packages → 5.12(i), DivisorClassesOnSurfacesOverFiniteFields §§10.1–10.2; nine-field conclusion → 5.12(j), 5.13 and DivisorClassesOnSurfacesOverFiniteFields §§10.7–10.8.

Filed text: 14 sections compared; departures: none.

Source independence: 22 passages compared with 3 readable sources, with no copied nonmathematical passage found; largest share OAI26lib, 20 of 25 keyed locator groups before the bibliography (including the assembly locator in the conventions; OAI26TCD 2, MilneADT 1, KT03 2). Source module headings/imports and the manuscript's contents were compared: the organisation is independent. KT03's wording could not be tested.

The twenty-two comparisons include the fifteen sampled headings, the normalisation convention, the product-regrouping route, the determinant/regulator route, the two repaired numerical Checks, the new degree-zero Check, and the source-comparison exposition. Standard formulas and names were excluded from any inference of copying. The source groups Count/Closed/Euler and Arith/MainTerms/Weil are merged according to the target mathematics; Sign contributes to two different layers. The needs force analytic control before Euler convergence, correction before two-term estimates, estimates before positivity, and continuation plus transfer before Claim. The manuscript's Parts I–III and §§2–14 do not map onto these five layers. No source table, figure or exercise list is reused, and no Lean declaration is submitted that could reproduce an external formalisation's signature.

Research link: The function-field Birch–Swinnerton-Dyer formula and its relation to Tate's divisor conjecture are explicit in OpenAI (2026), OAI26TCD Theorem 1.2 and §13. Milne (2006), III Corollary 9.7, gives the Jacobian finiteness/rank/formula equivalence; Kato–Trihan (2003) supplies the conditional theorem named by that manuscript and this design.

Scope: in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions”, covers the OpenAI collection's formal BSD, sign and comparison statements despite its unrefereed status. The field is arithmetic geometry. OAI26TCD records Kato–Trihan in Inventiones Mathematicae 153 (2003); MilneADT supplies classical context. Native schemes, polynomial analysis and sheaf cohomology provide the lowest interfaces. No personal-author match was established.

## Filed text

The following compares the numbered sections of the filed text, board issue 45413, with the design. Citations follow their owners' present section numbering; conditional originals remain targets when a general theorem was added.

| filed section | design location | disposition |
|---|---|---|
| §1(a)–(l) | 1.1, Conventions, 5.12 | reworded; native predicate recalls cite DivisorClassesOnSurfacesOverFiniteFields §§4.2, 10.4; source cohomology is compared in 5.12 |
| §2 | 1.2 | reworded; class retained, with both routes named; Milne wording corrected as previous C01 requested |
| §3(a)–(c) | 2.3(a)–(c) | reworded; same finite-type and Frobenius hypotheses; 2.3(d) is additional |
| §4(a)–(e) | 2.4(a)–(e) | reworded; total-value convention retained |
| §5(a)–(c) | 2.5(a)–(c) | reworded; 2.5(d) adds general degree-index data |
| §6(a),(b) | 3.6(a),(b) | reworded; 3.6(c) adds finite-base form; corrected: F02 in the added Check |
| §7 | 3.7(a) | reworded; filed class assumptions retained, theorem form added at (b) |
| §8(a),(b) and Addition 1 | 3.8(a),(b), Exact supplier contracts | reworded; general finite-field form (c) and derivation of the Weil class (d) added; supplier addition remains planned |
| §9(a),(b) | 3.9(a),(b) | reworded; resolution retained; (c) is additional |
| §10(a)–(i) | 4.10(a)–(i) | reworded; six-class statement and source status retained; (j) adds the theorem form with only transfer |
| §11 | 4.11 | reworded; one-primary and minimal-finiteness hypotheses retained |
| §12(a)–(j) and Addition 2 | 5.12(a)–(j), Conventions, Exact supplier contracts | corrected: F01; source-to-native Sha and Lie-cohomology bridges restored, alongside native comparisons, with T2 outlines unchanged |
| §13 | 5.13 | cited: DivisorClassesOnSurfacesOverFiniteFields §10.8, and the source's closed headline term; no unconditional native theorem substituted |
| §14 | 5.14 | corrected: F04; named class/owner correspondences and the full surface list restored |

The end goal from the filed “Why it matters” is in the first two Summary sentences: finite Sha and the rank/leading-coefficient formula in DivisorClassesOnSurfacesOverFiniteFields, through the torus input and transfer. The provenance link to that earlier roadmap is not an upward supplier edge. The repaired degree-multiplicity Check was not a filed theorem; its correction changes no filed statement or status.

## Beyond the filed text

The additions are the finite-base point-count estimate, finite-field and abstract degree-index generalisations, theorem forms alongside the filed class-conditional statements, §5.15's direct use of the existing Kato–Trihan supplier, and numerical/degenerate Checks. The native/source bridge is a restoration of the filing, not an additional replacement headline. The two supplier additions themselves were already filed; the design plans their general statements without writing supplier units.

## Not verifiable

- KT03, Chapter I main theorem, printed p. 541, is settled as uncertified. Its text was not read and its wording, exact printed hypotheses and proof were not independently certified. The supplier's statement and the other readable sources were checked. No renewed reference request is made.
- No Lean elaboration, binder inspection by `#check`, one-tactic probe, or build of the external OpenAI development was available or run. Source declarations and their closed applications were read as text.
- TransferToTheTorus and FunctionFieldLeadingTerms have target/filed contracts in the board checkout, including the numbering consumed here, but no current design README or published head was available in the supplied views. Their final interface text cannot be certified beyond those contracts. The review does not infer nonexistence from a failed lookup. The same distinction applies to board-only assembly provenance; it is not an import of those roadmap modules.

Automatic checks set aside as false positives: the section check's “no roadmap has that name” lines for AbelianDualityAndLifting and NeronModelsAndHeightsPartII are contradicted by the board designs read above. The corresponding lines for TransferToTheTorus and FunctionFieldLeadingTerms do not establish absent ownership: their board filings and numbered contracts were read, with the final-README limitation recorded above. Planned additions are assessed as design statements, not refused because their units have not yet been written. No UPWARD, CYCLE, HELD, NO-NEEDS or UNSECTIONED message was set aside.

Dependency-check output:

```text
candidate: FunctionFieldLeadingTermsPartIV is not in the merge order yet; checked as if placed after NeronModelsAndHeightsPartII (the intake inserts it when its design is accepted)
depcheck: 161 roadmaps, 1050 edges, 0 problem(s)
```

Section-check output, split only to keep each quoted block short:

```text
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:247: AbelianDualityAndLifting §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:248: NeronModelsAndHeightsPartII §2.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:248: NeronModelsAndHeightsPartII §3.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:387: NeronModelsAndHeightsPartII §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:388: AbelianDualityAndLifting §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:388: FunctionFieldLeadingTerms §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:388: NeronModelsAndHeightsPartII §1.6: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:388: TransferToTheTorus §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:388: TransferToTheTorus §1.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:454: FunctionFieldLeadingTerms §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:454: FunctionFieldLeadingTerms §1.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:454: TransferToTheTorus §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:510: TransferToTheTorus §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:574: NeronModelsAndHeightsPartII §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:574: NeronModelsAndHeightsPartII §1.6: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:575: AbelianDualityAndLifting §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:623: NeronModelsAndHeightsPartII §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:623: NeronModelsAndHeightsPartII §1.6: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:624: FunctionFieldLeadingTerms §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:624: TransferToTheTorus §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:705: NeronModelsAndHeightsPartII §1.6: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:706: TransferToTheTorus §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:764: AbelianDualityAndLifting §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:764: FunctionFieldLeadingTerms §1.5: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:764: TransferToTheTorus §1.3: no roadmap has that name
```

```text
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:873: NeronModelsAndHeightsPartII §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:873: NeronModelsAndHeightsPartII §1.6: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:873: NeronModelsAndHeightsPartII §2.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:873: NeronModelsAndHeightsPartII §3.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:873: NeronModelsAndHeightsPartII §3.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:874: TransferToTheTorus §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:874: TransferToTheTorus §1.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:874: TransferToTheTorus §1.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:874: TransferToTheTorus §1.5: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:875: AbelianDualityAndLifting §2.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:875: FunctionFieldLeadingTerms §1.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:903: AbelianDualityAndLifting §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:1066: NeronModelsAndHeightsPartII §2.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:1066: NeronModelsAndHeightsPartII §2.8: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:1066: NeronModelsAndHeightsPartII §3.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:1066: NeronModelsAndHeightsPartII §3.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:1066: NeronModelsAndHeightsPartII §3.5: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:1067: AbelianDualityAndLifting §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:1189: NeronModelsAndHeightsPartII §2.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:1189: NeronModelsAndHeightsPartII §3.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:1189: NeronModelsAndHeightsPartII §3.5: no roadmap has that name
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3); DivisorClassesOnSurfacesOverFiniteFields (#8015 at a9f7fc6); NeronModelsAndHeights (#9780 at 9bc9937); DivisorClassesOnSurfacesOverFiniteFieldsPartII (#8589 at b7db0ce)
sections: 46 finding(s) against ce70b86c106c (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Source issues

- none

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "codex", "head": "6672818e2f29e970f38f791a3ae2da079a9a557c", "job": "REV-DESIGN-FunctionFieldLeadingTermsPartIV~2", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-3"} -->
