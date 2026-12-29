<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48656#issuecomment-8168073382 -->
Review (codex) of 3d2d4ec

Verdict: accepted

**Source independence:** 18 passages compared with 3 sources (OAI26lib, OAI26TCD, Dwo62), no copied prose found; largest share OAI26lib, 12 of 13 layer source-locator blocks; its file organisation and OAI26TCD's contents compared: independent. KT03 remains uncertified and was not read.

**Research link:** OpenAI (2026), OAI26lib's KatoTrihan instance and BSD assembly, uses these finite-level arguments for the torus input to function-field BSD. OAI26TCD §§1.1 and 13.2 connect that input to Kato–Trihan (2003). Dwork (1962), §2, gives the characteristic-series background for the finite-window analysis; the README states these connections with their limits.

**Scope:** in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the OpenAI formal development's non-refereed source and research fit. The field is arithmetic geometry. Dwork's Publications Mathématiques IHÉS 12 (1962) venue was read; OAI26TCD reference [39] verifies Kato–Trihan's Inventiones Mathematicae 153 (2003) citation. Native group, matrix, cohomology and p-adic APIs provide the lowest layer.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

**Summary.** Accepted: the previous ownership finding is repaired, and the revised citations preserve the torus theorem and its hypotheses. The sampled sources, numerical adversarial checks, supplier audit and Lean elaboration support the package. There are no findings, two small corrections carried for the port, and no format notes.

## C01 — The needs line of 2.6 should name the added section when it has been applied to its supplier.

Carried, not reopened: the previous repair's reason for leaving this to the port still holds. In `packages/FunctionFieldLeadingTermsPartIII/README.md`, lines 660–662, the prerequisite is PadicDifferentialEquationsAndRigidCohomology Layer RD.6. The actual finite Laurent-polynomial theorem is the supplied unit RD.6.100. On main, `TauCetiRoadmap/PadicDifferentialEquationsAndRigidCohomology/README.md`, line 13364, opens RD.6.99; the next layer starts at line 13399, and RD.6.100 occurs nowhere. The package already includes the complete unit and cites it elsewhere, so this is not missing mathematics. Once the unit is applied, change that needs citation to `PadicDifferentialEquationsAndRigidCohomology §RD.6.100`.

## C02 — The citations of AbelianDualityAndLiftingPartII need section signs when its content roadmap is available.

Carried, not reopened: the previous repair's reason still holds. The needs lines of 3.10 and 3.12, and the Layer 3 Dependencies, use unsigned section numbers (`README.md`, lines 1045, 1112, 1135 and 1142). AbelianDualityAndLiftingPartII remains a board package, at board pull request 48255, head `265e022`; it is absent from main and the content roadmap pull requests. I opened its README at that head: §1.2(e) supplies universal vector extensions, §3.5(e) defines the model class, and §3.9 states that class without a named class hypothesis. The mathematical references resolve there.

At the port, once that supplier has its content roadmap, use `AbelianDualityAndLiftingPartII §§1.2 and 3.5` in 3.10 and `AbelianDualityAndLiftingPartII §§1.2 and 3.9` in 3.12, with the corresponding signed citations in Dependencies. Remove the temporary second sentence of the Conventions bullet at lines 87–90. This is the previously settled port correction, not a request to alter the package's dependency handling again.

## Verified sound

The six package files, the complete filed specification and the supplier addition were read. All eleven sampled targets were checked, including their hypotheses, routes and Checks; the adversarial table records 59 computed rows. The previous review's computed examples were recomputed; sections previously supported only by a summary were read afresh. The package remains an extension of the earlier FunctionFieldLeadingTerms parts. It does not re-plan a roadmap on main, introduce a computational algorithm, restrict to good primes, or claim the conditional torus theorem without its hypotheses. `metadata.toml` correctly has `topic = "math.NT"` and `core = true`.

### Earlier remarks and the changed passages

| earlier remark | passage now present | assessment |
|---|---|---|
| F01: duplicate ownership of the leading-term statement and torus class | 3.10(b), lines 955–956: “`KT(f)` is the leading-term statement of FunctionFieldLeadingTermsPartIV §4.16(b) for `f`, with the leading value of its §4.16(a)”; 3.10(c), line 965: “The torus class is FunctionFieldLeadingTermsPartIV §4.17(a)”. Scope, lines 1202–1203, owns the proof under the twelve classes; the new supplier contract, lines 1319–1326, imports the statements. | Repaired. Part IV's §§4.16–4.17 at pull request 9893, head `17cf8a3`, state precisely these objects. Its Scope leaves the proof of the torus class to this roadmap. |
| C01: RD.6 citation | The finite theorem is still a package addition; main ends at RD.6.99. | Settled as not actionable in the package; carried above for the port. |
| C02: unsigned board-supplier citations | The cited sections exist at the board head, but the content roadmap does not. | Settled as not actionable in the package; carried above for the port. |
| C03: descriptions of Part IV were stale | 3.12, lines 1104–1105: “the class of the sign is FunctionFieldLeadingTermsPartIV §3.9(c) given the resolution statement (R₀) over `𝔽_p` for every prime `p`”; Downstream consumers, lines 1149–1155, names §§4.16, 4.17, 5.14 and 4.10; Provenance, lines 1183–1188, names §§4.10(e), (f) and 2.3(c). | Repaired. Those sections were opened at `17cf8a3`: the sign is conditional on (R₀), §5.14 gives provenance, §4.10 states the formula from transfer and the five other classes, and §2.3(c) gives the Euler product under the Frobenius-polynomial hypothesis. |

The pattern search covered the Summary, Conventions, 3.10, 3.12, Dependencies, Downstream consumers, Provenance, Scope and contracts. None still assigns ownership of `KT(f)` or the torus class to Part III. Part IV has no prerequisite edge back to Part III: its §5.14 mention is provenance, and that section needs nothing beyond the libraries. The revised first paragraph correctly distinguishes the transfer class from its planned proof. The filed text of TransferToTheTorus, board issue 45400, §1(f), plans that proof from the torus class and further classes. Neither earlier question remains a required change.

### Source verification

All formal-library locators below refer to OAI26lib at commit `25d68c071b4859f800ddbe07a3d51f37830104d2`, with file paths relative to `lean/OAI/AlgebraicGeometry/FunctionFieldBSD` unless stated otherwise. The locators are declarations, not purported theorem numbers in a printed paper. I read the declarations, their surrounding binders and the relevant proof steps as text; I did not rebuild that external development. The cached extraction's four-line prefix explains its offset from source-file line numbers.

| sampled target | source opened at its locator | comparison with the statement |
|---|---|---|
| 1.1 Probes and Bocksteins | `LeadingCoefficient/Probe.lean`, `Probes`, `Probes.length`, `length_reduction`; `ProbeLES.lean`, `Kummer.kill`, `β`, `probes`, `reduction`; `Shear.lean`, `compare`; `SelmerComplexes/Frame.lean`, `cupMod`; `NumberTheory/Transcendence/Geo/Cx/Fiber.lean`, `fiber`, `δ_cl`, `les`, and `Cart.lean`, `Triple.left`, `Triple.right`, `Triple.seq`, `triple` | The four probe conditions, `4t < m`, `2m ≤ n`, degree-zero/four vanishing and strict top-length bound agree. `β = −δπ`, the relative fibre differential and the shear's minus sign agree. For example, extraction lines 77–93 of ProbeLES contain the exact hypotheses; Cart lines 566–584 identify the connecting map. |
| 1.2 Scores | `LeadingCoefficient/Score.lean`, `Profile`, `net`, `runCx`, `Score`; `ScoreFiber.lean`, `run_shift`, `tame_score`; `Tests.lean`, `T`, `TΦ`, `Tame`, `pass` | Profile vanishing is in degrees 0 and 4; the net is degree 1 minus degree 3; the score reads level `m²`. The shift concludes a bijection of sets, as the roadmap says, rather than a canonical splitting of groups. |
| 1.3 Layers and bases | `LeadingCoefficient/Layer.lean`, `stabilize`; `Bases.lean`, `len_layer_tor`, `rawDet`, `val_abs`, `deep_basis`; `Heights/Reg.lean`, `BasisMod`; `RegAPI.lean`, `det_change` | Finiteness of Q, the primary exponent, both triggers and `c+t<m` agree. The basis statement uses a torsion-free B, finite quotient, an actual basis modulo torsion, and nonzero determinant. |
| 2.4 Precision and Gauss bounds | `DworkTrace/Val.lean`, `Prec`; `Poly.lean`, `Bound`, `exists_bound`, `eval`, `integrate`; `Weighted.lean`, `char_bound`, `weighted_inv` | Precision includes zero. Integration has `3d−j`, coefficient bound C and an integral evaluation point. The weighted statements retain `w≤0`, the entry cap, nonzero determinant and `Σw−r+n`. |
| 2.5 Windows and Fredholm polynomials | `DworkTrace/Matrix.lean`, `Coefs`, `winMat`, `hor`; `Window.lean`, `Dagger`, `fro`, `floorCost`, `fred`, `fred_bound`, `Columns`, `weight`, `hor_cost` | The entry is `a−pb`, not `pa−b`; the discount is `−4`, and the open window has `2M−1` elements only for positive M. Columns use the column's weight. The horizontal-cost inequality and determinant valuation agree. |
| 2.6 Finite trace and matching | `DworkTrace/Affine.lean`, `trace_formula` (extraction lines 161–172); `Teich.lean`, power-sum proof, `Rate`, `dagger`, moments and `match`; `Compare.lean`, `Match`, `cross` | Arbitrary commutative coefficient rings, a ring map, finite indices, `q>1`, `d>0`, `c<M`, all integer power sums, and increasing order in the matrix product are retained. Matching quantifies over every positive d. The cross estimate has `floorCost+e+⌊n/3⌋`. |
| 2.7 Squares and window scores | `DworkTrace/Square.lean`, `LangSES`, `profile_square`; `WinScore.lean`, `Horizon`, `win_score`; `WinCmp.lean` | Lang rows are exact and surjective on the last arrow. The square comparison is shifted by one; costs are `⌊k/2⌋`, and the window-score hypothesis covers every `0<k≤m²`. |
| 2.8 Horizon and determinant theorem | `DworkTrace/Horizon.lean`, `horizon`; `Determinants.lean`, weights and `dwork` (extraction lines 42–49) | Uniformity is eventual in m for every `M≤Hm²`, and eventual in H before m in the determinant theorem. The two matching windows, `p⁻¹`, the two blocks and the weight `(2Hm²−1)g` agree. |
| 3.9 Single levels and readout | `LeadingCoefficient/Level.lean`, `level` (extraction lines 170–198); `ReadScore.lean`, `Readout`, `readScore`; `BirchSwinnertonDyer.lean`, `single_prime`, `conclude`; `CompactSupportDuality/Splits.lean`, `Splits`, `tors`, `coker` | Exactness, injectivity, the trace identity, both triggers, `12t<m`, divisibility inside the splitting kernel, one finite primary component, finite generation and positive rationals are all retained. The eventual quantifiers are per prime, not a uniform bound over primes. |
| 3.10 Input over the torus | `LeadingCoefficient/KatoTrihan.lean`, instance of `GmKT` (extraction lines 89–133); `LFunctions/KT.lean`, `Family.leading`, `Family.KT`, `GmKT`; `LFunctions/L.lean`, `traceSum`, `IsL`; `Assembly/BirchSwinnertonDyer.lean`, `GmKT.functionBSD` (extraction lines 428–442) | Twelve inputs, including the crystal construction, occur in the instance; the assembly supplies their terms. The characteristic score, positive sign and volume cancellation match. The roadmap keeps T2 and does not claim to identify this incomplete fraction with a complete Euler product. |
| 3.12 Supplier-theorem forms | The preceding `KatoTrihan` argument, plus the current supplier sections in the table below | Replacing a by its absolute value preserves every valuation. Nine of the ten remaining inputs are supplied without an extra named class; the twisted test uses the class of cells. Thus (b) retains trace and cells, and (c) retains trace, cells and sign. |

Dwo62 was read at §2, printed pp. 19–20 (extraction lines 565–625). It defines the coefficient-selection operator and the characteristic series through finite truncation determinants; the README's counterpart paragraph makes only that comparison, not a claim that Dwork states this arbitrary-ring finite trace identity. The Numdam cover verifies *Publications Mathématiques de l'IHÉS* 12 (1962), pp. 5–68. The OCR running head on p. 19 is imperfect; its printed footer is 19.

OAI26TCD was read at §1.1, printed p. 2; §13.2, p. 63; §13.4, pp. 69–70; and reference [39], p. 77. These support each attribution in Provenance, including the direct slope calculation avoiding the leading-coefficient formula. Searches of its full text found no Bockstein, Fredholm or window-trace construction. Reference [39] verifies the Kato–Trihan venue *Inventiones Mathematicae* 153 (2003), pp. 537–592, and the attribution to p. 541; this is not direct certification of KT03. All four works have their existing manifest keys. No author-recorded manifest entry was changed.

### Computed adversarial pass

Here `len` means the length at the displayed prime, not cardinality, and the zero group has cardinality 1. Negative controls deliberately violate the stated hypothesis. Every row records values; zero and empty cases supplement the nonzero instances rather than stand in for them. All results below require no package change.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Conventions: total cardinality and length | infinite ℤ and finite ℤ/6, at ℓ=2 | `Nat.card ℤ=0`, total length 0; `len₂(ℤ/6)=1=len₂(ℤ/2)` | Finiteness is separately required; length 0 is not a finiteness criterion. | none |
| 1.1(a), probe pair | ℓ=2 and 3, m=5, G=ℤ/ℓ⁶, A=ℤ/ℓ⁵, inclusion scaled by ℓ, β multiplication by ℓ | `ker β=ℓ⁴A`; its image is `ℓ⁵G`, order ℓ. With β=id, kernel has order 1 instead of ℓ. | The kernel law excludes the wrong probe. | none |
| 1.1(b), length | Same data, κ=ev=id, t=1 | `4<5`; `len G=6`, `len A+len ker M=5+1=6`; wrong β=id predicts 5. | holds | none |
| 1.1(b), exponent steps | (m,t)=(3,1), then (2,1) | `2t+m<2m`: `5<6`, then `4<4` false; `2m−t≥m+2t`: `5≥5`, then `3≥4` false | The stated stronger bound implies both needed inequalities. | none |
| 1.1(c), reduction | G=ℤ/ℓ², m=3; boundary G=ℤ/ℓ³, m=2 | First lengths `2=2`; boundary lengths `3≠2` with `len A=m=2` | Strict inequality is necessary. | none |
| 1.1(d), Kummer sequence | X=ℤ in degree 0, a=b=2,c=4 | H¹ sequence ℤ/2→ℤ/4→ℤ/2 has middle image=kernel `{0,2}`; composite up′down is multiplication by 2. Degree-zero maps are id and multiplication by 2: image ℤ, kernel 0. | The cohomology sequence is exact; it is not a short exact sequence of complexes. | none |
| 1.1(d), zero and unit levels | X=ℤ in degree 0, a=0 or 1 | At 0: H⁰=H¹=ℤ and multiplication by 0 is zero; at 1: both groups 0 | Annihilation statement handles the total natural parameters. | none |
| 1.1(e), probes from levels | X=ℤ, ℓ=2,m=2,n=4; then n=3 | Good case: ι(1)=4 in ℤ/16, β=0, and 4 is in `4G`; bad case: ι(1)=2 in ℤ/8 is not in `4G={0,4}` | `2m≤n` excludes the bad case. | none |
| 1.1(f), top degree | X=ℤ/ℓ in degree 2, m=2,n=4 | H³ at both levels has order ℓ, length `1=1<2`; H⁴=0 | holds | none |
| 1.1(g), Bockstein/cup sign | A cocycle with res x=1 and Φ(res x)=1 | δ gives `(0,−1)`; shear gives `((0,1),(−1,0))`; β gives `((0,0),(0,1))`, equal to the two connecting maps | Both sides have coefficient +1. | none |
| 1.1(g), wrong shear | Φ=id,n=2,g=0,g′=−2,x₂=0,y₁=1 | Correct second component: `2(−1)−(−2)=0`; plus shear: `2(1)−(−2)=4` | Minus shear is necessary. | none |
| 1.2(a), profiles and score | Unit geometric frame, m=3, k=1,3,9 | `(len H¹,len H²,len H³)=(1,1,0),(3,3,0),(3,3,0)`; net at 9 is `3−0=3` | Definition distinguishes level 1 from the score. | none |
| 1.2(b), shift | Same frame; S=ℤ/ℓᵏ in degree 0, φ=id | For k=9, fib(−ℓ³) has kernel and cokernel of length 3 in degrees 0,1; R has lengths 3 in degrees 1,2 | Both sides of the shifted bijections have order ℓ³. | none |
| 1.2(c), tame score | Same frame and its shift placing T in degree 2 | First net `3−0=3`; shifted net `0−3=−3`; middle lengths both 3 | Sign and degree convention agree with the tame test. | none |
| 1.3(a), stabilisation | X=0,Q=ℤ/ℓ²,T=ℤ/ℓ³,S=ℤ/ℓ, bd multiplication by ℓ, down reduction; c=2,t=1,m=4 | `3=2−0+1`; ℓ³ kills T and `c+t=3<4` | holds | none |
| 1.3(a), other prime and infinite primary | ℓ=2,Q=T=ℤ/3,S=0,c=t=0,m=1; then T=S=ℚℓ/ℤℓ | First `0=0−0+0`, although image(bd) has order 3; second truncated length m exceeds t | Only the primary part is killed; the infinite example fails both triggers. | none |
| 1.3(b), torsion layers | X=ℤ⊕ℤ/4⊕ℤ/3, ℓ=2,c=2; then c=1 | At c=2, X[4] has order 4 and length `2=2`; at c=1 its length is 1 and `len tor X≤c` fails | holds | none |
| 1.3(c), basis and torsion | h((a,ε),b)=2ab on (ℤ⊕ℤ/2)×ℤ; change lift, then multiply generator by 3; rank 0 | Determinants `2=1·2`, `6=3·2`; empty determinant `1=1·1` | holds | none |
| 1.3(d), deep basis | X=Y=ℤ,B=ℓℤ,Q=ℤ/ℓ,h(x,y)=xy,c=r=1 | δ=`1−0=1≤1`; determinants ℓ and 1; valuations `1=0+1` | holds | none |
| 2.4(a), precision and cancellation | p=2,x=12,y=4,n=3; zero | `v(x−y)=v(8)=3`, `v(y)=2<3`, `v(x)=2`; 0 has every precision although ordinary v(0)=0 | Nonvanishing and zero conventions are correct. | none |
| 2.4(b), Gauss bound and norm | p=2,P=4(X−1) | coefficient valuations (2,2), best bound 1; radius-2 norm `max(1/4,2/4)=1/2=2⁻¹`; P(1)=0 | Holds at roots in the precision sense. | none |
| 2.4(b), nonconverse | Q=4X²−2X, x=y/2 with y integral | Q(x)=y(y−1) is even, so precision ≥1; coefficient bound is `min(1−1,2−2)=0` | Values on the disc do not imply the same Gauss bound. | none |
| 2.4(c), integration | R=(1−p⁵X,1),d=2,C=0,x=1; then p in place of p⁵ | `v gh_j=5j≥6−j` for j≥1, gh₀=0; difference −p⁵ has precision 5≥2. Bad case has v gh₁=1<5 and value precision 1<2. | holds | none |
| 2.4(d), weighted determinant | A=(p),w=t=0; then A=0,w=1 | det polynomial `1−pX` has bound 0=Σw; bad case det polynomial 1 has bound 0, not 1 | The sign condition on w is essential. | none |
| 2.4(e), inverse cost | A=(p²),w=r=2,t=0,n=2 | det valuation `2≤2−2+2`; B=1 gives AB=BA=p². Cost 1 would require B=p⁻¹. | holds; n=1 excluded | none |
| 2.5(a), matrix orientation | p=2,V=T,M=2 | Nonzero entries `(a,b)=(−1,−1),(1,0)`; trace 1. The ψ-matrix for U=T⁻¹ is its transpose. | Entry convention agrees. | none |
| 2.5(b), Fredholm polynomial and empty window | Same V; then M=0 | Fredholm polynomials `1−X` and `1−X/2`; empty determinant 1, trace 0, weight 0 | No negative window cardinality is used. | none |
| 2.5(c), bound | Same V, slope c=1 | Bounds −1 and −2 are ≥`floorCost(I,2)=−4·15=−60`; slope 0 would require 2 to divide coefficient 1 | holds | none |
| 2.5(d), columns | P=id₂,V=diag(1,p),u=p⁻¹; swap V; set u=1 | First e=(1,0),diag=(p,1); swap gives (0,1),(1,p); u=1 requires `1=p^(e₂+1)`, impossible | The nonzero columns pin the weights. | none |
| 2.5(e), horizontal cost | p=2,P=V=1,M=1,e=1,u=1/2,z=3,c=0,b=1,n=29 | H=−1, det valuation 0; fred(3)=−1/2 has valuation −1; RHS `−1+1=0`. Cost bound `−1≤−28−1−1+29=−1`; H·(−2²⁹)=2²⁹. | Both cost and determinant identity hold. | none |
| 2.6(a), finite trace | q=2,d=2,V=T,M=2; cube roots 1,ω,ω² | `tr A²=1`; sum `Σt³=3=(4−1)·1` | holds | none |
| 2.6(a), another q and boundary | q=3,d=1,V=T²,M=3,t=±1; q=2,d=1,V=T,M=1 | First `Σt²=2=2·tr A`, tr A=1; boundary sum 1 but trace 0 | c<M is necessary. | none |
| 2.6(a), noncommuting matrix | R=𝔽₂₉,q=2,d=3,M=2; coefficients C₋₁=[[2,1],[0,1]], C₀=[[0,1],[1,2]], C₁=[[1,0],[2,0]]; all seventh roots | Roots `{1,7,16,20,23,24,25}`; direct ordered product sum 23; `tr A³=24`, `7·24=23 mod 29` | holds without commuting matrix factors | none |
| 2.6(a), nonreduced coefficients | R=ℤ/4,q=2,d=1,V=1+2T,M=2,t=1 | Sum 3; diagonal trace `2+1+0=3`; multiplier q−1=1 | No reducedness or domain hypothesis is needed. | none |
| 2.6(b), Teichmüller moments | 𝔽₄; then scalar V=1 | Lifted power sums 3 if 3 divides j, otherwise 0; reduction gives 1 or 0. V=1 trace sum pᵈ−1; fraction (1−X/p,1−X) has ghost `1−p⁻ᵈ`. | Normalisation includes pᵈ. | none |
| 2.6(c), matching | Constant V=1, M≥1; then M=0, n>0 | `(pᵈ−1)−pᵈ(1−p⁻ᵈ)=0`; at M=0 discrepancy `1−pᵈ` has valuation 0 | `cn<M` excludes the empty failing window. | none |
| 2.6(d), cross estimate | Constant V=1 and its fraction, M,N≥1; p=3,d=2 | Cross expression `(1−x/p)(1−x)−(1−x)(1−x/p)=0`; multiplier `pᵈ(pᵈ−1)=72`, valuation 2=d | holds, with zero of every precision | none |
| 2.7(a), Lang row | K=0,U=ℚ,φ=id,z=2; contrast U=ℤ | On ℚ, 1−zφ=−id has kernel 0 and cokernel 0; with φ=id,z=3 on ℤ it is −2, cokernel ℤ/2 | Surjectivity is a real condition. | none |
| 2.7(b), square profile | A=(p),C=(1),u=p,v=id,k=2 | double kernel has order p, double cokernel order 1; net `1−0=1=v(p)−v(1)`; square cohomology lengths (1,1,0) | holds | none |
| 2.7(c), slot rule and empty index | p=2,m=1,z=3, a_W(α)=3α, P=diag=c=1; also I empty | Top on α is `α−3α=−2α`, matching α(1−3); inverse Frobenius would give `(2/3)α`. Empty slots: determinant 1, valuations 0, score 0. | Correct Frobenius direction and zero case. | none |
| 2.8(a), horizon | p=2,P=V=1,e=1,H=2,m=100,M=20000; L=(1−X/2,1−X) | Open-window size 39999. `v det A=39998`, `v det B=100`; difference 39898. `v L(1+2¹⁰⁰)=−101`; plus weight 39999 gives 39898. Inverse costs ≤15 and 100, both ≤5000. | Direct chain calculation agrees. | none |
| 2.8(a), numerical inequalities | β=1,m=8; also H=0 | `5<⌊64/3⌋=21`; `6+1=7≤⌊64/2⌋=32`. For H=0, M=0 and matching nonzero precision fails for V=1; for empty I all values are 0. | Eventual inequalities and empty cases are consistent. | none |
| 2.8(b), determinant weight | H=1,m=2,g=1; g=0 | `weight=7=(2·4−1)·1`; zero family has L=1, score 0 and RHS `0+0=0` | Block weight agrees with the supplier's window. | none |
| 3.9(a), single level | B=X=Y=ℤ,h(x,y)=xy,r=1,Q=T=S=0,A=E=G=ℤ/ℓᵐ,κ reduction,β=ev=ι=id,c=t=0,m>0 | Trace of b is b/ℓᵐ on both sides; `len G−len Q−mr=m−0−m=0`; RHS `0−0+v(1)=0` | All exactness and trigger hypotheses hold. | none |
| 3.9(b), readout bounds | m=1,2; then r=1,m=625,t=50,reg=y=0 | First 1<m fails; at 2, t must be ≥1 but 12t<2 fails; at 625, `600<625`, sqrt=25, `25≤50` | Small-level vacuity is explicitly separated from eventual readouts. | none |
| 3.9(c), zero frame | F=0,X=Y=Q=S=0,h=0,r=0, empty bases | determinant 1, w=0,u=0; splitting 0→Hom(0,ℚ/ℤ)=0; readout equation `0=0−0+0` | Zero rank is well-defined. | none |
| 3.9(d), forcing the rank | r=1,reg=x=y=u=0,S=0; m=625 and 676 | t=50 and 52 give `600<625`, `624<676`; readouts require `625(R−1)=0` and `676(R−1)=0`, hence R=1 | Eventual conditions force the rank. | none |
| 3.9(e), all primes | X=ℤ/3,Y=ℤ/2,S=ℤ/5,d=2,ν=3,a=5,r=R=0 | At 2: `u=1=0−0+1`; at 3: `u=−1=0−1+0`; at 5: `u=1=1−0+0`; other primes 0=0. Value `5=2·5·3/(3·2)`. | Both signs and torsion denominators agree. | none |
| 3.9(e), finite support | S=direct sum of ℤ/ℓ over all primes | Each primary length 1, but a positive rational has valuation 0 outside finitely many primes | This cannot satisfy the readouts; finiteness is not inferred from primary finiteness alone. | none |
| 3.10(a)–(c), recalled KT and normalisation | E:y²=x³−x over 𝔽₃, constant torus family | #E=4, both torsion orders 4, rank 0, d=1, #Ш=1, volume=16/3. Formula `(16/3)/16=1/3`; fraction at 1 is `(4/3)/4=1/3`. | Same value in Part IV §4.16; no change of statement. | none |
| 3.10, cancellation at p | That constant family, p=3,H=1,m=2,g=1 | Weight 7; v₃(a)=v₃(vol)=−1; w=6, len Q=6, len₃ tor Y=0, so u=0=`−1−(−1)` | Depth and window weights cancel exactly. | none |
| 3.10, zero family | All geometric groups zero | #Ш=#tor X=#tor Y=1, volume=d=1, fraction=1, lead `(0,1)`; formula `1=1·1·1/(1·1)` | No 0/0. | none |
| 3.12(a), absolute value | a=−1/3 versus +1/3 | v₃=−1 for both, every other valuation 0 for both; absolute value 1/3 | Readouts determine the magnitude, not the sign. | none |
| 3.12(b), input count | Twelve classes, remove sign and trace | 10 inputs remain: 9 supplied without another named class, 1 supplied from cells; unresolved inputs in (b)=2 | The statement retains trace and cells. | none |
| 3.12(c), sign and repaired provenance | Same constant family, and Part IV §3.9(c) | `abs(a)=1/3` plus `a>0` yields a=1/3; −1/3 fails sign. Remaining hypotheses=3. | (R₀) is a stated sufficient input at the sign's owner, not silently discharged here. | none |
| RD.6.100, semilinearity | q=2,U=T,a=T,w=T⁻¹ | `θ(T²·T⁻¹)=θ(T)=T`; `T·θ(T⁻¹)=T·1=T` | σ-direction agrees with RD.6.6. | none |
| RD.6.100(a), preserved window | q=3,c=3,M=2 | `c<(q−1)M`: `3<4`; with abs b≤1, `3 abs a≤4`, hence abs a≤1<2 | Sharper general form includes the filed c<M case. | none |
| RD.6.100(b), two variables | q=2,d=2,U=T₁+T₂,M=2; product family of cube roots | Integer matrix calculation gives tr θ²=2; multiplier 9, left 18. In the expansion, only T₁³ and T₂³ survive, giving right `9+9=18`. | Genuine multivariable trace case. | none |
| RD.6.100(b), sharpness and zero ring | q=2,d=1,U=T,M=1; then any allowed data over zero ring | Boundary: trace 0, value 1; over zero ring both sides 0 | Strict bound is needed; no domain hypothesis is hidden. | none |

For the horizon row, W sends the basis vector of index b to that of 2b, or to zero. On nonzero indices it decomposes into chains of at most 15 terms, so `2I−zW` has inverse cost at most 15. Its constant-index factor is `2−z`, a unit. The smaller matrix `I−zW` has the constant factor `1−z=−2¹⁰⁰`; its other chain blocks have unit determinant. Thus this row computes the costs and valuations directly, without assuming the horizon theorem to test itself.

The n-variable addition's cyclic-exponent argument was also checked symbolically: for `k_r=q a_r−a_(r+1)`, the weighted sum is `(qᵈ−1)a₀`; conversely divisibility gives a unique closed sequence with each coordinate bounded by `c/(q−1)<M`. This proves the general commutative-ring identity without dividing in the coefficient ring. The only divisions are by the positive integer `qᵈ−1` in the integer exponent calculation. The addition therefore remains valid with nilpotents, in positive characteristic and with empty matrix index sets.

### Library and duplication audit

I searched by objects as well as names: primary components and finite-length arguments, derived reduction and Bocksteins, weighted determinants, Laurent-window matrices and trace formulas, frames and window comparisons, and the torus leading-term statement. This included the pinned libraries, main, the open roadmap heads through `roadmaps grep`/`roadmaps show`, and the board packages. Main has no FunctionFieldLeadingTermsPartIII roadmap to be duplicated. No open head changes this roadmap, drops a cited id or competes for the added RD.6.100 id.

The following declarations were opened at the pins; line numbers identify this review's reading, not new locators to insert into the roadmap:

| pinned file and line | declaration or definition | relevance and limit |
|---|---|---|
| `Mathlib/Algebra/Polynomial/Laurent.lean`, 532 | `LaurentPolynomial.eval₂` | Evaluation along a ring homomorphism at a unit; the trace theorem needs no extra analytic carrier. |
| `Mathlib/GroupTheory/Torsion.lean`, 371 and 450 | `torsion`, `primaryComponent`, with their additive versions from `to_additive` | The primary component is the subgroup of elements killed by some power. Neither definition includes finiteness. |
| `Mathlib/LinearAlgebra/Matrix/Charpoly/Coeff.lean`, 290 | `Matrix.charpolyRev` | The native reversed characteristic polynomial used by 2.5. |
| `TauCeti/LinearAlgebra/Matrix/Charpoly/Reverse.lean`, 172 | `Matrix.eval_charpolyRev_eq_det_one_sub_smul` | Evaluation is the determinant of `1−tA`; it supplies the evaluation step, not the weighted bound. |
| `Mathlib/LinearAlgebra/FreeModule/Finite/CardQuotient.lean`, 85 | `Submodule.natAbs_det_basis_change` | Finite free, equal-rank lattice index; 1.3(d) first obtains this situation from its finite quotient. |
| `Mathlib/GroupTheory/IndexNSmul.lean`, 39 | `AddSubgroup.index_range_nsmul` | Index is `n^finrank` for a finite free ℤ-module, the quotient occurring in 1.3(d). |
| `Mathlib/Algebra/Homology/HomotopyCategory/Triangulated.lean`, 179 | `HomotopyCategory.mappingConeCompTriangleh_distinguished` | Triangle of a composite; does not assert degreewise exactness of the three Kummer complexes. |
| `Mathlib/Algebra/Homology/HomotopyCategory/HomologicalFunctor.lean`, 34 | Homological instance for `HomotopyCategory.homologyFunctor` | Supplies the long exact homology sequence used with that triangle. |
| `TauCeti/Algebra/Homology/HomotopyCategory/MappingCocone/Relative.lean`, 55; `Homotopy.lean`, 47; `Basic.lean`, 238 | `CochainComplex.mappingCocone.relativeCoordinates`, `mapOfHomotopy`, `acyclic_mappingCocone_id` | Native fibre coordinates, maps and the identity fibre. The second-coordinate sign was compared with the source and supplier. |
| `Mathlib/FieldTheory/Finite/Basic.lean`, 290 | `FiniteField.sum_pow_units` | Finite-field power sums; the README proves the lifted Witt-vector identity separately. |
| `Mathlib/RingTheory/WittVector/Domain.lean`, 113 | `WittVector.instIsDomain` | Applies to the finite-field coefficients of 2.6(b); the arbitrary-ring trace theorem does not use it. |
| `Mathlib/NumberTheory/Padics/PadicNumbers.lean`, 1077 | `Padic.valuation_ratCast` | Compatibility for rational values at a prime. |
| `Mathlib/RingTheory/Polynomial/GaussNorm.lean`, 59, 175 and 281 | `Polynomial.gaussNorm`, `isNonarchimedean_gaussNorm`, `gaussNorm_mul` | Positive radius and a nonarchimedean absolute value give exactly the norm comparison used in 2.4. |
| `TauCeti/RingTheory/Dagger/WeakCompletion/Basic.lean`, 222 | `TauCeti.Dagger.weakCompletion` | A subalgebra construction; it does not supply the Laurent coefficient/evaluation interfaces and window comparison needed to state 2.8. |
| `TauCeti/Algebra/Homology/CochainComplex/NormalizedDecalage/Bockstein.lean`, 70–79 | `CochainComplex.bockstein` | Requires termwise regularity and uses quotient complexes. It is not the arbitrary-complex derived Kummer probe theorem or its shear comparison. |
| `TauCeti/Analysis/Normed/Operator/RowCompact/WeightedSubst.lean`, 50–95 | `norm_matrixCoeff_weightedSubstCLM_le`, `isRowCompact_weightedSubstCLM` | Analytic compactness for weighted substitutions on restricted power series; no finite Laurent trace/readout theorem. |

These inputs are cited rather than duplicated as new Lean targets. Neither retained theorem is an instance of a pinned theorem found by the object search or the near-match search. The four local identifiers attributed to this package are exactly `windowMatrix`, `dwork_trace_formula_window`, `Readout` and `readouts_at_every_prime`, all declared in Suggested.lean. Source declaration names elsewhere are explicitly locators or mathematical notation, not promised local APIs.

Overlap check: read FunctionFieldLeadingTerms (pull request 9842), CrystalsAndSyntomicWindowsPartVI (9837), FunctionFieldLeadingTermsPartII (9869), FunctionFieldLeadingTermsPartIV (9893), and CrystalsAndSyntomicWindowsPartV (9838); the main-vocabulary and result/heading lists contain no further roadmaps. Shared objects and owners: fractions, leads, families, L-fractions, inversion costs, sign, cells and the twisted test — FunctionFieldLeadingTerms; frames, squares, slots and window comparisons — CrystalsAndSyntomicWindowsPartVI; arithmetic and depth packages — FunctionFieldLeadingTermsPartII; leading values, KT(f), torus and transfer classes — FunctionFieldLeadingTermsPartIV; crystalline trace — CrystalsAndSyntomicWindowsPartV. Part III owns the probe/score/readout arguments and the proof of the torus class under these inputs, not their constructions. No duplicate owner remains.

### Supplier resolution

Heads read: FunctionFieldLeadingTerms, pull request 9842, `8ed44a0`; FunctionFieldLeadingTermsPartII, 9869, `2ed5406`; PartIV, 9893, `17cf8a3`; CrystalsAndSyntomicWindows, 9840, `aac8f86`; its PartIII, 9802, `a0af173`; PartIV, 9807, `50f0c0d`; PartV, 9838, `513efd4`; PartVI, 9837, `bf1adea`; PartVII, 9849, `8baeff7`; AbelianDualityOnTori, 9832, `149600b`; NeronModelsAndHeights, 9780, `5ba7b08`; its PartII, 9835, `37595dd`; DivisorClassesOnSurfacesOverFiniteFieldsPartIII, 8864, `f01f9a3`; AbelianDualityAndLiftingPartII, board pull request 48255, `265e022`. The p-adic supplier was read on main. These are readings of the texts at those heads, not reliance on the previous round's heads.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1(d)–(g), 1.2 | CrystalsAndSyntomicWindowsPartVI §§0.8 and 1.1 | yes | yes | Relative fibre coordinates, frames, goodness and double connecting cup operation; §1.1 begins at its README line 357. |
| 1.2 | FunctionFieldLeadingTerms §5.16 | yes | yes | Tame frames and the finite twisted-kernel test; it does not already state this roadmap's score theorem. |
| 1.3 | NeronModelsAndHeightsPartII §3.3 | yes | yes | Rational height and bases modulo torsion, clause (d). |
| 2.4 | FunctionFieldLeadingTerms §§1.1 and 3.10 | yes | yes | Newton recurrence and general inversion cost. |
| 2.5 | CrystalsAndSyntomicWindows §1.1 | yes | yes | Coefficient rings, supports and the open integer window. |
| 2.5 | FunctionFieldLeadingTerms §3.10 | yes | yes | Cost is the existence of a two-sided inverse after multiplying by a prime power. |
| 2.6 | CrystalsAndSyntomicWindows §1.1 | yes | yes | Laurent coefficients, reduction, Teichmüller evaluation, Witt properties and support, clauses (d), (e), (f), (j). |
| 2.6 | FunctionFieldLeadingTerms §§1.1 and 1.2 | yes | yes | Ghosts, Newton recurrence and `gh_d det(1−XA)=−tr A^d`; §1.2 begins at line 216. |
| 2.6 | PadicDifferentialEquationsAndRigidCohomology Layer RD.6, addition RD.6.100 | yes, package unit | yes | Case n=1 of the supplied arbitrary-ring theorem; C01 concerns only the needs citation after insertion. |
| RD.6.100 | PadicDifferentialEquationsAndRigidCohomology §RD.6.6 | yes, main line 11177 | yes | Identity defining a Dwork operator. The addition's trace formula is proved by the finite expansion above, not borrowed from a cohomological trace theorem. |
| 2.5/2.6 counterpart prose | PadicDifferentialEquationsAndRigidCohomology §§RD.6.5, RD.6.23 and RD.6.26 | yes, main lines 11161, 11575, 11633 | yes | Nuclear Fredholm determinants, rigid Lefschetz and Monsky–Washnitzer formulas; comparison only. |
| 2.7 | CrystalsAndSyntomicWindowsPartVI §§0.8, 2.3 and 3.6 | yes | yes | Squares have degrees 0,1,2 and differential `(y,z)↦right y−bot z`; slots use inverse Witt Frobenius as their endomorphism, with forward Witt Frobenius in the row rule. |
| 2.7 | CrystalsAndSyntomicWindows §1.1 | yes | yes | Witt Lang exactness and a unit α with `a_W α=z_m α`, for m>0. |
| 2.7 | FunctionFieldLeadingTerms §3.10 | yes | yes | Double-kernel/double-cokernel length at cost `⌊k/2⌋`. |
| 2.8 | CrystalsAndSyntomicWindows §1.1 | yes | yes | Common support for a finite matrix and its two-block diagonal. |
| 2.8 | CrystalsAndSyntomicWindowsPartVI §3.6 | yes | yes | Clause (d) is exactly the window comparison assumed for each positive level. |
| 2.8 | FunctionFieldLeadingTerms §1.3 | yes | yes | Eventual valuation growth at the probe values; used to dominate linear growth by a quadratic bound. |
| 3.9 | CrystalsAndSyntomicWindowsPartVI §1.1 | yes | yes | Good frames and cup operations used by the shear. |
| 3.9 | AbelianDualityOnTori §2.6 | yes | yes | Clause (b): surjection with kernel divisible within itself; torsion lifting and cokernel identification. |
| 3.9 | FunctionFieldLeadingTerms §3.10 | yes | yes | Integral matrix kernel length after the height matrix has been shown integral and nonzero. |
| 3.10 | CrystalsAndSyntomicWindows §1.1 | yes | yes | GW, coefficients and moments' coefficient rings. |
| 3.10 | CrystalsAndSyntomicWindowsPartIV §3.4 | yes | yes | Crystal theory in (g), its construction in (h), and the model matrices; a construction, not a free Prop placeholder. |
| 3.10 | CrystalsAndSyntomicWindowsPartV §2.2 | yes | yes | Clause (e), the crystalline trace identity under six inputs; it remains a class hypothesis here. |
| 3.10 | CrystalsAndSyntomicWindowsPartVI §§1.1, 3.6 and 3.7 | yes | yes | Condition frames, WinCmp and the comparison constant C. |
| 3.10 | AbelianDualityOnTori §2.6 | yes | yes | The splitting used in 3.9(c). |
| 3.10 | NeronModelsAndHeights §§1.1 and 3.4 | yes | yes | The line's two ends and the volume, including tangent denominators and Euler characteristic. |
| 3.10 | NeronModelsAndHeightsPartII §§1.1 and 3.3 | yes | yes | Geometric, not arithmetic, Frobenius trace; rational heights and positive regulators. |
| 3.10 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §§1.2 and 2.3 | yes | yes | Sha as the intersection of restriction kernels, and its torsion property; §1.2 begins at line 165, §2.3 at 344. |
| 3.10 | FunctionFieldLeadingTerms §§1.1, 1.3, 1.5, 1.26, 1.27, 3.10, 5.16 and 5.20 | yes | yes | Fractions/leads, rationality/sign classes, L-fractions, families, cost and tame twisted test. Families are §1.27, not a nonexistent Part II section. |
| 3.10 | FunctionFieldLeadingTermsPartII §§3.9 and 4.13 | yes | yes | All arithmetic data of 3.9(c), and good-depth order/exponent estimates. |
| 3.10 | CrystalsAndSyntomicWindowsPartVII §§1.1 and 3.7 | yes | yes | Deep conditions in (h), tails at every positive level and depth above a fixed multiple of that level. |
| 3.10 | FunctionFieldLeadingTermsPartIV §§4.16 and 4.17 | yes, lines 854 and 898 | yes | Same family, generic duality, finite-primary and finite-generation conditions, every height/regulator; the leading value and torus class have this earlier owner. |
| 3.10 | AbelianDualityAndLiftingPartII 1.2 | yes, board | yes | Clause (e), universal vector extension; C02. |
| 3.10 | AbelianDualityAndLiftingPartII 3.5 | yes, board | yes | Clause (e), the model class over the indicated henselian pair; C02. |
| 3.12 | CrystalsAndSyntomicWindowsPartIII §1.1 | yes | yes | Weak universality, with no remaining named class in its assembled form. |
| 3.12 | CrystalsAndSyntomicWindowsPartIV §3.4 | yes | yes | Clause (h) constructs the crystal theory from that universality. |
| 3.12 | CrystalsAndSyntomicWindowsPartV §2.2 | yes | yes | Clause (e) is the retained trace hypothesis for this crystal theory, not a theorem with its six inputs erased. |
| 3.12 | CrystalsAndSyntomicWindowsPartVI §3.7 | yes | yes | Clause (g) supplies the comparison with its constant and all positive levels. |
| 3.12 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §2.3 | yes | yes | Clause (a) supplies torsion, the only part of the Sha class used. |
| 3.12 | FunctionFieldLeadingTerms §§1.3, 2.7, 4.23 and 5.20 | yes | yes | Nonzero lead; cells remain a hypothesis at §2.7(e); §4.23(d) gives rationality; §5.20(c) gives the twisted test from cells. |
| 3.12 | FunctionFieldLeadingTermsPartII §§3.12 and 4.21 | yes | yes | Clause (b) of each supplies the arithmetic and depth package without an extra named class. |
| 3.12 | CrystalsAndSyntomicWindowsPartVII §3.7 | yes | yes | Clause (e) supplies deep tails without a named class. |
| 3.12 | FunctionFieldLeadingTermsPartIV §§4.16 and 4.17 | yes | yes | Imports the same conclusion objects as 3.10, without a reverse dependency. |
| 3.12 | AbelianDualityAndLiftingPartII 1.2 | yes, board | yes | Universal vector extensions, clause (e); C02. |
| 3.12 | AbelianDualityAndLiftingPartII 3.9 | yes, board | yes | The model theorem with no named class; C02. |
| 3.12 status; revised prose | FunctionFieldLeadingTermsPartIV §§3.9(c), 2.3(c), 4.10(e), 4.10(f), 5.14 | yes | yes | Sign from (R₀); Euler product under the polynomial hypothesis; restored ends and regulator scaling; assembly provenance. None is silently an input to the twelve-class proof. |

The addition belongs at the end of the supplier's trace layer, uses the next available id RD.6.100 and follows RD.6.6's semilinear identity. It does not replace any old section or attach a claim of completed formalisation. It is more general than the one-variable consumer: any commutative ring, n variables and the sharper bound `c<(q−1)M`, with the filed bound `M>c` explicitly retained. The manifest has exactly that addition; no Lean declarations are supplied for it, consistently with this supplier's treatment of these sections. There is no residual supplier gap.

Mechanical dependency-check output:

```text
depcheck: 168 roadmaps, 1162 edges, 0 problem(s)
```

Mechanical section-check output:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: CrystalsAndSyntomicWindowsPartVI (#9837 at bf1adea); FunctionFieldLeadingTerms (#9842 at 8ed44a0); NeronModelsAndHeightsPartII (#9835 at 37595dd); CrystalsAndSyntomicWindows (#9840 at aac8f86); AbelianDualityOnTori (#9832 at 149600b); CrystalsAndSyntomicWindowsPartIV (#9807 at 50f0c0d); CrystalsAndSyntomicWindowsPartV (#9838 at 513efd4); NeronModelsAndHeights (#9780 at 5ba7b08); DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3); CrystalsAndSyntomicWindowsPartVII (#9849 at 8baeff7); FunctionFieldLeadingTermsPartII (#9869 at 2ed5406); FunctionFieldLeadingTermsPartIV (#9893 at 17cf8a3); CrystalsAndSyntomicWindowsPartIII (#9802 at a0af173)
sections: 0 finding(s) against c1ba5f8d3461 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD, CYCLE, HELD, unresolved section, missing needs line or `moved:` line was returned. The Part IV edge is downward: `merge-order/ORDER.txt` puts Part IV at line 565 and Part III at line 568. The two unresolved leads from citation resolution were read and resolved as the unapplied addition and the board supplier described above; neither is an absent mathematical input.

### Lean acceptance test and downstream use

Elaboration with `lake env lean` from the pinned content checkout succeeded. Its only warnings were `declaration uses 'sorry'`, at Suggested.lean 59:8 and 90:8. There are no sorry-valued data, options, substitute predicates for unavailable constructions or invalid imports. No Tau Ceti import required a build.

I appended `#check @name` for all four declarations to a separate copy and elaborated it. No binder was lost. In particular the trace theorem retains both commutative-ring structures, finite index types, `1<q`, `c<M`, `0<d`, the support condition and all integer power sums. The readout theorem retains finite generation of X and Y, torsion of S, the finite primary component at a prime, positivity of a,d,ν and the eventual hypothesis at every prime. These are the README's generalities. The Readout definition itself does not claim to prove anything at composite ℓ; its uses quantify over primes.

The one-tactic probe was run on both admitted theorems on a copy: `rfl`, `simp` and `infer_instance`, each required to close the goal, all failed. The object search and inspection of the returned near-match types supplied no single lemma for an `exact` proof: List product/range lemmas do not give the trace identity, and primary-component lemmas do not infer the all-prime eventual readout conclusion. Neither theorem restates a definition, computes a boundary case or mirrors a Check. There is no padding to delete.

| headline from the Summary | Suggested.lean treatment | result |
|---|---|---|
| Readouts at every prime, 3.9(e) | `readouts_at_every_prime`, using `Readout` | Stated at the pins, with the actual groups and valuations. |
| Finite Dwork trace formula, 2.6(a) | `dwork_trace_formula_window`, using `windowMatrix` | Stated at the pins on native Laurent polynomials and units. |
| Determinant theorem at p, 2.8(b) | Named as not statable in the module docstring | The pins have weak completion but lack the required coefficient/evaluation interface, frames, scores and WinCmp. No stand-in is substituted. |
| Torus input, 3.10 and 3.12 | Named as not statable in the module docstring | The family with its Néron models, cohomological Sha, heights, volumes and the named classes is planned by the cited roadmaps, not a usable pinned library interface. Their Suggested files cannot be imported as libraries. |

Downstream use: readouts at every prime, 7 clauses: finitely generated X,Y → `AddGroup.FG`; torsion S → `IsAddTorsion`; one finite primary component → `AddCommGroup.primaryComponent` and explicit `Finite`; positive a,d,ν → 3.9(e); finite-level predicate → 3.9(b)/`Readout`; eventual quantifier → `Filter.atTop`; rank, finiteness and exact rational value → `readouts_at_every_prime`. The elaborated signature supplies every clause.

Downstream use: finite Dwork trace formula, 6 clauses: ring map and Laurent matrix → Mathlib `LaurentPolynomial`/`eval₂`; truncated operator → `windowMatrix`; support and strict window bound → 2.6(a); finite unit family with all integer power sums → 2.6(a), with instance 2.6(b); ordered product → 2.6(a); trace identity → `dwork_trace_formula_window`, derived from RD.6.100. The elaborated signature needs no unmentioned topology or domain assumption.

Downstream use: torus leading-term theorem, 12 clauses: family → FunctionFieldLeadingTerms §1.27; fraction and lead → its §§1.26 and 1.3; Sha and torsion → DivisorClassesOnSurfacesOverFiniteFieldsPartIII §§1.2 and 2.3; height/regulator → NeronModelsAndHeightsPartII §3.3; volume → NeronModelsAndHeights §3.4; score at p → 2.8(b), using the comparison at CrystalsAndSyntomicWindowsPartVI §§3.6–3.7; scores at other primes → 1.2(c) and FunctionFieldLeadingTerms §§5.16, 5.20; arithmetic/depth data → FunctionFieldLeadingTermsPartII §§3.9, 4.13; finite-level readout → 3.9(c); global conclusion → 3.9(e); reduced hypotheses → 3.12 and the supplier table, retaining cells, trace and sign; conclusion's definition → FunctionFieldLeadingTermsPartIV §§4.16(b), 4.17(a). The unavailable pinned carriers prevent a native Lean statement of this last headline; both statable headlines were elaborated directly, rather than encoded through these missing carriers.

### Fidelity to the filed text

Comparison is with the filed text, board issue 45412. The statuses and quantifier order of §§1–10 remain those filed. Source-file line locators have become declaration locators, without changing the source version or theorem. The table distinguishes an authorised earlier mathematical correction from a new departure.

| filed section, board issue 45412 | package location | comparison |
|---|---|---|
| §1 Probes and Bocksteins | 1.1(a)–(g) | reworded; all conditions and the minus sign retained |
| §2 Scores | 1.2(a)–(c) | reworded; the set-bijection conclusion and level m² retained |
| §3 Layers and bases | 1.3(a)–(d) | reworded; both stabilisation triggers and the bound c·r retained |
| §4 Precision and Gauss bounds | 2.4 | corrected: F01 of design round 3, applied in the next repair; the inaccurate valuation-at-zero gloss is precision, with the actual coefficient definition unchanged |
| §5 Windows and Fredholm polynomials | 2.5 | reworded; counterpart remarks moved beside the statements, not removed |
| §6 Finite Dwork trace and matching | 2.6 and addition RD.6.100 | reworded; one-variable theorem keeps c<M; the general addition includes the filed M>c case explicitly beside its sharper bound |
| §7 Squares and window scores | 2.7 | reworded; comparison and every positive k≤m² retained |
| §8 Horizon and determinant theorem | 2.8 | reworded; eventual H, then eventual m, and uniform M bound retained |
| §9 Single levels and readout | 3.9 | reworded; all exactness, sign, positivity and eventual hypotheses retained |
| §10 Input over the torus | 3.10 | corrected: F01 and F02 of package round 2, carried as corrected; families and L-fractions cited at FunctionFieldLeadingTerms §§1.27 and 1.26; same twelve-class T2 theorem |
| §10 citations of TransferToTheTorus §1(d), (e) | 3.10(b), (c), contracts | cited: FunctionFieldLeadingTermsPartIV §§4.16(b), 4.17(a), where the board placed those statements; the recalled torus specialisation has the same hypotheses and value |
| §11 The manuscript | Provenance | moved and reworded; the conditional Kato–Trihan attribution and incomplete/complete distinction retained, with current Part IV locators |

The filed conventions' length and zero-valuation slips remain corrected as recorded by the earlier reviews; no false “finite iff total length finite” assertion was restored. The opening end goal is still finite Sha and the rank/leading-coefficient formula over global function fields, through the named family, rather than merely the next local consumer.

Filed text: 11 sections compared; departures: none.

### Beyond the filed text

The additions are the supplier-theorem variants 3.12, discriminating Checks (including zero-value precision, the converse Gauss-bound failure and nonexact degreewise Kummer maps), the Gauss-norm comparison, Dwork's finite-truncation counterpart, the sharper n-variable window bound with its proof, and the native-carrier Lean acceptance statements. They do not replace a filed headline. The trace and readout signatures express the filed theorems; 3.12 is an additional theorem whose remaining hypotheses were checked against their owners.

### Source independence, research and scope

The wording comparison covered the eleven sampled target passages and seven further passages: the finite-length convention, fibre convention, finite-truncation counterpart, the manuscript's introduction attribution, its leading-coefficient/slope attribution, and both Lean theorem docstrings. The prose is independently expressed. Shared formulas, standard names and the fixed list of mathematical hypotheses are unavoidable mathematical content; no copied prose passage, figure, table of examples or numerical dataset was found. The adaptation of the Readout declaration is separately recorded for the human reviewers.

The source with the most layer locators is OAI26lib: 12 of 13 source-locator blocks in Layers 1–3. It is a formal library organised into files, not a monograph with chapters. I compared the named files and their declarations with this roadmap's three mathematical layers, and also read the contents of OAI26TCD (printed p. 7). That manuscript's sections 2–12 concern matrix-rank tests and the geometric surface construction; its §§13–14 concern BSD and the main theorem. They do not supply this roadmap's section arrangement. Here the needs force probes before scores/readouts, precision before window bounds, trace matching before the horizon, and both chains before the torus input. This is a dependency organisation, not a renamed run of manuscript chapters.

Source independence: 18 passages compared with 3 sources (OAI26lib, OAI26TCD, Dwo62), no copied prose found; largest share OAI26lib, 12 of 13 layer source-locator blocks; its file organisation and OAI26TCD's contents compared: independent. KT03 remains uncertified and was not read.

Research link: OpenAI (2026), OAI26lib's KatoTrihan instance and BSD assembly, uses these finite-level arguments for the torus input to function-field BSD. OAI26TCD §§1.1 and 13.2 connect that input to Kato–Trihan (2003). Dwork (1962), §2, gives the characteristic-series background for the finite-window analysis; the README states these connections with their limits.

Scope: in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the OpenAI formal development's non-refereed source and research fit. The field is arithmetic geometry. Dwork's Publications Mathématiques IHÉS 12 (1962) venue was read; OAI26TCD reference [39] verifies Kato–Trihan's Inventiones Mathematicae 153 (2003) citation. Native group, matrix, cohomology and p-adic APIs provide the lowest layer.

The headline statements and specialised central notions were found in the OpenAI development itself, so the scope decision applies to them, not merely to neighbouring background. The source author is OpenAI; no evidence in the reviewed package attributes these statements to its operator. No additional scope issue outside that decision was identified.

## Not verifiable

- LeanSearch returned HTTP 500 for these declarations. Duplication was checked through the local pinned sources, object searches and the returned Loogle types instead.
- KT03 is settled as uncertified/paywalled. Its mathematical text was not inspected; the secondary attribution and bibliographic locator were checked in OAI26TCD. No renewed source request is made.
- The external OpenAI development was inspected as source text, including the relevant closed terms, but not built. The passing elaboration reported above is for this package against the pinned Mathlib and Tau Ceti, not a claimed rebuild of OAI26lib.
- The two non-statable headlines cannot be elaborated as native pinned signatures until their cited carriers and interfaces are implemented. Their precise propositions and dependencies were checked in the README and current suppliers; no weaker Lean substitutes were accepted.

No automatic dependency or section-check result was set aside as a false positive. The two citation-resolution leads have the concrete providers recorded in C01 and C02.

## Source issues

- none

## For the human reviewers

- `packages/FunctionFieldLeadingTermsPartIII/Suggested.lean`, line 76, retains the name, binder order and mathematical predicate of OpenAI's `lean/OAI/AlgebraicGeometry/FunctionFieldBSD/LeadingCoefficient/ReadScore.lean`, `Readout` (OAI26lib). The manifest records Apache-2.0; please decide the attribution requirements for this adapted declaration.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "3d2d4ec205a4c334f4a815f4e0ba71ed03347cc5", "job": "REV-PKG-FunctionFieldLeadingTermsPartIII~6", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-3"} -->
