<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48360#issuecomment-8148581172 -->
Review (codex) of d102848

Verdict: needs_changes

**Source independence:** 20 comparisons across 3 sources, comprising the eleven sampled-section comparisons, five further definition/route passages, the Dwork counterpart and three manuscript provenance passages; no copied prose or reused table found. OAI26lib supplies 12 of the 13 explicit source-locator blocks attached to the numbered layers, Dwo62 one. Its module arrangement was compared: LeadingCoefficient supplies parts of both Layers1 and3, while DworkTrace supplies Layer2. The probe→score and bound→window→square→determinant dependencies, followed by the all-prime application, force the order; it is not a source contents sequence. KT03's text was not available for comparison.

**Research link:** The torus formula feeds function-field BSD in OpenAI (2026), OAI26TCD §§1.1,13.2,13.4 and OAI26lib's assembly. Kato–Trihan (2003) is the published conditional-BSD context identified there; Dwork (1962), §2, supplies trace/determinant background. This connection rests on the opened texts and the README's provenance.

**Scope:** in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions”, covers the OpenAI formal development's publication, personal-mathematics and fit tests. The field is arithmetic geometry, feeding BSD. Dwork's venue, Publications Mathématiques IHÉS 12 (1962), was read; Kato–Trihan's Inventiones Mathematicae 153 (2003) citation was verified in OAI26TCD. The lowest ingredients are native finite-group, matrix and p-adic algebra.

1. **F01** (P2) The explanation of Gauss bounds loses the exception for zero.

   The explanatory sentence and proof route in §2.4 would make an implementer prove false valuation inequalities, despite the correct precision-based definition. In `packages/FunctionFieldLeadingTermsPartIII/design/README.md`, lines 428–432, a Gauss bound is described as a lower bound for the valuations of all values on the disc. At `p=2`, take `P=4(X−1)` and bound `n=1`: its two nonzero coefficients have valuation 2, satisfying the required bounds 1 and 2, and every zero coefficient has every precision. But at `x=1`, `P(x)=0`, so the stated total valuation is 0, not at least 1. The convention is explicit at lines 116–118 and agrees with `Padic.valuation_zero`, `Mathlib/NumberTheory/Padics/PadicNumbers.lean`, line 1062. The same error occurs in the route at lines 451–454: for `P=1`, the displayed unrestricted minimum of `v(a_j)−j` includes `−1,−2,−3,…` from the zero tail and has no minimum; with `n=0,x=1,j=1`, the asserted term inequality reads `0≥1`. OAI26lib, `DworkTrace/Poly.lean`, `exists_bound` and `eval`, lines 75–85, instead take a bound over the finite support and conclude precision of the evaluation.

   Keep the definition and theorems. Replace the disc explanation by “Every value on this disc has precision n; equivalently, every nonzero value has valuation at least n.” Replace the minimum and term argument by “For P≠0, take the minimum of v(a_j)−j over j in the support of P; for P=0 every integer is a bound. For integral x, each a_j x^j has precision n+j, hence precision n, and so does their sum.” For the larger disc, each term has precision n directly. These statements give precision 1 for the zero value in the first example and bound 0 for `P=1`; retain the root example as a negative control. The disc explanation is also present in the filed text, board issue 45412, §4(b); this is a mathematical correction to that sentence, not a request to narrow the filed theorem.

**Summary.** The previous round's two findings and two small corrections are repaired. One new P2 finding concerns the explanation of Gauss bounds: it applies the ordinary valuation to zero, although the definition correctly uses precision. There are no small corrections or format notes; the previously settled supplier-admission issue remains a verification limitation.

## Earlier findings and repairs

The identifiers in this table belong to the previous reviews, not to the new finding above. I checked the repaired passages first and then tested their zero, empty-window and zero-level cases again.

| Earlier item | Disposition | Repaired passage and verification |
| --- | --- | --- |
| Round 2 F01, zero columns | Repaired | §2.5, lines 545–555, now says “The column relation fixes the blocks on nonzero columns” and “Zero columns do not determine their weights” The uniqueness example explicitly takes `P=id`. For `p=2,V=diag(1,2),u=1/2`, its equations force `(e₁,e₂)=(1,0)`; reversing V forces `(0,1)`. For `P=V=0`, all four choices in `{0,1}²` still work, including `u=1`, exactly as the revised negative control says. The plan's column tests carry the same distinction. |
| Round 2 F02, constant-matrix boundaries | Repaired | §2.8's example, lines 768–774, now requires “`M ≥ 1`” for matching and “`m ≥ 1`” for the valuation formula, and explicitly treats the excluded cases. At `p=2,m=1`, the fraction has value `1/4` and valuation `−2`; at `M=0,d=1`, the matching discrepancy is `−1`; at `m=0,p=2`, the value is zero and its total valuation is 0. |
| Round 2 C01, evaluation declaration | Repaired | §2.5's route, line 524, and its Needs and supplier entries name `Matrix.eval_charpolyRev_eq_det_one_sub_smul`. This is the arbitrary-point theorem at `TauCeti/LinearAlgebra/Matrix/Charpoly/Reverse.lean`, line 172. For `A=(2),x=3`, both sides are `−5`. Mathlib's `Matrix.eval_charpolyRev` only evaluates at zero. |
| Round 2 C02, weak completion | Repaired | Lines 149–151 now say “The weak completion is Tau Ceti's `TauCeti.Dagger.weakCompletion`”. The remaining missing interfaces are Laurent coefficients, evaluation, frames and arithmetic families. The native carrier is at `TauCeti/RingTheory/Dagger/WeakCompletion/Basic.lean`, line 222, with its growth subset at line 100. |
| Earlier F02, primary part of an image | Repaired, still intact | §1.3's route identifies “`image(bd) ∩ T[ℓ^m] = image(bd)[ℓ^∞]`”, rather than all of the image. At `ℓ=2,Q=T=ℤ/3`, that image has length 0; at `Q=T=ℤ/12`, its primary part has order 4 and length 2. |
| Earlier F01, supplier admission and §3.12 | Partly repaired; admission request remains settled as not actionable in this package | §3.12(b), lines 1002–1011, assumes “the theorems of their homes that the route names”; (c) explicitly assumes “the theorems named in (b)”. Thus the application does not silently erase those hypotheses. The reason that admission belongs to intake remains valid. Five home texts still cannot be read, so their claimed proof status is not certified here. This is not a new finding or a conditional acceptance. |

The repeated-pattern search covered all uses of column exponents, the two constant-matrix examples, primary images, valuation at zero, the determinant-evaluation citation and the acceptance-test paragraph. The zero-value search found R01. The older dagger comparison, inversion-cost prerequisite and distinction between notation and proposed Lean names remain repaired. No maintainer notes were supplied for this round.

## Verified sound

The design contains 42 plan targets, 44 plan tests, three layers, eleven numbered sections and one planned supplier addition. I read the statements, routes, Checks and Needs, rechecked all eleven seeded sections, and checked the repaired patterns throughout the design. R01 and the limitations below are excluded from the soundness claim. No route restricted to good primes, executable algorithm, second copy of a main roadmap, copied passage, sorry-defined data, `set_option` or cyclic dependency was found. The finite trace theorem retains arbitrary commutative rings; the valuation estimates explicitly concern `ℚ_p` and `ℤ_p`.

This is a design: no `Suggested.lean` is supplied. Elaboration is **not available (this lane does not elaborate)**. A passing build, one-tactic padding probe, elaborated binder inspection or import check is therefore not claimed. The acceptance-test discussion correctly identifies the native finite-group and polynomial carriers and distinguishes them from the missing frame and arithmetic interfaces.

### Adversarial computations

Here `len` means the specified prime length, and the ordinary valuation of zero is 0. Precision, unlike that ordinary valuation, holds at zero for every integer bound. The table records calculations, not merely inspection of signatures. In addition to the boundary computations, the noncommuting matrix test below checks product order in the finite trace formula.

| Statement | Instances tried | Values computed on the two sides | Result and change |
| --- | --- | --- | --- |
| §1.1(a),(b), probes and length | `ℓ=2,m=5,t=1,G=ℤ/64,A=E=ℤ/32`, inclusion multiplication by 2, β multiplication by 2 | `ker β={0,16}`, length 1; `len G=6=5+1`. With β the identity, the proposed length would be `6=5+0`. | The kernel condition excludes the wrong β; `4t<m` holds. |
| §1.1(c), reduction | `G=ℤ/8,m=2`; then `G=ℤ/2,m=2` | First quotient has length 2, equal to m, while `len G=3`; strict smallness fails. Second quotient and group both have length 1. | Strict inequality prevents false recovery. |
| §1.1(d)–(f), Kummer maps and sign | `X=ℤ[0],a=b=2,c=4`; connecting map for `0→ℤ` | In H¹, `ℤ/2→ℤ/4→ℤ/2` has image and kernel `{0,2}`. In degree 0 the first map has image `2ℤ`, whereas the second has kernel 0, so the complexes themselves are not short exact. The boundary takes 1 to −1. | Derived-fiber and boundary conventions agree. |
| §1.1, level bound | `ℓ=2,m=2,n=4`, then `n=3` | The relevant inclusion sends 1 to 4 in `ℤ/16`, which belongs to `4ℤ/16`; with n=3 it sends 1 to 2, outside `4ℤ/8`. | The hypothesis `2m≤n` separates the cases. |
| §1.1(g), shear and cup product | Two relative-fiber coordinates, scalar n and Φ | After subtracting `Φ y₁`, both second-coordinate differentials are `n x₂−(1−Φ)y₁+d y₂`. Reversing the shear changes the Φ term instead of cancelling it. The compared cup and Bockstein representative is `((0,0),(0,res x))`. | Sign and map direction agree. |
| §1.2(a)–(c), profiles and scores | `ar=0,geo=ℤ[0],Φ=id,ℓ=2,m=2`, levels k=1,2,4 | H¹ and H² lengths are respectively 1,2,2; H³ length is 0. Net is `min(k,2)`, so score is 2. At m=0 the sole zero-level complex is acyclic and net is 0. | Correct degree convention and truncated run. |
| §1.3(a), stabilized image | Identity `Q=T=ℤ/3`, then `ℤ/12`, at ℓ=2 | Primary image and stabilized layer have orders 1 and 4, hence lengths 0 and 2, respectively. | Repaired primary-part statement survives both examples. |
| §1.3(b), finite torsion layer | `S=T=ℤ/4,t=2,m=3` | `S[8]=S`, both lengths 2. For the Prüfer 2-group, layer lengths are m and never stabilize to a finite primary group. | Finiteness hypotheses do work. |
| §1.3(c),(d), bases and determinant | `X=ℤ⊕ℤ/12`, pairing twice the free-coordinate product; `B=2ℤ⊂ℤ` | Torsion shifts leave determinant 2 and `v₂=1` unchanged. For B the index correction is `1=0+1`. Empty basis determinant is 1 and valuation 0. | Torsion quotient and index sign agree. |
| §2.4(a),(b), precision and norm | `P=0,1,X` | Zero has every precision and Gauss norm 0; 1 has bound 0 and norm 1; X has bound −1 and norm p. | Definition and norm compatibility agree. |
| §2.4(b), explanatory valuation claim | `p=2,P=4(X−1),n=1,x=1`; `P=1` | Coefficient valuations `(2,2)` meet `(1,2)`, but `v(P(1))=0<1`. For the second polynomial zero-tail values `v(a_j)−j` are `−1,−2,−3,…`. | False explanation and minimum; R01. Precision and support-minimum repair give 1 and 0 as claimed bounds. |
| §2.4(c), integration | `p=2,R=(1−32X,1),d=2,C=0,x=1` | Ghost valuations are `5j≥6−j`; numerator minus denominator is −32, valuation 5≥2. Replacing 32 by 2 gives first ghost valuation 1<5 and output valuation 1<2. | Precision hypothesis separates the false variant. |
| §2.4(d),(e), weights | `A=(0),w=1`; inversion `A=(4),w=r=2,n=2` | First characteristic polynomial is 1 of bound 0, not 1, so w≤0 matters. Second has witness B=1 with `AB=4`; cost 1 would require nonintegral B=1/2. Empty determinant is 1. | Sign, cap and determinant division are consistent. |
| §2.5(a)–(c), window orientation | `p=2,V=T,M=2`, scalar index | Nonzero entries at `(a,b)=(1,0),(−1,−1)`; Fredholm polynomials are `1−X` and `1−X/2`, bounds −1 and −2. The stated uniform floor is −60. Empty window determinant is 1. | `a−pb` and the weak bound agree. |
| §2.5(d),(e), repaired column Check | `P=id,V=diag(1,2),u=1/2`; then reversed V and zero P,V | Equations `1=2^(e₁−1),1=2^e₂` force `(1,0)`; reversed V forces `(0,1)`. Zero matrices give `0=0` for every exponent and scalar. | Repaired; no claim of uniqueness on zero columns. |
| §2.6(a), scalar finite trace | `q=2,d=2,V=T,M=2`, three cube roots in characteristic zero | Trace of window square is 1; each root contributes its cube 1, so `3=3·1`. Empty matrix and zero coefficient ring give `0=0`. | Handles degenerate coefficients without division. |
| §2.6(a), noncommuting finite trace | Over `𝔽₂₉`, q=2,d=3,M=2, coefficient matrices displayed below | Root set is `{1,16,24,7,25,23,20}`. Sum of ordered product traces is 19; `tr(A³)=11`, and `7·11=19 mod29`. | Product order and matrix indices agree. |
| Planned several-variable trace | `n=2,q=2,d=2,M=2,U=T₁T₂` | Window trace is 1; sum over nine root pairs is 9, equal to `(4−1)²·1`. At `c=(q−1)M`, the constant cycle at boundary exponent M is outside the strict window. | General statement and strict support bound have the intended role. |
| §2.6(b), Teichmüller sums | `k=𝔽₄`, exponent j=1,2,3 | Integral sums are 0,0,3; their reductions are 0,0,1. | Matches divisibility by 3; reduction alone is not the integral claim. |
| §2.6(c),(d), matching and cross | Constant scalar V=1, nonempty windows, `L=(1−X/p,1−X)` | Trace is 1 and matching discrepancy `(p^d−1)−p^d(1−p^(−d))=0`; cross difference is 0. With M=0,p=2,d=1 discrepancy is −1, valuation 0. | Empty window excluded from positive-precision matching example. |
| §2.7(a),(b), square net | `p=2,k=2,A=2,C=1,u=2,v=id` on `ℤ₂` | Kernel of A mod4 has order 2, cokernel of C mod4 order 1; net is `1−0=1=v₂(2)−v₂(1)`. Empty square gives 0. | Determinant parity correct. |
| §2.7(c), Witt eigenvalue | `p=3,m=1,z=4`, eigenvector α | `a(αc)=4αc`; using the inverse convention would produce `αc/4`. | The α and inverse-Frobenius conventions distinguish the wrong model. |
| §2.8(a), horizon arithmetic | m=8, β=⌊m²/64⌋ | β=1, `⌊64/3⌋=21>5β`, `⌊64/2⌋=32≥7β`. | The numerical margins are nonvacuous. |
| §2.8(b), determinant and block weight | g=0; separately H=m=g=1 | Empty traces 0 and Fredholm fraction 1 give score and added weight 0. The nonempty block cardinality is `(2·1·1−1)·1=1`. | Empty case consistent; the small nonempty count is not asserted to meet eventual hypotheses. |
| §2.8 example, repaired positive levels | p=2,m=1,2; p=3,m=1; m=0 | Values `1/4,3/8,1/9` have valuations `−2,−3,−2`. At m=0 values are 0 for p=2 and −1/3 for p=3, valuations 0 and −1. | Positive-level formula verified and excluded boundary retained. |
| §3.9(a),(b), single level | `X=Y=B=ℤ`, pairing xy, Q=T=S=0, c=t=0,m=1; cyclic level groups `ℤ/ℓ` | Trace is b/ℓ modulo integers; `len A−mr=1−1=0`, determinant valuation 0, and `12t<m` is `0<1`. | Single-level normalisation agrees. |
| §3.9(c)–(e), readout and all primes | r=1,m=625,t=50; adjacent square level676; boundary m=1,2 | `12t=600<625` and `√m=25≤50`. Difference of the two stabilized equations is `51(R−r)=0`. At m=1,2 there is no admissible integer t, so the readout can be vacuous there. A sum of `ℤ/ℓ` over all primes would require a rational with valuation 1 at every prime, impossible. | Eventual quantification and finite rational support are essential. |
| §3.10, arithmetic/analytic normalisation | Constant `E:y²=x³−x` over `𝔽₃` | Four points, rank0, regulator1, torsion product16, Sha order1, volume16/3; formula gives 1/3. The fraction `(1+X²/3)/(1+3X²)` at1 is `(4/3)/4=1/3`. | Same positive leading value. |
| §3.10, cancellation of local depth | Same family, p=3,H=1,m=2,g=1 | Window term7, w=−1+7=6 and local-Q length6, so u=0. Readout is `−1−(−1)+0=0`. At ℓ=2, volume valuation4 and torsion-Y length2 give `u=0−4+2=−2`. | Characteristic and tame routes use the same readout. |
| §3.12(a)–(c), sign | Values ±1/3 | Both have valuation −1 at3 and 0 elsewhere, and absolute value1/3. Only +1/3 satisfies the sign input. Eleven inputs plus sign supply the twelve-input application. | Absolute-value consequence holds; availability of every home proof is a separate limitation. |

The matrices used in the noncommuting trace row are `C₋₁=[[0,1],[2,0]]`, `C₀=[[1,2],[0,1]]`, `C₁=[[2,0],[3,1]]`, with `V=C₋₁T⁻¹+C₀+C₁T`. The root generator is 16 in `𝔽₂₉`. Thus that row can be reproduced by a 6-by-6 window matrix and seven ordered products of three 2-by-2 matrices.

### Source verification

The OAI26lib files were read from the cached legal source at commit `25d68c071b4859f800ddbe07a3d51f37830104d2`. This checks the source statements, hypotheses and indicated proof steps; it does not rebuild the external development. The following paths are source locators within `lean/OAI/AlgebraicGeometry/FunctionFieldBSD/`. Numbers after declaration names in this report are extraction line numbers, not purported printed pages. The source manifest has four works and was left unchanged.

| Sampled section | Opened source locators | What the source supports |
| --- | --- | --- |
| 1.1 Probes and Bocksteins | `LeadingCoefficient/Probe.lean`, `Probes` 27–31, `Probes.length` 63–73, `length_reduction` 126–130; `ProbeLES.lean`, `kill` 53, β58, `probes` 77–79, `reduction` 90–93; `Shear.lean`, `compare` 51–54 and its proof | Primary groups, exactness conditions, strict length bounds, positive levels, the negative boundary and shear. |
| 1.2 Scores | `LeadingCoefficient/Score.lean`, `Profile` 23–27, `net` 29, `Score` 34–36; `ScoreFiber.lean`, `run_shift` 50–53, `tame_score` 103–106 | Finite homology, degree1 minus degree3 net, truncated levels through m², and the tame score under its input. |
| 1.3 Layers and bases | `LeadingCoefficient/Layer.lean`, `stabilize` 30–40; `Bases.lean`, `len_layer_tor` 35–36, `rawDet` 167–168, `val_abs` 170, `deep_basis` 175–183; `Heights/RegAPI.lean`, `BasisMod.det_change` 127–142 and `IsRegulator.det` 168–179 | Primary stabilization, finite generation, basis changes modulo torsion, absolute determinant and index contribution. |
| 2.4 Precision and Gauss bounds | `DworkTrace/Val.lean`, `Prec` 19; `Poly.lean`, `Bound` 23, `exists_bound` 75–77, `eval` 84–85, `integrate` 96–100; `Weighted.lean`, `char_bound` 34–37, `weighted_inv` 55–61 | Precision includes zero, the coefficient minimum is over support, weights are nonpositive, and inversion assumes a nonzero determinant. R01 is absent from the source's precision formulation. |
| 2.5 Windows and Fredholm polynomials | `DworkTrace/Matrix.lean`, `winMat` 26–27 and `hor` 29–30; `Window.lean`, `Dagger` 30–31, `floorCost` 81–82, `fred_bound` 100–103, `Columns` 106–108, `hor_cost` 127–134 | Strict windows, entry a−pb, slope estimates, nonvanishing determinant, and the column relation without a nonzero-column hypothesis. |
| 2.6 Finite trace and matching | `DworkTrace/Affine.lean`, `trace_formula` 161–172; `Teich.lean`, orthogonality 26–28, `Rate` 100, `Rate.dagger` 102–103, trace107–109, moments151–154, `match_teich`156–158; `Compare.lean`, `Match`24–26, `cross`59–64 | Arbitrary commutative rings and ring map, q>1,d>0,c<M; Teichmüller rates and moments; cross precision. Several variables are a planned extension with a coefficient-cycle proof, not falsely attributed to the one-variable theorem. |
| 2.7 Squares and window scores | `DworkTrace/Square.lean`, `LangSES`88–90, `profile_square`141–152; `WinScore.lean`, `Horizon`81–85, `win_score`87–89 | Exact Lang rows, compatible square, cost hypotheses and the horizon-dependent score. |
| 2.8 Horizon and determinant theorem | `DworkTrace/Horizon.lean`, `horizon`120–125; `Determinants.lean`, `dwork`42–49 | Eventual H, then eventual m, then every comparison frame, with the stated determinant evaluations and block weight. |
| 3.9 Single levels and readout | `LeadingCoefficient/Level.lean`, `level`170–198; `ReadScore.lean`, `Readout`82–87, `readScore`89–103; `BirchSwinnertonDyer.lean`, `single_prime`28–31, `conclude`61–69 | Finite-level bounds, trace modulo integers, stabilization, positivity and eventual all-prime readouts. |
| 3.10 Torus input | `LFunctions/KT.lean`, `Family.leading`25–27, `Family.KT`29–35, `GmKT`37–38; `LFunctions/L.lean`, `traceSum`28–29, `IsL`31–32; `LeadingCoefficient/KatoTrihan.lean`, instance89–92 and proof93–133 | The twelve named inputs, finite-primary hypothesis, finite generation, positive regulator and existential L-fraction with the required lead. |
| 3.12 Supplier application | The preceding instance and `Assembly/BirchSwinnertonDyer.lean`, `GmKT.functionBSD`428–442 | An application supplying twelve terms; the absolute-value variant is the elementary consequence explained here, not a separately named source theorem. Claims about individual roadmap proofs require the supplier audit below. |

Dwo62, §2, printed pp.19–20, lines600–615, supplies the finite-truncation/characteristic-series counterpart, not the exact finite commutative-ring theorem. Its title page verifies Publications Mathématiques de l'IHÉS 12 (1962), pp.5–68. OAI26TCD §1.1, printed p.2, lines50–51; §13.2, p.63, lines3134–3139; and §13.4, pp.69–70, lines3447–3468 support the distinctions in the provenance discussion. Reference [39], lines3845–3846, identifies Kato–Trihan, Inventiones Mathematicae 153 (2003), pp.537–592. KT03 remains uncertified: its contents were not inferred from this bibliographical entry.

### Pinned declarations and ownership

The pins were checked in `lake-manifest.json`: Mathlib `9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52`, Tau Ceti `f98bd9c3c208db35fc8f57a4d28b8c152fb83008`. These are existing ingredients, distinct from the new length and window theorems.

| Object | Declaration and file at the pin | Scope relevant here |
| --- | --- | --- |
| Primary and torsion subgroups | `Mathlib/GroupTheory/Torsion.lean`, primary-component carrier268, additive declaration generated at450; torsion371 | Elementwise annihilation by some prime power; no finiteness is built into the carrier. |
| Integral determinant/index | `Mathlib/LinearAlgebra/FreeModule/Finite/CardQuotient.lean`, `Submodule.natAbs_det_basis_change`,85 | Basis-change determinant and quotient cardinality. The probe reconstruction is additional mathematics. |
| Gauss norm | `Mathlib/RingTheory/Polynomial/GaussNorm.lean`, definition59, `isNonarchimedean_gaussNorm`175, `gaussNorm_mul`281 | Positive radius and the appropriate nonarchimedean absolute value. |
| Reversed characteristic polynomial | `Mathlib/LinearAlgebra/Matrix/Charpoly/Coeff.lean`, definition290, zero evaluation327; `TauCeti/LinearAlgebra/Matrix/Charpoly/Reverse.lean`, `Matrix.eval_charpolyRev_eq_det_one_sub_smul`,172 | Arbitrary-point evaluation is the repaired Tau Ceti citation, over any commutative ring and finite index type. |
| Ordinary and extended valuation | `Mathlib/NumberTheory/Padics/PadicNumbers.lean`, `valuation`1052, `valuation_zero`1062, `addValuationDef`1152, `addValuation`1234 | Ordinary valuation is integer-valued and zero at zero; extended valuation takes infinity there. |
| Integral reduction | `Mathlib/NumberTheory/Padics/RingHoms.lean`, `PadicInt.toZModPow`,446 | The native reduction map used for precision modulo pⁿ. |
| Teichmüller and power sums | `Mathlib/RingTheory/WittVector/Teichmuller.lean`,93; `WittVector/Domain.lean`,113; `Mathlib/FieldTheory/Finite/Basic.lean`, `FiniteField.sum_pow_units`,290 | Multiplicativity, the characteristic-p/domain hypotheses and the reduced finite-field sum. |
| Existing quotient Bockstein | `TauCeti/Algebra/Homology/CochainComplex/NormalizedDecalage/Bockstein.lean`,77 | Torsion-free-term hypotheses distinguish this quotient construction from the general derived Kummer fiber. |
| Weak completion | `TauCeti/RingTheory/Dagger/WeakCompletion/Basic.lean`, growth set100, `TauCeti.Dagger.weakCompletion`222 | Native carrier for a finitely generated algebra over a commutative ring. Laurent evaluation and the arithmetic comparison are extra interfaces. |

Object searches covered the pinned libraries, main roadmaps, the supplied open heads and board designs. The new probe recovery, score/readout and finite-window estimates were distinguished from those ingredients. In particular, main's `TauCetiRoadmap/PadicDifferentialEquationsAndRigidCohomology/README.md` has nuclear determinants at §RD.6.5, line11161, the Frobenius-semilinear Dwork operator at §RD.6.6, line11177, rigid trace at §RD.6.23, line11575, and the fixed-point formula at §RD.6.26, line11633. These do not already state the proposed finite Laurent-window identity over an arbitrary commutative ring.

The sole `gaps` entry, `dwork-trace-laurent-windows`, has that roadmap and Layer RD.6 as owner. The contract in this design, lines1298–1323, plans its general several-variable statement and coefficient-cycle route; targets 2.6(a),(c) cite the planned addition. RD.6 exists on main, and no competing owner of this finite statement was found. At design stage this is a legitimate planned addition, not an absent deliverable or an unowned prerequisite. No supplier file has been changed.

Overlap check: read NeronModelsAndHeights (pull request 9780), DivisorClassesOnSurfacesOverFiniteFields (8015), DivisorClassesOnSurfacesOverFiniteFieldsPartII (8589), ActivationOfProjectedProductsPartIV (9036), DivisorClassesOnSurfacesOverFiniteFieldsPartIII (8864), and PadicDifferentialEquationsAndRigidCohomology on main. NeronModelsAndHeights owns the volume (§3.4); the DivisorClasses base owns the global BSD/Tate application, its Part II the based-family infrastructure, and Part III the étale Sha description and torsion (§§1.2,2.3). Activation's scores and windows concern projected products and share no construction here. The p-adic roadmap owns the analytic trace/determinant theory and the planned finite extension. No dropped cited id, open revision dependency, conflicting head or second copy was found; the closest-results list was empty.

### Supplier citations and gates

Every Needs line and the supplier list was read. The readable sections resolve as follows; these are mathematical checks of the contents, not merely matching numbers. The board designs cited below are not thereby certified as admitted suppliers.

| Supplier | Sections opened | Content used here |
| --- | --- | --- |
| CrystalsAndSyntomicWindows | `packages/CrystalsAndSyntomicWindows/design/README.md`,1.1(b)–(f),(j)–(l) | Coefficients, weak completion, reduction/evaluation, support/rates and Witt eigenspaces. |
| CrystalsAndSyntomicWindowsPartIII | Its design README,1.1, lines132–158 | Weak universality used to construct the theory, rather than another assumed class. |
| CrystalsAndSyntomicWindowsPartIV | Its design README,3.4(g),(h), lines833–869 | The constructed crystal theory and its specialisation. |
| CrystalsAndSyntomicWindowsPartVI | Its design README,0.8(a),(b), lines156–193;1.1(a),(b),296–325;2.3(b),613;3.6(d),952–961;3.7(e),(g),1074–1100 | Fibers and exchange, frames/cup products, squares, window comparisons and the explicit comparison constant `C=a+2b+2`. |
| AbelianDualityAndLiftingPartII | Its design README,1.2(e),284–303;3.5(e),619–650;3.9,755–778 | UV, models and the henselian-pair proof of Mod, without replacing them by consumer-specific assumptions. |
| NeronModelsAndHeightsPartII | Its design README,1.1,115–155;3.3,579–620 | Geometric Frobenius traces, heights, bases modulo torsion and regulators. |
| AbelianDualityOnTori | Its design README,2.6(b),457–490 | Surjectivity with internally divisible kernel and the torsion/cokernel conclusions used by the readout. |
| NeronModelsAndHeights | Open head 9bc9937, `TauCetiRoadmap/NeronModelsAndHeights/README.md`,3.4(c),779–789 | Volume `q^χ` times the component-factor product; constant-family convention at844–846. |
| DivisorClassesOnSurfacesOverFiniteFieldsPartIII | Open head f01f9a3, its README,1.2,166–194;2.3,345–386 | Sha as the local-kernel intersection and its torsion input, including2.3(a), rather than a relocated statement in another roadmap. |
| PadicDifferentialEquationsAndRigidCohomology | Main README,RD.6.5,6.6,6.23,6.26 and Layer RD.6 | Existing analytic/cohomological counterparts and the proper home of the planned finite addition. |

The dependency gate output was:

```text
candidate: FunctionFieldLeadingTermsPartIII is not in the merge order yet; checked as if placed after AbelianDualityOnTori (the intake inserts it when its design is accepted)
depcheck: 160 roadmaps, 1043 edges, 0 problem(s)
```

There was no UPWARD or CYCLE line. The section gate returned 64 UNRESOLVED lines and no CYCLE, HELD, NO-NEEDS or UNSECTIONED line. The table below gives their complete content grouped by supplier. Each `line: ids` expands to one output line per id of the exact form `UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIII/README.md:<line>: <supplier> §<id>: no roadmap has that name`.

| Supplier in output | Line and section ids | Count |
| --- | --- | ---: |
| CrystalsAndSyntomicWindowsPartVI | 251:0.8;286:0.8,1.1;324:0.8,1.1;693:2.3,3.6;694:0.8;752:3.6;877:1.1;974:1.1,3.6,3.7;1037:3.7 | 14 |
| FunctionFieldLeadingTerms | 324:5.16;469:1.1,3.10;530:3.10;616:1.1,1.2;693:3.10;751:1.3;877:3.10;972:1.3,1.5,3.10,5.16,5.20;1039:1.3,2.25,2.7,4.23,5.20 | 19 |
| NeronModelsAndHeightsPartII | 381:3.3;976:1.1,3.3 | 3 |
| CrystalsAndSyntomicWindows | 530:1.1;616:1.1;694:1.1;751:1.1;973:1.1 | 5 |
| AbelianDualityOnTori | 878:2.6;975:2.6 | 2 |
| TransferToTheTorus | 971:1.1,1.2,1.3,1.4,1.5 | 5 |
| FunctionFieldLeadingTermsPartII | 972:3.9,4.13;1038:3.12,4.21 | 4 |
| CrystalsAndSyntomicWindowsPartIV | 973:3.4;1036:3.4 | 2 |
| CrystalsAndSyntomicWindowsPartV | 973:2.2;1037:2.2 | 2 |
| CrystalsAndSyntomicWindowsPartVII | 974:1.1,3.7;1038:3.7 | 3 |
| AbelianDualityAndLiftingPartII | 975:1.2,3.5;1038:1.2,3.9 | 4 |
| CrystalsAndSyntomicWindowsPartIII | 1036:1.1 | 1 |

The footer was:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: NeronModelsAndHeights (#9780 at 9bc9937); DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3)
sections: 64 finding(s) against a8baa2996bb7 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Of the 64 lines, 31 concern seven readable board designs in the preceding table. The other 33 concern the five unavailable texts listed below. This is the previously settled intake/admission problem, not evidence that this design should write those suppliers again. No missing unit was inferred from the legitimate design-stage addition.

### Headlines and downstream use

The four headlines in the opening are the all-prime readout, finite Dwork trace, determinant theorem at p, and conditional torus input. Sections3.9(e),2.6(a),2.8(b),3.10 state them, with3.12 adding the absolute-value and supplier-application forms. The readout and finite trace can be expressed on native finite-group, polynomial and matrix carriers with simple definitions; the determinant and torus statements still need the stated comparison/frame and arithmetic-family interfaces. The design records these distinctions. This is not a finding that a design lacks a package's Lean file. There is no sorried theorem to probe for padding or own declaration to compare to a Lean name at this stage.

Downstream use: all-prime conclusion (§3.9(e)), 6 clauses: finitely generated X,Y and regulator → §1.3(c),(d), §3.9(c); torsion S and one finite primary part → §3.9(e) hypotheses; precise finite-level inequalities → §3.9(c); eventual readout at each prime → §3.9(d),(e); R=r → single-prime argument §3.9(d); finite S and positive rational formula → §3.9(e), using finite rational support. These abstract clauses can be checked independently of the missing arithmetic suppliers.

Downstream use: determinant theorem at p (§2.8(b)), 7 clauses: Laurent coefficients and rate → §2.5(a) and CrystalsAndSyntomicWindows §1.1; two-block P,V → §2.5(d); moment hypothesis → §2.6(b); finite trace → §2.6(a) and the planned RD.6 addition; matching and precision comparison → §2.6(c),(d); horizon and uniform quantifiers → §2.8(a); frame score and weight → §2.7(c), §2.8(b), CrystalsAndSyntomicWindowsPartVI §3.6. The block-weight and zero-rank calculations above test the interface.

Downstream use: torus leading term (§3.10, strengthened application §3.12), 8 clauses: family and KT statement → TransferToTheTorus §§1.1–1.5 (not readable); positive regulator → NeronModelsAndHeightsPartII §3.3; torsion Sha → DivisorClassesOnSurfacesOverFiniteFieldsPartIII §2.3(a); rational fraction/lead → FunctionFieldLeadingTerms §§1.3,4.23 (not readable); characteristic moments → CrystalsAndSyntomicWindowsPartV §2.2(e) (not readable); comparison and characteristic score → CrystalsAndSyntomicWindowsPartVI §3.7(g), this §2.8; arithmetic/depth/tame inputs → this §1.2 and the explicitly assumed home theorems in §3.12(b), with the unavailable homes recorded below; global finiteness and value, or absolute value without sign → §3.9(e), §3.12(a),(c). OAI26lib's twelve-argument instance verifies the assembly shape; it does not by itself verify the present roadmap interfaces at the unreadable homes.

### Filed text

I compared all eleven numbered sections of the filed text, board issue 45412, including hypotheses, statuses and supplier citations. The formal-source T1 statements remain attributed as such; T2 routes remain T2. The general application in3.12 does not replace3.10. The repaired column and constant examples are supplementary Checks, not alterations to filed target statements.

| Filed section, board issue 45412 | Design location | Disposition |
| --- | --- | --- |
| 1, probes and Bocksteins | 1.1 | Reworded; same maps, sign, bounds and status. |
| 2, scores | 1.2 | Reworded; same profile and score. |
| 3, layers and bases | 1.3 | Carried with the earlier corrected primary-image route (earlier F02); the theorem is retained. |
| 4, precision and Gauss bounds | 2.4 | Reworded; the false explanatory valuation sentence is still carried and is the subject of R01, not an unrecorded departure. |
| 5, Laurent windows | 2.5 | Reworded; same column hypotheses and bounds; repaired extra Check. |
| 6, finite trace and matching | 2.6 and planned RD.6 supplier addition | Same mathematical claims and statuses; full ring generality and planned supplier ownership retained. |
| 7, squares and scores | 2.7 | Reworded; same square, costs and comparison. |
| 8, horizon and determinant | 2.8 | Reworded; same eventual quantifiers; repaired extra constant example. |
| 9, single levels and readout | 3.9 | Reworded; same inequalities, hypotheses and conclusion. |
| 10, torus input | 3.10 | Reworded; twelve inputs and positive formula retained. The Sha citation follows the filed text to DivisorClassesOnSurfacesOverFiniteFieldsPartIII §2.3(a). |
| 11, comparison with manuscript | Provenance section | Moved; distinctions between formal development, manuscript and Kato–Trihan retained. |

Filed text: 11 sections compared; departures: none.

### Beyond the filed text

The additions are §3.12's absolute-value and explicit supplier-application forms, the native Gauss-norm compatibility, the disc explanation and proof details, extra boundary Checks, expanded ownership/contracts and acceptance-test guidance. The planned general finite trace statement carries the supplier addition already specified by the filing. The additional route's unrestricted coefficient minimum is included in R01. The extra application follows by taking absolute values and supplying the named hypotheses; it does not establish the unavailable home theorems by assertion.

Source independence: 20 comparisons across 3 sources, comprising the eleven sampled-section comparisons, five further definition/route passages, the Dwork counterpart and three manuscript provenance passages; no copied prose or reused table found. OAI26lib supplies 12 of the 13 explicit source-locator blocks attached to the numbered layers, Dwo62 one. Its module arrangement was compared: LeadingCoefficient supplies parts of both Layers1 and3, while DworkTrace supplies Layer2. The probe→score and bound→window→square→determinant dependencies, followed by the all-prime application, force the order; it is not a source contents sequence. KT03's text was not available for comparison.

Research link: The torus formula feeds function-field BSD in OpenAI (2026), OAI26TCD §§1.1,13.2,13.4 and OAI26lib's assembly. Kato–Trihan (2003) is the published conditional-BSD context identified there; Dwork (1962), §2, supplies trace/determinant background. This connection rests on the opened texts and the README's provenance.

Scope: in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions”, covers the OpenAI formal development's publication, personal-mathematics and fit tests. The field is arithmetic geometry, feeding BSD. Dwork's venue, Publications Mathématiques IHÉS 12 (1962), was read; Kato–Trihan's Inventiones Mathematicae 153 (2003) citation was verified in OAI26TCD. The lowest ingredients are native finite-group, matrix and p-adic algebra.

## Not verifiable

- FunctionFieldLeadingTerms, FunctionFieldLeadingTermsPartII, TransferToTheTorus, CrystalsAndSyntomicWindowsPartV and CrystalsAndSyntomicWindowsPartVII have no readable roadmap text in the supplied main tree, open-head material or board designs. The board package index was consulted before concluding this. Their referenced target/filed material is not a substitute for their completed designs. Consequently their cited sections and the assertions that their classes are proved without further named inputs remain unverified. This carries the earlier settled admission disposition, not a new finding.
- The OAI26lib source signatures and the cited proof text were readable, but its full formal development was not rebuilt. In particular, source-text verification does not certify the transitive axiom inventory of its assembly.
- KT03 is settled as uncertified in the manifest. I neither requested it again nor claimed to have checked its theorem text. The bibliographical and contextual checks above are narrower.
- Elaboration is not available (this lane does not elaborate). There is no design-stage Lean file on which to run binder, padding or import tests.
- The brief does not identify the roadmap author's identity sufficiently to compare it with source authors. No identity-based conclusion is drawn.

Automatic checks set aside as false positives: the 31 section-check lines concerning the seven readable board designs, solely insofar as they say “no roadmap has that name”; their section content was opened as recorded above. For example, the exact line `UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIII/README.md:251: CrystalsAndSyntomicWindowsPartVI §0.8: no roadmap has that name` conflicts with the readable design's §0.8. This does not settle admission to the supplier order. The other 33 unresolved lines were not set aside as false positives.

## Source issues

- none

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "codex", "head": "d10284831792a88f77fd04c2c9e49596d1c13813", "job": "REV-DESIGN-FunctionFieldLeadingTermsPartIII~3", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-3"} -->
