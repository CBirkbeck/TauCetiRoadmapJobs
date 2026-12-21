<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41415#issuecomment-7919759094 -->
Review (codex) of bcb33ef

Verdict: needs_changes

**Source independence:** the 15 seeded targets were compared with OAI26lib, with further comparisons of Stage, Vacuum, Charged, Dominates and UniformGap against the Lean file, two manuscript statements against OAI26TCD and the three Stacks lemmas against addition 2.26. OAI26lib supplies all 37 explicit Locator paragraphs. The manuscript contents differ from the roadmap's layers; a complete arrangement audit of the formal collection remains incomplete.

**Research link:** OpenAI (2026), OAI26lib BoundedGerbeExponent/UniformBound.lean, passes boundedExponent to exclusion_of_boundedExponent and SurfaceTate.Exclusion. Together with the README's assembly paragraph, this connects the linear-algebra detector and board score gap to the Tate-conjecture programme for divisors on surfaces.

**Scope:** in scope by a maintainers' decision — Decision 1 (“Roadmaps whose headline targets and central notions”) covers the unrefereed OpenAI/math development carrying detection, score-gap and bounded-exponent interfaces. The field is algebraic geometry and linear algebra; polynomial expansion and finite locally free pushforward connect the lowest layers to the pins. Independent certification of every geometric generalisation remains incomplete.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) At a positive margin, the intersection consists of tips of constant sections, not constant band elements.

   The first Layer 9 example gives the wrong subspace of the band. In `packages/RankGapsOnThickCrossesPartII/README.md`, lines 763–765, it identifies H ∩ V with “the constants” for every m ≥ 0 and w ≥ m + 1. But §9.1 defines the tip by multiplication by t^m before truncation. Take the smooth conic panel used in Layer 8, E = O, n = 1, m = 1 and w = 2. At every mark, the tip of the global section 1 is t modulo t². Thus H ∩ V is the one-dimensional space of diagonal vectors (a·t)_s, a ∈ k, whereas the constant vector (1)_s is not even in V, whose entries have order at least 1. This follows directly from §9.3(iii); it is a coordinate error in the example, not a counterexample to that theorem.

   Replace “H ∩ V the constants” by “H ∩ V the tips of the constant sections, namely the vectors (a·t^m)_s with a ∈ k”. For m = 1, w = 2 this gives precisely the diagonal k·t computed above; for m = 0 it gives the diagonal constants. The description of H in the same example can be made equally explicit as the tips of the rational functions with the stated pole bound.

2. **F02** (P2) The tile theorem omits the filed zero-thickness case.

   The filed text, board issue 40651, §8(a)–(b), defines jets for n ∈ ℕ and states the tile bijection for R ≥ 1 without requiring n > 0. Section 8.2 of `packages/RankGapsOnThickCrossesPartII/README.md`, line 248, instead starts with n ≥ 1. The source supports the filed range: OAI26lib, LaurentJets/Tile.lean, `tile` and `tileL_bijective`, has a natural-number thickness and a nonzero scaling parameter; it has no positive-thickness hypothesis. The recorded correction FT1 concerns the constant of a tilt, not this restriction.

   Keep the filed case as a target. The smallest repair is to allow n ∈ ℕ in §8.2 and handle n = 0 before its positive-thickness route. At n = 0, k((t))[x]/(x⁰) is the zero ring, both jet spaces are zero, both band spaces have dimension 0, and τ_R and τ_R^♭ are the unique linear isomorphisms 0 → 0. Every order condition holds for the zero element and the truncation identity is 0 = 0. This repairs fidelity without changing the positive-thickness argument or adding a Lean padding theorem.

**Summary.** Changes are needed for a false identification of the intersection of the slot sides and an omitted case of the filed tile theorem. The previous power-subring finding is repaired. There is one small correction and no format notes; elaboration and both scheduling checks pass. The evidence below records the completed comparisons and computations, and explicitly identifies the portions of the full audit that remain uncertified.

## C01 — The two supplier additions share their numbers with different open additions.

The second to merge renumbers its addition and its citations. This package assigns SchemeAndStackFoundations §§0.32 and 0.33 to monomial bases and frames. Pull request 4629 assigns those numbers to G-rings under strict henselization and universal injectivity: `TauCetiRoadmap/SchemeAndStackFoundations/README.md`, lines 2662 and 2680 at that head. I opened both headings. These are different objects, so that revision does not supply this package's units and is not a prerequisite for them. The previous repair correctly leaves the main-branch numbering in place until the merge collision is resolved.

## Verified sound

The package's README, Lean file, metadata and addition units were not edited. The source service added the absent Stacks chapter under the historical key StacksDualizing; it kept both author-recorded entries unchanged. The topic math.AG and core = true agree with the subject.

### Previous review and changed passages

| previous remark | status | passage read in the repaired text |
|---|---|---|
| F01/R01, substitution versus actual powers | repaired | The supplier contract says “over the image of the substitution that fixes the coefficients and sends each variable to its R-th power”; the next sentence restricts actual powers to perfect k in characteristic p with R a power of p. |
| C02, direction of bag shifts | repaired | §11.1 says “Each application of λ_i reads the input at bags of strictly greater mass” and explicitly describes the movement of support to smaller bags. |
| C01, colliding supplier numbers | acknowledged, no present renumbering required | The units still have §§0.32 and 0.33, appropriate before the other additions merge. The collision is retained as C01 above. |

I also checked the same power-subring pattern in the Summary, Layer 0 introduction and Scope and ownership. Each now uses coefficient-fixing substitution; the smooth-completion clause separately retains perfectness. The occurrence in §15.2 concerns Frobenius on the coefficient field and is a different, appropriate use of actual powers.

### Computed adversarial witnesses

These computations test the stated clauses. Finite examples do not certify every geometric proof route.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| repaired substitution contract | k = F₂(s), R = 2, one variable | over k[[u²]], basis 1,u gives rank 2; over actual squares k²[[u²]], basis 1,s,u,su gives rank 4 | the repaired contract names the rank-2 ring | none |
| same contract, characteristic zero | A = Z, R = 2 | f = f_even(u²) + u f_odd(u²); actual squares contain 1 but not 1+1 = 2 | substitution is defined without a power-subring assumption | none |
| addition 0.32, Laurent order | R = 2, f = y⁻² in digit 1 | u·f(u²) = u⁻³; −3 = 1 + 2(−2); −3 ≥ −4 and −2 ≥ −2 | order equivalence agrees | none |
| addition 0.32, truncation | k[x]/x⁴, R = 2 | dimensions 4 and 2, relative basis 1,x; 4 = 2·2 | agrees; x⁵ gives 5 versus multiples of 3 | none |
| addition 0.32, smooth completion | affine plane over perfect characteristic-2 k | basis 1,u,v,uv over k[[u²,v²]], rank 4 = 2² | agrees | none |
| addition 0.33 | B = k[t][u]/u², M = B² | product frame has 4 vectors = 2·2; modulo t still 4; projection with framed unit has matrix I₄ | agrees | none |
| addition 2.26 and 8.5 | P¹, S = {∞}, O and O(−2∞) | k((u))/(k[u⁻¹]+k[[u]]) = 0; replacing the second lattice by u²k[[u]] leaves ku; (h⁰,h¹) = (1,0),(0,1) | agrees | none |
| 0.13 | P¹, L = O(1), M = O, a = 1 | x(Ax+By)+y(Cy) = Ax²+Bxy+Cy² | factors through O² | none |
| 8.1 | n = 2,w = 3, one mark | basis 1,t,t²,xt⁻¹,x,xt has 6 = 2·3 elements; π₁(t⁻¹)π₁(t) = 0 but π₁(1) = 1 | multiplicativity restriction is necessary | none |
| 8.2 | R = 2, digit (1,1), f = t⁻¹ | c = 1; τ(f) = xt⁻¹ has horizontal order 0; input order −1 = 0−c | carry and its sign agree | none |
| 8.2 | R = 2,n = 0,w = 1, one mark | source and target dimensions 0 = 0; all order conditions true; truncation 0 = 0 | filed case true but omitted | R02 |
| 8.3 | n = 2, f = xw | at Y the expansion is x(1−t); at W it is xt | agrees with e(x)e(w) on both sides | none |
| 8.3 scalar convention | absolute 2-Frobenius, λ in F₄ outside F₂ | F*(λ) = λ² ≠ λ = coefficient-fixing inflation(λ) | the over-k hypothesis matters | none |
| 9.2 | unit bundle, τ a point | A = B = (1), AB = 1; every entry has horizontal order 0 ≥ 0 | pole bound 0 works | none |
| 9.3 fitting control | n = w = 1,m = 2,z = t⁻¹ | π₁(t²z) = π₁(t) = 0; vertical order −1 < 0; fitting asks 3 ≤ 1 | negative control agrees | none |
| Layer 9 example | conic panel, E = O,n = 1,m = 1,w = 2 | tip(1) = t; H ∩ V = diagonal k·t; diagonal 1 has order 0 < 1 | displayed identification fails | R01 |
| 9.4 | R = 2, index sizes 1 and 2 | digit margins have 4 and 8 entries; forward replication 4·2 = 8, reverse would need 8a = 4 | matching direction agrees | none |
| 10.1–10.2 | C = k[ε]/ε² in characteristic 2 | ideal² = 0; F(ε) = 0; graph span F(C)k = k has codimension 1; with id, codimension 0 | F is detected | none |
| 10.3 | singleton σ, v = 0,H = V = H⁺ = 0 | pair and graph tests each read 0; recovery for x_i = 1 requires 1 ∈ 0 | recovery is not automatic | none |
| 10.3 | σ empty, q = 2 | number of words on Off(i) = 0² = 0; one empty family; no conclusion instances | recovery automatic in this boundary case | none |
| 10.5 | dual numbers, H = k·1 | dim₁(H) = dim₂(H) = 1; dim₁(C) = 1, dim₂(C) = 2 | normalisation agrees | none |
| repaired 11.1 | q = 2, one weight-one symbol, support at {z} | λ_i w(0) = ζ_z in factor i; λ_i w({z}) = 0; λ_i²w = 0 | support moves from mass 1 to 0 | none |
| 11.1 signs | q = 3, C = F₃[ε]/ε³, w supported at {z} | writing v = λ₀w, ν₀w = w+v, u₀⁻¹w = w+2v, v ≠ 0 | positive position distinguished | none |
| 11.2 | toy stage, singleton indices | 6 cross + 2 pair + 1 full checks; raw = 10; answers = 1; padding vacuum/charged = 2/1; ranks 11/10 | 11+1 = 10+2; 10+1 = 10+1 | none |
| 12.1 | k² with the three distinct lines in its Check | dim((P+F₁)∩(Q+F₁)) = 2; dim((P∩Q)+F₁) = 1 | adapted-basis hypothesis excludes the obstruction | none |
| 12.1–12.4 | toy charged and vacuum slots | charged: 1 ≤ 1+0; vacuum: 1+0+1 ≤ 2; detection: 10+1³ = 11 | all bounds attained | none |
| 13.1 | q = 2,A = 1,w = 2 | C has e² = t² = 0; (e)² = 0; Inf_Q(e) = c_Q e² = 0 | stage nilpotence and killing clauses agree | none |
| 13.2 | K₀ = 3, i = 5,6 | floor(i/2)−K₀ = −1,0; A ≥ 6 makes the bound nonnegative | threshold computation agrees | none |
| 14.3 | q = 2,m = 1,n = 6,s = 103 | 6⁴⁰ ≤ 2¹⁰⁴ ≤ 6⁴¹ and 6³ ≤ 2¹⁰³; for ρ = 1/4, δ = 1/64 | scale and density computations agree | none |
| 15.2 | k = K(s), K perfect of characteristic 2, e = 1 | coefficient degree 2 times geometric degree 4 = 8; push rank 8r rather than 4r | imperfect-field correction retained | none |
| 15.2 letters | d = 4,h = 2,l = 3 | 24 positions; low-degree positions per mark are (0,0),(0,1),(1,0), hence 12 vanish | 3 = h(h+1)/2 | none |
| 15.6 | n = 6,m = d = 3,R = 6⁴⁰ | cost/R = 3·432·6·6²⁰ = 6²⁵ ≤ R; #I = R² | vault size condition holds | none |
| 15.7 | h = w = 1,a = b′ = 0 | weight t⁻¹, horizontal order −1, π₁(t⁻¹) = 0 | total reading defined; framing needs low-letter vanishing | none |
| 15.8 | q = 2,n = 1 | signs (1,−1,−1); strict test range 0 < abs(x) < 2 consists of −1,1; conclusion bound abs(x) ≤ 2 includes both | strict test range suffices | none |
| 15.10 | n = 6,d = m = 3,w = 6,c = 0,R = 6⁴⁰ | K = 82; R² = 6⁸⁰ ≤ 6⁸²; 6n²+n³ = 432 ≤ 1296; catalogue bound 1 ≤ 6⁸² | agrees | none |

### Source comparisons

The following modules were fetched through the source service at commit 25d68c0 and read as text, without running external source code. Module and declaration locators, rather than page numbers, identify these Lean sources.

| sampled target | source locator opened | comparison |
|---|---|---|
| 0.13 | OAI26lib CoherentSheaves/BoundEval.lean, regular_eval; BoundFactor.lean, regular_factor_eval and bound_factor | evaluation needs coherent/FP modules, uniform regularity and a polarisation; factoring uses vector-bundle dual regularity. These are retained. |
| 8.2 | LaurentJets/Tile.lean, tile, vert_tile, X_tile, hor_tile, paint_tile | digit carry, order iff statements and truncation identity match; positive thickness is absent in the source, as R02 records. |
| 8.3 | LaurentJets/Expansion.lean, Expansion and ExpansionLaw | source assumes algebraic closure and an over-base tilt. The roadmap states its separably closed extension separately and inserts the tilt constant. The class declaration alone does not certify that extension. |
| 8.5 | LaurentJets/Principal.lean, PartsSystem, PrincipalLaw and boundary identities | neutral bundles, kernel, image, thinning and naturality match the algebraically closed form. The independent two-lattice route is visible in the README. |
| 9.2 | ThickenedCross/Split.lean, Split, ScalarBounds, Interpolates | rectangular matrices, AB = 1, pole signs, natural-number x-orders and separation match. |
| 10.3 | FrobeniusGraphDetection/Spec.lean, Recovery | pair and graph tests, positive-position sign, Off words and common coefficient tensor match the README and Lean file. |
| 11.1 | FrobeniusGraphDetection/System.lean, Check, read, rel, answers, raw, padding | check indexing and dimensions match; the corrected shift explanation agrees with the defining formula. The separate Twist and Pair proofs were not reread in full. |
| 11.2 | System.lean, systemTest; Realize.lean, valid, finite_columns, realize | same uniform test, finite-dimensional coefficient algebra, generation and substitution hypotheses, and rank identity. |
| 12.1 | Adapt.lean, rich_pair and Rich.adapt; Charged.lean, charged_meet, charged_tail, charged_bound | compatibility with the filtration and charged intersection bound match. |
| 13.1 | ThickenedCross/Symbols.lean, Symbols and stage | weights and jet orders match. Source uses unscaled inflation; the README uses its defined Inf_Q and checks killing of e^A explicitly. |
| 15.2 | JetCompression/Frame.lean, Frame, Transition, Framed; Spec.lean, HitsCarrier, Compressed | low-degree vanishing, divisibility, automorphism, catalogue bound and arbitrarily large exponents match in the perfect/calm case. The README expressly distinguishes its broader coefficient-field rank formula. |
| 15.6 | BoundedGerbeExponent/Vault.lean, Fit, vault, good | powers 20 and 2, transfer hypotheses, two detection hypotheses and both dimension allowances match. |
| 15.7 | BoundedGerbeExponent/Letters.lean, weight, transMatrix, transpose_frame | affine reading, shift by h, width condition w+h ≤ l, gauge and twist 6 match. |
| 15.8 | BoundedGerbeExponent/Block.lean, Closed, Relief, blockade | nonempty matrix index, round/row gaps, lightness and bound 2^n match; README uses the supplier's stronger all-vault exclusion. |
| 15.10 | BoundedGerbeExponent/UniformBound.lean, room, boundedExponent | exponent 82+52c and eventual inequalities match; README gives the explicit sufficient threshold. |

OAI26TCD Theorem 5.1, printed page 25, and Corollary 7.2, printed page 38, were opened. Their workspace, one-row, error, thickness and uniformity clauses agree with the two comparison bullets. The source's contents were opened: its sequence through rank tests, transition matrices, uniform estimates, opposite charges, Frobenius graphs and the square matrix is not the README's layer sequence.

StacksDualizing, Lemmas 47.9.1 (0A6R, printed page 14), 47.9.7 (0AM0) and 47.10.3 (0956, printed pages 18–19), were opened. They supply the extended Čech complex, flat excision with unchanged quotient, and the Noetherian module comparison used in addition 2.26. The nonzerodivisor makes the degree-zero local cohomology vanish; the affine complement removes positive-degree cohomology there.

### Lean and library checks

`lake env lean` on the supplied Suggested.lean, from the pinned content checkout, returned exit 0 with one warning: declaration uses sorry, at line 337. The sole admitted theorem is detection_law. A separate elaboration with #check @name for all 27 named declarations also returned exit 0. The theorem retains finite-dimensional C, both nonempty finite index types, the stage, positive density, charge and domination, with the detector quantified before the slots. No needed binder was found missing. Definitions have real bodies and there is no set_option.

The README's four opening headlines are principal law, detection law, board score gap and bounded exponent. Detection is stated. The module docstring names the other three and specifies the missing cochain, twisted-bundle and board carriers; it also discusses expansion, geometric gap and push laws. It substitutes no scalar inequality for those geometric statements. A complete independent search establishing absence of every claimed missing carrier was not completed.

The sole admitted theorem was probed with simp, rfl and infer_instance on copies. None closed it. No padding theorem was established. An exhaustive search for an exact single-library-lemma proof remains incomplete.

Pinned declarations opened include:

| declaration | file and line at the pin | checked content |
|---|---|---|
| Module.free_of_flat_of_isLocalRing | Mathlib/RingTheory/LocalRing/Module.lean:300 | finite and flat over a local ring imply free |
| TauCeti.MvPolynomial.basisExpand | TauCeti/RingTheory/MvPolynomial/Expand.lean:260 | coefficient-fixing expansion scalar structure |
| TauCeti.Polynomial.expandBasis | TauCeti/RingTheory/Polynomial/ExpandBasis.lean:90 | positive exponent, basis indexed by Fin n |
| AlgebraicGeometry.Scheme.Modules.isFiniteLocallyFree_pushforward | TauCeti/AlgebraicGeometry/VectorBundle/Pushforward.lean:236 | finite, flat, locally finitely presented map and finite locally free input |
| AlgebraicGeometry.Scheme.Hom.pushforwardTensorPullbackIso | TauCeti/AlgebraicGeometry/VectorBundle/ProjectionFormula.lean:187 | finite locally free tensor factor; any scheme morphism |
| AlgebraicGeometry.Scheme.Hom.finrank_relativeFrobenius_of_smoothOfRelativeDimension | TauCeti/AlgebraicGeometry/Frobenius/Smooth.lean:95 | relative rank p^n under smooth relative dimension n |

### Scheduling and suppliers

The commands returned:

```text
depcheck: 66 roadmaps, 235 edges, 0 problem(s)
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RankTestsAndBlockApproximation (#7661 at 1531293); PlanarPricesInPositiveCharacteristic (#7654 at 36ed10d)
sections: 0 finding(s) against c1c913c51960 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

The base RankGapsOnThickCrosses is available at `packages/RankGapsOnThickCrosses/design/README.md`; it is not absent merely because roadmaps show does not find it on main or an open content pull request. Its §2.9 requires at least one plain position in a warp, so an empty-warp counterexample is outside the domain. Its §1.4 distinguishes absolute Frobenius from the base change of a finite-field Frobenius, which matters for over-k tilts.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| repaired Summary | SchemeAndStackFoundations §0.32 | package addition | yes | coefficient-fixing substitution |
| repaired Layer 0 introduction | SchemeAndStackFoundations §0.32 | package addition | yes | same substitution image |
| repaired Scope and ownership | SchemeAndStackFoundations §0.32 | package addition | yes | perfect-field qualification in (iv) retained |
| repaired supplier contract / 8.2 | SchemeAndStackFoundations §0.32 | package addition | yes | clauses (ii) and (iii), not unrestricted actual powers |
| 8.5 | SchemeAndStackFoundations §2.6 | main, README line 4913 | yes | Serre vanishing for the coherent kernel on the proper thickened curve with its ample bundle gives the lifting step |
| 8.5 | SchemeAndStackFoundations §2.26 (Layer 2, two-lattice sequence) | package addition, additions/two-lattice-sequence.md line 1 | yes | exact sequence and naturality; README lines 428–443 identify the affine complement, completed modules and nonzerodivisors required by the addition |
| 9.3 | SchemeAndStackFoundations §2.6 | main, README line 4913 | yes | proper coherent cohomology is finite over the field; proper fibre-dimension vanishing gives zero above degree 1 on D_n |
| 15.1 | SchemeAndStackFoundations §0.33 (Layer 0, frames of finite locally free direct images) | package addition, additions/frames-finite-direct-images.md line 1 | yes | product frames for finite locally free pushforward and identity coordinates for the projection formula; README lines 1609–1618 identify the base-changed map and frames |
| 15.2 | SchemeAndStackFoundations §0.29 | main, README line 2458 | yes | relative Frobenius of a smooth scheme of relative dimension 2 is finite flat of rank p²; README lines 1680–1685 separately account for the coefficient-field factor |
| 9.1 | RankTestsAndBlockApproximation §8.1 | open head, README line 716 | yes | three subspaces, test output and normalised score |
| 9.1 | RankGapsOnThickCrosses §2.9 | board design, README line 1241 | yes | finite warp with a plain position |
| 11.2 | RankTestsAndBlockApproximation §8.1 | open head, README line 716 | yes | scalar coefficients and tagged columns |
| 15.6–15.8 | RankTestsAndBlockApproximation §8.2 | open head, README line 729 | yes | goodness, affine reading, correction and strict small-weight range |
| 15.3 | RankTestsAndBlockApproximation §8.7(b) | open head, README line 858 | yes | exclusion at some n beyond any threshold, conditional on recipe exclusion over the algebraic closure |

The scopes of the four closest open roadmaps were read. The object search was run across open roadmaps and main; its broad results are not by themselves a completed duplication audit. The polynomial expansion bases and finite locally free pushforward already at the pins are cited in the additions, while the power-series decomposition and explicit coordinate formulas are the proposed additions.

Overlap check: read RankTestsAndBlockApproximation, PlanarPricesInPositiveCharacteristic, PressureLawsAndTaggedPackets and ArithmeticTensorPricesPartII; slots, detector tests and vaults belong to RankTestsAndBlockApproximation; planar prices in positive characteristic belong to PlanarPricesInPositiveCharacteristic; arithmetic tensor-price foundations belong to ArithmeticTensorPricesPartII; no shared owned construction was identified with PressureLawsAndTaggedPackets. The closest-main and result-heading lists supplied no additional entries.

Downstream use: detection law, 6 clauses: stage → 10.1; slots and scores → RankTestsAndBlockApproximation §8.1; vacuum/density → 10.4; charged family → 10.4; domination → 10.5; uniform test and score inequality → 12.4 and detection_law. The corresponding Lean interface elaborates.

Downstream use: bounded exponent, 5 clauses: admissible family → 15.2; uniform κ and nonbad weight → 15.3; score gap → 14.3; exclusion scale → RankTestsAndBlockApproximation §8.7(b); unconditional planar input → PlanarPricesInPositiveCharacteristic §6.4(c). This identifies the providers; the entire geometric assembly was not independently certified.

### Filed specification and added material

| filed section of board issue 40651 | location compared | outcome |
|---|---|---|
| §8 | 8.1–8.5 and additions 0.32, 2.26 | R02 for tiles; constant-of-tilt correction remains recorded as FT1 |
| §9 | 9.1–9.3 and 0.13 | definitions, bounds and identities compared; the positive-thickness restrictions of other statements warrant completion of the fidelity audit |
| §10 | 10.1–10.5, 12.4 and Lean | recovery, vacuum, charge, domination and uniform detector quantifiers compared |
| §11 | 11.1–11.2 | constraint definitions and rank identity compared |
| §12 | 12.1–12.4 | charged, vacuum, domination and detection inequalities compared |
| §13 | 13.1–13.2 | weighted symbols, fitting and recovery clauses compared |
| §14 | 14.1–14.3 | geometric gap, row/round gap and order of choices compared |
| §15 | 9.4–9.5, 15.1–15.10 and addition 0.33 | ten join steps located; FT2 coefficient-field correction and frame compatibility retained |
| §16 | Scope and ownership | both manuscript statements, sixteen comparison bullets and assembly paragraph retained |

Filed text: 9 sections compared; departures: R02. This is not certification that every clause and status has survived: the remaining fidelity limitations are listed below.

Beyond the filed text: the general quasi-coherent two-lattice sequence, arbitrary-ring series decompositions, smooth-completion clause, frame compatibility for finite locally free tensor factors, separably closed geometric variants, scaled inflation and imperfect-field Frobenius ranks are additional or generalised material. The explicit counterexamples above test the coefficient-field distinctions.

## Not verifiable

All sources requested in this run were obtained legally. The initial fetch of Spec.lean lacked an author-page classification; it succeeded after supplying that classification for the OpenAI-owned repository. No missing-source request remains.

This report does not certify the full acceptance audit. In particular, the full proof chains for the separably closed recovery and graph-defect extensions, the uniform geometric assembly, every supplier citation, all library near-matches and the complete formal-collection arrangement audit remain unchecked. The previous review's uncomputed summaries were not used as certification of those matters. These are incomplete checks, not assertions that the texts are unavailable and not additional blocking findings.

The filed-text comparison has not independently reconciled every historical correction and every status. The explicit tile restriction is verified as R02; the other positive-thickness restrictions and the stronger exclusion premise in 15.8 need a completed fidelity reconciliation before acceptance.

Automatic checks set aside as false positives: SchemeAndStackFoundations §§0.32 and 0.33 are this package's additions, not dependencies on the unrelated subjects carrying those ids in pull request 4629. The Stage declarations reported as external unresolved names are declared in Suggested.lean and elaborated.

Source independence: the 15 seeded targets were compared with OAI26lib, with further comparisons of Stage, Vacuum, Charged, Dominates and UniformGap against the Lean file, two manuscript statements against OAI26TCD and the three Stacks lemmas against addition 2.26. OAI26lib supplies all 37 explicit Locator paragraphs. The manuscript contents differ from the roadmap's layers; a complete arrangement audit of the formal collection remains incomplete.

Research link: OpenAI (2026), OAI26lib BoundedGerbeExponent/UniformBound.lean, passes boundedExponent to exclusion_of_boundedExponent and SurfaceTate.Exclusion. Together with the README's assembly paragraph, this connects the linear-algebra detector and board score gap to the Tate-conjecture programme for divisors on surfaces.

Scope: in scope by a maintainers' decision — Decision 1 (“Roadmaps whose headline targets and central notions”) covers the unrefereed OpenAI/math development carrying detection, score-gap and bounded-exponent interfaces. The field is algebraic geometry and linear algebra; polynomial expansion and finite locally free pushforward connect the lowest layers to the pins. Independent certification of every geometric generalisation remains incomplete.

## Source issues

- none

## For the human reviewers

- Suggested.lean adapts definitions from OpenAI/math, notably FrobeniusGraphDetection/Spec.lean. The manifest records Apache-2.0 provenance; attribution and licence obligations for these adaptations were not independently settled.
- The full wording and arrangement audit of OAI26lib remains incomplete. The sampled modules were available as text, but the complete collection was not compared.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "bcb33efcaa304927fa002e152343979441e8e283", "job": "REV-PKG-RankGapsOnThickCrossesPartII~3", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-4"} -->
