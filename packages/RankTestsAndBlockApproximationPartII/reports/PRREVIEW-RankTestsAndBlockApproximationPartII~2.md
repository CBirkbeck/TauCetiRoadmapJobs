# Review of RankTestsAndBlockApproximationPartII (pull request #8265 at 7d47d0b)
**Verdict:** accepted

**Summary.** Accepted: the full review found no finding. Every statement, Check and worked number of the README was recomputed, the two supplier additions (DeformationAndDerivedPatchingAlgebra §7.11, ZeroDimensionalIdeals §2.5) were reviewed as part of the work, and `Suggested.lean` elaborates with `sorry` as its only warning. There are two small corrections and one format note, none blocking. One question is left for the human reviewers: the Lean definitions agree, name for name, with the Apache-2.0 library they formalise.

## C01 — The description says nothing else changes in the supplier folders, but ZeroDimensionalIdeals also gains a Lean declaration

The description reads "Supplier additions: … (new sections at the end of a layer, cited from this roadmap; nothing else in those folders changes)". At this head `TauCetiRoadmap/ZeroDimensionalIdeals/Suggested.lean` gains 18 lines, the declaration `monomialIdeal_mem_iff_and_annihilator` of the new §2.5, after the closing `end` of its namespace. A reader of the description alone does not learn that a second roadmap's acceptance file changes.

The text that would be right: "new sections at the end of a layer, with the signature of ZeroDimensionalIdeals §2.5 added at the end of its `Suggested.lean`; nothing else in those folders changes".

## C02 — The library has no length test and no annihilator statement, so "the library has their cases for the ring A_(m,B)" attributes to it statements it does not make

In the Conventions, under "Reading the library" (line 49), the README says of the length test for freeness and of the monomial ideals of truncated polynomial rings: "the library has their cases for the ring A_(m,B)". A reader who opens Extraction/Corner.lean to find those cases finds neither a length nor an annihilator: the file proves freeness by a count of dimensions (`Full.head`) and the dimension and membership test of a subspace cut out by opposite monomials (`Full.info`, with `Full.stair` and `Full.tail`). These are the consequences that 2.3–2.5 draw from the two general statements, not cases of them (no inequality of lengths with its equality case, no description of an annihilator).

The smallest change: "the library proves their consequences for A_(m,B) used here, by a count of dimensions (Full.head, Full.info)". The routes of 2.3–2.5 already say this correctly.

## N01 — From 5.1 on, `b` is the setup's block size and `ab` a product, while 3.4, 5.2(d) and 5.4 use `a, b` as the indices of a letter

In 5.1 "for j < m and a < b put … credit(a) = 5dP − 2dab − c" uses the setup's b; in 3.4(a) and 5.4 "Σ_(a<h, b<L)" binds b as an index, and 5.2(d) avoids the clash with b′. A sentence in 5.1 saying that b is the setup's b there and in 5.2, or b′ for the index throughout, would spare the reader the double reading. Wording only.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 common complements (headline; `exists_submodule_forall_bijective`) | 𝔽₂², three lines; two lines; I = ∅; n = 0; K^(ℕ) with two hyperplanes | three lines: no complement, #I = 3 > 2; two lines: third line works, #I = 2 = #K; ∅ and n = 0: U = 0; K·(e₀+e₁) meets neither hyperplane | true as stated (strict bound is Mathlib's `s.card < ENat.card K`) | none |
| 1.1 Check "#I ≤ #K suffices" | irredundant cover, vectors v + cu | #K vectors, each other member holds ≤ 1: ≥ #K + 1 members | true | none |
| 1.2 transport | k → k, k²; shift on k^(ℕ); α = β = 0 | no iso k → k²; u = shift misses e₀; every iso works | true; both hypotheses needed | none |
| 2.1 corners, A_(m,B) | A_(2,2), A_(2,3), A_(0,B), k⁴ with x = t = 0 | dim 4 = 1·2·2; dim 6, xt² ≠ 0, x² = 0, (3·4 = 12 for the wrong box); zero ring; head dim 4 > 1 | true; standard monomials of (X^m, T^B) = box | none |
| 2.2 generation | f(1) = 1 and f(1) = x in A_(2,2); m = 0 | bijection k⁴ → A; image span{x, xt}; J = 0 | true | none |
| 2.3 free corners (headline; `Corner.Size.synth_bijective`) | m = 0 zero corner; A^r; z₁₁ = 1 in A_(2,2) | size (0,B,r) but head 0 ≠ r; head dim r; xt·xt = 0, opposite of (1,1) is 1 | true; mB > 0 in the Lean | none |
| 2.4 staircases and tails (headline; `stair_spec`, `tail_spec`) | κ = (0,1), (1,0), 0, ≥ B in A_(2,2); n = 0, 1, m+1 ≤ B, n ≥ max | hull (0,0): quotient 0 vs Σκ = 1; (1,0): 1; 0; rmB; tail_0 = J; r; r·m·n; rmB | true; hull of κ_n is min(n,B) on i < min(n,m) | none |
| 2.5 coarse corners | A_(4,4), P = 2; a = 0; b = 0; P = 0 | 16 = 2·2·4, monomials x^(2i+i′)t^(2j+j′) cover box once; J = 0 and V^∅ = 0 in each degenerate case | true | none |
| 3.1 setups | d = 2, c = 0, h = 1, L = 14, N = 1 | b = 2·29 = 58, P = 3364, m = 3364, B = 47096, s = 23548, ds = 47096 = B; c < 2ch+2 ≤ b; d(s−j) > 12P | true (2 ≤ b, stronger than the filed 1 ≤ b) | none |
| 3.2 goodness | zero code; A_(m,B) corners with S = 0; x = t = id on k^(mB) | good of rank 0; value 1 at Y₀ ∉ tJ; staircase J but x^m = id ≠ 0 | definition excludes both wrong models | none |
| 3.4 framing and agreement | S′ = 0; identity; h = 1 | dim S_A ≤ 0 + r; f = g = id; op(i,0,0) = 0; dim V_τ = rP² | true | none |
| 3.5 extractors | I = ∅; n = 1 | zero code good of rank 0, dim 0, 0-near; isomorphism is site-injective | definition matches the library's structure field for field | none |
| 4.1 from layers (headline) | j = m; size (q,0) | x^m = 0 gives u = 0; zero corners and sections | route closes; Σκ_σ(j) ≤ d(s−j)−c | none |
| 4.2 extensions (headline) | k[x,t]/(x^(2m),t^B); A = 0 | dim 2mB, head a line, x^m ≠ 0; reduces to transport along a bijection | laws of D needed | none |
| 4.3 products (headline) | I = ∅; A × A | zero code, rank 0; corners 2rmB | true | none |
| 4.4 iterated extensions (headline) | n = 1; A → A × A → A | rank 1·r; Iter(A,2,A×A), rank 2r, agrees with 4.3 | true | none |
| 5.1 strips | smallest setup, (H, a = 0) and (V, a = 1), j = 0 | credit 33640, strip 40310, 6728, 0, 0, sum 47038, +58 = 47096; credit 33408, 58, 58, 58, 46864, sum 47038; Σ taper ≤ (P+1)b + b(b−1)/2 ≤ Pb + P | true | none |
| 5.2 strip spaces | smallest setup, r = 1; (d) exponents | 3364² + 58·3364 = 11316496 + 195112 = 11511608; t-exponent > (L+h−1−a−b′)P ≥ B iff a + b′ < h | true | none |
| 5.3 frames | d = 2 | side H: 2 sites, side V: 3 = 2d − 1 sites; 2d − 1 < #k iff #k ≥ 2d | true | none |
| 5.4 tuple of a frame | smallest setup | dim J_(Y_i) = r·hP·LP = hL·rP²; 28 letters, dim 11316496 | 2.5 applies with (a,b) = (h,L) | none |
| 5.5 comparison | identity; W = {0} | op = op; 0 = 0 (labelled as boundary cases in the README) | route closes by injectivity of Φ^G_i | none |
| 5.6 agreement gives near | smallest setup; N = 1 | 29·58·3364·2 = 11316496 = P²; br(1+P+2chP) ≤ brP(2ch+2); 1-near with S = 0 | true | none |
| 6.1 isomorphisms of products | t = 0 in the sequence; dimensions | g iso; (#I + #J)·dim t on both sides | true | none |
| 6.2 descent of tuples | I = ∅ allowed; repertoire {0} | 0 would descend to every v; each of the five rules keeps dim 0 | nonempty I needed, as stated | none |
| 6.4 extraction (headline; `exists_extractor`) | infinite k; 𝔽₄, d = 2; 𝔽₂, 𝔽₃ | `exists_extractor k q (by simp)` gives the infinite-field form; 3 < 4; no claim | each of the five properties traced to 5.3, 5.4, 5.6, 5.7, 6.2, 6.3 | none |
| 6.5 consequences | I = ∅; φ = id | E(A^∅) dim 0, approximable with every error; 0-near | true; `simp` closes neither Lean statement | none |
| DeformationAndDerivedPatchingAlgebra §7.11 | k[ε]/(ε²); ℤ/9; ℤ; 𝔽₄/𝔽₂; zero ring; n = 0 | lengths 1 < 2, 3 < 4, 4 = 4; kernels 1, 1, 0; ∞ = 2·∞ with no basis; length 1 vs dim 2; 0 = 0 | true; follows from the Mathlib lemmas on its Needs line | none |
| ZeroDimensionalIdeals §2.5 | e = (2,2): (x), (x,y), (x−y), 0, A_e; e = (2,2,2); some e_i = 0; σ = ∅ | N = {(0,0),(0,1)}, Ann = span{xy, x} = (x); Ann(x−y) = span{x+y, xy}; ker(xyz) of dim 7; zero ring: N = ∅, ⊤ = ⊥ | true; Lean statement holds for every e | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | GroebnerGeometry §1.2 | yes, on main | yes | standard-monomial basis, unit leading coefficients (a field here) |
| 2.3 | DeformationAndDerivedPatchingAlgebra §7.11 | yes, added by this pull request | yes | local and algebra forms |
| 2.4 | ZeroDimensionalIdeals §2.5 | yes, added by this pull request | yes | free-module form with e = (m, B) |
| 2.5 | DeformationAndDerivedPatchingAlgebra §7.11 | yes, added by this pull request | yes | equality case for a generating family |
| 3.4 | RankTestsAndBlockApproximation §1.1 | yes, at its open head | yes | tuples on an alphabet |
| 3.5 | RankTestsAndBlockApproximation §§1.1–1.3 | yes | yes | nearness, repertoires, approximability |
| 5.4, 5.5, 5.7 | RankTestsAndBlockApproximation §1.1 | yes | yes | maps, isomorphisms, short exact sequences, products |
| 5.6 | RankTestsAndBlockApproximation §1.2 | yes | yes | δ-nearness; equal dimensions give 1-nearness |
| 6.1 | RankTestsAndBlockApproximation §§1.1 and 1.2 | yes | yes | products of isomorphic families; composition of nearness |
| 6.2 | RankTestsAndBlockApproximation §§1.1 and 1.3 | yes | yes | splitting rule, descent from copies, passage to isomorphic tuples |
| 6.4 | RankTestsAndBlockApproximation §§1.2 and 1.3 | yes | yes | near rule |
| 6.5 | RankTestsAndBlockApproximation §§1.2 and 1.3 | yes | yes | symmetry of nearness is stated in §1.2 |

- Source locators checked against the text: OAI26lib, 8 files opened (Codes, Corner, Taper, Frame, Near, Strips, Proof, Approx; declarations of every sampled Locator line found by name, statements of `simultaneous`, `Good.frame`, `Full.head`, `Full.info`, `Full.stair`, `Full.tail`, `Laws.coarse_bij`, `gauge`, `compare`, `Desc`, `Iter.desc`, `extractor`, `Extraction` read); OAI26TCD, 7 locators (Section 11 on pp. 52–56, Definition 11.1 and Lemma 11.2 on p. 53, Proposition 11.3 on p. 54, Definitions 11.4–11.5 and Lemma 11.6 on p. 55), all as cited.
- Library declarations opened at the pins: 32 Mathlib names and 6 Tau Ceti names, each found in the file the supplier contracts give; statements read for `Submodule.iUnion_ssubset_of_forall_ne_top_of_card_lt`, `Submodule.exists_linearEquiv_restrict_eq`, `IsLocalRing.length_restrictScalars`, `MonomialOrder.IsGroebnerBasis.basisQuotient`, `MonomialOrder.standardMonomials`, `Submodule.exists_isCompl_isCompl_of_finrank_eq`, `LinearMap.exists_injective_comp_of_surjective`, `TauCeti.exists_linearEquiv_comp_eq_of_injective`. Tau Ceti has no family form of 1.1 (its `Submodule/ProperCover.lean` is a different statement).
- Cross-roadmap citations resolved: 12 rows above, plus the consumer claims (TwistedBundlesAndHermitianPencilsPartIV §§ citing 2.1, 3.1–3.5, 4.3, 4.4, 6.5; PartV citing §§4.1–4.4 and 6.4; RankGapsOnThickCrossesPartII §§15.2–15.3; DivisorClassesOnSurfacesOverFiniteFields §§8.2 and 8.4). The restated `Tuple`, `Near`, `ShortExact`, `Repertoire` and `Approx` are identical to those of RankTestsAndBlockApproximation's Lean file.
- Automatic checks: all passed at this head; the dependency check reports `depcheck: 95 roadmaps, 413 edges, 0 problem(s)`; the section check reports `sections: 0 finding(s)` with RankTestsAndBlockApproximation read at its open head; no supplier gap.
- Elaboration: `Suggested.lean` elaborates with 11 `sorry` warnings and nothing else; ZeroDimensionalIdeals' `Suggested.lean` elaborates with the added declaration. One-tactic probe: `simp` closes neither `Extractor.near_of_siteInjective` nor `Extractor.approx_of_copies`; no declaration restates a definition. Every binder is carried in each declaration's own signature (no section variable is relied on for a hypothesis).
- Downstream use: the extraction theorem (filed text §6(b)(v); README Summary), 4 clauses: field with #k ≥ 2d → hypothesis on `ENat.card k`; setup → 3.1; extractor with its five properties → 3.5 over 3.2–3.4; tuples, nearness, approximability → RankTestsAndBlockApproximation §§1.1–1.3. In Lean: `exists_extractor`.
- Downstream use: goodness (clauses (i)–(iv) of TwistedBundlesAndHermitianPencilsPartV's use), 4 clauses: size and layering → 3.2; extension with laws → 3.3, 3.2; product → 3.3; Iter → 3.3. In Lean: `Code.Size.good_of_layered`, `Code.ShortExact.good`, `Code.Good.pi`, `Code.Iter.good`.
- Filed text: 14 sections compared (board issue 40600); departures: none. §2(d),(e), §10(a),(b), §11(1) and §6(b)(v) are carried inside more general statements, each with the filed form kept as a stated special case; Part I's §1(a)–(c) are cited as its §§1.1–1.3 and DivisorClassesOnSurfacesOverFiniteFields §7 as its §§8.2 and 8.4, the numbers those texts have now.

Overlap check: read TwistedBundlesAndHermitianPencilsPartIV, RankTestsAndBlockApproximation, RankGapsOnThickCrossesPartII, TwistedBundlesAndHermitianPencilsPartV, DivisorClassesOnSurfacesOverFiniteFields, MultivariateSignDetermination, ZeroDimensionalIdeals, ComprehensiveGroebnerSystemsAndCovers; corners, codes and extractors: owner this roadmap (PartIV and PartV cite them); tuples, nearness, approximability: owner RankTestsAndBlockApproximation; frames of twisted bundles (RankGapsOnThickCrossesPartII §15.2, DivisorClassesOnSurfacesOverFiniteFields §8.2) are different objects; nothing else shared.

Source independence: 16 passages compared with 2 sources, none shared (longest common run 5 words, a technical phrase); largest share OAI26lib, 31 of 32 locators; contents compared with OAI26lib's ten files: independent (each layer draws on two to six files, and Layer 1 is extracted from inside two of them).

Research link: the extraction theorem is the linear algebra of Section 11 of OpenAI, *The Tate conjecture for divisors in positive characteristic* (2026, unrefereed preprint), whose formal proof of the Tate conjecture for divisors over finite fields and of Birch–Swinnerton-Dyer over function fields uses it; README Summary and OAI26TCD, abstract and §11.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by…") meets published mathematics, personal mathematics and fit: corners, codes, extractors, goodness and extraction are openai/math's (commit 25d68c0; unrefereed; owner OpenAI, not the author). Field: linear and commutative algebra. Statements 1.1 and 6.4 weaken its infinite-field hypothesis by Mathlib's avoidance lemma, keeping its forms as stated cases.

## Not verifiable

- OAI26lib, Extraction/Extension.lean, Extraction/Sum.lean and CodeHom.lean were not opened (the Locators of 3.3, 4.2, 4.3 and 5.7 are outside the sample); the library was read as text, not built.
- The refereed statement behind the avoidance step of 1.1 (A. Khare, Linear Algebra Appl. 431 (2009), 1681–1686) was identified from its arXiv record and a repository listing, not from the publisher's page; the README does not cite it and nothing rests on it.

## Source issues

- none

## For the human reviewers

- Licence: the definitions of `Suggested.lean` (`Setup`, `Corner`, `Code`, `Iter`, `Frames`, `Agrees`, `Extractor`, with their field names) agree with openai/math, lean/OAI/AlgebraicGeometry/FunctionFieldBSD/RankTests/Codes.lean and Extraction/Corner.lean (`synth`); that repository's LICENSE is Apache-2.0, the files carry no header.
