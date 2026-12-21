<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40743#issuecomment-7917014652 -->
Review (codex) of a0b3334

Verdict: needs_changes

> [!WARNING]
> **Possibly out of scope.** Algebra and linear algebra. OAI26lib is OpenAI's 2026 formal repository and OAI26TCD its unrefereed preprint. Decision 1 covers the theory carried there, including its research role and contact with native linear algebra. The finite-field extractor headline is explicitly an extension absent from that formal source; no refereed source has been established for it. This repeats the unresolved human scope question, not a mathematical finding.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 21 passages compared with 2 sources (the 15 sampled targets, 5 further numbered sections and the manuscript comparison); no copied prose or reused tables found. Largest share OAI26lib, 28 of 28 numbered-target Locator paragraphs. Its module organisation and OAI26TCD's contents and §11 were compared: the six-layer organisation is independent, and §§5.7 and 6.4 require goodness before frame gluing and extraction. The formal source has modules rather than a book contents sequence.

**Research link:** OpenAI (2026), OAI26lib's extraction theorem and OAI26TCD §11, Proposition 11.3 and Lemma 11.6 connect frames and tuple comparisons to compression of jets and the manuscript's divisor-class programme. The README and the read source distinguish the formal-code theorem from the manuscript's geometric version.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The two supplier additions are still described but not delivered.

   An implementer cannot resolve the supplier sections used by the corner proofs. In `packages/RankTestsAndBlockApproximationPartII/design/README.md`, §§2.3–2.5 use DeformationAndDerivedPatchingAlgebra §7.11 and ZeroDimensionalIdeals §2.5; their Needs lines at 184, 217 and 236 name only the existing layers. The contracts at lines 866–889 give the intended statements, but `TauCetiRoadmap/DeformationAndDerivedPatchingAlgebra/README.md` still ends Layer 7 with §7.10 (line 1566, followed by Layer 8 at 1597), and `TauCetiRoadmap/ZeroDimensionalIdeals/README.md` still ends Layer 2 with §2.4 (line 285, followed by Examples at 309). This package has neither `additions.json` nor the two addition units. Its `design/plan.json` retains the gap prerequisites at lines 231, 294 and 359.

   Re-raised: F01. The repair disputes delivery at this stage and made no change. That explains why the files are absent, but it does not supply the missing sections or satisfy this review's explicit no-gap rule. The smallest substantive repair remains delivery of the two stated units at the designated ends of the supplier layers, with the addition records and required signature, followed by exact section citations in the Needs lines and removal of the gap prerequisites. Keep the general statements and direct corner proofs. The test instances below remain valid: lengths 1, 3, 4 against bounds 2, 4, 4 over ℤ/9; and the three-variable maximal ideal of dimension 7 with annihilator of dimension 1. This is a delivery finding, not a new objection to those results. If the repair lane cannot create the files, a maintainer must resolve that restriction; another unchanged repair cannot settle this finding.

**Summary.** Possibly out of scope: the finite-field extractor extension has no established refereed source and is absent from the formal development covered by the maintainers' decision. The previous supplier-delivery finding remains unresolved; the mathematical statements themselves survive the sampled source and adversarial checks. There is one P2 finding, one small correction and no format notes. The conflict between design-stage delivery permissions and the no-gap acceptance rule needs a human decision.

## C01 — The overview omits the filed programme's two end goals.

The overview describes extraction and mentions the Tate manuscript, but does not tell a reader the ultimate statements this supplier serves. The filed text's “Why it matters for the library”, board issue 40600, names divisor classes spanning Frobenius-fixed H²(1) for smooth projective schemes of dimension at most two over finite fields, and the BSD statements for abelian varieties over global function fields, both under named inputs in DivisorClassesOnSurfacesOverFiniteFields. The Summary at README lines 3–19 names neither the latter result nor that roadmap. Add an opening sentence naming those two goals with their conditional status and the extraction-to-jet-compression link; retain the existing explanation of the objects. This is the end-goal omission rule, not a finding about statement fidelity or section layout.

## Verified sound

The sole previous finding, F01, is **not repaired**. There is no repaired passage to quote: the contract still says “Section this roadmap adds” at lines 866 and 882. The underlying restored statements remain present: “with equality exactly when (m_1, …, m_n) is a basis of M” at line 868, and the reflected-monomial annihilator and free-module test at lines 886–888. There were no previous small corrections or format notes. The repair added no mathematical passage, so there is no changed-text adversarial subset. I re-read the design and the fifteen new sampled targets; unchanged computed rows of the earlier review are retained as incremental evidence, not presented as fresh computations.

The design extends Part I rather than re-planning its rank-test theory. The mathematical routes preserve arbitrary characteristic, including 2 and 3. Finiteness is attached to dimensions, positivity to cancellation of mB, middle laws to extensions, and nonemptiness to reverse descent from copies. The finite-field extension is distinguished from the formal source's infinite-field theorem. No executable algorithm, copied source block, machine path, sorry'd data or option override was found in the design. The two missing additions are the blocking exception to the supply audit.

### Source sample

All fifteen sampled targets were compared with the cached text at commit 25d68c071b4859f800ddbe07a3d51f37830104d2. Paths below are in OAI26lib, `lean/OAI/AlgebraicGeometry/FunctionFieldBSD/RankTests`. These are declaration locators in formal source files, not printed theorem or page numbers. No additional author-marked unverified locator was found. Existing cached files sufficed; the manifest was unchanged.

| target | source locator opened | hypotheses and comparison |
|---|---|---|
| 1.1 | Extraction/Frame.lean, simultaneous, lines 33–37 | Source assumes infinite field, finite-dimensional domain and a chosen index. README identifies these restrictions and supplies its stronger cardinal-avoidance argument separately. |
| 2.1 | Codes.lean, Corner, Laws, Size, Hom, lines 39–91; Extraction/Corner.lean, coarse and morphisms | Bare corners have no laws or finiteness; Size includes finiteness, Laws includes commutation and nilpotence. Quotient and coarse-power directions agree. |
| 2.2 | Extraction/Corner.lean, Laws.generate, lines 60–78 | Head surjectivity suffices, without finite-dimensional source or target. |
| 2.5 | Extraction/Corner.lean, Laws.coarse_bij, lines 237–249 | Both spaces finite-dimensional; coarse-head surjectivity and dimension equality retained. |
| 3.1 | Codes.lean, Setup and Allowed, lines 15–33 and 99–102; Extraction/Taper.lean, b_pos through Allowed.le | All five parameters, positivity, antitone condition and budget agree. README proves its stronger b ≥ 2 explicitly. |
| 4.2 | Extraction/Extension.lean, ExactRows.right, correct, good, Ext.good, lines 79–190 | Quotients initially right exact; correction uses first-term goodness; middle goodness additionally needs middle laws. |
| 4.3 | Extraction/Sum.lean, Direct, Direct.good, Hom.Iso.direct, direct_pi | Finite index, bijective assembly on sections and corners, summed ranks. |
| 4.4 | Extraction/Proof.lean, Iter.good, lines 135–138 | Base multiplicity 1; additive step uses the laws in Iter. |
| 5.2 | Extraction/Strips.lean, Good.sq_dim, blank, Strips, query, Good.blank, Good.strip_dim, Good.query, Good.coarse_zero, Hom.query | Memory dimension, strip bound, weight-zero surjectivity, low-coefficient vanishing and naturality match. Finite products of blanks identify with the stated finite direct sums. |
| 5.3 | Extraction/Frame.lean, Frame, Good.frame, lines 64–76 | Goodness is part of a frame. Source existence is over infinite fields; finite-field existence is explicitly an additional deduction from 1.1. |
| 5.4 | Extraction/Frame.lean, root, sections_bij, synth_bij, coeff, tuple, frames, lines 81–149 | The inverse synthesis map is used in the correct direction. Dimension is rP²; low letters vanish. |
| 5.5 | Extraction/Frame.lean, compare, Hom.Preserves.op, lines 151–184 | p need not be linear. The hypotheses constrain it on the needed inputs; injectivity of synthesis proves the conclusion. |
| 5.6 | Extraction/Near.lean, Link.memory, blank, cost_bound, test, bill_bound, near, Frame.near_of_agrees | Equal rank, one-sided common-section codimension, and the single aggregate error map agree. No infinite-field binder is used here. |
| 6.1 | Extraction/Proof.lean, Iso.times, Near.pre, trivial_iso, prod_comm, assoc, copies_sum, SES.times, lines 31–82 | Products, order of maps, spectator's zero injection and identity projection agree. |
| 6.3 | Extraction/Proof.lean, Iter.desc, lines 140–150 | A supplied frame suffices over every field. The Infinite binder starts at line 157, after this theorem. |

Additional source comparisons covered §§2.3, 2.4, 3.2, 4.1 and 6.4, including the restricted source forms of staircases/tails and the source's extraction instance. OAI26TCD §11, printed pp. 52–56, was read for the comparison: Definition 11.1 and Lemma 11.2 at p. 53, Proposition 11.3 at p. 54, and Definitions 11.4–11.5 and Lemma 11.6 at p. 55. Printed running heads confirm the page numbers. These manuscript statements are compared, not imported as proofs of the formal-code theorem.

### Adversarial values

Write A(m,B) = k[x,t]/(x^m,t^B). Rows using split good codes are conditional structural tests on such codes; the dimensions are exact consequences of the stated free corners, not a claim to have constructed enormous matrices. The two-dimensional comparison row tests the coordinate identity used in §5.5. Monomial rows were independently enumerated.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 | Two coordinate quotients of F₃², diagonal U; three line quotients of F₂² | On U both restriction ranks are 1 = target dimension; every F₂ candidate line has restriction rank 0 to one quotient instead of 1 | Cardinal hypothesis excludes the failure; empty I and n=0 give 0 | none |
| 2.1 | A(2,3); k⁴ with x=t=0; m=0 | Box has 6 = 2·3 monomials, xt²≠0 and x²=0; zero-action head dimension 4 > 1; zero bound gives ring and corner dimension 0 | Strict box and head bound work | none |
| 2.2 | A(2,2), f(1)=1 or x | Head ranks 1 and 0; synthesis image dimensions 4 and 2 versus target 4 | Head-surjectivity hypothesis is substantive | none |
| 2.3 headline | A(2,3)²; m=0,r=1 | Head dimension 2, synthesis source and target 12; degenerate head dimension 0 ≠ 1 | Positivity retained | none |
| 2.4 headline | κ=(0,1) in A(2,2); κ=(3,1,5) in A(3,4) | Hulls (0,0),(3,1,1); ideal dimensions 4,7; quotient dimensions 0,5 equal hull sums 0,5, not raw sums 1,9 | Hull formula and both membership directions agree | none |
| 2.4 tails | A(3,4), n=0,1,2,3,4,5 | Quotient dimensions 0,1,4,9,12,12 = min(n,3)min(n,4) | Beyond-window formula works | none |
| 2.5 | A(4,4), P=a=b=2, V=span{1,x,t,xt} | 16 distinct exponent pairs (2i+u,2j+v); source and target dimensions 16 = 2·2·4 | Coarse synthesis bijective; zero parameters give 0=0 under dimension hypothesis | none |
| 3.1 | d=2,c=0,h=1,L=14,N=1 | b=58, P=m=3364, B=47096, s=23548; ds=47096=B; last-row budget 40370 > 12P=40368 | Subtractions and denominator safe | none |
| 3.2, 4.1 headline | Free corners, no sections; zero code; correction mod x² in characteristic 3 | First fails interpolation with quotient dimension 3364 and image rank 0; zero code gives 0=0; (1+x)−x=1 while addition leaves error 2x | Goodness stronger than size; correction sign works | none |
| 4.2 | Split extension of corner ranks 1 and 2; nonsplit A(4,2) between A(2,2)'s | Split head dimensions 1,3,2 and full dimensions mB,3mB,2mB; nonsplit middle x² has rank 4 while end x² ranks are 0 | Rank addition works; exactness alone does not give laws | none |
| 4.3 | Empty, one, two summands of rank 1 | Ranks 0,1,2; memory dimensions 0,P²,2P²; empty sum 0 | Finite-product boundary agrees | none |
| 4.4 | Iteration of one, two, three copies | Multiplicities 1,2,3; ranks r,2r,3r = n·r | No multiplicity-zero constructor | none |
| 5.1 | Minimal setup; H,a=0,j=0 and V,a=1,j=0 | H cutoffs 40310,6728,0,0; V cutoffs 58,58,58,46864; both sum 47038, plus taper 58 equals 47096=ds | Payer and weight conventions agree | none |
| 5.2 | N=1 and N=2, other minimal parameters, r=1 | Memory dimensions 11316496 and 181063936; strip bounds 11511608 and 182624832; excesses 195112 and 1560896 = bP | Query target and strip count consistent | none |
| 5.3 | d=2, field F₄; rank-zero code | Weight-zero site counts 2 and 3, both <4; zero queries 0→0 have rank 0=target dimension | Cardinal route applies; rank-zero frame exists over every field | none |
| 5.4 | Minimal setup, rank 1 | Memory 11316496; alphabet size 28; coarse synthesis dimensions 14·11316496 = 158430944 = mB; h=1 low coefficient op(i,0,0)=0 | Dimension and low-letter convention agree | none |
| 5.5 | Coordinate comparison: p swaps axes, A=[[0,1],[0,0]], B=pAp⁻¹, v=(1,2) over Q | p(Av)=(0,2)=B(pv); choosing B=0 instead gives (0,0)≠(0,2) | Intertwining is a substantive identity; the source proof derives it from expansion hypotheses | none |
| 5.6 | N=1,2 with minimal b; r=1 | Aggregate bill bounds 11316496,90531968; N·bill=11316496,181063936 = rP²; errors 1,1/2 | Correct error normalisation, including nontrivial N=2 | none |
| 5.7 | Split extension of two rank-one framed codes | Memory dimensions P²,2P²,P²; projection kernel P² = inclusion image P² | Gluing dimensions agree | none |
| 6.1 | Tuple dimension 2, I of size 1, J of size 2; spectator dimension 3 in split 1→3→2 | Copies dimension (1+2)·2=6=2+4; spectator sequence dimensions 1,6,5 with kernel 1=image 1 | Product and spectator directions agree | none |
| 6.2–6.3 | Split iterations with 1,2,3 factors; empty-copy countercontrol | Descent witnesses have sizes 1,2,3 and added error 0; allowing size 0 would replace every v by dimension 0 | Nonempty witness and one-time cost retained | none |
| 6.4 headline | N=2,d=2,F₄; rank-zero code | 2,3 query sites <4; bill 90531968 = P²/2; zero tuple dimension 0=0·P² | Finite-field deduction and extractor normalisation agree | none |
| 6.5 | e=1/3,N=2; two copies and empty family | e+1/N=5/6; two-copy memory 2rP²; empty memory 0 with no nonempty reverse witness | Additive cost and copy hypothesis agree | none |
| R01 length statement | A=ℤ/9; M=ℤ/3,A×ℤ/3,A² | Lengths 1,3,4 against generator bounds 2,4,4; kernel lengths 1,1,0 | Equality precisely in the basis case | deliver addition |
| R01 algebra form | F₄ as algebra over F₂; empty generators | Length 1 ≠ dimension 2 without residue identification; empty generators give 0=0 | Stated hypotheses exclude the countercontrol | deliver addition |
| R01 monomial statement | e=(2,2,2), ideal (x,y,z) | Box 8, ideal 7, quotient 1, annihilator basis xyz of size 1; rank-two quotient 2=2·1 | Reflection and common-kernel test agree | deliver addition |
| R01 monomial statement | e=(2,3,2), ideal (xy,y²,z) | Box 12, ideal 9, quotient 3; annihilator basis y²z,xyz,xy²z, size 3; rank-two quotient 6 | Unequal exponents agree | deliver addition |
| R01 extremes | Ideals 0 and A in A(2,2); no variables; ideal (x−y) | Ann dimensions 4 and 0; empty box product 1=dim k; Ann(x−y)=span{x+y,xy}, dimension 2, only one monomial | Empty cases and monomial restriction agree | none |

### Supplier resolution and ownership

Main was read at c1c913c51960. Part I was read through the roadmap service at pull request 7661, head 1531293. Its §§1.1–1.3 supply exactly the tuple, nearness and approximability interfaces used here, including symmetry, non-invariant common subspaces and nonempty-copy descent. It expressly leaves code extraction to Part II. The planned addition statements have not become supplier statements merely by being written in this consumer's contracts.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | ZeroDimensionalIdeals §2.5 | no | no | Prose comparison; direct two-variable route is present. R01. |
| 2.3 | DeformationAndDerivedPatchingAlgebra Layer 7 / §7.11 | layer only | no | Existing §7.5 has local freeness and nilpotent Nakayama, not this finite-length equality test. R01. |
| 2.4 | ZeroDimensionalIdeals Layer 2 / §2.5 | layer only | no | Existing §2.4 has joint eigenvectors, not the general reflected-monomial theorem. R01. |
| 2.5 | DeformationAndDerivedPatchingAlgebra Layer 7 / §7.11 | layer only | no | R01. |
| 3.4 | RankTestsAndBlockApproximation §1.1 | yes | yes | Tuples and maps. |
| 3.5 | RankTestsAndBlockApproximation §§1.1–1.3 | yes | yes | Carriers and all five closure rules. |
| 5.4 | RankTestsAndBlockApproximation §1.1 | yes | yes | Tuple carrier. |
| 5.5 | RankTestsAndBlockApproximation §1.1 | yes | yes | Intertwining maps. |
| 5.6 | RankTestsAndBlockApproximation §1.2 | yes | yes | Nearness. |
| 5.7 | RankTestsAndBlockApproximation §1.1 | yes | yes | Products and short exact sequences. |
| 6.1 | RankTestsAndBlockApproximation §§1.1–1.2 | yes | yes | Product carriers and composition of nearness. |
| 6.2 | RankTestsAndBlockApproximation §§1.1, 1.3 | yes | yes | Spectators, splitting, copies. |
| 6.4 | RankTestsAndBlockApproximation §§1.2–1.3 | yes | yes | One nearness cost followed by zero-cost descent. |
| 6.5 | RankTestsAndBlockApproximation §§1.2–1.3 | yes | yes | Symmetry, product and copy rules. |

Pinned inputs reopened include `Submodule.iUnion_ssubset_of_forall_ne_top_of_card_lt` in `Mathlib/Algebra/Module/Submodule/Union.lean:33`, and `Submodule.exists_isCompl_isCompl_of_finrank_eq` in `TauCeti/LinearAlgebra/Submodule/CommonComplement.lean:39`. The latter is the two-subspace theorem, not the finite-family extension. For R01 the opened declarations are `Module.length_eq_zero_iff`, `Module.length_eq_add_of_exact`, `Module.length_pi`, `Module.length_of_free_of_finite`, `Module.length_eq_finrank` in `Mathlib/RingTheory/Length.lean:47,168,245,271,292`; `IsLocalRing.length_restrictScalars` in `Mathlib/RingTheory/LocalRing/Length.lean:55`; `IsLocalRing.map_mkQ_eq_top` in `Mathlib/RingTheory/LocalRing/Module.lean:68`; and `MvPolynomial.mem_ideal_span_monomial_image` in `Mathlib/RingTheory/MvPolynomial/Ideal.lean:44`. Nakayama's finite-module hypothesis and the finiteness required by finrank remain present. The zero-length criterion is subsingletonness, which is exactly the zero-kernel condition here.

Object searches across main and open roadmaps found subgroup complements and Lagrangian complements, which do not supply the finite-family vector-space theorem. The common-complement theorem for two real subspaces in LieGroupoidsPoisson is narrower. The nearby polynomial roadmaps use standard-monomial bases but do not state the arbitrary monomial-annihilator test. The board-package index was read before checking ownership. No second copy of this roadmap, dropped cited id, conflicting revision, or second adder was identified in the supplied overlap facts; no finding is based solely on that report.

Overlap check: read RankTestsAndBlockApproximation (pull request 7661), PlanarPricesInPositiveCharacteristic (pull request 7654), MultivariateSignDetermination, ZeroDimensionalIdeals and ComprehensiveGroebnerSystemsAndCovers; tuples/nearness/approximability belong to Part I; standard-monomial bases belong to the pinned Tau Ceti library recorded by GroebnerGeometry; the general monomial addition belongs to ZeroDimensionalIdeals. The other scopes do not share ownership of codes, frames or extraction. The results/headings list contains no further candidate.

Dependency-check output:

```text
candidate: RankTestsAndBlockApproximationPartII is not in the merge order yet; checked as if placed after RankTestsAndBlockApproximation (the intake inserts it when its design is accepted)
depcheck: 66 roadmaps, 234 edges, 0 problem(s)
```

Section-check output:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RankTestsAndBlockApproximation (#7661 at 1531293)
sections: 0 finding(s) against c1c913c51960 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No upward edge or cycle was reported. These outputs do not certify delivery of the two supplier additions: the Needs lines use existing whole layers.

### Headlines and downstream use

The four headline groups are common complements (§1.1), free corners and staircase dimensions (§§2.3–2.4), goodness from layers/extensions/products/iteration (§§4.1–4.4), and extraction with comparison, products and descent (§§6.4–6.5). This is a design, with no `Suggested.lean` to elaborate or probe. The planned signature list is not an implemented acceptance test. No absence or padding finding is inferred from that design-stage fact.

Downstream use: free-corner staircase theorem, 4 clauses: laws and size → §2.1; freeness → §2.3 and direct dimension proof; arbitrary-cutoff hull → §2.4; quotient dimension and annihilation test → §2.4 direct coordinate proof and the intended supplier addition (delivery blocked by R01).

Downstream use: stability of goodness, 5 clauses: setup and goodness → §§3.1–3.2; layered interpolation → §4.1; middle laws and extension → §§3.3,4.2; finite product and rank sum → §4.3; positive iteration multiplicity and rank multiplication → §§3.3,4.4.

Downstream use: extractor, 6 clauses: field bound → §§1.1,5.3; memory dimension and framing → §§5.2,5.4; agreement comparison → §5.6; product compatibility → §§4.3,5.7,6.1; iterated descent → §§6.2–6.3 and Part I §1.3; single error increment → §6.4 using Part I §§1.2–1.3. The downstream construction of sheaf codes and compression of jets remains explicitly outside this roadmap, not a hidden prerequisite.

Filed text: 14 sections compared; departures: none. This is the filed text of board issue 40600. The correspondence is §1→2.1; §2→2.2–2.5 and the two supplier contracts; §3→3.1; §4→3.2–3.3; §5→3.4; §6→3.5,4.1–4.4,6.4–6.5; §7→4.1; §8→4.2–4.4; §9→5.1–5.2; §10→1.1,5.3–5.5; §11→1.2,5.6; §12→5.7; §13→6.1–6.4; §14→the manuscript comparison. The bounded staircase/tail formulas remain explicitly stated, as does infinite-field extraction alongside the extension. The two general algebra statements remain fully carried; R01 concerns their delivery, not deletion. C01 concerns the separately governed end-goal summary.

### Source independence and scope

Source independence: 21 passages compared with 2 sources (the 15 sampled targets, 5 further numbered sections and the manuscript comparison); no copied prose or reused tables found. Largest share OAI26lib, 28 of 28 numbered-target Locator paragraphs. Its module organisation and OAI26TCD's contents and §11 were compared: the six-layer organisation is independent, and §§5.7 and 6.4 require goodness before frame gluing and extraction. The formal source has modules rather than a book contents sequence.

Research link: OpenAI (2026), OAI26lib's extraction theorem and OAI26TCD §11, Proposition 11.3 and Lemma 11.6 connect frames and tuple comparisons to compression of jets and the manuscript's divisor-class programme. The README and the read source distinguish the formal-code theorem from the manuscript's geometric version.

Scope: POSSIBLY OUT OF SCOPE — Algebra and linear algebra. OAI26lib is OpenAI's 2026 formal repository and OAI26TCD its unrefereed preprint. Decision 1 covers the theory carried there, including its research role and contact with native linear algebra. The finite-field extractor headline is explicitly an extension absent from that formal source; no refereed source has been established for it. This repeats the unresolved human scope question, not a mathematical finding.

## Beyond the filed text

The design adds the finite-field frame/extractor form, arbitrary-cutoff hulls and unrestricted tails, explicit tuple-product comparisons, and further boundary and negative-control computations. The filed general common-complement statement and the two general algebra additions are not new extensions introduced by this design. No mathematical statement was added by the latest repair.

## Not verifiable

- Lean elaboration: not available (this lane does not elaborate; no `Suggested.lean` is present). No one-tactic padding probe, import build or `#check @name` binder comparison was performed. No claim of a passing Lean acceptance test is made.
- The formal development was read as text; its repository build and the upstream geometric end goals were not re-proved here.
- The finite-field extension has a written mathematical deduction, but no independently established refereed venue or formal declaration in the cited source.
- Delivery of the planned supplier signatures cannot be checked because the addition files do not exist. This is R01, not a conditional acceptance.

No automatic check was set aside as a false positive.

## Source issues

- none

## For the human reviewers

- The repair reports that its permitted design files exclude supplier addition files. The no-gap review rule requires those files. Resolve this staging conflict before another unchanged repair round; the mathematics of the two proposed units is not the obstacle.
- README §§5.3 and 6.4 extend existence to finite fields of size at least 2d. OAI26lib proves the infinite-field version. Decide whether this additional headline is covered by the scope decision or needs another source.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "a0b3334f5c1b4d96b05ee3ea683b9171b2417ca0", "job": "REV-DESIGN-RankTestsAndBlockApproximationPartII~13", "model": "gpt-6-astra", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-3"} -->
