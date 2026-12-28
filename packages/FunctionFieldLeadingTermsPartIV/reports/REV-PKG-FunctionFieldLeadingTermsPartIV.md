<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48558#issuecomment-8150814252 -->
Review (codex) of 3471843

Verdict: needs_changes

**Source independence:** 20 readable passages compared with 3 sources, including the readable seeded passages and five further passages from 1.2, 2.3, the degree conventions and the Lean definitions; no copied expository passage found. Largest share OAI26lib: 23 of 29 source-key citation occurrences before References (counting citation occurrences, not every declaration grouped within one locator). Its module inventory and the OAI26TCD contents were compared with the roadmap: the five layers are not a one-to-one transcription of either. The source-code expression of `Leading` is reported for licence review below.

**Research link:** The README connects its analytic and cohomological comparisons to function-field Birch–Swinnerton-Dyer. OpenAI (2026), Theorem 1.2 and §13, states that goal and the one-primary route; Milne (2006), III Corollary 9.7, gives the Jacobian comparison, and the cited Kato–Trihan (2003) theorem supplies the general one-primary implication.

**Scope:** in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions”, covers the non-refereed OpenAI Lean collection carrying these targets. The field is arithmetic geometry. Kato–Trihan, Inventiones Mathematicae 153 (2003), 537–592, is independently listed in OAI26TCD's bibliography. Native schemes, abelian varieties and sheaf cohomology give the library connection. No separate author-owned mathematical theory was identified.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

1. **F01** (P2) Top cohomology is not a single Tate line without geometric connectedness.

   The proposed proof of the arithmetic trace formula applies a one-dimensional identification outside its hypotheses. In `packages/FunctionFieldLeadingTermsPartIV/additions/arith-normalised-weil.md`, line 5 identifies `H^(2d)` with `ℚ_ℓ(−d)` and makes Frobenius scalar on it, whereas line 3 allows every smooth projective scheme of pure dimension `d`. For `X₀ = ℙ¹_𝔽₂ ⊔ ℙ¹_𝔽₂`, `H² = ℚ_ℓ(−1)²`, of dimension 2 rather than 1. Even connectedness over the ground field would not suffice: `Spec 𝔽₄` over `𝔽₂` has geometric `H⁰ = ℚ_ℓ²`, with Frobenius interchanging the factors rather than acting as the identity. The trace formula itself passes these tests: respectively `2 + 2/2 = 6/2 = 3` and `0 = 0`.

   Keep the general statement. Replace the identification by the perfect pairing obtained by composing cup product with the trace `H^(2d) → ℚ_ℓ(−d)`. Its equivariance gives `tr((Φ*)⁻¹ on Hⁱ) = q^(−d) tr(Φ* on H^(2d−i))` without identifying the entire top cohomology with the target of trace. This is precisely the duality supplied by `TauCetiRoadmap/EtaleCohomologyFoundations/README.md`, §§F.5–F.6, lines 1924 and 2006. On two projective lines the pairing is the sum of the two component pairings; on `Spec 𝔽₄` it is invariant under their exchange. Both repair tests give the values above. The filed text, board issue 45413, §8 Addition 1, uses this eigenvalue consequence of duality without the erroneous identification.

2. **F02** (P2) An exact sequence of Godement resolutions need not be termwise split.

   The proposed homotopy extension in `packages/FunctionFieldLeadingTermsPartIV/additions/godement-sheafh-naturality.md`, lines 31–34, relies on a splitting which need not exist. On the Zariski site of `Spec 𝔽₂`, apply the construction to `0 → ℤ → ℤ → ℤ/2 → 0`, with first map multiplication by 2. The degree-zero Godement functor is the identity. A splitting would therefore give an integer `m` with `2m = 1`; none exists. Exactness of stalks and products does not imply splitting.

   Replace “termwise split injection” by “termwise injection”, and state that the homotopy extends because its target terms in the injective resolution are injective. This is the route already specified in the filed text, board issue 45413, §12 Addition 2. It works on the test: a map from `2ℤ` into an injective abelian group extends to `ℤ`; for example the map `2n ↦ n` into `ℚ` extends as `n ↦ n/2`. No splitting of multiplication by 2 is needed. Naturality and compatibility with connecting maps remain the intended conclusions.

**Summary.** Two proof sentences in the supplier additions are false: top cohomology need not be one Tate line, and an injection of Godement complexes need not split. Both conclusions admit local repairs retaining their stated generality. The Lean acceptance test elaborates with only its four expected `sorry` warnings; there is one small correction and no format notes. Verification of three suppliers' package heads and the settled, inaccessible Kato–Trihan source remains limited as recorded below.

## C01 — The Godement addition shares its section number with another addition awaiting merge.

The second to merge renumbers its addition and its citations. This package assigns §2.27 to Godement naturality (`packages/FunctionFieldLeadingTermsPartIV/additions.json` and `additions/godement-sheafh-naturality.md`, line 1). Pull request 7685 already uses §2.27 for étale direct images along integral morphisms in `TauCetiRoadmap/SchemeAndStackFoundations/README.md`, line 7048, and §2.28 for Godement cochains, line 7088. Those are different units. Preserve their subjects and update the consuming references when choosing the free id at merge; the collision does not invalidate the mathematical addition.

## Questions for the author

The available board texts for AbelianDualityAndLifting, NeronModelsAndHeightsPartII and FunctionFieldLeadingTerms are their designs, not their package READMEs. Can the next review be supplied their current package heads, especially FunctionFieldLeadingTerms §§1.26–1.27? The accessible design still assigns trace sums and families to TransferToTheTorus, whereas this package cites their relocated sections. I have not treated an unavailable head as proof of a nonexistent section.

## Verified sound

The review covered the 17 numbered README units, both supplier additions, the 12 Lean declarations, metadata and the four-entry source manifest. No previous package review was supplied. No maintainer notes were supplied. The package has no sorry-defined data, option override, executable algorithm, machine path or forbidden supplier dependency. The two additional units 4.16–4.17 state prerequisites of 4.10 rather than deriving them from it. The theorem of 4.10 remains conditional on the transfer class; 5.15 supplies the separately cited Kato–Trihan route. `core = true` agrees with the number-theoretic subject.

The following table records explicit adversarial calculations. It covers every sampled unit, the four Lean theorems, the Euler-product headline, and both findings. Numerical tests supplement the comparison of hypotheses and source statements; they are not offered as proofs of the general theorems.

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 1.1 predicates and formula | Zero abelian variety | rank 0, torsion orders 1, `#Ш=1`, empty determinant 1, `χ=0`, every `c_v=1`; formula `1·1/(1·1)·q⁰·1=1`; constant L-function has leading coefficient 1 | agrees; the trivial group has cardinality 1 | none |
| 1.1 regulator normalization | Rank-one rational height matrix `(2)`, `p=2`, constants `𝔽₄` | regulator `2 log 2`; absolute degree already includes the factor 2, so multiplying again by `log 4` would give `4 log 2` | distinguishes absolute and relative degree | none |
| 1.2 one-primary premise | Zero variety, characteristic 2, primes 2 and 3 | both primary subgroups have cardinality 1; Claim has formula 1 in either case | characteristic prime is included | none |
| 2.3 point counts and closed-point decomposition | `𝔸¹`, `𝔾_m`, a degree-two point over `𝔽₂` | counts over `𝔽₂,𝔽₄,𝔽₈`: `(2,4,8)`, `(1,3,7)`; degree-two point contributes `(0,2,0)` | difference 1 has dimension-zero bound; residue-degree multiplicity is 2 | none |
| 2.3 nonreduced and empty cases | `Spec 𝔽₂[ε]/ε²`; empty scheme | point counts 1 and 0 over every finite extension; dimensions 0 and empty respectively | count ignores nilpotents, upper bounds still hold | none |
| 2.3 Euler factors | Constant elliptic curve over `𝔽₂` with trace 0, degree-two place, `z=1/2` | geometric eigenvalues have squares `−1/2`; factor `(1+z²/2)⁻²=64/81`; dropping one multiplicity gives `8/9` | multiplicities essential; local polynomial uses the residue-field Frobenius | none |
| 2.4 bounded ghosts | `F=1/(1−X)`, `1−X`, `1+X` | positive-degree ghosts respectively `1`, `−1`, `(-1)^(n+1)`; leads `(-1,1)`, `(1,1)`, `(0,2)` | all lead coefficients positive, poles and zeros both allowed | none |
| 2.4 total division | `F=(1−2X)/(1−2X)` | ghosts 0; at `X=1/2` value `0/0=0`; near 1 the lead is `(0,1)` | nonnegativity, not strict positivity at every interior point, is the correct claim | none |
| 2.4(e), `lead_pos_of_bounded_ghost_add` | `F=1−2X`, `G=1/(1−2X)` | ghost sums 0, lead of F `(0,−1)`, but `G(1)=−1` | excluded exactly by `G(1)>0`; bounded sum alone is insufficient | none |
| 2.5 rotation | `d=2`, `ζ=−1`, `Q=1+X+X²` | `Q(z)+Q(−z)=2+2z²=2(contract₂ Q)(z²)` | coefficient selection and factor d agree | none |
| 2.5, `continuation_of_germ` | One index of degree 2, `P=1−X`, `e=2`, `F=1/(1−X²)` | at `z=1/2`, product and F are `4/3`; contracted pair evaluated at `z²` is `1/(1−1/4)=4/3`; leaving the denominator uncontracted gives `16/15` | contraction is required | none |
| 2.5 leading normalization | `F=1−X²`, `p=2`, `e=2` | lead at X=1 is `(1,2)`; after descent, `1−4^(1−s)` has quotient by `s−1` tending to `log 4=2 log 2` | matches `a(log p)^r`, not `a(log q)^r` | none |
| 2.5, `leading_of_germ` | Empty index set, `num=den=1`, any `p>1,e>0` | empty product 1, contracted pair `(1,1)`, lead `(0,1)`, limit 1 | actual germ boundary case; `p=1`, `e=0` excluded | none |
| 3.6 fibre and torus estimates | Elliptic curve with `p=2,a=0`; zero-dimensional abelian scheme | fibre error `abs(3/2−1)=1/2 ≤ 9/2`; on the torus over `𝔽₂` error `1/2 ≤ 9`; dimension-zero error 0 | signs and generous constants agree | none |
| 3.7 correction | Same elliptic curve, `L=1+2X²` | `L(1)=3`; ghosts at n=1,2 are 0,4; arithmetic pullback traces at n=1,2 are 0,−1, so `−2^n tr` gives 0,4 | verifies inverse Frobenius and Tate factor | none |
| 3.8 and `two_main_terms` | `X=ℙ¹×ℙ¹`, d=1, q=2, `L=1` | n=1: `9/2−2=5/2`; n=2: `25/4−4=9/4`; both bounded by C=3 | leading term q^n and normalization q^(nd) agree | none |
| 3.8 curve case | Elliptic curve with q=2,a=0, d=0; `L=1+2X²` | n=1: `3−(2+0)=1`; n=2: `9−(4+4)=1`; C=1 | second term is the degree-one correction | none |
| 3.9 smooth open and sign | `U=E×𝔾_m`, same E | trace-sum ghosts at n=1,2 are 0,−3; correction ghosts 0,4; sums 0,1. L-fraction `(1+X²/2)/(1+2X²)` has value `1/2` at 1 | bounded sum yields positive lead; the quasi-projective total space is not proper | none |
| 4.16 leading value and KT | Constant E over the torus, same p and a | ends factor `(3/2)²=9/4`, volume `2·9/4=9/2`, torsion product 9, regulator 1, `#Ш=1`; family leading value `(9/2)/9=1/2` | agrees with torus L-fraction | none |
| 4.17 transfer and torus classes | Zero family and predicate identically false | zero family has L=1, KT conclusion coefficient 1; implication from KT to false would require `True→False` on this family | transfer quantifies over an actual family, not arbitrary unconnected data | none |
| 4.10 end restoration | Same constant E | torus lead `1/2`, divide by ends `9/4` gives `2/9`; complete formula `q/N²=2/3²=2/9` | finite Euler factors have the stated direction | none |
| 4.11 internal assembly | Zero variety and either prime above | finite primary part 1 gives Claim; line bundle O on `ℙ¹_𝔽₂` has `(h⁰,h¹,h²)=(1,0,0)` | coverage and line-cohomology clauses are separate from the one-primary deduction | none |
| 5.12 degree, cohomology, leading comparisons | O(1) on `ℙ¹_𝔽₄`; point with `𝔽₂` coefficients; `1−2^(1−s)` | degree `2 log 2=log 4`; cohomology cardinalities 2 in degree 0 and 1 above, dimensions 1 and 0; order 1 and leading coefficient `log 2` | keeps cardinality distinct from dimension, and order distinct from the raw limit predicate | none |
| 5.13 headline | Zero abelian variety | both statement-file and internal formulas 1; rank/order 0; finite Ш cardinality 1 | agrees with the owner's headline, cited rather than redeclared | none |
| 5.14 assembly | Closed terms at the source, and zero object | source KatoTrihan constructor takes 6 class inputs; TheoremA takes 2; statement comparison takes 3; closing them leaves 0 free class arguments; zero-object leading formula is 1 | provenance records closed terms; does not prove missing suppliers by itself | none |
| 5.15 Kato–Trihan reading | Nonsplit multiplicative `I₅`; constant E above | Frobenius −1 on `ℤ/5`: fixed subgroup cardinality 1, orbit count 3; constant complete leading value `2/9` | `c_v` counts rational points, not orbits or all geometric components | none |
| DWP addition 4.8 | Two projective lines over `𝔽₂`; `Spec 𝔽₄` over `𝔽₂` | top ranks 2 versus asserted 1; alternating traces 3 and 0 versus normalized point counts 3 and 0 | theorem survives, proof identification fails | R01 |
| SSF addition 2.27 | One-point Zariski site, multiplication by 2 on ℤ | first Godement injection is ×2; retraction would require `2m=1`; extension to injective target ℚ uses `m=1/2` | exact but not split; injectivity repairs the argument | R02 |

The examples distinguish arithmetic/geometric Frobenius, absolute/relative degree, zeros/poles, finite products at missing places, and fixed points/orbits. Field and finite-extension hypotheses exclude q=1 and degree zero. The natural-number order in `Leading` is deliberate: poles are tested in `IsLead`, while the leading theorem assumes a nonnegative order. No theorem silently drops projectivity, smoothness, geometric connectedness or the rational point. The local correction factors are nonzero because their value at 1 is positive.

### Source sample and statuses

All source identifiers below are the manifest's existing keys. OAI26lib was read as text at commit 25d68c0, not executed. Its locators are file paths relative to `lean/OAI/`; `FF` below abbreviates `AlgebraicGeometry/FunctionFieldBSD/` only in this table. The extraction line numbers distinguish declarations within these files. The paper's page numbers below are its printed pages. KT03 remains the settled uncertified exception.

| target | source opened at locator | conclusion of verification |
| --- | --- | --- |
| 1.1 | OAI26lib, `FF/BirchSwinnertonDyer.lean`, `Continuation`, `Leading`, `FiniteCoh`, `Claim`, `TheoremA`, extraction lines 36–126 | Quantifier order, total cardinalities/products, regulator factor and full Claim agree. `Leading` itself does not assert meromorphy. |
| 2.4 | OAI26lib, `FF/LFunctions/Analytic.lean`, `eventually_hasSum_log`, `exp_sum_eq`, positivity and `IsLead` results, lines 45–159 | Bounded ghosts give nonnegative values even at common roots; positive lead and positive-factor removal have the hypotheses written. |
| 2.5 | OAI26lib, `FF/LFunctions/Continue.lean`, `rotation`, `descend`, `Germ.continuation`, `Germ.leading`, lines 42–202 | The existence theorem's proof constructs the contractions. The generalized countable-degree formulation retains positivity and divisibility of degrees and p>1. |
| 3.6 | OAI26lib, `FF/LFunctions/Sign.lean`, `product_estimate`, `fiber_estimate`, `total_estimate`, lines 41–108 | Factors are counted with multiplicity; powers and bounds agree. Frobenius-polynomial class remains an input. |
| 3.7 | OAI26lib, `FF/LFunctions/Correction.lean`, `bijective_tate`, `ghost`, `correction`; `FF/KummerCohomology/AdicCoord.lean`, `expZ`, `expQ`, `semilinear_expQ`; `PicTate.lean`, `toPicQ_pull`, `toPicQ_bijective` | Kummer comparison has invertible ℓ, properness and algebraically closed constants in this use. The semilinear roots-of-unity calculation supplies the factor p^n and the negative trace. |
| 3.8 | OAI26lib, `FF/KummerCohomology/Weil.lean`, `Weil` fields; `FF/LFunctions/MainTerms.lean`, `trace_le`, `trace_zero`, `estimate`, `two_terms` | High-degree vanishing, semilinear trace and arithmetic weights are separate fields. The point-count theorem uses arithmetic normalization and the Picard correction. R01 concerns the added derivation, not a misquotation of these declarations. |
| 3.9 | OAI26lib, `FF/LFunctions/NonProper.lean`, `geom_target`, `smooth_qp`, lines 25–57; `Special.lean`, `GmSign`; `Sign.lean`, final instance | Compactification retains the resolution input. The sign instance has the stated class inputs; the more general finite-field form is added beside the prime-field form. |
| 4.16 | OAI26lib, `FF/LFunctions/KT.lean`, `Family.leading`, `Family.KT`, lines 25–35 | Positive rational regulator, finite generation and one-primary hypothesis occur in the intended order. |
| 4.17 | OAI26lib, same file, `GmKT`, `SpreadKT`, lines 37–49 | General predicate and family quantifiers agree. This unit states the transfer class; it does not claim its proof. |
| 4.10 | OAI26lib, `FF/LFunctions/BirchSwinnertonDyer.lean`, `complete`, `family`, `spread`, `claim`, final KatoTrihan instance, especially lines 180–234 | The six class inputs and finite-end product agree; supplied local facts and heights, rather than a conclusion-containing hypothesis, construct Claim. |
| 4.11 | OAI26lib, same file, `theoremA`, lines 238–243 | KatoTrihan plus MinSha give Claim; coverage and coherent finiteness are separate inputs already proved there. |
| 5.12 | OAI26lib, `FF/StatementComparison/{BirchSwinnertonDyer,EtalePullback,Height,LSeries,Volume}.lean`: `birch`, `isoH`, `isoH_pull`, `isoH_conn`, `regulator_iff`, `leading`, `isoZar`, `exists_volume` | The comparison preserves pullback, connecting maps, degrees and regulator normalization. Complete versus outline labels are retained; R02 is in the added proof route. |
| 5.13 | OAI26lib, `ArithmeticGeometry/FunctionField/BirchSwinnertonDyerTheorem.lean`, `birch_swinnerton_dyer`, lines 17–21 | Closed theorem term exists at the cited source; README carries it by citation to the owner's §10.8. |
| 5.14 | OAI26lib, `FF/Assembly/BirchSwinnertonDyer.lean`, named `.functionBSD` terms, especially lines 412–531 | Checked the sign, torus, transfer, one-primary, internal-statement, proper-height and local-setup inputs; distinguishes class signatures from their closed terms. |
| 5.15 | KT03, Chapter I main theorem, printed p.541, inaccessible; `TauCetiRoadmap/DivisorClassesOnSurfacesOverFiniteFields/README.md` §§5.3 and 10.7(c) opened | Supplier explicitly includes ℓ=p and the complete formula. Direct verification of KT03's page is not claimed. |

Additionally checked MilneADT III, the hypotheses before Proposition 9.6, printed p.297, and Corollary 9.7, p.298: the surface/fibration hypotheses and the locally trivial degree-one divisor condition are retained in README 1.2's comparison. This citation is not used to replace the general Kato–Trihan assertion. OAI26TCD Theorem 1.2 and context on printed p.2, §13.2 p.63, §13.4 p.70 and §13.5 pp.73–74 were opened: the full BSD statement, one-primary reduction, special-value calculation and positivity discussion match their limited roles in the README. All four cited works have manifest entries; no additional source was fetched or requested.

### Lean, native declarations and duplication

Ran `lake env lean` on `packages/FunctionFieldLeadingTermsPartIV/Suggested.lean` from the pinned content checkout: exit 0, with only `declaration uses sorry` at lines 112, 126, 136 and 159. No missing Tau Ceti object file required a build. On an isolated copy, each of the four theorem bodies was tested with `simp`, `rfl` and `infer_instance`; none closed the goal. The copy also elaborated `#check @name` for all 12 declarations. All explicit hypotheses survived, including the countability, positive-degree, finite-field, smoothness and geometric-connectedness assumptions. No one-lemma duplicate of these four conclusions was found in the pinned definitions and object searches. Elementary logarithm and finite-field counting lemmas do not state these conclusions. There is no padding deletion to request.

The headline inventory is: Euler-product convergence (2.3), bounded-ghost positivity (2.4), rational continuation and its leading coefficient (2.5), the two main terms (3.8), the torus sign (3.9), Claim from one primary part (4.10–4.11, 5.15), and comparison with the statement file (5.12–5.13). The four statable conclusions are the four admitted theorems. The module docstring names each remaining headline and its missing combined interface. Existing abelian-variety and Néron-model carriers alone do not provide fibre Frobenius polynomials, the local-factor/height/volume package or these statement-file comparisons. The generalized germ theorem is a genuine theorem of the README, not a replacement for an unstated geometric headline.

Opened the following pinned declarations and their surrounding hypotheses. Paths in this table start at the respective library root.

| declaration | file and line | what it supplies, and its boundary |
| --- | --- | --- |
| `exists_finite_inj_algHom_of_fg` | `Mathlib/RingTheory/NoetherNormalization.lean:295` | Finite injective polynomial-algebra map for a finite-type nontrivial algebra over a field; the empty affine chart is dealt with separately. |
| `linearIndependent_algHom_toLinearMap` | `Mathlib/LinearAlgebra/LinearIndependent/Lemmas.lean:481` | Dedekind independence; does not itself count points of a scheme. |
| `Scheme.SpecToEquivOfField` | `Mathlib/AlgebraicGeometry/ResidueField.lean:407` | Morphisms from a field spectrum are points with residue-field embeddings; no finite-type or finiteness assertion is part of the definition. |
| `FiniteField.natCard_algHom_of_finrank_dvd`, `nonempty_algHom_iff_finrank_dvd` | `Mathlib/FieldTheory/Finite/GaloisField.lean:298`, `:310` | Counts and existence with divisibility; base-field structures and finite target are explicit. |
| `Complex.hasSum_taylorSeries_neg_log` | `Mathlib/Analysis/SpecialFunctions/Complex/LogBounds.lean:280` | Principal logarithm series for norm <1. |
| `Complex.hasSum_taylorSeries_on_ball` | `Mathlib/Analysis/Complex/TaylorSeries.lean:48` | Taylor summation; no rational-ghost positivity theorem. |
| `AnalyticOnNhd.eqOn_of_preconnected_of_eventuallyEq` | `Mathlib/Analysis/Analytic/Uniqueness.lean:224` | Identity theorem with connected-domain hypotheses. |
| `AnalyticAt.eventually_eq_zero_or_eventually_ne_zero` | `Mathlib/Analysis/Analytic/IsolatedZeros.lean:112` | Isolated-zero alternative needed near the leading point. |
| `AlgebraicGeometry.isCommMonObj_of_isProper_of_geometricallyIntegral` | `Mathlib/AlgebraicGeometry/Group/Abelian.lean:131` | Commutativity with properness and geometric integrality; group objects need not be assumed commutative first. |
| `AbelianVariety.ofGeometricallyIntegral` | `TauCeti/AlgebraicGeometry/AbelianVariety/Basic.lean:227` | Native group-object carrier with proper, geometrically integral structure map; projectivity is a separate supplied theorem. |
| `Scheme.pointSmallEtale`, `Scheme.isConservative_pointSmallEtale` | `Mathlib/AlgebraicGeometry/Sites/EtalePoint.lean:64`, `:124` | Separable-closure stalks, jointly conservative when their image points cover the scheme. |
| `TauCeti.Topology.godementResolution` | `TauCeti/Topology/Sheaves/Godement/Basic.lean:437` | Topological-space construction, not a small-étale-site resolution. |
| `TauCeti.Topology.rightDerivedΓIsoGodement` | `TauCeti/Topology/Sheaves/Cohomology/Godement/Basic.lean:48` | Natural isomorphism of functors in module sheaves on a topological space. |
| `TauCeti.Topology.moduleCohomologyForgetComparison` | `TauCeti/Topology/Sheaves/Cohomology/Forget.lean:176` | Derived module sections compared naturally with the underlying abelian sheaf's `Sheaf.H`. |
| `CategoryTheory.Sheaf.H.pullback_δ` | `TauCeti/CategoryTheory/Sites/SheafCohomology/Pullback.lean:171` | Pullback of cohomology commutes with connecting maps for an exact additive inverse-image functor and its constant-sheaf comparison. |

The real-body definitions in the acceptance test specialize native polynomial, power-series, filter and scheme carriers. They are the small definitions needed for its headline statements. The topological Godement isomorphism is credited to Tau Ceti rather than claimed as new; the supplier addition extends compatibility to the two specified sites and scheme pullbacks. Object searches found the small-étale Godement construction in pull request 7685, which the README cites by its title and owner. Foundational purity, Picard varieties, Néron models, resolution and the statement-file BSD headline remain with their cited owners. No second copy of FunctionFieldLeadingTermsPartIV exists in the inspected main tree, and no conflicting open modification of this roadmap was found.

Overlap check: read NeronModelsAndHeights, AbelianDualityOnToriPartII, DivisorClassesOnSurfacesOverFiniteFields, DivisorClassesOnSurfacesOverFiniteFieldsPartII, DivisorClassesOnSurfacesOverFiniteFieldsPartIII, TwistedBundlesAndHermitianPencils and ResolutionInPositiveCharacteristic; models/Lie volumes belong to NeronModelsAndHeights, torus duality to AbelianDualityOnToriPartII and its cited base, native BSD packages/headline to DivisorClassesOnSurfacesOverFiniteFields, Picard varieties to its PartII, bases/windows/Ш to its PartIII, surface constructions to TwistedBundlesAndHermitianPencils, and resolution/compactification to ResolutionInPositiveCharacteristic. This part owns the analytic deductions and internal-to-statement comparison.

### Supplier resolution and order

The table distinguishes an opened main/open-head statement from a design-only comparison. “Design” is not a claim that the package head was inspected. Main-roadmap citations were checked on main; the relevant new-roadmap heads were NeronModelsAndHeights (pull request 9780, f376c6a), DivisorClassesOnSurfacesOverFiniteFields (8015, a9f7fc6), PartII (8589, b7db0ce) and PartIII (8864, f01f9a3). The Godement-cochain supplier was read in SchemeAndStackFoundations at pull request 7685. Each row corresponds to a cross-roadmap item of a Needs clause; the two additions' own local citations are included as well.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §§1.1 and 1.2 | yes | yes | Bases, windows, sheaf of points and Ш; README lines 114–223 |
| 1.1 | DivisorClassesOnSurfacesOverFiniteFields §§4.2 and 10.4 | yes | yes | Ш sanity example and statement-file notions; lines 816 and 1696 |
| 1.1 | AbelianDualityAndLifting §1.1 (a1), (a2), (b) | design | design only | Coverage and duality; design lines 130–168; package head unavailable |
| 1.1 | NeronModelsAndHeights §§2.2 and 3.4 | yes | yes | Néron models, component counts, Lie Euler characteristic; lines 357 and 740 |
| 1.1 | NeronModelsAndHeightsPartII §§2.2 and 3.3 | design | design only | Local polynomials and heights; design lines 324 and 579; package head unavailable |
| 1.1 | JacobianChallenge §E.2 | yes | yes | Projectivity of abelian varieties; line 934 |
| 1.2 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | yes | yes | The same Ш, including its characteristic-primary part |
| 1.2 | DivisorClassesOnSurfacesOverFiniteFields §4.2 | yes | yes | Constant elliptic sanity example |
| 2.3 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 | yes | yes | Closed points, finite residue fields and windows |
| 2.3 | NeronModelsAndHeightsPartII §§1.1 and 1.6 | design | design only | Frobenius polynomials and their availability; design lines 115 and 218; package head unavailable |
| 2.3 | FunctionFieldLeadingTerms §§1.1 and 1.26 | partly | not fully verified | §1.1 in design; current §1.26 unavailable |
| 2.3 | AbelianDualityAndLifting §1.1 | design | design only | Abelian schemes as groups over a base; package head unavailable |
| 2.3 | WeilConjectures §0.2 | yes | yes | Closed points as Frobenius orbits; line 103 |
| 2.3 | DeligneWeightsAndPurity §1.5 | yes | yes | Abelian point-count product and bounds; line 496 |
| 2.3 | SieveMethodsAndPrimePatterns §5.4 | yes | yes | Uniform algebraic point-count upper bound; line 3466; finite affine cover handles schemes |
| 2.4 | FunctionFieldLeadingTerms §§1.1 and 1.3 (a) | design | design only | Fraction, ghosts and leads; design lines 136 and 231; package head unavailable |
| 2.5 | DivisorClassesOnSurfacesOverFiniteFields §10.4 | yes | yes | Continuation predicate, real logarithm and total division |
| 2.5 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 | yes | yes | Positive absolute degrees and divisibility by degree of the constants |
| 2.5 | FunctionFieldLeadingTerms §§1.1 (a) and 1.3 (a) | design | design only | Fraction and lead operations; package head unavailable |
| 3.6 | NeronModelsAndHeightsPartII §§1.1 and 1.6 | design | design only | Normalized Frobenius trace and count product; package head unavailable |
| 3.6 | NeronModelsAndHeights §1.1 | yes | yes | Torus as a window of the line |
| 3.6 | AbelianDualityAndLifting §1.1 | design | design only | Fibre and relative-dimension setting; package head unavailable |
| 3.7 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §3.8 | yes | yes | Picard variety; injective evaluation with bounded torsion cokernel; line 530 |
| 3.7 | NeronModelsAndHeightsPartII §§1.1 and 1.6 | design | design only | Fitted Frobenius polynomial; package head unavailable |
| 3.7 | FunctionFieldLeadingTerms §§1.1 (a) and 1.2 | design | design only | Ghost definition and determinant/trace identity; package head unavailable |
| 3.7 | SchemeAndStackFoundations §§2.1 and 2.11 | yes | yes | Cohomological pullback and Kummer sequence; lines 4740 and 5479 |
| 3.7 | EtaleCohomologyFoundations §§F.3 and F.4.5 | yes | yes | Finite cohomology and rational realization; lines 1059 and 1629 |
| 3.8 | DeligneWeightsAndPurity §4.3 and Layer DWP.4, §4.8 | yes, with addition | yes, after R01 | Purity at line 874; new §4.8 is the supplied unit |
| 3.8 | EtaleCohomologyFoundations §§F.3.0, F.3, F.4.2, F.4.5 and F.10.2 | yes | yes | Dimension bound, finite-level limits with finiteness, rational cohomology and Frobenius comparison |
| 3.8 | GL2AutomorphicRepresentationsAndTransfer §§R17.6.3a and R17.6.3b | yes | yes | Lefschetz–Verdier formula and contracting local terms; lines 2976 and 3010; used for the semi field |
| 3.8 | NeronModelsAndHeightsPartII §1.6 | design | design only | Frobenius-polynomial hypothesis; package head unavailable |
| 3.8 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §3.8 | yes | yes | Picard variety of smooth projective geometrically connected pointed X |
| 3.8 | FunctionFieldLeadingTerms §1.1 (a) | design | design only | Fraction and ghosts; package head unavailable |
| 3.9 | ResolutionInPositiveCharacteristic §§8.1 and 9.4 | yes | yes | Resolution hypothesis and conditional smooth projective compactification; lines 626 and 762 |
| 3.9 | FunctionFieldLeadingTerms §§1.5 (b) and 1.26 | partly | not fully verified | Sign class in design; trace-sum relocation not directly available |
| 3.9 | NeronModelsAndHeights §1.1 | yes | yes | Torus and line |
| 3.9 | AbelianDualityAndLifting §1.1 | design | design only | Abelian-scheme fibres; package head unavailable |
| 4.16 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §§1.1 and 1.2 | yes | yes | Windows, generic fibre and Ш |
| 4.16 | NeronModelsAndHeights §§2.2 and 3.4 | yes | yes | Models, component counts and volumes |
| 4.16 | NeronModelsAndHeightsPartII §§3.3 and 3.4 | design | design only | Rational heights, regulators and finite generation; package head unavailable |
| 4.16 | FunctionFieldLeadingTerms §§1.3 (a), 1.26 and 1.27 | partly | not fully verified | Lead in design; L-fraction and family package sections unavailable |
| 4.17 | FunctionFieldLeadingTerms §1.27 | not available | not verified | Current family section unavailable; source family interface is readable |
| 4.17 | NeronModelsAndHeights §§1.1 and 2.2 | yes | yes | Window of the line and Néron models |
| 4.17 | AbelianDualityAndLifting §1.1 (b) | design | design only | Dual pairs; package head unavailable |
| 4.17 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 | yes | yes | Base and window |
| 4.10 | NeronModelsAndHeightsPartII §§1.1, 1.6, 2.2, 3.3 and 3.4 | design | design only | Polynomial, local-factor and Mordell–Weil inputs; package head unavailable |
| 4.10 | NeronModelsAndHeights §§2.2 and 3.4 | yes | yes | Model existence, local volumes and Lie bundle |
| 4.10 | AbelianDualityAndLifting §2.4 | design | design only | Dual theory; design lines 463–507; package head unavailable |
| 4.10 | FunctionFieldLeadingTerms §§1.3 (a), 1.26 and 1.27 | partly | not fully verified | Lead calculus in design; latter package sections unavailable |
| 4.10 | SchemeAndStackFoundations §§2.5 and 2.6 | yes | yes | Coherent vanishing and proper coherent finiteness; lines 4917 and 5003 |
| 4.10 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 | yes | yes | Base and finite ends |
| 4.11 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.3 | yes | yes | MinSha is a named input, not unconditional in this supplier; line 224 |
| 4.11 | AbelianDualityAndLifting §1.1 (a2) | design | design only | Coverage, with native constructor and projectivity supplier; package head unavailable |
| 5.12 | DivisorClassesOnSurfacesOverFiniteFields §§10.1, 10.2, 10.4, 10.7 and 10.8 | yes | yes | Packages, statement-file objects, joints and headline |
| 5.12 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §§1.1 and 1.2 | yes | yes | Base/completion and Ш comparison |
| 5.12 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.2 | yes | yes | Representing predicate and statement-file dual; line 164 |
| 5.12 | NeronModelsAndHeightsPartII §§2.2, 2.8, 3.3, 3.4 and 3.5 | design | design only | Local polynomials, degrees, heights and proper models; package head unavailable |
| 5.12 | NeronModelsAndHeights §2.2 | yes | yes | Néron-model comparison |
| 5.12 | AbelianDualityAndLifting §1.1 (a1), (a2), (b), (g) | design | design only | Group/duality/tangent interfaces; package head unavailable |
| 5.12 | SchemeAndStackFoundations Layer 2, Godement cochains; §2.27 | yes, open addition | yes, after R02 | Cochains in pull request 7685 §2.28, line 7088; naturality is this package addition |
| 5.13 | DivisorClassesOnSurfacesOverFiniteFields §10.8 | yes | yes | Headline with named inputs, plus source closed term; line 1913 |
| 5.15 | DivisorClassesOnSurfacesOverFiniteFields §§4.5, 5.3 and 10.7 | yes | yes | Complete BSD, one-primary Kato–Trihan and joint (c) |
| 5.15 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §§1.3 and 5.2 | yes | yes | MinSha; its conditional construction from Strong(p) and JR(K) |
| 5.15 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §3.8 | yes | yes | Picard variety used in the preceding route |
| 5.15 | NeronModelsAndHeightsPartII §§2.2, 3.4 and 3.5 | design | design only | Local factors, heights and proper models; package head unavailable |
| 5.15 | NeronModelsAndHeights §2.2 | yes | yes | Models and comparison |
| addition DWP 4.8 | DeligneWeightsAndPurity §4.3 | yes | yes | Smooth projective purity, main line 874 |
| addition DWP 4.8 | EtaleCohomologyFoundations §§F.2.2, F.5, F.6, F.10.2 and F.10.2b | yes | yes | Extension of constants, duality and Frobenius; duality needs trace as in R01 |
| addition DWP 4.8 | InverseGaloisAndArithmeticFundamentalGroups §IG.0.T3 | yes | yes | Trace formula; line 195 |
| addition SSF 2.27 | SchemeAndStackFoundations §§2.1, 2.5 and 2.15 | yes | yes | Pullback, topological Godement and separably closed points; lines 4740, 4917, 5687 |

The table contains 70 supplier-citation rows. Outside these Needs clauses, the contracts also name DeligneWeightsAndPurity §1.4 (the abelian Weil estimate, line 486), DivisorClassesOnSurfacesOverFiniteFields §10.6 (the named resolution inputs), and HeightsRationalPointsAndObstructions §0.31 (model-height limits over algebraically closed constants, line 530). The latter is expressly a comparison, not the finite-field height provider. Section 5.14 lists provenance only and has no result or supplier edge.

The dependency command returned:

```text
depcheck: 157 roadmaps, 1039 edges, 0 problem(s)
```

The section command returned:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3); DivisorClassesOnSurfacesOverFiniteFields (#8015 at a9f7fc6); NeronModelsAndHeights (#9780 at f376c6a); DivisorClassesOnSurfacesOverFiniteFieldsPartII (#8589 at b7db0ce)
sections: 0 finding(s) against 8c4420fa5c26 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

There is no UPWARD or CYCLE output. Manual reading of Needs and Dependencies is still necessary: the successful section check does not certify the unavailable board-package sections. The two additions use existing layers and the next ids available on main, subject to C01 at merge. Neither leaves a `gap:` contract. Their hypotheses are those of the suppliers: all smooth projective pure-dimensional schemes, and abelian sheaves on either of the specified sites, rather than only this consumer's special varieties.

Downstream use: the rational continuation and its leading coefficient (Summary and 2.5), 7 clauses: normalized rational pair → `Suggested.lean` coefficient hypotheses and `IsLead`; positive constant-field degree → 2.5(d) `he`; positive divisible place degrees → 2.5(d) `hdeg`; local Euler family → `Germ`; unconditional product → Mathlib `HasProd`; rational function of q^(1−s) → `Continuation` and `continuation_of_germ`; limit for every continuation with coefficient a(log p)^r → `leading_of_germ`. All seven clauses appear together in the elaborated native signatures.

Downstream use: two main terms for smooth projective varieties (Summary and 3.8), 7 clauses: finite field → `[Field k] [Finite k]`; projective structure map → `TauCeti.AlgebraicGeometry.IsProjective`; dimension d+1 and smoothness → `SmoothOfRelativeDimension (d+1) π`; geometric connectedness and rational point → `[GeometricallyConnected π]`, `x`, `hx`; positive rational correction at 1 → 3.7 and existential numerator/denominator in `two_main_terms`; all finite extensions and their degree → `[Finite K] [Algebra k K]`, `Module.finrank k K`; uniform C independent of K → the existential C preceding the universal K in `two_main_terms`. The finite point set is counted by the actual fibre-compatible scheme morphisms in `pointCount`.

Downstream use: the one-primary BSD Claim and comparison (Summary, 4.10–4.11, 5.12, 5.15), 9 clauses: base/window/completions → DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1; Ш and primary subgroup → its §1.2 and Mathlib `AddCommGroup.primaryComponent`; models/component counts/Lie volume → NeronModelsAndHeights §§2.2, 3.4; local polynomials and height/Mordell–Weil data → NeronModelsAndHeightsPartII §§2.2, 3.3–3.5 (design verified, package head unavailable); dual theory → AbelianDualityAndLifting §2.4 (same limitation); family leading statement and transfer premise → 4.16–4.17, with the cited family carrier in FunctionFieldLeadingTerms §1.27 not directly verifiable; analytic continuation and logarithm → 2.5; rational leading value and finite end factors → 4.10; statement-file cohomology/height/volume/order comparison → 5.12 and SchemeAndStackFoundations addition 2.27, with R02. The alternative published route is supplied by DivisorClassesOnSurfacesOverFiniteFields §10.7(c). This clause inventory identifies the limits of the supplier audit, rather than claiming those package heads were opened.

Filed text: 14 sections compared; departures: none.

The comparison is with board issue 45413, §§1–14, including the two additions inside §§8 and 12. “None” records no established departure of a filed statement or status. It does not certify the relocated supplier citations whose current texts were unavailable. R01 and R02 concern extra, false proof assertions inserted while explaining the two additions; the filed conclusions remain intact.

| filed text of board issue 45413 | package location | comparison |
| --- | --- | --- |
| §1, predicates (a)–(l) | 1.1, Conventions | Reworded; continuation/regulator/coverage owner citations retained; total-function conventions and quantifiers retained. |
| §2, one-primary class | 1.2 | Same statement, including ℓ=p; status as a class statement retained. |
| §3, point counts/Euler product | 2.3(a)–(c) | Reworded; higher-generality (d) added beside it. Trace-sum supplier relocation needs the head identified above. |
| §4, ghost positivity (a)–(e) | 2.4 | Same statements; no promotion of nonnegative interior values to strictly positive values. |
| §5, rotation/continuation/leading | 2.5(a)–(c) | Same explicit contractions, universal continuation and log p coefficient; (d) is an additional general form. |
| §6, torus counts | 3.6(a)–(b) | Same constants and Frobenius-polynomial hypothesis; (c) adds a wider base form. |
| §7, degree-one correction | 3.7(a) | Same; generalized finite-field form is separately (b). |
| §8, Weil fields/two terms and Addition 1 | 3.8(a)–(b), DWP addition 4.8 | Filed statements and input status carried; (c)–(d) added. R01 removes the false extra top-cohomology assertion. |
| §9, smooth open/sign | 3.9(a)–(b) | Same conditional route and recorded closed source instance; (c) added. |
| §10, one-primary deduction | 4.10 | Same six class inputs; transfer vocabulary stated in 4.16–4.17. |
| §11, internal statement | 4.11 | Same KatoTrihan/MinSha deduction and separate coverage/coherent inputs. |
| §12, comparison and Addition 2 | 5.12, SSF addition 2.27 | Six complete and four outline route labels retained. R02 restores the filed injection-plus-injectivity argument. |
| §13, headline | 5.13 | Cited: DivisorClassesOnSurfacesOverFiniteFields §10.8; retains the named-input roadmap statement and the closed source theorem. |
| §14, assembly | 5.14 | Reworded provenance of the named closed class terms, with no new theorem asserted by the list. |

Source independence: 20 readable passages compared with 3 sources, including the readable seeded passages and five further passages from 1.2, 2.3, the degree conventions and the Lean definitions; no copied expository passage found. Largest share OAI26lib: 23 of 29 source-key citation occurrences before References (counting citation occurrences, not every declaration grouped within one locator). Its module inventory and the OAI26TCD contents were compared with the roadmap: the five layers are not a one-to-one transcription of either. The source-code expression of `Leading` is reported for licence review below.

The dependency lines force the main mathematical order: analytic ghost estimates precede continuation and sign; the Picard correction and arithmetic trace estimate precede the open-variety/sign deduction; 4.10 uses 2.5 and 4.16–4.17; 5.12 then compares the assembled objects. The source has separate count, closed-point, Euler, analytic, continuation, Kummer, correction, nonproper and comparison modules; the roadmap groups their results by these needs. KT03's wording and contents could not be inspected, but it is not the dominant source. Mathematical formulas and the short predicate definitions were distinguished from borrowed explanatory prose.

Research link: The README connects its analytic and cohomological comparisons to function-field Birch–Swinnerton-Dyer. OpenAI (2026), Theorem 1.2 and §13, states that goal and the one-primary route; Milne (2006), III Corollary 9.7, gives the Jacobian comparison, and the cited Kato–Trihan (2003) theorem supplies the general one-primary implication.

Scope: in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions”, covers the non-refereed OpenAI Lean collection carrying these targets. The field is arithmetic geometry. Kato–Trihan, Inventiones Mathematicae 153 (2003), 537–592, is independently listed in OAI26TCD's bibliography. Native schemes, abelian varieties and sheaf cohomology give the library connection. No separate author-owned mathematical theory was identified.

## Beyond the filed text

The package adds general forms 2.3(d), 2.5(d), 3.6(c), 3.7(b), 3.8(c)–(d), 3.9(c) and 4.10(j), preserving the filed forms beside them; the explicit family/torus/transfer vocabulary 4.16–4.17; and 5.15, the route from the independently cited Kato–Trihan theorem. The supplier units elaborate the two filed additions in their suppliers' generality. The four native-carrier Lean headlines and the additional numerical Checks are acceptance-test material beyond the filed prose. The two false additions to proof explanations are R01 and R02.

## Not verifiable

- KT03, Chapter I main theorem, printed p.541: the manifest settles this work as uncertified/paywalled. Its text, hypotheses at that page and numbering were not independently read. No new request was made. Supplier statements and the readable discussion in OAI26TCD support the comparison, but do not turn this into direct source verification.
- Current package READMEs for AbelianDualityAndLifting, NeronModelsAndHeightsPartII and FunctionFieldLeadingTerms were not available in the supplied package index or this checkout. Their designs were read; the latter does not contain the relocated §§1.26–1.27. The associated entries in the supplier table therefore remain unverified at package head, not findings asserting nonexistence.
- OAI26lib was inspected at the cited commit as source text. This review did not build that external development or certify the entirety of its proofs. The source's closed theorem terms and their displayed inputs were checked, preserving the filed status rather than replacing it with a conditional guess.
- The available near-match service had failed its natural-language searches. Direct pinned-source and roadmap object searches were used instead; no completeness claim about semantic library search is made.
- The supplied authorship information does not identify the package writer's personal identity. Source attribution to OpenAI is visible, but a personal-identity match cannot independently be checked.

Automatic checks set aside as false positives: the unavailable DWP §4.8 is the actual unit in this package; the three claims that SSF §2.27 must refer to another revision do not identify its subject, because this package independently adds that id (the real collision is C01); names appearing only in 5.14's provenance are not supplier edges. Missing board-package hits are recorded above as access limitations, not automatically dismissed as verified citations.

## Source issues

- none

## For the human reviewers

- `Suggested.lean`, line 98, uses the name, binders and mathematical body of `Leading` from OAI26lib, `AlgebraicGeometry/FunctionFieldBSD/BirchSwinnertonDyer.lean`, extraction line 45. The manifest identifies Apache-2.0; please assess any attribution or notice obligations for this short formal definition.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "34718431cc40158c479d841cfed9d1f263d23be8", "job": "REV-PKG-FunctionFieldLeadingTermsPartIV", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-3"} -->
