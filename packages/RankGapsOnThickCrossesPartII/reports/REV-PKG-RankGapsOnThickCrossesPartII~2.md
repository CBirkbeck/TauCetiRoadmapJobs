<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41415#issuecomment-7917740457 -->
Review (codex) of 8f8ceed

Verdict: needs_changes

**Source independence:** statement comparisons were made with OAI26lib, OAI26TCD and the Stacks chapter. OAI26lib supplies all 37 explicitly labelled Locator paragraphs. The manuscript contents were read; they do not match this roadmap's layer sequence. The complete prose comparison, five additional prose samples and full arrangement audit against the formal collection remain incomplete; source independence is not certified.

**Research link:** the README and OAI26lib UniformBound.lean connect the board score gap and bounded exponent to OpenAI's 2026 Tate-conjecture development through SurfaceTate.Exclusion. This is a connection to algebraic geometry and the Tate conjecture, not independent certification of that downstream result.

**Scope:** in scope by a maintainers' decision — Decision 1 (“Roadmaps whose headline targets and central notions”) covers the unrefereed OpenAI/math development carrying detection, score-gap and bounded-exponent interfaces. The field is algebraic geometry and linear algebra; the inspected polynomial bases and finite locally free pushforward declarations connect it to the pins. Certification of every generalised geometric statement remains incomplete.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The monomial-basis supplier contract identifies substitution images with power subrings without the hypotheses that make them equal.

   A consumer following this contract would use the wrong scalar ring and rank. In `packages/RankGapsOnThickCrossesPartII/README.md`, the SchemeAndStackFoundations contract, lines 2252–2254, says that power series and Laurent series are free over “the subring of R-th powers” on the monomials with exponents below R. The actual addition, `packages/RankGapsOnThickCrossesPartII/additions/monomial-bases-rth-powers.md`, clauses (i)–(iii), instead uses the image of substitution fixing coefficients. Only clause (iv) identifies this image with actual powers, over a perfect field and for a characteristic power.

   For k = 𝔽₂(s), R = 2 and one variable u, substitution has image k[[u²]], with basis 1,u and relative rank 2. Actual squares form k²[[u²]]; the relative basis is 1,s,u,su and the rank is 4. In particular s cannot be a combination of 1,u over actual squares: its constant coefficient would have to belong to k². The addition's own final Check gives exactly this obstruction. Replace the contract's “subring of R-th powers” by “image of the substitution fixing coefficients and sending each variable to its R-th power”; state separately the perfect-field, characteristic-power identification in clause (iv). This gives rank 2 over the substitution image and rank 4 over actual squares on the same instance, without changing the addition or narrowing its generality.

**Summary.** Changes are needed because the supplier contract confuses power substitution with taking powers of coefficients. The four previous omissions have been repaired in the text, but the new supplier contract does not preserve the monomial-basis addition's hypotheses. There are two small corrections and no format notes. Elaboration and both scheduling checks pass; the verification recorded below is partial, not a completed acceptance audit.

## C01 — Two supplier section numbers collide with an open addition.

The second to merge renumbers its addition and its citations. This package's `additions.json` assigns SchemeAndStackFoundations §§0.32 and 0.33 to monomial bases and frames. Pull request 4629 assigns those numbers to G-rings under strict henselization and universal injectivity, respectively: `TauCetiRoadmap/SchemeAndStackFoundations/README.md`, lines 2662 and 2680 at that head. These are different objects, not a dependency of this package on that revision. Keep both additions, and update this package's citations if it merges second.

## C02 — The nilpotence explanation should distinguish reading a larger bag from moving support to a smaller bag.

In the Check of §11.1, `packages/RankGapsOnThickCrossesPartII/README.md`, line 979, “λ_i raises mass” is ambiguous against the displayed definition at line 960. The expression at bag a reads the input at the larger bag a+z, but an input supported at a+z is sent to support at a. Say “each application reads bags of strictly greater mass, so q successive applications vanish.” Equivalently, describe the operator as lowering support mass. For q=2 and one weight-one symbol, an input supported at {z} maps to the empty bag, and the next application is zero; the nilpotence conclusion stays unchanged.

## Verified sound

The README, Lean file, metadata and addition files were not edited. The source service added the missing Stacks chapter under the existing historical key `StacksDualizing`; existing manifest entries were left unchanged. The topic and `core = true` agree with the algebraic-geometric subject.

Previous findings were checked first:

| previous finding | status | repaired passage read |
|---|---|---|
| F01, ownership of the two general inputs | repaired | `additions.json` now names `"supplier": "SchemeAndStackFoundations"` for all three additions. README lines 2249–2256 cite §§2.26, 0.32 and 0.33. R01 is a new mismatch between the contract and the addition, not a recurrence of consumer ownership. |
| F02, smooth completed local rings | repaired | Addition §0.32(iv): “X a k-scheme that is smooth of relative dimension d at a k-rational point x”; it states the completed power-series identification, perfectness, the characteristic-power hypothesis and the rank R^d. |
| F03, frames and compatibility | repaired | Addition §0.33 states that “the products b_d·e_i form a frame of f_*M”; it also states the projection and base-change coordinate identities. README §15.1(iii), lines 1587–1593, carries the sheaf form. |
| F04, manuscript comparison and assembly | repaired as textual omissions | The Scope section now retains the workspace, one-row, error and thickness bounds and sixteen comparison bullets. The paragraph beginning “Relation to the library's assembly” names the seven inputs and their grouping. The two manuscript statement comparisons were checked; the entire assembly proof was not certified. |

The additions' elementary routes have the right mathematical shape: residue classes of exponents for power substitution, étale coordinates and completion at a rational smooth point, product frames under restriction of scalars, and local cohomology with supports for the two-lattice sequence. The last uses the nonzerodivisor hypothesis to remove degree-zero local cohomology and affineness to remove higher cohomology of the complement. It does not assert the sequence for a higher-dimensional puncture without the principal-support hypothesis.

The following computations were made directly from the displayed definitions. They test the indicated clauses, not the entire geometric theorems.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| addition 0.32 and supplier contract | k=𝔽₂(s), R=2, one variable | substitution rank 2, actual-square rank 4; coefficient of u⁰ in a combination of 1,u over squares lies in k², whereas s∉k² | contract conflates two rings | R01 |
| addition 0.32(i),(iv) | affine plane over perfect characteristic-2 k | residues (0,0),(1,0),(0,1),(1,1); basis 1,u,v,uv, rank 4=2² | agrees | none |
| addition 0.32(ii) | k[x]/x⁴ over k[x²]/x⁴ | dimensions 4 and 2, relative basis 1,x; 4=2·2 | agrees | none |
| addition 0.32 negative control | k[x]/x⁵ over k[x²]/x⁵ | dimensions 5 and 3; 5 is not a multiple of 3 | not free | none |
| addition 0.33; 15.1 frame clause | B=k[t][u]/u², M=B² | e₁,ue₁,e₂,ue₂ give rank 4=2·2; modulo t the same four basis vectors; tensor with the framed unit gives I₄ | agrees | none |
| addition 2.26; principal-law model | P¹, S={∞}, E=O and O(−2∞) | k[u⁻¹]+k[[u]]=k((u)); replacing the second lattice by u²k[[u]] leaves precisely ku; (h⁰,h¹)=(1,0),(0,1) | agrees | none |
| addition 2.26 nonreduced model | double line | constant quotient 0; nilpotent quotient k((u))/(u⁻¹k[u⁻¹]+k[[u]])=0; kernel dimension 1 | χ=1 | none |
| 0.13 factorisation | P¹, L=O(1), M=O, a=1 | x(ax+by)+y(cy)=ax²+bxy+cy² | agrees | none |
| 8.2 carry | R=2, digit (1,1), input t⁻¹ | output xt⁻¹ has horizontal order 0; input order −1 equals m−c at m=0,c=1 | carry necessary | none |
| 8.2 dimensions | n=w=1, two marks | source 4·1·1·2=8; target 2·2·2=8; empty marks give 0=0 | agrees | none |
| 9.1 tips | n=1,w=2,m=1 | tip(t⁻¹)=π₂(1)=1; tip(t)=π₂(t²)=0 | agrees | none |
| 9.3 fitting control | n=w=1,m=2 | t⁻¹ lies inside(2), tip=π₁(t)=0, vertical order −1<0; fitting requires 3≤1, false | negative control works | none |
| 10.1 stage | C=k[ε]/ε², char k=2, q=2 | ideal²=0; F(a+bε)=a, F(ε)=0; symbol weight 1 satisfies 0<1<2 | agrees | none |
| 10.2 graph span | singleton index, H⁺₀=C, other H⁺=k,V=0 | F(C)k=k, codimension 1; replacing F by id gives C, codimension 0 | detects F | none |
| 10.5 dimensions | C=k[ε]/ε², H=k·1, singleton index | dim₁(H)=dim₂(H)=1; dim₁(C)=1, dim₂(C)=2 | agrees | none |
| 11.1 bag shift | q=2, one symbol, input w({z})=1⊗1⊗1 | λ₀w(∅)=ε⊗1⊗1≠0; λ₀w({z})=0; λ₀²w=0; support mass 1→0 | nilpotence agrees; direction needs clarification | C02 |
| 11.1 sign convention | q=3, w supported at {z}, v=λ₀w | ν₀w=w+v; u₀⁻¹w=w+2v; v≠0 over 𝔽₃ | distinct, as claimed | none |
| 11.2–12.4 detection toy | C=k, q=2, no symbols, singleton indices | 6 cross+2 pair+1 full relations; raw=10; padding=2/1; answers=1/1; ranks=11/10; ρ=1 | 10+1³=11 | none |
| 12.1 adapted-basis control | k², F₁=k(1,1), P=k(1,0), Q=k(0,1) | dim((P+F₁)∩(Q+F₁))=2; dim((P∩Q)+F₁)=1 | excludes the three-line obstruction | none |
| 12.3 price count | C=k[ε]/ε²,H=k·1 | prices 2 and 1; counts at thresholds 1,2 are 2,1; dim(H+ideal)=2, dim H=1 | agrees | none |
| 13.2 symbol threshold | K₀=3, i=5,6 | floor(i/2)−K₀ is −1,0; A≥6 puts i≥A in the nonnegative range | threshold clause only | none |
| 14.3 scale | q=2,m=1,n=6,s=103 | 6⁴⁰≤2¹⁰⁴≤6⁴¹; 6³≤2¹⁰³; for ρ=1/4, ρ³=1/64 | scale and density clauses only | none |
| 15.3 trivial level | N=1 | g=1, badness false at x=1; 0<abs(1)=1≤κ when κ≥1 | boundary only | none |
| 15.5 matching | R=2, I of size 3, b=0 | digit margin has 1 of 4 entries equal to 1; transferred margin has 3 of 12; constant margin has 0 of 4 | matching and nonmatching claims agree | none |
| 15.7 low letter | h=w=1,a=b′=0 | weight t⁻¹ has horizontal order −1; π₁(t⁻¹)=0 | framing's low-degree condition remains necessary | none |
| 15.10 scale | n=6,d=m=3,w=6,c=0,R=6⁴⁰ | K=82; R²=6⁸⁰≤6⁸²; 6n²+n³=432≤1296; size LHS/R=6²⁵≤6⁴⁰; catalogue bound=1 | agrees | none |

Elaboration of `Suggested.lean` from the pinned content checkout returned exit 0 with exactly one warning, `declaration uses sorry`, at line 337. A separate copy with `#check @name` for all 27 named declarations also elaborated. The headline retains finite-dimensional C, both nonempty index types, the stage, positive density, charge and domination, with the detector quantified before the slots. Definitions have real bodies; there is no `set_option` or sorry-valued data.

The only admitted theorem is `detection_law`. A closing one-tactic probe with `simp`, `rfl` and `infer_instance` failed. No padding declaration was established by this probe. An exhaustive search for a single existing library theorem proving it was not completed.

The four opening headlines are the principal law, detection law, board score gap and bounded exponent. Detection is stated in Lean. The module docstring explicitly names the other three and their missing geometric carriers; it also discusses expansion, geometric gap and push laws. The claimed absence of all those carriers from both pins was not exhaustively audited.

Pinned declarations opened include:

- `Mathlib/RingTheory/LocalRing/Module.lean`, line 300, `Module.free_of_flat_of_isLocalRing`: finite generation and flatness over a local ring imply freeness.
- `TauCeti/RingTheory/MvPolynomial/Expand.lean`, lines 257–268, `TauCeti.MvPolynomial.basisExpand`: the scalar structure is induced by expansion, not arbitrary Frobenius on coefficients.
- `TauCeti/RingTheory/Polynomial/ExpandBasis.lean`, lines 89–98, `TauCeti.Polynomial.expandBasis`: positive exponent and the same substitution scalar structure.
- `TauCeti/AlgebraicGeometry/VectorBundle/Pushforward.lean`, lines 233–255, `AlgebraicGeometry.Scheme.Modules.isFiniteLocallyFree_pushforward` and the characterisation of finite locally free morphisms: the locally finite presentation hypothesis is present, as in addition §0.33.

The mechanical checks returned:

```text
depcheck: 66 roadmaps, 235 edges, 0 problem(s)
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RankTestsAndBlockApproximation (#7661 at 1531293); PlanarPricesInPositiveCharacteristic (#7654 at 36ed10d)
sections: 0 finding(s) against c1c913c51960 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Supplier comparisons actually completed in this round:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| addition 2.26 | SchemeAndStackFoundations §2.6 | main, line 4913 | yes | affine vanishing |
| addition 2.26 | SchemeAndStackFoundations §2.7 | main, line 4989 | yes | localisation, excision, module comparison and flat excision |
| addition 0.32 | SchemeAndStackFoundations §0.8 | main, line 699 | yes | étale coordinates; the completed-ring consequence is supplied by the new unit's route |
| addition 0.33 | SchemeAndStackFoundations §0.4 | main, line 362 | yes | quasi-coherent direct images |
| 8.2 | SchemeAndStackFoundations §0.32 | package addition | yes | substitution images, not the unrestricted power-subring wording in the contract |
| 8.5 | SchemeAndStackFoundations §2.26 | package addition | yes | exact sequence with affine complement and the local nonzerodivisors |
| 9.3 | SchemeAndStackFoundations §2.6 | main, line 4913 | yes | finite-dimensional coherent cohomology for proper schemes over k and vanishing above the fibre dimension; D_n is proper of dimension 1 |
| 15.1 | SchemeAndStackFoundations §0.33 | package addition | yes | product frames and coordinate compatibility |
| 15.2 | SchemeAndStackFoundations §0.29 | main, line 2458 | yes | relative Frobenius of a smooth scheme of relative dimension 2 is finite flat of rank p²; the absolute map factors through the Frobenius twist |

The open-roadmap object search was run for two lattices, monomial bases, finite locally free frames and recovery. The closest-roadmap scopes were read. The collisions in C01 are numbering collisions with different objects; they do not supply this package's new units.

Overlap check: read RankTestsAndBlockApproximation, PlanarPricesInPositiveCharacteristic, PressureLawsAndTaggedPackets and ArithmeticTensorPricesPartII; slots, detector tests and vaults belong to RankTestsAndBlockApproximation; positive-characteristic planar prices belong to PlanarPricesInPositiveCharacteristic; arithmetic tensor-price foundations belong to ArithmeticTensorPricesPartII; no shared construction was identified with PressureLawsAndTaggedPackets. The closest-main and result-heading lists supplied no additional entries.

Downstream use: detection law, 6 clauses: stage → 10.1; slots and scores → RankTestsAndBlockApproximation §8.1 and the explicit Lean definitions; vacuum and density → 10.4; charged family → 10.4; domination → 10.5; uniform test and inequality → 12.4 and `detection_law`. The Lean interface was elaborated; the supplier's full current-head comparison remains incomplete.

Downstream use: bounded exponent, 5 clauses: admissible family → 15.2; uniform κ → 15.3; board score gap → 14.3; exclusion scale → RankTestsAndBlockApproximation §8.7(b); unconditional planar input → PlanarPricesInPositiveCharacteristic §6.4(c). This records the providers the README names, not certification of every dependency in their proof chains.

Filed text: 3 sections compared in detail (§8 Needs, §15 Needs, §16 of board issue 40651); departures: none established in those repaired passages. A complete section-by-section fidelity audit remains outstanding.

## Not verifiable

This review does not certify every statement, every supplier citation, every source-proof step or the full filed specification. In particular, the prior report's uncomputed summaries have not all been replaced by a full adversarial review here. These are incomplete checks, not claims that the texts are unavailable, and not additional findings.

The seeded-source comparisons completed or partially completed are:

| target | source opened | extent |
|---|---|---|
| 0.13 | OAI26lib, CoherentSheaves/BoundEval.lean, regular_eval; BoundFactor.lean, regular_factor_eval and bound_factor | constants, dual regularity and factorisation statements compared |
| 8.2 | LaurentJets/Tile.lean, tile, vert_tile, X_tile, hor_tile, paint_tile | formula, carry and order statements compared |
| 9.1 | ThickenedCross/Tip.lean, Margin.lean, SlotDefs.lean | definitions of tips, matching and W-detection compared; complete Warp/WarpRel comparison outstanding |
| 9.3 | ThickenedCross/GraphPP.lean, graph_defect | algebraically closed form and hypotheses compared; full adequacy proof and separably closed extension not certified |
| 10.1, 10.2, 10.5 | FrobeniusGraphDetection/Spec.lean | stage, pair/graph relations, normalisations and inequality directions compared |
| 12.3 | FrobeniusGraphDetection/Gap.lean located | full Price/Match proof comparison outstanding |
| 13.2 | ThickenedCross/SymbolExists.lean, symbols_of_scalar; EvaluationRecovery/Results.lean, RecoveryLaw | statement-level comparison; source assumes algebraic closure, expansion, evaluation-goodness and all three fitting conditions; full generalised proof outstanding |
| 14.3 | UniformRankGap/Master.lean, MasterGap | constants and quantifier order compared; full assembly outstanding |
| 15.1 | BoundedGerbeExponent/PushLaw.lean, IsBase and PushLaw | source's Noetherian form compared; sheaf compatibility supported by addition, full cochain proof outstanding |
| 15.3 | BoundedGerbeExponent/Exponent.lean; UniformBound.lean, boundedExponent | quantifiers and four source class assumptions compared |
| 15.5 | BoundedGerbeExponent/Transfer.lean, Stitch and Transfer | twist/scaling and matching direction compared; existence proof not fully checked |
| 15.7 | BoundedGerbeExponent/Letters.lean, weight and transMatrix | affine formula and low-degree control compared; full read-out proof outstanding |
| 15.10 | BoundedGerbeExponent/UniformBound.lean, room | eventual bound and the explicit sufficient threshold compared |

OAI26TCD Theorem 5.1, printed p.25, and Corollary 7.2, printed p.38, support the restored comparison statements. Their workspace and error bounds agree with the README. Stacks, Dualizing Complexes, Lemmas 47.9.1 (0A6R, printed p.14), 47.9.7 (0AM0) and 47.10.3 (0956) support the extended Čech complex, flat excision and module comparison used in addition §2.26. The source service fetched that chapter legally and added its manifest entry.

Automatic checks set aside as false positives: the six `Stage.*` names reported as absent from the libraries are this package's declarations and elaborated successfully; SchemeAndStackFoundations §2.26 is a supplied addition; the two §0.32/§0.33 open-revision matches concern different subjects, as C01 records.

Source independence: statement comparisons were made with OAI26lib, OAI26TCD and the Stacks chapter. OAI26lib supplies all 37 explicitly labelled Locator paragraphs. The manuscript contents were read; they do not match this roadmap's layer sequence. The complete prose comparison, five additional prose samples and full arrangement audit against the formal collection remain incomplete; source independence is not certified.

Research link: the README and OAI26lib UniformBound.lean connect the board score gap and bounded exponent to OpenAI's 2026 Tate-conjecture development through SurfaceTate.Exclusion. This is a connection to algebraic geometry and the Tate conjecture, not independent certification of that downstream result.

Scope: in scope by a maintainers' decision — Decision 1 (“Roadmaps whose headline targets and central notions”) covers the unrefereed OpenAI/math development carrying detection, score-gap and bounded-exponent interfaces. The field is algebraic geometry and linear algebra; the inspected polynomial bases and finite locally free pushforward declarations connect it to the pins. Certification of every generalised geometric statement remains incomplete.

## Beyond the filed text

The additions generalise the two-lattice sequence to the stated Noetherian/quasi-coherent setting, extend the frame compatibility to finite locally free tensor factors and arbitrary base change, and include explicit smooth-completion and imperfect-coefficient controls. Their precise hypotheses matter; R01 preserves that distinction in the supplier contract.

## Source issues

- none

## For the human reviewers

- The full wording and arrangement audit against OAI26lib is unfinished. Its cached modules were read as source text; no external formal development was built or executed.
- `Suggested.lean` adapts structures and formulas from openai/math, notably FrobeniusGraphDetection/Spec.lean. The manifest identifies Apache-2.0 provenance; attribution and licence obligations for the adapted declarations have not been independently settled.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "8f8ceedbdad187869227f0a17c6ab4e88ad81bd5", "job": "REV-PKG-RankGapsOnThickCrossesPartII~2", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-4"} -->
