<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43682#issuecomment-7986763372 -->
Review (claude) of 68c7fc7

Verdict: accepted

> [!WARNING]
> **Possibly out of scope.** Field: algebra and linear algebra, mathematics. Sources: OAI26lib (a formal repository) and OAI26TCD (OpenAI Math Release preprint, 2026, not refereed), both read; decision 1 covers what that development carries. It carries extraction and common complements for infinite fields and staircases for bounded antitone cutoffs; the forms for #k ≥ 2d, #I < #K and every κ and n are this roadmap's, each with a route from pinned Mathlib and no refereed source. No source author matches the pull request's author.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 12 passages compared with 2 sources (the four docstrings of OAI26lib's Codes.lean and Corner.lean against 2.3, 3.4, 3.5 and the Lean docstrings; the statements of 5.3 and 6.2 against Frame.lean and Proof.lean; six rows of the comparison table against OAI26TCD Proposition 11.3, Definitions 11.4–11.5, Lemma 11.6 and the remark after Definition 11.5), none copied; the longest shared run is five words of standard vocabulary (OAI26TCD line 2760), and the row on jets restates Lemma 11.6(ii) in a dozen words; largest share OAI26lib, 28 of 28 section locators; contents compared with OAI26lib's ten files: independent (Codes.lean is split over Layers 2, 3 and 6, Proof.lean over Layers 4 and 6, Extension.lean and Sum.lean over Layers 4 and 5; the order of Layers 2–6 is forced by 3.2 ← 2.3, 4.2 ← 3.3, 5.2 ← 2.4, 5.7 ← 4.2 and 4.3, 6.4 ← 5.6 and 5.7).

**Research link:** the extraction theorem is the linear algebra of Section 11 (Proposition 11.3, Lemma 11.6) of OpenAI (2026), "The Tate conjecture for divisors in positive characteristic", which the accompanying formal library uses for the compression of jets; README Summary and comparison table, and OAI26TCD pp. 52–56 as read.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Possibly out of scope: the forms for #k ≥ 2d, #I < #K and every κ and n are this roadmap's own and are not in the formal development the maintainers' decision covers. The package is accepted: the one finding of round 1 (the common-complement form of 1.1 narrowed to finite-dimensional X) is repaired, and this round found no statement that is false, unsupported or a departure from the filed text. The Lean file elaborates with `sorry` as its only warning, no sorried theorem closes in one tactic, the fifteen sampled sections agree with the formal library at their locators, and both supplier units are sound. There is one small correction, carried from round 1 for the port, and one format note; neither blocks.

## C01 — The `*Needs:*` lines of 2.3, 2.4 and 2.5 still cite a whole supplier layer where one section is used

The lines read "DeformationAndDerivedPatchingAlgebra Layer 7" (2.3, line 191; 2.5, line 243) and "ZeroDimensionalIdeals Layer 2" (2.4, line 224), while the routes, the Dependencies paragraph of Layer 2 (line 256) and the supplier contracts name exactly DeformationAndDerivedPatchingAlgebra §7.11 and ZeroDimensionalIdeals §2.5. As written, the freeness of a corner is scheduled behind the finite complexes, signed duality and coefficient spectral sequence of that Layer 7, none of which it uses.

This is the round-1 correction, and the repair's reason for leaving it holds: on main the two layers end at §7.10 and §2.4, so the ids §7.11 and §2.5 name nothing until the two units of this package stand in their suppliers, and a section id that names nothing cannot be written on a `*Needs:*` line. Once the units are applied at the port, write "DeformationAndDerivedPatchingAlgebra §7.11" on the lines of 2.3 and 2.5 and "ZeroDimensionalIdeals §2.5" on the line of 2.4.

## N01 — The Summary counts four properties of the extraction map, 3.5 five

The Summary's bullet on extraction (line 11) says "four properties" and lists dimension and framing as one; 3.5 names five, (dim), (frames), (agree), (product) and (descent). A reader matching the two counts looks for a missing property. Would "with the following properties" do, or "five" with the first bullet split?

## Verified sound

**Round 1, remark by remark.**

- F01 (the common-complement corollary of 1.1 assumed X finite-dimensional): repaired. 1.1, line 65, now reads "Equivalently, taking the f_i to be quotient maps: if #I < #K, subspaces W_i (i ∈ I) of X of one finite codimension n have a common complement, whatever the dimension of X. Indeed f_i is bijective on U exactly when U is a complement of ker f_i." Both directions hold for every X (rows of the table below). The same narrowing was looked for in the Summary's bullet, the Conventions, the Scope lines, the contract for `Submodule.exists_isCompl_isCompl_of_finrank_eq` and the Lean signature: none restricts X; the Tau Ceti lemma is described as finite-dimensional because it is.
- C01 (layer-wide `*Needs:*` lines): not applied, for a reason that holds; carried above for the port.
- C02 (two declarations closing in one term): repaired. `Extractor.approx_pi` and `Extractor.approx_copies` are gone from `Suggested.lean` (eleven theorems remain), the docstring and the Conventions say why 6.5(b) and the first claim of 6.5(c) are not stated, and 6.5(c) reads "Lean: `Extractor.approx_of_copies` states the second claim." No file of the package names the two deleted declarations.
- C03 ("reflected monomial" attributed to ZeroDimensionalIdeals §2.5): repaired. The route of 2.4, line 210, reads "is the monomial x^(e−1−a), for e = (m, B) and a = (i, j), of ZeroDimensionalIdeals §2.5".
- N01 (line width of the §2.5 unit): repaired; its longest line has 100 characters.

**Elaboration.** `lake env lean` on `packages/RankTestsAndBlockApproximationPartII/Suggested.lean` from the content repository: eleven warnings, all `declaration uses sorry` (lines 55, 142, 153, 164, 467, 473, 479, 485, 495, 505, 513), no error. No `set_option`, no sorried `def`, `instance` or `structure`, no `lemma`. `#check` of `exists_submodule_forall_bijective`, `Corner.Size.stair_spec` and `Code.Size` shows every binder of the README statement (no finiteness on X; the laws, the size and `0 < m * B`). The unit `additions/monomial-ideals-of-truncated-polynomial-rings.lean`, appended to a copy of `TauCetiRoadmap/ZeroDimensionalIdeals/Suggested.lean`, elaborates (14 `sorry` warnings, no error).

**Padding probe, all eleven theorems.** Each `sorry` replaced by `first | rfl | infer_instance | simp` on a copy: eight stay open with no progress, and `Corner.Size.tail_spec`, `Extractor.near_of_siteInjective` and `Extractor.approx_of_copies` are left with unsolved goals after `simp`. None closes. `near_of_siteInjective` needs the agreement lemma of 3.4 and `approx_of_copies` the symmetry of nearness, neither of which the file declares.

**Headline theorems** (Summary, lines 9–16). Free corners: `Corner.Size.synth_bijective`, `Corner.Size.stair_spec`, `Corner.Size.tail_spec`. Goodness: `Code.Size.good_of_layered`, `Code.ShortExact.good`, `Code.Good.pi`, `Code.Iter.good`. Extraction: `exists_extractor`. Common complements: `exists_submodule_forall_bijective`. All are stated; the docstring's sentence that every headline is statable holds. Every backticked name the README gives as this roadmap's own is declared in the file.

**Dependency check.** `depcheck: 91 roadmaps, 374 edges, 0 problem(s)`. No UPWARD or CYCLE line. RankTestsAndBlockApproximation stands directly before this roadmap in the merge order; TwistedBundlesAndHermitianPencilsPartIV and PartV stand after it and are named as consumers only.

**Section check.** `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RankTestsAndBlockApproximation` and `sections: 0 finding(s)`.

**Sources: the seeded sample.** The ten files of OAI26lib were read in the cache. Every declaration named in the Locator lines of 2.3, 2.4, 2.5, 3.4, 4.1, 4.2, 4.3, 4.4, 5.2, 5.4, 5.6, 5.7, 6.2, 6.3 and 6.5 (and of 1.1, 1.2, 5.3, 6.1, 6.4) exists in the file named; 110 names checked, none missing. Statements read at the locators:

- 2.3: Extraction/Corner.lean, `Full` (laws, size and `0 < m * B`), `Full.head` (head of dimension r and a bijective synthesis map for some section; the README's "every section" is its route), `Laws.zero_coeff` (the opposite monomial `flipMon`).
- 2.4: `Full.stair` assumes `Antitone l` and `∀ i, l i ≤ B`; `Full.tail` assumes `n ≤ m` and `n ≤ B`. The README says exactly this of the library and marks the general κ and n as its own.
- 2.5: `Laws.coarse_bij`, with both spaces finite, `Surjective (A.square P ∘ₗ f)` and `finrank k A.J = a*b * finrank k V`.
- 3.4, 6.5: Codes.lean, `Frames`, `Agrees`, `Code.Hom.agrees`, `Tuple.Near.symm`, `Extractor.hom`, `app_pi`, `app_copies`, `app_of_copies` (with `[Nonempty I]`).
- 4.1, 4.4, 6.2, 6.3: Extraction/Proof.lean, `of_layer`, `Iter.good` (`n*r`), `Desc` (a finite nonempty I), `Desc.app`, `Desc.ses`, `Iter.desc`; `extractor` under `[Infinite k]`.
- 4.2, 5.7: Extraction/Extension.lean, `RightExact`, `Short.lift_mod`, `Ext.good` (with `D.Laws q`), `ExactRows.frame`, `Ext.frame`. 4.3, 5.7: Extraction/Sum.lean, `Direct`, `Direct.good`, `Direct.frame`.
- 5.2: Extraction/Strips.lean, `Good.blank`, `Good.strip_dim` (`r*P^2 + b*r*(P + 2*c*m)`), `Good.query` (weight 0), `Good.coarse_zero`. 5.4: Extraction/Frame.lean, `Frame.tuple`, `Frame.frames`. 5.6: Extraction/Near.lean, `gauge`, `cost_bound`, `bill_bound`, `Frame.near_of_agrees`, `Frame.near`.
- OAI26TCD: Section 11 begins on printed p. 52 and Section 12 on p. 56; Definition 11.1 and Lemma 11.2 on p. 53, Proposition 11.3 on p. 54, Definitions 11.4–11.5 and Lemma 11.6 on p. 55 (OAI26TCD lines 2644, 2672, 2712, 2748, 2758, 2770, 2812).

No locator was flagged by the author as unverified.

**Library declarations opened at the pins.** Mathlib: `Submodule.iUnion_ssubset_of_forall_ne_top_of_card_lt` and `Submodule.exists_forall_notMem_of_forall_ne_top` (`Mathlib/Algebra/Module/Submodule/Union.lean`), `Algebra.isMulCommutative_adjoin` (`Mathlib/Algebra/Algebra/Subalgebra/Lattice.lean`, for a pairwise commuting set), `Module.compHom` (`Mathlib/Algebra/Module/RingHom.lean`), `LinearEquiv.prodUnique`, `prodComm`, `prodAssoc` (`Mathlib/LinearAlgebra/Prod.lean`), `LinearEquiv.sumArrowLequivProdArrow` (`Mathlib/LinearAlgebra/Pi.lean`), `Module.length` (ℕ∞-valued), `Module.length_eq_add_of_exact`, `Module.length_pi`, `Module.length_eq_zero_iff`, `Module.length_of_free_of_finite`, `Module.length_eq_rank`, `Module.length_eq_finrank` (`Mathlib/RingTheory/Length.lean`), `IsLocalRing.length_restrictScalars` (`Mathlib/RingTheory/LocalRing/Length.lean`: the length over A is the length over B times the length of the residue extension), `IsLocalRing.map_mkQ_eq_top`, `MvPolynomial.mem_ideal_span_monomial_image`, `MvPolynomial.basisMonomials`, and the other names of the README and the two units: all resolve at the pin. Tau Ceti: `Submodule.exists_isCompl_isCompl_of_finrank_eq` (`TauCeti/LinearAlgebra/Submodule/CommonComplement.lean`), `TauCeti.exists_linearEquiv_comp_eq_of_injective`, `MonomialOrder.isGroebnerBasis_self`, `MonomialOrder.standardMonomials`, `MonomialOrder.IsGroebnerBasis.basisQuotient`. Searched by object: Tau Ceti's `RingTheory/MvPolynomial` has boxes of bounded partial degree (`Box.lean`) and bases of polynomial quotients (`Quotient/Basis.lean`), but no quotient by powers of the variables, no annihilator of a monomial ideal and no common complement of a family; Mathlib's `RingTheory/Length.lean` has the length of a free module and no converse.

**Adversarial table** (the passages the repair changed, the sampled sections, the headlines and the two units).

| statement | instances | values computed | result | change |
|---|---|---|---|---|
| 1.1, complement form as repaired | K^(ℕ), W_1 = {x_0 = 0}, W_2 = {x_1 = 0}; 𝔽₂², three lines, two lines; n = 0; I = ∅; codimensions 1 and 2 in K³ | U = K(e_0 + e_1): U ∩ W_i = 0 and U + W_i = X; three lines: every line is one of them, #I = 3 > 2; two lines: the third works, #I = 2 = #K outside the hypothesis; n = 0 and I = ∅: U = 0; unequal codimensions would need complements of dimensions 1 and 2 | holds both ways | none |
| 1.1 (Lean) | `#check` | no finiteness on X; `↑(Fintype.card I) < ENat.card K`; `Z i` finite of `finrank` n | equals the README | none |
| 2.3(a) | A_(m,B)^r; m = 0 zero corner; k⁴ with x = t = 0 | rmB ≤ mB·dim J/𝔪J ≤ rmB; head 0 ≠ r; head 4 > 1, no size (2, 2, 1) | holds; mB > 0 present in the Lean | none |
| 2.3(b) | A_(2,2), z_11 = 1 | syn = xt; monomial xt kills it, z_11 ≠ 0; opposite monomial of (1, 1) is 1 and does not | holds | none |
| 2.4(a) | A_(2,2): κ = (1, 0), (0, 1), (3, 1) | hull (1, 0): quotient 1; hull (0, 0): quotient 0 against Σκ = 1; hull (2, 1): stair = xtJ, quotient 3, tests xt, x, t kill a + bx + ct + d·xt exactly when a = b = c = 0 | holds; the hull is needed | none |
| 2.4(b) | A_(2,3): n = 0, 1, 2; n = m + 1 ≤ B | 0; 1; tail_2 = span(t², xt²), codimension 4 = min(2, 2)·min(2, 3); codimension r·m·n | holds | none |
| 2.4 route as repaired | e = (2, 2), a = (1, 1), (0, 0); e = (2, 3), a = (1, 0) | 1; xt; t² = x^(2−1−1) t^(3−1−0) | the opposite monomial of 2.1 | none |
| 2.5 | A_(2,4), P = 2, (a, b) = (1, 2), V = span(1, x, t, xt); P = 0; a = 0 | J/tail_2 = J/t²J of dimension 4; x^(i′) t^(2j+j′) runs once through [2] × [4]; 8 = 1·2·4; P = 0 or a = 0: J = 0 and the source is 0 | holds | none |
| 3.4 | h = 1; S′ = 0; φ_σ = 0 from the code with corner A_(m,B), S = k, ev(1) = 1 to the zero code | op(i, 0, 0) = 0; agreement at every r ≥ dim S_A; with f = id, g = 0 and u_00 = 1 the left sum is 1 ≠ 0 and the right is 0, so injectivity at the sites is used | holds | none |
| 4.1 | rank 0; j = m; smallest setup, j = m − 1 | zero code; u = 0 since x^m = 0; d(s − j) − c = 2·(23548 − 3363) = 40370 > 0, and Σ_σ κ_σ(j) ≤ d(s − j) − c is the layering bound | holds | none |
| 4.2 | r = 1, t = 2; k[x, t]/(x^(2m), t^B) | corners 3mB, head ≤ 1 + 2, sections ≤ (1 + 2)·Σ_j (d(s − j) + c); dimension 2mB, head a line, x^m ≠ 0: not good of rank 2 | holds; `D.Laws q` in the Lean | none |
| 4.3 | I = ∅; ranks 1 and 2; A × A | zero code, rank 0; corners 3mB with head 3; corners 2rmB | holds | none |
| 4.4 | n = 1; A × A | a test statement `D.Good q r` from `Iter.good` and `.one` elaborates by `simpa`; rank 2r, as 4.3 gives | holds | none |
| 5.2 | smallest setup, r = 1; (c) at a = b; (d) | b·r·Pb = rP²; 3364² = 11316496, 58·3364 = 195112, total 11511608; t^(b²) = t^P; (L − 1 − b′)P + strip > (L + h − 1 − a − b′)P ≥ LP exactly when a + b′ < h | holds | none |
| 5.4 | smallest setup; h = 1 | dim J_(Y_i) = 3364·47096 = 14·3364² = hL·rP²; tuple of dimension 11316496 on 28 letters; op(i, 0, 0) = 0 | holds | none |
| 5.6 | smallest setup, r = 1; N = 1 | 1 + P + 2cm ≤ P(2ch + 2); 29·58·3364·2 = 11316496 = P²; N = 1: 1-near with the subspace 0 | holds, bound attained | none |
| 5.7 | (a) ranks r and t; (b) one summand | memories rP², (r + t)P², tP²; g of f(y) + l(y′) is y′, so G's frame gives y′ = 0 and then F's gives y = 0; one summand: isomorphic tuples | holds | none |
| 6.2 | I = ∅; I a point; I ⊔ J | v^∅ = 0 would let 0 descend to every v, yet over the repertoire {0} each of the five rules keeps dimension 0; reflexive; (#I + #J)·dim w | nonempty I needed and stated | none |
| 6.3 | n = 1 | isomorphic tuples, I a point | holds | none |
| 6.4 (Lean) | infinite k; d = 2 | `exists_extractor k q (by simp)` elaborates under `[Infinite k]`; 2d − 1 = 3 sites of weight 0 on side V, so 𝔽₄ yes, 𝔽₂ and 𝔽₃ no claim | holds | none |
| 6.5 | (a) identity; (c) I = ∅ | E(A) near itself; E(A^∅) of dimension 0, approximable with every error | holds; (b) and the first claim of (c) rightly not in the Lean | none |
| §7.11 unit | k[ε]/(ε²): k, A × k, A²; ℤ/9: ℤ/3, ℤ/9 × ℤ/3, (ℤ/9)²; ℤ × ℤ/2 over ℤ; 𝔽₄ over 𝔽₂; zero ring | 1 < 2, 3 < 4, 4 = 4; 1 < 2, 3 < 4, 4 = 4; ∞ = 2·∞ without a basis; length 1 against dimension 2; both sides 0 | holds | none |
| §2.5 unit (README and Lean) | e = (2, 2): (x), (x, y), (x − y); S = ∅; some e_i = 0 | N = {(0,0), (0,1)}, tests xy and x cut out span(x, xy) = (x) = ann(x); N = {(0,0)}, ann = K·xy; (x − y)·(a + bx + cy + d·xy) = a(x − y) + (c − b)xy, so ann = span(x + y, xy); test at a = e − 1 is f = 0; zero ring, N = ∅ | holds | none |

**Supplier citations.**

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | GroebnerGeometry §1.2 | yes, on main ("Normal forms and the standard-monomial basis") | yes | |
| 2.3, 2.5 | DeformationAndDerivedPatchingAlgebra Layer 7 (§7.11 in the routes) | the unit in `additions/`; on main the layer ends at §7.10 | yes: the bound with equality for a basis, the local form, the algebra form | C01 |
| 2.4 | ZeroDimensionalIdeals Layer 2 (§2.5 in the route) | the unit in `additions/`; on main the layer ends at §2.4 | yes: the form on free modules of finite rank with e = (m, B) | C01 |
| 3.4, 5.4, 5.5, 5.7 | RankTestsAndBlockApproximation §1.1 | yes, at its open head | yes: tuples, maps, isomorphisms, short exact sequences, products | |
| 3.5 | RankTestsAndBlockApproximation §§1.1–1.3 | yes | yes | |
| 5.6 | RankTestsAndBlockApproximation §1.2 | yes | yes: nearness, 1-nearness of tuples of equal dimension | |
| 6.1 | RankTestsAndBlockApproximation §§1.1 and 1.2 | yes | yes: isomorphic tuples 0-near, composition | |
| 6.2 | RankTestsAndBlockApproximation §§1.1 and 1.3 | yes | yes: the five rules, isomorphic tuples, copies | |
| 6.4, 6.5 | RankTestsAndBlockApproximation §§1.2 and 1.3 | yes | yes: symmetry in §1.2; product, near and copies rules in §1.3 | |

Outside the `*Needs:*` lines: DeformationAndDerivedPatchingAlgebra §7.5 says that across a nilpotent ideal lifted residue generators span with no finiteness hypothesis; DivisorClassesOnSurfacesOverFiniteFields §8.2 is "Crosses, corners, frames and letters" and its §8.4 states J7; RankGapsOnThickCrossesPartII §§15.2 and 15.3 exist under those ids; TwistedBundlesAndHermitianPencilsPartIV and PartV cite this roadmap's §§2.1, 3.1–3.5, 4.1–4.4, 6.4 and 6.5 as they are numbered here, and PartV derives the exclusion statement from which TwistedBundlesAndHermitianPencils deduces the first end theorem, as the Summary says. The restated `Tuple`, `Tuple.pi`, `prod`, `copies`, `Near`, `ShortExact`, `Repertoire` and `Approx` agree with those of RankTestsAndBlockApproximation's Lean file at its head, in another namespace.

**The two supplier units.** Each goes to a roadmap on main, at the end of the named layer, as a `###` heading with the next free id (7.11 after §7.10; 2.5 after §2.4; the "§7.11" on main is a locator into Boxer–Calegari–Gee–Pilloni and the "2.5" are Sturmfels's numbers), with the needs line as that supplier writes it, no record line, no source line and no gap. Each is stated in its subject's generality (any commutative ring of finite length; any finite set of variables and any exponents) and its route derives it from the Mathlib declarations of its needs line, all of which exist at the pin. `additions.json` gives each layer's heading as the supplier writes it. Neither adds a line to a list of its supplier.

**Maintainer notes.** Note 1 holds: `additions.json` records both units, both are written, and each is general, belongs to its layer and is stated nowhere else that was searched. Note 2, first half, holds: 7.11 and 2.5 are the next free ids. Its second half (mark the sections as planned; raise a passage that reads as if they were on main) does not apply at this stage: the package writes the two units, which are applied to the suppliers with this roadmap, and cites them as sections.

**Duplication.** Searched main and the open roadmaps for common complements of families, opposite monomials, a length test for freeness, extractors and truncated polynomial rings with annihilators: the hits for common complements are complements of two objects inside routes (LieGroupoidsPoisson, ReductiveGroups, formations of Lagrangians), JetSchemesAndArcSpaces has truncated polynomial rings in one variable and no annihilators, and nothing states the two units or the objects of Layers 2–6.

Overlap check: read RankTestsAndBlockApproximation, RankGapsOnThickCrossesPartII, RankGapsOnThickCrosses, DivisorClassesOnSurfacesOverFiniteFields, MultivariateSignDetermination, ZeroDimensionalIdeals, ComprehensiveGroebnerSystemsAndCovers; tuples, nearness and approximability: RankTestsAndBlockApproximation; frames of twisted bundles and compressed families: RankGapsOnThickCrossesPartII; frames and letters on a cross: DivisorClassesOnSurfacesOverFiniteFields; monomial ideals of truncated polynomial rings: ZeroDimensionalIdeals (the unit); corners, codes, goodness, frames of codes and extractors: this roadmap alone.

Downstream use: `exists_extractor` as TwistedBundlesAndHermitianPencilsPartIV applies it (Downstream consumers), 4 clauses: an algebraically closed field of prime characteristic → `2d ≤ ENat.card k`, closed by `simp` for an infinite field; a setup → 3.1 `Setup`; an extractor → 3.5 `Extractor`; its five properties → 3.2 `Code.Good`, 3.4 `Code.Frames` and `Code.Agrees`, 3.3 `Code.Iter` and `Code.pi`, RankTestsAndBlockApproximation §§1.1–1.3 (`Tuple.Near`, `Approx`).
Downstream use: goodness of a consumer's codes (4.1–4.4), 4 clauses: size → 3.2 `Code.Size`; layering → 3.2 `Code.Layered`; extensions and iterated extensions → 3.3 `Code.ShortExact`, `Code.Iter`; conclusion → `Code.Size.good_of_layered`, `Code.ShortExact.good`, `Code.Good.pi`, `Code.Iter.good`.
Downstream use: nearness of the values on agreeing codes (the field `agree` of 3.5), 3 clauses: goodness of both → 3.2; agreement at rank r → 3.4 `Code.Agrees`; (1/N)-nearness → RankTestsAndBlockApproximation §1.2; a test statement applying the field elaborates with `1 / (q.N : ℝ)`.

Source independence: 12 passages compared with 2 sources (the four docstrings of OAI26lib's Codes.lean and Corner.lean against 2.3, 3.4, 3.5 and the Lean docstrings; the statements of 5.3 and 6.2 against Frame.lean and Proof.lean; six rows of the comparison table against OAI26TCD Proposition 11.3, Definitions 11.4–11.5, Lemma 11.6 and the remark after Definition 11.5), none copied; the longest shared run is five words of standard vocabulary (OAI26TCD line 2760), and the row on jets restates Lemma 11.6(ii) in a dozen words; largest share OAI26lib, 28 of 28 section locators; contents compared with OAI26lib's ten files: independent (Codes.lean is split over Layers 2, 3 and 6, Proof.lean over Layers 4 and 6, Extension.lean and Sum.lean over Layers 4 and 5; the order of Layers 2–6 is forced by 3.2 ← 2.3, 4.2 ← 3.3, 5.2 ← 2.4, 5.7 ← 4.2 and 4.3, 6.4 ← 5.6 and 5.7).

Research link: the extraction theorem is the linear algebra of Section 11 (Proposition 11.3, Lemma 11.6) of OpenAI (2026), "The Tate conjecture for divisors in positive characteristic", which the accompanying formal library uses for the compression of jets; README Summary and comparison table, and OAI26TCD pp. 52–56 as read.

Scope: POSSIBLY OUT OF SCOPE — Field: algebra and linear algebra, mathematics. Sources: OAI26lib (a formal repository) and OAI26TCD (OpenAI Math Release preprint, 2026, not refereed), both read; decision 1 covers what that development carries. It carries extraction and common complements for infinite fields and staircases for bounded antitone cutoffs; the forms for #k ≥ 2d, #I < #K and every κ and n are this roadmap's, each with a route from pinned Mathlib and no refereed source. No source author matches the pull request's author.

Filed text: 14 sections compared; departures: none. §10(a) of the filed text (board issue 40600) is carried in 1.1 in both its forms for every X, as repaired after round 1. Carried with a stronger form beside the filed one: §2(b) (every section), §2(d) and §2(e) (the hull and every n, the filed forms kept as "In particular"), §3 (2 ≤ b for the filed 1 ≤ b), §6(b)(v) (#k ≥ 2d, the infinite case kept). The two filed additions stand as units at the ends of their layers; the unit for the length test drops the filed "nonzero", over which the statement also holds. The filed citations of DivisorClassesOnSurfacesOverFiniteFields §7 follow that text to its §§8.2 and 8.4. Statuses are carried as filed.

## Not verifiable

- That the ten OAI26lib files compile: they were read as text; nothing was built.
- BabaiInvariantGroups (an open roadmap): its one-line description in Scope and ownership was not read against its text.
- Automatic checks set aside as false positives: the ten names listed as found in neither pinned library are this roadmap's own declarations, all present in `Suggested.lean`.

## Source issues

- none

## For the human reviewers

- Scope: 5.3 and 6.4 are stated for #k ≥ 2d, 1.1 for #I < #K and any X, 2.4 for every κ and n; OAI26lib (Frame.lean, Proof.lean, Corner.lean) has the infinite-field, finite-dimensional and bounded antitone cases. Whether decision 1 covers these wider forms is yours.
- Licence: `Setup`, `Corner`, `Code`, `Frames`, `Agrees`, `Iter` and `Extractor` of `Suggested.lean` agree in name, binders and statement with openai/math, lean/OAI/AlgebraicGeometry/FunctionFieldBSD/RankTests/Codes.lean (repository licence Apache-2.0; the file has no header).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "68c7fc7480577c93f7340cdf68943dda9093f06f", "job": "REV-PKG-RankTestsAndBlockApproximationPartII~2", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-l"} -->
