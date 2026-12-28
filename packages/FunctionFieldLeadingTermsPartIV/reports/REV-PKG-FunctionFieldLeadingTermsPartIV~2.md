<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48558#issuecomment-8152844349 -->
Review (codex) of 2d9869d

Verdict: needs_changes

**Source independence:** 20 readable passages compared with 3 sources, including the readable seeded targets and further passages on ghost positivity, degree conventions, the sign proof, and the Lean definitions; no copied expository passage found. Largest share OAI26lib: 23 of 29 source-key citation occurrences before References, counted by citation occurrence rather than every grouped declaration. Its module inventory and OAI26TCD's contents were compared with the five roadmap layers: independent organization. The short formal definition `Leading` is referred for licence review below.

**Research link:** The README connects these analytic and cohomological comparisons to function-field Birch–Swinnerton-Dyer. OpenAI (2026), Theorem 1.2 and §13, states that goal and the one-primary route; Milne (2006), III Corollary 9.7, supplies the Jacobian comparison, and the cited Kato–Trihan (2003) theorem supplies the general one-primary implication.

**Scope:** in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions”, covers the non-refereed OpenAI Lean collection carrying these targets. The field is arithmetic geometry. Kato–Trihan, Inventiones Mathematicae 153 (2003), 537–592, is independently listed in OAI26TCD's bibliography. Native schemes, abelian varieties and sheaf cohomology give the library connection. No separate author-owned mathematical theory was identified.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

1. **F01** (P2) Arithmetic Frobenius does not have pure weight −i on Hⁱ of every scheme.

   The convention would let an implementer apply the smooth projective purity theorem to open varieties, including the torus used later. In the Frobenius convention of `packages/FunctionFieldLeadingTermsPartIV/README.md`, lines 136–140, `X` is only a scheme over the finite field, but its arithmetic pullback is said to have eigenvalues of absolute value `q^(−i/2)` on `H^i`. Take `X = 𝔾_m/𝔽₂` and `ℓ = 3`. Localization for `𝔾_m ⊂ ℙ¹` identifies `H¹(𝔾_m, ℚ₃)` with the kernel of the sum map `ℚ₃(−1)² → ℚ₃(−1)`, hence with `ℚ₃(−1)`. Arithmetic pullback is `1/2` on this line. Its squared absolute value is `1/4`, whereas the sentence requires `2^(−1) = 1/2`. The inverse-Frobenius convention itself is consistent; inversion does not create purity. The actual supplier, `TauCetiRoadmap/DeligneWeightsAndPurity/README.md`, §4.3, lines 874–878, assumes smooth projective `X₀`, as does this package's addition §4.8, line 3. OAI26lib, `KummerCohomology/Weil.lean`, the `arith` field, extraction lines 58–67, has these hypotheses too.

   Keep the general definition of the semilinear map. Replace the weight sentence by: “When `X` is smooth and projective over `k`, its eigenvalues on `H^i` have absolute value `(#k)^(−i/2)` (DeligneWeightsAndPurity §4.8).” Add the `𝔾_m/𝔽₂` computation as a negative control. The existing `ℙ¹` witness still gives `1/2` in degree 2, exactly the claimed weight there; the open torus is excluded only from the purity assertion. This is extra convention text, not a departure forced by the filed statement.

2. **F02** (P2) The étale Godement δ-functor comparison is already planned by the cited supplier addition.

   The proposed addition duplicates an existing target, leaving two units responsible for the same comparison. In `packages/FunctionFieldLeadingTermsPartIV/additions/godement-sheafh-naturality.md`, lines 14–17, the first bullet asks for naturality in the sheaf and compatibility with connecting maps, explicitly an isomorphism of δ-functors. Pull request 7685 (RankGapsOnThickCrosses) already supplies this in `TauCetiRoadmap/SchemeAndStackFoundations/README.md`, §2.28, “Godement cochains on the small étale site”: `etaleGodement_cohomology`, lines 7106–7109, specifies the δ-functor isomorphism equal to the identity in degree zero, including the iterated-cokernel resolution. Its `etaleGodement_pointSystem`, lines 7117–7123, extends those statements to every conservative set of separably closed points, precisely the generality of lines 4–9 of this addition. An isomorphism of δ-functors already includes both naturality and the connecting-map squares. This is more than the mere acyclicity of a resolution.

   Carry that étale clause by citation to SchemeAndStackFoundations' “Godement cochains on the small étale site”, consistently with the existing supplier contract, and retain the genuinely additional comparison with scheme pullback and the Zariski connecting-map comparison. Do not remove the filed comparison: citing its existing owner carries it. On a separably closed point with coefficients `𝔽₃`, both targets give the same degree-zero identity, sending `1` to `1`, and zero groups in positive degree; universal δ-functor uniqueness makes the two comparisons agree for every sheaf, not only this example. The repaired homotopy argument can still support the remaining clauses.

**Summary.** Both earlier proof findings are repaired. Two further changes are needed: restrict the introductory purity assertion to smooth projective schemes, and cite the existing étale Godement δ-functor comparison instead of planning it again. The Lean acceptance test passes with only its four expected `sorry` warnings; there is one small correction and no format notes.

## C01 — The Godement addition's number collides with another addition awaiting merge.

The second to merge renumbers its addition and its citations. This package uses §2.27 (`packages/FunctionFieldLeadingTermsPartIV/additions.json` and `additions/godement-sheafh-naturality.md`, line 1); pull request 7685 uses §2.27 for integral étale direct images and §2.28 for Godement cochains (`TauCetiRoadmap/SchemeAndStackFoundations/README.md`, lines 7048 and 7088). These are different subjects. The previous repair correctly explains that §2.27 is the next free id on main and cannot be changed arbitrarily at package stage. This correction remains for the port, not a renewed request to change the package's assigned id.

## Verified sound

The review covered all 17 numbered README units, both supplier additions, all 12 Lean declarations, the metadata and the four-entry source manifest. No maintainer notes were supplied. The package contains no admitted data definition, option override, executable algorithm, machine path or forbidden supplier dependency. `core = true` matches the number-theoretic subject. No second copy of this roadmap was found on main.

### Earlier findings and the changed passages

| earlier remark | repaired passage inspected | result |
| --- | --- | --- |
| F01, top cohomology treated as one Tate line | In `additions/arith-normalised-weil.md`, line 5: “Cup product followed by the trace `H^(2d)(X, ℚ_ℓ) → ℚ_ℓ(−d)` … is a perfect pairing”; the route now uses the trace-adjoint identity. | Repaired. Neither geometric connectedness nor a one-dimensional top group is required. |
| F02, splitting of the Godement injection | In `additions/godement-sheafh-naturality.md`, lines 37–38: “this homotopy extends along the termwise injection … because the terms of `I′^•` are injective”. The preceding correction lifts through the split surjection of the injective resolutions. | Repaired. Splitting is asserted only for the horseshoe resolution, not for the Godement sequence. |
| C01, competing addition ids | Main ends this layer at §2.26; the package correctly takes §2.27. | The repair's “not actionable in this package” answer is correct. The port correction above records the merge-time action. |

The changed argument was checked in both directions: the first homotopy correction fixes the quotient comparison, and the second takes values in `I′`, so does not undo it. Applying global sections is justified termwise by acyclicity for the Godement sequence and splitting for the injective sequence. Pattern searches found no further claim that Godement injections split. The other one-dimensional `H⁰` use is in 3.8 under geometric connectedness; the `ℙ¹` top-cohomology example has the necessary hypotheses. Checking the broader Frobenius paragraph instead exposed R01. The additional overlap of R02 is independent of the repaired proof.

### Adversarial computations

The unchanged numerical rows of the previous review were recomputed for the seeded targets and retained only where they give actual values. Sections previously described without values were read against their definitions, suppliers and sources. These examples test conventions and failure cases; they do not replace proofs of the general results.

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
| DWP addition 4.8, repaired duality | `ℙ¹ ⊔ ℙ¹` over `𝔽₂`; `Spec 𝔽₄/𝔽₂` | First: top rank 2, `tr(g* on H²)=1=2⁻¹ tr(Φ* on H⁰)`; alternating trace `2+1=3=6/2`. Second: both permutation traces 0, point count 0 | pairing with the trace works in both cases | earlier F01 repaired |
| DWP addition 4.8, Tate action and empty case | `μ_(ℓⁿ)` with q=2; empty smooth projective scheme | `ζ ↦ ζ²`, hence 2 on twist 1 and `1/2` on twist −1; empty cohomology gives trace 0 and point count 0 | agrees with arithmetic action and no connectedness assumption | none |
| SSF addition 2.27, repaired extension | One-point Zariski site, `ℤ →×2 ℤ` | retraction requires integer `2m=1`, impossible; extending `h(1)=1` into `ℚ` gives `n↦n/2`, whose composite with ×2 is `n↦n` | injectivity suffices without splitting | earlier F02 repaired |
| SSF addition 2.27, exactness after sections | `0→O(−2)→O→O_Z→0` on `ℙ¹`, Z two rational points | sections give `k→k²`, image diagonal of dimension 1, cokernel k of dimension 1; connecting map onto `H¹(O(−2))=k` is an isomorphism on that quotient | Γ is not exact on the original sheaves; termwise acyclicity supplies exactness on the resolutions | none |
| SSF addition 2.27, comparison normalization | Separably closed point, coefficients `𝔽₃` | γ₀ sends 1 to 1; a rescaled candidate −γ₀ sends 1 to 2; higher cohomology groups are 0 | degree-zero normalization excludes the wrong comparison; both planned δ-functor isomorphisms agree | R02, cite owner |
| Frobenius convention | `𝔾_m/𝔽₂`, ℓ=3, degree i=1 | `H¹=ℚ₃(−1)`, arithmetic eigenvalue `1/2`, squared norm `1/4 ≠ 1/2=2^(−i)` | open smooth variety refutes the unrestricted purity sentence | R01 |

### Source sample and statuses

All source identifiers below are the manifest's existing keys. OAI26lib was read as text at commit 25d68c0, not executed. Its locators are file paths relative to `lean/OAI/`; `FF` below abbreviates `AlgebraicGeometry/FunctionFieldBSD/` only in this table. The extraction line numbers distinguish declarations within these files. The paper's page numbers below are its printed pages. KT03 remains the settled uncertified exception.

| target | source opened at locator | conclusion of verification |
| --- | --- | --- |
| 1.1 | OAI26lib, `FF/BirchSwinnertonDyer.lean`, `Continuation`, `Leading`, `FiniteCoh`, `Claim`, `TheoremA`, extraction lines 36–126 | Quantifier order, total cardinalities/products, regulator factor and full Claim agree. `Leading` itself does not assert meromorphy. |
| 1.2 | OAI26lib, `FF/LFunctions/KatoTrihan.lean`, `KatoTrihan`, lines 17–20 | Every base and abelian variety, one finite primary part for a prime including the characteristic, and the full internal Claim. This is the class statement, not a claim that this file closes it. |
| 2.3 | OAI26lib, `FF/LFunctions/Count.lean`, `ring`, `bound`, `open_bound`, lines 48, 101, 129; `Closed.lean`, `closedEquiv`, `card_emb`, lines 46, 72; `Euler.lean`, `incomplete`, lines 218–225 | Quasi-compact/finite-type hypotheses, positive residue degrees, field-embedding multiplicities and the FFPoly.Available input agree. The scheme bound is obtained by affine covers, not by ignoring nilpotents. |
| 2.4 | OAI26lib, `FF/LFunctions/Analytic.lean`, `eventually_hasSum_log`, `exp_sum_eq`, positivity and `IsLead` results, lines 45–159 | Bounded ghosts give nonnegative values even at common roots; positive lead and positive-factor removal have the hypotheses written. |
| 2.5 | OAI26lib, `FF/LFunctions/Continue.lean`, `rotation`, `descend`, `Germ.continuation`, `Germ.leading`, lines 42–202 | The existence theorem's proof constructs the contractions. The generalized countable-degree formulation retains positivity and divisibility of degrees and p>1. |
| 3.6 | OAI26lib, `FF/LFunctions/Sign.lean`, `product_estimate`, `fiber_estimate`, `total_estimate`, lines 41–108 | Factors are counted with multiplicity; powers and bounds agree. Frobenius-polynomial class remains an input. |
| 3.7 | OAI26lib, `FF/LFunctions/Correction.lean`, `bijective_tate`, `ghost`, `correction`; `FF/KummerCohomology/AdicCoord.lean`, `expZ`, `expQ`, `semilinear_expQ`; `PicTate.lean`, `toPicQ_pull`, `toPicQ_bijective` | Kummer comparison has invertible ℓ, properness and algebraically closed constants in this use. The semilinear roots-of-unity calculation supplies the factor p^n and the negative trace. |
| 3.8 | OAI26lib, `FF/KummerCohomology/Weil.lean`, `Weil` fields; `FF/LFunctions/MainTerms.lean`, `trace_le`, `trace_zero`, `estimate`, `two_terms` | High-degree vanishing, semilinear trace and arithmetic weights are separate fields. The point-count theorem uses arithmetic normalization and the Picard correction. The repaired trace-pairing derivation has the same smooth projective hypotheses; R01 is in the broader introductory convention. |
| 3.9 | OAI26lib, `FF/LFunctions/NonProper.lean`, `geom_target`, `smooth_qp`, lines 25–57; `Special.lean`, `GmSign`; `Sign.lean`, final instance | Compactification retains the resolution input. The sign instance has the stated class inputs; the more general finite-field form is added beside the prime-field form. |
| 4.16 | OAI26lib, `FF/LFunctions/KT.lean`, `Family.leading`, `Family.KT`, lines 25–35 | Positive rational regulator, finite generation and one-primary hypothesis occur in the intended order. |
| 4.17 | OAI26lib, same file, `GmKT`, `SpreadKT`, lines 37–49 | General predicate and family quantifiers agree. This unit states the transfer class; it does not claim its proof. |
| 4.10 | OAI26lib, `FF/LFunctions/BirchSwinnertonDyer.lean`, `complete`, `family`, `spread`, `claim`, final KatoTrihan instance, especially lines 180–234 | The six class inputs and finite-end product agree; supplied local facts and heights, rather than a conclusion-containing hypothesis, construct Claim. |
| 4.11 | OAI26lib, same file, `theoremA`, lines 238–243 | KatoTrihan plus MinSha give Claim; coverage and coherent finiteness are separate inputs already proved there. |
| 5.12 | OAI26lib, `FF/StatementComparison/{BirchSwinnertonDyer,EtalePullback,Height,LSeries,Volume}.lean`: `birch`, `isoH`, `isoH_pull`, `isoH_conn`, `regulator_iff`, `leading`, `isoZar`, `exists_volume` | The comparison preserves pullback, connecting maps, degrees and regulator normalization. Complete versus outline labels are retained; R02 concerns duplicate ownership of one comparison clause. |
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

The definitions specialize native polynomial, power-series, filter and scheme carriers. Every one of the 12 declared names is accounted for in the README. Source names in 5.14 denote the external assembly terms, not proposed declarations of this acceptance test. The four deep native-carrier statements remain after the one-tactic probes; there is no padding correction. The fully qualified namespace does not duplicate a readable sibling's namespace.

The native `SmoothOfRelativeDimension` definition (`Mathlib/AlgebraicGeometry/Morphisms/Smooth.lean`, line 126) includes smoothness and the specified dimension; `GeometricallyConnected` (`Mathlib/AlgebraicGeometry/Geometrically/Connected.lean`, line 39) is the base-change connectedness condition. `TauCeti.AlgebraicGeometry.IsProjective` (`TauCeti/AlgebraicGeometry/Morphisms/Projective.lean`, line 37) uses a projective-bundle embedding. The explicit section `x` and equation `hx` in `two_main_terms` retain the rational-point hypothesis. Its C is quantified before every extension K. Native Néron-model carriers are present; the missing interface is the combined component-count, Lie-volume, local-polynomial and height package, not a claim that no model carrier exists.

Object searches used both pinned libraries and `roadmaps grep`/`roadmaps show` at the supplied heads, including the board package index. The comparison found R02, rather than treating an isomorphism of δ-functors as merely an acyclic resolution. No theorem equivalent to one of the four Lean headlines was found at the pins. Elementary logarithm, polynomial, finite-field and scheme facts remain imports, not new targets.

Overlap check: read NeronModelsAndHeights, AbelianDualityOnToriPartII, AbelianDualityAndLifting, DivisorClassesOnSurfacesOverFiniteFields, DivisorClassesOnSurfacesOverFiniteFieldsPartII, DivisorClassesOnSurfacesOverFiniteFieldsPartIII, TwistedBundlesAndHermitianPencils and ResolutionInPositiveCharacteristic; models and Lie volumes belong to NeronModelsAndHeights, torus duality to AbelianDualityOnToriPartII, dual pairs to AbelianDualityAndLifting, the statement-file BSD headline to DivisorClassesOnSurfacesOverFiniteFields, Picard varieties to its PartII, bases/windows/Ш to its PartIII, surface constructions to TwistedBundlesAndHermitianPencils, and resolution/compactification to ResolutionInPositiveCharacteristic. This part owns the analytic deductions and internal-to-statement comparison. The additional RankGapsOnThickCrosses comparison exposes the shared étale δ-functor target in R02.

### Supplier resolution and order

The earlier access limitations have been resolved. AbelianDualityAndLifting was read at pull request 9810, NeronModelsAndHeightsPartII in its board-main package, and FunctionFieldLeadingTerms at board pull request 48368, head 88c3750. The latter really contains §§1.26–1.27, including trace sums, L-fractions and families; these citations are relocations of the filed objects, not replacement suppliers. The other new-roadmap heads were NeronModelsAndHeights (9780, f376c6a), DivisorClassesOnSurfacesOverFiniteFields (8015, a9f7fc6), PartII (8589, b7db0ce) and PartIII (8864, f01f9a3). Main suppliers were opened on main. The Godement-cochain addition was read in pull request 7685. Numbers of pull requests in this report identify evidence, not proposed roadmap citations.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §§1.1 and 1.2 | yes | yes | Bases, windows, sheaf of points and Ш; README lines 114–223 |
| 1.1 | DivisorClassesOnSurfacesOverFiniteFields §§4.2 and 10.4 | yes | yes | Ш sanity example and statement-file notions; lines 816 and 1696 |
| 1.1 | AbelianDualityAndLifting §1.1 (a1), (a2), (b) | yes | yes | Opened §§1.1 and 2.4 at pull request 9810; group, duality, coverage and tangent clauses as cited |
| 1.1 | NeronModelsAndHeights §§2.2 and 3.4 | yes | yes | Néron models, component counts, Lie Euler characteristic; lines 357 and 740 |
| 1.1 | NeronModelsAndHeightsPartII §§2.2 and 3.3 | yes | yes | Opened board-main package; fitted Frobenius/local polynomials, rational heights and proper-height comparison as cited |
| 1.1 | JacobianChallenge §E.2 | yes | yes | Projectivity of abelian varieties; line 934 |
| 1.2 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | yes | yes | The same Ш, including its characteristic-primary part |
| 1.2 | DivisorClassesOnSurfacesOverFiniteFields §4.2 | yes | yes | Constant elliptic sanity example |
| 2.3 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 | yes | yes | Closed points, finite residue fields and windows |
| 2.3 | NeronModelsAndHeightsPartII §§1.1 and 1.6 | yes | yes | Opened board-main package; fitted Frobenius/local polynomials, rational heights and proper-height comparison as cited |
| 2.3 | FunctionFieldLeadingTerms §§1.1 and 1.26 | yes | yes | Opened package head 88c3750; fractions/leads, trace sums §1.26 and family data §1.27 as cited |
| 2.3 | AbelianDualityAndLifting §1.1 | yes | yes | Opened §§1.1 and 2.4 at pull request 9810; group, duality, coverage and tangent clauses as cited |
| 2.3 | WeilConjectures §0.2 | yes | yes | Closed points as Frobenius orbits; line 103 |
| 2.3 | DeligneWeightsAndPurity §1.5 | yes | yes | Abelian point-count product and bounds; line 496 |
| 2.3 | SieveMethodsAndPrimePatterns §5.4 | yes | yes | Uniform algebraic point-count upper bound; line 3466; finite affine cover handles schemes |
| 2.4 | FunctionFieldLeadingTerms §§1.1 and 1.3 (a) | yes | yes | Opened package head 88c3750; fractions/leads, trace sums §1.26 and family data §1.27 as cited |
| 2.5 | DivisorClassesOnSurfacesOverFiniteFields §10.4 | yes | yes | Continuation predicate, real logarithm and total division |
| 2.5 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 | yes | yes | Positive absolute degrees and divisibility by degree of the constants |
| 2.5 | FunctionFieldLeadingTerms §§1.1 (a) and 1.3 (a) | yes | yes | Opened package head 88c3750; fractions/leads, trace sums §1.26 and family data §1.27 as cited |
| 3.6 | NeronModelsAndHeightsPartII §§1.1 and 1.6 | yes | yes | Opened board-main package; fitted Frobenius/local polynomials, rational heights and proper-height comparison as cited |
| 3.6 | NeronModelsAndHeights §1.1 | yes | yes | Torus as a window of the line |
| 3.6 | AbelianDualityAndLifting §1.1 | yes | yes | Opened §§1.1 and 2.4 at pull request 9810; group, duality, coverage and tangent clauses as cited |
| 3.7 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §3.8 | yes | yes | Picard variety; injective evaluation with bounded torsion cokernel; line 530 |
| 3.7 | NeronModelsAndHeightsPartII §§1.1 and 1.6 | yes | yes | Opened board-main package; fitted Frobenius/local polynomials, rational heights and proper-height comparison as cited |
| 3.7 | FunctionFieldLeadingTerms §§1.1 (a) and 1.2 | yes | yes | Opened package head 88c3750; fractions/leads, trace sums §1.26 and family data §1.27 as cited |
| 3.7 | SchemeAndStackFoundations §§2.1 and 2.11 | yes | yes | Cohomological pullback and Kummer sequence; lines 4740 and 5479 |
| 3.7 | EtaleCohomologyFoundations §§F.3 and F.4.5 | yes | yes | Finite cohomology and rational realization; lines 1059 and 1629 |
| 3.8 | DeligneWeightsAndPurity §4.3 and Layer DWP.4, §4.8 | yes, with addition | yes | Purity at line 874; new §4.8 is the supplied unit |
| 3.8 | EtaleCohomologyFoundations §§F.3.0, F.3, F.4.2, F.4.5 and F.10.2 | yes | yes | Dimension bound, finite-level limits with finiteness, rational cohomology and Frobenius comparison |
| 3.8 | GL2AutomorphicRepresentationsAndTransfer §§R17.6.3a and R17.6.3b | yes | yes | Lefschetz–Verdier formula and contracting local terms; lines 2976 and 3010; used for the semi field |
| 3.8 | NeronModelsAndHeightsPartII §1.6 | yes | yes | Opened board-main package; fitted Frobenius/local polynomials, rational heights and proper-height comparison as cited |
| 3.8 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §3.8 | yes | yes | Picard variety of smooth projective geometrically connected pointed X |
| 3.8 | FunctionFieldLeadingTerms §1.1 (a) | yes | yes | Opened package head 88c3750; fractions/leads, trace sums §1.26 and family data §1.27 as cited |
| 3.9 | ResolutionInPositiveCharacteristic §§8.1 and 9.4 | yes | yes | Resolution hypothesis and conditional smooth projective compactification; lines 626 and 762 |
| 3.9 | FunctionFieldLeadingTerms §§1.5 (b) and 1.26 | yes | yes | Opened package head 88c3750; fractions/leads, trace sums §1.26 and family data §1.27 as cited |
| 3.9 | NeronModelsAndHeights §1.1 | yes | yes | Torus and line |
| 3.9 | AbelianDualityAndLifting §1.1 | yes | yes | Opened §§1.1 and 2.4 at pull request 9810; group, duality, coverage and tangent clauses as cited |
| 4.16 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §§1.1 and 1.2 | yes | yes | Windows, generic fibre and Ш |
| 4.16 | NeronModelsAndHeights §§2.2 and 3.4 | yes | yes | Models, component counts and volumes |
| 4.16 | NeronModelsAndHeightsPartII §§3.3 and 3.4 | yes | yes | Opened board-main package; fitted Frobenius/local polynomials, rational heights and proper-height comparison as cited |
| 4.16 | FunctionFieldLeadingTerms §§1.3 (a), 1.26 and 1.27 | yes | yes | Opened package head 88c3750; fractions/leads, trace sums §1.26 and family data §1.27 as cited |
| 4.17 | FunctionFieldLeadingTerms §1.27 | yes | yes | Opened package head 88c3750; fractions/leads, trace sums §1.26 and family data §1.27 as cited |
| 4.17 | NeronModelsAndHeights §§1.1 and 2.2 | yes | yes | Window of the line and Néron models |
| 4.17 | AbelianDualityAndLifting §1.1 (b) | yes | yes | Opened §§1.1 and 2.4 at pull request 9810; group, duality, coverage and tangent clauses as cited |
| 4.17 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 | yes | yes | Base and window |
| 4.10 | NeronModelsAndHeightsPartII §§1.1, 1.6, 2.2, 3.3 and 3.4 | yes | yes | Opened board-main package; fitted Frobenius/local polynomials, rational heights and proper-height comparison as cited |
| 4.10 | NeronModelsAndHeights §§2.2 and 3.4 | yes | yes | Model existence, local volumes and Lie bundle |
| 4.10 | AbelianDualityAndLifting §2.4 | yes | yes | Opened §§1.1 and 2.4 at pull request 9810; group, duality, coverage and tangent clauses as cited |
| 4.10 | FunctionFieldLeadingTerms §§1.3 (a), 1.26 and 1.27 | yes | yes | Opened package head 88c3750; fractions/leads, trace sums §1.26 and family data §1.27 as cited |
| 4.10 | SchemeAndStackFoundations §§2.5 and 2.6 | yes | yes | Coherent vanishing and proper coherent finiteness; lines 4917 and 5003 |
| 4.10 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 | yes | yes | Base and finite ends |
| 4.11 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.3 | yes | yes | MinSha is a named input, not unconditional in this supplier; line 224 |
| 4.11 | AbelianDualityAndLifting §1.1 (a2) | yes | yes | Opened §§1.1 and 2.4 at pull request 9810; group, duality, coverage and tangent clauses as cited |
| 5.12 | DivisorClassesOnSurfacesOverFiniteFields §§10.1, 10.2, 10.4, 10.7 and 10.8 | yes | yes | Packages, statement-file objects, joints and headline |
| 5.12 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §§1.1 and 1.2 | yes | yes | Base/completion and Ш comparison |
| 5.12 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.2 | yes | yes | Representing predicate and statement-file dual; line 164 |
| 5.12 | NeronModelsAndHeightsPartII §§2.2, 2.8, 3.3, 3.4 and 3.5 | yes | yes | Opened board-main package; fitted Frobenius/local polynomials, rational heights and proper-height comparison as cited |
| 5.12 | NeronModelsAndHeights §2.2 | yes | yes | Néron-model comparison |
| 5.12 | AbelianDualityAndLifting §1.1 (a1), (a2), (b), (g) | yes | yes | Opened §§1.1 and 2.4 at pull request 9810; group, duality, coverage and tangent clauses as cited |
| 5.12 | SchemeAndStackFoundations Layer 2, Godement cochains; §2.27 | yes, open addition | yes; ownership overlap R02 | Cochains in pull request 7685 §2.28, line 7088; δ-functor naturality is already included there; scheme-pullback comparison remains additional |
| 5.13 | DivisorClassesOnSurfacesOverFiniteFields §10.8 | yes | yes | Headline with named inputs, plus source closed term; line 1913 |
| 5.15 | DivisorClassesOnSurfacesOverFiniteFields §§4.5, 5.3 and 10.7 | yes | yes | Complete BSD, one-primary Kato–Trihan and joint (c) |
| 5.15 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §§1.3 and 5.2 | yes | yes | MinSha; its conditional construction from Strong(p) and JR(K) |
| 5.15 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §3.8 | yes | yes | Picard variety used in the preceding route |
| 5.15 | NeronModelsAndHeightsPartII §§2.2, 3.4 and 3.5 | yes | yes | Opened board-main package; fitted Frobenius/local polynomials, rational heights and proper-height comparison as cited |
| 5.15 | NeronModelsAndHeights §2.2 | yes | yes | Models and comparison |
| addition DWP 4.8 | DeligneWeightsAndPurity §4.3 | yes | yes | Smooth projective purity, main line 874 |
| addition DWP 4.8 | EtaleCohomologyFoundations §§F.2.2, F.5, F.6, F.10.2 and F.10.2b | yes | yes | Extension of constants, duality and Frobenius; the repaired route uses the trace pairing |
| addition DWP 4.8 | InverseGaloisAndArithmeticFundamentalGroups §IG.0.T3 | yes | yes | Trace formula; line 195 |
| addition SSF 2.27 | SchemeAndStackFoundations §§2.1, 2.5 and 2.15 | yes | yes | Pullback, topological Godement and separably closed points; lines 4740, 4917, 5687 |

The table resolves all 70 cross-roadmap Needs entries, including the citations inside both additions. The additional supplier-contract references DeligneWeightsAndPurity §1.4, DivisorClassesOnSurfacesOverFiniteFields §10.6 and HeightsRationalPointsAndObstructions §0.31 were also opened. The last is explicitly a comparison over algebraically closed constants, not the provider of the finite-constant-field heights. All Needs lines and layer Dependencies were read. Provenance in 5.14 is not a reversed supply edge.

The dependency command returned:

```text
depcheck: 158 roadmaps, 1046 edges, 0 problem(s)
```

The section command returned:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3); DivisorClassesOnSurfacesOverFiniteFields (#8015 at a9f7fc6); NeronModelsAndHeights (#9780 at f376c6a); DivisorClassesOnSurfacesOverFiniteFieldsPartII (#8589 at b7db0ce)
sections: 0 finding(s) against 8c4420fa5c26 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

There is no UPWARD or CYCLE output and no declared supplier gap. Both additions fit their suppliers' existing layers and generality; their ids are the next available ones on main, subject to C01. The amended proof routes use the cited inputs rather than an additional unowned theorem. The package has no supplier `.lean` additions to elaborate. Successful dependency checks do not settle duplicate ownership; R02 still applies.

Downstream use: rational continuation and its leading coefficient (Summary and 2.5), 7 clauses: normalized rational pair → `IsLead` and coefficient hypotheses; positive constant-field degree → 2.5(d), `he`; positive divisible place degrees → `hdeg`; Euler family near zero → `Germ`; unconditional product → Mathlib `HasProd`; quotient in q^(1−s) → `Continuation`, `continuation_of_germ`; every continuation has coefficient a(log p)^r → `leading_of_germ`. All seven clauses appear together in the elaborated signatures.

Downstream use: two main terms (Summary and 3.8), 7 clauses: finite field → `[Field k] [Finite k]`; projectivity → `TauCeti.AlgebraicGeometry.IsProjective`; smoothness/dimension d+1 → `SmoothOfRelativeDimension (d+1) π`; geometric connectedness and rational point → `GeometricallyConnected`, x and hx; positive correction at 1 → 3.7 and the existential rational pair in `two_main_terms`; all finite extensions and degree → `[Finite K] [Algebra k K]`, `Module.finrank k K`; bound independent of K → existential C before the universal K. `pointCount` counts actual compatible scheme morphisms.

Downstream use: one-primary Claim and statement-file comparison (Summary, 4.10–4.11, 5.12, 5.15), 9 clauses: base/windows/completions → DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1; Ш and primary subgroups → its §1.2 and Mathlib `AddCommGroup.primaryComponent`; models/component counts/Lie volume → NeronModelsAndHeights §§2.2, 3.4; local polynomials/heights/Mordell–Weil → NeronModelsAndHeightsPartII §§2.2, 3.3–3.5; duality → AbelianDualityAndLifting §2.4; family and transfer premise → FunctionFieldLeadingTerms §1.27 and this README 4.16–4.17; continuation/logarithm → 2.5; leading value and finite end factors → 4.10; cohomology/height/volume/order comparisons → 5.12 and the two SchemeAndStackFoundations Godement units, with their duplicated clause identified in R02. The independent published one-primary route is the owner's §10.7(c). These combined interfaces are not statable with only a few definitions at the pins, as the Lean docstring records.

Filed text: 14 sections compared; departures: none.

The specification is board issue 45413, §§1–14, with the two additions inside §§8 and 12. The original forms remain beside the more general added targets, and the stated T1/T2, class-input and closed-source-term statuses are preserved. R01 concerns an added convention sentence; R02 asks for an owner citation, which carries the filed clause. Neither requires weakening a filed theorem. The repaired additions return their proof routes to the filed trace-duality and injectivity arguments.

| filed text of board issue 45413 | package location | comparison |
| --- | --- | --- |
| §1, predicates (a)–(l) | 1.1, Conventions | Reworded; continuation/regulator/coverage owner citations retained; total-function conventions and quantifiers retained. |
| §2, one-primary class | 1.2 | Same statement, including ℓ=p; status as a class statement retained. |
| §3, point counts/Euler product | 2.3(a)–(c) | Reworded; higher-generality (d) added beside it. Trace sums resolve at FunctionFieldLeadingTerms §1.26. |
| §4, ghost positivity (a)–(e) | 2.4 | Same statements; no promotion of nonnegative interior values to strictly positive values. |
| §5, rotation/continuation/leading | 2.5(a)–(c) | Same explicit contractions, universal continuation and log p coefficient; (d) is an additional general form. |
| §6, torus counts | 3.6(a)–(b) | Same constants and Frobenius-polynomial hypothesis; (c) adds a wider base form. |
| §7, degree-one correction | 3.7(a) | Same; generalized finite-field form is separately (b). |
| §8, Weil fields/two terms and Addition 1 | 3.8(a)–(b), DWP addition 4.8 | Filed statements and input status carried; (c)–(d) added. Earlier F01 is repaired by the trace pairing. |
| §9, smooth open/sign | 3.9(a)–(b) | Same conditional route and recorded closed source instance; (c) added. |
| §10, one-primary deduction | 4.10 | Same six class inputs; transfer vocabulary stated in 4.16–4.17. |
| §11, internal statement | 4.11 | Same KatoTrihan/MinSha deduction and separate coverage/coherent inputs. |
| §12, comparison and Addition 2 | 5.12, SSF addition 2.27 | Six complete and four outline route labels retained. Earlier F02 is repaired by the injection-plus-injectivity argument. |
| §13, headline | 5.13 | Cited: DivisorClassesOnSurfacesOverFiniteFields §10.8; retains the named-input roadmap statement and the closed source theorem. |
| §14, assembly | 5.14 | Reworded provenance of the named closed class terms, with no new theorem asserted by the list. |

Source independence: 20 readable passages compared with 3 sources, including the readable seeded targets and further passages on ghost positivity, degree conventions, the sign proof, and the Lean definitions; no copied expository passage found. Largest share OAI26lib: 23 of 29 source-key citation occurrences before References, counted by citation occurrence rather than every grouped declaration. Its module inventory and OAI26TCD's contents were compared with the five roadmap layers: independent organization. The short formal definition `Leading` is referred for licence review below.

The dependencies force the mathematical order: ghost estimates before continuation and sign; the Picard correction and arithmetic trace before two main terms and the open-variety deduction; these analytic results and the family/transfer interfaces before 4.10; then comparison of the assembled internal objects. The source separates counts, closed points, Euler products, analytic lemmas, continuation, Kummer theory and individual comparisons into modules. The roadmap groups them by the conclusions they supply, not by the manuscript's tensor-geometric chapters. KT03's wording and contents could not be inspected; it is not the dominant source.

Research link: The README connects these analytic and cohomological comparisons to function-field Birch–Swinnerton-Dyer. OpenAI (2026), Theorem 1.2 and §13, states that goal and the one-primary route; Milne (2006), III Corollary 9.7, supplies the Jacobian comparison, and the cited Kato–Trihan (2003) theorem supplies the general one-primary implication.

Scope: in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions”, covers the non-refereed OpenAI Lean collection carrying these targets. The field is arithmetic geometry. Kato–Trihan, Inventiones Mathematicae 153 (2003), 537–592, is independently listed in OAI26TCD's bibliography. Native schemes, abelian varieties and sheaf cohomology give the library connection. No separate author-owned mathematical theory was identified.

## Beyond the filed text

General forms 2.3(d), 2.5(d), 3.6(c), 3.7(b), 3.8(c)–(d), 3.9(c) and 4.10(j) stand beside the filed forms. Sections 4.16–4.17 spell out the family/torus/transfer vocabulary; 5.15 gives the independently cited Kato–Trihan route. The four Lean headlines and numerical Checks supply acceptance tests. The repairs add disconnected-scheme and nonsplit-injection controls and expand the two proof routes. R01 and R02 concern extra convention/ownership claims, not missing filed statements.

## Not verifiable

- KT03, Chapter I main theorem, printed p.541, remains settled as uncertified/paywalled. Its actual page, wording and full hypotheses could not be read; no new request was made. The opened supplier and readable references are supporting context, not a substitute for direct certification of this locator.
- OAI26lib was read at its recorded commit as source text. The displayed closed theorem terms and their class inputs were checked; this review did not build or independently certify that entire external development. Its filed status is preserved.
- Natural-language library near-match searches were unavailable in the supplied results. Direct object searches in the pins and current roadmap texts were used; there is no claim of an exhaustive semantic search.
- The brief does not establish the package writer's personal identity. No personal-identity comparison with source authors can therefore be certified.

Automatic checks set aside as false positives: DeligneWeightsAndPurity §4.8 is the actual unit supplied by this package; the three “only an open revision defines” reports for SchemeAndStackFoundations §2.27 conflate different additions with the same number (C01); source assembly names in 5.14 are provenance, not supplier edges. The earlier unavailable package heads were obtained and checked, not dismissed as false positives.

## Source issues

- none

## For the human reviewers

- `packages/FunctionFieldLeadingTermsPartIV/Suggested.lean`, line 98, shares the name, binders and body of `Leading` with OAI26lib, `AlgebraicGeometry/FunctionFieldBSD/BirchSwinnertonDyer.lean`, extraction line 45. The manifest records Apache-2.0; attribution or notice obligations for this short formal definition remain a human decision.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "2d9869da47d41bed2f9b74915587361e6cafb19c", "job": "REV-PKG-FunctionFieldLeadingTermsPartIV~2", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-3"} -->
