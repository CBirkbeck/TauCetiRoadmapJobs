# Review of GenericQuantumGroupTensorCategories (pull request #6789 at a9a79e2)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 339 changed lines since `be860fc`. The arbitrary-field commutant argument and determinant identities repair the previous mathematical findings, but the new permutation-module construction duplicates an existing target of QuantumTypeAWebs and needs to consume that target. The changed passages, sampled sections, suppliers, fingerprints and Lean elaboration were checked; one small correction and no format notes remain. Some book locators could not be independently certified, as detailed below for human reviewers.

## R01 (P2) — The tensor-space permutation-module identification already has an owner on main

Section 0.3 creates a second owner for an input to its commutant proof. At README lines 195–198 it asks to “identify the tensor-word weight space” with the induced trivial Hecke module and to write its coset-basis map. QuantumTypeAWebs §3.4, in `TauCetiRoadmap/QuantumTypeAWebs/README.md`, lines 653–656, already specifies the maps from the parabolic permutation modules to tensor space, by content, using Brundan (4-11)–(4-12). Its lines 663–667 explicitly extend this construction to every commutative coefficient algebra. This is not merely the rational-function-field Jimbo theorem of that roadmap's §3.6. For content (2,1), both constructions identify the same three tensor words with the three cosets of S₂ in S₃; for content (3,0), both give the one-dimensional trivial parabolic module.

Consume QuantumTypeAWebs §3.4 for this identification, and record it in the Needs line and supplier contracts. Keep the actual generator, right/left-module and type-1 carrier comparisons here, specifying how that supplied identification is transported. Keep Mathas's Specht-filtration adapter and the arbitrary-field commutant, kernel and mixed-Hom conclusions: those are not supplied by the rational-function-field Jimbo theorem. This repair changes only the ownership of the existing intermediate construction, not the new theorem's generality.

## C01 — The type-A sentence in 0.2 points to the wrong section

At README line 157, “For this section's standard type-A datum” suggests that 0.2 has narrowed its datum, although its statements still concern every finite-type root datum. Write “For the standard type-A datum of §0.3” instead; the surrounding non-type-A comparison obligations can stay as written.

## Verified sound

Earlier review findings at this head:

- R01 repaired: “for every n≥0 and every such k and q” (lines 187–190) now covers the commutant and excluded-block kernel. Lines 195–232 supply the Young-rule and integer-character route; lines 280–291 give both mixed-Hom presentations.
- R02 repaired: “They are not inputs to the arbitrary-field theorem or to its proof route” (lines 236–237), and the Needs line at 320–323 omits DAHAQuantumInvariants. Its comparison instance no longer supplies 0.3.
- C01 repaired: the new fingerprint record classifies ten transitions; eight editorial entries preserve the mathematical requirements, and the two strengthened entries prevent completion carrying over to the extended requirements.
- C02 repaired: “Let W=im …” (268), the four evaluation/coevaluation equations (269–278), both typed quotient maps (280–287), and the displayed φ and L identities (303–316) make the formerly unspecified clauses concrete.
- C03 repaired: “outside the infinite-order conventions” and the explicit classical complex carrier (238–242) delimit the q=1 statements.
- C04 repaired: 1.2 now writes “QuantumGroupsAtRootsOfUnity §§0.4 and 2.3” (407).
- N01 repaired: the new formulas use code spans or indented displays.

The headline targets are the generic/divided-power tensor equivalence (0.1), the transported highest-weight comparisons (0.2), arbitrary-field type-A commutants and determinant Hom presentations (0.3), R/ribbon transport (1.1–1.2), the coefficient Hopf algebra with its matrix-coalgebra decomposition (2.1), and the braided finite-comodule equivalence (2.2). The missing general quantum-group and type-1 carriers still prevent complete signatures at the pins. The module docstring names these obstacles and the added 0.3 interfaces. There are zero declarations, so there are no binders to inspect with `#check @name` and no admitted theorem to subject to a one-tactic probe.

| Statement | Instances tried | Values computed on the two sides | Result | Change |
|---|---|---|---|---|
| Conventions: q_i and torus eigenvalues | A₁, d=1, weight ω | K_h: q; K_h E K_h⁻¹: q²E | Agree | None |
| Conventions: fractional powers | A₁, M=2, q=t² | b(ω,ω)=t; s=t; s²=q | Agree | None |
| Conventions: balancing | A₁, highest line of V⊗V | θ_(2ω)=q⁴; c²θ_ω²=q·q³=q⁴ | Agree | None |
| 0.1: generic/divided-power model | q=2, n=2; pure torus | [2]_2=5/2; E^(2)=2E²/5; torus algebra=k[Y] on both sides | Agree | None |
| 0.1: weight separation | weights ω,−ω at q=t² in F₂(t) | eigenvalues t²,t⁻²; difference (t⁴−1)/t²≠0 | Agree | None |
| 0.2: highest weights and scalar extension | A₁, V(1)⊗V(1) | dimensions 4=3+1; highest labels 2,0 unchanged on extension | Agree | None |
| 0.2: competing source exponent readings | d=1 and d=2 | d=1: q²=q²; d=2: q⁸ versus q⁴ | Explicit uncertainty retained | C01 clarifies referent |
| 0.2: finite-support integrability | V(1), weights ±ω | E²=F²=0; two weight pieces; two upper cones suffice | Fits Tanisaki category O | None |
| 0.3: content/coset identification | N=2,n=3, α=(2,1),(3,0) | dimensions 3=3!/2! and 1=3!/3! | True; existing owner | R01 |
| 0.3: Mathas parameter and anti-involution | g=qT; two-letter word | eigenvalues q²,−1; *(g₁g₂)=g₂g₁, not g₂⁻¹g₁⁻¹ | Agree | None |
| 0.3: Young multiplicities | α=(2,1), shapes (3),(2,1) | Kostka numbers 1,1; dimension 1·1+1·2=3 | Agree | None |
| 0.3: integer characters | μ=(2,1), two variables, char 2 | s_(2,1)=x₁²x₂+x₁x₂²; weight dimensions 1,1; total dimension 2, field trace 0 | Integer convention necessary | None |
| 0.3: fixed-degree weights distinct | α−β=c(1,…,1), sums n | Nc=0 in ℤ gives c=0, even in characteristic dividing N | Agree | None |
| 0.3: commutant and kernel | N=2,n=3; q=−2,2i | dim V³=1·4+2·2=8; image dimension 5=1²+2²; kernel dimension 6−5=1 | Matrix ranks agree | None |
| 0.3: degree zero and classical case | n=0; q=1 over ℂ | H₀=k=End(k); kernel 0; n=3 commutant dimension 5 | Agree | None |
| 0.3: symmetrizer square | r=2 | A²=(1+q⁻²)A; D₂=1+q⁻² | Pinned theorem agrees | None |
| 0.3: nonzero denominator | q=−2,2i,t²; root control q=i | D₂=5/4,3/4,1+t⁻⁴; at i: D₂=0 | Infinite order excludes zero | None |
| 0.3: projector eigenvalues | T=q and T=−q⁻¹ | (1−q⁻¹T)/(1+q⁻²)=0 and 1 | Agree | None |
| 0.3: excluded-block ideal | N=2,n=2,3 | kernel dimensions 0,1; E₃ generates the sign block killed on V³ | Agree | None |
| 0.3: normalized determinant | N=2, ν=(0,1,−q,0)ᵀ | π=(0,1,−q,0)/(1+q²); πν=1; νπ=E₂ | Agree | None |
| 0.3: exterior duals and four snakes | N=2; pairing matrix B | B=[[0,1],[-q,0]]/(1+q²); det B=q/(1+q²)²; BB⁻¹=B⁻¹B=I₂ | Both orientations give identities | None |
| 0.3: mixed-Hom surjections | N=2,n=3,m=1 | each Hom dimension 2; each map H₃→Hom has rank 2 and kernel dimension 4 | Agree | None |
| 0.3: side of kernels | p=diag(1,0) in Mat₂ | px=0: first row zero=(1−p)Mat₂; xp=0: first column zero=Mat₂(1−p) | Sides correct | None |
| 0.3: lifting and composition | PI=1; f:Vⁿ→Vᵐ | lift If; PIf=f; reverse lift fP; fPI=f | Surjectivity from commutant | None |
| 0.3: incongruent degrees | N=2, degrees (1,0),(2,0) | Hom dimensions 0,1; residues differ only for first pair | Agree | None |
| 0.3: h quadratic relation | h eigenvalues 1,−q² | h²−(1−q²)h−q²=0 at both values | Agree | None |
| 0.3: determinant crossing δ | N=2, q=−2,2i | contraction=−2I₂,2iI₂; q^(N−1)=−2,2i | Agree | None |
| 0.3: block crossing λ | N=2, q=−2,2i | four-letter contraction=4,−4; δ²=4,−4 | Agree | None |
| 0.3: g versus h | N=2 | g=q²h⁻¹; determinant contraction q⁴/q=q³, versus h's q | Distinct normalization | None |
| 0.3: φ and module laws | r=1,2; N=2 | φ₁(id)=πν=1; φ₂(h)=I₂/(1+q²); at q=−2: I₂/5 | Agree | None |
| 0.3: tensor law for φ | f=id_V⊗a, arbitrary g | both sides a⊗g, by πν=1 | Agree | None |
| 0.3: corner padding L | x=1 and x arbitrary | πE_Nν=πνπν=1; both sides η_n(x) | Agree | None |
| 0.3: specialization | F₂(t), q=t² | D₂=1+t⁻⁴≠0; dim V³=8, centralizer=5, kernel=1 from split blocks | No ordinary factorial division | None |
| 1.1: local R transport | empty datum; A₁ highest vectors | Θ=1 and R=1; A₁ R(v₊⊗v₊)=t(v₊⊗v₊) | Agree | None |
| 1.2: twist and trace | A₁, q=t², ω | θ=t³; dimension=t²+t⁻²; inverse ribbon action gives same twist | Corrected EGNO convention | None |
| 2.1: coefficient product and coproduct | matrix coefficients e*ᵢ, eⱼ | cᵢⱼ(xy)=Σₐxᵢₐyₐⱼ; ε(cᵢⱼ)=δᵢⱼ | Evaluation agrees | None |
| 2.1: split density/decomposition | trivial module; a two-dimensional split simple | coefficient dimensions 1=1², 4=2² | Agree | None |
| 2.2: coaction and R-form | torus weights a,b | v↦v⊗zᵃ; r(zᵃ,zᵇ)=b(a,b); braiding=b(a,b)·flip | Agree | None |
| 2.2: weight projection | weights ±ω, q=t² | P_ω on weights ω,−ω gives 1,0; denominator t²−t⁻²≠0 | Agree | None |
| Worked examples: changed exponent notation | A₁, GL₂ determinant | twist t³; R highest eigenvalue t; GL₂ determinant dimension 1 | Notation preserves values | None |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | QuantumEnvelopingAlgebras §§1.1–1.3a | Yes, main | Yes | Presentation, coproduct, triangular decomposition, localized comparison |
| 0.1 | QuantumEnvelopingAlgebras §2.3 | Yes, main | Yes | Graded dimensions and character inputs |
| 0.1 | QuantumEnvelopingAlgebras §§3.1–3.2 | Yes, main | Yes | Integral form and base change |
| 0.1 | QuantumGroupsAtRootsOfUnity §§1.1, 3.1 | Yes, main | Yes | Type-1 carrier and generic comparison |
| 0.2 | QuantumGroupsAtRootsOfUnity §§1.2, 1.7, 3.1–3.3 | Yes, main | Yes | Characters, root-datum transport, simples, semisimplicity, tensor multiplicities |
| 0.2 | QuantumEnvelopingAlgebras §2.3 | Yes, main | Yes | Character and quantum Casimir input |
| 0.2 | KacMoodyPartII §§1.2–1.3 | Yes, main | Yes | Arbitrary-field integrable highest weights and decomposition |
| 0.3 | QuantumGroupsAtRootsOfUnity §§1.8, 3.3 | Yes, main | Yes | Classical carrier and generic tensor multiplicities |
| 0.3 | SchurWeyl §§7.3, 8.1 | Yes, main | Yes | Native Kostka expansion is cited in 7.3; 8.1 supplies classical decomposition |
| 0.3 | TypeAHeckeAlgebras §§1.1–1.3 | Yes, main | Yes | Native generators, cellular Specht modules, split blocks and branching |
| 0.3 | TypeAHeckeAlgebras §§2.1–2.2, 2.4 | Yes, main | Yes | Trace, radicals and finite-colour operator; no general commutant claimed from them |
| 1.1 | QuantumGroupsAtRootsOfUnity §§2.1–2.2 | Yes, main | Yes | Locally finite quasi-R operator and braiding |
| 1.1 | QuantumEnvelopingAlgebras §§1.4–1.5 | Yes, main | Yes | Pairing and dual conventions |
| 1.1 | HopfBraidingAndDoubles §§1.1–1.3 | Yes, main | Yes, conventions only | Algebraic R-existence hypotheses explicitly not invoked |
| 1.2 | QuantumGroupsAtRootsOfUnity §§0.4 and 2.3 | Yes, main | Yes | Quantum Weyl product and ribbon operators |
| 1.2 | HopfBraidingAndDoubles §§2.1–2.2 | Yes, main | Yes, conventions only | Comparison prose, outside Needs paragraph |
| 2.1 | KacMoodyPartII §§1.2–1.3 | Yes, main | Yes | Split simples and decomposition |
| 2.1 | RepresentationTheory/SemisimpleAlgebras Layer 3 | Yes, main | Yes | Density; 3.1 includes the finite endomorphism-ring hypothesis |
| 2.1 | NonsymmetricTannakaReconstruction §§1.1, 3.2 | Yes, main | Yes | Ordinary coend and braided reconstruction over a field |
| 2.2 | NonsymmetricTannakaReconstruction §§1.1–1.3 | Yes, main | Yes | Coend, uniqueness, infinite reconstruction |
| 2.2 | NonsymmetricTannakaReconstruction §§2.1–2.4 | Yes, main | Yes | Tensor product, antipode and both duals |
| 2.2 | NonsymmetricTannakaReconstruction §§3.1–3.3 | Yes, main | Yes | R-forms, braided equivalence and commutative specialization |

- Source readback: Mathas Definition 4.1, Theorem 4.5, Corollary 4.6, pp. 28–30; Pinzari–Roberts (3.3), (8.1), Lemma 8.1 and Proposition 8.2 proof, pp. 20–22; Tanisaki category O and Theorems 5.4–5.6, pp. 13–17; EGNO Theorem 5.4.1, Definition 5.8.5, Exercise 5.8.6, Definition 8.3.19, Example 8.3.20, Definition 8.11.1 and Proposition 8.11.2 with errata. Jantzen/Lusztig/Kassel limitations below.
- Pinned declarations opened: `TauCeti.schurPoly_eq_sum_kostkaNumber_smul_msymm` (TauCeti/RingTheory/MvPolynomial/Symmetric/Schur/Monomial.lean:584); `parabolicEigenSum_neg_inv_mul_self` (TauCeti/Algebra/TypeAHeckeAlgebra/Symmetrizer/Basic.lean:276); `jacobson_density` and `Module.Finite.toModuleEnd_moduleEnd_surjective` (Mathlib/RingTheory/SimpleModule/Basic.lean:567,579); `FiniteHopfModuleCat` (TauCeti/Algebra/Category/FiniteHopfModuleCat/Basic.lean:59); `UqSl2` (TauCeti/QuantumGroups/UqSl2/Basic.lean:87).
- Cross-roadmap supplier checks: 22 rows above; the comparison-only real-parameter and DAHA instances are not prerequisites. The general U_q/type-1 objects in supplier Suggested files remain roadmap prototypes, not importable pinned library carriers.
- Dependency check output: `depcheck: 143 roadmaps, 715 edges, 0 problem(s)`; section check output: `sections: 0 finding(s) against be860fc9a9fe (CYCLE, UNRESOLVED and HELD block)`.
- All worker automatic checks passed, including the targeted build and supplier-gap check. Independent `lake env lean` elaboration succeeded without warnings. The matrix probe used rational arithmetic at −2 and numerical complex arithmetic at 2i; symbolic scalar identities above give the exact complex values.
- Record audit: all three original layers and all original numbered items remain; no declaration was removed. Ten fingerprint transitions are classified. No unauthorized outside-folder diff; `core = true` is present. The PR description describes the generality, changed suppliers, classical exception, notation revision and added contracts accurately.
- Earlier findings: both blocking findings repaired; the earlier corrections and format note are addressed as recorded above.
- Filed text: none found.

Downstream use: the coefficient braided equivalence, 5 clauses: actual module carrier → 0.1; split coefficient coalgebra → 2.1; basis-independent coaction and inverse functor → 2.2; tensor/dual comparison → 0.1 and 2.2; R-form and braiding → 1.1–1.2 and 2.2. These remain explicit targets, not statements about an arbitrary unrelated Hopf algebra.

Downstream use: SLTypeTensorReconstruction's concrete mixed-Hom and determinant input, 6 clauses: arbitrary field/infinite-order parameter → 0.3 with 0.1–0.2; commutant and Young-block kernel → 0.3; normalized ν/π → 0.3; exterior-image duals → 0.3; both one-sided Hom quotients → 0.3; δᴺ=λ and padding → 0.3. Its §§1.4 and 2.1–2.4 consume these; its abstract-category comparison remains there. R01 concerns reuse of an intermediate construction, not a missing general commutant target.

Overlap check: read HopfBraidingAndDoubles (main and #6810/#6892), QuasiHopfAlgebrasAndTwists (main and #6810), QuantumTypeAWebs (main), TypeAFusionReconstruction (#6695), SUTypeUnitaryReconstruction (#6723), plus TypeAHeckeAlgebras, SpidersAndWebs and this PR's SLTypeTensorReconstruction by object. Ordinary R-matrices belong to HopfBraidingAndDoubles; twists to QuasiHopfAlgebrasAndTwists; integral exterior algebra to SpidersAndWebs; integral tensor-space permutation modules to QuantumTypeAWebs (R01); native Hecke/Specht structures to TypeAHeckeAlgebras; generic model comparisons here; abstract fusion/unitary/SL reconstruction to the three reconstruction roadmaps. No dropped supplier id was found. The other change to this folder in #6810 merges cleanly according to the supplied overlap computation; no conflicting ownership of a changed target was identified there.

Source independence: changed passages only; 12 passage comparisons across Mathas, Pinzari–Roberts, Tanisaki and EGNO (including errata), without copied prose or reused tables. Jantzen has the largest locator share (at least 16 named locators; its text was unavailable, so a fully certified count/comparison is not claimed). Arrangement comparison is not triggered: no layer was added, removed or reordered. The new 0.3 combines permutation modules, characters and determinant contractions; it does not follow Mathas's cyclotomic-algebra chapter sequence.

Research link: the new commutant and determinant interfaces support the SL-type tensor-category reconstruction discussed by Pinzari–Roberts (2011), §8; the coefficient Hopf algebra and equivalence are the quantum function-algebra construction of EGNO (2015), §5.8. This connection rests on the README and those sources as read.

Scope: mainstream mathematics — added representation-theory targets use Mathas, Advanced Studies in Pure Mathematics 40 (2004), and Pinzari–Roberts, Communications in Mathematical Physics 306 (2011); venues verified through Project Euclid and institutional publication metadata. These repairs serve tensor reconstruction and use native Hecke/Schur APIs. No cited source is by jcguu95.

Venue evidence: [Mathas publication](https://projecteuclid.org/ebook/Download?isFullBook=False&urlId=10.2969%2Faspm%2F04010261), [Pinzari–Roberts publication record](https://iris.uniroma1.it/handle/11573/77233). No special maintainer scope decision was needed.

## Not verifiable

- Jantzen: sources service reached the AMS DOI landing page but received HTTP 403; arXiv discovery returned HTTP 429. The book's sampled locators and wording were not independently certified.
- Lusztig: the sources service found no legal readable copy; §6.2's proof was not checked. Tanisaki's explicit reference to it was checked.
- Kassel: arXiv discovery returned HTTP 429 and the publisher route was paywalled; Proposition XV.2.2 was not read.
- Tanisaki (2.5)–(2.6): extracted exponent discrepancy observed; original typeset glyphs were not independently inspected, so no source erratum is asserted.
- Published Pinzari–Roberts numbering was not compared with the preprint; the README explicitly cites arXiv v2, which was read.

## Source issues

- **Misprint** in PinzariRoberts at §8, first paragraph, printed p. 20: the source says the operator qa−(I−a) has the §3 Hecke relation; it should be its negative for that relation; affects nothing.
- **Error** in EGNO at Proposition 8.11.2, printed p. 221: the source says the ribbon element v acts as the balancing; it should be v⁻¹ with Definition 8.11.1; affects nothing; corrected in print at the authors' errata entry for p. 221.
- **Misprint** in EGNO at the paragraph after Example 8.3.20, printed p. 201: the source gives a left-comodule braiding without the correctly ordered flip and R evaluation; it should flip the vectors and evaluate R on the reversed left coefficients; affects nothing; corrected in print at the authors' errata entry for p. 201.

## For the human reviewers

- **Not tested.** Jantzen supplies the largest share of locators; its text and contents could not be read. The altered source wording and old mathematical references are distinguished in the verification limits above.
