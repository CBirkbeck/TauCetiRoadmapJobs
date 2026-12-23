<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40743#issuecomment-7980852630 -->
Review (claude) of 9e41f61

Verdict: accepted

> [!WARNING]
> **Possibly out of scope.** Field: algebra and linear algebra, mathematics. Sources: OAI26lib (a formal repository) and OAI26TCD (OpenAI Math Release preprint, 2026, not refereed), both read; decision 1 covers what that development carries. It carries extraction for infinite fields, common complements for infinite fields and staircases for bounded antitone cutoffs; the forms for #k ≥ 2d, #I < #K and every κ are this roadmap's, each with a route from pinned Mathlib and no refereed source. No author of a source matches the pull request's author.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 22 passages compared with 2 sources (the 15 sampled sections, 1.1, 1.2, and five rows of the comparison table against OAI26TCD Proposition 11.3, Definitions 11.4–11.5 and Lemma 11.6), none shared beyond forced phrases of at most six words; largest share OAI26lib, 28 of 28 section locators; contents compared with OAI26lib's ten modules: independent (Codes.lean is split over Layers 2 and 3, Extension.lean and Sum.lean over Layers 4 and 5, Layer 1 is drawn from Frame.lean and Near.lean; the order of Layers 2–6 is forced by 3.2 ← 2.3, 4.2 ← 3.3, 5.2 ← 2.4, 5.7 ← 4.2 and 4.3, 6.4 ← 5.6 and 5.7).

**Research link:** the extraction theorem is the linear algebra of Section 11 (Proposition 11.3, Lemma 11.6) of OpenAI (2026), "The Tate conjecture for divisors in positive characteristic", and is used in the accompanying formal library only for the compression of jets; README Summary and comparison table, and OAI26TCD pp. 52–56 as read.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Possibly out of scope: frames and extractors over finite fields with at least 2d elements are not in the formal development that the maintainers' decision covers. The design is accepted: the one finding of the previous review is settled, every sampled statement agrees with the formal library at its locator, and the recomputed instances bear out the statements and Checks. There are no findings; four small corrections and one format note go to the package stage, none blocking.

## C01 — The consumer notes call two roadmaps "planned names that no roadmap carries", but open roadmaps of both names exist, and one of them already states the compression interface

A reader of Downstream consumers (lines 785–786) and of the bullet on jets in Scope and ownership (line 810) is told that RankGapsOnThickCrossesPartII and TwistedBundlesAndHermitianPencils are names nothing carries. Both are open roadmaps today (pull requests 7710 and 7673; a TwistedBundlesAndHermitianPencilsPartII is open as pull request 7915). RankGapsOnThickCrossesPartII §15.2 defines frames of bundles, letters on `[d] × [h] × [l]`, hits and compressed families, and its §15.3 takes compressed families as input, which is what line 786 says is "planned". Its own Downstream consumers names the producer of compressed families as a proposed TwistedBundlesAndHermitianPencilsPartIV. The open TwistedBundlesAndHermitianPencils (Layers 0–5) and its Part II (Layers 1–4) contain no codes of sheaves and no compression of jets; I searched both for "code", "compression" and "extract" and found nothing.

None of this touches a statement or an ownership: the frames of that §15.2 are frames of twisted bundles on a thickened curve, a different object from the framing of a tuple by a code in 3.4. The smallest change is to say that RankGapsOnThickCrossesPartII is an open roadmap whose §§15.2–15.3 take compressed families as a hypothesis, and that the part on codes of sheaves and the compression of jets is stated by no roadmap, on main or open (naming it as that roadmap names it, or by no name). The `consumers` entries of `design/plan.json` carry the same two sentences.

## C02 — The algebra form of the length test says "an A-module" where its route and its use are for finitely generated ones

In the contract for DeformationAndDerivedPatchingAlgebra (line 872) the algebra form reads: the length over A of an A-module is its dimension over k. The route proves it through Mathlib `Module.length_eq_finrank`, which assumes `Module.Finite`, and this README's Conventions take dim to be `Module.finrank`. For A = k and M a space of countably infinite dimension the length is ∞ and the finrank is 0, so an implementer who writes the sentence with finrank states something false. It is true for every module when dimension is read in ℕ ∪ {∞} (Mathlib `Module.length_eq_rank`, in the same file). Both uses (2.3(a), 2.5) are finite-dimensional. Say "a finitely generated A-module", or say that the dimension is taken in ℕ ∪ {∞}; the unit text held in the plan's `gaps` entry has the same sentence.

## C03 — The remark in 2.2 names Nakayama's lemma for a nilpotent ideal without the citation the filed text gives it

The route of 2.2 is complete by its induction, and line 159 then adds "Equivalently, apply Nakayama's lemma for the nilpotent maximal ideal (x, t)". 2.2 has no finiteness hypothesis on J, so the finite form in Mathlib does not give this; the statement that does is DeformationAndDerivedPatchingAlgebra §7.5 ("across a nilpotent ideal, arbitrary lifted residue generators span … no finite Nakayama hypothesis is needed", which I read on main), and §2 of the filed text of board issue 40600 cites exactly that section for this step. Add the citation to the sentence, in prose and outside the `*Needs:*` line, since the stated route does not use it. The ideal is maximal only for m, B ≥ 1; for m = 0 or B = 0 the ring is zero and J = 0, as 2.1 says.

## C04 — The list of statements planned for the Lean file omits the freeness of 2.3(a), with which the first headline of the Summary opens

The Summary's "Free corners" headline has two sentences: J is free of rank r over A_(m,B) (2.3(a)), and the staircase dimension (2.4). The Formal statements bullet of Conventions (line 53) lists 1.1, 2.4, 4.1–4.4, 6.4 and 6.5. 2.3(a) is statable on the carriers the same bullet already plans (corners with laws and size): "for every linear section f of sq_1 the synthesis map is bijective, and dim J/𝔪J = r" needs no module structure over A_(m,B). Add 2.3(a) to the list, or say there why 2.4 alone carries the headline; otherwise the package meets the rule on statable headlines.

## N01 — The Summary uses d before fixing it

"2d corners" and "[d] × [h] × [L]" appear in the second paragraph of the Summary, while "d ≥ 2 throughout" is first said in Conventions. A clause "for a fixed d ≥ 2" in the Summary would do.

## Verified sound

**The previous review's finding.** F01 (the two supplier additions "described but not delivered"): its request for the units is closed at the design stage; what it says of the entries is checked below. The repaired passages read, in 2.3(a): "the algebra form of the length test for freeness, the section that this roadmap adds to DeformationAndDerivedPatchingAlgebra as §7.11 (stated under the supplier contracts below)"; in 2.4: "of the section on monomial ideals of truncated polynomial rings that this roadmap adds to ZeroDimensionalIdeals as §2.5 (stated under the supplier contracts below)"; in the Layer 2 Dependencies: "a section this roadmap adds at the end of that roadmap's Layer 7". Repaired. I searched the rest of the README for the pattern: §7.11 and §2.5 occur in Conventions (twice), 2.1, 2.3, 2.4, 2.5, the Layer 2 Dependencies, Scope and ownership and the two contracts, and every occurrence says the section is added by this roadmap. No sentence says a supplier states either statement today. The new clause "For m, B ≥ 1" in 2.1 is right: the planned unit assumes every e_i ≥ 1, and for m = 0 the ring is zero.

**The two planned additions, as statements.**

- Length test for freeness, DeformationAndDerivedPatchingAlgebra Layer 7. The roadmap is on main; Layer 7 there runs §7.1–§7.10, so §7.11 is the next free id, and the only "§7.11" in that README follows an author's name (a source locator). The plan's `gaps` entry and the README contract agree. The statement is general (any commutative ring of finite length; ℤ/9 contains no field). It sits beside §7.5, whose freeness criteria over local rings with nilpotent maximal ideal do not include it. Not stated at the pins: `Mathlib/RingTheory/Length.lean` has `Module.length_eq_add_of_exact`, `Module.length_pi`, `Module.length_of_free_of_finite`, `Module.length_eq_finrank`, `Module.length_eq_zero_iff` and no freeness test; `TauCeti/RingTheory/Length/` (Free, RelationBound, Kernel and eleven more files) has no theorem relating length to freeness or to a basis; no roadmap on main states it, and no other board plan adds to Layer 7 of that roadmap.
- Monomial ideals of truncated polynomial rings, ZeroDimensionalIdeals Layer 2. On main; Layer 2 runs §2.1–§2.4, §2.5 is free, and that README has no "§2.5". Its Layer 2 works with ideals of `MvPolynomial σ K` over a field and local rings at points, and the Check of its §2.1 has (x², y²). General: any field, any finite set of variables, any e ≥ 1. Not stated: in `TauCeti/RingTheory/MvPolynomial/` annihilators occur only for cokernels (`Quotient/Span.lean`) and torsion sets (`Ideal.lean`); JetSchemesAndArcSpaces has one-variable truncations only; no roadmap on main matches "opposite monomial" or annihilators of monomial ideals.

**Maintainer notes.** Note 1 (both entries recorded, general, in the right supplier and layer, not stated elsewhere): holds, as above; no finding. Note 2 (the ids are the next free ones and the README marks each use as planned): holds; no passage reads as if the section were on main.

**Source sample** (OAI26lib at commit 25d68c0, read as text; all fifteen sampled targets, and 1.1, 1.2, 5.1).

| target | declaration read | agreement |
|---|---|---|
| 2.1 | Codes.lean: Corner, mon, tail, square, stair, Laws, Size, Hom; Corner.lean: Laws.vanish, Laws.add, synth, flipMon, coarse, Laws.coarse, coarse_mon, Hom.mon_map(_eq), Hom.stair(_map_eq), Hom.tail_map_eq, Hom.sq | definitions identical; Size has finiteness, dim = r·m·B and the bound on J/(xJ + tJ); no laws inside the corner's size |
| 2.5 | Corner.lean, Laws.coarse_bij | laws (aP, bP), J and V finite-dimensional, sq_P ∘ f onto, dim J = ab·dim V |
| 3.2 | Codes.lean: Code, Laws, Size, Layer, Good; Strips.lean: Good.full | size includes the laws; the layer condition is x^(j+1)J + x^j t^κ J; mB > 0 from P ≤ m, B |
| 3.3 | Codes.lean: Hom, SiteInjective, Iso, Short, Ext, Iter, pi, copies; CodeHom.lean | Iter.one from an isomorphism, Iter.add with Ext L D R and the laws of D; products over any type |
| 3.4 | Codes.lean: Frames, Agrees, Corner.Hom.mon, Code.Hom.agrees | H with the W sites, V with the Y sites; one-sided bound dim S_A ≤ dim f(S′) + r |
| 3.5 | Codes.lean: Extractor | five fields: dim, frames, agrees, pi (product near E of product), iter |
| 4.1 | Proof.lean: Code.of_layer | size and layering; descending induction, u − u′ |
| 4.3 | Sum.lean: Direct, laws, good, Hom.Iso.direct, single, direct_pi; Codes.lean: Good.copies | finite index, both assemblies bijective, rank Σ r_i |
| 4.4 | Proof.lean: Iter.good; Codes.lean: Good.iso | rank n·r; first rule through a direct sum with one summand |
| 5.2 | Strips.lean: Good.sq_dim, interp, blank, Strips, total, query, Good.blank, Good.strip_dim, Good.grow, Good.query, Good.coarse_zero, Hom.* | (a)–(e) as stated; bound rP² + br(P + 2cm) |
| 5.4 | Frame.lean: root, launch, norm, uniq, sections, atY, sections_bij, synth_bij, coeff, tuple, synth_eq, solve, frames | sec_s, Φ_i through coarse_bij with (h, L), low letters through zero_coeff and coarse_zero |
| 5.5 | Frame.lean: compare, Hom.Preserves, Preserves.op | p any map, predicates on M_A per side, hypothesis used at a = b = 0 for H |
| 5.6 | Near.lean: gauge, Link, Agrees.link, memory, blank, Error, cost_bound, test, Bill, bill_bound, near, Frame.near_of_agrees, Frame.near | cost_bound b·r + b·r(P + 2cm); bill·N ≤ rP²; no hypothesis on k |
| 6.4 | Proof.lean: extract, Good.extract_spec, extractor, instance of Extraction | `[Infinite k]`; zero tuple outside codes with a frame |
| 6.5 | Codes.lean: Near.symm, Extractor.hom, app_pi, app_copies, app_of_copies | nonempty index in app_of_copies; error e + 1/N |

Also read: Frame.lean `simultaneous` (infinite k, X finite-dimensional, a chosen index; 1.1's wider form is this roadmap's, from Mathlib `Submodule.iUnion_ssubset_of_forall_ne_top_of_card_lt`, whose hypothesis is `s.card < ENat.card K`), Near.lean `gauge` (domain arbitrary, both targets finite-dimensional, as 1.2), Taper.lean (root, payer, weight, taper, credit, strip, bump). OAI26TCD: the running heads give printed pages 52–56 for Section 11; Definition 11.1 and Lemma 11.2 on p. 53, Proposition 11.3 on p. 54, Definitions 11.4–11.5 and Lemma 11.6 on p. 55, as the README and the manifest say. No locator was flagged by the author as unverified.

**Adversarial pass** (values computed this round).

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 | all lines of 𝔽₂² (3) and of 𝔽₃² (4); any 2 of 3, any 3 of 4; I empty; n = 0 | no line is a complement of all 3 (resp. 4): #I = #K + 1; every 2 (resp. 3) lines leave a line free; U = 0 for I empty and for n = 0 | hypothesis #I < #K sharp from above, not necessary at #I = #K | none |
| 1.2 | α = id_k, β = first axis k → k²; α = β = 0 | kernels 0 = 0, dims 1 ≠ 2, no u; for zero maps every isomorphism works; route: u∘α = e⁻¹g α = e⁻¹eφα = β | equal dimensions needed | none |
| 2.1 | A_(2,3); m = 0; exponents with i + j ≥ m + B − 1 | box 6 = 2·3, (1,2) in, (2,0) out; A_(0,B) = 0; i ≤ m−1 and j ≤ B−1 force i + j ≤ m + B − 2 | basis and nilpotency exponent right | none |
| 2.3 headline | r copies of A_(m,B); m = 0; A_(2,2), z_11 = 1 | dim rmB, head r; zero corner has head 0 ≠ r; xt·xt = 0 with z_11 = 1, opposite monomial of (1,1) is 1 | mB > 0 needed; reflection convention fixed | none |
| 2.4 headline (a) | every κ : [m] → {0,…,B+1}, 1 ≤ m, B ≤ 4, J = A_(m,B) | box monomials outside I_κ number Σ κ̂(i) in every case; I_κ = I_κ̂; positions killed by the opposite monomials of Ω_κ equal the complement of the ideal's monomials; 0 mismatches | hull formula and both directions of the test | none |
| 2.4 (b) | 1 ≤ m, B ≤ 5, 0 ≤ n ≤ 7 | codimension min(n,m)·min(n,B), 0 mismatches; A_(3,4): 0, 1, 4, 9, 12, 12 | tails beyond the window right | none |
| 2.5 | P = 0; a = 0; A_(4,4), P = a = b = 2 | J = 0 and ab·dim V = 0, map between zero spaces; source V^∅ = 0; 16 = 2·2·4 | degenerate cases consistent | none |
| 3.1, 3.2 | d = 2, c = 0, h = 1, L = 14, N = 1; family 1 at Y_0 | b = 58, P = m = 3364, B = 47096, s = 23548, ds = B; d(s − j) − c > 11P ≥ 1; staircase tJ misses 1 with S = 0 | least setup; size does not give goodness | none |
| 3.3, 4.2 | k[x,t]/(x^(2m), t^B) | x^mJ and J/x^mJ of dimension mB with x^m = 0 on both; x^m ≠ 0 on J; dim 2mB, head 1 | laws of the middle needed | none |
| 3.4 | S′ = 0; identity morphism | bound becomes dim S_A ≤ r; with f = id it is dim S_A ≤ dim S_A + r | agreement has content only for r < dim S_A | none |
| 3.5 | I empty; n = 1 | zero code good of rank 0, dim E = 0·P² = 0 | boundary cases consistent | none |
| 4.1 | j = m; rank 0 | x^m = 0 gives u = 0; size (q, 0) forces zero corners and sections | induction base right | none |
| 4.3, 4.4 headline | I empty, one, two copies | ranks 0, r, 2r; corners of dimension 2rmB; Iter(A, 2, A × A) gives 2·r | product and iteration agree | none |
| 5.1 | least setup, (H, a = 0) and (V, a = 1) at j = 0; setups (2,1,1,14,1), (2,0,2,16,1), (3,1,1,21,1) | strips 40310, 6728, 0, 0 and 58, 58, 58, 46864, both summing to 47038 = 47096 − 58; credit(1) = 33408; in the three setups the sum identity, credit ≥ P ≥ b and antitonicity of strips and bumps hold at all tested j; Σ taper = 1560896, 2205515, 16777216 against bounds 1574352, 2213900, 16842752 | strip arithmetic right, also with c > 0 and h = 2 | none |
| 5.2 | least setup, r = 1; (d): a + b′ ≤ h − 1 | 3364² = 11316496, 58·3364 = 195112, bound 11511608; t-exponent exceeds (L + h − 1 − a − b′)P ≥ LP | (b) and (d) right | none |
| 5.3, 6.4 headline | d = 2 | weight-0 sites: 2 on H, 3 = 2d − 1 on V; 3 < 4 = #𝔽₄, 3 ≮ 3 | #k ≥ 2d is what 1.1 needs | none |
| 5.4 | (a, b) = (h, L) | dim J_(Y_i) = r·hP·LP = hL·rP² | 2.5 applies | none |
| 5.5 | identity data; W = {0} | conclusion op = op, 0 = 0 | boundary cases, marked as such in the README | none |
| 5.6 | the four setups above, r = 1 | b·r + b·r(P + 2cm) ≤ b·r·P(2ch + 2): 4682804 ≤ 6243584, 2197130 ≤ 4394000, 50331904 ≤ 67108864; N·(1 + dhL)·brP(2ch + 2) = rP² exactly (11316496; 181063936; 285610000; 4294967296) | count attained at the least b | none |
| 6.5 | I empty | E(A^∅) of dimension 0, approximable with every error | nonempty I needed in (c) | none |
| 6.2 | repertoire with only the zero template | each of the five rules of Part I §1.3 keeps dimension 0 | Check true | none |
| length test (C02) | ℤ/9: ℤ/3, ℤ/9 × ℤ/3, (ℤ/9)²; ℤ × ℤ/2 over ℤ; A = k, M = k^(ℕ) | 1 < 2, 3 < 4, 4 = 4; ∞ = 2·∞ without a basis; length ∞ against finrank 0 | main statement right; algebra form needs "finitely generated" under finrank | C02 |
| monomial ideals | e = (2,2), 𝔞 = (x); e = (3), 𝔞 = (x²); 𝔞 = 0 | N = {(0,0),(0,1)}, reflected monomials xy, x, Ann = span{x, xy}, test gives c₀ = c₂ = 0; N = {0,1}, Ann = (x); N the box, test forces f = 0 | annihilator and test right | none |

**Library declarations opened at the pins.** Every backticked Mathlib and Tau Ceti name of the README resolves: the Mathlib names in the files the contracts give, `Module.compHom` in `Mathlib/Algebra/Module/RingHom.lean`, `MvPolynomial.aeval` in `Mathlib/Algebra/MvPolynomial/Eval.lean`, `Module.length_*` in `Mathlib/RingTheory/Length.lean`, `IsLocalRing.length_restrictScalars` in `Mathlib/RingTheory/LocalRing/Length.lean`, `IsLocalRing.map_mkQ_eq_top` in `Mathlib/RingTheory/LocalRing/Module.lean`; Tau Ceti `Submodule.exists_isCompl_isCompl_of_finrank_eq` (division ring, finite dimension through the finrank hypothesis), `MonomialOrder.isGroebnerBasis_self`, `MonomialOrder.standardMonomials` (exponents c with no nonzero member of I of leading exponent ≤ c) and `MonomialOrder.IsGroebnerBasis.basisQuotient` (unit leading coefficients required, automatic over a field).

**Suppliers and order.** RankTestsAndBlockApproximation was read at the head of its open pull request: §1.1 (tuples are finite-dimensional, maps, isomorphisms, short exact sequences, products, copies, repertoires), §1.2 (nearness, composition, products, symmetry, δ ≥ 1) and §1.3 (the five rules; isomorphic tuples, larger errors, copies; the empty product) state what 3.4, 3.5, 5.4–5.7 and 6.1–6.5 use, and its Downstream consumers names this Part II for §§1.1–1.3. The filed GroebnerGeometry §1.2 is on main and itself says the standard-monomial basis is Tau Ceti's and restates none of it; the README cites those declarations. The dependency check and the section check ran:

```text
candidate: RankTestsAndBlockApproximationPartII is not in the merge order yet; checked as if placed after RankTestsAndBlockApproximation (the intake inserts it when its design is accepted)
depcheck: 88 roadmaps, 354 edges, 0 problem(s)
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RankTestsAndBlockApproximation (#7661 at 1531293)
sections: 0 finding(s) against ce93c2e2eb7a (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD or CYCLE line. The overlap facts list no other pull request changing this roadmap, no dropped id and no second copy; no other board plan adds a §7.11 or a §2.5 to these suppliers.

Overlap check: read RankTestsAndBlockApproximation, RankGapsOnThickCrossesPartII and DivisorClassesOnSurfacesOverFiniteFields (open), MultivariateSignDetermination, ZeroDimensionalIdeals and ComprehensiveGroebnerSystemsAndCovers (main); the results list is empty. Tuples, nearness and approximability: RankTestsAndBlockApproximation. Frames of twisted bundles, hits and compressed families: RankGapsOnThickCrossesPartII §15.2 (not this roadmap's framing of a tuple by a code). Standard-monomial bases: Tau Ceti. Monomial ideals of truncated polynomial rings: ZeroDimensionalIdeals, by the planned section. Codes, goodness, frames of codes and extractors: this roadmap alone.

**Principles and completeness.** No algorithm, no `set_option`, no sorry'd data, no machine path, no copied passage. Every section has a `*Needs:*` line and a locator; every Check I evaluated is true, and the three passages that test nothing are labelled "Boundary case" by the README itself. This lane does not elaborate, and a design has no `Suggested.lean`: no elaboration, one-tactic probe or `#check` comparison was run.

**Headlines.** Free corners (2.3(a), 2.4), goodness (4.1–4.4), extraction (6.4, with 6.5), common complements (1.1). See C04 for the planned Lean list.

Downstream use: the extraction theorem (board issue 40600, §6(b)(v), and the Summary), 7 clauses: field with #k ≥ 2d → 5.3 through 1.1; setup q → 3.1; code and goodness of rank r → 3.2; tuple on Λ, nearness, approximability → RankTestsAndBlockApproximation §§1.1–1.3; (dim), (frames) → 5.4(c) with 3.4(a); (agree) → 5.6 with 3.4(b); (product), (descent) → 5.7, 6.1–6.3 with Iter of 3.3.

Downstream use: goodness (§6(b)(i)–(iv)), 4 clauses: size and layering → 3.2, 4.1; extension with the laws of the middle → 3.3, 4.2; finite products → 4.3; Iter(A, n, D) → 3.3, 4.4.

Downstream use: free corners (§2(b), (d), (e)), 4 clauses: laws and size with mB > 0 → 2.1; freeness → 2.3(a), by the planned DeformationAndDerivedPatchingAlgebra §7.11 or by the dimension count from 2.2; staircase and tail dimensions → 2.4, by the planned ZeroDimensionalIdeals §2.5 or by coordinates from 2.3; the membership test → 2.3(b), 2.4.

Filed text: 14 sections compared; departures: none. Board issue 40600: §1 → 2.1; §2 → 2.2–2.5 and the two contracts (the additions stand at the ends of their layers, §7.11 and §2.5, where the filed text has them beside §7.5 and §2.1; (b) for every section, (d) and (e) for every κ and n with the filed antitone and n ≤ m, B forms kept as "In particular"); §3 → 3.1; §4 → 3.2–3.3; §5 → 3.4; §6 → 3.5, 4.1–4.4, 6.4, 6.5 (the filed infinite-field form kept inside "#k ≥ 2d, in particular if k is infinite"); §7 → 4.1; §8 → 4.2–4.4; §9 → 5.1–5.2; §10 → 1.1, 5.3–5.5; §11 → 1.2, 5.6; §12 → 5.7; §13 → 6.1–6.4; §14 → the comparison table. GroebnerGeometry §1.2 is carried as cited: Tau Ceti (the declarations that section names). The filed citation of DeformationAndDerivedPatchingAlgebra §7.5 for Nakayama's lemma is the subject of C03; the statement it served is carried with a complete route. The dropped "nonzero" in the length test is recorded in the design's own report and is true (over the zero ring both sides are 0).

Source independence: 22 passages compared with 2 sources (the 15 sampled sections, 1.1, 1.2, and five rows of the comparison table against OAI26TCD Proposition 11.3, Definitions 11.4–11.5 and Lemma 11.6), none shared beyond forced phrases of at most six words; largest share OAI26lib, 28 of 28 section locators; contents compared with OAI26lib's ten modules: independent (Codes.lean is split over Layers 2 and 3, Extension.lean and Sum.lean over Layers 4 and 5, Layer 1 is drawn from Frame.lean and Near.lean; the order of Layers 2–6 is forced by 3.2 ← 2.3, 4.2 ← 3.3, 5.2 ← 2.4, 5.7 ← 4.2 and 4.3, 6.4 ← 5.6 and 5.7).

Research link: the extraction theorem is the linear algebra of Section 11 (Proposition 11.3, Lemma 11.6) of OpenAI (2026), "The Tate conjecture for divisors in positive characteristic", and is used in the accompanying formal library only for the compression of jets; README Summary and comparison table, and OAI26TCD pp. 52–56 as read.

Scope: POSSIBLY OUT OF SCOPE — Field: algebra and linear algebra, mathematics. Sources: OAI26lib (a formal repository) and OAI26TCD (OpenAI Math Release preprint, 2026, not refereed), both read; decision 1 covers what that development carries. It carries extraction for infinite fields, common complements for infinite fields and staircases for bounded antitone cutoffs; the forms for #k ≥ 2d, #I < #K and every κ are this roadmap's, each with a route from pinned Mathlib and no refereed source. No author of a source matches the pull request's author.

## Beyond the filed text

Frames and extractors over fields with at least 2d elements; staircases for every κ through the hull and tails for every n; the isomorphisms of products of tuples (6.1) as a section; the Checks and boundary cases; the direct derivation of the basis and locality of A_(m,B) in 2.1.

## Not verifiable

- Elaboration: not available (this lane does not elaborate), and the design has no `Suggested.lean`.
- OAI26lib was read as text, not built; the filed status "proved in the collection's Lean development" was checked only as the presence of each declaration with a closed proof term in the ten files.
- The row "Fields" of the comparison table (the manuscript works over an algebraic closure of a finite field) was not located in OAI26TCD; the other rows were read at pp. 53–55.
- Ownership against open pull requests was checked for the six roadmaps of the closest-roadmap lists and the three named in Downstream consumers, not for all open pull requests.

Automatic checks set aside as false positives: none.

## Source issues

- none

## For the human reviewers

- Scope: 5.3 and 6.4 state frames and extractors for #k ≥ 2d, 1.1 for #I < #K, 2.4 for every κ; OAI26lib (Frame.lean, Proof.lean, Corner.lean) has the infinite-field and bounded antitone cases. Whether decision 1 covers these relaxed hypotheses is yours.
- Licence: the ten OAI26lib files read here begin with `module` and carry no copyright or licence header; the manifest records the repository as Apache-2.0 and classes both sources `author-page`.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "9e41f614f1909aa77dfa46cf8d497a7f210ec093", "job": "REV-DESIGN-RankTestsAndBlockApproximationPartII~15", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x29"} -->
