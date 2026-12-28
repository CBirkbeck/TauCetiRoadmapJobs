<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48360#issuecomment-8145251227 -->
Review (codex) of ae1a0a1

Verdict: needs_changes

**Source independence:** 20 passages compared with 3 sources, including the eleven sampled sections and five further definition/route passages, plus the Dwork counterpart and three provenance passages; no copied prose found. OAI26lib supplies 11 of the 12 locator groups attached to the numbered sections, Dwo62 the remaining group. The OAI26lib module arrangement was compared: Layers 1 and 3 both use LeadingCoefficient, Layer 2 uses DworkTrace, and §3.12 is an additional application. The order is forced by the probe-to-score and bound-to-window-to-square dependencies, then the all-prime readout; it is not a reproduction of one source's contents.

**Research link:** The torus leading-term calculation feeds function-field BSD as explained in OAI26TCD (OpenAI, 2026), §§1.1, 13.2 and 13.4, and in the OAI26lib assembly. Kato–Trihan (2003) supplies the published conditional BSD context; Dwork (1962), §2, supplies the trace/determinant background. This connection is supported by the opened texts and the README's provenance.

**Scope:** in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed OpenAI formal development's publication, personal-mathematics and fit tests. The field is arithmetic geometry; its stated targets feed BSD. Dwork, Publications Mathématiques IHÉS 12 (1962), was read; Kato–Trihan, Inventiones Mathematicae 153 (2003), was identified in OAI26TCD's bibliography. The pinned lowest-level ingredients are listed above.

1. **F01** (P2) The column relation does not determine the exponents on zero columns.

   The last Check of §2.5 would lead an implementer to assert uniqueness that the column relation does not imply. In `packages/FunctionFieldLeadingTermsPartIII/design/README.md`, lines 543–546, the second block ordering is said to satisfy the relation “only with” the exchanged exponents, and the choice `u = 1` is excluded. Take two singleton blocks and `P = V = 0` over `ℤ_2`. Both block orderings give this same `V`, and the defining equality is `0 = u·0·2^e_j = 0` for every allowed exponent, including `e = (0, 0)` and `u = 1`. The source definition likewise has no nonzero-column assumption: OAI26lib, `DworkTrace/Window.lean`, `Columns`, lines 106–108.

   Make this particular Check use `P = id` on two singleton blocks, keeping the general definition and theorem unchanged. Then, at `p = 2`, `V = diag(1, 2)` and `u = 1/2` give the two equations `1 = 2^(e₁−1)` and `1 = 2^e₂`, forcing `(1, 0)`; reversing `V` forces `(0, 1)`. For the first ordering with `u = 1`, the second equation instead requires `1 = 2^(e₂+1)`, impossible for a natural exponent. A sentence that zero columns do not determine their weights preserves the counterexample as a negative control.

2. **F02** (P2) The constant-matrix example fails at the empty window and at level zero.

   The first example after §2.8 asserts matching at every window and valuation `−1 − m` without either necessary boundary restriction (`packages/FunctionFieldLeadingTermsPartIII/design/README.md`, lines 761–762). At `p = 2`, window radius `M = 0` and trace degree `d = 1`, the window trace is zero. For `L = (1 − X/2, 1 − X)`, `gh₁(L) = 1/2`, so the matching discrepancy is `(2−1)·0 − 2·(1/2) = −1`, of valuation zero, rather than precision at least one. At `m = 0`, evaluation is at `2`: the numerator vanishes and the denominator is `−1`, so `L(2) = 0`. Its total valuation is zero under the stated convention, not `−1` (Mathlib, `NumberTheory/Padics/PadicNumbers.lean`, `Padic.valuation_zero`, line 1062).

   State the example for `M ≥ 1` and `m ≥ 1`. The first restriction already appears in the matching Check of §2.6, lines 626–630. For such a window, the constant matrix has one fixed monomial and trace one, giving discrepancy zero in every positive degree. For `m ≥ 1`, the numerator is `(p−1−p^m)/p`, of valuation `−1`, and the denominator has valuation `m`; for example `p = 2`, `m = 1` gives `L(3) = 1/4` and valuation `−2`. Retain the empty-window and zero-level calculations as the boundary controls.

**Summary.** The design needs two corrections to false examples: the column relation does not determine weights on zero columns, and the constant-matrix example needs a nonempty window and a positive level. The earlier primary-part error is repaired; the earlier supplier-admission finding retains its settled disposition, with the unavailable texts recorded below. There are two small corrections and no format notes.

## C01 — The arbitrary-point evaluation formula has a different pinned declaration.

The reference accompanying the determinant factorisation in §2.5, line 522, names `Matrix.eval_charpolyRev`; that Mathlib lemma evaluates only at zero (`Mathlib/LinearAlgebra/Matrix/Charpoly/Coeff.lean`, line 327). The required formula is already `Matrix.eval_charpolyRev_eq_det_one_sub_smul` in `TauCeti/LinearAlgebra/Matrix/Charpoly/Reverse.lean`, line 172, over a commutative ring and a finite index type. For `A = (2)` and evaluation at `3`, it gives `−5 = det(1−3A)`, whereas the cited lemma gives the separate value `1` at zero. Cite the Tau Ceti declaration here and in the associated Needs, ownership and supplier entries (lines 529, 1155 and 1179). The mathematical formula needs no change.

## C02 — The acceptance-test paragraph lists an available weak completion among the missing carriers.

The paragraph at lines 149–151 says that the pinned libraries do not carry the weak completion. At this pin, `TauCeti.Dagger.weakCompletion` is defined for a finitely generated algebra over a commutative ring in `TauCeti/RingTheory/Dagger/WeakCompletion/Basic.lean`, line 222. Its definition uses the degree-growth subset of the adic completion, defined at line 100; it is the carrier already cited for `GW` by `packages/CrystalsAndSyntomicWindows/design/README.md`, §1.1(c), lines 153–160. Remove the weak completion from this list and retain the actual missing frame, comparison and arithmetic interfaces as the reasons applicable to the individual headlines. This does not claim that having this one carrier makes the determinant headline statable today.

## Earlier findings and repairs

I checked the two earlier findings, three corrections and one notation note before making the new pass. Their identifiers below are those of the earlier report, not new findings.

| Earlier item | Disposition | Current passage and verification |
| --- | --- | --- |
| F01, supplier availability and the claims of §3.12 | Partly repaired; admission request settled as not actionable in this package | §3.12(b), lines 992–1000, now explicitly says “and, in place of the ten other classes … the theorems of their homes that the route names”; (c), lines 1002–1003, also assumes those theorems. This makes the logical application conditional on the named inputs. Five supplier texts still cannot be opened in the supplied heads. The repair's distinction between intake admission and editing this design is valid; I do not re-raise that admission request. Claims about the availability and unconditional proofs at those five homes remain unverified, not certified here. |
| F02, primary part of the image of `bd` | Repaired | §1.3(a), lines 359–363, now gives “`image(bd) ∩ T[ℓ^m] = image(bd)[ℓ^∞]`”, identifies this as the image of `Q[ℓ^∞]`, and uses its length. For `ℓ = 2`, `Q = T = ℤ/3`, the kernel and primary image are both zero. For `Q = T = ℤ/12`, `c = 2`, `m = 3`, both have order four. |
| C01, dagger comparison | Repaired | The planned addition, lines 1294–1295, says “the identity that defines a Dwork operator in §RD.6.6, there over a dagger algebra with a Frobenius lift”. §2.5(a), lines 492–495, places its analytic extension on overconvergent Laurent series over `ℚ_p`. Neither calls the Laurent polynomial ring a dagger algebra. |
| C02, statability of three intermediate statements | Repaired at design stage | Lines 152–154 explicitly call §3.9(a), §2.6(d) and §2.8(a) “statable on the same carriers” and explain their exclusion as intermediate route steps. There is no Lean file to test at this stage. New C02 above concerns the separate library-availability claim. |
| C03, inversion-cost prerequisite of §2.5 | Repaired | The Needs line 528 names “FunctionFieldLeadingTerms §3.10”; the layer Dependencies at lines 768–769 and target `2.5e` in the plan carry the same input. Its existence in this checkout is among the supplier limitations below. |
| N01, code-font notation | Repaired | Lines 136–138 distinguish the displayed mathematical notation from proposed Lean declaration names. The design's notation therefore makes no claim that a Suggested file already declares these names. |

The repeated-pattern search covered the other primary-component uses, all column-weight uses, the two constant-matrix examples, dagger comparisons and the acceptance-test paragraph. The column-weight Check was already present in the earlier review's computed table; its zero-column case was missing there. Its old “true” verdict cannot cover that case. Similarly, the earlier constant-matrix computation did not test `M = 0` or `m = 0`.

## Verified sound

The design has 42 plan targets in three mathematical layers, eleven sampled numbered sections including the added §3.12, and one planned supplier addition. I read all statements, routes, Checks and Needs lines, compared the sampled source signatures and the revised passages, and recomputed the cases below. The two false examples are expressly excluded from this section's soundness claim. This is a design review: no `Suggested.lean` is supplied; elaboration is **not available (this lane does not elaborate)**. One-tactic padding probes, elaborated binders and import checks therefore do not apply yet.

The manifest pins agree with `lake-manifest.json`: Mathlib `9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52`, Tau Ceti `f98bd9c3c208db35fc8f57a4d28b8c152fb83008`. No route restricted to good primes, computational algorithm, copied source passage, sorry-defined data, `set_option`, circular target dependency or replacement of an existing main roadmap was found in the design. The finite trace statement allows arbitrary commutative coefficient rings; the precision statements deliberately concern `ℚ_p` and `ℤ_p`, not arbitrary discretely valued fields.

### Adversarial computations

Each row records actual values, not a build result. In the table, `len` is the specified prime length; valuations of zero use the design's total-value convention, whereas precision includes zero at every bound.

| Statement | Instances tried | Values computed on the two sides | Result and change |
| --- | --- | --- | --- |
| §1.1(a), (b), probe length | `ℓ=2`, `G=ℤ/64`, `A=E=ℤ/32`, `ι=2·`, `β=2·`, `κ=ev=id`, `t=1`, `m=5` | `ker β={0,16}`; `ι(16)=32 ∈ 32G`; `len G=6=5+1=len A+len ker M`. Replacing β by identity gives kernel length zero and the false equality `6=5`. | Hypotheses distinguish the wrong pair. |
| §1.1(b), bounds | `(m,t)=(3,1),(2,1)` | First auxiliary inequalities are `5<6`, `5≥5`; second are `4<4`, `3≥4`, both false. The sufficient assumption `4t<m` is not asserted in either case. | Check correct. |
| §1.1(c), reduction | `G=ℤ/8`, `m=2`; then `G=ℤ/2`, `m=2` | First quotient `ℤ/4` has length `2=m`, while `len G=3`; second quotient is `G`, giving `1=1<2`. At `m=0`, required quotient length `<0` is impossible. | Strict inequality is necessary. |
| §1.1(d), Kummer levels and signs | `X=ℤ` in degree zero, `a=b=2`, `c=4` | On H¹, `ℤ/2 → ℤ/4 → ℤ/2` has middle image/kernel `{0,2}`; the corresponding degree-zero complex maps have image `ℤ` and kernel zero, so no false termwise short exactness is used. The two composites multiply by 2; the boundary sends `1` to `(0,−1)`, and `β=−δπ`. | Matches fiber convention. |
| §1.1(e), (f), level bounds | `X=ℤ`, `ℓ=2,m=2,n=4`; then `n=3`; torsion example `X=(ℤ/2)[−2]` | In the first case `ι(1)=4 ∈ 4(ℤ/16)` and β=0; in the second `ι(1)=2 ∉ 4(ℤ/8)`, violating the probe condition. In the torsion example the H³ groups at both positive levels have length `1<2`, and H⁴ is zero. | The stated level and vanishing hypotheses cover the use. |
| §1.1(g), shear | Subtract `Φy₁` in the displayed two-fiber coordinates | Both differentials give `n x₂−(y₁−Φy₁)+d y₂`; the comparison sends the cup representative on both routes to `((0,0),(0,res x))`. The opposite shear sign gives twist `1−n`, not `1+n`. | Sign fixed by the computed witness. |
| §1.2(a)–(c), scores | `ar=0`, `geo=ℤ`, `Φ=id`, `ℓ=2,m=2`, levels `k=1,2,4`; also `m=0` | H¹ and H² lengths are `min(2,k)=1,2,2`, H³ length zero; profile equality is `1=1+0` or `2=2+0`, net at `k=4` is 2. Level zero is acyclic, net zero. | Both profile and score normalisation agree. |
| §1.3(a), repaired primary image | `ℓ=2`, `X=S=0`, `Q=T=ℤ/3`, `bd=id`; then `Q=T=ℤ/12,c=2,m=3` | First kernel and primary image are zero, and lengths give `0=0−0+0`. Second kernel and primary image are `ℤ/4`, and `2=2−0+0`. | Earlier F02 repaired. |
| §1.3(a), stabilization trigger | `Q=0,T=S=ℤ/4,t=2,m=3`; then a Prüfer 2-group | Finite case gives `2=0−0+2`. Prüfer layers have length `m`, exceeding `t` when `t<m`, and the primary group is infinite. | Both sides of the alternative trigger exclude the infinite example. |
| §1.3(b)–(d), torsion and bases | `X=ℤ⊕ℤ/12`; pairing `h((a,b),(c,d))=2ac`; `B=2ℤ⊂ℤ`; rank zero | At 2, torsion layer has order 4 and length 2. Bases `(1,0)` and `(1,1)` both have determinant 2; replacing a basis by twice itself gives determinant 4 and index 2. For `B`, colength is 1 and `v₂(2)=0+1`. Empty determinant is 1 and colength zero. | Torsion, determinant and index conventions agree. |
| §2.4(a), (b), precision and Gauss norm | Zero, `1`, `X` at radius `p` | Zero satisfies every precision bound and has Gauss norm zero; `1` has bound 0/norm 1; `X` has bound `−1`/norm `p`. Thus the norms equal `p^(−bound)` in the two nonzero examples. | The zero exception is explicit and essential. |
| §2.4(c), integration | `p=2`, `R=(1−32X,1)`, `d=2,C=0,x=1`; compare `1−2X` | Ghost valuations are `5j≥6−j` for positive `j`; evaluation difference is `−32`, valuation `5≥2`. The comparison fails already at `j=1`: `1<5`, and evaluation valuation `1<2`. | The bound tests the required ghost hypothesis. |
| §2.4(d), (e), weighted bounds | `A=(0),w=1`; `A=(4),w=r=2`; empty matrix | In the first case `charpolyRev=1` has bound 0, not 1: excluded by `w≤0`. In the second determinant valuation 2 obeys `2≤2−2+n` exactly for `n≥2`; with `n=2`, inverse-cost witness `B=(1)` gives `AB=4`. Empty determinant is 1; cost is trivial. | No zero determinant division or missing weight sign found. |
| §2.5(a)–(c), window and Fredholm bound | `p=2,V=T,M=2`, and empty window | Nonzero entries are exactly `(1,0),(−1,−1)`; Fredholm polynomials are `1−X` and `1−X/2`, with bounds `−1,−2≥−60`. Empty determinant is 1, norm 1. | Entry orientation and transpose convention agree. |
| §2.5(d), (e), column relation | Two singleton blocks, `P=V=0`, `u=1/2` or `1`; compare `P=id,V=diag(1,2)` | Zero case gives `0=0` for all four choices of `e∈{0,1}²`; identity case with `u=1/2` gives `e=(1,0)`, while `u=1` would require `2^(e₂+1)=1`. | R01. Restrict the Check, not the theorem. |
| §2.6(a), finite trace | `q=2,d=2,U=T,M=2`, cube roots of unity; empty index set and zero ring | `tr(θ²)=1`; root sum is `Σu³=3=(4−1)·1`. Empty index gives trace/sum zero; in the zero ring both sides are zero. | General coefficient-ring formulation survives. |
| Planned addition, several variables and sharp radius | `n=2,U=T₁T₂,q=2,d=2,M=2`; boundary `c=(q−1)M` | Nine root tuples give sum `9=(4−1)²·1`. At the boundary, constant `k_r=c` gives cyclic exponent `a_r=M`, outside the strict window. With the strict bound, `q|a|≤c+M−1<qM`. | General addition and strict support bound supported by the displayed proof. |
| §2.6(b), Teichmüller moments | `𝔽₄`, exponents `1,2,3` | Witt-vector sums are `0,0,3`; their reductions are `0,0,1`. This is `q−1` when divisible by 3, and zero otherwise. | Matches finite-field power sums and integral lift. |
| §2.6(c), (d), matching and cross estimate | `V=1,L=(1−X/p,1−X),M,N≥1`; then `M=0` | Positive windows have trace 1 and discrepancy `(p^d−1)−p^d(1−p^(−d))=0`; the cross difference is identically zero. At `p=2,d=1,M=0`, discrepancy is `−1`, valuation 0. | The qualified §2.6 Check is correct; R02 concerns its unqualified repetition. |
| §2.7(a)–(c), squares and score | `p=2,k=2,A=(2),C=(1),u=2,v=id`; empty index | Square commutes: `vA=Cu=2`. Kernel of 2 on `ℤ/4` has length 1, kernel of 1 length 0; net `1−0=v₂(2)−v₂(1)=1`. Empty square has all lengths and net zero. | Sign and determinant order correct. |
| §2.7, Witt eigenvector convention | `p=3,m=1,z=4`, fixed scalar `c` | `a_W(αc)=4αc`, while inverse Frobenius gives `αc/4`. The horizontal rule uses the former eigenvalue 4. | Agrees with the square slots of CrystalsAndSyntomicWindowsPartVI §3.6(d). |
| §2.8(a), horizon | `m=8`, `β=⌊m²/64⌋=1` | `⌊64/3⌋=21>5β=5`; `⌊64/2⌋=32≥6β+1=7`. With `b=c+1+64H`, `⌊Hm²/b⌋≤β`. | Both strict and weak inequalities hold. |
| §2.8(b), determinant score and boundary example | `g=0`; `H=m=g=1`; constant family `p=2,m=1` or `0` | Empty comparison score/weight are `0=0`; weight at `H=m=g=1` is `(2−1)·1=1`. Constant fraction at `m=1` has value `1/4`, valuation `−2=−1−1`; at `m=0` value zero has total valuation `0≠−1`. | Headline is eventual; the unconditional example requires R02. |
| §3.9(a), single level | `X=Y=B=ℤ`, `Q=T=S=0`, pairing `xy`, `r=1,c=t=0,m=1`; probe `A=E=G=ℤ/ℓ`, maps identity except reduction from `B` | Trace pairing is `b/ℓ` modulo integers. The determinant is 1, `len A−len Q−mr=1−0−1=0`, and the determinant/torsion side is `0−0+v_ℓ(1)=0`; `12t<m` is `0<1`. | Nonzero-rank instance satisfies every smallness hypothesis. |
| §3.9(b), (d), (e), readout | `m=1,2`; `r=1,n=25,t=50,m=n²`; zero groups; `S=⊕_ℓ ℤ/ℓ` | Small levels permit no positive `t` with `12t<m`, but later `600<625`. Zero groups give `R=r=0,a=dν`. The infinite direct sum has every primary length 1, impossible for the valuations of a nonzero rational, which vanish outside finitely many primes. | Eventual quantifiers defeat the low-level vacuity; all-prime conclusion has finite support. |
| §3.10, constant elliptic curve | `E:y²=x³−x` over `𝔽₃`, torus family | Four points, rank zero, regulator 1, torsion product 16, Sha order 1, volume `16/3`; predicted value `(16/3)/16=1/3`. The stated fraction at 1 is `(4/3)/4=1/3`. | Arithmetic and analytic normalisations agree. |
| §3.10, cancellation at `p` and away from `p` | Same curve, `p=3,H=1,m=2,g=1`, rank zero | Window term 7; `w=−1+7=6`, `len₃Q=−1+7=6`, so `u=0`; readout `−1−(−1)+0=0`. At 2, volume valuation 4 and torsion-Y length 2 give `u=0−4+2=−2`. | The same depth term cancels exactly at the characteristic. |
| §3.12(a)–(c), sign and hypotheses | Leads with values `1/3` and `−1/3` | Both have 3-adic valuation `−1` and all other valuations zero; both absolute values are `1/3`. Only the positive one satisfies `a>0`. The eleven-class application plus sign supplies the twelve inputs of §3.10. | Absolute-value consequence is valid; proof availability at five homes remains unverified. |

### Source locators

The author-recorded manifest entries were preserved. All additional OAI26lib files were read through the sources service under its existing key, at the referenced commit `25d68c071b4859f800ddbe07a3d51f37830104d2`. This checks source text and signatures, not a build of that external formalisation. Paths in this table are locators within OAI26lib; the usual prefix is `lean/OAI/AlgebraicGeometry/FunctionFieldBSD/`, except the explicitly named `NumberTheory/` files.

| Sampled section | Source opened and exact locators | Hypotheses and conclusion checked |
| --- | --- | --- |
| 1.1 | `LeadingCoefficient/Probe.lean`: `Probes` 27–31, `Probes.length` 63–73, `length_reduction` 126–130; `ProbeLES.lean`: `kill` 53, `β` 58–59, `probes` 77–79, `reduction` 90–93; `Shear.lean`: `compare` 51–54; `NumberTheory/Transcendence/Geo/Cx/Fiber.lean`: `fiber` 138–141, `δ` 346–347; `Cart.lean`: `swap` 168–171 and composition fiber maps 548–554 | Primary groups; both exactness conditions; strict length bounds; positive levels and `2m≤n`; H³/H⁴ conditions; negative boundary and positive probe twist. |
| 1.2 | `LeadingCoefficient/Score.lean`: `Profile` 23–27, `net` 29, `Score` 34–36; `ScoreFiber.lean`: `run_shift` 50–53, `tame_score` 103–106; `Tests.lean`: `Tame` 41–44, `pass` 46–48 | Finite homology, profile only through level `m²`, degree 1/2/3 net, set-level fiber splitting rather than an unjustified group splitting. |
| 1.3 | `LeadingCoefficient/Layer.lean`: `stabilize` 30–40; `Bases.lean`: `len_layer_tor` 35–36, `rawDet` 167–168, `val_abs` 170, `deep_basis` 175–183; `Heights/Reg.lean`: `BasisMod` 36–37, `IsRegulator` 41–43 | The primary part, finite groups versus arbitrary torsion groups, finite generation, bases modulo torsion, index correction and empty determinant. |
| 2.4 | `DworkTrace/Val.lean`: `Prec` 19; `Poly.lean`: `Bound` 23, `exists_bound` 75, `eval` 84, `integrate` 96–100; `Weighted.lean`: `char_bound` 34–37, `weighted_inv` 55–61 | Zero exception, radius `p`, precision `3d−j`, nonpositive characteristic weights, nonzero determinant for division. |
| 2.5 | `DworkTrace/Matrix.lean`: `Coefs` 22, `winMat` 26–27, `hor` 29–30; `Window.lean`: `Dagger` 30–31, `fro` 33–34, `floorCost` 81–82, `fred` 97–98, `fred_bound` 100–103, `Columns` 106–108, `weight` 110, `hor_cost` 127–134 | Entry `a−pb`, strict window, slope bound, scalar precision, determinant nonvanishing and the actual absence of a column-nonvanishing assumption. R01 is an added Check, not a defect in this source definition. |
| 2.6 | `DworkTrace/Affine.lean`: `trace_formula` 161–172; `Teich.lean`: `weakCoeffs` 98, `Rate` 100, `Rate.dagger` 102–103, trace 107–109, moments 151–154, `match_teich` 156–158; `Compare.lean`: `Match` 24–26, `cross` 59–64 | Arbitrary commutative rings and maps in finite trace, `q>1,d>0,c<M`; Teichmüller moments and rates; cross estimate has the stated two precisions. The several-variable extension is derived by the planned coefficient-cycle proof, not attributed verbatim to `trace_formula`. |
| 2.7 | `DworkTrace/Square.lean`: `LangSES` 88–90, `profile_square` 141–152; `WinScore.lean`: `Horizon` 81–85, `win_score` 87–89; `WinCmp.lean`: `Slot` 30, `WinCmp` 41–50 | Injective/surjective Lang rows, compatible square, both costs, four slots and scalar eigenvalue convention. |
| 2.8 | `DworkTrace/Horizon.lean`: `horizon` 120–125; `Determinants.lean`: `Tags` 20, `dwork` 42–49 | Uniform horizon and eventual order `H`, then `m`, then every comparison frame; two Frobenius-scaled evaluations and the block weight. |
| 3.9 | `LeadingCoefficient/Level.lean`: `level` 170–198; `ReadScore.lean`: `Readout` 82–87, `readScore` 89–103; `BirchSwinnertonDyer.lean`: `single_prime` 28–31, `conclude` 61–69; `CompactSupportDuality/Splits.lean`: 22–24 | All finite-level bounds, trace modulo integers, primary stabilization, eventual readouts at every prime, positive leading value, internal divisibility of the kernel. |
| 3.10 | `LFunctions/KT.lean`: `Family.leading` 25–27, `Family.KT` 29–35, `GmKT` 37–38; `LFunctions/L.lean`: trace sum 28–29, `IsL` 31–32; `LeadingCoefficient/KatoTrihan.lean`: twelve-input instance 89–92 and proof 93–133 | The twelve hypotheses remain hypotheses. The tame-prime and characteristic-prime score routes feed the same all-prime readout. |
| 3.12 | The preceding instance; `Assembly/BirchSwinnertonDyer.lean`: `GmKT.functionBSD` 428–442 | The assembly applies twelve named inputs. The absolute-value form follows by equality of valuations and positivity of `|a|`; it is not claimed to be a separately named source theorem. The design's assertions about the current supplier proofs require the separate supplier audit below. |

Dwo62, §2, printed pp. 19–20 (lines 600–615), does describe the characteristic series through finite truncation determinants and their common limit. This supports the counterpart sentence, not a claim that Dwork states the exact finite-window generalisation. OAI26TCD §1.1, printed p. 2 (lines 50–51), §13.2, p. 63 (3134–3139), and §13.4, pp. 69–70 (3447–3468), support the distinctions made in the provenance section. Its reference [39], lines 3845–3846, identifies Kato–Trihan, Inventiones Mathematicae 153 (2003), 537–592. KT03 itself remains the settled uncertified source; its contents were not inferred from that bibliography.

### Pinned library and duplication audit

The source-file locations below are at the pins, not prospective declarations. Besides the two citation corrections, they support the existing-ownership boundaries.

| Object | Pinned declaration opened | Relevant scope |
| --- | --- | --- |
| Primary and torsion subgroups | Mathlib `GroupTheory/Torsion.lean`, additive primary component generated at line 450, torsion at 371 | Primary means annihilated elementwise by some power, with no finiteness assumption. |
| Index of multiplication | Mathlib `GroupTheory/IndexNSmul.lean`, `AddSubgroup.index_range_nsmul`, line 39 | Free, finite `ℤ`-module; index `n^finrank`. |
| Determinant and integral index | Mathlib `LinearAlgebra/FreeModule/Finite/CardQuotient.lean`, `Submodule.natAbs_det_basis_change`, line 85 | Native basis-change determinant and quotient cardinality; not the additional probe theorem. |
| Gauss norm | Mathlib `RingTheory/Polynomial/GaussNorm.lean`, definition 59, nonarchimedean law 175, multiplication 281 | Supremum of coefficient value times radius power; the multiplicative law has its nonarchimedean absolute-value and positive-radius hypotheses. |
| Reversed characteristic polynomial | Mathlib `LinearAlgebra/Matrix/Charpoly/Coeff.lean`, definition 290 and evaluation-at-zero 327; Tau Ceti `LinearAlgebra/Matrix/Charpoly/Reverse.lean`, evaluation 172 | Already defined. C01 identifies the exact evaluation theorem. |
| Valuation and reductions | Mathlib `NumberTheory/Padics/PadicNumbers.lean`, valuation 1052, zero 1062, additive valuation 1234; `RingHoms.lean`, `PadicInt.toZModPow` 446 | Total valuation at zero differs from additive valuation with value infinity. |
| Teichmüller lifts and power sums | Mathlib `RingTheory/WittVector/Teichmuller.lean`, line 93; `WittVector/Domain.lean`, line 113; `FieldTheory/Finite/Basic.lean`, `FiniteField.sum_pow_units`, line 290 | Domain instance needs characteristic `p` and a domain; finite-field power sum is `−1` or zero, the reduction of the integral moment. |
| Mapping fibers and homology | Mathlib `Algebra/Homology/HomotopyCategory/Triangulated.lean`, triangle theorem 179, and `HomologicalFunctor.lean`, homological instance 34; Tau Ceti `Algebra/Homology/HomotopyCategory/MappingCocone/Relative.lean`, coordinates 55 and differential 102, `Homotopy.lean`, map 47, `Basic.lean`, identity acyclicity 238 | Relative coordinates have the sign used here; the explicit coordinate equivalence is on module complexes, usable for abelian groups via `ℤ`-modules. |
| Existing Bockstein | Tau Ceti `Algebra/Homology/CochainComplex/NormalizedDecalage/Bockstein.lean`, line 77 | Quotient-complex boundary requires the stated torsion-free-term hypothesis. It is a comparison, not the arbitrary derived-fiber construction. |
| Weak completion | Tau Ceti `RingTheory/Dagger/WeakCompletion/Basic.lean`, lines 100, 222 | A native carrier exists; C02 corrects the availability description. |

Searches by object in the pinned libraries, main roadmaps, supplied open heads and board designs distinguish the new probe-length, finite-window estimates and score/readout statements from their existing algebraic ingredients. The broad rigid/cohomological trace formula remains owned by PadicDifferentialEquationsAndRigidCohomology. The proposed addition is narrower in kind of operator but more general in coefficient ring; its elementary finite combinatorial statement is not the nuclear or rigid trace formula. No second copy of this roadmap on main, competing edit, dropped cited identifier or shared new supplier identifier was found.

Overlap check: read DivisorClassesOnSurfacesOverFiniteFields (pull request 8015), DivisorClassesOnSurfacesOverFiniteFieldsPartII (8589), DivisorClassesOnSurfacesOverFiniteFieldsPartIII (8864), ActivationOfProjectedProductsPartIV (9036), PressureLawsAndTaggedPacketsPartIII (8415), and PadicDifferentialEquationsAndRigidCohomology on main. The first owns the global BSD/Tate setting and Sha; Part II owns its based-family infrastructure; Part III owns the étale Sha description and torsion input (§§1.2, 2.3), which this design cites. The two price/signal roadmaps use different notions of scores and windows, with no shared construction here. PadicDifferentialEquationsAndRigidCohomology owns nuclear determinants and rigid trace formulas (§§RD.6.5, RD.6.6, RD.6.23, RD.6.26); the finite Laurent-window extension is planned there, not assigned a competing owner here.

### Supplier direction and planned addition

The available supplier texts were opened at main or the supplied open head; board-only suppliers were checked against the available design README. A board design is evidence of its statement, not evidence that it is already on main. The five unavailable suppliers are not silently replaced by their filed texts.

| Supplier | Sections read | Result for this use |
| --- | --- | --- |
| CrystalsAndSyntomicWindows | §1.1(b)–(f), (j)–(l), in `packages/CrystalsAndSyntomicWindows/design/README.md` | PID, weak completion, Laurent coefficients, reductions, Teichmüller evaluation, fixed constants, Lang surjectivity and the unit eigenvector for positive level, common supports, strict windows, and `diag(1,p)` match. |
| CrystalsAndSyntomicWindowsPartIII | §1.1 | Weak universality is the stated theorem, not an additional named class in the consuming statement. |
| CrystalsAndSyntomicWindowsPartIV | §3.4(g), (h) | Crystal class and construction from weak universality match the use. |
| CrystalsAndSyntomicWindowsPartVI | §§0.8, 1.1(a), (b), (h), 2.3(b), 3.6(d), 3.7(e), (g) | Fiber signs, frames and cups, square slots, and window comparisons agree; the general comparison has one constant before the choice of condition, with value `a+2b+2` in its route. |
| AbelianDualityAndLiftingPartII | §§1.2(e), 3.5(e), 3.9 | Universal vector extensions and models over weakly complete or henselian pairs provide the named inputs with their hypotheses. |
| NeronModelsAndHeights | §3.4(c) and constant-curve Check | Volume formula and `16/3` computation agree. |
| NeronModelsAndHeightsPartII | §§1.1, 3.3(b), (d) | Geometric-Frobenius convention, height pairing, bases modulo torsion and regulator agree. |
| AbelianDualityOnTori | §2.6(b) | Surjectivity and internal kernel divisibility imply the precise torsion and cokernel clauses used in §3.9. |
| DivisorClassesOnSurfacesOverFiniteFieldsPartIII | §§1.2, 2.3, `TauCetiRoadmap/DivisorClassesOnSurfacesOverFiniteFieldsPartIII/README.md`, lines 166–194 and 345–382, pull request 8864 at `f01f9a3` | Sha as intersection of local kernels and its torsion for finite-type groups cover the abelian-variety use. The input is cited, not reconstructed. |
| DivisorClassesOnSurfacesOverFiniteFields | §5.3(a), (b), pull request 8015 | Provenance for the global BSD implication, not a prerequisite supplying the new finite estimates. |
| PadicDifferentialEquationsAndRigidCohomology | §§RD.6.5, RD.6.6, RD.6.23, RD.6.26, main README lines 11161, 11177, 11575, 11633 | Nuclear determinants, dagger-semilinear operators and cohomological trace formulas match the comparison statements. Layer RD.6 exists with the heading named in the plan. |
| TransferToTheTorus | §§1.1–1.5; §1.6 in prose | Current design/head unavailable; earlier F01 disposition and limitation retained. |
| FunctionFieldLeadingTerms | §§1.1, 1.2, 1.3, 1.5, 2.7, 2.25, 3.10, 4.23, 5.16, 5.20 | Current design/head unavailable; cannot certify those suppliers or their class-discharge claims. |
| FunctionFieldLeadingTermsPartII | §§3.9, 3.12, 4.13, 4.21 | Current design/head unavailable; arithmetic and depth package claims not independently certified. |
| CrystalsAndSyntomicWindowsPartV | §2.2(e) | Current design/head unavailable; crystalline trace input not independently certified. |
| CrystalsAndSyntomicWindowsPartVII | §§1.1(h), 3.7(e) | Current design/head unavailable; deep-tail input not independently certified. |

The single planned addition, `dwork-trace-laurent-windows`, has a `gaps` entry, is a prerequisite of targets `2.6a` and `2.6c`, and is listed as a section the package adds to the end of PadicDifferentialEquationsAndRigidCohomology Layer RD.6. It treats any commutative ring, any positive number of variables, a finite matrix index and the stated orthogonality family. The proof is the coefficient-cycle bijection and works without division in the coefficient ring: division occurs only in the integer exponents after a divisibility condition. The strict support bound provides uniqueness and containment. It is an owned planned addition, not a missing unit at design stage.

The dependency check returned:

```text
candidate: FunctionFieldLeadingTermsPartIII is not in the merge order yet; checked as if placed after AbelianDualityOnTori (the intake inserts it when its design is accepted)
depcheck: 159 roadmaps, 1028 edges, 0 problem(s)
```

The section check returned 65 `UNRESOLVED` lines, all with the reason `no roadmap has that name`; there were no `CYCLE`, `HELD`, `NO-NEEDS` or `UNSECTIONED` lines. Its output is recorded below, grouped by supplier without dropping an occurrence. Each pair is `README line: section id`, and each expands to `UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIII/README.md:<line>: <supplier> §<id>: no roadmap has that name`.

| Supplier in output | All line/id pairs | Count |
| --- | --- | ---: |
| CrystalsAndSyntomicWindowsPartVI | 249:0.8; 284:0.8,1.1; 322:0.8,1.1; 686:2.3,3.6; 687:0.8; 745:3.6; 865:1.1; 962:1.1,3.6,3.7; 1025:3.7 | 14 |
| FunctionFieldLeadingTerms | 322:5.16; 467:1.1,3.10; 528:3.10; 609:1.1,1.2; 686:3.10; 744:1.3; 865:3.10; 960:1.3,1.5,3.10,5.16,5.20; 1027:1.3,2.25,2.7,4.23,5.20 | 19 |
| NeronModelsAndHeightsPartII | 379:3.3; 964:1.1,3.3 | 3 |
| CrystalsAndSyntomicWindows | 528:1.1; 609:1.1; 687:1.1; 744:1.1; 961:1.1 | 5 |
| AbelianDualityOnTori | 866:2.6; 963:2.6 | 2 |
| TransferToTheTorus | 959:1.1,1.2,1.3,1.4,1.5 | 5 |
| FunctionFieldLeadingTermsPartII | 960:3.9,4.13; 1026:3.12,4.21 | 4 |
| CrystalsAndSyntomicWindowsPartIV | 961:3.4; 1024:3.4 | 2 |
| CrystalsAndSyntomicWindowsPartV | 961:2.2; 1025:2.2 | 2 |
| CrystalsAndSyntomicWindowsPartVII | 962:1.1,3.7; 1026:3.7 | 3 |
| AbelianDualityAndLiftingPartII | 963:1.2,3.5; 1026:1.2,3.9 | 4 |
| NeronModelsAndHeights | 963:3.4 | 1 |
| CrystalsAndSyntomicWindowsPartIII | 1024:1.1 | 1 |

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3)
sections: 65 finding(s) against 650057761153 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

### Headline and downstream-use checks

The Summary's four headline groups are the all-prime leading-coefficient readout (§3.9), finite Dwork trace (§2.6), characteristic-prime determinant score (§2.8), and the torus input (§3.10, with §3.12). The acceptance-test paragraph plans native algebraic signatures for the first two and identifies the arithmetic/frame interfaces required by the latter two. The single-level, cross-estimate and horizon statements remain route steps, as the earlier correction requested. C02 corrects one stated reason for missing interfaces. No Suggested file exists, so this report makes no claim of passing signatures or padding probes.

Downstream use: the all-prime readout, 6 clauses: finitely generated groups and pairing → §1.3 and §3.9(a); primary layers → §1.3(a), (b); finite-level identity → §3.9(a), (c); eventual primewise readouts → §3.9(b), (d); all-prime finiteness and rank → §3.9(e); positive rational leading value → the explicit positivity hypothesis of §3.9(e). The finite-level instance and the finite-support obstruction are computed above.

Downstream use: determinant score at the characteristic, 7 clauses: Laurent coefficients and blocks → CrystalsAndSyntomicWindows §1.1(d), (l); finite trace → §2.6(a) and the planned RD.6 addition; matching → §2.6(c); finite window and estimates → §§2.4–2.5; square interface → CrystalsAndSyntomicWindowsPartVI §§2.3(b), 3.6(d); horizon and uniform order of quantifiers → §2.8(a); final score with weight → §§2.7(c), 2.8(b). The inversion-cost vocabulary also cites FunctionFieldLeadingTerms §3.10, whose current text could not be opened.

Downstream use: torus KT input, 8 clauses: family, fraction and KT predicate → TransferToTheTorus §§1.1–1.4 (unavailable); twelve class assumptions → §3.10 and the OAI26lib twelve-input instance; crystal and comparison → CrystalsAndSyntomicWindowsPartIV §3.4 and PartVI §3.7; trace and deep tails → PartV §2.2(e) and PartVII §3.7(e) (unavailable); arithmetic/depth package → FunctionFieldLeadingTermsPartII §§3.9, 4.13 (unavailable); regulator/volume/torsion → NeronModelsAndHeights §3.4, NeronModelsAndHeightsPartII §3.3, DivisorClassesOnSurfacesOverFiniteFieldsPartIII §2.3; characteristic score plus tame score and final readout → §§1.2, 2.8, 3.9, and the cited FunctionFieldLeadingTerms §5.20 (unavailable); removal of sign or restoration of positive value → §3.12(a), (c). These clauses have named providers; the unavailable providers are the settled limitation of earlier F01, not newly certified results.

### Fidelity and additions

I compared the eleven numbered sections of the filed text of board issue 45412 with the design, including statuses, quantifier order, constants and supplier identities. The headings below identify the filed text, not a replacement specification.

| Filed section of board issue 45412 | Design location | Result |
| --- | --- | --- |
| 1, probes and Bocksteins | §1.1 | Reworded; fiber signs, prime and finite-level hypotheses retained. |
| 2, scores | §1.2 | Reworded; range `0<k≤m²` and degree conventions retained. |
| 3, layers and bases | §1.3 | Reworded; the repair corrects the added route sentence under earlier F02, not the filed stabilization theorem. |
| 4, precision and Gauss bounds | §2.4 | Reworded; constants `3d−j` and `C+d`, weight signs and nonzero determinant retained. |
| 5, windows and Fredholm polynomials | §2.5 | Reworded; the false uniqueness Check is additional material addressed by R01. |
| 6, finite trace and matching | §2.6 and planned RD.6 addition | Reworded and assigned to its owner; the filed `M>c` form is retained, with the sharper sufficient bound also stated for the general addition. |
| 7, squares and scores | §2.7 | Reworded; four slots and inversion-cost inputs retained. |
| 8, horizon and determinant theorem | §2.8 | Reworded; eventual quantifier order retained. R02 concerns an extra unqualified example, not a replacement of this theorem. |
| 9, single levels and readout | §3.9 | Reworded; determinant, torsion and rank terms retained. |
| 10, input over the torus | §3.10 | Reworded; all twelve classes remain visible. Sha's citation follows its actual owner and section, DivisorClassesOnSurfacesOverFiniteFieldsPartIII §2.3(a). |
| 11, provenance | Provenance section | Carried with the original distinctions between the formal development, the paper's route, and the published conditional Kato–Trihan theorem. |

Filed text: 11 sections compared (board issue 45412); departures: none.

## Beyond the filed text

The design adds §3.12's absolute-value consequence and application of named supplier theorems, the stronger sufficient radius bound for the several-variable supplier addition, native Gauss-norm compatibility, the Dwork counterpart discussion, and worked Checks and acceptance-test guidance. Those additions were reviewed on their own merits. R01 and R02 concern added explanatory examples. No request to remove a filed target is made.

Source independence: 20 passages compared with 3 sources, including the eleven sampled sections and five further definition/route passages, plus the Dwork counterpart and three provenance passages; no copied prose found. OAI26lib supplies 11 of the 12 locator groups attached to the numbered sections, Dwo62 the remaining group. The OAI26lib module arrangement was compared: Layers 1 and 3 both use LeadingCoefficient, Layer 2 uses DworkTrace, and §3.12 is an additional application. The order is forced by the probe-to-score and bound-to-window-to-square dependencies, then the all-prime readout; it is not a reproduction of one source's contents.

Research link: The torus leading-term calculation feeds function-field BSD as explained in OAI26TCD (OpenAI, 2026), §§1.1, 13.2 and 13.4, and in the OAI26lib assembly. Kato–Trihan (2003) supplies the published conditional BSD context; Dwork (1962), §2, supplies the trace/determinant background. This connection is supported by the opened texts and the README's provenance.

Scope: in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed OpenAI formal development's publication, personal-mathematics and fit tests. The field is arithmetic geometry; its stated targets feed BSD. Dwork, Publications Mathématiques IHÉS 12 (1962), was read; Kato–Trihan, Inventiones Mathematicae 153 (2003), was identified in OAI26TCD's bibliography. The pinned lowest-level ingredients are listed above.

## Not verifiable

- Five supplier designs/heads could not be opened from the supplied repository, board-package index and open-head catalogue: TransferToTheTorus, FunctionFieldLeadingTerms, FunctionFieldLeadingTermsPartII, CrystalsAndSyntomicWindowsPartV and PartVII. Their cited sections are enumerated above. The previous repair's admission claim cannot substitute for their current mathematical text. Earlier F01's admission request remains settled under the stated review rule; this report does not newly certify those statements.
- KT03 is settled as uncertified/paywalled. I did not request it again or claim to have checked its theorem text. Its venue and the provenance attribution were checked through OAI26TCD as identified above.
- No Lean elaboration or external OAI26lib build was run: not available (this lane does not elaborate). Source signature comparison is not a formal verification of this roadmap's future Lean file.
- The pull-request author's identity was not supplied as part of the current authorship evidence, so I make no independent claim about matching personal names. The maintainers' explicit decision covers the cited OpenAI collection without such an inference.

Automatic checks set aside as false positives: 32 `UNRESOLVED` occurrences saying that the eight available board-only suppliers have no roadmap of that name; their exact occurrences are the corresponding rows of the section-output table, and their sections were opened. The other 33 unresolved occurrences belong to the five unavailable suppliers and are recorded as limitations under the settled earlier finding, not called false positives. The absence of this design from the merge order and the absence of its planned supplier unit are normal design-stage conditions, not findings.

## Source issues

- none

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "codex", "head": "ae1a0a1e513f2ea2b1bcd9b9b94aedde0823c79c", "job": "REV-DESIGN-FunctionFieldLeadingTermsPartIII~2", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-3"} -->
