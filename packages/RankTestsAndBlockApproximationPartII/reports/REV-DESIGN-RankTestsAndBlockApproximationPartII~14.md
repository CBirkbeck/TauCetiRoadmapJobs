<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40743#issuecomment-7918083883 -->
Review (codex) of 585946f

Verdict: needs_changes

> [!WARNING]
> **Possibly out of scope.** Algebra and linear algebra. OAI26lib is OpenAI's formal repository and OAI26TCD its 2026 unrefereed preprint. Decision 1 covers what that formal development carries and its research role. The finite-field extractor headline is expressly absent there; no refereed source for that extension was established. The field test passes, and the lowest inputs are native finite-dimensional linear algebra. The remaining extension question is for maintainers.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 21 passages compared with 2 sources (15 sampled targets, five additional numbered sections and the manuscript comparison); no copied prose or reused tables identified. Largest share OAI26lib, 28 of 28 numbered-target Locator paragraphs. The source's module organisation and OAI26TCD's contents were compared: the six-layer structure is independent. Goodness precedes frame gluing by §5.7's Needs, and extraction depends on both through §6.4; the order is mathematically forced.

**Research link:** OpenAI (2026), OAI26lib's extraction theorem and OAI26TCD §11, Proposition 11.3 and Lemma 11.6 connect frames and tuple comparisons to compression of jets and the manuscript's divisor-class programme. The README and sources distinguish the formal-code theorem from its geometric application.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The two supplier additions are still described but not delivered.

   The corner routes cite sections an implementer cannot yet resolve. In `packages/RankTestsAndBlockApproximationPartII/design/README.md`, the routes of §§2.3–2.5 cite DeformationAndDerivedPatchingAlgebra §7.11 and ZeroDimensionalIdeals §2.5, while the Needs lines at 186, 219 and 238 name only their existing layers. The full intended statements at lines 868–900 do not install them in their owners. On main, `TauCetiRoadmap/DeformationAndDerivedPatchingAlgebra/README.md:1566` begins §7.10, followed by the layer's closing subsections and Layer 8 at 1597; `TauCetiRoadmap/ZeroDimensionalIdeals/README.md:285` begins §2.4, followed by Examples at 309. Neither intended section exists there. This package has no `additions.json` or addition units, and its plan retains both gap records.

   Re-raised: F01. The repair's “not actionable in this package” explains a delivery-permission conflict; it does not resolve the missing sections. Its proposed acceptance with planned additions conflicts with the explicit requirement that a supplier gap is blocking at this review and cannot be answered by deferring its delivery. Deliver the two already written units, with their addition records and the required supplier signature, then cite their exact ids in the Needs lines and replace the gap prerequisites. Keep the general statements and direct corner routes. The unchanged tests give lengths 1, 3, 4 against bounds 2, 4, 4 over ℤ/9, and a three-variable maximal ideal of dimension 7 with annihilator dimension 1. No mathematical narrowing is needed. If the repair lane cannot submit these files, a maintainer must resolve that constraint; another unchanged repair cannot settle it.

**Summary.** Possibly out of scope: the finite-field extractor extension is absent from the formal development covered by the maintainers' decision and has no established refereed source. The missing supplier additions remain the sole blocking finding; the end-goal correction is repaired. There is one P2 finding, no small corrections and no format notes. The reported conflict between design-stage permissions and delivery requirements needs a maintainer's decision.

## Verified sound

Previous finding F01: **not repaired**. There is no repaired passage to quote: the contracts still begin “Section this roadmap adds” at README lines 868 and 884. The general statements themselves remain fully present. Previous C01: **repaired**. The Summary now begins “The end goal is two theorems in positive characteristic” and names both divisor-class spanning and finite Tate–Shafarevich groups with the BSD rank and leading-coefficient formula, qualified by “given named inputs”. The plan's summary carries the same correction. The filed motivation of board issue 40600 and `packages/DivisorClassesOnSurfacesOverFiniteFields/target.md`, A1–A4 (lines 95–116), B4 (150–155), support that description. This is a downstream motivation, not an upward supplier edge.

This is an incremental review. The previous report's computed adversarial rows are retained below for unchanged statements; they are not represented as new machine experiments. The fifteen targets in this round's sample were reread against their source declarations. The repaired opening and its plan counterpart were checked separately. No mathematical layer was changed by the repair. No maintainer notes were supplied.

The plan remains a Part II extension: tuples, nearness and approximability belong to Part I; codes, frames and extraction belong here. The design has no executable algorithm, option override, sorry'd data, machine path or imported source block. Its positive-characteristic cases do not exclude small primes. Dimension arguments retain finite-dimensional hypotheses; cancellation retains mB > 0; extensions require the middle laws; descent from copies requires nonempty indices. No new defect was found in the stated proofs or Checks.

### Source sample

All locations below are in OAI26lib at commit 25d68c0, under `lean/OAI/AlgebraicGeometry/FunctionFieldBSD/RankTests`. They are file-and-declaration locators, not printed theorem/page references. Cached extracts carry the same commit in their provenance. No additional author-marked unverified locator was found, and no new manifest entry was needed.

| target | locator read | comparison |
|---|---|---|
| 1.1 | Extraction/Frame.lean, simultaneous (33–62) | Source has Infinite k, finite-dimensional domain and a chosen index. The stronger cardinal version is expressly distinguished and deduced from pinned avoidance. |
| 1.2 | Extraction/Near.lean, gauge (36–50) | Arbitrary domain; finite-dimensional equal-sized targets; equality of zero fibres. Correct direction of the resulting isomorphism. |
| 2.2 | Extraction/Corner.lean, Laws.generate (60–78) | Laws and head surjectivity; no finite-generation assumption silently added. |
| 2.3 | Extraction/Corner.lean, Full.head, Laws.zero_coeff (80–128) | Positivity and size present. The source's proof chooses a section; the README proves the every-section form by the same dimension argument. |
| 2.5 | Extraction/Corner.lean, Laws.coarse_bij (237–249) | Finite dimensions, coarse-head surjectivity and dimension equality match. |
| 3.1 | Codes.lean, Setup, Allowed (15–33,99–102); Extraction/Taper.lean | All parameters, antitonicity and budget match; b ≥ 2 is an explicit arithmetic strengthening. |
| 3.4 | Codes.lean, Frames, Agrees (178–195), Hom.agrees | Two families of bijections, expansion, low-letter vanishing and one-sided common-section codimension retained. |
| 4.1 | Extraction/Proof.lean, Code.of_layer (113–133) | Size plus layering; descending correction subtracts the next-layer lift. |
| 4.2 | Extraction/Extension.lean, ExactRows.right, correct, Ext.good (79–110,189–192) | Right exactness uses corner exactness; correction uses first-term goodness; middle goodness requires middle laws. |
| 4.3 | Extraction/Sum.lean, Direct, Direct.laws, Direct.good, direct_pi | Finite index, bijective assemblies and sum of ranks match. |
| 4.4 | Extraction/Proof.lean, Iter.good (135–138) | Multiplicity starts at one, additive constructor retains laws. |
| 5.1 | Extraction/Taper.lean, root, payer, weight, strip, strip_cost, allowed, bump_allowed, sum_taper (58–156) | Weights, payer sites, truncated differences and taper bound match. |
| 5.6 | Extraction/Near.lean, Link.Error, cost_bound, test, Bill, bill_bound, near, Frame.near_of_agrees (132–243) | One aggregate error map; N·bill ≤ rP². No infinite-field hypothesis. |
| 5.7 | Extraction/Extension.lean, ExactRows.sq, frame, Ext.frame (145–203); Extraction/Sum.lean, Direct.frame (83–109) | Given end frames suffice over every field; memory exactness follows by dimensions. |
| 6.5 | Codes.lean, Extractor.hom, app_pi, app_copies, app_of_copies (256–277) | Fixed common error, symmetry in reverse copies, and nonempty index are retained. |

Further comparisons covered §§2.4, 3.2, 5.3, 5.4 and 6.4. The source proves bounded antitone staircases and bounded tails; the hull and unrestricted-tail extensions have written coordinate arguments. It proves frame/extractor existence for infinite fields; the finite-field extension uses fewer than #k queries. OAI26TCD's contents and §11 were also read: Definition 11.1 and Lemma 11.2 at printed p.53, Proposition 11.3 at p.54, Definitions 11.4–11.5 and Lemma 11.6 at p.55. The printed running heads confirm these pages. Those are comparison material, not proof inputs for code extraction.

### Adversarial values

The unchanged rows below retain the previous round's computed evidence. Split-code rows are conditional structural calculations on good codes, not claims that huge example matrices were constructed. New rows for equal-kernel transport, framing and the changed opening follow them.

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


| 1.2 | α(z)=(z,0), β(z)=(0,z), X=Y=k²; compare Y=k | Both kernels 0; swapping coordinates gives uα(z)=(0,z)=β(z). With target dimensions 2 and 1, no isomorphism exists | Equal dimensions necessary | none |
| 3.4 | Zero code and zero tuple; h=1; S′=0 | Bijective zero queries have rank 0=0; expansion is 0=0; low coefficient op(i,0,0)=0. Common-section inequality becomes dim S_A≤r | Framing and asymmetric agreement have the stated content | none |
| Summary | X=Spec k′; a geometrically connected curve; zero abelian variety | H² for the point is 0, cycle span 0; curve H²(1) has dimension 1 and a degree-n point gives nonzero n in ℚ_ℓ; A=0 has Ш=0, L=1 and rank 0 | New end-goal description is consistent in boundary cases | C01 repaired |
| Summary | Frobenius F and F⁻¹ on H²(1) | Fv=v iff F⁻¹v=v, so fixed spaces are equal | Convention does not alter this Summary | none |

### Supplier resolution and ownership

Main is c1c913c51960. RankTestsAndBlockApproximation was read through the roadmap service at pull request 7661, head 1531293. Its §§1.1–1.3 supply tuples, the common-subspace definition of nearness, symmetry, products, and the five approximability rules including nonempty-copy descent. It leaves extraction to Part II. Every cross-roadmap Needs line was read; the two unresolved planned units are R01.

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


| Summary | DivisorClassesOnSurfacesOverFiniteFields, A1–A4 and B4 | yes, target text | yes, as conditional downstream goals | No supplier dependency claimed. |

Pinned inputs reopened: `Submodule.iUnion_ssubset_of_forall_ne_top_of_card_lt`, `Mathlib/Algebra/Module/Submodule/Union.lean:33` (no finite-dimensional ambient assumption); `Submodule.exists_linearEquiv_restrict_eq`, `Mathlib/LinearAlgebra/FiniteDimensional/Basic.lean:89`; `Module.length_eq_add_of_exact`, `Module.length_of_free_of_finite`, `Module.length_eq_finrank`, `Mathlib/RingTheory/Length.lean:168,271,292`; `IsLocalRing.length_restrictScalars`, `Mathlib/RingTheory/LocalRing/Length.lean:55`; `MvPolynomial.mem_ideal_span_monomial_image`, `Mathlib/RingTheory/MvPolynomial/Ideal.lean:44`; and `Submodule.exists_isCompl_isCompl_of_finrank_eq`, `TauCeti/LinearAlgebra/Submodule/CommonComplement.lean:39`. In particular finite dimensionality is required for length_eq_finrank, and the residue-degree factor is present in restriction of scalars. The README's finite-dimensional convention and residue-field identification cover those uses.

Object searches in the pinned linear-algebra and polynomial files and through the roadmap service distinguish two-subspace complements, subgroup complements and Lagrangian complements from §1.1's finite family. The nearby polynomial roadmaps concern quotient coordinates, signatures, specialization and standard monomials, not this code/frame construction. No duplicate owner was established. The board index was read; the listed overlaps identify no competing revision, dropped cited id or second copy. No new ownership finding is inferred from search output alone.

Overlap check: read RankTestsAndBlockApproximation (pull request 7661), PlanarPricesInPositiveCharacteristic (pull request 7654), MultivariateSignDetermination, ZeroDimensionalIdeals and ComprehensiveGroebnerSystemsAndCovers; tuples/nearness/approximability belong to Part I, standard-monomial bases to the pinned Tau Ceti library, and the proposed general monomial unit to ZeroDimensionalIdeals. Codes, frames and extraction are owned here; the other scopes share no such object. The results/headings list has no additional candidate.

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

Both commands completed. Whole-layer Needs citations explain why these passes do not certify delivery of the additions.

### Headlines and downstream use

The headline groups are common complements (§1.1), free corners and staircases (§§2.3–2.4), goodness (§§4.1–4.4), and extraction with comparison/product/descent (§§6.4–6.5). This is a design: no Suggested.lean exists. Its planned declarations are not yet an implemented acceptance test, so no passing elaboration, one-tactic probe or binder audit is claimed. No padding or missing-signature finding is inferred from this stage alone.

Downstream use: free-corner staircase theorem, 4 clauses: laws and size → §2.1; freeness → §2.3 and direct dimension proof; arbitrary-cutoff hull → §2.4; quotient dimension and annihilation test → §2.4 direct coordinate proof and the intended supplier addition (delivery blocked by R01).

Downstream use: stability of goodness, 5 clauses: setup and goodness → §§3.1–3.2; layered interpolation → §4.1; middle laws and extension → §§3.3,4.2; finite product and rank sum → §4.3; positive iteration multiplicity and rank multiplication → §§3.3,4.4.

Downstream use: extractor, 6 clauses: field bound → §§1.1,5.3; memory dimension and framing → §§5.2,5.4; agreement comparison → §5.6; product compatibility → §§4.3,5.7,6.1; iterated descent → §§6.2–6.3 and Part I §1.3; single error increment → §6.4 using Part I §§1.2–1.3. The downstream construction of sheaf codes and compression of jets remains explicitly outside this roadmap, not a hidden prerequisite.

Filed text: 14 sections compared; departures: none. This is the filed text of board issue 40600. The correspondence is §1→2.1; §2→2.2–2.5 and the two supplier contracts; §3→3.1; §4→3.2–3.3; §5→3.4; §6→3.5,4.1–4.4,6.4–6.5; §7→4.1; §8→4.2–4.4; §9→5.1–5.2; §10→1.1,5.3–5.5; §11→1.2,5.6; §12→5.7; §13→6.1–6.4; §14→the manuscript comparison. The bounded staircase/tail formulas remain explicitly stated, as does infinite-field extraction alongside the extension. The two general algebra statements remain fully carried; R01 concerns their delivery, not deletion. The end-goal Summary omission is now repaired.


### Source independence and scope

Source independence: 21 passages compared with 2 sources (15 sampled targets, five additional numbered sections and the manuscript comparison); no copied prose or reused tables identified. Largest share OAI26lib, 28 of 28 numbered-target Locator paragraphs. The source's module organisation and OAI26TCD's contents were compared: the six-layer structure is independent. Goodness precedes frame gluing by §5.7's Needs, and extraction depends on both through §6.4; the order is mathematically forced.

Research link: OpenAI (2026), OAI26lib's extraction theorem and OAI26TCD §11, Proposition 11.3 and Lemma 11.6 connect frames and tuple comparisons to compression of jets and the manuscript's divisor-class programme. The README and sources distinguish the formal-code theorem from its geometric application.

Scope: POSSIBLY OUT OF SCOPE — Algebra and linear algebra. OAI26lib is OpenAI's formal repository and OAI26TCD its 2026 unrefereed preprint. Decision 1 covers what that formal development carries and its research role. The finite-field extractor headline is expressly absent there; no refereed source for that extension was established. The field test passes, and the lowest inputs are native finite-dimensional linear algebra. The remaining extension question is for maintainers.

## Beyond the filed text

Finite-field frames/extractors, arbitrary-cutoff hulls and unrestricted tails, explicit tuple-product comparisons and additional controls extend the filed text. The two general algebra units and general common-complement statement were already filed. This repair adds only the end-goal explanation.

## Not verifiable

- Lean elaboration: not available (this lane does not elaborate). No Suggested.lean is present, hence no imports, one-tactic probes or #check binder audit could be run.
- The source development was read as text, not rebuilt. No independent proof of the geometric end goals is claimed.
- The planned supplier signatures cannot be checked because the delivery files are absent (R01).
- No independently established refereed venue or formal source declaration was found for finite-field extraction. This is a scope question, not an additional mathematical finding.
- The repair's claim about enforcement by its worker was not independently tested; the absent files and absent supplier sections were independently verified.

Automatic checks set aside as false positives: none.

## Source issues

- none

## For the human reviewers

- The repair reports that its permitted design files exclude supplier-addition files. The no-gap review rule requires their delivery. Resolve that staging conflict before another unchanged repair; the two proposed statements are not the obstacle.
- README §§5.3 and 6.4 extend existence to finite fields with at least 2d elements. OAI26lib proves the infinite-field version. Decide whether this additional headline is covered by decision 1 or needs another source.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "585946f57dbcba9a45d91f1d530aa1c93f0cd601", "job": "REV-DESIGN-RankTestsAndBlockApproximationPartII~14", "model": "gpt-6-astra", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-3"} -->
