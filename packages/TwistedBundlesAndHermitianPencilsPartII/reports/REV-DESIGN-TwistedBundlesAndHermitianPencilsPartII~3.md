<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41841#issuecomment-7930654704 -->
Review (codex) of bce835e

Verdict: needs_changes

**Source independence:** 16 selected statement, definition and route passages compared with 4 sources; no copied prose established. OAI26lib has the largest share, all 10 target Locator blocks. Its source module organization and OAI26TCD §8 were compared with the layers: the cover→sheet→positioning, cover→family→pencil, and parametrisation→Chern→lattice dependencies explain the organization. A complete independent comparison with the manuscript's contents and every auxiliary locator was not completed.

**Research link:** OpenAI (2026), OAI26TCD §8 and its main theorem, connects the positioning, pencil and Hermitian endpoint to divisor classes over finite fields and function-field BSD. The README describes precisely this supply chain; the geometric results here do not establish the ultimate conjectures by themselves.

**Scope:** in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions”, covers the OpenAI formal collection carrying these positioning, pencil and endpoint statements. These are algebraic geometry, on native scheme and line-bundle foundations, and serve the Tate and function-field BSD programme. The source is non-refereed; the decision covers that fact, not correctness of its proofs.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

1. **F01** (P2) The blow-up charts are étale over affine space, not necessarily affine spaces.

   The route promises an identification stronger than the local model supplies. In `packages/TwistedBundlesAndHermitianPencilsPartII/design/README.md`, the proposed SchemeAndStackFoundations §4.27 says, at line 1243, “The charts of X′ are affine spaces over k”. The preceding argument establishes only that the charts are étale over the charts of the blow-up of affine space. The cited pinned theorem `TauCeti.AlgebraicGeometry.etale_coordinateBlowupChartMap`, in `TauCeti/AlgebraicGeometry/Blowup/EtaleCoordinates.lean`, line 113, concludes `Etale`, not an isomorphism.

   For a direct counterexample, take k algebraically closed, X = Spec k[t,t⁻¹], I = (t−1), H = O, and the single generator t−1. These satisfy the statement with m = 1. The Rees algebra is R[U], U mapping to (t−1)T, so its relative Proj is X itself. No nonempty open of X is an affine line: a morphism from an affine line to X sends t to a unit of k[s], hence to a constant, and cannot be an open immersion. Replace the sentence's first clause by “The resulting charts of X′ are étale over affine m-space over k.” This gives the required smoothness and holds on the counterexample: t−1 identifies X with the open complement of −1 in the affine line. Mirror the correction in the `ssf-blowup-embedding` detail of `design/plan.json`.

   This is the residual pattern of the first round's F04. The correct étale base-change argument has been added, but its concluding sentence still overstates the result; it was not a finding marked not actionable.

2. **F02** (P2) Blowing up a point on a smooth curve gives a smooth blow-up morphism.

   The same route, at `packages/TwistedBundlesAndHermitianPencilsPartII/design/README.md`, lines 1243–1244, asserts without qualification that “b is not smooth”, although its statement explicitly includes m = 1. For X = Spec k[t] and I = (t), the Rees algebra is k[t,U] with U in degree one. Its Proj is Spec k[t], and b is the identity. Thus b is smooth of relative dimension zero; the exceptional fibre is one reduced point, ℙ⁰, just as the theorem says.

   Restrict the warning to m ≥ 2, or say that b need not be smooth. The existing surface control then remains valid: in the chart (u,v) ↦ (u,uv), the fibre over the origin has dimension one and the general nonempty fibre has dimension zero. Mirror this correction in the same `plan.json` detail. No change to the all-dimensional smoothness theorem for X′ over k is needed.

**Summary.** The previous round's characteristic-two finding is repaired, as are its four small corrections and its format note. Changes are still needed in the proposed blow-up supplier section: its étale charts need not be affine spaces, and its blow-up morphism can be smooth in dimension one. There are two P2 findings, no small corrections and no format notes. The verification below distinguishes fresh checks from the portions of the earlier review retained or not independently completed.

## Verified sound

### Previous remarks and the repair

The previous review's sole blocking finding was F01, also called R01 in its table. Each repair was checked in the revised text:

| previous remark | repaired passage in design/README.md | result |
|---|---|---|
| F01, characteristic two | 2.2 Checks: “in characteristic 2 … still separable but branched along the line B(P, v) = 0” | repaired; computation below |
| C01, ordering | Scope: “RankGapsOnThickCrosses, earlier in the merge order … and ResolutionInPositiveCharacteristic adds SchemeAndStackFoundations §4.26” | repaired; the earlier-in-order claim now applies only to RankGapsOnThickCrosses |
| C02, gauges | 3.1(a): “a pair g = (L_g, t_g)” and “their isomorphism classes form a commutative monoid”; 3.1(c): “a pair, not only its isomorphism class” | repaired; the marks have an actual line bundle |
| C03, pencil base | 3.2(d): “one may take B = ℙ¹_k, φ = (1 : 0) and ψ = (0 : 1)” | repaired; restrictions computed below |
| C04, connectedness prerequisite | proposed §4.28: “§4.13 (Serre's criterion)” with `LineBundleClass.IsAmple` | repaired; §4.13 on main states normality iff (R₁) and (S₂) |
| N01, process wording | Convention (i): “The formal library states … for schemes in universe 0”; consumers: “(its §7)” | repaired |

The sweep of the earlier blow-up repair found R01 and R02. The split-root controls in Layers 1, 3 and 4 retain the characteristic and root-of-unity hypotheses. The universe-zero cases remain targets beside the unrestricted universe forms. No maintainer notes were supplied.

### Adversarial computations

These are fresh computations for the sampled targets, headline interfaces and the supplier section touched by the findings. For unchanged passages outside these rows, only the earlier review's explicit numerical/algebraic rows are retained as prior evidence; its blanket assertions are not fresh verification.

| statement | instances tried | values on the two sides | result | change |
|---|---|---|---|---|
| 1.1, degree and universal property | P = 1, T−a, T² | quotient algebras 0, R, R[T]/T²; module ranks 0, 1, 2 respectively; the last has only one geometric point | rank counts length, not points | none |
| 1.1, scaling | P = T²+aT+b, s = 0 and 1 | scaled coefficients (1,sa,s²b); at 0: T²; at 1: P | correct exponent d−i | none |
| 1.1, local isomorphism | split rank-two algebra, u = (0,1) | evaluation matrix [[1,0],[1,1]], determinant 1; collapsing u to 0 gives determinant 0 | separation excludes the zero map | none |
| 1.2, corners and flags | cone T²=y²+w², char k ≠ 2 | both corner polynomials T²−1, roots ±1; gradient at (1:0:0:0) is 0, while D is a smooth conic | sheets need not be smooth | none |
| 1.2, failed sheet | T²=yw | each corner polynomial T², one root rather than two distinct roots | correctly excluded | none |
| 2.1, signs | blow-up of ℙ² at a point | H²=1, H·E=0, E²=−1; (H−E)²=0 | relative very ample need not be ample | none |
| 2.1, large degree | h=1, d=65 | m=9, 81−65=16=4², r=4<9; (9H−4E)²=81−16=65 | adjustment works | none |
| 2.2, odd characteristic | F=t²+xt+yw, centre (0:0:0:1) | F(P)=1; discriminant x²−4yw | branch conic | none |
| 2.2, characteristic two | same F | gradient (t,w,y,x); derivative in t is x; discriminant x², reduced branch support x=0 | repaired branch-line assertion correct | none |
| 2.2, bad flag in characteristic two | first coordinate x, then y | at both x-corners: t²=0, length 2 and one point; with y first: t(t+x)=0, two intersecting lines | neither choice gives the required flag | none |
| 2.2(f) | two disjoint planes | rank 2, but D has 2 components | connectedness hypothesis matters | none |
| 2.3, projected sheet | spectral algebra R[T]/P | multiplication by T has companion characteristic polynomial P; resulting algebra map sends T to T | projected map is identity | none |
| 3.1, gauges | (O,2) on Spec ℤ; (O,0) on Spec k | good locus D(2), residue value 0 at 2; Aut(O,0)=k× | pair/class distinction is repaired | none |
| 3.2, marks | d=2, z=1, aY=(0,1), aW=(2,3), char 0 | δ=(−1)(1)(−1)(1)=1; mY,0=1−u, values 1 and 0 | agrees with δ and 0 | none |
| 3.2, pencil endpoints | (μA,μZ)=(1,0),(0,1) | base(aA)+(PA−base(aA))+(Tᵈ−Tᵈ)=PA; symmetric expression gives PZ | specified ℙ¹ endpoints work | none |
| 4.1, bad characteristic | d=p | Fp=(T−x+y+w)^p; every partial derivative is 0 | invertibility of d is needed | none |
| 4.1, split corners | d=2 over 𝔽₃ | T²+1 at 0,1,2 gives 1,2,2 | no W-corner point over 𝔽₃ | none |
| 4.1, parametrisation | q=2, c²+c=1 | (X+cb+b)³−(X+cb)³=X²b+Xb²; cubic remainder coefficient c²+c+1=0 | signs agree in characteristic two | none |
| 4.1, denominator control | D=0 | v^q+v=0, r=v, b′=−U; −(0^(q−1)b′^q+b′)=U | no division by zero, q>1 essential | none |
| 4.2, Chern classes | ℙ² over algebraically closed k, n invertible | Pic/n=ℤ/n=H²(μn), Brauer n-torsion=0 | expected comparison | none |
| 4.2, negative control | Spec ℝ, n=2 | Pic/2=0; H²(μ₂)=ℤ/2; Brauer 2-torsion=ℤ/2 | factorisation hypothesis cannot hold | none |
| 4.3, digits | A=ℤ², j=pr₁, ℓ=3,t=2,r=2,x=(9,5) | inverse of 2 modulo 9 is 5; v=7; 2(0,7)+9(1,−1)=(9,5) | bound permits the needed digit | none |
| 4.3, zero level | t=0 | ℓ⁰=1, sole digit 0; cohomology with ℤ/1 coefficients is 0 | correct boundary | none |
| proposed §4.27, charts | X=Spec k[t,t⁻¹], I=(t−1) | Rees=R[U], Proj=Spec R; units of k[s] are k×, so all A¹→X maps are constant | X has no A¹ chart | R01 |
| proposed §4.27, morphism | X=A¹, I=(t) | Rees=k[t,U]; Proj=A¹; b=id, fibre dimension 0 everywhere | smooth, contradicting prose | R02 |
| proposed §4.28 | disconnected planes; smooth curve with degree-two divisor | zero schemes have 2 components; first lacks connectedness, second has depth 1 | hypotheses distinguish controls | none |
| proposed very ample composite | blow-up of ℙ²; L=H−E, N=H | (L+p*N)²=(2H−E)²=4−1=3 | agrees with Segre convention | none |

### Source sample and scope

Primary declaration statements were opened in the cached OAI26lib text at commit 25d68c0 for all ten sampled sections. This is textual checking, not proof replay.

| target | primary locator read | comparison |
|---|---|---|
| 1.1 | Cover.lean, IsCover (lines 23–26); Book.lean, Book/Casts/Spectral (23–41); LocalIso.lean, iso_cover (125–130) | finite flat fixed rank; coefficient weights; representing property; locally noetherian local-isomorphism statement |
| 1.2 | Sheet.lean, Sheet (27–38); Projection.lean, over and dim_D | integral X and D, degree ≥2, injective corner values; general-base flag |
| 2.1 | Adjust.lean, Saved, Saved.next, squares, adjust (44–46, 59–60, 80–82, 110–112) | positive self-intersection, eventual degree, birational morphism and very ample A |
| 2.2 | Position.lean, Surface.position and position (25–30, 47–51) | algebraic closedness; every large d; arbitrary integer p≥2 and positive e |
| 2.3 | Projected.lean, projected and iso_corner (98–101, 115–118) | spectral replacement, equal corner values, maps and local isomorphism |
| 3.1 | Gauge.lean, Gauge/good; Family.lean, Family/Attaches/Contains | actual data and normalized-source comparison; containment is cartesian attachment |
| 3.2 | Pencil.lean, pencil (25–54) | arbitrary field; two distinct rational places; construction on the plane's line |
| 4.1 | HermitianSurfaces/Param.lean, change_vars, solve, Model.factor (77–90, 100–114, 160–183) | Frobenius power; q>1; chart condition; no perfectness assumption on K |
| 4.2 | HermitianSurfaces/Chern.lean, zero_field and c1 (46–67, 80–95) | prime-to-characteristic n; root datum; Generic and EtHomotopy inputs |
| 4.3 | HermitianSurfaces/Digits.lean, lattice_digits (82–91); HermitianSpec.lean, Sheet.Lattice/Hermitian (25–42) | quantifiers, finite group C, torsion degree kernel, uniform c and all digits; algebraic extension of finite field |

StacksVarieties Lemma 48.3, tag 0FD9, lines 5173–5178, has precisely the connectedness, properness, ampleness, regular-section and depth hypotheses of the proposed §4.28(a). StacksMorphisms Lemma 38.7(2), tag 0892, lines 3866–3869, supports the affine-pullback ampleness application; Definition 39.1, tag 01VM, lines 3919–3925, uses an immersion into a projective bundle; Lemma 44.7, tag 01WE, line 4697 and following, is the closed-immersion Segre case. The README explicitly restricts its very-ampleness convention to finite free projective bundles.

OAI26TCD Definition 8.1 and display (8.1), printed pp. 40–41, were read, including the projection, added planes, affine Hermitian equation and Brauer argument. The diagonal equation here is not passed off as the manuscript's affine equation. The main preprint theorem was read on printed p. 1; it is motivation, not a theorem proved by this Part II.

Source independence: 16 selected statement, definition and route passages compared with 4 sources; no copied prose established. OAI26lib has the largest share, all 10 target Locator blocks. Its source module organization and OAI26TCD §8 were compared with the layers: the cover→sheet→positioning, cover→family→pencil, and parametrisation→Chern→lattice dependencies explain the organization. A complete independent comparison with the manuscript's contents and every auxiliary locator was not completed.

Research link: OpenAI (2026), OAI26TCD §8 and its main theorem, connects the positioning, pencil and Hermitian endpoint to divisor classes over finite fields and function-field BSD. The README describes precisely this supply chain; the geometric results here do not establish the ultimate conjectures by themselves.

Scope: in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions”, covers the OpenAI formal collection carrying these positioning, pencil and endpoint statements. These are algebraic geometry, on native scheme and line-bundle foundations, and serve the Tate and function-field BSD programme. The source is non-refereed; the decision covers that fact, not correctness of its proofs.

### Suppliers, pins and overlap

Fresh library checks include Mathlib `Scheme.Hom.finrank_pullback_snd` in `Mathlib/AlgebraicGeometry/Morphisms/FlatRank.lean`, line 157, and `one_le_finrank_iff_surjective`, line 202; `Module.FinitePresentation.of_finite_of_flat_of_rankAtStalk_constant` in `Mathlib/RingTheory/LocalProperties/Invertible.lean`, line 39; and Tau Ceti's `isPullback_blowupMap_of_flat` in `TauCeti/AlgebraicGeometry/Blowup/Pullback.lean`, line 231, and `etale_coordinateBlowupChartMap` at the locator in R01. The latter two supply flat base change and étale charts, precisely the distinction at issue.

The changed sections' cross-roadmap citations and the citations in the supplier route touched by the findings resolve as follows. Line numbers in supplier files refer to their actual content, not the wrapper printed by the roadmap reader.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.1 | RankGapsOnThickCrosses §1.1 | yes, pull request 7685 | yes | flags, marks and pullback |
| 3.1 | RankGapsOnThickCrosses §1.2 | yes, pull request 7685 | yes | split flags and panels, including integrality and dimensions |
| proposed §4.28 | SchemeAndStackFoundations §4.13 | yes, main, line 8027 | yes | Serre normality criterion at lines 8053–8058 |
| proposed §4.27 | SchemeAndStackFoundations §0.8 | yes, main, line 699 | yes | étale coordinates, not affine-space isomorphisms |
| proposed §4.27 | SchemeAndStackFoundations §4.11 | yes, main, line 7822 | yes | modifications and strict transforms |
| proposed §4.27 | StableReduction §4.1 | yes, main, line 813 | yes | Rees Proj, exceptional invertible ideal, flat base change |

Also reopened: AlgebraicVectorBundles §§4.1–4.2 (lines 659, 693); StableReduction §2.5 (477); AlgebraicModuliForArithmeticGeometry §1.4 (516 and its ample-powers paragraph); AlgebraicModuliForArithmeticGeometryPartII §§1.7 and 2.12 (327, 594); PurityForFlatCohomology §§7.9 and 8.10 (2608, 3249); LefschetzPencilsAndVanishingCycles §2.5 (1864); and TwistedBundlesAndHermitianPencils §§1.1–1.3, 3.1 and 4.3 at pull request 7673. Their Kummer, generic-point and relative-class interfaces fit the stated applications. EtaleCohomologyFoundations §F.10.2 explicitly includes absolute Frobenius acting identically, in its paragraph “The Frobenius comparisons as theorems”; it is not merely the finite-field descent comparison.

Overlap check: read TwistedBundlesAndHermitianPencils, RankGapsOnThickCrosses, ResolutionInPositiveCharacteristic, MinimalModelProgramDictionary, LogCalabiYauPairs, DynamicalDegreesOfRationalMaps, and AlgebraicModuliForArithmeticGeometryPartII. Shared Kummer and pair interfaces belong to Part I and its cited foundational owners; flags and panels to RankGapsOnThickCrosses; numerical triviality and its torsion to AlgebraicModuliForArithmeticGeometryPartII; modifications to SchemeAndStackFoundations and blow-up projectivity to StableReduction. The scopes read do not assign a second owner to this roadmap's sheet, pencil or endpoint specification.

ResolutionInPositiveCharacteristic, pull request 7690, explicitly plans SchemeAndStackFoundations §4.26; it is mentioned here for placement, not consumed. The present wording no longer says it is earlier. The second addition to merge must use the resulting free numbers and update its citations. No conflicting head or dropped cited id was reported. The broad object search produced truncated results, so it is not evidence of an exhaustive negative duplication audit.

Fresh dependency output:

```text
candidate: TwistedBundlesAndHermitianPencilsPartII is not in the merge order yet; checked as if placed after TwistedBundlesAndHermitianPencils (the intake inserts it when its design is accepted)
depcheck: 70 roadmaps, 262 edges, 0 problem(s)
```

Fresh section output:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RankGapsOnThickCrosses (#7685 at 2ce376f); TwistedBundlesAndHermitianPencils (#7673 at 825b153)
sections: 0 finding(s) against 7748acd607e3 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

There is no UPWARD or CYCLE line. The four supplier statements are written out in the design's contracts; they are not merely unnamed requests. Their package-stage addition files are not present at this design stage.

### Headline and downstream checks

The headline statements are positioning (2.2(d)), the pencil over ℙ¹ (3.2(d)), and the endpoint's Chern and lattice conclusions (4.2–4.3). This is a design with no Suggested.lean. Consequently padding probes, import checks, elaborated binder checks and headline-signature completeness do not apply to an existing Lean artifact here. Elaboration: not available (this lane does not elaborate).

Downstream use: positioning, 5 clauses: integral smooth projective surface → 2.1 conventions; any sufficiently large degree → 2.1(b); cover and separated corners → 2.2(a)–(b); integral smooth D → 2.2(c); birational morphism and p^e+1 degree → 2.2(d).

Downstream use: pencil connecting a positioned surface to the endpoint, 5 clauses: projected spectral sheet → 2.3; endpoint spectral sheet → 4.1(c); family on ℙ¹ with specified endpoints → 3.2(d); attachment of the original sheet → 3.1(e)(ii); resulting panel → 3.1(e)(i) and RankGapsOnThickCrosses §1.2.

Downstream use: endpoint lattice, 5 clauses: smooth endpoint and D → 4.1(b)–(c); finite-level Chern surjectivity → 4.2(b); finite cohomology → EtaleCohomologyFoundations §F.3; degree-zero restriction classes torsion → AlgebraicModuliForArithmeticGeometryPartII §2.12; fixed multiplier, trivial restrictions and all digits → 4.3(a), (c), (e).

Filed text: 10 sections compared, with the conventions and closing motivation; departures: none identified. The comparison preserves board issue 40708 §§7–16 through the explicit map of Convention (v), including the universe-zero specialization and the formal-development statuses. The latest changes to §10 are Checks; the ℙ¹ clause added to §13 retains the filed existential statement. The two new findings concern explanatory prose in a supplier route, not permission to narrow a filed theorem.

## Beyond the filed text

The design adds 1.1(e)–(f), 1.2(a), 2.2(e)–(f), 4.1(e), 4.2(a) and the explicit formulation 4.2(c), together with controls. This round adds no mathematical targets. The repaired 3.2(d) makes the filed route's projective-line base explicit.

## Not verifiable

- The OAI26lib development was read as text, not built. Presence of a closed proof in the selected files is not a verification of the development's axioms or full import closure.
- This round did not independently reopen every auxiliary declaration in the ten long Locator blocks, every comparison-only citation, or every pinned name listed in the README. The primary sample table records exactly what was reopened; the earlier review's broader source claims are not presented as freshly certified.
- The complete object-level duplication search was not finished after the broad search returned truncated output. The overlap conclusion is restricted to the scopes actually read.
- The full wording/contents audit was not completed. The source-independence line records the passages checked without certifying untouched prose by inference.
- The package-stage Lean acceptance test does not yet exist, and this lane does not elaborate.

These limitations do not create findings. The verdict already requires changes for the two explicit counterexamples; it is not an acceptance of the portions not independently completed.

## Source issues

- none

## For the human reviewers

- The full source-independence and ownership audits remain incomplete as specified above. The two blow-up counterexamples are independent of these limitations; a later acceptance still needs the remaining verification.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "bce835e511168150d407ab2a0442a73ff612e176", "job": "REV-DESIGN-TwistedBundlesAndHermitianPencilsPartII~3", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-3"} -->
