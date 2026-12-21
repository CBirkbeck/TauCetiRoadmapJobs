<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41415#issuecomment-7921562944 -->
Review (codex) of 68583c0

Verdict: needs_changes

**Source independence:** the sampled formal statements and the additional stage, graph, score-gap and exclusion definitions were compared with OAI26lib, and three local-cohomology statements with StacksDualizing. OAI26lib supplies all 37 explicit target Locator paragraphs. No copied prose was identified in these comparisons; a complete passage count and contents-arrangement certification remain unfinished, as does a fresh comparison with OAI26TCD.

**Research link:** OpenAI (2026), OAI26lib, states boundedExponent in BoundedGerbeExponent/UniformBound.lean. The README's assembly discussion connects this detector and board-gap machinery to its Tate-conjecture programme for divisors on surfaces. The connection is reported on that basis, not as independent verification of the arithmetic assembly.

**Scope:** in scope by a maintainers' decision — Decision 1 (“Roadmaps whose headline targets and central notions”) covers the unrefereed OpenAI/math development carrying detection, score-gap and bounded-exponent interfaces. The subject is algebraic geometry and linear algebra. Local algebra, coherent cohomology and finite locally free direct images connect it to the pins; the broader geometric generalisations have the review limitations stated above.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The contradiction theorem requires more exclusion than the filed theorem requires.

   A caller with the exclusion property filed for this theorem cannot apply the replacement statement. In §15.8 of `packages/RankGapsOnThickCrossesPartII/README.md`, lines 1908–1909, the premise excludes working detectors for every sign and every vault on a finite nonempty set. The filed text, board issue 40651, §15(d), step 8, instead defines Ω using the fixed sign pattern, coefficient algebra ℬ_(Rm,Rw), and index set [R]² × {∗}, for each R ≥ 1. These are different quantified premises: at q = 2 the filed sign is (1, −1, −1), while the replacement also quantifies over (0, 0, 0); the filed index cardinalities are squares, whereas the replacement also includes cardinality 3. OAI26lib, `BoundedGerbeExponent/Block.lean`, `Closed` (lines 37–42 of its extraction) and `blockade` (lines 57–70), has exactly the restricted premise. The broader exclusion supplied by RankTestsAndBlockApproximation §8.7(b) is sufficient for the application, but does not carry the filed intermediate theorem. The same replacement is inherited by §15.9, line 1952. No recorded correction of this premise was found.

   Restore Ω with its filed domain and fixed sign as the premise of §15.8, and let §15.9 refer to that premise. The stronger supplier statement can remain as the implication used in §15.3. This needs no change to the contradiction proof: §15.6 constructs precisely a vault over ℬ_(Rm,Rw) with index [R]² × {∗}, and §15.8 uses precisely the fixed sign. For R = 2 its index has 4 elements, and the proof's chart and gap are among the instances excluded by the restored Ω. This is a fidelity finding, not a claim that the theorem under its stronger premise is false.

**Summary.** Changes are needed because the contradiction theorem replaces the filed exclusion premise with a stronger premise. Both blocking findings of the previous review are repaired. There is one P2 finding, one small correction and no format notes; Lean elaboration and both scheduling checks pass. The evidence below distinguishes completed checks from the portions of the acceptance audit that remain incomplete.

## C01 — Two supplier addition numbers collide with unrelated additions in an open revision.

The second to merge renumbers its addition and its citations. This package assigns SchemeAndStackFoundations §§0.32 and 0.33 to monomial bases and frames. Pull request 4629 assigns them to G-rings under strict henselization and universal injectivity: `TauCetiRoadmap/SchemeAndStackFoundations/README.md`, lines 2662 and 2680 at that head. Both headings were reopened. Those sections are not suppliers for this package's constructions, and the collision does not require making that revision a dependency.

## Verified sound

The README, Suggested.lean, metadata and addition units were left unchanged. The sources service appended the missing Stacks chapter under the existing historical key StacksDualizing; neither author-recorded source entry was rewritten. `topic = "math.AG"` and `core = true` agree with the subject. No maintainer notes were supplied.

### Previous findings and repaired passages

| previous remark | status | repaired passage and verification |
|---|---|---|
| F01, the constants in the slot intersection | repaired | The Layer 9 example, lines 770–773, now says “the set of tips of the constant sections, the vectors (a·t^m)_s with a ∈ k”. At m = 1, w = 2 this is diagonal k·t; diagonal 1 is outside V. |
| F02, zero-thickness tiles | repaired | §8.2, line 248, now starts “Let R ≥ 1, n ∈ ℕ”. Its route explicitly identifies every space at n = 0 with 0 and checks both directions of the order equivalences. |
| C01, addition numbers | still applicable, nonblocking | The collision was independently confirmed at the open head, as recorded above. |

The nearby uses of constants, tips and zero thickness were inspected. The constants in §8.5 are unshifted jets, so that statement does not repeat F01. The maps of §9.4 at n = 0 are maps between zero spaces; the matching of margins remains a separate statement about finite sets. The geometric expansion statements explicitly use positive thickness. The coefficient-fixing substitution in addition 0.32 and in the supplier contract remains distinct from actual powers over an imperfect field.

### Computed adversarial witnesses

These are computations of the specified instances, not proofs of the general geometric results. The previous round's computed toy and scale witnesses were recalculated below; its uncomputed assurances are not treated as certification.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 0.13 factoring | P¹, M = O, L = O(1), a = 1 | Ax²+Bxy+Cy² = x(Ax+By)+y(Cy), a factorisation through O² | agrees | none |
| 8.1 bands | n = 2, w = 3, one mark | six monomials 1,t,t²,xt⁻¹,x,xt; n·w = 6 | agrees | none |
| 8.1 truncation | n = w = 1 | π(t⁻¹)π(t) = 0; π(t⁻¹t) = 1 | excluded by the horizontal-order hypothesis | none |
| repaired 8.2 | n = 0, R = 2, w = 1 | source and target dimensions 0 = 0; both order predicates true; truncation 0 = 0 | repair holds | none |
| 8.2 carry | R = 2, p = (1,1), f_p = t⁻¹ | output xt⁻¹ has horizontal order 0; input order −1 = 0−c(p) | agrees | none |
| 8.2 dimensions | n = w = 1, R = 2, two marks | 4·1·1·2 = 8 = 2·2·2 | agrees | none |
| 8.3 expansion | xw on D₂ | at Y: x(1−t); at W: xt; both equal e(x)e(w) | agrees | none |
| 8.3 scalar convention | λ in F₄ outside F₂, absolute 2-Frobenius | pullback λ² differs from coefficient-fixing inflation λ | over-k condition excludes it | none |
| 8.5 principal law | P¹, O; O(−2∞) | kernel/cokernel dimensions (1,0) and (0,1); second quotient represented by u | agrees | none |
| 9.3 fitting | n = w = 1, m = 2, z = t⁻¹ | tip π₁(t²z) = 0; vertical order −1; fitting would require 3 ≤ 1 | negative control works | none |
| repaired Layer 9 example | n = 1, m = 1, w = 2 | tip(a) = at; diagonal 1 has order 0 < 1 | intersection is diagonal k·t | none |
| same example | m = 0, w = 1 | tip(a) = a; intersection dimension 1 | recovers constants | none |
| 9.4 digits | R = 2, index sizes 1 and 2, then empty index | 4·2 = 8; 4·0 = 0; reverse 8a = 4 has no natural solution | matching direction agrees | none |
| 9.5 growth allowance | h = 1, d = 4, g = w | coarse allowance 8w, one-side allowance 4w | the two allowances are correctly distinguished | none |
| 10.1–10.2 | C = k[ε]/ε², char k = 2, F(a+bε)=a | (ε)² = 0; F(ε) = 0; graph span k has codimension 1, identity replacement gives codimension 0 | distinguishes F | none |
| 10.3 recovery | singleton σ, v = 0, H = V = H⁺ = 0 | both tests evaluate to 0; conclusion for x_i = 1 asks 1 ∈ 0 | recovery is not automatic | none |
| 10.3 empty σ | q = 2 | 0² = 0 words on Off(i), one empty family, zero conclusion instances | recovery automatic | none |
| 10.4 evaluation | dual numbers, H = V = H⁺ = k, v = 1 | at n = 1: C ⊆ C; at n = 2: k ⊆ k; cε ∈ k iff c = 0 | agrees | none |
| 10.5 dimensions | dual numbers, H = k·1 | dim₁(H) = dim₂(H) = 1; dim₁(C) = 1, dim₂(C) = 2 | normalisation agrees | none |
| 11.2 test | toy stage, singleton index | raw 10, answers 1; padding vacuum/charged 2/1; ranks 11/10 | 11+1 = 10+2; 10+1 = 10+1 | none |
| 12.1 adapted basis | three distinct lines in k² | dim((P+F₁)∩(Q+F₁)) = 2; dim((P∩Q)+F₁) = 1 | hypothesis excludes obstruction | none |
| 12.1–12.4 bounds | toy charged/vacuum slots | 1 ≤ 1+0; 1+0+1 ≤ 2; 10+1³ = 11 | bounds attained | none |
| 13.1 stage | q = 2, A = 1, w = 2 | e² = t² = 0; ideal square 0; Inf_Q(e) = c_Qe² = 0 | stage conditions agree | none |
| 13.2 scale | K₀ = 3; i = 5,6 | floor(i/2)−3 = −1,0 | threshold agrees | none |
| 14.2 signs | q = 2, weight 1 | three sums 1,−1,−1; n² letters in each row | agrees | none |
| 14.3 scale | q = 2, m = 1, n = 6, s = 103 | 6⁴⁰ ≤ 2¹⁰⁴ ≤ 6⁴¹; 6³ ≤ 2¹⁰³; at ρ = 1/4, δ = 1/64 | numerical scale conditions agree | none |
| 15.1 frames | B = k[t][u]/u², M = B² | four product vectors; rank 4 = 2·2; modulo t still four | agrees | none |
| 15.2 Frobenius | k = K(s), K perfect of characteristic 2, e = 1 | coefficient degree 2 times geometric degree 4 = 8 | corrected rank retained | none |
| 15.3 bounded-exponent boundary | trivial level, N = 1 | nonbad weight 1 has 0 < 1 ≤ κ for κ ≥ 1 | boundary consistent; not a proof of uniformity | none |
| 15.8 exclusion domains | q = 2; R = 1,2,3 | filed sign (1,−1,−1); filed index cardinalities 1,4,9; broader premise includes cardinality 3 and sign (0,0,0) | quantified domains differ | R01 |
| 15.9 pressing | cofinite rows exponents and an infinite compression set | deleting finitely many exponents leaves infinitely many, hence at least one common exponent | quantifier order sufficient | none |
| 15.10 scale | n = 6, d = m = 3, w = 6, c = 0, R = 6⁴⁰ | K = 82; R² = 6⁸⁰ ≤ 6⁸²; 6n²+n³ = 432 ≤ 1296; catalogue bound 1 ≤ 6⁸² | agrees | none |
| addition 0.32 | k = F₂(s), R = 2 | rank over k[[u²]] is 2; over actual squares k²[[u²]] it is 4 | qualification necessary and retained | none |
| addition 2.26 | double line in P² | reduced component quotient 0; nilpotent component quotient k((u))/(u⁻¹k[u⁻¹]+k[[u]]) = 0; kernel dimension 1 | χ = 1 | none |

### Sources opened

Module names and declaration names are the locators for the formal source; they have no printed theorem pages. All following OAI26lib comparisons use commit 25d68c0, read as text without executing its code.

| sampled target | locator inspected | result and limit |
|---|---|---|
| 0.13 | CoherentSheaves/BoundEval.lean, regular_eval; BoundFactor.lean, regular_factor_eval, bound_factor | coherent/FP, polarisation, dual regularity and uniform bound match |
| 8.2 | LaurentJets/Tile.lean, tile, vert_tile, X_tile, hor_tile, paint_tile | natural thickness and nonzero scale match the repaired statement |
| 8.3 | LaurentJets/Expansion.lean, Expansion, ExpansionLaw | algebraically closed form matches, subject to the separately recorded tilt-constant correction; the separably closed extension is the roadmap's argument |
| 8.5 | LaurentJets/Principal.lean, PartsSystem, PrincipalLaw | neutrality, kernel, image, thinning and naturality match the algebraically closed specialization |
| 9.3 | ThickenedCross/Adequate.lean, Adequate; GraphPP.lean, graph_defect | bounds, neutrality, thresholds and fitting match; full geometric proof-chain certification remains incomplete |
| 9.4 | LaurentJets/Tile.lean; BoundedGerbeExponent/Pack.lean, packing, digitMargin_match, splitBand_tip, splitBand_vertical | index direction and carry match; the coefficient scaling and integer margins are the roadmap's extension |
| 9.5 | BoundedGerbeExponent/Veil.lean, veil, veil_smul_horiz, horiz_prod, veil_le_twist; Row.lean, cost, word_horiz, word_correction | products, twist difference 6n²+n³, and correction match |
| 10.3 | FrobeniusGraphDetection/Spec.lean, Recovery | word restrictions, common coefficient tensor, pair sign and full graph test match |
| 10.4 | same, Vacuum, Vacuum.density, Charged | independence, span, evaluation, recovery, density and existential charged position match |
| 12.1 | FrobeniusGraphDetection/Adapt.lean, rich_pair, Rich.adapt | finite dimension and the filtration compatibility condition match; the graded-piece argument in the README proves the basis assertion |
| 13.1 | ThickenedCross/Symbols.lean, Symbols, stage | weights, thinning independence, spanning and nilpotence match; the constant c_Q is the roadmap's correction |
| 14.2 | UniformRankGap/Master.lean, Pushed, RowGap, RoundGap | quantification over gauges, matching margins and eventual Frobenius exponents match |
| 15.1 | BoundedGerbeExponent/PushLaw.lean, IsBase, PushLaw | coordinate push criterion matches; the source class retains Noetherian Y, while the roadmap gives a local-free argument for its broader version |
| 15.3 | BoundedGerbeExponent/Exponent.lean, BoundedExponent; UniformBound.lean, boundedExponent | uniformity in levels and positive rank matches; field and redundant-level corrections are explicitly recorded |
| 15.10 | BoundedGerbeExponent/UniformBound.lean, room | eventual bound has K = 82+52c; README supplies an explicit sufficient threshold |

StacksDualizing, Lemmas 47.9.1 (0A6R), 47.9.7 (0AM0) and 47.10.3 (0956), were also opened. They provide the extended Čech complex, flat excision with unchanged quotient, and the Noetherian module comparison used in addition 2.26. The source does not require finite generation of the module in the last comparison. The nonzerodivisor hypothesis eliminates degree-zero local cohomology; affineness of the complement eliminates its higher cohomology.

### Lean and pinned declarations

`lake env lean` on Suggested.lean returned exit 0, with only the warning at line 337 that detection_law uses sorry. A separate copy with `#check @name` for all 27 named declarations also elaborated with only that warning. The displayed types retain the field, algebra, finite-dimensional coefficient algebra, both finite nonempty indices, stage, positive density, charge and domination in the theorem; the detector is chosen before the slots. No needed hypothesis was found dropped. The definitions have real bodies and there is no set_option.

The only admitted theorem is detection_law. Separate one-tactic copies using simp, rfl and infer_instance all failed to close it. Thus none of those probes established padding. No exact single-library-lemma proof was identified; the complete library near-match audit remains unfinished.

The four opening headlines are principal law, detection law, board score gap and bounded exponent. Detection is stated in Lean. The module docstring explicitly names the other three and their missing geometric carriers, and also discusses expansion, geometric gap and push. It inserts no numerical substitute for these geometric statements. A complete independent search for every supposedly absent carrier remains unfinished.

| pinned declaration opened | file and line | content checked |
|---|---|---|
| Module.free_of_flat_of_isLocalRing | Mathlib/RingTheory/LocalRing/Module.lean:300 | finite flat modules over a local ring are free |
| TauCeti.IsStrictlyHenselianLocalRing | TauCeti/RingTheory/Henselian/Strict.lean:99 | henselian local ring with separably closed residue field; no perfectness assertion |
| AlgebraicGeometry.Scheme.Modules.isIso_pushforwardBaseChange_app_of_isAffineHom | TauCeti/AlgebraicGeometry/Modules/Quasicoherent/Pushforward/BaseChange.lean:147 | quasi-coherent module, affine morphism, arbitrary base change |
| AlgebraicGeometry.Scheme.Modules.isFiniteLocallyFree_pushforward | TauCeti/AlgebraicGeometry/VectorBundle/Pushforward.lean:236 | finite, flat, locally finitely presented map; finite locally free input |
| AlgebraicGeometry.Scheme.Hom.finrank_relativeFrobenius_of_smoothOfRelativeDimension | TauCeti/AlgebraicGeometry/Frobenius/Smooth.lean:95 | rank p^n under smooth relative dimension n |

### Suppliers and scheduling

Both checks returned exit 0:

```text
depcheck: 66 roadmaps, 235 edges, 0 problem(s)
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RankTestsAndBlockApproximation (#7661 at 1531293); PlanarPricesInPositiveCharacteristic (#7654 at 36ed10d)
sections: 0 finding(s) against 73c82ecef7e1 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| repaired 8.2 | SchemeAndStackFoundations §0.32, through its Layer 0 citation | package addition | yes | clauses (ii) and (iii) supply the positive-thickness argument; zero thickness is handled directly |
| 8.5 | SchemeAndStackFoundations §2.6 | main, TauCetiRoadmap/SchemeAndStackFoundations/README.md:4947 | yes | ample Serre vanishing applies to the coherent restriction kernel on the proper thick curve, giving the lift in clause (iii) |
| 8.5 | SchemeAndStackFoundations §2.26, through its Layer 2 citation | packages/RankGapsOnThickCrossesPartII/additions/two-lattice-sequence.md:1 | yes | exactness and naturality apply to the Noetherian thick curve with affine marked-point complement and the completed nonzerodivisors identified in README:432–440 |
| 9.3 | SchemeAndStackFoundations §2.6 | main, TauCetiRoadmap/SchemeAndStackFoundations/README.md:4951 | yes | coherent cohomology is finite over the field for the proper curve; the proper fibre-dimension bound at line 4956 gives vanishing above degree one |
| 15.1 | SchemeAndStackFoundations §0.33, through its Layer 0 citation | packages/RankGapsOnThickCrossesPartII/additions/frames-finite-direct-images.md:1 | yes | after the stated strict-henselian base change, the frames make the map finite locally free and of finite presentation; product frames and the projection formula give clause (iii) |
| 15.2 | SchemeAndStackFoundations §0.29 | main, TauCetiRoadmap/SchemeAndStackFoundations/README.md:2485 | yes | relative Frobenius is finite flat of rank p² for a smooth surface; its composition with the projection is absolute Frobenius, whose additional coefficient-field factor is retained in README:1689–1694 |
| repaired Layer 9 example | RankGapsOnThickCrosses §1.2 | board design, README:679 | yes | panel has integral proper D and rational marks; its global constants are k |
| 15.8 | RankTestsAndBlockApproximation §8.2 | pull request 7661, README:729 | yes | defines general vaults and working detectors; it does not require replacing the narrower filed premise |
| 15.3 | RankTestsAndBlockApproximation §8.7(b) | pull request 7661, README:858 | yes | provides the stronger exclusion, hence also the restored Ω |
| 15.3(ii) | PlanarPricesInPositiveCharacteristic §6.4(c) | pull request 7654 | yes | supplies a planar price system with Euclidean wires over every field |

The board-package index was read before resolving the base roadmap in `packages/RankGapsOnThickCrosses/design/README.md`. The open-head object search was run; its broad result was too large to constitute an exhaustive ownership audit. The scopes of all four closest roadmaps were read. Their shared objects are imported in the package rather than claimed as new foundations.

Overlap check: read RankTestsAndBlockApproximation, PlanarPricesInPositiveCharacteristic, PressureLawsAndTaggedPackets and ArithmeticTensorPricesPartII; slots, detector tests and vaults belong to RankTestsAndBlockApproximation; planar price systems in positive characteristic belong to PlanarPricesInPositiveCharacteristic; arithmetic tensor-price foundations belong to ArithmeticTensorPricesPartII; no shared owned construction was identified with PressureLawsAndTaggedPackets. The closest-main and result-heading lists supplied no additional entries.

Downstream use: detection law, 6 clauses: stage → 10.1; slots and scores → RankTestsAndBlockApproximation §8.1; vacuum and density → 10.4; charged family → 10.4; domination → 10.5; uniform test and score inequality → 12.4 and detection_law. Its Lean interface elaborates.

Downstream use: bounded exponent, 5 clauses: admissible family → 15.2; uniform κ and nonbad weight → 15.3; score gap → 14.3; exclusion scale → RankTestsAndBlockApproximation §8.7(b); unconditional planar existence → PlanarPricesInPositiveCharacteristic §6.4(c). R01 concerns the intermediate interface, not the strength of the supplied exclusion.

### Filed text and additional material

The identified departure is in the filed text, board issue 40651, §15(d), steps 8–9. The zero-thickness repair restores §8(b). The explicit algebraically closed “In particular” clauses in §§8.3 and 8.5 retain the corresponding filed targets alongside their separably closed extensions. The tilt-constant and imperfect-coefficient Frobenius-rank corrections remain recorded as FT1 and FT2. This does not certify every historical status and every clause of the remaining filed sections; those comparisons remain incomplete.

Filed text: 3 sections compared (§§8, 9 and 15, with the clause limits stated above); departures: R01.

Beyond the filed text: the general quasi-coherent two-lattice sequence, arbitrary-ring series decompositions, smooth completed-local-ring clause, finite locally free frame compatibility, separably closed geometric variants, scaled inflation and imperfect-field Frobenius ranks extend the filed presentation. The computations above test several of these extensions; they are not blanket certification of all their proof routes.

## Not verifiable

No requested source was unavailable. The Stacks source was obtained legally and added to the manifest. No missing-source request was needed.

This is not a completed acceptance certificate. The exhaustive statement-by-statement adversarial pass, every cross-roadmap supplier clause, the complete library near-match audit, the full proof chains for separably closed recovery and graph defects, and the full filed-text/status reconciliation remain unfinished. The source sample records which comparisons were actually made. The manuscript comparison and complete source-arrangement audit were not independently repeated in this round. These are limitations of this review, not additional findings or assertions that the material is inaccessible.

Automatic checks set aside as false positives: the overlap classification of SchemeAndStackFoundations §§0.32 and 0.33 as dependencies on an open revision. This package supplies different units with those numbers; C01 records the actual collision.

Source independence: the sampled formal statements and the additional stage, graph, score-gap and exclusion definitions were compared with OAI26lib, and three local-cohomology statements with StacksDualizing. OAI26lib supplies all 37 explicit target Locator paragraphs. No copied prose was identified in these comparisons; a complete passage count and contents-arrangement certification remain unfinished, as does a fresh comparison with OAI26TCD.

Research link: OpenAI (2026), OAI26lib, states boundedExponent in BoundedGerbeExponent/UniformBound.lean. The README's assembly discussion connects this detector and board-gap machinery to its Tate-conjecture programme for divisors on surfaces. The connection is reported on that basis, not as independent verification of the arithmetic assembly.

Scope: in scope by a maintainers' decision — Decision 1 (“Roadmaps whose headline targets and central notions”) covers the unrefereed OpenAI/math development carrying detection, score-gap and bounded-exponent interfaces. The subject is algebraic geometry and linear algebra. Local algebra, coherent cohomology and finite locally free direct images connect it to the pins; the broader geometric generalisations have the review limitations stated above.

## Source issues

- none

## For the human reviewers

- Suggested.lean adapts mathematical definitions from OpenAI/math, especially FrobeniusGraphDetection/Spec.lean. The manifest records Apache-2.0 provenance; attribution and licence obligations for these adaptations were not independently settled.
- The complete wording and arrangement audit remains unfinished. The formal-source text was accessible; this limitation is incomplete review work, not an unavailable-source claim.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "68583c01448a6d5bb52a3c5316e505dc5db2dbef", "job": "REV-PKG-RankGapsOnThickCrossesPartII~4", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-31"} -->
