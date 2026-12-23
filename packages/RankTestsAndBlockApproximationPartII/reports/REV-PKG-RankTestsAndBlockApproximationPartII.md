<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43682#issuecomment-7983944515 -->
Review (claude) of e0c5290

Verdict: needs_changes

> [!WARNING]
> **Possibly out of scope.** Field: algebra and linear algebra, mathematics. Sources: OAI26lib (a formal repository) and OAI26TCD (OpenAI Math Release preprint, 2026, not refereed), both read; decision 1 covers what that development carries. It carries extraction and common complements for infinite fields and staircases for bounded antitone cutoffs; the forms for #k ≥ 2d, #I < #K and every κ are this roadmap's, each with a route from pinned Mathlib and no refereed source. No source author matches the pull request's author.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 12 passages compared with 2 sources (six docstrings of OAI26lib against 2.3, 3.2, 3.3, 3.4 and the Lean docstrings; six rows of the comparison table against OAI26TCD Proposition 11.3, Definitions 11.4–11.5, Lemma 11.6 and the remark after 11.5), none shared beyond three consecutive words; largest share OAI26lib, 28 of 28 section locators; contents compared with OAI26lib's ten modules: independent (Codes.lean is split over Layers 2, 3 and 6, Extension.lean and Sum.lean over Layers 4 and 5, Layer 1 is drawn from Frame.lean and Near.lean; the order of Layers 2–6 is forced by 3.2 ← 2.3, 4.2 ← 3.3, 5.2 ← 2.4, 5.7 ← 4.2 and 4.3, 6.4 ← 5.6 and 5.7).

**Research link:** the extraction theorem is the linear algebra of Section 11 (Proposition 11.3, Lemma 11.6) of OpenAI (2026), "The Tate conjecture for divisors in positive characteristic", used in the accompanying formal library only for the compression of jets; README Summary and comparison table, and OAI26TCD pp. 52–56 as read.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The common-complement corollary of 1.1 assumes X finite-dimensional, which the filed statement does not

   The filed text (§10(a), board issue 40600) states the general fact in two equivalent forms: some subspace U is mapped bijectively by every f_i, "equivalently, finitely many subspaces of X of one finite codimension have a common complement", for any K-space X. The README carries the first form at full generality, but its second sentence (1.1, line 65) reads "In particular, take X finite-dimensional and the f_i quotient maps: finitely many subspaces of X of one codimension n then have a common complement". A reader is told that the complement statement needs dim X < ∞, and the filed statement for infinite-dimensional X is no longer asserted anywhere.

   The restriction is not needed. For subspaces W_i ⊆ X with dim X/W_i = n and f_i : X → X/W_i the quotient maps, f_i restricted to U is bijective exactly when U ∩ W_i = 0 and U + W_i = X, whatever the dimension of X; the main statement of 1.1 already allows any X. Instance: X = k^(ℕ) (finitely supported sequences), k infinite, W_1 = {x : x_0 = 0}, W_2 = {x : x_1 = 0}; the main statement gives U = k·(e_0 + e_1), a common complement, while the corollary as written says nothing.

   Smallest change: delete "X finite-dimensional and" and write "of one finite codimension n", so the sentence reads: "In particular, take the f_i to be quotient maps: finitely many subspaces of X of one finite codimension n have a common complement." The Lean statement `exists_submodule_forall_bijective` is already general and needs no change.

**Summary.** Possibly out of scope: the forms for #k ≥ 2d, #I < #K and every κ are not in the formal development that the maintainers' decision covers. The package needs changes for one finding: the common-complement corollary of 1.1 is stated for finite-dimensional X only, where the filed text states it for every X. Everything else checked out: the Lean file elaborates with `sorry` as its only warning, all 28 section locators and the six manuscript locators hold, every recomputed Check is true, and the two supplier units are sound. There are three small corrections and one format note, none blocking.

## C01 — The `*Needs:*` lines of 2.3, 2.4 and 2.5 cite a whole supplier layer where one section is used

The three lines read "DeformationAndDerivedPatchingAlgebra Layer 7" (2.3, line 190; 2.5, line 242) and "ZeroDimensionalIdeals Layer 2" (2.4, line 223), while the routes, the Dependencies paragraph of Layer 2 (line 255) and the supplier contracts name exactly DeformationAndDerivedPatchingAlgebra §7.11 and ZeroDimensionalIdeals §2.5. Read as written, the freeness of a corner is scheduled behind all of that Layer 7 (finite complexes, signed duality, the coefficient spectral sequence), none of which it uses.

The section ids do not resolve until the two units stand in their suppliers, which is presumably why the layer form was chosen. Once the units are applied at the port, write the three lines as "DeformationAndDerivedPatchingAlgebra §7.11" and "ZeroDimensionalIdeals §2.5".

## C02 — Two declarations of `Suggested.lean` close in one term from the definitions beside them

`Extractor.approx_pi` is closed by `exact .near (.pi ha) (E.pi h) le_rfl`: the product rule and the near rule of `Approx` applied to the field `pi` of the structure. `Extractor.approx_copies` is closed by `exact E.approx_pi (fun _ => hA) (fun _ => ha)`, the constant family. Both elaborate so on a copy of the file. They ask an implementer for nothing and are not headlines. Delete them from `Suggested.lean` (and from the docstring's list and the two `Lean:` mentions in 6.5(b) and 6.5(c)); the README keeps the statements. The other eleven theorems resisted `rfl`, `infer_instance` and `simp`; `near_of_siteInjective` and `approx_of_copies` need the agreement lemma of 3.4 and the symmetry of nearness, which the file does not have, so they stay.

## C03 — 2.4 attributes the term "reflected monomial" to ZeroDimensionalIdeals §2.5, which does not use it

The route of 2.4 (line 209) says the opposite monomial "is the reflected monomial x^(e−1−a) … of ZeroDimensionalIdeals §2.5". The unit written for that section calls it `x^(e − 1 − a)` and, in its Checks and its docstring, "the opposite monomial"; "reflected" occurs nowhere in it. Write "is the monomial x^(e−1−a) … of ZeroDimensionalIdeals §2.5".

## N01 — The unit for ZeroDimensionalIdeals §2.5 is written in unwrapped paragraphs, the supplier's Layer 2 in lines of about 100 characters

Form only; wrap at the port if the supplier's layout is to be kept.

## Verified sound

**Elaboration.** `lake env lean` on `packages/RankTestsAndBlockApproximationPartII/Suggested.lean` from the content repository: 13 warnings, all `declaration uses sorry`, no error. No `set_option`, no sorry'd data, no `lemma`. The unit `additions/monomial-ideals-of-truncated-polynomial-rings.lean`, appended to a copy of `TauCetiRoadmap/ZeroDimensionalIdeals/Suggested.lean`, elaborates (14 `sorry` warnings, no error). Real division confirmed: `1 / q.N` elaborates as `1 / ↑N : ℝ`.

**Dependency check.** Output: `depcheck: 90 roadmaps, 370 edges, 0 problem(s)`. No UPWARD or CYCLE line.

**Section check.** Output: `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RankTestsAndBlockApproximation` and `sections: 0 finding(s)`.

**Headline theorems** (from the Summary): free corners (2.3(a), 2.4) as `Corner.Size.synth_bijective`, `Corner.Size.stair_spec`, `Corner.Size.tail_spec`; goodness (4.1–4.4) as `Code.Size.good_of_layered`, `Code.ShortExact.good`, `Code.Good.pi`, `Code.Iter.good`; extraction (6.4) as `exists_extractor`; common complements (1.1) as `exists_submodule_forall_bijective`. All four are stated; the docstring's claim that every headline is statable holds. Every backticked name the README gives as this roadmap's is declared.

**Library declarations opened at the pins** (file, declaration): all 33 Mathlib names of the README and the two units resolve, among them `Submodule.iUnion_ssubset_of_forall_ne_top_of_card_lt` (`Mathlib/Algebra/Module/Submodule/Union.lean`; hypotheses `∀ i, p i ≠ ⊤` and `s.card < ENat.card K`, as 1.1 uses), `Submodule.exists_linearEquiv_restrict_eq`, `IsLocalRing.of_nonunits_add`, `IsLocalRing.length_restrictScalars` (`Mathlib/RingTheory/LocalRing/Length.lean`), `IsLocalRing.map_mkQ_eq_top`, `MvPolynomial.mem_ideal_span_monomial_image`, `MvPolynomial.basisMonomials`. Tau Ceti: `Submodule.exists_isCompl_isCompl_of_finrank_eq` (division ring, finite-dimensional V, two subspaces of equal finrank), `TauCeti.exists_linearEquiv_comp_eq_of_injective` (two injective maps from a finite-dimensional U into one V), `MonomialOrder.isGroebnerBasis_self`, `MonomialOrder.standardMonomials` (exponents `c` with no nonzero `p ∈ I` having `degree p ≤ c`), `MonomialOrder.IsGroebnerBasis.basisQuotient` (unit leading coefficients required); each says what the README says of it. Neither library has a common complement for a family, a length test for freeness, or annihilators of monomial ideals of truncated polynomial rings.

**Sources.** All 28 section locators into OAI26lib resolve: every declaration named exists in the file named (ten files read). Read in full at the sampled sections: Codes.lean (3.1, 3.4, 3.5, 6.5: `Setup`, `Allowed`, `Frames`, `Agrees`, `Extractor`, `Extraction`, `Near.symm`, `Extractor.hom`, `app_pi`, `app_copies`, `app_of_copies`, `Good.copies`, `Good.iso`); Extraction/Corner.lean (2.1, 2.3: `Full.head` gives head dimension r and a bijective synthesis map; `Full.stair` needs antitone and ≤ B, `Full.tail` needs n ≤ m, B, as the README says); Near.lean `gauge` (1.2: any S, X and Y finite of equal finrank, equal kernels, the same hypotheses); Frame.lean (5.3, 5.4: `simultaneous` assumes `Infinite k`, finite-dimensional X and an element of I, as 1.1's locator says; `Good.frame` assumes `Infinite k`); Taper.lean (5.1: weights 1 at Y_i on H, d at W_1 on V; `taper`, `credit`, `strip`, `bump`, `sum_taper` as stated); Proof.lean (4.1, 4.4, 6.1, 6.2, 6.4: `of_layer`, `Iter.good`, `Desc` with nonempty finite I, `extract` by a chosen frame or the trivial tuple, `extractor` under `Infinite k`). The ten files contain no `sorry` and no `axiom`. OAI26TCD: Section 11 runs pp. 52–56; Definition 11.1 and Lemma 11.2 on p. 53, Proposition 11.3 on p. 54, Definitions 11.4–11.5 and Lemma 11.6 on p. 55 (OAI26TCD lines 2620, 2644, 2672, 2712, 2748, 2758, 2770); the seven rows of the comparison table describe what stands there.

**Adversarial table.**

| statement | instances | values computed | result | change |
|---|---|---|---|---|
| 1.1 common complements | 𝔽₂², three lines; two lines; I = ∅; n = 0; k^(ℕ) with two hyperplanes | three lines: every line is one of them, no complement, #I = 3 > 2; two lines: third line works, #I = 2 = #K; ∅ and n = 0: U = 0; k^(ℕ): U = k(e_0 + e_1) | statement and Checks hold; corollary narrower than filed | R01 |
| 1.2 equal kernels | Z = X = k, Y = k²; α = β = 0 | kernels both 0, no iso k → k²; every iso works | holds | none |
| 2.1 corners | A_(2,2); A_(2,3); m = 0; k⁴ with x = t = 0; κ = (1,0), (0,1) | dim 4, head a line; basis 1, t, t², x, xt, xt², 6 against 12; 1 ∈ ideal, zero ring; head 4 > 1; tJ + xJ = 𝔪J, J + xtJ = J; (x,t)^(m+B−1) = 0 since i + j ≥ m + B − 1 forces i ≥ m or j ≥ B | holds | none |
| 2.3(a) free corners (Lean) | A_(m,B)^r; m = 0; k⁴ zero maps | rmB ≤ mB·dim head ≤ rmB; zero corner has head 0 ≠ r for m = 0; size fails | holds; mB > 0 in the Lean | none |
| 2.3(b) opposite monomial | A_(2,2), z_11 = 1 | syn = xt; xt·xt = 0 but z_11 ≠ 0; opposite of (1,1) is 1, 1·xt ≠ 0 | holds | none |
| 2.4(a) staircases (Lean) | A_(2,2): κ = (0,1), (1,0), 0, ≥ B | hull (0,0): quotient 0, Σκ = 1; (1,0): quotient 1, test xt; 0: quotient 0; ≥ B: stair 0, quotient rmB | holds; `hull` = min(B, min over `Iic i`) | none |
| 2.4(b) tails (Lean) | n = 0, 1, P ≤ m, B; n = m + 1 ≤ B | 0; r; rn²; x^n = 0 so tail = t^n J, codim r·m·n = r·min(n,m)·min(n,B) | holds | none |
| 2.5 coarse corners | A_(4,4), P = 2, a = b = 2; P = 0 | x^(2i+i′) t^(2j+j′) runs once through [4]²; 16 = 2·2·4; P = 0: x^0 = 1 = 0, J = 0, ab·dim V = 0 forces source 0 | holds | none |
| 3.1 setups | d = 2, c = 0, h = 1, L = 14, N = 1 | b ≥ 2·29 = 58; P = 3364 = m; B = 47096; s = 23548; ds = 47096 = B; c < 2ch + 2 ≤ b; d(s − j) > 6dP ≥ 12P | holds | none |
| 3.2 goodness | zero code; free corners with S = 0; x = t = id on k^(mB) | good of rank 0; value 1 at Y_0 not in tJ, not good; head 0, staircases J, laws fail so size fails | Checks hold | none |
| 3.4 framing, agreement | h = 1; S′ = 0; identity | op(i,0,0) = 0; agrees at every r ≥ dim S_A; self-agreement at every rank; dim V_τ = rP² | holds | none |
| 3.5 extractor (Lean) | I = ∅; n = 1 | zero code good of rank 0, E of it of dimension 0; iso gives Iter(A,1,D) | fields match the five properties | none |
| 4.1 | rank 0; j = m, j < m | zero code; u = 0 at j = m; cutoffs κ_σ(j) sum ≤ d(s − j) − c | holds | none |
| 4.2 | k[x,t]/(x^(2m), t^B) | dim 2mB, head a line, x^m ≠ 0: laws fail, not good of rank 2 | hypothesis on D needed and present in the Lean | none |
| 4.3, 4.4 | I = ∅; A × A; n = 1 | rank 0; corners 2rmB; `Iter.good` with `one` gives rank 1·r (a test statement elaborates) | holds | none |
| 5.1 strips | smallest setup, (H, 0, 0) and (V, 1, 0) | taper 58, credit 33640; 40310 + 6728 = 47038, + 58 = 47096 = ds; credit(1) = 33408, 174 + 46864 = 47038; Σ taper ≤ (P+1)b + b(b−1)/2 ≤ Pb + P since b + 1 ≤ 2b; general sum d(s − j) − c − taper | holds | none |
| 5.2 | smallest setup, r = 1 | 3364² = 11316496; 58·3364 = 195112; total 11511608; (d): (L−1−b′)P + strip > (L+h−1−a−b′)P ≥ B | holds | none |
| 5.3 frames | d = 2 | side H: 2 sites of weight 0; side V: 3 = 2d − 1; 2d − 1 < #k iff #k ≥ 2d; 𝔽₄ yes, 𝔽₂ and 𝔽₃ no claim | holds | none |
| 5.4 | smallest setup; h = 1 | dimension 11316496 on 28 letters; dim J_(Y_i) = r·hP·LP = hL·rP² | holds | none |
| 5.6 count | smallest setup, r = 1 | dim Err_s ≤ br(1 + P + 2cm) ≤ brP(2ch + 2); 29·58·3364·2 = 11316496 = P² | holds, bound attained | none |
| 6.1 | t = 0; I ⊔ J | g iso; (#I + #J)·dim t on both sides | holds | none |
| 6.2 descent | I = ∅; I a point | v^∅ = 0 would make 0 descend to every v; over the repertoire {0} each of the five rules keeps dimension 0 | nonempty I needed and stated | none |
| 6.4 (Lean) | 𝔽₄, d = 2; infinite k | `ENat.card` ≥ 4; for infinite k the hypothesis closes by `simp` (a test statement elaborates) | holds | none |
| 6.5 (Lean) | I = ∅ in (c); identity in (a) | E(A^∅) of dimension 0, approximable with every error; boundary case marked as such | holds | C02 |
| §7.11 unit | k[ε]/(ε²): k, A × k, A²; ℤ/9: ℤ/3, ℤ/9 × ℤ/3, (ℤ/9)²; ℤ × ℤ/2 over ℤ; 𝔽₄/𝔽₂; zero ring; n = 0 | 1 < 2, 3 < 4, 4 = 4; 1 < 2, 3 < 4, 4 = 4, kernels 1, 1, 0; ∞ = 2·∞ without a basis; length 1, dimension 2; both sides 0 | holds, including the zero ring | none |
| §2.5 unit (README and Lean) | e = (2,2): (x,y), (x), (x − y); e = (2,2,2); 𝔞 = 0, A_e; some e_i = 0; σ = ∅ | N = {(0,0)}, ann = K·xy; N = {(0,0),(0,1)}, ann = span(xy, x) = (x); ann(x − y) = span(x + y, xy), not monomial; ann = K·xyz of codim 7, F/𝔞F of dim 2; N whole box / empty; zero ring: N = ∅, ⊥ = ⊤; K with S = ∅ or {0} | holds in every case | none |

**Supplier citations.**

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | GroebnerGeometry §1.2 | yes, on main | yes | realised by the three Tau Ceti declarations opened |
| 2.3 | DeformationAndDerivedPatchingAlgebra Layer 7 (§7.11 in the route) | unit in `additions/`; 7.11 is the next free id after §7.10 on main | yes: the three forms | C01 |
| 2.4 | ZeroDimensionalIdeals Layer 2 (§2.5 in the route) | unit in `additions/`; 2.5 is the next free id after §2.4 on main | yes: free-module form with e = (m, B) | C01, C03 |
| 2.5 | DeformationAndDerivedPatchingAlgebra Layer 7 (§7.11 in the route) | as for 2.3 | yes | C01 |
| 3.4, 5.4, 5.5, 5.7 | RankTestsAndBlockApproximation §1.1 | yes, at its open head | yes: tuples, maps, isomorphisms, short exact sequences, products | |
| 3.5 | RankTestsAndBlockApproximation §§1.1–1.3 | yes | yes | |
| 5.6 | RankTestsAndBlockApproximation §1.2 | yes | yes: nearness with dim V_t ≤ dim S + δ·dim V_t | |
| 6.1 | RankTestsAndBlockApproximation §§1.1 and 1.2 | yes | yes: isomorphic tuples 0-near, composition | |
| 6.2 | RankTestsAndBlockApproximation §§1.1 and 1.3 | yes | yes: the five rules, passage to isomorphic tuples | |
| 6.4, 6.5 | RankTestsAndBlockApproximation §§1.2 and 1.3 | yes | yes: symmetry (§1.2), product, near and copies rules | |

The restated `Tuple`, `Near`, `ShortExact`, `Repertoire` and `Approx` agree line for line with those of RankTestsAndBlockApproximation's Lean file at its head. The remark in 2.2 names DeformationAndDerivedPatchingAlgebra §7.5, which states spanning across a nilpotent ideal with no finiteness hypothesis. Other citations resolved: DivisorClassesOnSurfacesOverFiniteFields §§8.2 and 8.4 (frames and letters on a cross; J7); RankGapsOnThickCrossesPartII §§15.2 and 15.3 (frames of twisted bundles, compressed families); JetSchemesAndArcSpaces Layer 0; LieGroupoidsPoisson (two real subspaces, inside a route). TwistedBundlesAndHermitianPencilsPartIV and PartV are later in the merge order and cite this roadmap's sections 3, 4 and 6; they are consumers only.

**The two supplier units.** Both go to roadmaps on main, at the end of the named layer, in the form of the last unit there (a `###` heading; the needs line as each supplier writes it), with no record line and no gap. Each is general (any commutative ring of finite length; any finite set of variables), is stated nowhere in the roadmaps searched, Mathlib or Tau Ceti, and derives its statement from the Mathlib declarations its needs line cites. No list line is added to either supplier.

**Maintainer notes.** Note 1 (the two additions are planned by the design and written by the package): `additions.json` has both records and both units are written; holds. Note 2 (7.11 and 2.5 are the next free ids): holds, the layers on main end at §7.10 and §2.4. Its request to mark the sections as planned applied to the design; the package writes the units and cites them as sections.

**Duplication and overlap.** Searched the open roadmaps and main for common complements of families, opposite or reflected monomials, length tests for freeness, truncated polynomial rings with annihilators, extractors: no second owner.

Overlap check: read RankTestsAndBlockApproximation, RankGapsOnThickCrossesPartII, RankGapsOnThickCrosses and DivisorClassesOnSurfacesOverFiniteFields (open), MultivariateSignDetermination, ZeroDimensionalIdeals and ComprehensiveGroebnerSystemsAndCovers (main). Tuples, nearness, approximability: RankTestsAndBlockApproximation. Frames of twisted bundles and compressed families: RankGapsOnThickCrossesPartII §15.2. Standard-monomial bases: Tau Ceti. Monomial ideals of truncated polynomial rings: ZeroDimensionalIdeals §2.5. Codes, goodness, frames of codes, extractors: this roadmap alone.

Downstream use: `exists_extractor` as TwistedBundlesAndHermitianPencilsPartIV applies it, 4 clauses: an infinite field → the hypothesis `2d ≤ ENat.card k`, closed by `simp`; a setup → 3.1 `Setup`; an extractor → 3.5 `Extractor`; its five properties → 3.2 `Code.Good`, 3.4 `Code.Frames` and `Code.Agrees`, 3.3 `Code.Iter` and `Code.pi`, RankTestsAndBlockApproximation §§1.1–1.3 (`Tuple.Near`, `Approx`).
Downstream use: goodness of the consumer's codes, 3 clauses: size → 3.2 `Code.Size`; layering → 3.2 `Code.Layered`; conclusion → 4.1 `Code.Size.good_of_layered`.
Downstream use: free corners, 3 clauses: laws and size → 2.1 `Corner.Laws`, `Corner.Size`; mB > 0 → hypothesis; freeness → 2.1 `Corner.synth`, 2.3(a).

Source independence: 12 passages compared with 2 sources (six docstrings of OAI26lib against 2.3, 3.2, 3.3, 3.4 and the Lean docstrings; six rows of the comparison table against OAI26TCD Proposition 11.3, Definitions 11.4–11.5, Lemma 11.6 and the remark after 11.5), none shared beyond three consecutive words; largest share OAI26lib, 28 of 28 section locators; contents compared with OAI26lib's ten modules: independent (Codes.lean is split over Layers 2, 3 and 6, Extension.lean and Sum.lean over Layers 4 and 5, Layer 1 is drawn from Frame.lean and Near.lean; the order of Layers 2–6 is forced by 3.2 ← 2.3, 4.2 ← 3.3, 5.2 ← 2.4, 5.7 ← 4.2 and 4.3, 6.4 ← 5.6 and 5.7).

Research link: the extraction theorem is the linear algebra of Section 11 (Proposition 11.3, Lemma 11.6) of OpenAI (2026), "The Tate conjecture for divisors in positive characteristic", used in the accompanying formal library only for the compression of jets; README Summary and comparison table, and OAI26TCD pp. 52–56 as read.

Scope: POSSIBLY OUT OF SCOPE — Field: algebra and linear algebra, mathematics. Sources: OAI26lib (a formal repository) and OAI26TCD (OpenAI Math Release preprint, 2026, not refereed), both read; decision 1 covers what that development carries. It carries extraction and common complements for infinite fields and staircases for bounded antitone cutoffs; the forms for #k ≥ 2d, #I < #K and every κ are this roadmap's, each with a route from pinned Mathlib and no refereed source. No source author matches the pull request's author.

Filed text: 14 sections compared; departures: R01. Carried with a stronger form that contains the filed one: §2(b) (every section, as the filed route shows), §2(d) and §2(e) (hull and every n, filed forms kept as "In particular"), §3 (2 ≤ b for the filed 1 ≤ b), §6(b)(v) (#k ≥ 2d, the infinite case kept). The two filed additions stand as units at the ends of their layers; the filed "nonzero" ring is dropped (the statement holds over the zero ring) and the algebra form is read in ℕ ∪ {∞}. The filed citations of DivisorClassesOnSurfacesOverFiniteFields §7 follow that text to its §§8.2 and 8.4. Statuses are carried as filed.

## Not verifiable

- That the ten OAI26lib files compile: they were read as text; nothing was built.
- BabaiInvariantGroups (open): the one-line description of it in Scope and ownership was not opened.
- The last link of the Summary's chain (TwistedBundlesAndHermitianPencils deducing the first end theorem from the exclusion statement of Part V) was not traced through those texts; Part IV and Part V were confirmed to cite this roadmap's sections.
- Automatic checks set aside as false positives: the twelve names listed as found in neither pinned library are this roadmap's own declarations, all present in `Suggested.lean`.

## Source issues

- none

## For the human reviewers

- Scope: 5.3 and 6.4 are stated for #k ≥ 2d, 1.1 for #I < #K, 2.4 for every κ and n; OAI26lib (Frame.lean, Proof.lean, Corner.lean) has the infinite-field and bounded antitone cases. Whether decision 1 covers these wider hypotheses is yours.
- Licence: the definitions of `Suggested.lean` (`Setup` with its field names, `Corner`, `Code`, `Frames`, `Agrees`, `Iter`, `Extractor`) agree in name, binders and statement with openai/math, lean/OAI/AlgebraicGeometry/FunctionFieldBSD/RankTests/Codes.lean (repository licence Apache-2.0; the file has no header).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "e0c529020c4d03ba4dff657c5509706fd664d6cb", "job": "REV-PKG-RankTestsAndBlockApproximationPartII", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x26"} -->
