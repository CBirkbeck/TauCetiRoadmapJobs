<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43682#issuecomment-7991080764 -->
Red team round 2 pass a (claude) of 178ccc5

Verdict: needs_changes

**Source independence:** 13 passages compared with 2 sources, none shared; largest share OAI26lib, 28 of 35 locators; contents compared with OAI26lib (its ten files in import order): independent.

**Research link:** the extraction theorem is the linear algebra of Section 11 (Proposition 11.3, Definitions 11.4–11.5, Lemma 11.6) of OpenAI, *The Tate conjecture for divisors in positive characteristic* (2026 preprint), formalised in the accompanying Lean library; it feeds the jet compression used towards the Tate conjecture for divisors and BSD over function fields. Rests on the README Summary and OAI26TCD §11.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics and importance: corners, codes, goodness and the extractor are in openai/math `RankTests` (unrefereed; files read). Field: linear algebra. The forms for #k ≥ 2d, for every κ and n, and 1.1 are strengthenings routed through pinned Mathlib.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

1. **F01** (P2) The Check "The bound is not sharp" of 1.1 says that a vector space over K is not the union of #K or fewer proper subspaces, which is false when K is infinite

   A reader takes the sentence in the Check of 1.1 (line 83) as a general fact, and an implementer who states the avoidance lemma in that form states a false lemma. For K = ℚ the plane ℚ² is the union of its lines through the origin, and there are countably many of them, that is #K of them. The argument that follows the sentence uses finiteness twice without saying so: it starts from "a cover by proper subspaces in which no member is redundant", which an infinite cover need not contain, and it ends with "at least #K + 1 members", which excludes nothing when #K is infinite and the cover may be. For a finite cover the count is correct and gives what the Check wants: n proper subspaces with n finite and n ≤ #K do not cover (recomputed: 𝔽₂² needs 3 lines, 𝔽₃² needs 4, and an infinite K admits no finite cover).

   The sentence came in with the repair of round 1; the remark it answers spoke of n proper subspaces with n ≤ #K, n a number. The smallest change is to restore the finiteness: "because a vector space over K is not the union of finitely many proper subspaces, #K or fewer in number", and "take a finite cover by proper subspaces in which no member is redundant". On the instance that refutes the present wording, ℚ² and its countably many lines, the corrected sentence makes no claim, and 1.1 itself, whose I is finite, is untouched.

**Summary.** One finding (P2), one small correction and two format notes. The seven items of round 1 are all repaired at this head. One of the repairs introduced a false sentence: the reworded Check of 1.1 states the covering bound without "finitely many", and for an infinite field that statement is false. Nothing else changed for the worse: every statement, Check and worked number of the README, the eleven Lean theorems and the two supplier units were recomputed, every supplier citation and pinned declaration was opened again at the current heads and pins, and the filed text is carried without departure.

## Repairs of round 1

Round 1 raised no finding; its two passes raised four small corrections and three format notes (two of them the same). Each is repaired at this head.

| round 1 item | status | the repaired passage at this head |
|---|---|---|
| pass a, C01: one isomorphism of 6.1 is already RankTestsAndBlockApproximation §1.1 | repaired | 6.1, second item: "if t ≅ u, then t × v ≅ u × v (RankTestsAndBlockApproximation §1.1 for families of two: products of termwise isomorphic families are isomorphic)"; Scope and ownership: "which, of these, states only the compatibility of ≅ with products (the second item of 6.1)". The supplier's §1.1 has that sentence under "Prove" at its open head. |
| pass a, C02: the bound #I < #K of 1.1 is one short, and its Check credited the wrong reason | repaired, and the repair introduced S01 | 1.1, Check "The bound is not sharp": "In general #I ≤ #K suffices, because a vector space over K is not the union of #K or fewer proper subspaces. … The strict bound of 1.1 is that of the Mathlib avoidance lemma used in the route." The count is right for finite covers; the sentence as worded is not (S01). |
| pass a, N01 and pass b, N01: "for every r" in the Check of 2.3 | repaired | 2.3, first Check: "for r ≥ 1 its J/𝔪J = 0 has dimension 0, not r". |
| pass a, N02: the table bounded a kernel, not its dimension | repaired | Comparison table, row Frames: "whose kernel has dimension O((d/P)N)", as Proposition 11.3 says (OAI26TCD line 2718). |
| pass b, C01: the Tau Ceti lemma on injective maps was not a case of 1.2 | repaired | 1.2: "where X and Y are isomorphic and α(Z) is finite-dimensional … In particular, this holds when X and Y are finite-dimensional of the same dimension", with the new Check on the shift of k^(ℕ). At the pin, `TauCeti.exists_linearEquiv_comp_eq_of_injective` asks only the source to be finite-dimensional, and `Submodule.exists_linearEquiv_restrict_eq` only the subspace; so the Tau Ceti lemma is now the case Z finite-dimensional, X = Y, kernels 0. Both new Checks were recomputed (table below). |
| pass b, C02: the two-map form of 1.1 at the pin was not named | repaired | After the route of 1.1: "In the form of maps, for two surjective maps onto one space W, it is Tau Ceti `LinearMap.exists_injective_comp_of_surjective`, also over any division ring"; the same name is in the Tau Ceti contract and in Scope and ownership. The declaration is in `TauCeti/LinearAlgebra/Submodule/CommonComplement.lean` with `[DivisionRing K]` and `[FiniteDimensional K V]`. |
| pass b, N02: two Checks used sections their needs lines did not list | repaired | 3.1: "*Needs:* 2.4 (for the last Check only)."; 3.4: "…; 2.4 and 3.2 (for the first Check only)". The section check still reports no cycle (output below). |

## C01 — The second paragraph of the Summary says that a good code determines a tuple, with no hypothesis on the field

The sentence "This roadmap proves that a good code determines, up to an error 1/N, a tuple of endomorphisms" (line 5) reads as a statement over every field, and the consumer that applies it would not learn from it that a hypothesis is needed. The roadmap proves it when k has at least 2d elements (5.3 and 6.4), and says under "Fields" that nothing is claimed below that; for d = 2 the fields 𝔽₂ and 𝔽₃ are outside the theorem as stated. The headline list that follows has the hypothesis, so no stated result is affected. "…proves that, over a field with at least 2d elements, a good code determines…" would make the sentence agree with 6.4.

## N01 — The needs lines of 5.5 and 5.6 do not list 5.3, although both statements are about frames and use the subspaces U_s of a frame (5.5(b), and Err_s in 5.6). 5.4 and 5.7 list it; the edge creates no cycle.

## N02 — The second Check of 2.3 ("The product of r copies of A_(m,B) … the classes of the r unit vectors form a basis of J/𝔪J") holds for m, B ≥ 1 only: for m = 0 the product is the zero corner, the case of the Check just above it. "For m, B ≥ 1" would say so.

## Copyright, licences and scope

Wording. Thirteen passages were set beside the sources: the seven rows of the comparison table against Section 11 of the manuscript (OAI26TCD lines 2636, 2712–2722, 2748–2753, 2758–2769, 2770–2779, and line 3080 for the field), and six passages against the formal library's own prose, which is sparse (the definitions of 3.2, 3.4 and 3.5 against the docstrings of Codes.lean; the opening of Layer 5 and the definition of a frame in 5.3 against the header of Extraction/Frame.lean; the route of 5.6 against the header of Extraction/Near.lean). None reproduces a sentence; the longest shared run is two words ("common sections"). What agrees is forced: the formulas for taper, credit and strip, the bound on b, the five properties of an extractor.

Arrangement. All 28 `Locator:` lines point into OAI26lib, and the comparison of Scope and ownership has seven locators into OAI26TCD. The library's ten files, in import order, are Codes, CodeHom, Corner, Taper, Strips, Frame, Near, Extension, Sum, Proof. The layers do not follow them: Layer 1 takes one statement each from Frame and Near; Codes is split over Layers 2 and 3; Layer 4 draws on Proof, Extension and Sum; Layer 5 on Taper, Strips, Frame, Near, Extension and Sum. The order of the layers is forced by the needs lines 3.2 ← 2.3, 4.2 ← 3.3, 5.2 ← 2.4, 5.7 ← 4.2 and 4.3, 6.4 ← 5.6 and 5.7.

Reuse. No table, figure or list is taken over. The definitions of `Suggested.lean` follow those of the library closely; that is reported to the human reviewers below.

Source independence: 13 passages compared with 2 sources, none shared; largest share OAI26lib, 28 of 35 locators; contents compared with OAI26lib (its ten files in import order): independent.

Research link: the extraction theorem is the linear algebra of Section 11 (Proposition 11.3, Definitions 11.4–11.5, Lemma 11.6) of OpenAI, *The Tate conjecture for divisors in positive characteristic* (2026 preprint), formalised in the accompanying Lean library; it feeds the jet compression used towards the Tate conjecture for divisors and BSD over function fields. Rests on the README Summary and OAI26TCD §11.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics and importance: corners, codes, goodness and the extractor are in openai/math `RankTests` (unrefereed; files read). Field: linear algebra. The forms for #k ≥ 2d, for every κ and n, and 1.1 are strengthenings routed through pinned Mathlib.

## Verified sound

Counts: `Suggested.lean` read whole, 520 lines (11 theorems with `sorry`, the structures, definitions and instances they need, no sorry'd data, no `set_option`, no `lemma`, no `#check`); 28 README sections and the 2 supplier units read whole; 28 locator lines into OAI26lib resolved (178 declaration names, each found in the file its line names) and the hypotheses of `simultaneous`, `gauge`, `Full.head`, `Full.stair`, `Full.tail`, `Laws.coarse_bij`, `Good.frame`, `Frame.near_of_agrees`, `Extractor` and `Extraction` compared with the README; 7 locators into OAI26TCD read on printed pp. 52–56; 68 Checks and boundary cases of the README and 13 of the units read, every one with a number or an instance recomputed; 39 pinned declarations opened (33 Mathlib, 6 Tau Ceti); 14 rows of supplier citations and 4 consumer notes opened at the current heads.

Filed text: 14 sections compared (§§1–14 of board issue 40600, with its scope, notation and "Owned elsewhere" paragraphs); departures: none. The round-1 repair of 1.2 adds a more general form and keeps the filed form of §11, route step (1), beside it ("In particular …"); §2(b) is carried in the form its own parenthesis gives (every linear section); §2(d), §2(e), §6(b)(v) and §10(a) stand as the named cases of 2.4(a), 2.4(b), 6.4 and 1.1; "1 ≤ b" of §3 is carried as "2 ≤ b"; the citations of Part I §1(a)–(c) follow that text to RankTestsAndBlockApproximation §§1.1–1.3 and the citation of DivisorClassesOnSurfacesOverFiniteFields §7 follows it to §§8.2 and 8.4; the two filed additions are the units for DeformationAndDerivedPatchingAlgebra §7.11 and ZeroDimensionalIdeals §2.5; every status T1 is kept.

Headline theorems (README Summary) and their Lean statements: common complements (`exists_submodule_forall_bijective`); free corners with staircases and tails (`Corner.Size.synth_bijective`, `Corner.Size.stair_spec`, `Corner.Size.tail_spec`); goodness (`Code.Size.good_of_layered`, `Code.ShortExact.good`, `Code.Good.pi`, `Code.Iter.good`); extraction (`exists_extractor`). All are stated, none through a stand-in, and the module docstring says that every headline is statable. Padding probe: no theorem follows by one tactic or one library lemma. In the library `Extractor.near_of_siteInjective` rests on the agreement lemma of 3.4 and `Extractor.approx_of_copies` on the symmetry of nearness, neither of which the file states. Every definition is used by a stated theorem. Every Lean name is in the README and every backticked name of the roadmap's own is declared.

`Suggested.lean` is unchanged since round 1 (the repair touched the README only). Its three imports exist at the pin (`Mathlib/Basic/Real/Basic.lean`, `Mathlib/LinearAlgebra/FiniteDimensional/Defs.lean`, `Mathlib/Order/CompletePartialOrder.lean`). Each theorem carries its own binders; compared with the README: 1.1 has no finiteness on X, `Fintype I`, and `(Fintype.card I : ℕ∞) < ENat.card K`, the bound of the Mathlib lemma; 2.3(a) and 2.4 have the laws, the size and `0 < m * B`, and their natural subtractions `m - 1 - i`, `B - 1 - j` are only read for i < m and j < hull ≤ B; 4.2 has `D.Laws q`; 6.4 has `((2 * d : ℕ) : ℕ∞) ≤ ENat.card k`; the second claim of 6.5(c) has `[Nonempty I]`. The restated tuples, repertoires and approximability agree with the `Suggested.lean` of RankTestsAndBlockApproximation, whose open head has not moved since round 1.

Supplier units. `additions/length-test-for-freeness.md` takes the id 7.11 after the last unit §7.10 of that layer on main, in the layer's form (a `###` heading, Checks, a plain `Needs:` line); the supplier's README names "§7.11" only as a section of a cited paper, after its authors. `additions/monomial-ideals-of-truncated-polynomial-rings.md` takes 2.5 after §2.4, in that layer's form (`Prove` with a name, Route, Checks, `*Needs:*`), and its declaration is a whole theorem under the supplier's namespace with no new command. Neither unit has a source line, a record line or a gap, and each derives its statement in its route. Neither statement is in the supplier, in another roadmap, in Mathlib (`Mathlib/RingTheory/Length.lean` has additivity and the length of a free module, no criterion) or in Tau Ceti (`TauCeti/RingTheory/Length/Free.lean` has the length of a free module in a tower; `TauCeti/RingTheory/Length/SMulTop.lean` bounds the length of M/IM by the number of generators; neither is the test). The eight Mathlib names of the first unit and the four of the second exist at the pin; `IsLocalRing.length_restrictScalars` reads length_A(M) = length_B(M)·length of the residue extension, which gives the algebra form.

Policy: the pull request changes only the package folder; no pull-request number, machine path, source line number or process narrative in the README, the Lean file or the units. Ownership by object against the roadmaps on main and the open heads (common complement of a finite family, a length criterion of freeness, codes and corners): no second owner.

Dependency check, output: `depcheck: 91 roadmaps, 381 edges, 0 problem(s)` (no UPWARD or CYCLE line).

Section check, output: `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RankTestsAndBlockApproximation (pull request 7661 at 1531293)` and `sections: 0 finding(s) against e7ef91480317 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.

The layer citations on the needs lines of 2.3, 2.4 and 2.5 were settled as not actionable before the port; the reason holds and the point is not raised again.

### Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | GroebnerGeometry §1.2 | yes, on main | yes: the standard-monomial basis of the quotient, for a Gröbner basis with unit leading coefficients | realised by `MonomialOrder.IsGroebnerBasis.basisQuotient`; over a field `MonomialOrder.isGroebnerBasis_self` supplies the basis |
| 2.2 (remark) | DeformationAndDerivedPatchingAlgebra §7.5 | yes, on main | yes: "Across a nilpotent ideal, arbitrary lifted residue generators span … no finite Nakayama hypothesis is needed" | not on the needs line; the route does not use it |
| 2.3 | DeformationAndDerivedPatchingAlgebra Layer 7 (§7.11 in the route) | the unit of this package, id 7.11 | yes: the local form, with every lifted basis a basis, and the algebra form | layer form settled |
| 2.4 | ZeroDimensionalIdeals Layer 2 (§2.5 in the route) | the unit of this package, id 2.5 | yes: box basis, the test by x^(e−1−a), dim F/𝔞F = ρ·#N(𝔞) on free modules | layer form settled |
| 2.5 | DeformationAndDerivedPatchingAlgebra Layer 7 (§7.11 in the route) | as for 2.3 | yes: equality of lengths makes the generators a basis | layer form settled |
| 3.4 | RankTestsAndBlockApproximation §1.1 | yes, open head | yes: tuples on an alphabet with their operators | |
| 3.5 | RankTestsAndBlockApproximation §§1.1–1.3 | yes | yes: products, δ-nearness, repertoires, approximability with five rules | |
| 5.4, 5.5, 5.7 | RankTestsAndBlockApproximation §1.1 | yes | yes: tuples, maps, isomorphisms, short exact sequences, finite products | |
| 5.6 | RankTestsAndBlockApproximation §1.2 | yes | yes: the definition of δ-near; δ ≥ 1 with S = 0 is its Check "Large error" | |
| 6.1 | RankTestsAndBlockApproximation §§1.1 and 1.2 | yes | yes: products of termwise isomorphic families; isomorphic tuples are 0-near; composition adds errors | repaired in round 1 |
| 6.2 | RankTestsAndBlockApproximation §§1.1 and 1.3 | yes | yes: the splitting rule, descent from nonempty copies, passage to isomorphic tuples | |
| 6.4 | RankTestsAndBlockApproximation §§1.2 and 1.3 | yes | yes: the near rule with e′ ≥ e + δ | |
| 6.5 | RankTestsAndBlockApproximation §§1.2 and 1.3 | yes | yes: symmetry of nearness, the product, near and copies rules; the zero tuple approximable with every error | |
| Downstream consumers | TwistedBundlesAndHermitianPencilsPartIV; RankGapsOnThickCrossesPartII §§15.2, 15.3; DivisorClassesOnSurfacesOverFiniteFields §§8.2, 8.4 | yes, open heads | the first now has an open head and cites 2.1, 3.1–3.3, 3.5, 4.1–4.4, 6.4 and 6.5 with framing and agreement, as the note lists; the headings of the other two exist | consumers, later in the merge order; no supply edge |

### Declarations and targets, with the instances computed

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 / `exists_submodule_forall_bijective` | I = ∅; n = 0; 𝔽₂² with three and with two lines; K infinite, X = K^(ℕ) | I = ∅: 0 < `ENat.card K`, any U; n = 0: U = 0 onto 0; three lines: 3 > 2, no complement; two lines: third line works though 2 < 2 fails; U = K(e_0 + e_1) meets {x_0 = 0} and {x_1 = 0} in 0 | holds | none |
| 1.1, Check "The bound is not sharp" | 𝔽₂², 𝔽₃², ℚ² | 3 lines cover 4 = 1 + 3·1 points, 2 lines cover 3; 4 lines cover 9 = 1 + 4·2, 3 lines cover 7; ℚ² is the union of its ℵ₀ = #ℚ lines | false for infinite K as worded | S01 |
| 1.2 | α = β = 0; Z = X = k, Y = k²; Z = X = Y = k^(ℕ), identity and shift; Z = k², α(a, b) = a·e_0, β(a, b) = a·e_5 in k^(ℕ) | any u; dimensions 1 ≠ 2; u = β misses e_0; u = swap of e_0 and e_5 | holds, both hypotheses needed | none |
| 2.1 ring and corners | A_(2,2), A_(2,3), A_(0,B), k⁴ with x = t = 0 | dimensions 4, 6 (12 for the closed box), 0; i + j ≥ m + B − 1 forces i ≥ m or j ≥ B; head of k⁴ is 4 > 1; standard monomials of (X^m, T^B) are the box, by the pinned definition (c with no leading exponent ≤ c) | holds | none |
| 2.2 | f(1) = 1 and f(1) = x in A_(2,2); m = 0 | bijection onto A; image span{x, xt}; source 0 = J | holds | none |
| 2.3(a) / `Corner.Size.synth_bijective` | r = 0; m = 0; A^r | onto from dimension mB·dim V ≤ rmB onto rmB; m = 0: head 0 ≠ r for r ≥ 1 | holds | N02 on a Check |
| 2.3(b) | A_(2,2), z_11 = 1 | syn = xt, killed by xt, not by the opposite monomial 1 | holds | none |
| 2.4(a) / `hull`, `Corner.Size.stair_spec` | A_(2,2): κ = (0,1), (1,0), (2,1), 0, (5,7) | hulls (0,0), (1,0), (2,1), (0,0), (2,2); quotients 0, 1, 3, 0, 4; for (2,1) the stair is (xt) and the three tests xt, x, t leave span{xt} | holds | none |
| 2.4(b) / `Corner.Size.tail_spec` | n = 0, 1, m + 1 ≤ B, n ≥ m and B | 0; r; r·m·(m + 1); rmB | holds | none |
| 2.5 | A_(4,4), P = 2; a = 0; P = 0 | 16 = 2·2·4; J = 0 and ab·dim V = 0 | holds | none |
| 3.1 / `Setup`, `Setup.Allowed` | d = 2, c = 0, h = 1, L = 14, N = 1 | b = 58, P = 3364, m = 3364, B = 47096, s = 23548, ds = B; c < 2ch + 2 ≤ b; d(s − j) > 12P ≥ c | holds | none |
| 3.2 / `Code.Size`, `Code.Layered`, `Code.Good` | zero code; A_(m,B) at every site with S = 0; x = t = id on k^(mB) | good of rank 0 only; size (q, 1) but 1 ∉ tJ at Y_0; laws fail | holds | none |
| 3.3 / `Code.ShortExact`, `Code.Iter`, `Code.pi` | k[x, t]/(x^(2m), t^B); I = ∅ | short exact between two copies of A_(m,B) with x^m ≠ 0; zero code | holds | none |
| 3.4 / `Code.Frames`, `Code.Agrees` | S′ = 0; f = id; h = 1; r = 0 | bound needs r ≥ dim S_A; range of id is S_A; op(i, 0, 0) = 0; rank 0 frames the zero tuple | holds | none |
| 3.5 / `Extractor` | I = ∅; n = 1 | dimension 0·P² = 0, 0-near; one copy through (descent) | holds | none |
| 4.1 / `Code.Size.good_of_layered` | j = m; step j | u = 0 as x^m = 0; ev(u − u′) − x^j w = x^(j+1)y + z − ev(u′) lies in the staircase | holds | none |
| 4.2 / `Code.ShortExact.good` | A = 0; the corner of 3.3 | D ≅ E′; dimension 2mB, head 1, laws fail | holds | none |
| 4.3 / `Code.Good.pi`, 4.4 / `Code.Iter.good` | I = ∅; A × A | rank 0; 2rmB and rank 2r both ways | holds | none |
| 5.1 | smallest setup, (H, a = 0) and (V, a = 1) at j = 0 | taper 58; credits 33640, 33408; strips 40310 + 6728 = 47038 and 3·58 + 46864 = 47038; + 58 = 47096 = ds; Σ taper ≤ (P + 1)b + b(b − 1)/2 ≤ Pb + P as b + 1 ≤ 2b; payer antitone: weight term −1 per step, −taper +1 at most | holds | none |
| 5.2 | smallest setup, r = 1; (d) | 3364² + 58·3364 = 11316496 + 195112 = 11511608; t-exponent > (L + h − 1 − a − b′)P ≥ B when a + b′ ≤ h − 1 | holds | none |
| 5.3 | d = 2 | side H: 2 sites; side V: 3 = 2d − 1 sites; 3 < #k exactly when #k ≥ 4 | holds | none |
| 5.4, 5.5 | smallest setup; p not linear | dim J_(Y_i) = r·hP·LP = hL·rP²; 28 letters; Φ^G_i applied to a family needs no linearity of p | holds | none |
| 5.6 | smallest setup; N = 1 | dim Err_s ≤ br(1 + P + 2chP) ≤ brP(2ch + 2) as 1 ≤ P; target ≤ 29·58·3364·2 = 3364²; N times it ≤ rP² exactly by the bound on b | holds | none |
| 5.7 | ranks r, t | memories rP², (r + t)P², tP²; y′ = 0 then y = 0 | holds | none |
| 6.1, 6.2 | t = 0; I = ∅ | g bijective; with I = ∅ every v would be approximable over {0}, where the five rules keep dimension 0 | holds | none |
| 6.4 / `exists_extractor` | d = 2 over 𝔽₄; k infinite | 4 ≤ `ENat.card k`; ⊤; the rank of a good code is unique as rmB > 0 for r > 0, so (dim) is well defined | holds | C01 on the Summary |
| 6.5 / `Extractor.near_of_siteInjective`, `Extractor.approx_of_copies` | φ = id; I = ∅ | near itself; E(A^∅) of dimension 0 is approximable with every error | holds | none |
| unit DeformationAndDerivedPatchingAlgebra §7.11 | k[ε]/(ε²); ℤ/9; ℤ; 𝔽₄ over 𝔽₂; n = 0; zero ring | 1 < 2, 3 < 4, 4 = 4; kernels of lengths 1, 1, 0; ∞ = 2·∞ with no basis; length 1 against dimension 2; 0 = 0 | holds | none |
| unit ZeroDimensionalIdeals §2.5 and its Lean | e = (2,2): (x, y), (x), (x − y), 0, A_e; e = (2,2,2); some e_i = 0; σ = ∅ | N = {0}, annihilator K·xy; N = {(0,0), (0,1)}, annihilator span{xy, x}; annihilator of (x − y) is span{x + y, xy}; whole box and A_e; ∅ and 0; maximal ideal of dimension 7; zero ring with N = ∅, both sides trivial; A_e = K | holds as typed | none |

## Not verifiable

- That `Suggested.lean` and the declaration appended to the `Suggested.lean` of ZeroDimensionalIdeals elaborate: no Lean is run in this pass. The file is unchanged since round 1 and was read against the pinned declarations it uses.
- The consumer note on TwistedBundlesAndHermitianPencilsPartV: that roadmap is a board package at the design stage; its design cites §§4.1–4.4 and 6.4 of this roadmap, as the note says, but the list is not fixed until its package exists.
- The folder JetCompression of the library and Assembly/TateSurface.lean, named by the filed text as the consumer: not opened.

## Source issues

- none

## For the human reviewers

- **Licence.** The structures and definitions of `Suggested.lean` (`Setup`, `Corner`, `Code`, `Code.Frames`, `Code.Agrees`, `Code.Iter`, `Extractor`) agree in names, fields and bodies with openai/math, `lean/OAI/AlgebraicGeometry/FunctionFieldBSD/RankTests/Codes.lean` (repository licence Apache-2.0; the file has no header).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "178ccc50788330e5e156d83cc86f933a8d398190", "job": "RT-RankTestsAndBlockApproximationPartII~2a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-l"} -->
