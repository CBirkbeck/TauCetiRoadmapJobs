<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43682#issuecomment-7988335357 -->
Red team round 1 pass a (claude) of 68c7fc7

Verdict: accepted

**Source independence:** 12 passages compared with 2 sources (7 manuscript locators and 5 docstrings of the formal library against the README's comparison table, 3.2, 3.4, 6.2 and the module docstring), none shared beyond forced formulas; largest share OAI26lib, 28 of 35 locator lines; contents compared with OAI26lib (its ten files, in import order Codes, CodeHom, Corner, Taper, Strips, Frame, Near, Extension, Sum, Proof): independent, the layers cut across the files (Layer 1 from Frame and Near, Layer 4 from Proof, Extension and Sum, Layer 5 from five files) and the order Layer 2 → 3 → 4 → 5 → 6 is forced by the `*Needs:*` lines of 3.2, 4.1–4.4, 5.2, 5.6 and 6.4.

**Research link:** the extraction theorem is the linear algebra of Section 11 (Proposition 11.3, Definitions 11.4–11.5, Lemma 11.6) of OpenAI, *The Tate conjecture for divisors in positive characteristic* (2026 preprint), formalised in the accompanying Lean library; it feeds the jet compression used towards the Tate conjecture for divisors and BSD over function fields. Rests on the README Summary and OAI26TCD §11.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics and importance: corners, codes, goodness and the extractor are in openai/math `RankTests` (unrefereed; files read). Field: linear algebra. The forms for #k ≥ 2d, for every κ and n, and 1.1 are strengthenings routed through pinned Mathlib.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

**Summary.** No finding. Two small corrections and two format notes, none blocking. Every statement of the README, of `Suggested.lean` and of the two supplier units was recomputed on the instances listed below; every supplier citation and every pinned declaration was opened; all 28 locator lines into the formal library and the seven locators into the manuscript were checked against the texts.

Source independence: 12 passages compared with 2 sources (7 manuscript locators and 5 docstrings of the formal library against the README's comparison table, 3.2, 3.4, 6.2 and the module docstring), none shared beyond forced formulas; largest share OAI26lib, 28 of 35 locator lines; contents compared with OAI26lib (its ten files, in import order Codes, CodeHom, Corner, Taper, Strips, Frame, Near, Extension, Sum, Proof): independent, the layers cut across the files (Layer 1 from Frame and Near, Layer 4 from Proof, Extension and Sum, Layer 5 from five files) and the order Layer 2 → 3 → 4 → 5 → 6 is forced by the `*Needs:*` lines of 3.2, 4.1–4.4, 5.2, 5.6 and 6.4.

Research link: the extraction theorem is the linear algebra of Section 11 (Proposition 11.3, Definitions 11.4–11.5, Lemma 11.6) of OpenAI, *The Tate conjecture for divisors in positive characteristic* (2026 preprint), formalised in the accompanying Lean library; it feeds the jet compression used towards the Tate conjecture for divisors and BSD over function fields. Rests on the README Summary and OAI26TCD §11.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics and importance: corners, codes, goodness and the extractor are in openai/math `RankTests` (unrefereed; files read). Field: linear algebra. The forms for #k ≥ 2d, for every κ and n, and 1.1 are strengthenings routed through pinned Mathlib.

## Small corrections

## C01 — One of the isomorphisms that 6.1 lists as stated nowhere is already a statement of RankTestsAndBlockApproximation §1.1

A reader of 6.1 and of the scope paragraph is told that Part I "does not state" the isomorphisms of products that 6.2 uses, and would plan all of them here. Part I §1.1 (at the head of its open pull request, under "Prove") has "Products of termwise isomorphic families are isomorphic", and defines t × u as the product of a family of two; the second bullet of 6.1, "if t ≅ u, then t × v ≅ u × v" (line 689), is that statement for the family (t, v) and (u, v). The other bullets (the unit, commutativity, associativity, t^(I ⊔ J), the product of a short exact sequence with a spectator, and an isomorphism followed by nearness) are not there.

Smallest change: in 6.1 say that the second bullet is RankTestsAndBlockApproximation §1.1 for a family of two, and in "Scope and ownership" (line 813) say "which states only the compatibility of ≅ with products".

## C02 — The bound #I < #K of 1.1 is one short of what the argument gives, and the Check that says so credits the wrong reason

The Check "The hypothesis is not necessary" (line 82) explains the two lines of 𝔽₂² by Tau Ceti's two-subspace form, which suggests that #I = #K works only for two subspaces. It works for any finite I: a vector space over K is not a union of n proper subspaces when n ≤ #K. (Take a minimal cover W_1, …, W_n, u ∈ W_1 outside the others and v ∉ W_1; the #K vectors v + cu avoid W_1 and each other W_i holds at most one of them, so n − 1 ≥ #K.) So 1.1 holds under #I ≤ #K, frames (5.3) exist when #k ≥ 2d − 1, and for d = 2 the extraction theorem holds over 𝔽₃, where the Checks of 5.3 and 6.4 (lines 574, 764) say that nothing is claimed. Nothing stated is false: Mathlib's `Submodule.iUnion_ssubset_of_forall_ne_top_of_card_lt` has the strict bound, and the README states its results under it.

This is an offer. Either the Check would say that the strict bound is Mathlib's and that #I ≤ #K suffices by the count above; or 1.1, 5.3 and 6.4 would be stated with #I ≤ #K and #k ≥ 2d − 1, the avoidance lemma in that form becoming a step of the route of 1.1 (three lines over 𝔽₂² with #I = 3 > 2 stays the negative control; over 𝔽₃ with d = 2 the three sites of weight 0 on side V are then covered).

## Format notes

## N01 — The Check "mB > 0 cannot be dropped" of 2.3 (line 195) says "for every r … dimension 0, not r"; at r = 0 the dimension is r. "for every r ≥ 1" would do.

## N02 — In the comparison table (line 836) "a map … whose kernel is O((d/P)N)" bounds a space; the manuscript bounds its dimension (Proposition 11.3, p. 54). "whose kernel has dimension O((d/P)N)".

## Verified sound

Counts: 520 lines of `Suggested.lean` read (11 theorems, 43 definitions, structures and instances, all compared with the elaborated signatures); 28 README sections and the 2 supplier units read whole; 28 locator lines into OAI26lib (about 190 declaration names in ten files) and 7 locators into OAI26TCD verified; every Check read, those with numbers recomputed (table below); 12 cross-roadmap citations opened; 41 pinned declarations opened (36 Mathlib, 5 Tau Ceti).

Filed text: 14 sections compared (§§1–14 of board issue 40600, with its scope, notation and "Owned elsewhere" paragraphs); departures: none. Notes on the comparison: §2(d), §2(e), §6(b)(v), §10(a) and §10(b) are carried as the stated special cases of the more general 2.4(a), 2.4(b), 6.4, 1.1 and 5.3 ("In particular …" at lines 206, 564 and 750); the citations of Part I §1(a)–(c) follow that text to RankTestsAndBlockApproximation §§1.1–1.3, and the citation of DivisorClassesOnSurfacesOverFiniteFields §7 follows it to §§8.2 and 8.4 (headings opened); the two filed additions stand as units for DeformationAndDerivedPatchingAlgebra §7.11 and ZeroDimensionalIdeals §2.5 (the filed "beside §7.5" and "beside §2.1" become the ends of those layers); the unit for §7.11 drops the filed word "nonzero", and the zero ring was checked (length 0 on both sides, M = 0, every family a basis), so the filed statement is contained; statuses T1 are kept (routes written, no statement made conditional).

Dependency check, output: `depcheck: 91 roadmaps, 374 edges, 0 problem(s)` (no UPWARD or CYCLE line).

Section check, output: `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RankTestsAndBlockApproximation (#7661 at 1531293)` and `sections: 0 finding(s) against bd89d79495fb (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.

The layer citations on the `*Needs:*` lines of 2.3, 2.4 and 2.5 ("DeformationAndDerivedPatchingAlgebra Layer 7", "ZeroDimensionalIdeals Layer 2") were settled by the last repair as not actionable before the port; the reason (the section check cannot resolve §7.11 and §2.5 until the units are on main) holds, and the point is not raised again.

Headline theorems (README Summary) and their Lean statements: common complements (`exists_submodule_forall_bijective`); free corners with staircase and tail quotients (`Corner.Size.synth_bijective`, `Corner.Size.stair_spec`, `Corner.Size.tail_spec`); goodness (`Code.Size.good_of_layered`, `Code.ShortExact.good`, `Code.Good.pi`, `Code.Iter.good`); extraction (`exists_extractor`). All four are stated; none is forced through a stand-in. Padding probe: none of the 11 theorems follows by one tactic or one library lemma (`Extractor.near_of_siteInjective` needs the agreement lemma of 3.4, `Extractor.approx_of_copies` the symmetry of nearness and two rules); every definition is used by a stated theorem. No `set_option`, no sorry'd data, no `lemma`, no `#check`, one module docstring, a docstring on every declaration. The tuple, repertoire and approximability declarations agree word for word with those of RankTestsAndBlockApproximation's `Suggested.lean` (lines 66–154 there), in another namespace.

Ownership: no roadmap on main or open, and neither pinned library, states the length test for freeness, the monomial ideals of truncated polynomial rings with their annihilators, the common complement of a finite family, or codes and corners (searched by object; Tau Ceti's `Module.length_eq_rank_mul_length_of_free` is the length of a free module in a tower, a different statement). Ids 7.11 and 2.5 are the next free ones of the two layers on main (last units §7.10 and §2.4); the DeformationAndDerivedPatchingAlgebra unit uses that layer's plain `Needs:` form, the ZeroDimensionalIdeals unit its `*Needs:*` form; ZeroDimensionalIdeals' `Suggested.lean` imports all of Mathlib, so the added declaration needs no import. Neither unit carries a source line, a record line or a gap; each derives its statement in its route.

### Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | GroebnerGeometry §1.2 | yes, on main ("Normal forms and the standard-monomial basis") | yes: standard monomials give a basis of the quotient, for a Gröbner basis with unit leading coefficients | over a field the ideal itself qualifies (`MonomialOrder.isGroebnerBasis_self`) |
| 2.2 (remark) | DeformationAndDerivedPatchingAlgebra §7.5 | yes, on main | yes: "Across a nilpotent ideal, arbitrary lifted residue generators span … no finite Nakayama hypothesis" | not on the `*Needs:*` line; the route does not use it |
| 2.3, 2.5 | DeformationAndDerivedPatchingAlgebra Layer 7 (§7.11 in the route) | the unit `packages/RankTestsAndBlockApproximationPartII/additions/length-test-for-freeness.md`, id 7.11 | yes: the bound, the local form with "every family lifting a basis is a basis", the algebra form | layer form settled by the last repair |
| 2.4 | ZeroDimensionalIdeals Layer 2 (§2.5 in the route) | the unit `packages/RankTestsAndBlockApproximationPartII/additions/monomial-ideals-of-truncated-polynomial-rings.md`, id 2.5 | yes: box basis, membership test, and dim F/𝔞F = ρ·#N(𝔞) on free modules | layer form settled by the last repair |
| 3.4, 5.4, 5.5, 5.7 | RankTestsAndBlockApproximation §1.1 | yes, open head | yes: tuples, maps, isomorphisms, short exact sequences, products | |
| 3.5 | RankTestsAndBlockApproximation §§1.1–1.3 | yes | yes: nearness, repertoires, approximability with its five rules | |
| 5.6 | RankTestsAndBlockApproximation §1.2 | yes | yes: the definition of δ-near, and δ ≥ 1 with S = 0 (its Check "Large error") | |
| 6.1 | RankTestsAndBlockApproximation §§1.1 and 1.2 | yes | yes: isomorphic tuples are 0-near, composition adds errors | see C01 |
| 6.2 | RankTestsAndBlockApproximation §§1.1 and 1.3 | yes | yes: splitting rule, descent from nonempty copies, passage to isomorphic tuples | |
| 6.4 | RankTestsAndBlockApproximation §§1.2 and 1.3 | yes | yes: the near rule | |
| 6.5 | RankTestsAndBlockApproximation §§1.2 and 1.3 | yes | yes: symmetry of nearness ("Symmetry" bullet of §1.2), product, near and copies rules | |
| Downstream consumers | RankGapsOnThickCrossesPartII §§15.2, 15.3; DivisorClassesOnSurfacesOverFiniteFields §§8.2, 8.4 | yes (board package; open head) | headings "Frames, letters and compressed carriers", "Bounded exponent"; "Crosses, corners, frames and letters", J7 in §8.4 | consumers, later in the merge order or independent; no supply edge |

### Declarations and targets, with the instances computed

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 / `exists_submodule_forall_bijective` | I = ∅; n = 0; 𝔽₂², three lines; 𝔽₂², two lines; K infinite, X = K^(ℕ) | I = ∅: `0 < ENat.card K`, U = 0, conclusion empty. n = 0: U = 0. Three lines: #I = 3 > 2, hypothesis fails, and no complement exists. Two lines: 2 < 2 fails, yet the third line works. Step j → j+1: f_i⁻¹(f_i U_j) ≠ X as dim f_i U_j = j < n. Lean: no finiteness on X, `Fintype I`, `(card I : ℕ∞) < ENat.card K` | holds | C02 (offer) |
| 1.2 | α = β = 0; Z = X = k, Y = k² | u = e⁻¹g with gα = eφα = eβ; α = β = 0: any u. Dimensions 1 ≠ 2: no isomorphism. Pinned `Submodule.exists_linearEquiv_restrict_eq` needs only the subspace finite-dimensional | holds | none |
| 2.1 box basis, locality | A_(2,2), A_(2,3), A_(0,B) | dim 4; dim 6 with basis 1, t, t², x, xt, xt², and 3·4 = 12 for the closed box; A_(0,B) = 0. (x,t)^(m+B−1): i + j ≥ m + B − 1 forces i ≥ m or j ≥ B | holds | none |
| 2.1 staircases | A_(2,2), κ = (1,0), (0,1); k⁴ with x = t = 0 | tJ + xJ = 𝔪J; J + xtJ = J; dim k⁴/𝔪 = 4 > 1 | Checks true | none |
| 2.2 | f(1) = 1 and f(1) = x in A_(2,2); m = 0 | bijection k⁴ → A; image span{x, xt}; source V^∅ = 0 = J | holds | none |
| 2.3(a) / `Size.synth_bijective` | r = 0; m = 0; A^r | onto from dimension mB·dim V ≤ rmB onto rmB gives dim V = r when mB > 0; r = 0: J = 0, both sides 0; m = 0: zero corner has every size, head 0 | holds; Lean has laws, size, `0 < m * B` | N01 |
| 2.3(b) | A_(2,2), z_11 = 1 | syn = xt; monomial xt kills it, opposite monomial of (1,1) is 1 and does not | Check true | none |
| 2.4(a) / `stair_spec`, `hull` | A_(2,2): κ = (0,1), (1,0), 0, (2,2), (5,7) | hulls (0,0), (1,0), (0,0), (2,2), (2,2); quotient dimensions 0, 1, 0, 4, 4 = Σ hull; x^a t^b ∈ I_κ iff b ≥ hull(a) for b < B. Lean: j < hull ≤ B and i < m, so `m - 1 - i`, `B - 1 - j` are true differences | holds | none |
| 2.4(b) / `tail_spec` | n = 0; n = 1; n = m + 1 ≤ B; n ≥ m, B | 0 = r·0·0; r; r·m·(m+1); rmB (tail 0) | holds | none |
| 2.5 | A_(4,4), P = 2, a = b = 2; a = 0; P = 0 | 16 = 2·2·4, monomials x^(2i+i′)t^(2j+j′) cover the box once; a = 0 or P = 0: J = 0 and ab·dim V = 0 | holds | none |
| 3.1 / `Setup`, `Setup.Allowed` | d = 2, c = 0, h = 1, L = 14, N = 1 | b = 2·29 = 58, P = 3364, m = 3364, B = 47096, s = 23548, ds = 47096 = B; c < 2ch + 2 ≤ b; d(s − j) > 12P ≥ c so the Lean subtraction is a true difference | holds | none |
| 3.2 / `Code.Size`, `Layered`, `Good` | zero code; A_(m,B) at every site with S = 0; x = t = id on k^(mB) | good of rank 0; size (q,1) but value 1 at Y_0 not in tJ; laws fail, staircases all J | Checks true; Lean equals the library's definitions field by field | none |
| 3.3 / `Iter`, `ShortExact`, `pi` | k[x,t]/(x^(2m), t^B); I = ∅ | short exact between two copies of A_(m,B), x^m ≠ 0; empty product is the zero code; Iter forces n ≥ 1 | holds | none |
| 3.4 / `Frames`, `Agrees` | S′ = 0; identity morphism | 0 = 0 on both sides, bound needs r ≥ dim S_A; f = id has range S_A | holds | none |
| 3.5 / `Extractor` | I = ∅; n = 1 | dimension 0 by (dim), 0-near; one copy by (descent) or (agree) with symmetry | holds | none |
| 4.1 / `good_of_layered` | j = m, j = 0; rank 0 | u = 0 as x^m = 0; u − u′ at step j: x^(j+1)y + z − ev(u′) ∈ stair; Σ_σ κ_σ(j) ≤ d(s − j) − c | holds | none |
| 4.2 / `ShortExact.good` | A = 0; the corner k[x,t]/(x^(2m), t^B) | dim (r+t)mB, head ≤ r + t by right exactness, dim S adds; without the laws of D the conclusion fails | holds; Lean carries `D.Laws q` | none |
| 4.3 / `Good.pi`, 4.4 / `Iter.good` | I = ∅; A × A | rank 0; 2rmB, and Iter(A, 2, A × A) gives 2r both ways | holds | none |
| 5.1 | smallest setup, (H, a = 0, j = 0), (V, a = 1, j = 0) | taper 58, credit 33640; strip 40310, 6728, 0, 0, sum 47038, +58 = 47096; credit(1) = 33408, strip 58, 58, 58, 46864, sum 47038. Σ taper ≤ (P+1)b + b(b−1)/2 ≤ Pb + P as b + 1 ≤ 2b. credit ≥ 3dP − P ≥ P | holds | none |
| 5.2 | smallest setup, r = 1 | dim Bl ≤ r(Pb + P + 2cm); b of them: rP² + br(P + 2cm) = 11316496 + 195112 = 11511608. (d): t-exponent > (L + h − 1 − a − b′)P ≥ B | holds | none |
| 5.3 | d = 2 | side H: 2 sites of weight 0; side V: 3 = 2d − 1; 3 < #k iff #k ≥ 4 | holds | C02 (offer) |
| 5.4 | smallest setup | dim J_(Y_i) = r·hP·LP = hL·rP²; tuple of dimension 11316496 on 28 letters; coarse opposite monomial of (a, b′) is x^((h−1−a)P)t^((L−1−b′)P) | holds | none |
| 5.6 | smallest setup; N = 1 | dim Err_s ≤ br(1 + P + 2chP) ≤ brP(2ch + 2); target ≤ (1 + dhL)·brP(2ch + 2) = 29·58·3364·2 = 11316496 = rP²; N times it ≤ brP·b = rP² | holds | none |
| 5.7 | one summand; r + t | dimensions rP² + tP² = (r + t)P²; y′ = 0 then y = 0 | holds | none |
| 6.1, 6.2 | t = 0; I = ∅ | 0 → u → v exact iff g bijective; with I = ∅ the zero tuple would descend to every v, and over the repertoire {0} each of the five rules keeps dimension 0 | Checks true | C01 |
| 6.4 / `exists_extractor` | d = 2 over 𝔽₄; infinite k | `(4 : ℕ∞) ≤ ENat.card k`; ⊤ for infinite k | holds | C02 (offer) |
| 6.5 / `near_of_siteInjective`, `approx_of_copies` | φ = id; I = ∅ | symmetry of nearness through f⁻¹ and f(S); `[Nonempty I]` present | holds | none |
| DeformationAndDerivedPatchingAlgebra §7.11 (unit) | k[ε]/(ε²); ℤ/9; ℤ; 𝔽₄ over 𝔽₂; n = 0; zero ring | lengths 1 < 2, 3 < 4, 4 = 4; ℤ/9: 1 < 2, 3 < 4, 4 = 4, kernels 1, 1, 0; ℤ: ∞ = ∞ with no basis; 1 ≠ 2; 0 = 0. `IsLocalRing.length_restrictScalars` gives length_k = length_A · 1 for every module | holds | none |
| ZeroDimensionalIdeals §2.5 (unit and its Lean) | e = (2,2): 𝔞 = (x), (x,y), 0, A, (x − y); e = (2,2,2); some e_i = 0; σ = ∅; S = ∅ | N = {(0,0),(0,1)}, annihilator span{xy, x} = (x); N = {0}, K·xy; whole box and A_e; ∅ and 0; (x − y): annihilator span{x + y, xy}, not monomial; dimension 2 = 2·1; e_i = 0: both sides trivial; A = K | holds as typed | none |

## Not verifiable

- That `packages/RankTestsAndBlockApproximationPartII/additions/monomial-ideals-of-truncated-polynomial-rings.lean` elaborates when appended to ZeroDimensionalIdeals' `Suggested.lean`: no Lean build is run in this pass. Read by hand: `(Submodule.annihilator 𝔞).restrictScalars K` needs the scalar tower K → A_e → A_e, which the quotient algebra provides.
- The consumer sentences on TwistedBundlesAndHermitianPencilsPartIV and PartV: both are board packages at the design stage. Their designs cite this roadmap's §§2, 3, 4 and 6, which agrees with the sections the README lists; the exact lists (2.1, 3.1–3.5, 4.1–4.4, 6.4, 6.5) cannot be fixed until those packages exist.
- "An algebraic closure of a finite field" in the Fields row of the comparison table: not located in Section 11 of the manuscript in this pass; it is the filed text's §14(7).

## Source issues

- none

## For the human reviewers

- **Licence.** The definitions of `Suggested.lean` (`Code.pi`, `Code.Frames`, `Code.Agrees`, `Code.Iter`, `Extractor`) agree almost line for line with `lean/OAI/AlgebraicGeometry/FunctionFieldBSD/RankTests/Codes.lean` of openai/math (repository licence Apache-2.0; the file has no header).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "68c7fc7480577c93f7340cdf68943dda9093f06f", "job": "RT-RankTestsAndBlockApproximationPartII~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
