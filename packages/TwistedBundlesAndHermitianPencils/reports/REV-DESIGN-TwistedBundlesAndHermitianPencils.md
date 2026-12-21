<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41041#issuecomment-7907309972 -->
Review (codex) of 2e74ac2

Verdict: needs_changes

**Source independence:** 23 passages compared with 3 sources; no copied prose found; largest share OAI26lib, 16 of 18 target locators; its module organization and dependencies, OAI26TCD's printed contents and KLE05's contents were compared: the roadmap has an independent, dependency-driven organization.

**Research link:** The conditional surface reduction and divisor cycle-map conclusion are part of the arithmetic geometry developed in OpenAI (2026), OAI26TCD Lemma 3.1 and OAI26lib SurfaceStrongProof.lean. Kleiman (2005), Theorem 6.3, supplies the numerical Picard background. This connection rests on the source texts and the README's stated targets.

**Scope:** in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions,” covers the OpenAI mathematical collection's non-refereed status and research fit here. OAI26lib and OAI26TCD carry the Kummer, surface-lift and conditional Tate targets. The field is algebraic/arithmetic geometry; native scheme, cohomology, Picard and Tate-module carriers provide the formal starting point. The OpenAI sources are author-hosted, not refereed journal publications.

1. **F01** (P1) The scheme Frobenius pullback is not geometric Galois Frobenius on the twisted groups used here.

   The last assertion of §4.1 identifies two different operators, so a consumer cannot use its coefficient comparison consistently with the preceding identity. In `packages/TwistedBundlesAndHermitianPencils/design/README.md`, lines 554–557, the assertion applies to Hⁱ(X, μ_{ℓᵐ}). Take X = ℙ¹ over an algebraic closure of 𝔽₂, its 𝔽₂-model, n = 1 and ℓ = 3. The k-morphism F₁ pulls O(1) back to O(2), so F₁* sends c₁(O(1)) to 2c₁(O(1)); geometric Galois Frobenius fixes that twisted cycle class, giving 1c₁(O(1)). The values 2 and 1 already differ modulo 3. `TauCetiRoadmap/MotivesAndAlgebraicCycles/README.md`, §2.7, line 494, explicitly gives the twisted eigenvalue 1. `TauCetiRoadmap/EtaleCohomologyFoundations/README.md`, §F.10.2, lines 1403–1415, requires the coefficient identification and gives the geometric scalar q⁻¹ on the Tate coordinate.

   Retain the natural μ-pullback used throughout this design, and replace the identification by Fₙ* = pⁿ·Fr_geom on twist-one cohomology; on constant coefficients it is Fr_geom. In the weight argument of §5.1, lines 731–734, explicitly compare with **untwisted** H¹ before transporting through a root datum. The resulting eigenvalue absolute value p^{n/2} and the reduction itself are correct. Add the ℙ¹ calculation above as the comparison Check: pⁿ·1 = pⁿ, while the semilinear action νₙ* fixes c₁(O(1)), agreeing with Fₙ*νₙ* = pⁿ.

2. **F02** (P2) Changes of root datum on a disconnected scheme need locally constant units.

   The scalar-change rule in Conventions (iii) is too restrictive for its stated domain of every scheme. In `packages/TwistedBundlesAndHermitianPencils/design/README.md`, lines 62–67, take X = Spec ℂ ⊔ Spec ℂ and n = 3. Fix a primitive cube root ω, let ζ send 1 to ω on both components, and let ζ′ send 1 to ω on the first and to ω² on the second. Both are root data. Their ratio is (1,2) in (ℤ/3)ˣ × (ℤ/3)ˣ; neither global scalar 1 nor global scalar 2 has that value on both components.

   For arbitrary X replace the scalar u by a section of the locally constant unit sheaf (ℤ/n)ˣ, with its induced action on cohomology. This gives the same formula exp_{ζ∘u}(v) = exp_ζ(u·v). On connected X it reduces to the stated scalar rule. The root data in §4.4 come from Spec k, so its scalar independence argument remains valid. The two-component example distinguishes the corrected rule from the original one.

3. **F03** (P2) Finite order does not justify taking m = 1 in the numerical-triviality Check.

   The first Check of §0.1 contradicts the following Check and would erase the integral torsion that the theorem carefully retains. `packages/TwistedBundlesAndHermitianPencils/design/README.md`, lines 149–152, says both its finite-field and complex-elliptic cases have m = 1. Take a classical Enriques surface over an algebraic closure of a finite field of odd characteristic, ℓ = 2 and L = ω_X. The next Check, lines 153–157, supplies Pic(X) = ℤ¹⁰ ⊕ ℤ/2 and L = (0,1). Every element of 2Pic(X) has torsion coordinate 0, so L ∉ 2Pic(X), although 2L = 0. The supplier also records this component in `TauCetiRoadmap/AlgebraicModuliForArithmeticGeometryPartII/README.md`, §2.5, line 469; its §2.12(b), line 596, asserts torsion, not divisibility.

   Change the last clause to say that the elliptic-curve example has m = 1, whereas finite-field torsion alone does not give m = 1. Keep the Enriques Check: m = 2 gives 2L = 0 ∈ 2ⁿPic(X) for every n, including this counterexample.

4. **F04** (P2) Finiteness of relative H² modulo ℓ does not imply finite generation in every degree.

   The fifth assertion of §4.3 states finite generation for the ℓ-adic groups using only finiteness of H²(X,Z;μ_ℓ), so the assertion overclaims the degree-by-degree result that its proof imports. See `packages/TwistedBundlesAndHermitianPencils/design/README.md`, lines 627–628. For X = Spec ℂ(t), Z = ∅ and ℓ = 2, Pic(X) = 0 and Br(ℂ(t)) = 0, hence H²(X,Z;μ₂) = 0 is finite. But H¹(X,Z;ℤ₂(1)) contains the free ℤ₂-module on the independent classes t − a, a ∈ ℂ, and is not finitely generated. This is precisely the negative control already given in §1.2, lines 260–262; Tsen's input is supplied by `TauCetiRoadmap/SchemeAndStackFoundations/README.md`, §2.16, lines 5627–5631.

   State the assertion with matching degrees: for each i, finiteness of Hⁱ(X,Z;μ_ℓ) implies finite generation of Hⁱ(X,Z;ℤ_ℓ(1)). Alternatively explicitly restrict this clause to degree two. The first formulation preserves the intended general library and agrees with §1.2(c); it excludes the counterexample in degree one while still proving the degree-two assertion needed by §5.1.

5. **F05** (P2) The multiplication theorem is still a supplier gap rather than a cited supplier section.

   Section 0.1 cannot be scheduled against a section called “Layer 4, with its addition.” That is how its needs line reads in `packages/TwistedBundlesAndHermitianPencils/design/README.md`, lines 142–143; lines 942–956 describe a future addition, while `packages/TwistedBundlesAndHermitianPencils/design/plan.json`, lines 995–1005, still records it under `gaps`. There is no `additions.json` or addition unit. The supplier's Layer 4 ends at §4.9 (`TauCetiRoadmap/GroupSchemesOverABase/README.md`, line 806); §§4.1, 4.5 and 4.6 provide quotients, reduced subgroups, monomorphisms and identity components, but do not state general surjectivity of [n]. Searches by this object in the pinned libraries and open roadmap texts did not identify another general owner.

   Turn the existing statement and route into the actual supplier addition at the end of that layer, record it in `additions.json`, and cite its section from §0.1 and the supplier contracts. At the inspected main text §4.10 is free and unmentioned. Retain the general hypotheses already written: connected commutative locally finite-type group over any field and n invertible. The proposed mathematics survives the controls [p] = 0 on 𝔾_a in characteristic p, [2] = 0 on the disconnected constant ℤ/2, and [n] on 𝔾_m with n invertible. The finding is the missing owned unit, not those statements.

6. **F06** (P2) Imported finite Kummer exactness and generic Brauer injectivity are also presented as targets owned here.

   The implementer is assigned proofs already owned by earlier roadmaps. In `packages/TwistedBundlesAndHermitianPencils/design/README.md`, §1.1(a), lines 179–185, appears under “Prove the following,” although it identifies itself with `brauer_kummer_sequence`; §3.1, lines 464–469, again asks for generic injectivity and torsion, and the ownership paragraph, lines 843–851, first assigns generic injectivity here and then to PurityForFlatCohomology. `TauCetiRoadmap/SchemeAndStackFoundations/README.md`, §2.22, line 6285, states exactly 0 → Pic(X)/n → H²(X,μ_n) → Br′(X)[n] → 0. `TauCetiRoadmap/PurityForFlatCohomology/README.md`, §7.9, lines 2610–2614, states exactly the regular integral generic injection and torsion claim. The same issue affects H²(C,𝔾_m) = 0 in §2.1(d): SchemeAndStackFoundations §2.16, lines 5631–5633, already owns it.

   Make those clauses explicit imported inputs rather than new proof targets, including in the plan and the ownership sentence. Preserve the sections and the genuinely new consequences: change of level and its compatibilities, the ℓ-adic sequence, Tate-module consequences, and modifications. This leaves the computations on ℙ¹ and on a DVR unchanged; it gives each underlying theorem one owner.

7. **F07** (P2) The relative long exact sequence cites the wrong supplier section for exact closed pushforward.

   The cited section exists but does not state the input attributed to it. In `packages/TwistedBundlesAndHermitianPencils/design/README.md`, §4.3, lines 618–620 and 636–637, and the supplier contract at line 909, exactness of i_* is attributed to SchemeAndStackFoundations §2.1. In `TauCetiRoadmap/SchemeAndStackFoundations/README.md`, §2.1, lines 4650–4742, the supplied construction is pullback and higher direct images; exactness of inverse image is not exactness of direct image. The exact direct-image theorem is `finite_pushforward_exact` in §2.11, lines 5407–5413, and applies because a closed immersion is finite.

   Add SchemeAndStackFoundations §2.11 to §4.3's needs and point this claim and its supplier contract there. With that input the LES calculation for (ℙ¹,{0,∞}) has cokernel (ℤ/m)²/diag(ℤ/m) ≅ ℤ/m and the stated H² isomorphism, so no change to the relative construction is necessary.

8. **F08** (P2) The projective-space and real-field examples need their positive-index qualifications.

   At index zero the displayed values are false. In `packages/TwistedBundlesAndHermitianPencils/design/README.md`, line 161, Pic(ℙʳ) is asserted to be ℤ without r ≥ 1; at r = 0, ℙ⁰ = Spec k and Pic = 0. Lines 103–105 and 258, and the matching §1.2 test in `design/plan.json`, say that each real μ_{2ⁿ} level is ℤ/2. At n = 0, μ₁ = 0 and H²(ℝ,μ₁) = 0; for n ≥ 1 it is ℤ/2 with zero downward transition. The zero indices are admitted elsewhere, explicitly in §§0.1 and 1.2(b).

   Qualify the projective-space Picard value by r ≥ 1 and the real finite-level value by n ≥ 1. Mention their zero values if the examples are meant to include index zero. The inverse-limit conclusion remains 0 with either indexing convention. The supplier already distinguishes ℙ⁰ from positive-dimensional projective space in `TauCetiRoadmap/AlgebraicModuliForArithmeticGeometryPartII/README.md`, §1.2, lines 221 and 229.

**Summary.** The design needs changes: its identification of scheme Frobenius with geometric Galois Frobenius loses the Tate coefficient action. Further findings concern disconnected root data, a finiteness hypothesis in the wrong degree, false examples, an unfinished supplier addition, duplicated supplier targets and one incorrect supplier citation. There are eight findings, three small corrections and no format notes; both dependency checks pass.

## C01 — Two source pointers name the wrong declarations.

In `packages/TwistedBundlesAndHermitianPencils/design/plan.json`, the §1.1 locator names `toBr_c`, which does not occur in OAI26lib's `KummerCohomology/Kummer.lean`; the declaration is `toBr_c1` (line 94). For the vanishing criterion for c₁ use `c1_zero_iff` (line 82), rather than `toPic_zero_iff` (line 67), which concerns H¹(μ_n) → Pic.

The §2.4 locator points to `RationalBound.lean`, `eigen_lift` (lines 84–100), which lifts a rational class to an integral **relative** eigenclass and is used in §5.1's argument. The surface Brauer eigen-lift is `SurfaceDecomposition.lean`, `surface_lift` (lines 105–130). Cite that as its finite-field special case; retain the design's valid general derivation from §§1.3, 2.2–2.3 for arbitrary algebraically closed k and λ ∈ ℚ_ℓ. These are pointer corrections, not a request to narrow that theorem.

## C02 — The source comparison understates the generality of the source's Kummer results.

`packages/TwistedBundlesAndHermitianPencils/design/README.md`, lines 868–871, groups §§1.2–1.3 with results restricted to algebraic closures of finite fields. OAI26lib's `LimExact.lean`, lines 34 and 58–72, and `Tate.lean`, lines 23, 85 and 157–177, quantify over arbitrary schemes, with invertibility and the stated finite-generation hypothesis; no finite-field base is imposed. Separate those two sections from the finite-field surface statements in that sentence.

## C03 — The proposed later parts should be described as planned consumers.

In `packages/TwistedBundlesAndHermitianPencils/design/README.md`, lines 834–836 and 862–866, and the plan's `consumers`, Parts II–V are assigned ownership as if their roadmaps already existed. No such Part II–V roadmap was present on main, at the available open heads, in the merge order or among the available board packages. Describe them as planned continuations, with the exclusion proof and cochain-gerbe comparison outside this design. This changes no theorem here: §§5.2–5.3 correctly keep Excl as an explicit hypothesis.

## Verified sound

The review read all 18 numbered targets, their API clauses, routes and Checks, the conventions and supplier proposal. There was no preceding review or maintainer note to reconcile. The design is new, not a second copy of a roadmap on main. The general ℓ-adic construction retains every invertible prime, the purity consequence includes the characteristic prime as intended, and exclusion is never asserted unconditionally. No computational algorithm, copied source passage, sorry-defined data or `set_option` occurs in the design. The recursion used to prove existence of an inverse-limit lift is an ordinary mathematical proof, not an algorithmic deliverable.

The following computations cover all 15 seeded targets, the other three targets, the headlines and the passages touched by mathematical findings. Here a,b on ℙ¹×ℙ¹ mean c₁(pr₁*O(1)), c₁(pr₂*O(1)); all unspecified geometric examples are over an algebraically closed field with invertible ℓ. “Pass” records the stated calculation, not blanket certification of a section carrying a finding.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Conventions (iii), root changes | X = Spec ℂ ⊔ Spec ℂ, n = 3 | ratio = (1,2); constant units give only (1,1) and (2,2) | fails | R02: locally constant unit |
| Root existence and exp | Spec ℚ, n = 3; Spec ℝ, n = 2 | μ₃(ℚ) has 1 section versus 3 for the constant sheaf; over ℝ, Pic/2 = 0 and H²(μ₂) → Br[2] is ℤ/2 → ℤ/2, generator to generator | pass | none |
| §0.1, uniform m | elliptic curve; Enriques, ℓ = 2 | E(k)/ℓⁿ = 0; Enriques ω has torsion coordinate 1, 2Pic has coordinate 0, and 2ω = 0 | theorem passes; first Check fails | R03, R05 |
| Layer 0 example | ℙ⁰ and ℙ¹ | Pic(ℙ⁰) = 0, Pic(ℙ¹) = ℤ; asserted unqualified value ℤ | fails at r = 0 | R08 |
| §1.1, exactness and levels | ℙ¹, ℓ = 2, levels 1 and 2 | sequence 0 → ℤ/4 → ℤ/4 → 0; inclusion sends 1 mod 2 to 2 mod 4, power map sends 1 mod 4 to 1 mod 2 | pass; theorem imported | R06 |
| §1.1, torsion versus quotient | Spec ℚ₃, n = 2; n = 1 | (ℚ/ℤ)[2] = ℤ/2 but (ℚ/ℤ)/2 = 0; at n = 1 all three Kummer terms are 0 | pass | none |
| §1.2, limit and strictness | ℙ¹, ℓ = 2, m = 0,1,2 | lim Pic/2ⁿ = ℤ₂ = H²; κ target = 0; kernels of reductions are respectively ℤ₂, 2ℤ₂, 4ℤ₂ = 2ᵐH² | pass | none |
| §1.2, real levels | Spec ℝ, ℓ = 2, n = 0,1,2 | levels 0, ℤ/2, ℤ/2; transition from 2 to 1 is 0; limit and T₂Br are both 0 | limit passes; “every level” fails | R08 |
| §1.2, finiteness condition | Spec ℂ(t), i = 1 | valuation of t−a at t=b is δ_ab; arbitrarily large identity matrices occur, so rank is unbounded, whereas a finite ℤ_ℓ-module has bounded rank | pass as negative control | none |
| §1.3, saturation and rank | Enriques ℓ = 2; E×E′ with Hom = 0 | Enriques T₂Br = 0 and S = H² including its order-2 class; product b₂ = 6, ρ = 2, quotient rank = 6−2 = 4 | pass | none |
| §1.3, infinite disjoint union | ⊔ℕ ℙ¹ | limit = ∏ℕℤ_ℓ; r-term span expressions have coordinate subgroup of ℤ-rank ≤ r, while a sequence of ℚ-linearly independent coordinates has infinite rank | pass as negative control | none |
| §2.1, degree and components | ℙ¹; ℙ¹⊔ℙ¹; pointless real conic | trace c₁(O(1)) = 1; class (1,−1) ≠ 0 has summed degree 0; conic degree image = 2ℤ, so 1 is missing | pass | imported G_m vanishing in R06 |
| §2.2, detection | ℙ¹×ℙ¹; Enriques integral class | two fibre degree maps send ua+vb to (u,v), giving zero iff u=v=0; Enriques ω has nonzero integral class but each degree = 0 and rational class = 0 | pass | none |
| §2.3, trace and complement | ℙ²; ℙ¹×ℙ¹; constant curve map | line square = 1; matrix [[0,1],[1,0]] has determinant −1; (a−b)·(a+b)=0, (a−b)·a=−1; constant pullback and pushforward one-cycle both 0 | pass | none |
| §2.4, eigen-lift | ℙ²; A=E×E′, Hom=0, f=[2] and f=[0] | ℙ²: W=V=0; A: dim W=4=dim V; [2]* eigenvalues on H¹,H² are 2,4, so κ(4y)=4κ(y); [0]* gives 0 on both | pass | C01 fixes locator |
| §3.1, generic injection | X=Spec K; non-flat Spec ℂ → ℙ¹_ℝ | generic restriction is id; the latter map sends the nonzero Br(ℝ) class 1 to 0, whereas its pullback to a real point is 1 | pass with flatness; imported core | R06 |
| §3.2, modification | dense open of regular integral Y; Spec ℂ → Spec ℝ | kernel of generic restriction = 0, hence kernel of restriction to the open = 0; field extension sends ℤ/2 to 0 and has no birational open | pass | none |
| §4.1, scheme maps | 𝔸¹; dual numbers in char p | Fₙ*: T↦T^{pⁿ}, c↦c; νₙ*: T↦T, c↦c^{pⁿ}; composite powers both; absolute Frobenius sends ε to 0 for p≥2 | pass, including nonreduced scheme | none |
| §4.1, model germ | split two-point model versus Spec 𝔽_{p²} model | F₁ permutation matrices I versus [[0,1],[1,0]]; both F₂ matrices I | pass | none |
| §4.1, twisted comparison | ℙ¹/𝔽₂, H²(μ₃), n=1 | natural F₁* on generator = 2; geometric Galois action = 1; ν₁* = 1; composite = 2 | fails identification, passes composite law | R01 |
| §4.2, strong property | empty scheme, point, curve, rational surfaces; n=0 | all listed Tate modules = 0, fixed submodules = 0; for an abstract nonzero fixed vector at n=0, ν₀*x=x holds for every x | pass | none |
| §4.3, relative classes | (ℙ¹,{0,∞}), (ℙ¹,{0}), (X,X), (X,∅) | H¹ = coker(diag)=ℤ/m versus coker(id)=0; H²→H²(ℙ¹) is iso; full pair groups=0; empty-boundary π=id | pass | R07 corrects supplier |
| §4.3, degree of finiteness | (Spec ℂ(t),∅), ℓ=2 | H²(μ₂)=0 finite; H¹(ℤ₂(1)) has unbounded rank | fails as written for all i | R04 |
| §4.4, quantifiers and units | ℙ²,Z=∅; Z=X; t=0; root unit u | restriction of a·hyperplane to a line = a, so curve-zero subgroup=0 and B=1; full pair=0; μ₁-level=0 with b=1; ord(uβ)=ord(β) since gcd(u,ℓ)=1 | pass | none |
| §4.4, false bound variants | torsion coordinate of order 2ᵗ | orders 1,2,4,8,… have no common B; B(t)=2ᵗ always kills; b=0 always kills | pass as negative controls | none |
| §4.5, exclusion interface | integral smooth surface versus point or disconnected surface | dimension tests give 2=2 versus 0≠2; disconnected example fails integrality; n-dependent B still precedes every t | definition has intended domain; no existence asserted | C03 clarifies future consumer |
| §5.1, bound to strong | ℙ¹×ℙ¹,Z=∅; weight step p=2,n=1 and n=0 | B=1 and T_ℓ=0; 2≠√2 gives invertible eigenvalue difference, whereas at n=0 both numbers are 1; b_t≤B implies B!β_t=0 at every coordinate | pass after R01's convention correction | none beyond R01 |
| §5.2, components | ∅, point⊔curve⊔ℙ² | component Tate ranks 0,0,0; product rank 0; on a general surface component ker(T_ℓg*)=0, so preimage of 0=0 | pass, conditional on Excl | none |
| §5.3, descent and coefficients | non-split quadric over 𝔽_q, including ℓ=2; two points | action (a,b)↦(b,a); invariants ℚ_ℓ(a+b); norm of a is a+b; averaging divides by 2∈ℚ₂ˣ; two-point H²=0 | pass, conditional as stated | none |
| Proposed group-scheme addition | 𝔾_a char p; constant ℤ/2; μ_p with n prime to p; 𝔾_m | [p] image on 𝔾_a={0}; [2] image on ℤ/2={0}; [n] on μ_p is an automorphism; [p] on 𝔾_m is surjective with derivative 0, while invertible n has derivative n≠0 | proposed theorem and controls pass | R05 supplies the actual unit |

**Source verification.** All three manifest works were read legally. The additional formal-library files were fetched under the existing OAI26lib key at commit 25d68c0; the author's manifest entries remain unchanged. No target is labelled unverified in the design. The manifest's distinction between the arXiv Kleiman version read and its unread book edition was respected. Formal-source line numbers below refer to the named file's extraction, not a printed page.

| target | source locator opened | hypotheses and support |
|---|---|---|
| 0.1 | KLE05 Remark 5.25, printed p.51, lines 2417–2420; Theorem 6.3, printed pp.52–53, lines 2498–2515 | Normal integral projective is required for the abelian-variety remark; Theorem 6.3 assumes projective. The README acknowledges that range. Its proper-scheme extension uses the resolved moduli §§2.1,2.5 and the missing addition R05. |
| 1.1 | OAI26lib KummerCohomology/Kummer.lean, lines 67–101 | Arbitrary schemes with Good n X (invertibility); c₁ kernel and Brauer kernel appear at lines 82,89. Correct the two names in C01. |
| 1.2 | OAI26lib LimExact.lean, `exact_toUTower`, `toUTower_lim_surjective`, `strict`, `finite_Z_of_level`, lines 52–72; Strict.lean `Strict.extension`, lines 38–67 | General scheme and invertible prime; finite-level finiteness is explicit for finite generation. The README's inverse-limit argument supplies exactness and strictness without properness. |
| 1.3 | OAI26lib Tate.lean `toBrZ_surjective`, `mem_spanZ`, `saturated`, lines 85,157–177 | Finite generation is in scope exactly for the kernel/span and saturation assertions. |
| 2.1 | OAI26lib CurveDetection.lean `curve_Q`, `curve_inj`, lines 25–47 | Algebraically closed field, smooth projective connected dimension-one scheme, invertible prime; Curves is a source interface, discharged here through named curve suppliers. |
| 2.2 | OAI26lib CurveDetection.lean `separate`, lines 58–81 | This is an abstract finite-dimensional separation lemma, not by itself the proper-scheme theorem. The design supplies the finite numerical lattice and degree functionals from moduli §§0.4,1.1,1.2; its argument works in the wider claimed setting. |
| 2.3 | OAI26lib SurfaceDecomposition.lean `obstruction`, `orthogonal`, lines 74–100; OAI26TCD Lemma 3.1 proof, p.18, lines 943–955 | Formal orthogonality has integral smooth projective surface hypotheses. The README proves the componentwise and all-dimensional trace clauses using duality and proper cycle pushforward; its nondegeneracy argument uses curve detection rather than copying the manuscript's Hodge-index route. |
| 2.4 | OAI26lib RationalBound.lean `eigen_lift`, lines 84–100; SurfaceDecomposition.lean `surface_lift`, lines 105–130 | First locator is the wrong lift (C01). The latter gives the finite-field surface eigen-lift. General λ and arbitrary algebraically closed k follow from the design's complement and uniqueness argument. |
| 3.1 | OAI26lib FinitelyGeneratedFields/Generic.lean `Generic`, lines 21–35 | Only prime-to-characteristic torsion on smooth irreducible schemes over an algebraically closed field. README correctly labels it a special case and supplies the general regular theorem from Purity §§7.4,7.9. |
| 3.2 | OAI26lib Birational.lean `br_birational`, lines 25–38 | Smooth integral finite-type target over algebraically closed k and ℓ invertible. The stronger regular-target/all-primes version follows from the explicitly cited generic restriction factorization. |
| 4.1 | OAI26lib EffectivePlaces/FrobeniusGerm.lean `highFrob`, `highFrob_absPower`, `highFrob_isFrob`, lines 90–109,147–151; Strong.lean `motion`, `motion_comm`, lines 30–43 | The eventual model and commuting statements have the finite-field algebraicity assumption. The code separates absolute, k-linear and semilinear maps, consistent with the distinction required by R01. |
| 4.2 | OAI26lib Strong.lean `StrongTate`, `.detect`, `.of_injective`, lines 47–72 | Eventual fixed-vector vanishing, finite joint detection and injective pullback match the design. |
| 4.3 | OAI26lib SurfaceTate/CurveZero.lean `pair`, lines 32–36 | This defines a closed **set** boundary; it supports the pair carrier, not alone the whole relative-cohomology API. That API is derived from the supplied open–closed exact sequence; R04 and R07 correct two clauses. |
| 4.4 | OAI26lib Exclusion.lean `absBr`, `Bound`, lines 29–37; CurveZero.lean `CurveZero`, lines 26–30 | B is before t, the root datum and v; 0<b≤B; root datum originates on Spec k. All these quantifiers agree. |
| 4.5 | OAI26lib Exclusion.lean `Exclusion`, lines 40–51 | Smooth projective integral surface Y, integral smooth projective X, birational open, closed smooth integral curve, invertible ℓ and sufficiently divisible n agree. Projectivity of D follows from its closed immersion. |
| 5.1 | OAI26lib SurfaceStrongProof.lean `strong_of_bound`, lines 64–119 | Source assumes integral X and integral dimension-one D. The design's wider smooth boundary of dimension ≤1 is justified componentwise: H² of point components=0 and H¹ of curve components has weight one. Its integral correction and factorial annihilator reproduce the needed implication independently. |
| 5.2 | OAI26lib SurfaceStrong.lean `SurfaceStrong`, lines 22–26; SurfaceStrongProof.lean `surface_piece`, lines 122–154 | Explicit Exclusion and generic-injectivity interfaces precede the proof; the final instance handles all components and dimensions ≤2. These are supplied or explicit hypotheses here, not imported as axioms. |
| 5.3 | OAI26TCD Lemma 3.1 proof, printed p.18, lines 934–937 | The norm/division argument supports descent of an invariant divisor combination. The strong-to-kernel implication is proved locally by §§1.3,4.2. The manuscript's full Lemma 3.1 additionally changes primes; this design does not use or promise that step. |

OAI26TCD Definitions 3.2–3.3 on printed p.19 and Theorem 3.11 on printed p.21 were also read. They concern banded gerbes, pointings and the geometric transition-matrix input; the ownership discussion does not claim that they already prove Excl. No locator was certified from a page marker alone.

**Pinned library audit.** The actual manifest revisions are Mathlib `9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52` and Tau Ceti `f98bd9c3c208db35fc8f57a4d28b8c152fb83008`, matching the plan. The declarations opened were:

| declaration | file and line at the pin | what it supplies / excludes |
|---|---|---|
| `CategoryTheory.Sheaf.H` | `Mathlib/CategoryTheory/Sites/SheafCohomology/Basic.lean:60` | Ext from the constant integer sheaf, degree in ℕ; not an already constructed ℓ-adic Kummer tower |
| `AlgebraicGeometry.Scheme.smallEtaleTopology` | `Mathlib/AlgebraicGeometry/Sites/Etale.lean:51` | Small étale topology on X.Etale |
| `Padic`, `PadicInt` | `Mathlib/NumberTheory/Padics/PadicNumbers.lean:545`; `Mathlib/NumberTheory/Padics/PadicIntegers.lean:71` | ℚ_p and its norm≤1 subring, with prime instance |
| `Ideal.iInf_pow_smul_eq_bot_of_isLocalRing` | `Mathlib/RingTheory/Filtration.lean:424` | Noetherian local ring, finite module and proper ideal; applies to the quotient by S in §1.3 |
| `AlgebraicGeometry.Smooth`, `AlgebraicGeometry.Flat` | `Mathlib/AlgebraicGeometry/Morphisms/Smooth.lean:58`; `Mathlib/AlgebraicGeometry/Morphisms/Flat.lean:42` | Affine-local ring-map conditions; neither asserts projectivity |
| `AlgebraicGeometry.IsIntegral`, `AlgebraicGeometry.IsNoetherian` | `Mathlib/AlgebraicGeometry/Properties.lean:240`; `Mathlib/AlgebraicGeometry/Noetherian.lean:276` | Integral includes nonemptiness; Noetherian includes compactness and local Noetherianity |
| `IsRegularLocalRing`, `AlgebraicGeometry.IsClosedImmersion` | `Mathlib/RingTheory/RegularLocalRing/Defs.lean:52`; `Mathlib/AlgebraicGeometry/Morphisms/ClosedImmersion.lean:42` | Regular-local includes local and Noetherian; closed immersion includes closed embedding and stalk surjectivity |
| `AlgebraicGeometry.Scheme.GmEtale`, `.muEtale` | `TauCeti/AlgebraicGeometry/Sites/Etale/MultiplicativeGroup.lean:57`, line 62 | Native additive-valued units and roots-of-unity sheaves; `muToGmEtale` at line 93 is the inclusion |
| `TauCeti.AlgebraicGeometry.LineBundleClass` | `TauCeti/AlgebraicGeometry/LineBundle/Class.lean:50` | Skeleton of invertible sheaves, not a numerical quotient |
| `TauCeti.AlgebraicGeometry.IsProjective` | `TauCeti/AlgebraicGeometry/Morphisms/Projective.lean:37` | Closed immersion into the projective bundle of a finite-type quasicoherent sheaf |
| `TauCeti.TateModule` | `TauCeti/Algebra/Module/Torsion/TateModule.lean:137` | Compatible torsion families; `.map_injective_of_injective` line 266 and `.instIsTorsionFreePadicInt` line 824 supply the precise facts used |
| `CategoryTheory.Sheaf.H.pullback` | `TauCeti/CategoryTheory/Sites/SheafCohomology/Pullback.lean:111` | Exact additive functor **and** constant-sheaf comparison; the scheme-site supplier provides these, so a bare functor alone is not being assumed enough |
| `AlgebraicGeometry.Scheme.frobenius`, `.frobenius_naturality` | `TauCeti/AlgebraicGeometry/Frobenius/Basic.lean:107`, line 179 | Absolute scheme map and its naturality, not its cohomological Galois comparison |

Object searches in both pins and the roadmap texts separated finite étale Kummer covers and field Galois Kummer theory from this scheme H² inverse-limit construction. The general Tate module and generic cohomology infrastructure are imported correctly. The explicit repeated scheme-level targets are R06. The broader curve-detection statement differs from the finite-field surface comparison of `TauCetiRoadmap/WeilConjectures/README.md`, §7.12, lines 1629–1645; the design already identifies that special case in its Check.

**Supplier audit.** Every row below was resolved on main, rather than against a revision's unpublished numbering. In the `found` column, `Name:line` abbreviates the repository file `TauCetiRoadmap/Name/README.md` and the indicated line. Repeated mentions in a Dependencies paragraph or supplier list use the same resolution. The proposal's own inputs are included separately.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | AlgebraicModuliForArithmeticGeometryPartII §0.1 | AlgebraicModuliForArithmeticGeometryPartII:35 | yes | Degree and finite-pullback formula. |
| 0.1 | AlgebraicModuliForArithmeticGeometryPartII §0.4 | AlgebraicModuliForArithmeticGeometryPartII:92 | yes | Numerical triviality via normalization; smooth curves over perfect k. |
| 0.1 | AlgebraicModuliForArithmeticGeometryPartII §1.1 | AlgebraicModuliForArithmeticGeometryPartII:186 | yes | Numerical quotient of Pic. |
| 0.1 | AlgebraicModuliForArithmeticGeometryPartII §2.1 | AlgebraicModuliForArithmeticGeometryPartII:389 | yes | Proper-field Picard representability, without reducedness. |
| 0.1 | AlgebraicModuliForArithmeticGeometryPartII §2.4 | AlgebraicModuliForArithmeticGeometryPartII:442 | yes | Brauer obstruction; vanishes over algebraically closed k. |
| 0.1 | AlgebraicModuliForArithmeticGeometryPartII §2.5 | AlgebraicModuliForArithmeticGeometryPartII:455 | yes | Pic^τ finite type and numerical-triviality criterion. |
| 0.1 | GroupSchemesOverABase §4.6 | GroupSchemesOverABase:709 | yes | Geometrically connected finite-type identity component. |
| 0.1 | SchemeAndStackFoundations §2.11 | SchemeAndStackFoundations:5389 | yes | Hilbert 90 and invertible Kummer; also finite pushforward exactness. |
| 0.1 | EtaleCohomologyFoundations §0.9 | EtaleCohomologyFoundations:1832 | yes | Kummer c₁ normalization; qcqs range covers proper schemes. |
| 1.1 | SchemeAndStackFoundations §2.1 | SchemeAndStackFoundations:4650 | yes | Cohomology pullback and connecting-map naturality. |
| 1.1 | SchemeAndStackFoundations §2.11 | SchemeAndStackFoundations:5389 | yes | Hilbert 90 and invertible Kummer; also finite pushforward exactness. |
| 1.1 | SchemeAndStackFoundations §2.22 | SchemeAndStackFoundations:6227 | yes | Br′, pullback and the finite Kummer sequence. |
| 1.1 | EtaleCohomologyFoundations §0.9 | EtaleCohomologyFoundations:1832 | yes | Kummer c₁ normalization; qcqs range covers proper schemes. |
| 1.1 | EtaleCohomologyFoundations §F.0.3 | EtaleCohomologyFoundations:375 | yes | Finite twists, pullback and coefficient reductions. |
| 1.2 | EtaleCohomologyFoundations §F.3 | EtaleCohomologyFoundations:1059 | yes | Proper constructible finite-coefficient finiteness. |
| 2.1 | EtaleCohomologyFoundations §0.11 | EtaleCohomologyFoundations:1899 | yes | Trace and smooth proper curve duality. |
| 2.1 | EtaleCohomologyFoundations §F.0.3 | EtaleCohomologyFoundations:375 | yes | Finite twists, pullback and coefficient reductions. |
| 2.1 | EtaleDualityAndPerverseSheaves §1.3 | EtaleDualityAndPerverseSheaves:1073 | yes | Cycle classes, proper pushforward and trace-degree normalization. |
| 2.1 | SchemeAndStackFoundations §2.16 | SchemeAndStackFoundations:5625 | yes | Smooth curve G_m cohomology. |
| 2.1 | AlgebraicModuliForArithmeticGeometryPartII §0.1 | AlgebraicModuliForArithmeticGeometryPartII:35 | yes | Degree and finite-pullback formula. |
| 2.2 | AlgebraicModuliForArithmeticGeometryPartII §0.4 | AlgebraicModuliForArithmeticGeometryPartII:92 | yes | Numerical triviality via normalization; smooth curves over perfect k. |
| 2.2 | AlgebraicModuliForArithmeticGeometryPartII §1.1 | AlgebraicModuliForArithmeticGeometryPartII:186 | yes | Numerical quotient of Pic. |
| 2.2 | AlgebraicModuliForArithmeticGeometryPartII §1.2 | AlgebraicModuliForArithmeticGeometryPartII:217 | yes | Finite free numerical lattice for every proper scheme over a field. |
| 2.3 | EtaleCohomologyFoundations §0.11 | EtaleCohomologyFoundations:1899 | yes | Trace and smooth proper curve duality. |
| 2.3 | EtaleCohomologyFoundations §F.3 | EtaleCohomologyFoundations:1059 | yes | Proper constructible finite-coefficient finiteness. |
| 2.3 | EtaleCohomologyFoundations §F.6 | EtaleCohomologyFoundations:2004 | yes | Smooth purity, Gysin and projection formulas. |
| 2.3 | EtaleDualityAndPerverseSheaves §1.3 | EtaleDualityAndPerverseSheaves:1073 | yes | Cycle classes, proper pushforward and trace-degree normalization. |
| 2.3 | SchemeAndStackFoundations §5.1 | SchemeAndStackFoundations:9154 | yes | Divisor/Chow/Picard comparison; componentwise for smooth X. |
| 2.3 | AlgebraicModuliForArithmeticGeometryPartII §0.4 | AlgebraicModuliForArithmeticGeometryPartII:92 | yes | Numerical triviality via normalization; smooth curves over perfect k. |
| 2.4 | EtaleCohomologyFoundations §F.3 | EtaleCohomologyFoundations:1059 | yes | Proper constructible finite-coefficient finiteness. |
| 3.1 | PurityForFlatCohomology §7.4 | PurityForFlatCohomology:2441 | yes | Regular strict henselizations are factorial. |
| 3.1 | PurityForFlatCohomology §7.9 | PurityForFlatCohomology:2608 | yes | General torsion and generic injection; imported core in R06. |
| 3.1 | SchemeAndStackFoundations §2.22 | SchemeAndStackFoundations:6227 | yes | Br′, pullback and the finite Kummer sequence. |
| 4.1 | SchemeAndStackFoundations §0.9 | SchemeAndStackFoundations:767 | yes | Finite-presentation models and maps descend. |
| 4.1 | SchemeAndStackFoundations §0.29 | SchemeAndStackFoundations:2458 | yes | Absolute and base-changed Frobenius maps. |
| 4.1 | EtaleCohomologyFoundations §F.0.4 | EtaleCohomologyFoundations:423 | yes | Topological invariance, including Frobenius and nilpotents. |
| 4.1 | EtaleCohomologyFoundations §F.10.2 | EtaleCohomologyFoundations:1398 | not with the stated identification | The coefficient map matters; q versus 1 on twisted ℙ¹ (R01). |
| 4.3 | EtaleCohomologyFoundations §0.7 | EtaleCohomologyFoundations:724 | yes | Exact j_! and open–closed sequence, arbitrary schemes. |
| 4.3 | EtaleCohomologyFoundations §F.3 | EtaleCohomologyFoundations:1059 | yes | Proper constructible finite-coefficient finiteness. |
| 4.3 | SchemeAndStackFoundations §2.1 | SchemeAndStackFoundations:4650 | partly | Pullback yes; exact i_* is §2.11, not this section (R07). |
| 5.1 | DeligneWeightsAndPurity §0.12 | DeligneWeightsAndPurity:274 | yes | Weights preserved under finite extension. |
| 5.1 | DeligneWeightsAndPurity §1.7 | DeligneWeightsAndPurity:532 | yes | Untwisted curve H¹ is pure of weight one. |
| 5.1 | EtaleCohomologyFoundations §F.3 | EtaleCohomologyFoundations:1059 | yes | Proper constructible finite-coefficient finiteness. |
| 5.1 | EtaleCohomologyFoundations §F.10.2 | EtaleCohomologyFoundations:1398 | yes | Coefficient-aware Frobenius comparison; see R01. |
| 5.3 | MotivesAndAlgebraicCycles §2.7 | MotivesAndAlgebraicCycles:482 | yes | Étale realization with Galois action and Tate coefficient. |
| 5.3 | MotivesAndAlgebraicCycles §7.2 | MotivesAndAlgebraicCycles:1449 | yes | Tate predicate and distinct strong Tate predicate. |
| 5.3 | AlgebraicModuliForArithmeticGeometryPartII §2.8 | AlgebraicModuliForArithmeticGeometryPartII:523 | yes | Norm after finite field extension. |
| 5.3 | SchemeAndStackFoundations §2.11 | SchemeAndStackFoundations:5389 | yes | Hilbert 90 and invertible Kummer; also finite pushforward exactness. |
| 5.3 | SchemeAndStackFoundations §2.15 | SchemeAndStackFoundations:5597 | yes | Cohomology of scheme limits. |
| 5.3 | SchemeAndStackFoundations §3.5 | SchemeAndStackFoundations:7078 | yes | Finite locally free norm with base change. |
| 5.3 | SchemeAndStackFoundations §5.1 | SchemeAndStackFoundations:9154 | yes | Divisor/Chow/Picard comparison; componentwise for smooth X. |
| 5.3 | EtaleCohomologyFoundations §F.3 | EtaleCohomologyFoundations:1059 | yes | Proper constructible finite-coefficient finiteness. |
| 5.3 | EtaleCohomologyFoundations §F.4.2 | EtaleCohomologyFoundations:1470 | yes | Derived limit with Milnor term; finite adjacent levels make lim¹ vanish. |
| 5.3 | EtaleDualityAndPerverseSheaves §1.3 | EtaleDualityAndPerverseSheaves:1073 | yes | Cycle classes, proper pushforward and trace-degree normalization. |
| 0.1 / supplier proposal | GroupSchemesOverABase §4.1 | GroupSchemesOverABase:567 | yes | Finite-type quotient by closed subgroup. |
| supplier proposal | GroupSchemesOverABase §4.5 | GroupSchemesOverABase:633 | yes | Smooth reduced subgroup over perfect field and quasi-compact mono closed. |
| supplier proposal | GroupSchemesOverABase §4.6 | GroupSchemesOverABase:709 | yes | Geometrically connected finite-type identity component. |
| 0.1 Check | AlgebraicModuliForArithmeticGeometryPartII §2.12 | AlgebraicModuliForArithmeticGeometryPartII:594 | yes | Torsion, not divisibility: R03. |
| 2.2 Check | WeilConjectures §7.12 | WeilConjectures:1629 | yes | Finite-field numerical divisor injection, a special case. |
| 4.2 distinction | MotivesAndAlgebraicCycles §7.2 | MotivesAndAlgebraicCycles:1449 | yes | Tate predicate and distinct strong Tate predicate. |
| 0.1 | GroupSchemesOverABase Layer 4, with its addition | Layer ends at §4.9, line 806; no addition unit | no owned section | R05. |

The dependency check output was:

```text
candidate: TwistedBundlesAndHermitianPencils is not in the merge order yet; checked as if placed after RealizationAndSimpleMindedCollections (the intake inserts it when its design is accepted)
depcheck: 60 roadmaps, 218 edges, 0 problem(s)
```

The section check output was:

```text
sections: 0 finding(s) against ef656da7170b (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Neither output has an UPWARD, CYCLE, UNRESOLVED or HELD defect. All eighteen numbered sections carry needs lines. Their dependency chain forces finite Kummer before its limit, numerical vanishing and the limit before curve detection, curve detection before the complement, and the complement, relative bound and purity before the final deductions. The layer organization is mathematical and independent of a source's expository chapter order. Passing the mechanical checks does not resolve R05 or R07: a layer name can resolve without supplying the specific theorem.

**Overlap and downstream interfaces.** Main and the available open revisions retain the cited ids inspected here. No conflicting second head changes this design, no cited id drop was found, and the design does not depend on a section available only in an open revision. The closest open scopes read were MinimalModelProgramDictionary (#6482), AlgebraicModuliForArithmeticGeometryPartII (#3027), DonaldsonThomasTheoryDictionary (#6898), and EtaleDualityAndPerverseSheaves (#6792 and #4629). Their scope passages are respectively `TauCetiRoadmap/MinimalModelProgramDictionary/README.md:2235`, `TauCetiRoadmap/AlgebraicModuliForArithmeticGeometryPartII/README.md:1567`, `TauCetiRoadmap/DonaldsonThomasTheoryDictionary/README.md:2347`, and `TauCetiRoadmap/EtaleDualityAndPerverseSheaves/README.md:7737` and line 7653 at those heads. Numerical Picard groups and cycle-class operations remain the named suppliers' objects. The minimal-model and Donaldson–Thomas dictionaries do not own this Kummer–Brauer reduction. Main's DynamicalDegreesOfRationalMaps, scope at line 697, owns degree growth and intersection inequalities, not this cohomological complement. Main's PurityForFlatCohomology owns the repeated generic injection in R06.

Overlap check: read MinimalModelProgramDictionary, AlgebraicModuliForArithmeticGeometryPartII (main and #3027), DonaldsonThomasTheoryDictionary, EtaleDualityAndPerverseSheaves (main, #6792 and #4629), PurityForFlatCohomology and DynamicalDegreesOfRationalMaps; Pic^τ/Num are owned by AlgebraicModuliForArithmeticGeometryPartII, proper cycle classes by EtaleDualityAndPerverseSheaves, generic Brauer injection by PurityForFlatCohomology, and scheme finite Kummer exactness by SchemeAndStackFoundations; the ℓ-adic complement and conditional surface reduction are this design's additional objects.

The README's four headline bullets specify (1) ℓ-adic Kummer exactness and its saturated kernel; (2) numerical detection and the surface eigen-lift; (3) the relative bound implying strongness; and (4) strongness implying divisor Tate, with the Excl consequence in dimension ≤2. For downstream use I expanded the latter three composites, from the overview and §§2.2–2.4,5.1–5.3, into the following clauses.

Downstream use: numerical detection and surface eigen-lift, 6 clauses: proper algebraically closed X and invertible ℓ → Conventions (ii), §2.2; Num and finite rank → AlgebraicModuliForArithmeticGeometryPartII §§1.1–1.2; factorization of c₁ → §0.1, subject to R05; injectivity → §2.2; surface complement and κ isomorphism → §§1.3,2.3–2.4; arbitrary endomorphism and eigenvalue λ → §2.4(c) and naturality §1.2(d).

Downstream use: bound implies strongness, 8 clauses: finite-field algebraic closure and positive sufficiently divisible n → §4.1 conventions; smooth projective pure surface → Conventions (ii); smooth closed boundary of dimension ≤1 → §§4.3,5.1; relative coefficients and absolute map π → §4.3 and EtaleCohomologyFoundations §0.7, with R07; curve-zero eigenclasses → §4.4; one B before all exponents and root data → §4.4; curve-zero lift and integral correction → §§2.4,4.3,5.1 with the degree correction R04; strong conclusion → §§4.2,5.1 with the coefficient correction R01.

Downstream use: divisor Tate from strongness, including Excl consequence, 7 clauses: finite F, smooth projective X₀, ℓ≠char F → §5.3; geometric ℚ_ℓ(1) realization with Gal(F̄/F) action → MotivesAndAlgebraicCycles §2.7 and EtaleCohomologyFoundations §F.4.2; fixed classes map to zero in V_ℓ → §§4.1–4.2,5.3(a), after R01; kernel equals divisor span → §§1.2–1.3; descent of finitely many bundles → SchemeAndStackFoundations §§2.11,2.15; norm and division by positive extension degree → AlgebraicModuliForArithmeticGeometryPartII §2.8 and SchemeAndStackFoundations §3.5; cycle-class target and conditional dimension≤2 case → MotivesAndAlgebraicCycles §7.2, SchemeAndStackFoundations §5.1, EtaleDualityAndPerverseSheaves §1.3 and §§4.5,5.2.

No new unowned mathematical clause was found in these composites beyond the supplier addition and corrections identified above. Excl is an intentionally explicit premise, not a silently assumed theorem. The bounds permit dependence on n, but never on t, exactly as the later implication needs.

**Lean-stage checks.** This is a design containing README, plan and manifest; it has no `Suggested.lean` to elaborate or probe. Elaboration: **not available (this lane does not elaborate; say so in the report)**. No elaboration, `#check @name` run or one-tactic proof probe was claimed. Padding, imports, declaration/docstring matching and implementation-level headline coverage therefore have zero declarations to examine in this round, rather than a passing package acceptance. Native sheaves, Picard classes, cohomology and Tate modules were read above; the package stage must state the statable headline forms using those carriers and identify any missing construction precisely. The design's backticked names refer to the libraries or identified suppliers; the plan's proposed names are not claimed to be present declarations.

**Wording, arrangement and scope.** The 18 target/source comparisons above and five additional prose comparisons were made: §0.1's Picard route against KLE05, §3.1's Generic comparison against Generic.lean, §4.1's chosen-motion paragraph against Strong.lean, §4.5's definition against Exclusion.lean, and the scope paragraph about the norm/decomposition against OAI26TCD Lemma 3.1. No copied non-mathematical passage or clause-by-clause rewritten proof plan was found. The formulae and standard names are the mathematical statements themselves. There is no reused table, figure, exercise list or external Lean declaration in this design.

The plan has 18 target locators: 16 OAI26lib, one KLE05 and one OAI26TCD. OAI26lib is a formal collection without a printed table of contents; its cited module headings and import dependencies were read in the fifteen source files used here. The README groups several modules into Kummer exactness and surface detection, while separating the numerical prerequisite and the generic-point consequence. It does not reproduce a source section sequence. OAI26TCD's actual contents, printed p.7, put matrix-rank testing before transition matrices, twisted bundles, crosses and the geometric construction; none corresponds one-to-one to these six layers. KLE05's contents likewise do not supply this ordering.

Source independence: 23 passages compared with 3 sources; no copied prose found; largest share OAI26lib, 16 of 18 target locators; its module organization and dependencies, OAI26TCD's printed contents and KLE05's contents were compared: the roadmap has an independent, dependency-driven organization.

Research link: The conditional surface reduction and divisor cycle-map conclusion are part of the arithmetic geometry developed in OpenAI (2026), OAI26TCD Lemma 3.1 and OAI26lib SurfaceStrongProof.lean. Kleiman (2005), Theorem 6.3, supplies the numerical Picard background. This connection rests on the source texts and the README's stated targets.

Scope: in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions,” covers the OpenAI mathematical collection's non-refereed status and research fit here. OAI26lib and OAI26TCD carry the Kummer, surface-lift and conditional Tate targets. The field is algebraic/arithmetic geometry; native scheme, cohomology, Picard and Tate-module carriers provide the formal starting point. The OpenAI sources are author-hosted, not refereed journal publications.

## Not verifiable

- Lean elaboration and the one-tactic probe are unavailable in this design lane; there is no acceptance-test file. This report does not certify a future Lean encoding or the external formal collection's build.
- The published book edition of KLE05 was not read. All locators checked here explicitly refer to arXiv math/0504020v1; its printed pages and numbering were readable. No claim is made about the book chapter's pagination.
- The public identity of the design's author is not supplied, so author-to-source-owner identity comparison cannot be completed. The named source authors are OpenAI and Steven L. Kleiman.
- Future Parts II–V have no inspectable roadmap text in the available repositories. Their prospective proofs are not certified; they are not prerequisites of the conditional theorems reviewed here.

No requested source text remains unread for lack of legal access. No automatic-check finding was set aside as a false positive.

## Source issues

- none

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "codex", "head": "2e74ac29009d81516c5a9ad68b86d14381b7e636", "job": "REV-DESIGN-TwistedBundlesAndHermitianPencils", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-4"} -->
