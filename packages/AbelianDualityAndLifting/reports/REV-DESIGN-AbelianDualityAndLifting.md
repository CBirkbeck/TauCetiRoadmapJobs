<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48149#issuecomment-8136222127 -->
Review (codex) of 2aa1c3b

Verdict: needs_changes

**Source independence:** 19 passages compared with 4 sources; no copied expression found; largest share OAI26lib, 69 of 77 distinct locator groups; module contents and dependency arrangement compared with OAI26lib: independent. SGA7VII's text was not available and is excluded from the wording comparison.

**Research link:** OpenAI (2026), OAI26TCD §13, uses polarizations, Poincaré biextensions and Frobenius/Verschiebung in its function-field arithmetic argument. The README serves the duality and extension inputs to that line of research; Proposition 13.2, Lemma 13.7 and §§13.3.1–13.4.1 substantiate the connection.

**Scope:** in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions are carried,” covers the unrefereed OAI26lib formal statements inspected here. The subject is algebraic geometry; its geometric background includes Grothendieck–Dieudonné, Publ. Math. IHÉS 32 (1967), verified from EGA4-4. The native group, scheme, tangent and cohomology carriers exist at the pins; research use is documented above.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) A pairing on two zero groups need not be zero over a general base.

   The `zeroGroup` test in `packages/AbelianDualityAndLifting/design/plan.json`, line 82, would reject legitimate pairings allowed by the definition. Take `S = ℙ¹_k` and `G = H = S`, the zero group schemes. Then `G ×_S H = S`, so `P = [O_S(1)]` is a pairing, with degree `1`, whereas the zero class has degree `0`. The README already makes the right distinction in its Check of §1.1, lines 270–273: biadditivity forces this class to vanish, but an arbitrary pairing need not vanish.

   Change the plan's test to “every biadditive pairing is zero”; retain `(S, S, 0)` as the dual-pair example. In this instance biadditivity reads `P = P + P`, which forces degree zero and, indeed, `P = 0`. The filed text, §1 of board issue 45396, contains the same false Check: record this as its correction, rather than restoring it to the README.

2. **F02** (P2) The design assigns itself proofs already owned by the pinned library and an earlier roadmap.

   The blanket instruction to prove fourteen statements in §2.3, line 347, and sixteen in §2.4, line 449, together with the ownership claim at lines 896–903, schedules duplicate work. This is not just a shared topic. The flatness assertion at line 352 is exactly `TauCeti.AlgebraicGeometry.AbelianVariety.flat_of_surjective`, in `TauCeti/AlgebraicGeometry/AbelianVariety/FaithfullyFlat.lean`, line 59, with the same arbitrary field and surjective homomorphism. The killed assertion at line 358 follows directly from the stronger rank-annihilation theorem `TauCeti.AlgebraicGeometry.FiniteFlatCommGroupScheme.pow_eq_one_of_finrank`, in `TauCeti/AlgebraicGeometry/GroupScheme/KilledByRank.lean`, line 118. The quasi-inverse at lines 359–360 is supplied by `TauCeti.GroupScheme.factorisationDual`, with its two composition identities at lines 91 and 109 of `TauCeti/AlgebraicGeometry/GroupScheme/Isogeny/FactorisationDual.lean`; over a field an isogeny has positive constant rank. Finally, multiplication by a nonzero integer in §2.4, lines 471–472, is already stated over an arbitrary base in `TauCetiRoadmap/AbelianSchemesAndArithmeticModuli/README.md`, §A3.2, lines 1271–1276. That owner remains at the heads of pull requests 5447, 6719 and 6810; its scope at lines 4798–4805 includes this theory. The design itself lists these suppliers at lines 970–986 and 1019–1023, and calls the library results “cited rather than restated” at lines 934–938.

   Keep the filed clause labels, but carry these clauses as citations of their owners, not new proof obligations in this roadmap or its plan. Limit the ownership sentence to the new comparisons and genuinely more general interfaces. In particular, retain the image theorem with a general separated finite-type group as target: the pinned abelian-variety image theorem has an abelian-variety target, so that extension is real. This repair preserves the filed statements and all their consequences: for example, on an elliptic curve `[2]` still has rank `4`, and its factorisation dual is `[2]`, with both composites `[4]`, using the existing declarations.

3. **F03** (P2) The formal-proof status incorrectly includes the comparison with the supplier's dual homomorphism.

   A reader cannot tell which comparison is already formalized. The status in §1.1, lines 251–252, says that `(c)–(g)` are proved in the collection's Lean development. But the last clause of (e), lines 187–193, identifies the adjoint with the dual homomorphism of AbelianSchemesAndArithmeticModuli §A2.2. The filed text, §1(e) of board issue 45396, explicitly distinguishes this clause as “Argued here, not in the Lean.” The cited OAI26lib module `AbelianVarieties/PairAdj.lean` defines abstract adjoint pairs and proves composition, kernel vanishing, natural multiples, base change and uniqueness; its `PairAdj.unique` at source lines 74–76 has only a faithful pairing and two adjoint pairs as inputs. It contains no construction or comparison with that supplier's dual abelian scheme. The distinction also agrees with this README's §2.4 comparison, lines 477–485.

   Qualify the status sentence to exclude the final clause of (e), and mark that clause T1, argued through the cited supplier's classifying property, rather than proved in OAI26lib. Keep the mathematical claim and its route. For a Poincaré pairing and `f = [2]`, both adjunction sides are `2P` and the unique adjoint is `[2]`; the issue is the claimed formal provenance, not that identity. Carry the filed distinction explicitly in the fidelity record.

**Summary.** The design needs three corrections before acceptance: its plan retains a false zero-group Check, several proof obligations duplicate existing owners, and one formal-proof status includes a comparison that the source does not formalize. The seven sampled targets have supporting source statements, and the general-base extensions have explicit mathematical routes and planned suppliers. The dependency and section checks pass; there are no separate small corrections or format notes.

## Verified sound

All seven numbered targets and all eight planned additions were read, including their Checks, routes, statuses, dependencies and plan entries. The review used content main `4da5bd1ed3b3`, Mathlib `9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52`, Tau Ceti `f98bd9c3c208db35fc8f57a4d28b8c152fb83008`, and the supplied open heads. There is no earlier review or maintainer note to reconcile. No second copy of this roadmap exists on main. The design contains no computational algorithm, restriction to good primes, admitted data, option override or machine path.

The native abelian-scheme carrier is proper, smooth and geometrically connected; it does not include projectivity. The source's globally projective notion is kept separately, with its field coverage and one-way general-base comparison. Relative dimension is locally constant, not assumed globally constant unless a rank formula uses a specified `g`. The zero-dimensional abelian scheme and nonreduced torsion are retained.

### Sampled sources and statuses

OAI26lib was read at commit `25d68c071b4859f800ddbe07a3d51f37830104d2`. Paths in this table are under `lean/OAI/AlgebraicGeometry/FunctionFieldBSD`, except those beginning `NumberTheory`. These are source locators, not modules available for importing at the pins. The source service fetched the further modules under the existing manifest key; no author-recorded entry was rewritten. File locators refer to the version actually read, so there is no preprint/published numbering substitution.

| Target | Source inspected and support | Hypotheses/status checked |
|---|---|---|
| 1.1 | `AbelianVarieties/IsDual.lean`, `Bi.lean`, `BiAPI.lean`, `Slice.lean`, `PairAdj.lean`, `PicBridge.lean`, `Rdim.lean`; `LieAlgebras/Tan.lean`; the coverage and section modules named in the README | Pairing is a line class, not a bilinear form by definition. Biadditivity quantifies over test schemes. `PicBridge` gives faithfulness, connected-family universality, field base change and the isomorphism test. `Tan` uses the kernel of reduction and the dual-number scalar action. The final Poincaré comparison needs R03. |
| 1.2 | `InfinitesimalLifting/HopSpec.lean`, classes `AVUpper`, `AVLower` (source lines 19–25); `HopProof.lean`; `AbelianVarieties/Lower.lean`, instance at source lines 24–28 | Both inequalities are for abelian varieties over a field and every point. Upper uses rigidity; lower uses the tangent comparison and dual theory. The native route through the smooth dual and its Lie space does not use this roadmap's lower bound to prove the upper bound. |
| 2.3 | `AbelianVarieties/IsogenySpec.lean`, `IsogenyTheory`; `IsogenyProof.lean`, instance at source lines 46–65; `ImageAV.lean`, `Killed.lean`, `Quasi.lean`, `Degree.lean`, `Fieldwise.lean`; `CompactSupportCohomology/Division.lean` | Fourteen fields match the listed assertions. Finiteness/surjectivity criteria have opposite dimension inequalities. Degree counts length, including inseparable degree. The source's locally Noetherian and natural-number forms are retained; the wider native forms have separate routes. R02 concerns ownership, not truth. |
| 2.4 | `AbelianVarieties/DualSpec.lean`, `PolarEquation`, `IsProductFamily`, `DualTheory` (source lines 32–113); `DualProof.lean`, instance at source lines 45–48; `DualExists.lean`, `DualConsequences.lean`, `DualTorsion.lean`, `Polar.lean`, `Cube.lean`, `AdjDegree.lean` | Sixteen fields, including arbitrary test schemes, torsion, biproducts, descent and splitting. The instance takes rigidity, Picard representability, the tangent comparison and the upper bound. The diagonal formula is `L + [−1]^*L`, not `2L` without symmetry. |
| 3.5 | `RelativeFrobenius/Versch.lean`; `AbelianVarieties/FrobSpec.lean`, `FVAdjunction`; `FrobAdj.lean`, instance at source line 101; `VerschSpec.lean`, `VerschDegree`; `VerschDegree.lean`, instance at source lines 25–36 | Prime `p`, vanishing of `p` on the base, correct Frobenius twist and direction of each map. The adjunction source is locally Noetherian and takes rigidity; the degree source is over a field and also takes dual theory and adjunction. The README labels the arbitrary-base extensions and uniqueness separately. |
| 3.6 | `NumberTheory/Transcendence/PeriodRelations/PadicHeights/Frame.lean`, `Gluing.lean`, `IntegralFrame.lean`; `Biextensions/Bend.lean`, `Pic.lean`, `Construct.lean`, `Skein.lean`, `SkeinFrame.lean`; `AbelianVarieties/ExtensionSpec.lean` and `Extension.lean` | Two partial laws and the compatibility law are present. The source uses locally Noetherian affine bases for the criteria, nonzero natural `n`, and rigidity/dual theory for the instance. The general scheme/integer version is provided by the planned extension contract. Scaling frames produce the negative extension class in the supplier's convention. |
| 3.7 | `AbelianVarieties/PairSpec.lean`, `PairSpreadTheory.spread` (source lines 32–42); `Spread.lean`, `SpreadCriterion.lean`, `WeilCriterion.lean` | Locally Noetherian base, prime characteristic, biadditive class and a dual fibre; the conclusion quantifies over every base change landing in an open neighbourhood. The source's proof uses all prime torsion, including the characteristic prime. Arbitrary-base closedness is an additional result, with a different stated route. |

The assembly file supplies closed expressions for the named class inputs and conclusions: `PicCore.Picard.functionBSD` at source lines 79–84, `RigidTheory.functionBSD` at 86–88, `PicCore.Tangent.functionBSD` at 90–92, `AVUpper.functionBSD` at 94–97, `DualTheory.functionBSD` at 99–105, `IsogenyTheory.functionBSD` at 107–109, `AVLower.functionBSD` at 246–250, `ExtensionCriteria.functionBSD` at 293–297 and `PairSpreadTheory.functionBSD` at 444–448. The displayed arguments explain the provenance; this review did not rebuild that development or certify its entire transitive proof closure.

The external steps were opened at their locators. EGA4-4, Corollaire 17.9.5, printed p. 80 (source lines 3056–3064), has the required finite-presentation and flat-source hypotheses for detecting an isomorphism on fibres. Corollaire 18.12.6, printed p. 182 (source lines 7398–7403), identifies proper monomorphisms with closed immersions. Stacks, Properties of Schemes, Lemma 28.5.10, Tag 054F (source lines 269–284), realizes specializations in a locally Noetherian scheme by a DVR. These hypotheses cover the uses in planned §A1.10.

The manuscript passages are uses of the objects, not proofs of this roadmap's headline theorems: OAI26TCD, Proposition 13.2 and proof, printed pp. 62–63; §13.2.2, p. 64, and the proof of Lemma 13.7, p. 65; §13.3.1, p. 68; §13.4.1, p. 70. The polarisation kernel, Poincaré biextension on the indicated Néron-model product, Frobenius/Verschiebung and rational projector occur there as described. No source-number or printed-page discrepancy was found.

### Adversarial computations

Here `E` is an elliptic curve, `0` is the zero group, and an order-three point is chosen over an algebraically closed field of characteristic different from `3`. Equations of line classes are tested on universal sections when field-valued points alone would see only `Pic(k) = 0`. The table includes the seven sampled sections, the headlines, the planned additions and all findings. Passing these instances is not asserted to prove a theorem; the routes and source hypotheses were checked separately above.

| Statement | Instances tried | Values on the two sides / discriminating values | Result and change |
|---|---|---|---|
| 1.1(a), zero and field coverage | `Spec k`, `E`, constant `S₃` | dimensions `0`, `1`; `S₃` has six geometric components and noncommuting products `(12)(23) ≠ (23)(12)` | Zero object is included; geometric integrality excludes the noncommutative control. |
| 1.1(a), global projectivity distinction | An abelian scheme with a specified projective embedding | closed immersion followed by projective projection gives properness; all remaining native fields are smoothness and geometric connectedness | Only the direction justified by the embedding is asserted over a base. |
| 1.1(b), plan zero-group Check | `G = H = S = ℙ¹_k`, `P = O(1)` | `Pic(G ×_S H) = ℤ`; `deg P = 1`, `deg 0 = 0`; bilinearity would give `1 = 2` | Fails in the plan: R01. |
| 1.1(b–c), empty and biadditive zero cases | Empty base; zero groups with biadditive `P` | empty Pic group `0`; `P = P + P` gives `P = 0`; all fibres of the empty base form an empty test family | README Check is correct; not every arbitrary pairing on a nonempty base vanishes. |
| 1.1(c), rows and normalization | `P = pr₁^*O_E(0)` on `E × E`; universal `x`, `y = 0` | `P(x,0) = O_E(0)` has degree `1`, whereas a biadditive pairing has `P(x,0) = 0` | Rejects a plausible unnormalized pairing. |
| 1.1(d), faithfulness | Poincaré class; zero class on `E × E` | rows at `0,t` are respectively `0,L_t ≠ 0` for Poincaré; both are `0` for the zero class | The zero pairing fails faithfulness on a positive-dimensional dual. |
| 1.1(e), adjunction and kernels | `f = g = [2]`, kernel inclusion `j:E[2]→E` | both pullbacks are `2P`; after `j`, `[2]j = 0`, so the restricted class is `0` | Correct directions. The added supplier comparison has status problem R03. |
| 1.1(f), universal families and isomorphism test | Poincaré `P`, `Q = 0`; pull back along `[2]` on the dual | unique classifier of `0` is `0`; `[2]` has rank `4`, not `1`, so its pulled-back family does not represent the same functor | Both directions of the representing/isomorphism criterion discriminate. |
| 1.1(g), tangent module | `G_m` over `ℤ`, `b=2,c=3`; scalar `a=2` | `(1+2ε)(1+3ε)=1+5ε`; coefficient sum `2+3=5`; scalar sends `3ε` to `6ε` | Addition and scalar conventions agree. |
| 1.1(g), nilpotents and localization | `μ_p` over `𝔽_p`; zero group; a module element vanishing at every localization | `(1+bε)^p=1`, so tangent kernel is `𝔽_p`, though `μ_p(𝔽_p)={1}`; zero-group kernel is `0`; local vanishing gives element `0` | Geometric-point testing cannot replace dual numbers. |
| 1.2(a–b), both inequalities | `Spec k`, `E`, `E × E` | `(h¹,rdim) = (0,0),(1,1),(2,2)`; both inequalities are equalities | Agrees with Picard tangent dimension. |
| 1.2, missing-hypothesis controls | `G_a`; `E × α_p` in characteristic `p` | `G_a`: `h¹=0`, dimension `1`; `E×α_p`: `h¹=p`, underlying dimension `1` | Properness and smoothness cannot be discarded. |
| 2.3 image and finite-kernel implication | `E→E²`, `x↦(x,0)`; zero `E→E` | image has dimension `1`, factor to image rank `1`; first kernel `0` is finite; zero-map kernel has dimension `1` and map is not finite | General image target is meaningful; finite-kernel hypothesis matters. |
| 2.3 flatness | projection `E²→E` | flat and surjective; kernel dimension `1`, source dimension `2`, target dimension `1` | Flatness needs no equal-dimension assumption. Existing owner: R02. |
| 2.3 finiteness criterion | inclusion `E→E²`; `[2]:E→E` | first finite but not surjective, proposed dimension test `2≤1` false; second rank `4`, test `1≤1` true | Inequality has the correct direction. |
| 2.3 surjectivity criterion and dimension | projection `E²→E`; relative Frobenius of `E` | projection dimension test `2≤1` false; Frobenius test `1≤1` true and rank `p` | Isogenies preserve dimension, not merely surjections. |
| 2.3 killed | `μ_p`, constant `ℤ/3`, zero group | `[p]` on `μ_p` is zero; `[3]` on `ℤ/3` is zero; `[1]` on `0` is zero | Nonzero annihilator exists, including inseparable and trivial cases. Existing stronger theorem: R02. |
| 2.3 quasi-inverse | `F:E→E^(p)`; identity of zero group | `VF=FV=[p]`; for zero group choose `n=1`, both composites equal its identity and zero map | Positive degree supplies a nonzero multiplier; R02. |
| 2.3 positive degree and rank | `F:E→E^(p)`; `[2]` on `E` | ranks at zero and every other point are respectively `p,p` and `4,4`, all positive | Rank is length, including characteristic `2`. |
| 2.3 residue degree | relative Frobenius of a smooth elliptic curve | function-field extension has purely inseparable degree `p`; scheme degree is `p`; geometric kernel has one point | Counts cannot replace scheme degree. |
| 2.3 composite degree | `[2]` then `[3]` on `E` | `deg[6]=36`, `deg[2]·deg[3]=4·9=36` | Correct multiplicativity. |
| 2.3 étale multiplication / Addition 6 | `G_a/𝔽₂`, `n=2,3`; `G_m/ℤ[1/3]` | differentials `0,1`; `[2]` not étale, `[3]=id` on `G_a`; derivative of `x³` is invertible on `G_m/ℤ[1/3]` | Invertibility is essential; no Noetherian hypothesis is used. |
| 2.3 fibrewise criterion | constant `E` over `Spec k[ε]`, `[2]`; zero endomorphism | every fibre of `[2]` has rank `4`, total map finite locally free rank `4`; zero-map fibre has dimension `1` | Nilpotents do not invalidate the finite-presentation/flatness route. |
| 2.4 existence, pair, swap, dimension | zero abelian variety and `E` | dual dimensions `0=0`, `1=1`; transposing twice gives `P`; zero case has class `0` | Compatible with the supplied dual and its base changes. |
| 2.4 isogenous and polar | `L=O_E(0)`; `L=O_E`; order-three point `a` | first Mumford map has degree `1` and sends `a` to `O([-a]-[0])`; second map is `0`; inverse convention sends `a` to `O([a]-[0]) ≠ O([-a]-[0])` | Positive-polarisation convention is pinned. |
| 2.4 diagonal | `L=O_E(a)` with `a` of order `3` | left class `[2]^*L−2L = L+[-1]^*L`, degree `4−2=2`; replacing RHS by `2L` differs by class `[-a]-[a] = -2a ≠ 0` | Symmetry is not silently assumed. |
| 2.4 injective rows, including base change | Poincaré pairing over `k`; a nonzero tangent point of `E(k[ε])` reducing to `0` | distinct points classify distinct rigidified line classes even though their reductions coincide | Infinitesimal points are retained; uniqueness uses rigidification and units from the base. |
| 2.4 torsion | `L=O_E(t-0)`, `t∈E[2]`; `n=1,-2` | `2L=0`, classifier `t` has `2t=0`; for `n=1`, `L=0,t=0`; `(-2)t=0` as well | Integer extension preserves the filed positive form. |
| 2.4 universal | `Q=(1×[2])^*P`; `Q=0` | classifiers `[2]` and `0`; pullbacks `2P` and `0` | Faithfulness gives uniqueness, not only existence. |
| 2.4 products and biproduct convention | two factors; empty family | sum of inclusion–projection matrices is `diag(1,1)`; crossed composites `0`; empty sum is `0=id` only on the zero object | Excludes an arbitrary unmarked product presentation. |
| 2.4 descent | pulled-back class classified by `[2]`; a classifying isomorphism | rank remains `4` after any field extension, so `[2]` cannot become an isomorphism; rank-one isomorphism descends by fpqc descent | Both positive and negative tests agree. |
| 2.4 split | first-factor inclusion `E→E²` | first projection composed with inclusion is `[1]`; choose `n=1` | Matches supplied splitting, without demanding an integral inverse for every embedding. |
| 2.4 cube | `x=y=id_E`, arbitrary `L`; `x=0` | `[2]^*L = 3L+[-1]^*L`; at `x=0`, both sides are `y^*L+(-y)^*L` | Correct nonsymmetric formula; the boundary equality alone would not test it. |
| 2.4 multiplication | `E`, `n=0,1,-1,2`; zero abelian variety | ranks/degrees for nonzero `n`: `1,1,4`; `[0]` on `E` not finite; on zero object every `[n]` is identity, rank `1` | Nonzero hypothesis is appropriate for a uniform result. Existing owner: R02. |
| 2.4 comparison | Poincaré class; pullback along `[2]` | classifying maps `id`, `[2]`, degrees `1`, `4`; only the first is a dual pair | Fibrewise duality gives the stated isomorphism, not just an isogeny. |
| 3.5(a), zero iterate and nonproper control | `n=0`; `G_m` and `G_a` in characteristic `p` | `F₀=V₀=id`, degree `1`; for `G_m`, `F(x)=x^p,V=id`, both composites `[p]`; for `G_a`, `V=0`, both composites `[p]=0` | The abelian degree assertion is not extended to arbitrary smooth groups. |
| 3.5 uniqueness | `α_p` versus a smooth group | on `α_p`, `F=0` and `[p]=0`, so both `V=0` and `V=id` satisfy the equations; smooth Frobenius is fppf-surjective and cancellation forces one `V` | Smoothness in the uniqueness statement is indispensable. |
| 3.5(b–b′), adjunction and cancellation | universal sections, then pull back by `1×F_D` | both classes become `pⁿP`; descent difference is a character on `A×ker F_D`, constant along `A` and equal to `1` at zero, hence character `1` and difference class `0` | Cancellation is justified by the character contract, not by a false general injectivity of Picard pullback. |
| 3.5(c–d), degrees and dual directions | ordinary and supersingular `E`; `g=2,n=2` | on `E`, `deg F=deg V=p`, `deg[p]=p²`, even when geometric kernels differ; for `g=2,n=2`, each degree `p⁴`, composite degree `p⁸` | Inseparable degree retained; dual reverses the arrow and composition order. |
| 3.6(a–d), trivial biextension and row laws | trivial line with identity laws; zero row | row extension `G_m×A`; sum of zero row classes `0+0=0`; its unit gives a splitting | The row extension itself is not the zero group. |
| 3.6 lifting criterion / Addition 7 | pullback line `O(1)` on `ℙ¹`; trivial line | first frame torsor has no global frame because degree `1≠0`; trivial line has frame `1` | A point lifts exactly when the pulled-back line is trivial, not merely locally trivial. |
| 3.6 sign convention | row line classified by an order-three point `y` | scaling frames have weight-one functions in the inverse line, class `-y`; `y≠-y` for nonzero order-three `y` | Agrees with the supplier's extension convention. |
| 3.6(e), divide and realize / Addition 5 | boundary character `c`; `n=1` | in the pushout, `[(1,h)]=[(c(h),0)]`, so restriction is `c`; row parameter is `-∂c`; at `n=1`, character group and torsion are `0`, and division gives `z=y` | The lift has the stated sign. Global divisibility follows from the global Ext sequence. |
| 3.7 / Additions 1–2, full and empty loci | Poincaré class; zero class for positive-dimensional `A`; `[p]` class over `ℤ_(p)` | loci `S`, `∅`, `∅`; `[p]` has degree `p²` on both generic and special elliptic fibres | No generic-fibre isomorphism is incorrectly inferred from invertibility of `p`. |
| 3.7, disconnected and nilpotent bases | two components with Poincaré and zero classes; constant dual pair over `k[ε]` | locus is exactly the Poincaré component, open and closed; on `Spec k[ε]`, locus is the whole base and classifier is an isomorphism | Connectedness used only for the stated consequence. |
| Addition 1, necessity of properness | `[p]:G_a→G_a` over `ℤ_(p)` | generic map invertible, special map zero; isomorphism locus `{η}` is open but not closed | Correct negative control for closedness. |
| Addition 3, character descent | identity isogeny; `[2]` on `E` in characteristic different from `2` | identity kernel has one character and only the trivial descended class; `E[2]` has four characters and four classes `O(t-0)` | The full kernel group scheme, not just a degree, supplies the character data. |
| Addition 4, iterates | `G_m`, `n=2`; supersingular `E`, `n=2` | `F₂(x)=x^(p²)`, `V₂=id` on `G_m`; on `E`, `deg F₂=p²` | Correct iteration and distinction between general groups and abelian schemes. |
| Addition 8, noncommutative and square-zero test | `GL₂`, matrices `M,N`, dual numbers | `(I+εM)(I+εN)=I+ε(M+N)`, and reverse order gives the same first-order term since `ε²=0` | Tangent kernel is additive even when the group scheme is not commutative. |

### Pinned library and supplier audit

The following declarations were opened with their binder contexts. Paths are relative to the named library repository. The table records the principal interfaces used in the mathematical checks, rather than proposed names for future declarations.

| Library declaration or interface | File and line at the pin | What it supplies / limitation |
|---|---|---|
| Mathlib `GrpObj`, `IsCommMonObj`, `IsMonHom` | `Mathlib/CategoryTheory/Monoidal/Grp.lean:43`; `Mathlib/CategoryTheory/Monoidal/Mon.lean:1219`, `:212` | Group object; separate commutativity predicate; preservation of unit and multiplication. |
| Mathlib `AlgebraicGeometry.isCommMonObj_of_isProper_of_geometricallyIntegral` | `Mathlib/AlgebraicGeometry/Group/Abelian.lean:131` | Proper geometrically integral group over a field is commutative. |
| Mathlib `AlgebraicGeometry.smooth_of_grpObj` | `Mathlib/AlgebraicGeometry/Group/Smooth.lean:63` | Geometrically reduced finite-type group over a field is smooth. |
| Mathlib quasi-finite locus and proper quasi-finite criterion | `Mathlib/AlgebraicGeometry/ZariskisMainTheorem.lean:291`, `:373` | Openness needs locally finite type; proper plus locally quasi-finite gives finite. |
| Mathlib `Scheme.Hom.isLocallyConstant_finrank` | `Mathlib/AlgebraicGeometry/Morphisms/FlatRank.lean:232` | Finite flat rank is locally constant with local finite presentation. |
| Mathlib fpqc descent of isomorphisms | `Mathlib/AlgebraicGeometry/Morphisms/FlatDescent.lean:94` | The cited surjective/flat/quasi-compact descent instance exists. |
| Mathlib `CategoryTheory.Limits.isBilimitOfTotal` | `Mathlib/CategoryTheory/Preadditive/Biproducts.lean:89` | A bicone plus the total-identity equation, not just unmarked projections. |
| Mathlib `CategoryTheory.Abelian.Ext` | `Mathlib/Algebra/Homology/DerivedCategory/Ext/Basic.lean:117` | Ext on the abelian category with the required universe/HasExt infrastructure supplied by SchemeAndStackFoundations §2.9a. |
| Tau Ceti `AbelianScheme`, `AbelianVariety`, `AbelianVariety.dim` | `TauCeti/AlgebraicGeometry/AbelianScheme/Basic.lean:72`; `AbelianVariety/Basic.lean:78`, `:101` | Native geometric carriers; dimension is `WithBot ℕ∞`, not definitionally the natural finrank. |
| Tau Ceti `AbelianVariety.finrank_tangentSpace_eq_dim` | `TauCeti/AlgebraicGeometry/AbelianVariety/TangentSpace.lean:197` | Equality after casting the tangent-space finrank to the dimension carrier. |
| Tau Ceti abelian-scheme isogeny predicate and criterion | `TauCeti/AlgebraicGeometry/AbelianScheme/Isogeny.lean:49`, `:52` | Finite flat surjective, equivalent to finite and surjective for abelian schemes. |
| Tau Ceti abelian-variety isogenies, flatness, dimension criterion | `TauCeti/AlgebraicGeometry/AbelianVariety/Isogeny/Basic.lean:61`; `FaithfullyFlat.lean:59`; `Isogeny/Dimension.lean:31` | Native finite/surjective predicate; flatness; equal-dimension criterion. |
| Tau Ceti image and factorization | `TauCeti/AlgebraicGeometry/AbelianVariety/Image.lean:51`, `:76`, `:81`, `:116` | `image`, `imageι`, `toImage`, `toImage_imageι`; target in this file is an abelian variety. |
| Tau Ceti rank annihilation and factorisation dual | `TauCeti/AlgebraicGeometry/GroupScheme/KilledByRank.lean:118`; `Isogeny/FactorisationDual.lean:85`, `:91`, `:96`, `:109` | Existing general theorems used in R02. |
| Tau Ceti line classes, pairing and Mumford class | `TauCeti/AlgebraicGeometry/LineBundle/Class.lean:50`; `LineBundle/GroupPairing.lean`; `GroupScheme/Mumford/Class.lean:36` | Pullback classes, normalized four-term pairing, and the separate symmetric parallelogram predicate. |
| Tau Ceti coherent cohomology | `TauCeti/AlgebraicGeometry/Cohomology/Basic.lean:73` | `Scheme.Modules.Cohomology` is sheaf cohomology of the underlying additive sheaf. |
| Tau Ceti geometric integrality from smoothness and a section | `TauCeti/AlgebraicGeometry/Morphisms/Smooth/GeometricallyIntegral.lean:63` | Requires a connected smooth scheme over a field and a rational section. |
| Tau Ceti fibrewise flatness | `TauCeti/AlgebraicGeometry/Morphisms/Flat/Fiber.lean:153` | Finite, locally finitely presented map with flat source over the base. |
| Tau Ceti iterated Frobenius and its group map | `TauCeti/AlgebraicGeometry/Frobenius/Iterate.lean:51`; `Twist.lean:83`, `:321`; `Product.lean:41` | Actual iterates and twist domains, including zero iterate and product compatibility. |
| Tau Ceti relative Frobenius rank | `TauCeti/AlgebraicGeometry/Frobenius/Smooth.lean:95` | Rank `p^g` under `SmoothOfRelativeDimension g`, prime and characteristic hypotheses. |
| Tau Ceti elliptic Verschiebung and étale multiplication | `TauCeti/AlgebraicGeometry/EllipticCurve/Scheme/Geom/Frobenius/Isogeny.lean:94`; `MulBy/Etale.lean:45` | Elliptic special cases; do not replace the general-group additions. |
| Tau Ceti tangent kernel and comparison | `TauCeti/Algebra/AlgebraicGroup/Tangent/Basic.lean:502`, `:685`; `TauCeti/AlgebraicGeometry/FunctorOfPoints/Infinitesimal/TangentSpace.lean:61` | Affine tangent kernel/derivations and functorial dual-number fibre; neither alone states the full arbitrary group-scheme contract. |
| Tau Ceti frames | `TauCeti/AlgebraicGeometry/LineBundle/FrameTorsor.lean:340` and its preceding action | Native torsor has inverse unit action; the README expressly uses scaling and accounts for the resulting inverse line. |

Every supplier named in a Needs line was resolved on main or at the head adding that roadmap. The main supplier interfaces inspected were AbelianSchemesAndArithmeticModuli §§A0.1, A0.3, A1.1, A1.2, A1.5, A1.8, A2.1–A2.5, A2.10, A3.1, A3.2, A3.5, A6.1, A6.3, A6.5, A6.16, A7.2; JacobianChallenge §§E.1–E.3, E.5, E.7; AlgebraicModuliForArithmeticGeometry §7.2; SchemeAndStackFoundations §§0.9, 1.15, 2.9, 2.9a, 3.8, 4.1; GroupSchemesOverABase §4.9; ModularCurves §§0.2, 0.10; FunctorOfPoints §§4.4, 5.1; ShimuraCompactifications §6.18; HodgeTateAndCanonicalSubgroups §0.27. The precision about affine representability in ModularCurves §0.10 does not obstruct its use for finite kernels; the general image route instead uses GroupSchemesOverABase §4.9.

At pull request 8589, head `b7db0ce`, DivisorClassesOnSurfacesOverFiniteFieldsPartII §§1.1, 1.2, 2.3, 2.4 and 3.6 supply the objects, representing predicate and its consequences, Picard existence, tangent comparison and splitting. In particular §1.2 distinguishes representing from fibrewise duality; §2.4 supplies the Picard tangent comparison, not the smoothness of the abelian dual, which comes from AbelianSchemesAndArithmeticModuli §A2.1. At pull request 8015, head `a9f7fc6`, DivisorClassesOnSurfacesOverFiniteFields §§10.1 and 10.4 contain the projectivity and statement-file notions cited. Its §§10.6–10.7, ResolutionInPositiveCharacteristic §8.1 at pull request 7690, and EllipticSurfacesAndUniruledness §0.4 were checked as provenance references, not added as prerequisites of the native route.

The eight `gaps` entries are planned additions, not missing deliveries. Their subjects, homes and layer endpoints were checked: A1.10 is the homomorphism isomorphism locus; A2.11 applies it to the classifying map; A2.12 supplies the general biextension and row interface; A3.14 supplies character descent for all rigidified line bundles with trivial pullback; A7.10 supplies the global boundary and splitting sequence; ShimuraCompactifications §6.19 supplies iterates; GroupSchemesOverABase §5.6 supplies étale multiplication for smooth commutative groups; SchemeAndStackFoundations §3.15 supplies tangent modules over a general base. None asks for an addition to a completed or merely open supplier. Each has its planned statement under the supplier contracts and the corresponding plan entry. The degree-one locus route uses properness, finite presentation, flatness and Noetherian approximation; the character and extension routes retain their rigidifications and global Ext groups.

The required gate outputs were:

```text
candidate: AbelianDualityAndLifting is not in the merge order yet; checked as if placed after DivisorClassesOnSurfacesOverFiniteFieldsPartII (the intake inserts it when its design is accepted)
depcheck: 170 roadmaps, 1027 edges, 0 problem(s)
```

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartII (#8589 at b7db0ce); DivisorClassesOnSurfacesOverFiniteFields (#8015 at a9f7fc6)
sections: 0 finding(s) against 4da5bd1ed3b3 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

There is no upward edge or section cycle. The absence of this new design from the merge order is expected. No dropped cited id or conflicting change to this roadmap was found among the supplied open heads. The board package index was consulted before assessing other ownership.

Overlap check: read DivisorClassesOnSurfacesOverFiniteFieldsPartII (8589), DivisorClassesOnSurfacesOverFiniteFieldsPartIII (8864), AbelianSchemesAndArithmeticModuli on main and at 5447/6719/6810, ModularCurves and TateShafarevichFiniteness; the representing predicate, Picard tangent comparison and proper-group splitting belong to PartII; dual abelian schemes, multiplication, polarizations and ordinary isogeny theory belong to AbelianSchemesAndArithmeticModuli and its cited pinned declarations; finite-flat kernels and their quotients belong to ModularCurves. PartIII's function-field arithmetic and TateShafarevichFiniteness's number-field statements are distinct consumers, not new owners of this duality interface. R02 identifies the duplicate obligations. The closest-by-results list has no entries.

### Headline and downstream-use check

The README's four headline groups are duality with `h¹ = dim` (§§1.2, 2.4), the open-and-closed duality locus (§3.7), Frobenius/Verschiebung with adjunction and degrees (§3.5), and the two extension criteria (§3.6). This is a design, with no `Suggested.lean`; there are consequently no sorried declarations to probe, no backticked local Lean declarations to compare with signatures, and no signature binder or import audit to claim. Elaboration: **not available (this lane does not elaborate)**. A package must state the statable headlines on the native carriers, and document any genuinely missing carrier; no stand-in is requested by this review.

For the direct downstream-use test, the three chosen interfaces are the duality package, extension criteria and duality locus named in the Summary and downstream-consumer paragraphs. The ultimate function-field BSD statement is expressly conditional on its named inputs and lies in DivisorClassesOnSurfacesOverFiniteFields; this design does not assert that it proves that theorem by itself.

Downstream use: duality package, 7 clauses: arbitrary-field abelian variety → pinned `AbelianVariety` and §1.1(a); representing dual and Poincaré class → DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.2 and AbelianSchemesAndArithmeticModuli §§A2.1–A2.2; transpose and equal dimension → §2.4 (swap, dim); polarisation equation on every test scheme → §2.4 (polar) and supplier §A2.3; unique classifier of a biadditive family → §2.4 (universal), PartII §1.2; descent along every field extension → §2.4 (descent), pinned fpqc isomorphism descent; `h¹ = dim` → §1.2, PartII §2.4 and supplier §A2.1.

Downstream use: extension criteria, 7 clauses: arbitrary base and dual pair → §1.1(b), §2.4 (comparison), planned §A2.11; biextension and row extension → §3.6(a–d), planned §A2.12; nonzero integer and finite-flat kernel → supplier §A3.2; scaling-frame sign → Conventions (iv), §3.6 and supplier §A7.2; splitting on `A[n]` implies a global `n`-division point → planned §A7.10(ii) with SchemeAndStackFoundations §2.9a; character gives a nonzero torsion point when the character is nonzero → planned §A7.10(i), §3.6(e); lift over `[n]` restricts to that character → explicit pushout in planned §A7.10(ii), with negative row parameter in §3.6(e).

Downstream use: duality locus, 6 clauses: arbitrary scheme and abelian schemes → §1.1(a); biadditive class and its classifying homomorphism → §1.1(b), supplier §A2.2; equality of fibrewise duality with fibrewise isomorphism → §2.4 (comparison), PartII §1.2; open-and-closed locus → planned §§A1.10 and A2.11; isomorphism over that locus → the same planned contracts and EGA4-4, Corollaire 17.9.5; every base change landing there is a dual pair → §3.7 and §1.1(b), with arbitrary-field base change supplied by PartII §1.2.

### Filed text and additions

All references below are to the filed text of board issue 45396. A mathematically false filed Check is not an instruction to restore it. References to the former DIV-II section numbers follow their subjects to §§1.1, 1.2, 2.3, 2.4 and 3.6 at its head; they were not repointed to a different mathematical owner.

| Filed section | Design location | Comparison |
|---|---|---|
| §1, objects, pairings and bridges, Additions 1–8 | §1.1 and Exact supplier contracts | Mathematical clauses reworded and carried; the false zero-group Check is corrected in the README but persists in the plan (R01). The explicit non-formal status of the final adjoint comparison needs restoring (R03). Supplier additions are assigned new endpoint ids instead of modifying old units. |
| §2, upper and lower `h¹` bounds | §1.2 | Both inequalities and equality retained, with the source class dependencies and native route. |
| §3, fourteen isogeny assertions | §2.3 | All fourteen carried; locally Noetherian/natural forms retained within explicitly wider native statements. Some clauses need to be carried by citation, R02. |
| §4, sixteen duality assertions and comparison | §2.4 | All sixteen and the comparison carried; positive-integer forms stated as cases of the integer forms. Multiplication already has an owner, R02. |
| §5, Frobenius/Verschiebung | §3.5 | Filed (a), (b), (c) retained; uniqueness is expressly absent from the formal source; (b′), (c′), (d) are separately marked native extensions. |
| §6, biextensions and criteria | §3.6 | Frames, bends, classes, rows, divide and realize retained. The locally Noetherian affine form and source class arguments remain explicit. |
| §7, openness in characteristic `p` | §3.7 | The filed locally Noetherian positive-characteristic neighbourhood statement is retained alongside the general-base open-and-closed locus. |

Filed text: 7 sections compared; departures: R01 (a false filed Check requiring correction), R03 (the explicit exception to the formal-proof status is not carried).

Beyond the filed text: the design makes the native arbitrary-base abelian-scheme form explicit, adds the general-base closedness route through DVR specialization and Noetherian approximation, adds general-base adjunction and degree clauses (b′), (c′), states uniqueness of Verschiebung for smooth groups, extends natural multipliers to integers, and supplies additional negative controls for signs, nilpotents and improper groups. The eight supplier subjects themselves were already filed; assigning endpoint ids does not create a ninth obligation. These extensions were reviewed as mathematical statements, not treated as already formalized in OAI26lib.

### Source independence and scope

The wording comparison covered the seven sampled target passages, five further route/definition passages (the representation bridge, Picard tangent route, image route, diagonal/cube route and character-cancellation route), and seven external locator groups (two EGA results, one Stacks lemma and the four manuscript passages). The prose is an independent specification with named inputs; shared formulas and standard terminology were mathematically forced. No reproduced source paragraph, example list, table or figure was found.

For locator counting, a distinct formal module is one locator group and a cited external result or linked manuscript passage is one group: 69 OAI26lib modules, 2 EGA results, 1 Stacks lemma, 4 manuscript passages and 1 SGA exposé, total 77. The largest source is a formal module collection, with module headings/imports rather than a linear book table of contents. Its specification/proof/assembly arrangement is not the README's three-layer arrangement. The source proof obtains duality using an upper bound and derives the lower bound later; the native roadmap can place both bounds in Layer 1 because it imports the smooth dual. The actual Needs lines force foundational pairings before duality and duality before the extension and spreading interfaces. They do not reproduce the manuscript's §13 sequence.

Source independence: 19 passages compared with 4 sources; no copied expression found; largest share OAI26lib, 69 of 77 distinct locator groups; module contents and dependency arrangement compared with OAI26lib: independent. SGA7VII's text was not available and is excluded from the wording comparison.

Research link: OpenAI (2026), OAI26TCD §13, uses polarizations, Poincaré biextensions and Frobenius/Verschiebung in its function-field arithmetic argument. The README serves the duality and extension inputs to that line of research; Proposition 13.2, Lemma 13.7 and §§13.3.1–13.4.1 substantiate the connection.

Scope: in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions are carried,” covers the unrefereed OAI26lib formal statements inspected here. The subject is algebraic geometry; its geometric background includes Grothendieck–Dieudonné, Publ. Math. IHÉS 32 (1967), verified from EGA4-4. The native group, scheme, tangent and cohomology carriers exist at the pins; research use is documented above.

## Not verifiable

- SGA7VII, Exposé VII, is settled as uncertified in the manifest. Its text was not read; no new request was made. The general biextension definition is consequently not source-certified against that exposé. The planned abelian-scheme laws have explicit independent derivations through rigidity and normalized trivializations.
- Elaboration is not available in this design lane. No Lean build, one-tactic probe or `#check` signature run was performed. The absence of `Suggested.lean` is appropriate to this stage, not a finding.
- The OAI26lib declarations and displayed terms were read as text. This report does not certify the external development's build, all its imported proofs, or the unasserted comparison of its internal line/cohomology objects with the native library.
- The review materials do not identify the design author's personal identity, so no author-identity match with source authors is claimed.

Automatic checks set aside as false positives: unresolved supplier-section leads for SchemeAndStackFoundations §3.15 and AbelianSchemesAndArithmeticModuli §§A1.10, A2.11, A2.12, A3.14, A7.10 are declared planned additions, with full statements and plan entries. They are not missing supplier deliveries at the design stage. The final section gate reports zero findings.

## Source issues

- none

## For the human reviewers

- SGA7VII remains an uncertified citation; its text was not compared. The existing manifest settlement was respected.
- OAI26lib is read as a formal source, not rebuilt. The scope determination uses maintainers' Decision 1; this report does not independently certify the collection's complete proof closure.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "2aa1c3bba5f4258cfa0d1d2d211fe9121da133e5", "job": "REV-DESIGN-AbelianDualityAndLifting", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-31"} -->
