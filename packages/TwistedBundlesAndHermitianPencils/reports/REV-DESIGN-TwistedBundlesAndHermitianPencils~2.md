<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41041#issuecomment-7908536093 -->
Review (codex) of 38c850f

Verdict: needs_changes

**Source independence:** 23 passages compared with 3 sources; no copied prose or reused source material found; largest target-locator share OAI26lib, 16 of 18, also the largest expressly keyed in-text locator-group count in the README (3 of 6 outside References and the source-comparison paragraph); module organization and both printed contents compared: independent, dependency-driven organization.

**Research link:** The Kummer–Brauer reduction and norm descent are ingredients of OpenAI (2026), OAI26TCD Lemma 3.1 and OAI26lib SurfaceStrongProof.lean, toward divisor Tate over finite fields. Kleiman (2005), Theorem 6.3, provides the numerical Picard background. This connection rests on the inspected sources and the README's conditional headline statements.

**Scope:** in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions,” covers the OpenAI collection's non-refereed status and research fit for its Kummer, surface-lift and conditional Tate targets. The field is algebraic/arithmetic geometry. The inspected native scheme, cohomology, Picard and Tate-module carriers give its library starting point; the OpenAI sources are author-hosted formal mathematics, not refereed journal publications.

1. **F01** (P2) The multiplication theorem is still an unwritten supplier addition.

   Section 0.1 cannot obtain its divisibility input from the cited supplier as it stands. Its route cites GroupSchemesOverABase §4.10 in `packages/TwistedBundlesAndHermitianPencils/design/README.md`, lines 136–138, but its needs line, lines 152–154, still names Layer 4 and a section to be added. The statement is written only inside the supplier-contract list, lines 990–1006. In `TauCetiRoadmap/GroupSchemesOverABase/README.md`, Layer 4 ends with §4.9 at line 806; there is no §4.10. The plan still uses `gap:multiplication-by-n-surjective-on-connected-commutative-groups` at line 37 and records the proposal under `gaps`, lines 1007–1018. The package has neither `additions.json` nor the corresponding addition unit.

   Re-raised: F05. Giving the proposal an id improves the citation but does not supply the section. The earlier repair's reason was that writing an addition belonged to the package stage. The governing supplier-addition rule for this review explicitly includes designs, requires a record for this planned supplier statement, and excludes an acceptance conditional on its later provision. Write the existing general statement as the addition at the end of GroupSchemesOverABase Layer 4, presently §4.10, with its needs on §§4.1, 4.5 and 4.6; record it in `additions.json` and cite §4.10 directly. The mathematical proposal itself survives the controls: on 𝔾_m, invertible [n] is surjective and étale; on 𝔾_a in characteristic p, [p] has image {0}; on the disconnected constant ℤ/2 in characteristic different from two, [2] also has image {0}. No narrowing of that proposal is needed.

2. **F02** (P2) The plan's elliptic-curve example needs the non-torsion qualification already present in the README.

   A reader implementing the plan's test would be asked to verify a false order assertion. In the §0.1 test named “finite field case”, `packages/TwistedBundlesAndHermitianPencils/design/plan.json`, line 58, the complex example says that O(P − Q) on an elliptic curve has infinite order without a condition on P and Q. Taking P = Q gives O(P − Q) = O_E, whose order in Pic(E) is one; even requiring distinct points would not suffice, since a nonzero two-torsion difference gives order two.

   Insert “when P − Q is not torsion” into that clause, matching `packages/TwistedBundlesAndHermitianPencils/design/README.md`, lines 163–165. The statement that the degree-zero bundle is ℓⁿ-divisible remains true in all three cases. With the qualification, the order-one and order-two controls are excluded from the infinite-order assertion, while the intended non-torsion example remains.

**Summary.** The design needs changes: the multiplication theorem remains a proposed supplier addition rather than an owned, schedulable section, and one elliptic-curve example in the plan omits its non-torsion hypothesis. The other mathematical repairs withstand their counterexamples, including the corrected Frobenius action on twisted coefficients. There are two P2 findings, no small corrections and no format notes; both dependency checks pass.

## Verified sound

The review examined the six layers, all 18 numbered targets and their routes, all 46 plan tests, the conventions, four headline bullets, supplier proposal, plan and three-entry source manifest. No design file or source entry was changed. The previous report's computed examples were used as regression controls; sampled targets and repaired passages were reread against the sources and suppliers. No maintainer notes were supplied. This is a new roadmap, with no second copy on main. No algorithmic deliverable, route-specific prime restriction, copied source passage, sorry-defined data or `set_option` occurs in the design. Exclusion is always an explicit hypothesis, not a purported theorem proved by this part.

The preceding findings reconcile as follows. Quotations in this table are from the repaired design, not from source texts.

| previous remark | status | repaired passage and verification |
|---|---|---|
| F01, Frobenius comparison | repaired | §4.1 now says “F_n^* = pⁿ·(ν_n^*)^{-1} is pⁿ times the geometric Frobenius action”; §5.1 compares untwisted H¹ first. On ℙ¹ over 𝔽̄₂ with μ₃, the three scalars are F₁*=2, ν₁*=1 and geometric=1, so 2=2·1. |
| F02, disconnected root changes | repaired | Conventions (iii) says “a section of the locally constant sheaf (ℤ/n)ˣ”; on two complex points the ratio (1,2) is admitted, although neither constant unit has that value. |
| F03, finite order versus divisibility | repaired as to the earlier finding | §0.1 now says “once but not m = 1” and “needs m = 2”. The plan has the same corrected finite-field clause. In ℤ¹⁰⊕ℤ/2, ω=(0,1) is outside 2Pic but 2ω=0. R02 concerns a separate missing qualification in the plan's complex example. |
| F04, finiteness in the wrong degree | repaired | §4.3 says “for each i, if Hⁱ(X, Z; μ_ℓ) is finite”. For (Spec ℂ(t),∅), H²(μ₂)=0 but the valuation classes in H¹ have arbitrarily large independent subsets. The plan also uses matching degrees. |
| F05, supplier gap | partly repaired | The supplier list now names “§4.10 Multiplication by an invertible integer on a connected commutative group”. The number is available, but the unit and addition record are absent: R01. |
| F06, repeated supplier theorems | repaired | §1.1(a) is “cited and not proved again here”; §2.1(d) similarly imports H²(C,𝔾_m)=0; §3.1 says injectivity and torsion “are cited and not proved again here”. The ownership paragraph and plan agree. The new targets are their tower, trace and restriction consequences. |
| F07, exact closed pushforward | repaired | §4.3 now cites “SchemeAndStackFoundations §2.11, finite_pushforward_exact”. That section, lines 5407–5413, states exactness on abelian small-étale sheaves and vanishing higher direct images for a finite morphism. A closed immersion is finite. |
| F08, index-zero examples | repaired | Layer 0 now says “with r ≥ 1” and “on ℙ⁰ = Spec k, Pic = 0”; the real tower says “for n ≥ 1 (and 0 for n = 0)”. The plan's real-field test agrees. Layer 1's span formula also holds at r=0 because c₁(O(1))=0 there; it does not assert a free rank-one module. |
| C01, declaration locators | repaired | The §1.1 plan locator names `c1_zero_iff`, `toBr_zero_iff`, `toBr_c1`; the §2.4 locator names `SurfaceDecomposition.lean`, `surface_lift`, explicitly its finite-field case. All were opened. |
| C02, source generality | repaired | The ownership paragraph says the Kummer files cover “every scheme on which the relevant integer is invertible” and separately identifies the finite-field surface restrictions. The source binders agree. |
| C03, future continuations | repaired | The consumers are “planned continuations” and “planned to cite”; the exclusion instance and cochain-gerbe comparison remain outside this part. The plan uses the same qualification. |

### Adversarial computations

Here a and b on ℙ¹×ℙ¹ denote the two ruling classes. Unless indicated otherwise, geometric examples are over an algebraically closed field with invertible ℓ. A passing row records its stated calculation; R01 still obstructs completion of the numerical-triviality route.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Conventions (iii), root data | Spec ℚ, n=3; two complex points, n=3; empty scheme; n=1 | μ₃(ℚ) has 1 section, constant ℤ/3 has 3; on two points ratio=(1,2), constant ratios=(1,1),(2,2); empty and n=1 give the unique trivial-sheaf isomorphism | pass | none |
| Root transport and Chern sign | ℝ, n=2; ℙ¹, n=3 | exp sends 1 to 1 in Br(ℝ)=ℤ/2; tr c₁(O(1))=1, opposite boundary gives −1=2 mod 3 | pass | none |
| §0.1, uniform exponent | elliptic E; Enriques, ℓ=2; ℙ⁰ | E(k)/ℓⁿ=0, m=1; ω=(0,1)∉2Pic, 2ω=0, m=2; Pic(ℙ⁰)=0 and m=1 | mathematical claim passes these controls | R01 supplies its missing prerequisite |
| §0.1 plan's complex test | P=Q; P−Q nonzero two-torsion; P−Q non-torsion | orders 1, 2, ∞ respectively, versus the plan's unqualified ∞; all three have ℓⁿ-roots | fails | R02 |
| §1.1, finite exactness and level maps | ℙ¹, ℓ=2, n=1,2; Spec ℚ₃, exponent 2 | ℙ¹: 0→ℤ/4→ℤ/4→0, inclusion 1 mod 2↦2 mod 4, power map 1 mod 4↦1 mod 2; ℚ₃: Br[2]=ℤ/2 but Br/2=0 | pass | none |
| §1.1, exponent one | arbitrary X, n=1 | Pic/1=0, H²(μ₁)=0, H²(𝔾_m)[1]=0 | pass | none |
| §1.2, strict limit | ℙ¹, ℓ=2, m=0,1,2 | lim Pic/2ⁿ=ℤ₂=H²; κ target=0; projection kernels ℤ₂,2ℤ₂,4ℤ₂ equal 2ᵐH² | pass | none |
| §1.2, real levels | Spec ℝ, ℓ=2, n=0,1,2 | levels 0,ℤ/2,ℤ/2; positive transition ×2=0; inverse limit=0=T₂Br | pass | none |
| §§1.2,4.3, degree-specific finiteness | (Spec ℂ(t),∅), i=1,2 | H²(μ₂)=0, so its limit is 0; valuations v_b(t−a)=δ_ab give identity matrices of every finite size in H¹, hence unbounded rank | pass; old degree-independent inference fails | none |
| §1.3, saturation and rank | Enriques ℓ=2; E×E′ with Hom=0 | Enriques T₂Br=0, ker κ=S=H² including its order-two class; product b₂=6,ρ=2, quotient rank=6−2=4 | pass | none |
| §1.3, finite-generation control | ⊔ℕ ℙ¹ | lim Pic/ℓⁿ=∏ℕℤ_ℓ; an r-term scalar span has coordinate ℤ-rank ≤r, but a sequence of ℚ-linearly independent coordinates has infinite rank | pass: ordinary span can be smaller than completion | none |
| §2.1, degree and components | ℙ¹; ℙ¹⊔ℙ¹; real conic with no point | tr c₁(O(1))=1; class (1,−1)≠0 has summed degree 0; conic degree image=2ℤ, missing 1 | pass | none |
| §2.2, numerical detection | ℙ¹×ℙ¹; Enriques integral/rational comparison | fibre evaluations of ua+vb give u,v, zero iff u=v=0; ω has nonzero integral class, all curve degrees 0, rational class 0 | pass | none |
| §2.3, trace and complement | ℙ²; ℙ¹×ℙ¹; constant curve map | line square=1; matrix [[0,1],[1,0]], determinant −1; (a−b)·(a+b)=0 but (a−b)·a=−1; constant pullback=0 and pushed one-cycle=0 | pass | none |
| §2.4, eigen-lift | ℙ²; E×E′ with Hom=0, f=[2],[0] | ℙ²: W=V=0; product: dim W=dim V=4; eigenvalues on H² are 4 and 0, so κ(4y)=4κ(y), κ(0y)=0 | pass | none |
| §3.1, generic restriction | X=Spec K; non-flat complex point of ℙ¹_ℝ | generic restriction=id, kernel 0; closed complex point sends the real Brauer generator 1 to 0, while pullback to a real point returns 1 | pass with flatness | none |
| §3.2, modification | dense open of regular integral Y; Spec ℂ→Spec ℝ | kernel of open restriction⊆kernel of generic restriction=0; extension ℝ→ℂ gives ℤ/2→0, kernel ℤ/2, with no birational open | pass | none |
| §4.1, maps and nilpotents | 𝔸¹; Spec k[ε]/ε², p=2,3 | F_n fixes c and sends T↦T^{pⁿ}; ν_n sends c↦c^{pⁿ} and fixes T; composite powers both; absolute Frobenius sends ε↦0 | pass without reducedness | none |
| §4.1, model germ | split two-point model and Spec 𝔽_{p²} model | F₁=id versus swap; F₂=id in both; hence equal at all even indices | pass | none |
| §4.1, twisted Frobenius | ℙ¹/𝔽̄₂, μ₃; Spec 𝔽̄₃, μ₂ | on ℙ¹, F₁*=2, ν₁*=1, geometric=1, so F₁*ν₁*=2; on the point, F₁*=1 and 3·3⁻¹=1 mod 2 | pass; wrong identification gives 1≠2 mod 3 | none |
| §4.2, strongness and eigenvalue | ℙ²; n=0; linear operators ν=1 and ν=−1 on ℤ₃ | T_ℓBr(ℙ²)=0; at n=0 every vector is fixed; ν=1 has kernel(ν−1)=ℤ₃, while (−1)^n acquires that kernel for even n | pass: eventual divisibility tests all sufficiently divisible powers | none |
| §4.2, joint detection | empty finite family; direct sum of two zero Tate modules | joint injectivity into the empty product forces T=0; 0⊕0=0, so the component equivalence holds | pass | none |
| §4.3, relative groups and direction | (ℙ¹,{0,∞}); (ℙ¹,{0}); (X,X); (X,∅) | ker diagonal=0; coker(ℤ/m→(ℤ/m)²)=ℤ/m; one-point cokernel=0; identity of pairs induces ℤ/m→0; Hⁱ(X,X)=0 and π for ∅ is id | pass | none |
| §4.4, bound and unit rule | ℙ²; m=9,u=2; orders ℓᵗ | curve restriction sends a↦a, so curve-zero subgroup=0 and B=1; ord(2β)=ord β for 9β=0; orders ℓᵗ are unbounded, whereas allowing B=ℓᵗ or b=0 admits all of them | pass | none |
| §4.4, common annihilator | B=3, orders 1,2,3; t=0 | 3!=6 kills all orders 1,2,3; μ₁ and β are zero; fixed B precedes t and cannot grow with it | pass | none |
| §4.5, exclusion interface | Y=ℙ², g=id, D a line | H¹(D)=0 and H²(ℙ²)→H²(D) is 1↦1, so H²(ℙ²,D)=0 and B=1 works; dim D=1, dim Y=2 | pass as example, not a proof of Excl | none |
| §5.1, weight separation | p=2,n=1; p=3,n=2; n=0 | untwisted H¹ eigenvalue moduli √2≠2 and 3≠9; at n=0,1=1; twisted geometric moduli are 1/√2 and 1/3, rescaled by pⁿ to √2 and 3 | pass | none |
| §5.1, boundary and torsion | ℙ¹×ℙ¹,Z=∅; torsion exponent ℓᵇ; fixed bound B | B=1 and T=0; multiplying the integral defect by ℓᵇ gives 0; B!κ(πz)=0 in torsion-free T implies κ(πz)=0 | pass | none |
| §5.2, low dimensions | ∅; Spec k; finite disjoint union of curves | all Tate modules=0; finite product=0; in dimension two, injection sends a fixed vector to 0 only when the original vector is 0 | pass; Excl used only in dimension two | none |
| §5.3, norm descent | two points; nonsplit quadric | H² of two geometric points=0; swap(a,b) has invariants ℚ_ℓ(a+b), norm(a)=a+b; norm pullback of a+b is 2(a+b), division by 2 is valid even for ℓ=2 | pass | none |
| §5.3, semisimplicity in the converse | F=[[1,1],[0,1]], invariant line ⟨e₁⟩ | whole-space invariants=⟨e₁⟩; quotient has invariant dimension 1, but invariant-to-quotient map has image 0; a diagonal semisimple action has invariant lifts | pass: the stated converse retains semisimplicity | none |
| Supplier multiplication proposal | 𝔾_m,[2],char≠2; 𝔾_a,[p]; ℤ/2,[2]; μ_p,[n],p∤n; n=−1 | respective images: all, {0}, {0}, all, all; derivatives 2,0,0,n,−1; on μ_p the invertible power is an automorphism | mathematical statement passes | R01: make it an actual addition |

For §2.2, separating integral degree functionals on the finite free Num group span its rational dual; a basis remains a basis after extension to ℚ_ℓ. This supplies the general-field argument absent from the source's finite-field specialization. For §2.4, uniqueness in the direct complement proves naturality and lifts every scalar eigenvalue, including zero; it requires neither a dominant endomorphism nor finite-field algebraicity. For §5.1, the smooth boundary is a finite disjoint union of curves and points: curve restriction kills the rational lift, points have H²=0, and the H¹ weight argument is componentwise after descent. This justifies the wider boundary allowed here.

### Sources and locators

All three manifest works and the additional cited files of the same OAI26lib work were available in the legal sources cache at the recorded versions. No fetch, manifest rewrite or missing-source request was needed. No locator was marked unverified by the author. All 15 seeded targets were checked; the other three targets, §§2.3,4.5,5.1, were checked as well. Formal-library line numbers below refer to the extraction of the named file, not to printed pagination.

| target | locator read | support and exact range |
|---|---|---|
| 0.1 | KLE05 Remark 5.25, printed p.51, lines 2417–2420; Theorem 6.3, printed pp.52–53, lines 2498–2515 | The remark assumes normal integral projective X; the theorem assumes projective X. The README says so. Its proper-scheme extension instead uses the Picard supplier and the still-missing multiplication addition. |
| 1.1 | OAI26lib KummerCohomology/Kummer.lean, `c1_zero_iff`, `toBr_zero_iff`, `toBr_c1`, lines 82–101 | Arbitrary scheme; Good n X expresses the invertibility condition. The corrected names identify the claimed kernels, and `toBr_lower` gives the level scaling. |
| 1.2 | OAI26lib KummerCohomology/LimExact.lean, lines 52–72; Strict.lean `Strict.extension`, lines 38–68 | Exactness, surjectivity and strictness are general; finite generation explicitly assumes finiteness in that same degree. No finite-field base is in scope. |
| 1.3 | OAI26lib KummerCohomology/Tate.lean, `toBrZ_surjective`, line 85; `mem_spanZ`, `saturated`, lines 157–177 | Finite generation is in scope for the span and saturation statements; the unrestricted surjectivity precedes it. |
| 2.1 | OAI26lib KummerCohomology/CurveDetection.lean, `curve_Q`, `curve_inj`, lines 25–47 | Algebraically closed field, smooth projective connected curve, invertible ℓ. Its Curves interface is discharged by the named suppliers in this design. |
| 2.2 | OAI26lib KummerCohomology/CurveDetection.lean, `separate`, lines 58–91; `curve_detect`, lines 97–120 | `separate` is linear algebra, not itself the general proper-scheme theorem. The README supplies the numerical lattice and degree argument. `curve_detect` assumes finite-field algebraicity, smooth projective integral surface; that narrower range is acknowledged. |
| 2.3 | OAI26lib KummerCohomology/SurfaceDecomposition.lean, `obstruction`, `orthogonal`, lines 74–100; OAI26TCD Lemma 3.1 proof, p.18 | The source surface statement is integral. Componentwise trace and the supplied pushforward give the design's form. Its nondegeneracy route uses §2.2 rather than assuming the Hodge index theorem. |
| 2.4 | OAI26lib KummerCohomology/SurfaceDecomposition.lean, `surface_lift`, lines 105–130 | Source assumes FFAlg, integral smooth projective dimension two, and a natural-number eigenvalue. The locator labels this a special case; §§1.3,2.2–2.3 give the stated arbitrary scalar and algebraically closed base. |
| 3.1 | OAI26lib FinitelyGeneratedFields/Generic.lean, `Generic`, lines 21–35 | Prime-to-characteristic torsion, smooth irreducible scheme, flat monomorphic field point. The README labels it a special case; PurityForFlatCohomology supplies the regular generalization. |
| 3.2 | OAI26lib KummerCohomology/Birational.lean, `br_birational`, lines 25–38 | Smooth integral finite-type target and invertible ℓ in the source. Factoring generic restriction supplies the stronger regular-target/all-primes statement here. |
| 4.1 | OAI26lib EffectivePlaces/FrobeniusGerm.lean, `highFrob`, lines 90–109, `highFrob_isFrob`, lines 147–151; Strong.lean `motion`, `motion_comm`, lines 30–43 | The eventual statements retain FFAlg. Absolute, linear and semilinear maps are distinct, as in the repaired design. The coefficient comparison is supplied separately. |
| 4.2 | OAI26lib KummerCohomology/Strong.lean, `StrongTate`, `.detect`, `.of_injective`, lines 47–72 | Eventual fixed-vector vanishing and finite joint detection agree, including the order of quantifiers. |
| 4.3 | OAI26lib SurfaceTate/CurveZero.lean, `pair`, lines 32–36 | Supplies the closed-set boundary carrier. The full relative API is derived here from the open–closed exact sequence and exact finite pushforward; the source abbreviation alone is not claimed to prove it. |
| 4.4 | OAI26lib SurfaceTate/Exclusion.lean, `absBr`, `Bound`, lines 29–37; CurveZero.lean, `CurveZero`, lines 26–30 | B precedes t, root data and v; 0<b≤B; the root datum comes from Spec k. All these conditions match. |
| 4.5 | OAI26lib SurfaceTate/Exclusion.lean, `Exclusion`, lines 40–51 | Integral smooth projective surfaces, birational open, closed smooth integral curve, invertible prime, and sufficiently divisible n agree. Projectivity of the curve follows from its closed immersion. |
| 5.1 | OAI26lib KummerCohomology/SurfaceStrongProof.lean, `strong_of_bound`, lines 64–119 | Source has integral X and integral dimension-one boundary. The design's componentwise argument above verifies its smooth boundary of dimension at most one, including empty boundary. |
| 5.2 | OAI26lib KummerCohomology/SurfaceStrong.lean, `SurfaceStrong`, lines 22–26; SurfaceStrongProof.lean, `surface_piece` and instance, lines 122–154 | Explicit Exclusion and generic-injectivity inputs; final instance handles components and dimension ≤2. No unconditional exclusion is inferred. |
| 5.3 | OAI26TCD Lemma 3.1, proof's first paragraph, printed p.18, lines 934–937 | The norm/division step is exactly the required descent of a finite divisor combination. The strong-to-kernel implication is proved here using §§1.3,4.2; the source lemma's additional change of primes is not imported. |

OAI26TCD's Theorem 3.11, printed p.21, lines 1105–1130, was also compared with the scope paragraph: it supplies geometric transition-matrix data, not a proof in this design of Excl. The arXiv numbering of KLE05 is the numbering actually read. Source-interface assumptions in the OAI files were treated as mathematical inputs to discharge, not as evidence that the pinned libraries already prove those inputs.

### Library and ownership audit

The plan's pins match `lake-manifest.json`: Mathlib `9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52`, Tau Ceti `f98bd9c3c208db35fc8f57a4d28b8c152fb83008`. The following native declarations and their bodies or signatures were opened.

| declaration | file and line at the pin | supplied content and limits |
|---|---|---|
| `CategoryTheory.Sheaf.H` | `Mathlib/CategoryTheory/Sites/SheafCohomology/Basic.lean:60` | Ext from the constant integer sheaf, degree in ℕ; not an already constructed ℓ-adic tower. |
| `AlgebraicGeometry.Scheme.smallEtaleTopology` | `Mathlib/AlgebraicGeometry/Sites/Etale.lean:51` | Topology on schemes étale over X. |
| `Padic`, `PadicInt` | `Mathlib/NumberTheory/Padics/PadicNumbers.lean:545`; `Mathlib/NumberTheory/Padics/PadicIntegers.lean:71` | ℚ_p and its norm≤1 subring; prime instance required. |
| `Ideal.iInf_pow_smul_eq_bot_of_isLocalRing` | `Mathlib/RingTheory/Filtration.lean:424` | Noetherian local ring, finite module, proper ideal; applicable to H²/S in §1.3. |
| `AlgebraicGeometry.Smooth`, `.Flat` | `Mathlib/AlgebraicGeometry/Morphisms/Smooth.lean:58`; `Mathlib/AlgebraicGeometry/Morphisms/Flat.lean:42` | Affine-local ring-map conditions; projectivity and connectedness are separate. |
| `AlgebraicGeometry.IsIntegral`, `.IsNoetherian` | `Mathlib/AlgebraicGeometry/Properties.lean:240`; `Mathlib/AlgebraicGeometry/Noetherian.lean:276` | Integral includes nonemptiness; Noetherian includes compactness and local Noetherianity. |
| `IsRegularLocalRing`, `AlgebraicGeometry.IsClosedImmersion` | `Mathlib/RingTheory/RegularLocalRing/Defs.lean:52`; `Mathlib/AlgebraicGeometry/Morphisms/ClosedImmersion.lean:42` | Regular-local includes local and Noetherian; closed immersion includes closed embedding and surjective stalk maps. |
| `AlgebraicGeometry.Scheme.GmEtale`, `.muEtale` | `TauCeti/AlgebraicGeometry/Sites/Etale/MultiplicativeGroup.lean:57`, line 62 | Units and roots-of-unity sheaves, written additively. |
| `TauCeti.AlgebraicGeometry.LineBundleClass` | `TauCeti/AlgebraicGeometry/LineBundle/Class.lean:50` | Skeleton of invertible sheaves, not the numerical quotient. |
| `TauCeti.AlgebraicGeometry.IsProjective` | `TauCeti/AlgebraicGeometry/Morphisms/Projective.lean:37` | Closed immersion into a projective bundle of a finite-type quasicoherent sheaf. |
| `TauCeti.TateModule` and its injection/torsion-free results | `TauCeti/Algebra/Module/Torsion/TateModule.lean:137`, lines 266 and 824 | Compatible torsion families; `map_injective_of_injective` and `instIsTorsionFreePadicInt` have exactly the hypotheses used. |
| `CategoryTheory.Sheaf.H.pullback` | `TauCeti/CategoryTheory/Sites/SheafCohomology/Pullback.lean:111` | Requires an exact additive functor and a constant-sheaf comparison. Scheme-site transport supplies both; an arbitrary functor alone is insufficient. |
| `AlgebraicGeometry.Scheme.frobenius`, `.frobenius_naturality` | `TauCeti/AlgebraicGeometry/Frobenius/Basic.lean:107`, line 179 | Absolute Frobenius and naturality; the cohomological Galois comparison is a separate supplier result. |

Searches by Kummer, Brauer, Tate-module and curve-zero objects in the pins and roadmap texts distinguish the existing group-theoretic Tate module, big-site Kummer exactness, finite étale Kummer covers and field Galois Kummer theory from this scheme H² inverse-limit construction. The finite-level Kummer sequence, curve 𝔾_m vanishing and generic Brauer injection are now explicitly imports. WeilConjectures §7.12, `TauCetiRoadmap/WeilConjectures/README.md:1629`, already owns the finite-field surface numerical injection; §2.2 states the wider proper-scheme theorem and identifies that special case. No second owner of the general complement or conditional strongness reduction was found.

The closest open scopes read were MinimalModelProgramDictionary #6482 (`TauCetiRoadmap/MinimalModelProgramDictionary/README.md:2235`), AlgebraicModuliForArithmeticGeometryPartII #3027 (`TauCetiRoadmap/AlgebraicModuliForArithmeticGeometryPartII/README.md:1567`), DonaldsonThomasTheoryDictionary #6898 (`TauCetiRoadmap/DonaldsonThomasTheoryDictionary/README.md:2347`), and EtaleDualityAndPerverseSheaves #6792 and #4629 (`TauCetiRoadmap/EtaleDualityAndPerverseSheaves/README.md:7737` and line 7653 respectively). The inspected main scopes also included AlgebraicModuliForArithmeticGeometryPartII, PurityForFlatCohomology and DynamicalDegreesOfRationalMaps, at lines 1138, 79 and 697 of their respective README files. The cited supplier ids remain present at the relevant heads; no second copy, conflicting head, removed cited id or dependency on an open revision's new numbering was identified. The board index was read before checking availability; the related RankGapsOnThickCrosses and DivisorClassesOnSurfacesOverFiniteFields intake texts were available, but no finished design README for either was available in this checkout. They are context, not suppliers of the current conditional proof.

Overlap check: read MinimalModelProgramDictionary, AlgebraicModuliForArithmeticGeometryPartII (main and #3027), DonaldsonThomasTheoryDictionary, EtaleDualityAndPerverseSheaves (main, #6792 and #4629), PurityForFlatCohomology and DynamicalDegreesOfRationalMaps; Pic^τ and Num belong to AlgebraicModuliForArithmeticGeometryPartII, cycle classes and their proper-pushforward comparison to EtaleDualityAndPerverseSheaves, generic Brauer injection to PurityForFlatCohomology, and finite Kummer exactness to SchemeAndStackFoundations. The general ℓ-adic complement and conditional surface reduction are the additional objects of this design.

### Supplier-order audit

All numbered supplier citations were resolved on main, not against an unpublished revision. The following table records each needs-line supplier citation, including those in repaired sections, plus the proposal's own inputs and cited Checks. `Name:line` in the found column means `TauCetiRoadmap/Name/README.md` at that line. Repetitions in Dependencies and supplier lists have the same resolution.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | AlgebraicModuliForArithmeticGeometryPartII §0.1 | AlgebraicModuliForArithmeticGeometryPartII:35 | yes | Curve degree and finite pullback. |
| 0.1 | AlgebraicModuliForArithmeticGeometryPartII §0.4 | AlgebraicModuliForArithmeticGeometryPartII:92 | yes | Numerical triviality; normalization testing over perfect fields. |
| 0.1 | AlgebraicModuliForArithmeticGeometryPartII §1.1 | AlgebraicModuliForArithmeticGeometryPartII:186 | yes | Numerical quotient of Pic. |
| 0.1 | AlgebraicModuliForArithmeticGeometryPartII §2.1 | AlgebraicModuliForArithmeticGeometryPartII:389 | yes | Proper-field Picard representability. |
| 0.1 | AlgebraicModuliForArithmeticGeometryPartII §2.4 | AlgebraicModuliForArithmeticGeometryPartII:442 | yes | Brauer obstruction, zero over an algebraically closed field. |
| 0.1 | AlgebraicModuliForArithmeticGeometryPartII §2.5 | AlgebraicModuliForArithmeticGeometryPartII:455 | yes | Finite-type Pic^τ and numerical-triviality criterion. |
| 0.1 | GroupSchemesOverABase §4.6 | GroupSchemesOverABase:709 | yes | Finite-type geometrically connected identity component. |
| 0.1 | SchemeAndStackFoundations §2.11 | SchemeAndStackFoundations:5389 | yes | Hilbert 90, Kummer; exact finite pushforward at line 5407. |
| 0.1 | EtaleCohomologyFoundations §0.9 | EtaleCohomologyFoundations:1832 | yes | Kummer Chern class and positive hyperplane normalization. |
| 1.1 | SchemeAndStackFoundations §2.1 | SchemeAndStackFoundations:4650 | yes | Pullback and naturality of connecting maps. |
| 1.1 | SchemeAndStackFoundations §2.11 | SchemeAndStackFoundations:5389 | yes | Hilbert 90, Kummer; exact finite pushforward at line 5407. |
| 1.1 | SchemeAndStackFoundations §2.22 | SchemeAndStackFoundations:6227 | yes | Br′, pullback and finite Kummer exactness at line 6285. |
| 1.1 | EtaleCohomologyFoundations §0.9 | EtaleCohomologyFoundations:1832 | yes | Kummer Chern class and positive hyperplane normalization. |
| 1.1 | EtaleCohomologyFoundations §F.0.3 | EtaleCohomologyFoundations:375 | yes | Tate twists, coefficient maps and pullback. |
| 1.2 | EtaleCohomologyFoundations §F.3 | EtaleCohomologyFoundations:1059 | yes | Proper constructible-coefficient finiteness at line 1082. |
| 2.1 | EtaleCohomologyFoundations §0.11 | EtaleCohomologyFoundations:1899 | yes | Smooth trace and curve duality. |
| 2.1 | EtaleCohomologyFoundations §F.0.3 | EtaleCohomologyFoundations:375 | yes | Tate twists, coefficient maps and pullback. |
| 2.1 | EtaleDualityAndPerverseSheaves §1.3 | EtaleDualityAndPerverseSheaves:1073 | yes | Cycle classes, proper pushforward and trace-degree normalization at lines 1110–1118. |
| 2.1 | SchemeAndStackFoundations §2.16 | SchemeAndStackFoundations:5625 | yes | Tsen and H²(𝔾_m)=0 on smooth geometric curves. |
| 2.1 | AlgebraicModuliForArithmeticGeometryPartII §0.1 | AlgebraicModuliForArithmeticGeometryPartII:35 | yes | Curve degree and finite pullback. |
| 2.2 | AlgebraicModuliForArithmeticGeometryPartII §0.4 | AlgebraicModuliForArithmeticGeometryPartII:92 | yes | Numerical triviality; normalization testing over perfect fields. |
| 2.2 | AlgebraicModuliForArithmeticGeometryPartII §1.1 | AlgebraicModuliForArithmeticGeometryPartII:186 | yes | Numerical quotient of Pic. |
| 2.2 | AlgebraicModuliForArithmeticGeometryPartII §1.2 | AlgebraicModuliForArithmeticGeometryPartII:217 | yes | Num free of finite rank. |
| 2.3 | EtaleCohomologyFoundations §0.11 | EtaleCohomologyFoundations:1899 | yes | Smooth trace and curve duality. |
| 2.3 | EtaleCohomologyFoundations §F.3 | EtaleCohomologyFoundations:1059 | yes | Proper constructible-coefficient finiteness at line 1082. |
| 2.3 | EtaleCohomologyFoundations §F.6 | EtaleCohomologyFoundations:2004 | yes | Purity, Gysin and projection formulas. |
| 2.3 | EtaleDualityAndPerverseSheaves §1.3 | EtaleDualityAndPerverseSheaves:1073 | yes | Cycle classes, proper pushforward and trace-degree normalization at lines 1110–1118. |
| 2.3 | SchemeAndStackFoundations §5.1 | SchemeAndStackFoundations:9154 | yes | Chow/divisor/Picard comparison at line 9197; componentwise for smooth schemes. |
| 2.3 | AlgebraicModuliForArithmeticGeometryPartII §0.4 | AlgebraicModuliForArithmeticGeometryPartII:92 | yes | Numerical triviality; normalization testing over perfect fields. |
| 2.4 | EtaleCohomologyFoundations §F.3 | EtaleCohomologyFoundations:1059 | yes | Proper constructible-coefficient finiteness at line 1082. |
| 3.1 | PurityForFlatCohomology §7.4 | PurityForFlatCohomology:2441 | yes | Regular strict henselizations are factorial. |
| 3.1 | PurityForFlatCohomology §7.9 | PurityForFlatCohomology:2608 | yes | Regular integral generic injection and torsion. |
| 3.1 | SchemeAndStackFoundations §2.22 | SchemeAndStackFoundations:6227 | yes | Br′, pullback and finite Kummer exactness at line 6285. |
| 4.1 | SchemeAndStackFoundations §0.9 | SchemeAndStackFoundations:767 | yes | Finite-presentation models and maps descend. |
| 4.1 | SchemeAndStackFoundations §0.29 | SchemeAndStackFoundations:2458 | yes | Absolute and relative scheme Frobenius. |
| 4.1 | EtaleCohomologyFoundations §F.0.4 | EtaleCohomologyFoundations:423 | yes | Topological invariance and scheme Frobenius. |
| 4.1 | EtaleCohomologyFoundations §F.10.2 | EtaleCohomologyFoundations:1398 | yes | Frobenius comparison with its coefficient identification; twist scalars at lines 1413–1414. |
| 4.3 | EtaleCohomologyFoundations §0.7 | EtaleCohomologyFoundations:724 | yes | Exact extension by zero and open–closed sequence, including arbitrary schemes. |
| 4.3 | EtaleCohomologyFoundations §F.3 | EtaleCohomologyFoundations:1059 | yes | Proper constructible-coefficient finiteness at line 1082. |
| 4.3 | SchemeAndStackFoundations §2.1 | SchemeAndStackFoundations:4650 | yes | Pullback and naturality of connecting maps. |
| 4.3 | SchemeAndStackFoundations §2.11 | SchemeAndStackFoundations:5389 | yes | Hilbert 90, Kummer; exact finite pushforward at line 5407. |
| 5.1 | DeligneWeightsAndPurity §0.12 | DeligneWeightsAndPurity:274 | yes | Weights under finite extensions. |
| 5.1 | DeligneWeightsAndPurity §1.7 | DeligneWeightsAndPurity:532 | yes | Untwisted curve H¹ has weight one. |
| 5.1 | EtaleCohomologyFoundations §F.3 | EtaleCohomologyFoundations:1059 | yes | Proper constructible-coefficient finiteness at line 1082. |
| 5.1 | EtaleCohomologyFoundations §F.10.2 | EtaleCohomologyFoundations:1398 | yes | Frobenius comparison with its coefficient identification; twist scalars at lines 1413–1414. |
| 5.3 | MotivesAndAlgebraicCycles §2.7 | MotivesAndAlgebraicCycles:482 | yes | Geometric étale realization, Galois action and Tate normalization. |
| 5.3 | MotivesAndAlgebraicCycles §7.2 | MotivesAndAlgebraicCycles:1449 | yes | Tate predicate, distinct from the strong property defined here. |
| 5.3 | AlgebraicModuliForArithmeticGeometryPartII §2.8 | AlgebraicModuliForArithmeticGeometryPartII:523 | yes | Norm of Picard classes under a finite field extension. |
| 5.3 | SchemeAndStackFoundations §2.11 | SchemeAndStackFoundations:5389 | yes | Hilbert 90, Kummer; exact finite pushforward at line 5407. |
| 5.3 | SchemeAndStackFoundations §2.15 | SchemeAndStackFoundations:5597 | yes | Cohomology of scheme limits; bundle descent via H¹. |
| 5.3 | SchemeAndStackFoundations §3.5 | SchemeAndStackFoundations:7078 | yes | Finite locally free norm with base change. |
| 5.3 | SchemeAndStackFoundations §5.1 | SchemeAndStackFoundations:9154 | yes | Chow/divisor/Picard comparison at line 9197; componentwise for smooth schemes. |
| 5.3 | EtaleCohomologyFoundations §F.3 | EtaleCohomologyFoundations:1059 | yes | Proper constructible-coefficient finiteness at line 1082. |
| 5.3 | EtaleCohomologyFoundations §F.4.2 | EtaleCohomologyFoundations:1470 | yes | Derived-limit comparison, retaining the Milnor term. |
| 5.3 | EtaleDualityAndPerverseSheaves §1.3 | EtaleDualityAndPerverseSheaves:1073 | yes | Cycle classes, proper pushforward and trace-degree normalization at lines 1110–1118. |
| supplier proposal | GroupSchemesOverABase §4.1 | GroupSchemesOverABase:567 | yes | Quotient by a closed normal subgroup. |
| supplier proposal | GroupSchemesOverABase §4.5 | GroupSchemesOverABase:633 | yes | Smooth reduced subgroup over perfect fields; quasi-compact group monomorphisms are closed at line 689. |
| supplier proposal | GroupSchemesOverABase §4.6 | GroupSchemesOverABase:709 | yes | Finite-type geometrically connected identity component. |
| 0.1 Check | AlgebraicModuliForArithmeticGeometryPartII §2.12 | AlgebraicModuliForArithmeticGeometryPartII:594 | yes | Finite-field torsion; does not assert m=1. |
| 2.2 Check | WeilConjectures §7.12 | WeilConjectures:1629 | yes | Finite-field surface numerical cycle injection; special case only. |
| 4.2 distinction | MotivesAndAlgebraicCycles §7.2 | MotivesAndAlgebraicCycles:1449 | yes | Tate predicate, distinct from the strong property defined here. |
| 4.3 Check | SchemeAndStackFoundations §2.16 | SchemeAndStackFoundations:5625 | yes | Tsen and H²(𝔾_m)=0 on smooth geometric curves. |
| 0.1, route and supplier list | GroupSchemesOverABase §4.10 / Layer 4 addition | absent; Layer 4 ends at §4.9 | no supplied section | R01; the proposed mathematics is written only in this design’s supplier list. |


The dependency-order check returned:

```text
candidate: TwistedBundlesAndHermitianPencils is not in the merge order yet; checked as if placed after RealizationAndSimpleMindedCollections (the intake inserts it when its design is accepted)
depcheck: 62 roadmaps, 225 edges, 0 problem(s)
```

The section check returned:

```text
sections: 0 finding(s) against ef656da7170b (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD, CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED line was emitted. All 18 sections have needs lines. The unresolved addition is nevertheless substantive: citing a whole existing layer lets a section check resolve that layer without finding the theorem promised inside it. The source of R01 is the inspected supplier text and missing addition, not a scanner message. Other supplier references use the intended section ids and retain their direction of supply.

### Headline and downstream-use check

The four headline bullets are: general ℓ-adic Kummer exactness and its saturated Chern-class kernel; proper-scheme numerical detection and the surface eigen-lift; the uniform relative Brauer bound implying strongness; and strongness implying divisor Tate, with the dimension-at-most-two consequence conditional on Excl. All four occur in the layers with matching hypotheses. This is a design, with no `Suggested.lean`; its future acceptance-test coverage cannot be certified here. There are zero sorried declarations to run the one-tactic probe on, zero data definitions to inspect for hidden `sorry`, and no import header or module docstring to audit. No passing elaboration is claimed.

Elaboration: not available (this lane does not elaborate; say so in the report). No `#check @name` command or Lean build was run. Library carriers were read at the pins as recorded above; proposed names in the plan do not claim that a Lean file already declares them. In particular, no weak stand-in theorem was used to count a missing headline as covered.

The three composite downstream statements were taken from the summary, §§2.2–2.4 and §§5.1–5.3. Their providers are:

Downstream use: numerical detection and surface eigen-lift, 6 clauses: proper X over algebraically closed k and invertible ℓ → Conventions (ii), §2.2; Num and finite rank → AlgebraicModuliForArithmeticGeometryPartII §§1.1–1.2; Chern-class factorization → §0.1, with its missing prerequisite recorded in R01; injectivity → §2.2; surface complement and κ isomorphism → §§1.3,2.3–2.4; arbitrary endomorphism and eigenvalue λ → §2.4(c) and naturality §1.2(d).

Downstream use: bound implies strongness, 8 clauses: finite-field algebraic closure and positive sufficiently divisible n → §4.1; smooth projective pure surface → Conventions (ii), §5.1; smooth boundary of dimension at most one, possibly empty → §§4.3,5.1; relative coefficients and absolute map π → §4.3 with EtaleCohomologyFoundations §0.7 and SchemeAndStackFoundations §2.11; curve-zero eigenclasses → §4.4; B chosen before every exponent and root datum → §4.4; curve-zero lift and integral correction → §§2.4,4.3,5.1; strong conclusion and coefficient normalization → §§4.1–4.2,5.1. B may depend on n, which is exactly what the proof uses.

Downstream use: divisor Tate from strongness and the Excl consequence, 7 clauses: finite F, smooth projective X₀, ℓ≠char F → §5.3; geometric ℚ_ℓ(1) realization and Galois action → MotivesAndAlgebraicCycles §2.7 and EtaleCohomologyFoundations §F.4.2; fixed classes map to zero in V_ℓ → §§4.1–4.2,5.3(a); kernel is the divisor span → §§1.2–1.3; descent of finitely many bundles → SchemeAndStackFoundations §§2.11,2.15; norm and division by positive extension degree → AlgebraicModuliForArithmeticGeometryPartII §2.8 and SchemeAndStackFoundations §3.5; cycle-class target and conditional dimension≤2 case → MotivesAndAlgebraicCycles §7.2, SchemeAndStackFoundations §5.1, EtaleDualityAndPerverseSheaves §1.3 and §§4.5,5.2.

### Source independence and scope

The 18 target/source comparisons above were supplemented by five prose comparisons: the Picard route in §0.1 against KLE05 Remark 5.25 and Theorem 6.3; the special-case discussion in §3.1 against Generic.lean; the chosen-motion paragraph of §4.1 against Strong.lean; the quantifier description of §4.5 against Exclusion.lean; and the norm/decomposition discussion in Scope against OAI26TCD Lemma 3.1. No copied non-mathematical passage or clause-by-clause rewritten source proof was found. Standard names and unavoidable mathematical formulas were excluded from the wording test. There is no reused source table, figure, exercise list or external Lean declaration in this design.

OAI26lib has 16 of the plan's 18 target locators, versus one each for KLE05 and OAI26TCD. Its module headings and imports were compared with the roadmap's organization. For the README's expressly keyed in-text source-locator groups, excluding References and the general source-comparison paragraph, the counts are OAI26lib 3 (Generic, motion, Exclusion/Bound), KLE05 2 and OAI26TCD 1; the source-comparison paragraph adds named modules and the manuscript's Lemma 3.1 and Theorem 3.11. Either count makes OAI26lib the principal source. It is a formal collection without a printed table of contents; its module organization was the available contents record. OAI26TCD's contents at printed p.7 and KLE05's contents at printed p.1 were also read.

The dependency lines force finite Kummer before its limit, numerical vanishing and the limit before curve detection, curve detection before the surface complement, and the complement, relative bound and generic restriction before the final reduction. The formal collection distributes these ingredients among distinct modules; the design combines and separates them according to these interfaces. Its layers do not map one-to-one onto the manuscript's sequence of rank tests, transition matrices, twisted bundles, crosses and geometric construction, or onto Kleiman's Picard-functor chapters. No source-derived arrangement was found.

Source independence: 23 passages compared with 3 sources; no copied prose or reused source material found; largest target-locator share OAI26lib, 16 of 18, also the largest expressly keyed in-text locator-group count in the README (3 of 6 outside References and the source-comparison paragraph); module organization and both printed contents compared: independent, dependency-driven organization.

Research link: The Kummer–Brauer reduction and norm descent are ingredients of OpenAI (2026), OAI26TCD Lemma 3.1 and OAI26lib SurfaceStrongProof.lean, toward divisor Tate over finite fields. Kleiman (2005), Theorem 6.3, provides the numerical Picard background. This connection rests on the inspected sources and the README's conditional headline statements.

Scope: in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions,” covers the OpenAI collection's non-refereed status and research fit for its Kummer, surface-lift and conditional Tate targets. The field is algebraic/arithmetic geometry. The inspected native scheme, cohomology, Picard and Tate-module carriers give its library starting point; the OpenAI sources are author-hosted formal mathematics, not refereed journal publications.

## Not verifiable

- Lean elaboration, declaration binder inspection by `#check`, and the one-tactic proof probe are not available in this design lane. There is no `Suggested.lean`. This report certifies neither a future encoding nor the external formal collection's build.
- The published book edition of KLE05 was not read. The checked locators explicitly use arXiv math/0504020v1 and its printed pagination; no book-pagination claim is made.
- The design author's public identity was not supplied, so an author-to-source-owner identity comparison cannot be completed. The named source authors are OpenAI and Steven L. Kleiman; the applicable scope decision is stated above.
- Finished designs for the planned Parts II–V and the two related intake packages were not available to audit. Their future constructions are not prerequisites of the conditional results reviewed here.

Automatic checks set aside as false positives: none. The citation resolver did not inspect the Lake packages, so its lack of Lean-name warnings was not used as library evidence; the pinned declarations were opened directly instead. No requested source text remains unread for lack of legal access.

## Source issues

- none

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "codex", "head": "38c850fa8c56fbc997ef70545d84cfd902aec3df", "job": "REV-DESIGN-TwistedBundlesAndHermitianPencils~2", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-30"} -->
