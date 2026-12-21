<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40743#issuecomment-7914925114 -->
Review (codex) of af7d8e9

Verdict: needs_changes

> [!WARNING]
> **Possibly out of scope.** Algebra and linear algebra. OAI26lib is OpenAI's 2026 formal repository and OAI26TCD its unrefereed preprint. Maintainers' decision 1 covers their carried theory. The additional finite-field extractor headline is explicitly absent from that formal development; no refereed source for it has been established. Its mathematical route checks, but the decision explicitly does not automatically cover neighboring extensions.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 21 passages compared with 2 sources, with no copied prose or reused tables found in those passages; largest share OAI26lib, 28 of 28 numbered-target Locator paragraphs. Its module organisation and OAI26TCD §11 were compared with the roadmap's structure: the six-layer organisation is independent, with goodness before frames and extraction forced by §§5.7 and 6.4's prerequisites. The formal source has modules rather than a book table of contents.

**Research link:** OpenAI's 2026 formal extraction theory supplies the linear algebra for its compression of jets; OAI26TCD §11, Proposition 11.3 and Lemma 11.6 connect frames and tuple comparisons to the Tate-conjecture argument. The README distinguishes that manuscript interface from the formal extractor interface.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The restored algebra results remain undelivered supplier additions.

   An implementer following the new routes cannot find the cited results in their designated suppliers. In `packages/RankTestsAndBlockApproximationPartII/design/README.md`, the routes of §§2.3–2.5 cite DeformationAndDerivedPatchingAlgebra §7.11 and ZeroDimensionalIdeals §2.5; their Needs lines, at lines 184, 217 and 236, instead cite the entire supplier layers. The consumer's contracts state the intended results at lines 868–897. However, `TauCetiRoadmap/DeformationAndDerivedPatchingAlgebra/README.md` ends Layer 7 with §7.10 at line 1566, and `TauCetiRoadmap/ZeroDimensionalIdeals/README.md` ends Layer 2 with §2.4 at line 285. This package has neither `additions.json` nor the two addition units. Its `design/plan.json` expressly retains `gap:length-test-for-freeness` at lines 231 and 359 and `gap:monomial-ideals-of-truncated-polynomial-rings` at line 294. This is a delivery defect, not a counterexample to the restored mathematics.

   Deliver the two fully stated units to the designated ends of those supplier layers, with their addition records and any required supplier signature, and replace the gap prerequisites with exact supplier-section citations. Keep both statements and the valid direct corner proofs. The generality is substantive: over ℤ/9 the lengths 1, 3 and 4 compare with generator bounds 2, 4 and 4; in K[x,y,z]/(x²,y²,z²), the maximal ideal has dimension 7, annihilator K·xyz and rank-two free-module quotient dimension 2. The restored results give all these values. Deleting them again would reopen the fidelity finding.

   The repair explains that its design-stage edit permissions excluded addition files. That operational restriction deserves a maintainer decision; it does not make the promised supplier sections exist or create an exception to the explicit no-gap acceptance rule. The passing section check sees the existing layer citations, not a delivered §7.11 or §2.5. If delivery requires broader worker permissions, resolve that staging restriction before another mathematical repair round.

**Summary.** Possibly out of scope: the finite-field extraction extension is absent from the cited formal development and has no established refereed source. The previous fidelity finding is repaired: both general algebra statements are restored. Changes are still needed because they remain planned supplier gaps rather than delivered additions; there is one P2 finding, no small corrections and no format notes. The scope question is for the maintainers and does not determine the verdict.

## Verified sound

The previous finding F01 is **repaired as a fidelity finding**. The restored passage at README line 868 says “with equality exactly when (m_1, …, m_n) is a basis of M”; lines 886–888 restore the reflected-monomial annihilator, membership test and free-module quotient. The previous report's demand to retain both general results is therefore met. Their delivery remains R01 above. There were no previous small corrections or format notes.

This is an incremental review. The previous round's explicitly computed rows remain evidence for unchanged, unsampled targets; they are not treated as source certification for the new sample. I re-read the changed routes and the restored algebra contracts, and checked the fifteen sampled targets against the cached source declarations and their binders. The source's finite-dimensional, positivity, antitone, middle-law and nonempty-copy hypotheses remain visible. In particular, Proof.lean introduces `[Infinite k]` after `Iter.desc`; frame descent therefore does not acquire a hidden infinite-field hypothesis.

The design extends Part I's tuples and approximability rather than planning its rank-test theory again. The checked passages contain no computational algorithm, sorry'd data, option override or machine path. The whole-field corner and goodness statements retain characteristic 2 and 3. Products require good factors; iterated extensions retain the middle laws. The two jet consumers are explicitly planned names, not suppliers.

### Sampled source locators

All paths in this table are under OAI26lib's `lean/OAI/AlgebraicGeometry/FunctionFieldBSD/RankTests`, at commit `25d68c071b4859f800ddbe07a3d51f37830104d2`. These are formal-source declaration locators, not printed theorem/page locators. No author-marked unverified locator was identified. The cached text is readable; nothing new was fetched and no manifest entry was changed.

| target | source opened | comparison |
|---|---|---|
| 2.1 | Codes.lean, `Corner`, `Laws`, `Size`, `Hom`; Extraction/Corner.lean, `Laws.vanish`, `Laws.add`, `coarse`, `Hom.sq` | The two operators, nilpotence, dimensions, quotient maps and coarse powers agree. The polynomial-ring proof is separately attributed to the pinned libraries. |
| 2.2 | Extraction/Corner.lean, `Laws.generate`, source lines 60–78 | Surjectivity on the head implies synthesis surjectivity; no finite-dimensional hypothesis is used. |
| 2.4 | Extraction/Corner.lean, `Full.info`, `Full.stair`, `Full.tail`, lines 130–219 | Source requires positive box size, bounded antitone cutoffs and bounded tails. README explicitly identifies the hull and unrestricted-tail extensions and gives their proofs. |
| 2.5 | Extraction/Corner.lean, `Laws.coarse_bij`, lines 237–249 | Both spaces finite-dimensional, coarse-head surjectivity and dimension equality are present. |
| 3.1 | Codes.lean, `Setup`, `Allowed`; Extraction/Taper.lean, `b_pos`, `ds`, `Allowed.le` | All five parameters and their bounds agree; the strict lower budget makes subtraction ordinary. |
| 3.2 | Codes.lean, `Size`, `Layer`, `Good`, lines 115–132 | Size includes the laws; the section bound and every allowed interpolation family agree. |
| 3.3 | Codes.lean, `Hom`, `Ext`, `Iter`, `pi`; CodeHom.lean, `id`, `comp`, `symm`, `pi` | Iter starts at one, its additive constructor carries middle laws, and products are defined without assuming finiteness. |
| 4.1 | Extraction/Proof.lean, `Code.of_layer`, lines 113–133 | The descending correction uses subtraction and ends at nilpotence. |
| 4.2 | Extraction/Extension.lean, `ExactRows.right`, `correct`, `good`, `Ext.good` | Right exactness is distinguished from injectivity; middle goodness explicitly needs its laws. |
| 4.3 | Extraction/Sum.lean, `Direct`, `Direct.good`, `Hom.Iso.direct`, `direct_pi` | Finite sums, bijective assembly and summed ranks agree. |
| 5.1 | Extraction/Taper.lean, `payer`, `weight`, `taper`, `credit`, `strip_cost`, `allowed`, `bump_allowed`, `sum_taper` | Root, payer and truncation conventions match, including the ordinary credit difference. |
| 5.7 | Extraction/Extension.lean, `ExactRows.sq`, `frame`, `Ext.frame`; Extraction/Sum.lean, `Direct.frame`; Extraction/Frame.lean, `raw` | Given frames and middle laws suffice over every field; dimensions upgrade right exactness. |
| 6.3 | Extraction/Proof.lean, `Iter.desc`, lines 140–150 | A supplied frame suffices; the infinite-field binder starts only at line 157. |
| 6.4 | Extraction/Proof.lean, `extract`, `Good.extract_spec`, `extractor`, lines 153–187 | Infinite-field theorem supported. The finite-field extension is explicitly distinguished and routed through §1.1. |
| 6.5 | Codes.lean, `Extractor.hom`, `app_pi`, `app_copies`, `app_of_copies`, lines 257–277 | Goodness, common rank for morphisms, finite products and nonempty reverse copies agree. |

### Adversarial values

In the table, A(m,B) means K[x,t]/(x^m,t^B). The polynomial computations use its box basis, so hold in every characteristic. I independently enumerated all 278 choices with m,B in {1,2,3} and κ valued in {0,…,B+1}; generated ideals, reflected annihilators, common kernels and hull codimensions agreed in every case. The large setup dimensions below are exact integer counts, not constructed matrices.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 headline | Coordinate projections on F₃², U=span(1,1); all three line quotients over F₂ | Restriction ranks 1=1 for both projections. Over F₂ each candidate line has rank 0 in one quotient instead of 1. | Cardinal hypothesis has content. | none |
| 2.1 | A(2,3); K⁴ with x=t=0; m=0 | Box dimension 6=2·3; xt²≠0, x²=0. Zero-action head dimension 4>1. For m=0, quotient and box dimensions 0=0. | Strict box and head bound work; locality excludes zero bounds. | none |
| 2.2 | A(2,3), f(1)=1 or x | Head ranks 1 and 0; synthesis image dimensions 6 and 3 versus target 6. | Failed head surjectivity gives a real failure. | none |
| 2.3 headline | A(2,3)²; zero m with claimed r=1 | Head dimension 2 and synthesis dimension 12=2·6; for m=0 actual head 0≠1. | Positivity retained. | none |
| 2.4 | m=3,B=4,κ=(3,1,5); m=B=2,κ=(0,1) | Hulls (3,1,1),(0,0); quotient dimensions 5 and 0 equal hull sums, not raw sums 9 and 1. | Both ideal inclusions and reflected test agree. | none |
| 2.4 tails | A(3,4), n=0,1,2,3,4,5 | Quotient dimensions 0,1,4,9,12,12 equal min(n,3)min(n,4). | Out-of-range formula works. | none |
| 2.5 | A(4,4), P=a=b=2, V=span{1,x,t,xt} | Exponents (2i+u,2j+v) give 16 distinct basis vectors; source=target=16. With P=0 laws and dimension hypothesis give 0=0. | Coarse synthesis bijective. | none |
| 3.1 | d=2,c=0,h=1,L=14,N=1 | b=58,P=m=3364,B=47096,s=23548; ds=47096=B; last-row budget 40370>12P=40368. | No subtraction or division junk. | none |
| 3.2 | Regular corners, zero sections, cutoff 1 at Y₀ | Target quotient dimension m=3364, evaluation rank 0. For zero code both are 0. | Size alone fails; rank-zero goodness works. | none |
| 3.3 | A(2,2)→A(4,2)→A(2,2), inclusion by x² | Dimensions 4,8,4; image=kernel dimension 4; middle x² has rank 4, end x² ranks 0. | Exactness does not supply middle laws. | none |
| 4.1 | Correction in K[x]/x², characteristic 3 | (1+x)−x=1, residual 0; addition leaves residual 2x≠0; x²=0. | Correction sign and endpoint agree. | none |
| 4.2 | Split extension of free corners, ranks 1 and 2 | Head dimensions 1,3,2 and box dimensions mB,3mB,2mB; middle kernel dimension mB=first image dimension. | Rank sum and quotient sequence agree. | none |
| 4.3 and 4.4 headlines | 0,1,2,3 copies of rank-one corner; iteration base and sum | Product ranks 0,1,2,3; memories 0,P²,2P²,3P². Iteration multiplicities start at 1 and add, never 0. | Empty product distinguished from iteration. | none |
| 5.1 | Smallest setup, H,a=0,j=0; V,a=1,j=0 | H cutoffs 40310,6728,0,0; V cutoffs 58,58,58,46864. Both sums 47038; +taper 58 gives 47096=ds. | Weights and payer agree. | none |
| 5.1 taper | b=58,P=m=3364 | Every indexed taper is 58; sum 195112≤198476=Pb+P. At unrestricted indices P,P+1,P+57,P+58 values 58,57,1,0. | Truncation boundary agrees. | none |
| 5.7 | Split extension of framed good codes of ranks r,t | Memory dimensions rP²,(r+t)P²,tP²; projection kernel rP² equals inclusion image rP². For r=t=1,N=1 these are 11316496,22632992,11316496. | Glued queries have the required dimensions. | none |
| 6.3 | Split iterations with 1,2,3 factors | Descent witnesses have cardinalities 1,2,3; memory dimensions P²,2P²,3P²; splitting adds error 0 each time. | Witness remains nonempty; cost is not multiplied. | none |
| 6.4 headline | N=1 and 2, d=2,c=0,h=1,L=14 | P²=11316496 and 181063936; bill=11316496 and 90531968; N·bill=P² in both. At F₄, weight-zero family sizes 2 and 3 are <4. | Error normalisation 1/N and finite-field route agree. | none |
| 6.5 | e=1/3,N=2; I empty or cardinality 2 | Claimed error e+1/N=5/6; copied memory 2rP²; empty memory 0 and reverse descent lacks its required nonempty witness. | Correct additive cost and direction. | none |
| restored length test, R01 | A=ℤ/9; M=ℤ/3,A×ℤ/3,A² | Lengths 1,3,4 against bounds 2,4,4; kernels lengths 1,1,0. | Equality exactly in the free-basis case. | deliver unit |
| restored local/algebra forms, R01 | A=ℤ/9,M=A×ℤ/3; F₄/F₂ | Residual generator dimension 2, length 3<4. Residue-degree countercontrol: length 1≠dimension 2. | Finite generation and residue identification retained. | deliver unit |
| restored monomial theorem, R01 | e=(2,2,2), ideal (x,y,z) | Box 8, ideal 7, quotient 1, annihilator dimension 1 with basis xyz; rank-two quotient 2. | Reflection and common-kernel test agree. | deliver unit |
| restored monomial theorem, R01 | e=(2,3,2), ideal (xy,y²,z) | Box 12, ideal 9, quotient 3; annihilator basis y²z,xyz,xy²z has dimension 3; rank-two quotient 6. | Unequal exponents and three variables agree. | deliver unit |
| restored monomial extremes | Ideal 0, ideal A, empty variables; ideal (x−y) in A(2,2) | Ann(0)=A, Ann(A)=0; empty box has one exponent and ring dimension 1. Ann(x−y)=span{x+y,xy}, dimension 2 but only one box monomial. | Monomial hypothesis and empty product agree. | none |

### Suppliers and pinned inputs

The following citations were resolved at main for existing suppliers and at pull request 7661, head 1531293, for the new Part I. The new intended sections are not confused with existing statements.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | ZeroDimensionalIdeals §2.5 | no | no delivered section | Prose comparison; direct ring proof remains available. |
| 2.3 | DeformationAndDerivedPatchingAlgebra Layer 7 / §7.11 | layer yes, section no | not in supplier | R01; consumer contracts contain the proposed statement. |
| 2.4 | ZeroDimensionalIdeals Layer 2 / §2.5 | layer yes, section no | not in supplier | R01. |
| 2.5 | DeformationAndDerivedPatchingAlgebra Layer 7 / §7.11 | layer yes, section no | not in supplier | R01. |
| restored contract placement | DeformationAndDerivedPatchingAlgebra §7.5 | yes, line 1442 | placement only | Infinite-rank local freeness and nilpotent Nakayama are not the proposed finite-length test. |
| 3.4 | RankTestsAndBlockApproximation §1.1 | yes | yes | Tuples and their maps. |
| 3.5 | RankTestsAndBlockApproximation §§1.1–1.3 | yes | yes | Tuples, nearness, five approximability rules. |
| 5.4 | RankTestsAndBlockApproximation §1.1 | yes | yes | Tuple carrier. |
| 5.5 | RankTestsAndBlockApproximation §1.1 | yes | yes | Intertwining maps. |
| 5.6 | RankTestsAndBlockApproximation §1.2 | yes | yes | Nearness with a possibly non-invariant common subspace. |
| 5.7 | RankTestsAndBlockApproximation §1.1 | yes | yes | Products and short exact sequences. |
| 6.1 | RankTestsAndBlockApproximation §§1.1–1.2 | yes | yes | Product carriers and composition of nearness. |
| 6.2 | RankTestsAndBlockApproximation §§1.1,1.3 | yes | yes | Splitting and nonempty-copy descent. |
| 6.4 | RankTestsAndBlockApproximation §§1.2–1.3 | yes | yes | One nearness cost followed by descent. |
| 6.5 | RankTestsAndBlockApproximation §§1.2–1.3 | yes | yes | Symmetry, product rule and copy rule. |

Pinned declarations opened for the restored arguments include `Module.length_eq_add_of_exact`, `Module.length_pi`, `Module.length_of_free_of_finite` and `Module.length_eq_finrank` in `Mathlib/RingTheory/Length.lean`, lines 168, 245, 271 and 292; `IsLocalRing.length_restrictScalars` in `Mathlib/RingTheory/LocalRing/Length.lean`, line 55; and `IsLocalRing.map_mkQ_eq_top` in `Mathlib/RingTheory/LocalRing/Module.lean`, line 68. The latter requires a finite module, which the local form supplies. The finrank length identity requires finite dimension; the README's dimension convention supplies that restriction. The unrestricted identity uses rank converted to extended naturals instead.

The monomial input is `MvPolynomial.mem_ideal_span_monomial_image`, `Mathlib/RingTheory/MvPolynomial/Ideal.lean`, line 44, and `MvPolynomial.basisMonomials`, `Mathlib/RingTheory/MvPolynomial/Basic.lean`, line 201. These give polynomial coordinates and membership, not the reflected annihilator theorem. Tau Ceti's `MonomialOrder.IsGroebnerBasis.basisQuotient`, `TauCeti/RingTheory/MvPolynomial/Groebner/NormalForm.lean`, line 183, assumes unit leading coefficients, satisfied over a field. Its `standardMonomials`, line 69, determines the box complement.

For common complements, `Submodule.iUnion_ssubset_of_forall_ne_top_of_card_lt`, `Mathlib/Algebra/Module/Submodule/Union.lean`, line 33, allows an arbitrary ambient module over a field and requires the strict field-cardinality bound. Tau Ceti's `Submodule.exists_isCompl_isCompl_of_finrank_eq`, `TauCeti/LinearAlgebra/Submodule/CommonComplement.lean`, line 39, handles two subspaces in a finite-dimensional space over a division ring. Its map version at line 101 still handles only two maps. Thus the finite-family generality is not duplicated by that file.

Object searches across the roadmap service for reflected/opposite monomials, the freeness test and finite-family complements returned no competing target. Broader length and annihilator searches returned background uses rather than the specific supplied statements. Nearby scopes were read: real sign determination via trace signatures, specialization of Gröbner bases, multiplication-map eigenspaces, Part I's approximation language, and planar tensor prices. The board-package index and overlap list were consulted; neither identified a second copy, dropped cited id or conflicting revision of this roadmap.

Overlap check: read RankTestsAndBlockApproximation, PlanarPricesInPositiveCharacteristic, MultivariateSignDetermination, ZeroDimensionalIdeals, ComprehensiveGroebnerSystemsAndCovers; tuples/nearness/approximability belong to RankTestsAndBlockApproximation §§1.1–1.3; polynomial quotient bases are imported from the pinned libraries; the new reflected annihilator result is assigned to ZeroDimensionalIdeals §2.5 but remains undelivered (R01); no other shared headline ownership found.

Dependency check output:

```text
candidate: RankTestsAndBlockApproximationPartII is not in the merge order yet; checked as if placed after RankTestsAndBlockApproximation (the intake inserts it when its design is accepted)
depcheck: 66 roadmaps, 234 edges, 0 problem(s)
```

Section check output:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RankTestsAndBlockApproximation (#7661 at 1531293)
sections: 0 finding(s) against 8c9484b1fba1 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

These checks show no upward edge or cycle. Their success does not settle R01.

### Headline and downstream coverage

The README headlines are free corners with staircase dimensions; goodness under layers, extensions and products; extraction with dimension, framing, agreement, product and descent properties; and common complements. This is a design with no `Suggested.lean`. Elaboration: **not available (this lane does not elaborate)**. There are no sorried theorems to probe for padding or elaborated binders to compare. The planned list is reviewed as a plan, not as evidence that signatures already exist.

Downstream use: free corners and staircases, 5 clauses: commuting nilpotent actions → §2.1; size and positive box → §2.3; freeness → §2.3; arbitrary cutoff hull → §2.4(a); quotient dimension and annihilator test → §2.4. The direct proofs remain usable; the additional supplier routes have R01.

Downstream use: goodness, 4 clauses: layerwise interpolation and size → §3.2/§4.1; extensions with middle laws → §§3.3,4.2; finite products → §4.3; positive iterated extensions → §§3.3,4.4.

Downstream use: extraction, 7 clauses: setup and field bound → §§3.1,5.3; output tuple → §5.4; dimension and framing → §§5.2,5.4; agreement → §5.6; products → §§4.3,5.7; descent → §§6.2–6.3 and Part I §1.3; assembly and arbitrary-code default → §6.4. This yields the five properties of §3.5 without assuming an extraction class. Jet compression itself remains outside the roadmap.

Filed text: 14 sections compared; departures: none newly identified. The restored §2 additions repair the previous departure. The correspondence is §1→2.1; §2→2.2–2.5 and restored supplier contracts; §3→3.1; §4→3.2–3.3; §5→3.4; §6→3.5,4.1–4.4,6.4–6.5; §7→4.1; §8→4.2–4.4; §9→5.1–5.2; §10→1.1,5.3–5.5; §11→1.2,5.6; §12→5.7; §13→6.1–6.4; §14→the manuscript comparison. These refer to the filed text of board issue 40600. The bounded staircase/tail results and infinite-field extraction remain expressly stated alongside their generalizations.

### Independence and scope

Source independence: 21 passages compared with 2 sources, with no copied prose or reused tables found in those passages; largest share OAI26lib, 28 of 28 numbered-target Locator paragraphs. Its module organisation and OAI26TCD §11 were compared with the roadmap's structure: the six-layer organisation is independent, with goodness before frames and extraction forced by §§5.7 and 6.4's prerequisites. The formal source has modules rather than a book table of contents.

Research link: OpenAI's 2026 formal extraction theory supplies the linear algebra for its compression of jets; OAI26TCD §11, Proposition 11.3 and Lemma 11.6 connect frames and tuple comparisons to the Tate-conjecture argument. The README distinguishes that manuscript interface from the formal extractor interface.

Scope: POSSIBLY OUT OF SCOPE — Algebra and linear algebra. OAI26lib is OpenAI's 2026 formal repository and OAI26TCD its unrefereed preprint. Maintainers' decision 1 covers their carried theory. The additional finite-field extractor headline is explicitly absent from that formal development; no refereed source for it has been established. Its mathematical route checks, but the decision explicitly does not automatically cover neighboring extensions.

## Beyond the filed text

The unrestricted staircase hull and tail formulas, the finite-field frame/extractor extension, and the additional negative controls are retained additions. This repair adds the ℤ/9 length example and the three-variable reflected-annihilator example. Both were recomputed above. It restores, rather than newly invents, the two general supplier statements.

## Not verifiable

- No Lean elaboration, padding tactic probe or `#check @name` run is available in this design lane. The future companion file and supplier signature have not been delivered.
- The external formal source was inspected as text, not rebuilt. Declaration locators and their hypotheses can be checked; successful compilation of that external repository is not certified here.
- This incremental review does not certify every unchanged pinned-library citation afresh; the opened declarations and inherited computed checks are identified above. Broad object searches are evidence of no located duplicate, not a proof of absence across all possible formulations.
- No refereed venue carrying the finite-field extension was established. This is a scope question, not a mathematical finding.

## Source issues

- none

## For the human reviewers

- The repair reports that its design-stage permissions exclude addition files, while the review contract requires delivered additions. Resolve that staging conflict before assigning another repair that cannot write the required files; R01 identifies the absent artifacts.
- README §6.4 extends OAI26lib's infinite-field theorem to finite fields with at least 2d elements. Decide whether this extension is in scope beyond the precise coverage of maintainers' decision 1.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "af7d8e921e1379a997aa515513fae022a78e90cf", "job": "REV-DESIGN-RankTestsAndBlockApproximationPartII~12", "model": "gpt-6-astra", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-4"} -->
