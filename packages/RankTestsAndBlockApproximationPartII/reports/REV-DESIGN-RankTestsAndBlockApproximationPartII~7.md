<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40743#issuecomment-7909014692 -->
Review (codex) of 8c6357f

Verdict: needs_changes

> [!WARNING]
> **Possibly out of scope.** Algebra and linear algebra. OAI26lib is OpenAI's 2026 formal repository; OAI26TCD is its unrefereed preprint. Decision 1 covers their carried theory. The additional finite-field frame/extractor headline is explicitly absent from that formal development; no refereed source for it was established in the inspected sources. Its route checks mathematically, but this extra headline's scope qualification remains for the maintainers.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 26 passages compared with 2 sources; no copied expression or reused source material found. Largest share OAI26lib, 28 of 28 numbered-target Locator paragraphs; its module organisation and OAI26TCD's contents were compared with the dependency-driven layers and found independent.

**Research link:** OpenAI's 2026 formal development supplies the code/frame/extraction theory accompanying its Tate-conjecture manuscript. OAI26TCD §11, Proposition 11.3 and Lemma 11.6 connect frames, tuple comparison and jet descent. This rests on the inspected manuscript and the README's comparison, without identifying their different statements.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The two supplier additions remain promises rather than delivered sections.

   Re-raised: F01

   An implementer following §§2.1, 2.3 and 2.4 cannot obtain their prerequisites from the named supplier sections. In `packages/RankTestsAndBlockApproximationPartII/design/README.md`, the ownership paragraph at lines 783–785 says that this roadmap “adds each of them there as a new section at the end of a layer”; the needs at lines 137, 177 and 203 cite ZeroDimensionalIdeals §2.5 and DeformationAndDerivedPatchingAlgebra §7.11. Yet `TauCetiRoadmap/ZeroDimensionalIdeals/README.md` ends Layer 2 with §2.4 at line 285, before Examples at line 309, and `TauCetiRoadmap/DeformationAndDerivedPatchingAlgebra/README.md` ends Layer 7 with §7.10 at line 1566, before Examples at line 1589. The package has neither `additions.json` nor the two addition units. Its `design/plan.json` has four `gap:` prerequisites at lines 118, 213–214 and 276, and two gap records starting at line 1353. The full proposed statements in the consumer's contracts, README lines 844–870, do not establish sections in their owners. The open revision of DeformationAndDerivedPatchingAlgebra, PR #3027, also ends Layer 7 at §7.10; it supplies neither missing section.

   The repair response disputes delivery at the design stage, rather than disputing this evidence or the mathematics. That does not resolve the finding under this review's explicit rule that a design leaves no supplier gap and that this rule decides conflicting staging language. Preserve the statements and ownership, and deliver `packages/RankTestsAndBlockApproximationPartII/additions/length-test-for-freeness.md` and `additions/monomial-ideals-of-truncated-polynomial-rings.md`, their records in `additions.json`, and the latter's supplier signature required by that supplier's existing practice. Replace the gap prerequisites with the delivered references. The proposed ids are still free. No theorem needs weakening: the length comparison gives 1 < 2, 3 < 4 and 4 = 4 over ℤ/4; the reflected-annihilator and common-kernel tests below agree on all 49 monomial ideals examined. The disagreement about which stage may write these artifacts needs a maintainer's resolution before another repair is asked to repeat it.

2. **F02** (P2) Jet compression is assigned to an existing owner that the available roadmap inventory does not contain.

   A reader cannot follow the ownership boundary to the promised sheaf-code and jet-compression statements. The Jets item in `packages/RankTestsAndBlockApproximationPartII/design/README.md`, line 792, says, “They belong to TwistedBundlesAndHermitianPencils, whose part on codes of sheaves plans them”; the downstream item at line 767 describes the same part as an existing consumer. No folder with that name occurs on main, in the available board packages or in the supplied board-head inventory, and neither the merge order nor the open-roadmap inventory contains it. Resolving that exact name against main and the indexed open heads returns no roadmap. This is different from Part I, whose board design really supplies the sections cited here.

   Keep the mathematical boundary and the proposed name. Describe this material as outside this roadmap and planned under that name, rather than already assigned to a readable roadmap. State that the planned work still has to construct the codes from sheaves at marked points and establish the jet-compression application of §§4.1, 4.3–4.4 and 6.4–6.5. The same qualification should accompany the consumer entry and the corresponding plan entry. This changes no extractor hypothesis or conclusion and creates no dependency on a later roadmap.

3. **F03** (P2) The overview's product law omits the goodness hypothesis on its factors.

   The extraction headline promises more than the defined extractor or the constructed map supplies. In `packages/RankTestsAndBlockApproximationPartII/design/README.md`, line 12, it says, “E of a finite product is (1/N)-near the product of the values of E”, without restricting the factors. By contrast, §3.5's product clause at line 341 requires every factor to be good; OAI26lib, Codes.lean, `Extractor.pi`, lines 206–208, has the same hypothesis. The earlier headline bullets attach goodness to their own inputs, not to this separate product assertion.

   There is a concrete failure for the map constructed in §6.4. Take the good rank-one code G below, whose section dimension attains the size bound, and H with every corner zero and section space k. H is not good: its only possible rank is 0, but its section dimension is 1>0. The product G×H has the same corners as G and section dimension 2353844625>2353844624, so it too is not good and cannot have a frame. Thus the chosen-frame/zero map gives dimensions 0 for E(G×H) and 181063936 for E(G)×E(H). These tuples cannot be near, since nearness requires equal dimensions. The smallest repair is to say “E of a finite product of good codes” in the overview. Under that restriction, §§4.3, 5.7 and 6.4 supply precisely the product comparison; no change to the detailed theorem is needed.

**Summary.** Possibly out of scope: the finite-field extraction headline extends beyond the cited formal development, with no established refereed source for that extension. The detailed extraction route checks, but the overview drops goodness from its product law, two supplier additions remain undelivered, and the jet-compression ownership paragraph names an unavailable roadmap as an existing owner. There are three P2 findings, no small corrections and no format notes; the scope question does not determine the verdict.

## Verified sound

### Previous findings and extent of this review

The immediately preceding review had one blocking finding, F01, and no small corrections or format notes. F01 is **not repaired**: the repair response explicitly reports no file changes. The unchanged ownership sentence quoted in R01 and the unchanged prerequisites at README lines 137, 177 and 203 confirm that the mathematical ownership is correctly specified, but the delivery requested by that finding is absent. There is consequently no repaired passage to quote as a completed repair. R01 retains the ownership correction made before that review; it does not ask to move the general algebra back into this roadmap.

The older correction concerning nondiscriminating Checks remains repaired. Section 5.5, line 587, says, “Every candidate family of operators passes them, so they do not test the comparison.” Section 5.6, line 614, labels N = 1 a boundary case, and §6.5, line 755, labels the identity-morphism example a boundary case. Their plan entries remain under `boundaryCases`. The zero-code and empty-product examples elsewhere are used as boundary computations, not evidence for the quantitative comparison.

I read all 28 numbered sections, the two full proposed supplier units, the plan and the manifest. No passage was changed by the immediately preceding repair. Nevertheless all 15 newly sampled targets were reopened against their sources, the headline routes were checked, and the repaired patterns were sought throughout the design. Earlier computed rows were corroboration only; no earlier section described merely as “sound” was treated as mathematical evidence. The report below records the sampled targets, headlines and both findings without reproducing a per-bullet ledger. There were no maintainer notes to adjudicate.

The design retains arbitrary coefficient fields where permitted, arbitrary staircase functions via their antitone hulls, arbitrary tail parameters, and positive iteration with explicit middle-corner laws. No computational algorithm, good-prime restriction, copied source passage, sorry'd data, `set_option`, or second copy of this roadmap on main was found. All six layers have numbered sections and needs. The author files and source manifest were left unchanged.

### Source verification

Both cited works were readable from the existing legal source-service cache. No locator was explicitly marked unverified by the author. All 15 seeded targets were checked at OAI26lib commit 25d68c0, by file and declaration. The formal source has no printed page numbering; extraction line numbers below identify the inspected text, not public replacement locators. No fetch or new manifest entry was necessary.

| sampled target | source opened | hypotheses and support |
|---|---|---|
| 1.2 Transport along equal kernels | OAI26lib, Extraction/Near.lean, `gauge`, lines 34–50 | Arbitrary source, finite-dimensional targets of equal dimension, equal kernels; existence rather than uniqueness of the extending isomorphism. |
| 2.1 Corners, laws and size | Codes.lean, `Corner` through `Corner.Hom`, lines 39–91; Extraction/Corner.lean, `Laws.vanish`, `Laws.add`, `synth`, `flipMon`, `coarse`, and the morphism statements, lines 41–54, 101–128, 224–289 | A bare corner has two endomorphisms; the laws impose commutation and nilpotence. Stair and tail quotients and morphism directions agree. The general truncated-ring theorem is expressly a separate supplier addition. |
| 3.2 Codes, layering and goodness | Codes.lean, `Size`, `Layer`, `Good`, lines 112–132; Extraction/Strips.lean, `Good.full`, lines 29–32 | Size includes the laws; layering and interpolation are simultaneous over all sites, with the given budgets. Finite-dimensional section spaces are retained. |
| 3.3 Morphisms, extensions, iterated extensions and products | Codes.lean, lines 134–176; CodeHom.lean, lines 25–97; Extraction/Sum.lean, `single`, lines 150–160 | Maps commute with evaluations and corner operators. Extension exactness includes sections and each corner. Iteration starts at one, and its addition rule explicitly requires the middle laws. Products are finite. |
| 3.4 Framing and agreement | Codes.lean, `Frames`, `Agrees`, lines 179–195; `Hom.agrees`, lines 251–255 | Framing uses both synthesis maps and the low-letter vanishing. Agreement identifies all monomial relations and bounds the loss on one side only. Site injectivity supplies agreement without an extra section-injectivity hypothesis. |
| 3.5 Extractors | Codes.lean, `Extractor`, lines 200–210 | All five clauses are present: dimension, framing, agreement, products and descent. Goodness/ranks, positive iteration, arbitrary repertoire and real error have the stated quantifiers. |
| 5.1 Sides, weights and strips | Extraction/Taper.lean, `root`, `payer`, `weight`, `taper`, `credit`, `strip`, `strip_cost`, `allowed`, `bump_allowed`, `sum_taper`, lines 58–156 | The distinct payers, natural subtraction, cutoff budget and taper estimate agree. |
| 5.2 Blank spaces, strip spaces and queries | Extraction/Strips.lean, lines 36–199 | The strip space is an external finite sum, with a separate total map. Memory dimension, rank–nullity, strip bounds, growth, weight-zero surjectivity, coarse vanishing and naturality have the stated assumptions. |
| 5.3 Frames | Extraction/Frame.lean, `simultaneous`, `Frame`, `Good.frame`, lines 33–75 | The source assumes an infinite field for existence. The design labels its finite-field extension and supplies the avoidance argument in §1.1. A frame itself includes goodness and bijectivity of all weight-zero queries. |
| 5.6 Agreement gives near tuples | Extraction/Near.lean, `Agrees.link` through `Frame.near`, lines 67–243 | Equal relation kernels produce the gauges; the one-sided section loss suffices. The combined error map includes all letter-indexed vertical tests; the bound is on their total dimension. |
| 5.7 Frames of extensions and of direct sums | Extraction/Extension.lean, `ExactRows.sq`, `frame`, `Code.Ext.frame`, lines 145–203; Extraction/Sum.lean, `Direct.square`, `Direct.frame`, lines 35–109; Extraction/Frame.lean, `raw`, lines 186–196 | Supplied end frames, exactness and middle laws suffice over any field. Queries on the lifted frame are bijective, and induced tuple maps are exact. Direct sums give the stated tuple isomorphism. |
| 6.1 Isomorphisms of products of tuples | Extraction/Proof.lean, `Tuple.Iso.times`, `Near.pre`, `trivial_iso`, `prod_comm`, `assoc`, `copies_sum`, `SES.times`, lines 31–82 | Operators act coordinatewise. The spectator belongs to both middle and right terms, not to the left term. The copy index is a disjoint sum. |
| 6.3 Descent of frames | Extraction/Proof.lean, `Iter.desc`, lines 140–150 | A supplied frame descends through a positive iterated extension over any field. This statement does not require the field-size hypothesis for frame existence. |
| 6.4 The extraction theorem | Extraction/Proof.lean, `extract`, `Good.extract_spec`, `extractor`, lines 153–187 | The source adds `[Infinite k]` at line 157. The design explicitly identifies #k ≥ 2d as its own extension through §§1.1 and 5.3. All five clauses follow along the stated route. |
| 6.5 Consequences for any extractor | Codes.lean, `Near.symm`, `Extractor.hom`, `app_pi`, `app_copies`, `app_of_copies`, lines 227–277 | A supplied extractor over any field; good inputs; finite products; nonempty reverse-copy index; real error e; exactly one added 1/N. |

The additional source checks included free corners (`Full.head` and `Laws.zero_coeff`, Extraction/Corner.lean lines 80–128), restricted staircase/tail formulas (`Full.stair`, `Full.tail`, lines 185–219), goodness from layers (`Code.of_layer`, Extraction/Proof.lean lines 113–133), extension correction and goodness (Extraction/Extension.lean lines 79–143), direct sums (Extraction/Sum.lean lines 26–81), tuple construction and comparison (Extraction/Frame.lean lines 81–183), and descent with spectators (Extraction/Proof.lean lines 85–150). General κ and n, general finite-length rings, and the finite-field extension are not silently attributed to these narrower source statements.

The manuscript comparison was checked at OAI26TCD Definition 11.1 and Lemma 11.2, printed p. 53; Proposition 11.3, printed p. 54; Definitions 11.4–11.5 and Lemma 11.6, printed p. 55. The visible running page numbers are at extraction lines 2638, 2691, 2742 and 2788. The branch-section diagram, transition coefficients, orbit-closure reduction and jet-filtration application differ from the formal extractor interface as the README says. They are comparisons, not suppliers of an identical theorem.

### Adversarial computations

Use the following nonzero rank-one model G over ℚ or 𝔽₄. Set d = 2, c = 0, h = 1, L = 14, N = 2, b = 116, P = m = 13456, B = 188384, s = 94192 and D = P² = 181063936. At four distinct scalars α_σ take sections `S = ⊕_(j<m) k[z]_(<2(s−j))` and evaluation `Σ_j x^j f_j(α_σ+t)` into each A_(m,B). For an allowed cutoff family, the distinct powers `(z−α_σ)^κ_σ(j)` are coprime and their total degree is at most 2(s−j). Polynomial remainders give simultaneous interpolation at each x coefficient. Thus G is good, dim S = 2353844624 and dim J = 2534895104. These large numbers are evaluations of finite sums, not a purported matrix computation at that scale.

The same model at N = 1 has b = 58, P = 3364, D = 11316496, dim S = 147117812 and dim J = 158430944. A third admissible setup Q uses d = 2, c = 1, h = 2, L = 16, N = 2, b = 780, P = 608400, m = 1216800, B = 9734400 and D = 370150560000. Q tests nonzero c, multiple x layers and the taper's falling portion. A polynomial model with the same degree bound is good here too: its allowed interpolation budget is smaller by c.

The finite monomial check enumerated all upward-closed subsets of the boxes (), (1), (2,3), (3,2), (1,4) and (2,2,2): respectively 2, 2, 10, 10, 5 and 20 ideals. For each of these 49 ideals, truncated multiplication computed its annihilator exponents and the common-kernel exponents independently of reflection. Both agreed with the proposed formulas. Distinct surviving monomials remain distinct under multiplication by one monomial, so these checks also apply in characteristics 2 and 3.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 common complements | x, y, x+y on 𝔽₂² and 𝔽₄² | On the three nonzero 𝔽₂ vectors the value triples are (1,0,1), (0,1,1), (1,1,0): one restricted rank is 0. On 𝔽₄·(1,α), α²=α+1, values 1,α,1+α are all nonzero: ranks (1,1,1), with 3<4. Empty index or n=0 permits U=0. | Sufficient cardinal bound and its failure without a restriction are witnessed. | none |
| 1.2 equal-kernel transport | Constant-coefficient maps k[z]→k² onto the two axes; unequal targets; zero maps | Both kernels are (z); the swap sends (1,0) to (0,1). Identity k→k and inclusion k→k² have kernels 0,0 but target dimensions 1,2. Zero maps admit every automorphism. | Arbitrary source is allowed; equal target dimensions are needed; uniqueness is not claimed. | none |
| Proposed DeformationAndDerivedPatchingAlgebra §7.11 | A=ℤ/4; M=ℤ/2, A⊕ℤ/2, A²,0, with n=1,2,2,0 | Lengths 1,3,4,0 against n·length A=2,4,4,0; presentation-kernel lengths 1,1,0,0. | Equality exactly for the basis cases. | R01: deliver the unit |
| Proposed §7.11 hypotheses | Infinite-length ℤ-module ℤ⊕ℤ/2; 𝔽₄ over 𝔽₂; zero ring | ∞=2∞ despite nonzero torsion. For the residue extension, length=1 but dim over 𝔽₂=2. Over the zero ring, 0=n·0 and every indexed zero family is a basis. | Finite length and residue degree one have content; the zero-ring case is consistent. | none |
| Proposed ZeroDimensionalIdeals §2.5 | A_(2,3), ideal I=(x,t²) | N={(0,0),(0,1)}; reflected annihilator span{xt²,xt}, dimension 2. Products vanish iff f₀₀=f₀₁=0, giving common kernel I of dimension 4=6−2. For A² the quotient has dimension 4=2·2 and I A² dimension 8=12−4. | Both directions of the test hold, including the free-module form. | R01: deliver the unit |
| Proposed §2.5 boundaries | I=0,A; empty variables; exponent 0; nonmonomial I=(x−t) in A_(2,2) | Quotient/annihilator dimensions for I=0,A are 6/6 and 0/0; common-kernel dimensions 0,6. Empty variables give dim 1=empty product. Exponent 0 gives the zero ring. Ann(x−t)=span{x+t,xt} has dimension 2 but its monomials span only dimension 1, also in characteristic 2. | Locality needs positive exponents; annihilator formula needs monomial generation. | none |
| 2.1 laws and size | Regular A_(2,3); k⁶ with zero actions; m=0 | Regular dimensions: J=6, head=1, rank x=3, rank t=4, x²=t³=0. Zero actions have head=6>1. m=0 forces id=0 and J=0. | The laws and head bound exclude the wrong models. | none |
| 2.2–2.3 generation, freeness and reflection | A_(2,3), head lifts 1 and x; coefficient at xt² | Synthesis ranks 6 and 3; head-map ranks 1 and 0. Dimension 6=1·2·3 with head 1 yields the free case. The opposite monomial for xt² is 1: 1·xt²≠0, whereas (xt²)²=0. | Head surjectivity and opposite direction are essential. | none |
| 2.4 arbitrary staircase | (m,B,κ)=(3,4,(3,1,5)), (2,3,(8,7)), (2,2,(0,1)) | Hulls (3,1,1), (3,3), (0,0); quotient dimensions 5,6,0 equal hull sums 5,6,0. Raw sums 9,15,1 would fail. | Antitone hull and truncation handle the generality claimed. | none |
| 2.4 arbitrary tails | A_(3,4), n=0,1,2,3,4,5 | Quotient dimensions 0,1,4,9,12,12 equal min(n,3)min(n,4). | Zero and out-of-window n agree. | none |
| 2.5 coarse corners | A_(4,4), P=2, V=span{1,x,t,xt}, a=b=2 | Synthesis yields 16 distinct monomials; 16=2·2·4. At P=0 the law x^(aP)=0 says id=0, forcing J=0; the dimension hypothesis then gives ab·dim V=0. | Coarse indexing and the degenerate hypothesis are consistent. | none |
| 3.1–3.2 setup and goodness | G; regular corners with S=0; identity endomorphisms | b=116=2·29·2. A cutoff 1 at Y₀ has quotient dimension 13456; evaluation from G has rank 13456, from S=0 rank 0. Identity x=t has head 0 but rank x^m=2534895104, not 0. | Size alone is insufficient; laws and simultaneous interpolation exclude false models. | none |
| 3.3 extension and iteration laws | A_(m,B)→A_(2m,B)→A_(m,B); G copies | End dimensions mB,mB; middle 2mB; middle rank x^m=mB>0. Iterated direct sums of 1,2,3 copies have good ranks 1,2,3, while the inductive rules produce no index 0. | Exactness does not replace the middle laws; positive iteration is explicit. | none |
| 3.4 framing and agreement | G agrees with itself; empty common sections; zero tuple | Self-agreement codimension 0≤1; empty common sections lose 2353844624>1. A frame has memory dimension D=181063936, excluding dimension 0. At h=1 exactly the two letters (i,0,0) vanish. | Agreement is not vacuous and framing fixes the dimension and low letters. | none |
| 3.5 extractor laws | G, zero code and two copies | Required dimensions D,0,2D=181063936,0,362127872; a constantly zero candidate fails at G. For N=2 and e=1/4 the descent conclusion has error 3/4. | Clauses distinguish a genuine extractor from the zero map. | none |
| 4.1 goodness from layering | Two-layer correction in k[x]/x² | Starting section 1+x and correction x give (1+x)−x=1, residual 0; adding instead gives residual 2x in characteristic 0. | Subtraction and nilpotent endpoint match the route. | none |
| 4.2 extensions | Split G→G×G→G | Corner dimensions 2534895104,5069790208,2534895104; section dimensions 2353844624,4707689248,2353844624; image and kernel in the middle have the first dimension. | Exactness and rank addition agree; the nonsplit nilpotence control is above. | none |
| 4.3 finite products | Zero, one and two copies of G | Good ranks 0,1,2; memory dimensions 0,D,2D. Empty product gives the zero code. | Empty and nonempty cases match the same statement. | none |
| 4.4 iterated extensions | Split iterations n=1,2,3 | Good ranks 1,2,3; memory dimensions 181063936,362127872,543191808=nD. | Rank multiplication agrees with the positive inductive definition. | none |
| 5.1 payer and cutoff signs | N=1 setup, j=0; Q at the taper breakpoints | H,a=0 cutoffs (40310,6728,0,0); V,a=1 cutoffs (58,58,58,46864). Each sum is 47038 and plus taper 58 equals budget 47096. For Q, j=P−1,P,P+1,P+b−1,P+b gives taper 780,780,779,1,0. | The two payer conventions and both natural-subtraction transitions agree. | none |
| 5.1 credit and taper bounds | Q, H,a=0,j=0; whole taper sum | Cutoffs (7908419,1825200,0,0) sum to 9733619; plus 780+1 equals 9734400=d(s−j). Sum taper=474856590≤475160400=b(P+b). | Nonzero c and the falling part of the taper satisfy the bounds. | none |
| 5.2 blanks, strips and queries | G; one cutoff at Y₀; Q | For G, blank dimension 2353831168 plus quotient dimension 13456 equals 2353844624=dim S. Each strip blank has dimension 1560896, hence strip space dimension 181063936=D≤182624832. In Q, strip dimension 371337244200≤372523320000. | Rank–nullity and the external-sum bound agree beyond N=1. | none |
| 5.2 coarse vanishing | Q, h=2; a=1,b=0 at a generic site in the initial H strip | Opposite t exponent 15P=9126000; cutoff m+P=1825200; their sum 10951200 exceeds B=9734400, so that product is 0. The low pairs are (0,0),(1,0),(0,1), giving 6 zero letters. | The reflected test gives the stated low-degree vanishing. | none |
| 5.3 frame existence | d=2 over 𝔽₄; zero code | The two sides have 2 and 3 weight-zero queries, both <4. Each query target has dimension D. In G, the strip dimension is also D, so the surjective queries are bijective on the full strip space. At rank 0 all spaces have dimension 0. | The finite-field bound is sufficient; rank 0 causes no choice problem. | none |
| 5.4 tuple of a frame | G | Coarse synthesis source has dimension hLD=14·181063936=2534895104=dim J; the alphabet has 28 letters and 2 prescribed zeros. | The tuple uses the intended memory, not an arbitrary carrier. | none |
| 5.5 comparison | Scalar p(v)=2v on a one-dimensional test space with zero operators | Both intertwining sides are 0 for each v; with nonzero equal scalar operators a they are 2av and a(2v), equal. On v=0 every candidate gives 0=0. | The boundary example alone is correctly labelled nondiscriminating; the coefficient route carries the result. | none |
| 5.6 nearness estimate | G and Q; self-agreement of G | For G, bill bound=90531968 and N·bill=181063936=D. For Q, bill=185075280000 and 2·bill=370150560000=D. In G self-agreement, T=S and U=St give error spaces 0, pay rank 0 and kernel dimension D. | The bound works with N=2 and nonzero c; the actual self-comparison is 0-near. | none |
| 5.7 extension/direct-sum frames | Split G→G×G→G | Memory dimensions D,2D,D; middle image and kernel dimensions both D=181063936, and 2D=D+D. The direct-sum frame has dimension 362127872. | The supplied-frame construction agrees with exactness and sums. | none |
| 6.1 product isomorphisms and spectator | Scalar tuples with operators 1,2; k→k²→k with spectator k³ | Swapping (3,4) after applying the operator gives (8,3), as does applying the swapped operator after swapping. Copy dimensions for dim t=2 and #I=1,#J=2 give 6=2+4. The spectator sequence has dimensions 1,5,4 and kernel/image dimensions 1,1. | Operator directions, copy partition and spectator placement agree. | none |
| 6.2 descent quantifiers | Two singleton witnesses; zero-only repertoire | Disjoint-sum witness has size 1+1=2, independent of repertoire, error and spectator. All tuples generated from the zero-only repertoire have dimension 0; an empty witness would falsely imply approximability of dimension 1. | The finite witness must precede the universal quantifiers and be nonempty. | none |
| 6.3 frame descent | Split iterations of 1,2,3 copies | Descent witnesses have sizes 1,2,3; intermediate splitting and reordering add error 0 in all three cases. | No extra field hypothesis or per-step error is needed once frames are given. | none |
| 6.4 extractor | G over 𝔽₄ and its double | Query counts 2,3<4; output dimensions D and 2D. The last comparison adds 1/N=1/2 once, independent of iteration length. Non-good codes impose no dimension equation. | The finite-field route and five clauses are compatible. | none |
| 6.5 arbitrary extractor consequences | e=1/4,N=2; empty and nonempty copy sets | Product and reverse nonempty-copy conclusions use 1/4+1/2=3/4. For the empty index E(A^∅) has dimension 0, while E(G) has dimension D>0; the premise over a zero-only repertoire cannot imply its reverse. | Exactly one error increment and nonempty reverse-copy hypothesis are required. | none |
| Overview product law (R03) | G and H with zero corners and S_H=k | dim S_H=1>0; dim S_(G×H)=2353844625>2353844624, so neither H nor G×H has a frame. The §6.4 map gives dim E(G×H)=0, versus dim(E(G)×E(H))=181063936+0. | No nearness between these different dimensions; the overview needs the good-factor hypothesis already in §3.5. | add “of good codes” |
| R02 ownership boundary | Named consumer versus available owners | TwistedBundlesAndHermitianPencils: 0 matching main/open/board roadmap folders, 0 merge-order entries; Part I: 1 readable board design with §§1.1–1.3. | The claimed existing owner is unsupported; the extractor itself has no dependency on it. | qualify as planned work |

The arithmetic examples check the normalization and plausible wrong variants; they are not substitutes for the proof routes. In particular, the N=2 examples test the quantitative bound while the self-agreement example computes only a zero defect. The source's equal-kernel argument, single combined error map and rank–nullity bound supply the general comparison.

### Pinned declarations and ownership

The inspected pins are Mathlib `9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52` and Tau Ceti `f98bd9c3c208db35fc8f57a4d28b8c152fb83008`. The following declarations were opened, with their surrounding hypotheses, rather than inferred from names. Paths in this table are relative to the indicated library.

| file and line at the pin | declaration or definition | what it supplies and what it does not |
|---|---|---|
| Mathlib/Algebra/Module/Submodule/Union.lean:33,92 | `Submodule.iUnion_ssubset_of_forall_ne_top_of_card_lt`; `exists_forall_notMem_of_forall_ne_top` | Avoidance with a strict cardinal bound; infinite-field specialization. No finite-dimensional ambient hypothesis is needed for the former. |
| Mathlib/LinearAlgebra/FiniteDimensional/Basic.lean:89 | `Submodule.exists_linearEquiv_restrict_eq` | Extension of a linear equivalence between finite-dimensional subspaces. |
| Mathlib/LinearAlgebra/Isomorphisms.lean:38; Dimension/Free.lean:260 | `LinearMap.quotKerEquivRange`; `LinearEquiv.ofFinrankEq` | Quotient–range isomorphism and an isomorphism from equal finite ranks. Together with the preceding extension theorem they prove §1.2. |
| Mathlib/LinearAlgebra/FiniteDimensional/Lemmas.lean:173,204 | `LinearMap.finrank_range_add_finrank_ker`; `injective_iff_surjective_of_finrank_eq_finrank` | Rank–nullity and equal-dimension injective/surjective equivalence with the finite-dimensional assumptions. |
| Mathlib/Algebra/Module/Projective.lean:106; LinearAlgebra/Basis/VectorSpace.lean:240 | `LinearMap.exists_rightInverse_of_surjective`; `exists_leftInverse_of_injective` | Linear splittings; projectivity for the right inverse is available over the field here. |
| Mathlib/Algebra/MvPolynomial/Eval.lean:576; Algebra/Algebra/Subalgebra/Lattice.lean:760; Algebra/Module/RingHom.lean:57 | `MvPolynomial.aeval`; `Algebra.isMulCommutative_adjoin`; `Module.compHom` | Evaluation in the commutative subalgebra generated by the commuting corner operators, then restriction of scalars. Evaluation does not by itself make a noncommutative endomorphism ring commutative. |
| Mathlib/LinearAlgebra/Prod.lean:655,683,841; LinearAlgebra/Pi.lean:505 | `LinearEquiv.prodComm`, `prodAssoc`, `prodUnique`, `sumArrowLequivProdArrow` | Native linear isomorphisms used in §6.1; the coordinatewise intertwining is the tuple-specific assertion. |
| Mathlib/LinearAlgebra/Dimension/Finrank.lean:61 | `Module.finrank` | Defined using cardinal `toNat`; it does not assert finiteness. The README's finite-dimensional standing convention is therefore necessary and is present. |
| Mathlib/RingTheory/Length.lean:30,47,168,245,271,292 | `Module.length`, `length_eq_zero_iff`, `length_eq_add_of_exact`, `length_pi`, `length_of_free_of_finite`, `length_eq_finrank` | Extended-natural length, exact-sequence additivity, finite-product/free-module formulas and length over a field. Finite length is needed to deduce a zero presentation kernel from equality. |
| Mathlib/RingTheory/LocalRing/Module.lean:68; LocalRing/Length.lean:55 | `Submodule.map_mkQ_eq_top`; `IsLocalRing.length_restrictScalars` | Nakayama lifting and the residue-degree factor in restriction of scalars. The proposed algebra form correctly requires residue degree one. |
| Mathlib/RingTheory/MvPolynomial/Ideal.lean:44; MvPolynomial/Basic.lean:201 | `MvPolynomial.mem_ideal_span_monomial_image`; `basisMonomials` | Membership by support and the polynomial monomial basis; these support the quotient/reflection derivation. |
| TauCeti/LinearAlgebra/Submodule/CommonComplement.lean:39 | `Submodule.exists_isCompl_isCompl_of_finrank_eq` | Two equal-dimensional subspaces in a finite-dimensional space over a division ring. It is not the finite-family, arbitrary-source theorem. |
| TauCeti/RingTheory/MvPolynomial/Groebner/NormalForm.lean:183 | `MonomialOrder.IsGroebnerBasis.basisQuotient` | Standard-monomial quotient basis with the Gröbner and leading-coefficient assumptions. It does not supply reflected annihilators or the common-kernel characterization. |
| TauCeti/RingTheory/Length/Free.lean:23,41 | `Module.length_eq_rank_mul_length_of_free`; `toNat_length_eq_finrank_mul_of_free` | Formulas assuming freeness, not the numerical converse for a specified generating family. |

Object searches covered the pinned libraries, main, the board and indexed open heads, using the roadmap search/show tools for open work. They distinguished linear common complements from subgroup complements, equal-kernel transport from tensor-relation or volume comparisons, and general reflected monomial annihilators from standard-monomial bases. No additional owner of the whole new finite-family complement theorem, transport theorem, code/extractor theory or the two general supplier statements was found. The consumer's contracts already cite the existing basis and two-subspace results rather than claiming those special cases as new.

For nearby roadmaps, `TauCetiRoadmap/MultivariateSignDetermination/README.md`, §1.2 at line 61 and ownership at lines 273–282, supplies coordinate multiplication, Hermite/Tarski queries and sign reconstruction, importing standard-monomial bases; it does not own this extraction or annihilator theorem. `TauCetiRoadmap/LieGroupoidsPoisson/README.md`, §G0.4 at lines 352–359, uses two equal-dimensional real subspaces. `TauCetiRoadmap/JetSchemesAndArcSpaces/README.md`, §0.1 at lines 100–119, treats one-variable truncations over general commutative bases. `TauCetiRoadmap/BabaiInvariantGroups/README.md` at open PR #7623, §4.1 at line 260, treats complements of finite-group subgroups through coset actions. None duplicates the proposed family theorem. These main-roadmap scope passages also supplied the requested comparison with the repository's existing prose practice.

Part I is an actual earlier board design, not an invented supplier: `packages/RankTestsAndBlockApproximation/design/README.md`, §§1.1, 1.2 and 1.3 at lines 36, 56 and 78. They define tuples and exact sequences, nearness using a common subspace that need not be invariant, and the least approximation relation with its five closure rules. Part II's §6.1 adds the product/spectator identities that Part I does not state and explicitly locates their subject with Part I. The two supplier additions remain with the active main-roadmap owners specified in R01. No conflicting second adder of either id was found in the inspected work; PR #3027 does not add §7.11. No dropped citation id or second copy of this roadmap was found.

Overlap check: read MultivariateSignDetermination, the sole member of the three closest-roadmap lists (both open lists were empty); the shared standard-monomial quotient basis is owned by pinned Tau Ceti, while sign determination belongs to MultivariateSignDetermination and code/frame extraction belongs here. The proposed reflected-annihilator theorem belongs to ZeroDimensionalIdeals §2.5 once delivered.

### Supplier citations and dependency checks

Every cross-roadmap needs citation was resolved again. For readability a range is one row, with all of its sections checked. Repeated citations in Dependencies and the contracts use the same sections and meanings. “Proposed” below is not a claim that the supplier currently contains the statement.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | ZeroDimensionalIdeals §2.5 | no delivered unit | proposed text does | Box basis/locality for e=(m,B); R01. |
| 2.3 | DeformationAndDerivedPatchingAlgebra §7.11 | no delivered unit | proposed text does | Local length equality and residue-degree-one conversion; R01. |
| 2.3 | ZeroDimensionalIdeals §2.5 | no delivered unit | proposed text does | Dimension of the truncated algebra; R01. |
| 2.4 | ZeroDimensionalIdeals §2.5 | no delivered unit | proposed text does | Free-module quotient dimensions and reflected-monomial test; R01. |
| 3.4 | RankTestsAndBlockApproximation §1.1 | board §1.1, line 36 | yes | Tuple and maps on the same alphabet. |
| 3.5 | RankTestsAndBlockApproximation §§1.1–1.3 | board lines 36,56,78 | yes | Tuples, nearness, approximation and nonempty-copy rule. |
| 5.4 | RankTestsAndBlockApproximation §1.1 | board line 36 | yes | Tuple carrier and its dimension. |
| 5.5 | RankTestsAndBlockApproximation §1.1 | board line 36 | yes | Intertwining maps and isomorphisms. |
| 5.6 | RankTestsAndBlockApproximation §1.2 | board line 56 | yes | Equal-dimensional targets, an ambient isomorphism and a common subspace; no invariance demanded. |
| 5.7 | RankTestsAndBlockApproximation §1.1 | board line 36 | yes | Short exact sequence of tuples and product tuple. |
| 6.1 | RankTestsAndBlockApproximation §§1.1 and 1.2 | board lines 36,56 | yes | Coordinatewise carriers; 0-nearness and composition. Product identities are the new targets here. |
| 6.2 | RankTestsAndBlockApproximation §§1.1 and 1.3 | board lines 36,78 | yes | Spectators, splitting, isomorphism transport and nonempty-copy descent. |
| 6.4 | RankTestsAndBlockApproximation §§1.2 and 1.3 | board lines 56,78 | yes | One comparison followed by the near rule, adding only 1/N. |
| 6.5 | RankTestsAndBlockApproximation §§1.2 and 1.3 | board lines 56,78 | yes | Symmetry, products, near rule and nonempty-copy descent. |
| Conventions and contracts | RankTestsAndBlockApproximation §§1.1–1.3 | board lines 36,56,78 | yes | Same alphabet, arbitrary real error, finite products and zero tuple at every error. |
| Ownership of additions | DeformationAndDerivedPatchingAlgebra §7.5 and Layer 7 endpoint | main lines 1442,1566 | yes, as placement/context only | Existing local freeness criteria are not the proposed specified-generator length test. |

The two proposed units have valid algebraic routes from the pinned declarations above. No opaque “standard comparison” is being used to conceal a further mathematical input. The unresolved issue is their ownership/delivery artifact, not a missing argument for either statement. All internal needs and all layer dependency paragraphs were read; no upward edge, section cycle or forbidden supplier was found. Supplier references use the full roadmap names and the appropriate section signs.

The dependency check output was:

```text
candidate: RankTestsAndBlockApproximationPartII is not in the merge order yet; checked as if placed after RankTestsAndBlockApproximation (the intake inserts it when its design is accepted)
depcheck: 62 roadmaps, 221 edges, 0 problem(s)
```

The section check output was:

```text
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:137: ZeroDimensionalIdeals §2.5: mentioned in the README, never defined
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:177: DeformationAndDerivedPatchingAlgebra §7.11: mentioned in the README, never defined
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:177: ZeroDimensionalIdeals §2.5: mentioned in the README, never defined
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:203: ZeroDimensionalIdeals §2.5: mentioned in the README, never defined
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:327: RankTestsAndBlockApproximation §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:346: RankTestsAndBlockApproximation §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:346: RankTestsAndBlockApproximation §1.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:565: RankTestsAndBlockApproximation §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:585: RankTestsAndBlockApproximation §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:608: RankTestsAndBlockApproximation §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:632: RankTestsAndBlockApproximation §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:666: RankTestsAndBlockApproximation §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:666: RankTestsAndBlockApproximation §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:692: RankTestsAndBlockApproximation §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:692: RankTestsAndBlockApproximation §1.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:727: RankTestsAndBlockApproximation §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:727: RankTestsAndBlockApproximation §1.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:749: RankTestsAndBlockApproximation §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:749: RankTestsAndBlockApproximation §1.3: no roadmap has that name
sections: 19 finding(s) against 8e4da044f280 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

The four unresolved addition citations are R01. The other fifteen lines refer to the real earlier board design of Part I, whose three sections are resolved in the table above. No CYCLE, HELD, NO-NEEDS or UNSECTIONED line appears.

### Headlines, acceptance signatures and downstream use

The overview's four headline groups are free corners with arbitrary staircase dimensions (§§2.3–2.4); goodness from layering and its extension/product/iteration stability (§§4.1–4.4); extraction and its approximation consequences (§§6.4–6.5); and finite-family common complements (§1.1). The design's Formal statements paragraph plans acceptance signatures for §§1.1, 2.4, 4.1–4.4 and 6.4–6.5. There is no `Suggested.lean` in this design deliverable, so no passing elaboration, retained-binder check, one-tactic probe or completed headline-coverage claim is made. Elaboration: **not available (this lane does not elaborate)**. The actual signature choices, including the free-corner assertion and the limit on definitions needed to state the headlines, remain to be checked on the package's Lean file. No absent-file padding finding is manufactured at the design stage.

The README's backticked library names were resolved against the pins as above; no backticked declaration presented as an implemented local API was found. The planned namespaces and carriers are not treated as declarations that already exist. In particular, a future acceptance file must not turn the source's whole API into an acceptance catalogue or introduce empty predicates for presently unavailable structures. There is no metadata file in this design deliverable on which to assess a core key.

I chose three downstream statements from the overview, §3.5 and the downstream consumer paragraph: stability of good codes, the five-clause extractor theorem, and its approximation consequences. Their clauses have the following providers; the supplier delivery problem is explicitly retained rather than made conditional acceptance.

Downstream use: goodness and its stability, 7 clauses: setup and budgets → §3.1; laws/size/interpolation → §3.2; free corners → §§2.1–2.3 plus the undelivered supplier units in R01; layer-to-good implication → §4.1; extension with middle laws → §§3.3 and 4.2; finite product with summed rank → §4.3; positive iteration with multiplied rank → §§3.3 and 4.4.

Downstream use: existence of a five-clause extractor, 9 clauses: field and setup with #k≥2d → §§1.1, 3.1 and 5.3; code/good-rank input → §3.2; tuple/nearness/approximation language → Part I §§1.1–1.3; one map on all codes → §6.4's chosen-frame/zero definition; dimension rP² → §§5.2–5.4; framing → §§3.4 and 5.4; agreement comparison → §5.6; finite-product comparison → §§4.3, 5.7 and 6.1; descent for every repertoire and real error through positive iteration → §§6.2–6.4. The corner route uses the two missing deliveries in R01; no further clause gap was found.

Downstream use: consequences for an arbitrary supplied extractor, 6 clauses: extractor over any field → §3.5; good inputs and site-injective morphism → §§3.2–3.4; near conclusion → §6.5(a); finite-product approximation at common error e → §6.5(b) and Part I §1.3; forward copies including empty index → §6.5(c); reverse copies with finite nonempty index and exactly one added 1/N → §6.5(c) and Part I §§1.2–1.3.

These are mathematical clause checks in the README and available suppliers, not Lean elaborations. The claimed sheaf/jet consumer cannot currently be checked as an existing roadmap; R02 corrects that ownership claim without adding its sheaf-theoretic construction to this scope.

### Wording, arrangement, reuse and research scope

I compared the 15 sampled passages, five further passages (§§1.1, 2.3, 2.4, 4.1 and 5.4), and six manuscript-comparison entries with their source text: 26 passages across two source keys. No copied prose, translated passage, source table, figure, exercise list or numerical dataset was found. Shared formulas, declaration names and unavoidable mathematical hypotheses were not counted as copied expression. The ten formal modules are locators for statements and routes, not an adopted table of contents.

OAI26lib has all 28 numbered-target Locator paragraphs. Its module partition does not map one-to-one to the six roadmap layers: the roadmap separates general linear algebra and corners from code interfaces, gathers stability before the strip/frame construction, and ends with descent and extraction. The internal order is required by explicit needs: §3.2 uses §2.3, §4.2 uses §3.3, §5.7 uses §§4.2–4.3, and §6.4 uses §§5.6–5.7 and §6.3. OAI26TCD's contents at extraction lines 324–342 place §11 inside a much larger geometric argument; those source sections are not the roadmap's layer scheme. The comparison table is the author's comparison of different interfaces, not a reproduced table.

The source is OpenAI's own repository and preprint, not a third-party mirror. The cached `openai/math` file `lean/LICENSE` at the cited commit identifies Apache License 2.0; this resolves the preceding review's factual uncertainty about the formal library's stated licence. There is no Lean signature file here to compare for identical binder/name reuse. The personal identity of the other operator is not supplied, so no claim of an author-identity match is made.

The subject is algebra and linear algebra, with a lowest rung directly on pinned finite-dimensional vector spaces, module length and polynomial quotients. The formal code/frame/extraction theory and its use in the Tate-conjecture manuscript are covered by maintainers' decision 1 despite the absence of a refereed venue. However, the finite-field frame/extractor headline is expressly absent from that formal development (README lines 535 and 725; OAI26lib Extraction/Frame.lean `Good.frame` and Extraction/Proof.lean `extractor` assume an infinite field). Neither inspected source provides a refereed venue carrying that added headline. Its mathematical derivation checks, but the decision explicitly covers only what those developments carry. That remaining scope question is for the maintainers.

Source independence: 26 passages compared with 2 sources; no copied expression or reused source material found. Largest share OAI26lib, 28 of 28 numbered-target Locator paragraphs; its module organisation and OAI26TCD's contents were compared with the dependency-driven layers and found independent.

Research link: OpenAI's 2026 formal development supplies the code/frame/extraction theory accompanying its Tate-conjecture manuscript. OAI26TCD §11, Proposition 11.3 and Lemma 11.6 connect frames, tuple comparison and jet descent. This rests on the inspected manuscript and the README's comparison, without identifying their different statements.

Scope: POSSIBLY OUT OF SCOPE — Algebra and linear algebra. OAI26lib is OpenAI's 2026 formal repository; OAI26TCD is its unrefereed preprint. Decision 1 covers their carried theory. The additional finite-field frame/extractor headline is explicitly absent from that formal development; no refereed source for it was established in the inspected sources. Its route checks mathematically, but this extra headline's scope qualification remains for the maintainers.

## Not verifiable

- Lean elaboration, `#check @name` and one-tactic probes: not available in this lane, and no `Suggested.lean` is present in the design. No formal build was run or claimed.
- The source development was read as text; its compilation at its own toolchain was not run. The report verifies the located signatures, hypotheses and mathematical routes, not that external build.
- Detailed downstream sheaf/jet interfaces: no readable TwistedBundlesAndHermitianPencils or RankGapsOnThickCrossesPartII roadmap was available on main, the indexed open heads or the board. The former's positive ownership claim is R02. DivisorClassesOnSurfacesOverFiniteFields has a board target document, but no design README with a resolved frame interface; it is not used as a supplier here.
- A match between the pull-request author's identity and a source author cannot be assessed from the supplied identity information. The cited works identify OpenAI as author.
- No published/refereed source carrying the added finite-field extractor headline was established from the inspected materials. This is a human scope question, not a mathematical finding.

Automatic checks set aside as false positives: the fifteen section-check lines saying that no roadmap named RankTestsAndBlockApproximation exists. Its board design supplies §§1.1–1.3 at lines 36, 56 and 78 and is earlier in the merge order. The four unresolved citations to the proposed algebra additions are not set aside.

## Source issues

- none

## For the human reviewers

- The finite-field extractor headline in README §6.4 is absent from OAI26lib's infinite-field theorem. Decision 1 covers the formal source's carried theory; whether this added headline meets the project's scope rule remains unresolved by the inspected sources.
- The repair response disputes whether design-stage work may deliver supplier-addition artifacts. README lines 137, 177 and 203 still cite absent sections. This review's no-gap requirement keeps R01 open; please settle the staging conflict before another identical repair round.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "8c6357fc7f583a41375b1b9143d58f1a092b59a3", "job": "REV-DESIGN-RankTestsAndBlockApproximationPartII~7", "model": "gpt-6-astra", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-3"} -->
