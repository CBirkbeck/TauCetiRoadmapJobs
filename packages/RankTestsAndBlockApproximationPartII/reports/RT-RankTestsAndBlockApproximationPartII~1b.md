<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43682#issuecomment-7988421093 -->
Red team round 1 pass b (claude) of 68c7fc7

Verdict: accepted

> [!WARNING]
> **Possibly out of scope.** Field: linear and commutative algebra, mathematics. Sources: OAI26lib (formal repository) and OAI26TCD (OpenAI Math Release preprint, 2026, not refereed), both read; decision 1 covers what that development carries. It carries extraction for infinite fields, common complements for infinite fields and staircases for bounded antitone cutoffs; the forms for #k ≥ 2d, #I < #K and every κ are this roadmap's, with routes from pinned Mathlib and no refereed source. No source author matches the pull request's author.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 20 passages compared with 2 sources (12 routes and definitions against the ten OAI26lib files, which carry almost no prose; 8 against OAI26TCD Section 11), none shared beyond formulas; largest share OAI26lib, 28 of 28 locator lines; contents compared with OAI26lib's ten modules: independent (Layer 1 draws on Frame.lean and Near.lean, Codes.lean is split over Layers 2 and 3, Extension.lean and Sum.lean over Layers 4 and 5; the order is forced by 3.2 ← 2.3, 4.2 ← 3.3, 5.2 ← 2.4, 5.7 ← 4.2 and 4.3, 6.4 ← 5.6 and 5.7).

**Research link:** the extraction theorem is the linear-algebra form of Section 11 (Proposition 11.3, Lemma 11.6) of OpenAI (2026), *The Tate conjecture for divisors in positive characteristic*, an unrefereed preprint; its formal library uses it for the compression of jets. Rests on the README Summary and on OAI26TCD pp. 52–56 as read.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Possibly out of scope: extraction for #k ≥ 2d, common complements for #I < #K and staircases for every κ are not in the formal development the maintainers' decision covers. No finding: every statement, Check and worked number I recomputed holds, the eleven Lean theorems say what the README says, all 28 library locator lines and the 8 manuscript locators resolve, every cited supplier section and pinned declaration exists and states what is used, and the filed text is carried without departure. Two small corrections and two format notes, none blocking.

## C01 — The Tau Ceti lemma on injective maps is not a case of 1.2 when its target is infinite-dimensional, so 1.2 is not yet "at the generality of its subject"

A reader of the ownership bullet on 1.2 (Scope and ownership, line 810) and of its contract entry (line 872) is told that `TauCeti.exists_linearEquiv_comp_eq_of_injective` is "its case of injective maps from a finite-dimensional space into one space". At the pin (`TauCeti/LinearAlgebra/FiniteDimensional/Extension.lean`) the variable block asks `[FiniteDimensional K U]` of the source only; the target `V` is arbitrary. 1.2 asks X and Y to be finite-dimensional, so for V infinite-dimensional the library statement does not follow from 1.2: the two overlap, neither contains the other. Mathlib's `Submodule.exists_linearEquiv_restrict_eq`, which the route of 1.2 uses, likewise asks only the subspace W to be finite-dimensional.

The smallest change is to the sentence: "overlaps 1.2: it is the case of injective maps and one target when that target is finite-dimensional, and it also allows an infinite-dimensional target". If the authors would rather keep the opening claim of Layer 1 ("each at the generality of its subject"), 1.2 could be stated with "X and Y isomorphic and α(Z) finite-dimensional"; the route is unchanged (the extension lemma is applied to α(Z) and e(β(Z))), the filed form with dim X = dim Y finite stays as its case beside it, and the Tau Ceti lemma then is a case. Tested on the instance: Z = U = K, X = Y = K^(ℕ), α = β the inclusion of e_0; the widened form applies, the present one does not.

## C02 — The two-map case of 1.1 is at the pin in map form too, and 1.1 names only the subspace form

An implementer of 1.1 who searches for its statement finds, in the same file as the cited `Submodule.exists_isCompl_isCompl_of_finrank_eq` (`TauCeti/LinearAlgebra/Submodule/CommonComplement.lean`), the theorem `LinearMap.exists_injective_comp_of_surjective`: two surjective maps f, g : V → W out of a finite-dimensional space are both injective along one map L : W → V, whose range is a common complement of the kernels. That is 1.1 for #I = 2 and one target in the form 1.1 itself uses (maps, not subspaces), over any division ring. Naming it beside the subspace form, in the paragraph after the route of 1.1 and in the Tau Ceti contract, tells the implementer which shape the family statement should specialise to.

## N01 — The Check "mB > 0 cannot be dropped" of 2.3 (line 195) says "for every r … not r"; at r = 0 the two agree. "For r ≥ 1" makes it exact.

## N02 — Two Checks use sections their `*Needs:*` lines do not list: the last Check of 3.1 uses the hull of 2.4, and the first Check of 3.4 uses goodness (3.2) and 2.4(b). Both are used by the Check only; say so, or list them.

## Supplier citations of the sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | GroebnerGeometry §1.2 | yes, on main (`### 1.2 Normal forms and the standard-monomial basis`) | yes: the standard-monomial basis `MonomialOrder.IsGroebnerBasis.basisQuotient`, for a Gröbner basis with unit leading coefficients | over a field every ideal qualifies through `MonomialOrder.isGroebnerBasis_self` |
| 2.3 | DeformationAndDerivedPatchingAlgebra Layer 7 | layer on main; the section used is the unit `additions/length-test-for-freeness.md`, id 7.11, next free after §7.10 | yes: bound, equality exactly for a basis, local form, algebra form with lengths read in ℕ ∪ {∞} | the line names the layer until the unit is on main (settled as C01 of the last repair; its reason holds) |
| 2.4 | ZeroDimensionalIdeals Layer 2 | layer on main; the section used is the unit `additions/monomial-ideals-of-truncated-polynomial-rings.md`, id 2.5, next free after §2.4 | yes: box basis, membership test by x^(e−1−a), dim F/𝔞F = ρ·#N(𝔞) on free modules | as above |
| 2.5 | DeformationAndDerivedPatchingAlgebra Layer 7 | as for 2.3 | yes: equality of lengths makes the dim V generators a basis | as above |
| 3.4 | RankTestsAndBlockApproximation §1.1 | yes, at the head of its open pull request (`### 1.1 Tuples, maps and short exact sequences`) | yes: tuples on an alphabet with op | |
| 3.5 | RankTestsAndBlockApproximation §§1.1–1.3 | yes (1.1, `### 1.2 Nearness`, `### 1.3 Approximability over a repertoire`) | yes: products, nearness, repertoires, approximability | |
| 5.4, 5.5, 5.7 | RankTestsAndBlockApproximation §1.1 | yes | yes: tuples, maps, isomorphisms, short exact sequences, finite products | |
| 5.6 | RankTestsAndBlockApproximation §1.2 | yes | yes: the definition of δ-nearness (isomorphism f, subspace S, dim t ≤ dim S + δ·dim t); δ ≥ 1 with S = 0 is its Check | |
| 6.1 | RankTestsAndBlockApproximation §§1.1 and 1.2 | yes | yes: isomorphic tuples are 0-near, composition adds errors | |
| 6.2 | RankTestsAndBlockApproximation §§1.1 and 1.3 | yes | yes: the splitting rule, descent from nonempty copies, passage to isomorphic tuples | |
| 6.4 | RankTestsAndBlockApproximation §§1.2 and 1.3 | yes | yes: the near rule with e′ ≥ e + δ | |
| 6.5 | RankTestsAndBlockApproximation §§1.2 and 1.3 | yes | yes: symmetry of nearness (a Prove item of §1.2), product, near and copies rules | |

The remark of 2.2 names DeformationAndDerivedPatchingAlgebra §7.5; on main that section says that lifted residue generators span across a nilpotent ideal with no finiteness hypothesis, as the remark reports. The consumer notes were checked too: DivisorClassesOnSurfacesOverFiniteFields has `### 8.2 Crosses, corners, frames and letters` and J7 in `### 8.4`; RankGapsOnThickCrossesPartII has §§15.2 and 15.3 with compressed families; the designs of TwistedBundlesAndHermitianPencilsPartIV and PartV cite the sections the notes list.

## Dependency and section checks

```
depcheck: 89 roadmaps, 373 edges, 0 problem(s)
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RankTestsAndBlockApproximation (pull request 7661 at 1531293)
sections: 0 finding(s) against bd89d79495fb (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD, CYCLE, UNRESOLVED or HELD line. The four consumers named in the README are later in the merge order or need none of its sections.

## The pass: declarations and targets, with the values computed

Lean context: every declaration carries its own binders (`{k : Type} [Field k]`, `{d : ℕ}`, `{q : Setup d}`); the elaborated signatures show no lost binder, and I compared the eleven theorems with the README by hand.

| statement (README; Lean) | instances tried | values on each side | result | change |
|---|---|---|---|---|
| 1.1; `exists_submodule_forall_bijective` | 𝔽₂², three lines; two lines; n = 0; I = ∅; K^(ℕ) with x_0 = 0, x_1 = 0 | #I = 3 > 2: every line is one of the three, no complement; #I = 2: third line works; n = 0 and I = ∅: U = 0, maps 0 → 0 bijective; U = K(e_0 + e_1) meets each W_i in 0 and U + W_i = X; `ENat.card K = ⊤` for K infinite | holds; hypothesis `card I < ENat.card K` is the Mathlib lemma's `s.card < ENat.card K` | none |
| 1.2 | Z = X = k, Y = k²; α = β = 0; u∘α for u = e⁻¹∘g | no isomorphism k → k²; any u works; e⁻¹(g(αz)) = e⁻¹(e(φ(αz))) = βz | holds | C01 on its comparison with Tau Ceti |
| 2.1 ring A_(m,B) | (2,2), (2,3), (0,B) | dims 4, 6; exponents up to (m,B) would give 12; i + j ≥ m + B − 1 forces i ≥ m or j ≥ B (else i + j ≤ m + B − 2); X⁰ = 1 in the ideal gives the zero ring | holds | none |
| 2.1 staircases | A_(2,2), κ = (1,0), (0,1) | tJ + xJ = 𝔪J; J + xtJ = J | holds | none |
| 2.2 | f(1) = 1; f(1) = x in A_(2,2) | syn bijective k⁴ → A; image span{x, xt} | holds | none |
| 2.3(a); `Corner.Size.synth_bijective` | m = 0; A_(m,B)^r; k⁴ with x = t = 0 | m = 0: dim J = 0, head 0 (≠ r for r ≥ 1); rmB ≤ mB·dim J/𝔪J ≤ rmB; k⁴ has head 4 > 1, excluded by the size | holds | N01 |
| 2.3(b) | A_(2,2), z_11 = 1 | syn = xt; monomial xt kills it, opposite monomial of (1,1) is 1 and does not | holds | none |
| 2.4(a); `hull`, `Corner.Size.stair_spec` | κ = (0,1), (1,0), 0, ≥ B in A_(2,2) | hull (0,0): quotient 0 against Σκ = 1; hull (1,0): quotient 1, test xt·v = 0; quotient 0; quotient rmB; box monomial x^i t^j outside I_κ iff j < min(B, min_(i′≤i) κ(i′)); j < hull ≤ B keeps `B - 1 - j` an honest difference | holds | none |
| 2.4(b); `Corner.Size.tail_spec` | n = 0, 1, m + 1 ≤ B | J, empty test; 𝔪J, r; t^n J, codimension r·m·n = r·min(n,m)·min(n,B); κ_n has hull min(n,B) on i < min(n,m) | holds | none |
| 2.5 | A_(4,4), P = 2; a = 0 or P = 0 | x^(2i+i′) t^(2j+j′) runs once through [4]×[4], 16 = 2·2·4; J = 0 and ab·dim V = 0 | holds | none |
| 3.1; `Setup`, `Setup.Allowed` | d = 2, c = 0, h = 1, L = 14, N = 1 | b = 2·29 = 58, P = 3364, m = 3364, B = 47096, s = 23548, ds = 47096 = B; c < 2ch + 2 ≤ b; d(s − j) > 6dP ≥ 12P ≥ c, so the ℕ-subtraction of `sum_le` is honest | holds | N02 |
| 3.2; `Code.Size`, `Layered`, `Good` | zero code; A_(m,B) at every site with S = 0; x = t = id on k^(mB) | good of rank 0; size (q,1) but 1 ∉ tJ at Y_0; laws fail (x^m = id), head 0 | holds | none |
| 3.3; `Code.ShortExact`, `Iter` | k[x,t]/(x^(2m), t^B) | x^m J ≅ J/x^m J ≅ A_(m,B), x^m ≠ 0 on J | holds | none |
| 3.4; `Code.Frames`, `Agrees` | S′ = 0; h = 1 | dim S_A ≤ 0 + r iff r ≥ dim S_A; op(i,0,0) = 0 | holds | N02 |
| 3.5; `Extractor` | I = ∅; n = 1 | zero code good of rank 0, dim E = 0·P²; `1 / q.N` is read in ℝ | holds | none |
| 4.1; `Code.Size.good_of_layered` | j = m; rank 0 | x^m = 0, u = 0; zero corners and sections | holds | none |
| 4.2; `Code.ShortExact.good` | A = 0; the corner of 3.3 | D ≅ E′; dim 2mB, head 1 ≤ 2, laws fail | holds; `D.Laws q` is in the signature | none |
| 4.3; `Code.Good.pi` | I = ∅; A × A | zero code, rank 0 = empty sum; corners of dimension 2rmB | holds | none |
| 4.4; `Code.Iter.good` | n = 1; A → A × A → A | rank 1·r; rank 2r, as 4.3 | holds | none |
| 5.1 | smallest setup, side H a = 0 and side V a = 1 at j = 0 | taper 58, credit 33640 and 33408; strips 40310 + 6728 = 47038 and 174 + 46864 = 47038; + 58 = 47096 = ds; credit ≥ 3dP − P ≥ P ≥ b; Σ taper = (P+1)b + b(b−1)/2 ≤ Pb + P since b(b+1)/2 ≤ b² | holds | none |
| 5.2 | smallest setup, r = 1 | r(2cm + Pb + P) per component, ×b gives rP² + br(P + 2cm) = 11316496 + 195112 = 11511608; in (d) the t-exponent exceeds (L + h − 1 − a − b′)P ≥ B | holds | none |
| 5.3 | d = 2 | side H: W_0, W_1 (2 sites); side V: Y_0, Y_1, W_0 (3 = 2d − 1 sites); #I < #k on both sides iff #k ≥ 2d | holds | none |
| 5.4 | smallest setup | dim J_(Y_i) = r·hP·LP = hL·rP²; 28 letters, dimension 11316496 | holds | none |
| 5.6 | smallest setup; N = 1 | dim Err_s ≤ br + br(P + 2cm) ≤ brP(2ch + 2); target ≤ 29·58·3364·2 = 3364² = rP²; N times it ≤ rP² iff (2ch+2)(1+dhL)N ≤ b; N = 1 gives 1-nearness with S = 0 | holds | none |
| 5.7 | ranks r, t | memories rP², (r+t)P², tP²; U^K of dimension (r+t)P² | holds | none |
| 6.1 | t = 0 in the sequence | g an isomorphism, (g, id) an isomorphism | holds | none |
| 6.2 | I empty | 0 would descend to every v; over the repertoire {0} all five rules keep dimension 0 | Check is sound | none |
| 6.4; `exists_extractor` | d = 2 | applies from 𝔽₄ on; rank of a good code is unique (sites exist as d ≥ 2, rmB > 0 unless r = 0), so (dim) is well defined for the chosen frame | holds | none |
| 6.5; `Extractor.near_of_siteInjective`, `Extractor.approx_of_copies` | I = ∅; φ = id | E(A^∅) has dimension 0 and is approximable with every error; `Tuple.pi fun _ => E.out A` is `(E.out A).copies I` by definition | holds; `[Nonempty I]` is in the signature | none |
| unit DeformationAndDerivedPatchingAlgebra §7.11 | k[ε]/(ε²); ℤ/9; ℤ; 𝔽₄ over 𝔽₂; zero ring | lengths 1 < 2, 3 < 4, 4 = 4; kernels of lengths 1, 1, 0; ∞ = 2·∞ with no basis; length 1 against dimension 2; 0 = 0 | holds | none |
| unit ZeroDimensionalIdeals §2.5 and its Lean | e = (2,2) with 𝔞 = (x,y), (x), (x − y); e = (2,2,2); σ = ∅ with S = ∅ and S = {0}; some e_i = 0 | N = {0}, ann K·xy; N = {(0,0),(0,1)}, ann span{xy, x}; ann(x − y) = span{x + y, xy}; kernel of xyz of dimension 7; 𝔞 = 0: N = {0}, opp = 1, ann = ⊤ = span{1}; 𝔞 = ⊤: N = ∅, ann = ⊥; zero ring, N = ∅ | holds as typed, natural subtraction `e i - 1 - a i` only read for a in the box | none |

Padding and headlines. The README's headlines are common complements (1.1), free corners (2.3(a), 2.4), goodness (4.1–4.4) and extraction (6.4); each is stated in `Suggested.lean` and the docstring says all are statable. The definitions kept are those the headlines need. The two consequences kept from 6.5 each need a lemma the file does not have (that a site-injective morphism gives agreement; symmetry of nearness), so neither follows in one step; nothing else is a boundary case, a Check or a restated definition.

## Verified sound

- Declarations read: 54 of `Suggested.lean` (11 theorems with `sorry`, no sorry'd data, no `set_option`, no `lemma`) and the one declaration of the ZeroDimensionalIdeals unit. Targets read: 28 sections and 2 supplier units, every line.
- The restated `Tuple`, `Tuple.pi`, `Tuple.prod`, `Tuple.copies`, `Tuple.Near`, `Tuple.ShortExact`, `Repertoire` and `Approx` agree body for body with the `Suggested.lean` of RankTestsAndBlockApproximation at the head of its open pull request, under another namespace.
- Locators verified: all 28 `Locator:` lines against the ten library files (every declaration name found in the file named; the hypotheses of `simultaneous`, `gauge`, `Full.stair`, `Full.tail`, `Good.frame`, `Desc`, `extract`, `Extractor`, `Extraction` and the definitions of Taper.lean compared with the README), and the 8 manuscript locators (Section 11 on printed pp. 52–56; Definition 11.1 and Lemma 11.2 p. 53; Proposition 11.3 p. 54; Definitions 11.4–11.5 and Lemma 11.6 p. 55; the seven rows of the comparison table).
- Checks tested: 65 in the README and 15 in the units, all recomputed; none false, and those that test nothing are already labelled boundary cases.
- Pinned declarations: 31 Mathlib names and 5 Tau Ceti names opened at the pins with the hypotheses the routes need (`Submodule.iUnion_ssubset_of_forall_ne_top_of_card_lt` with `s.card < ENat.card K`; `Submodule.exists_linearEquiv_restrict_eq` with only W finite-dimensional; `IsLocalRing.length_restrictScalars`; `IsLocalRing.map_mkQ_eq_top` with `Module.Finite`; `MonomialOrder.IsGroebnerBasis.basisQuotient` with unit leading coefficients). `Mathlib.Basic.Real.Basic` exists at the pin.
- Sibling citations checked: 12 rows above, plus the four consumer notes and the three roadmaps named under "nearby words".
- Supplier units: each sits after the last unit of its layer on main (§7.10, §2.4) under the next free id, in the layer's form, with no record line and no gap; neither statement is in the supplier, in Mathlib (`Mathlib/RingTheory/Length.lean` has no freeness criterion) or in Tau Ceti (`TauCeti/RingTheory/Length/`, `TauCeti/RingTheory/MvPolynomial/`), and a search of the roadmaps on main for a length criterion of freeness found none.
- Policy: `git diff --stat origin/main...HEAD` shows only the package folder; no pull-request number, machine path, source line number or process narrative in the README, the Lean file or the units.
- Ownership against the open pull requests listed for this pass was checked for common complements, the length criterion and the monomial ideals; no second owner.
- Filed text: 14 sections compared; departures: none. (§3's "1 ≤ b" is carried as "2 ≤ b", which implies it; §2(d), §2(e), §6(b)(v) and §10(a) are kept as the named cases of the wider statements; the addition filed "beside §7.5" stands at the end of that layer as §7.11 and the one filed "beside §2.1" as §2.5; DivisorClassesOnSurfacesOverFiniteFields §7 of the filed text is §§8.2 and 8.4 at that roadmap's head.)

## Not verifiable

- That `Suggested.lean` and the appended ZeroDimensionalIdeals declaration elaborate: no Lean build is run in this pass; I rely on the elaborated signatures supplied and on reading.
- That the exact ids on the three `*Needs:*` lines fail the section check before the units are on main: taken from the last repair's recorded output, not rerun.
- The consumer folder JetCompression of the library and Assembly/TateSurface.lean: located by the filed text only, not opened.

## Source issues

- none

Source independence: 20 passages compared with 2 sources (12 routes and definitions against the ten OAI26lib files, which carry almost no prose; 8 against OAI26TCD Section 11), none shared beyond formulas; largest share OAI26lib, 28 of 28 locator lines; contents compared with OAI26lib's ten modules: independent (Layer 1 draws on Frame.lean and Near.lean, Codes.lean is split over Layers 2 and 3, Extension.lean and Sum.lean over Layers 4 and 5; the order is forced by 3.2 ← 2.3, 4.2 ← 3.3, 5.2 ← 2.4, 5.7 ← 4.2 and 4.3, 6.4 ← 5.6 and 5.7).

Research link: the extraction theorem is the linear-algebra form of Section 11 (Proposition 11.3, Lemma 11.6) of OpenAI (2026), *The Tate conjecture for divisors in positive characteristic*, an unrefereed preprint; its formal library uses it for the compression of jets. Rests on the README Summary and on OAI26TCD pp. 52–56 as read.

Scope: POSSIBLY OUT OF SCOPE — Field: linear and commutative algebra, mathematics. Sources: OAI26lib (formal repository) and OAI26TCD (OpenAI Math Release preprint, 2026, not refereed), both read; decision 1 covers what that development carries. It carries extraction for infinite fields, common complements for infinite fields and staircases for bounded antitone cutoffs; the forms for #k ≥ 2d, #I < #K and every κ are this roadmap's, with routes from pinned Mathlib and no refereed source. No source author matches the pull request's author.

## For the human reviewers

- Scope: 5.3 and 6.4 are stated for #k ≥ 2d, 1.1 for #I < #K, 2.4 for every κ and n; OAI26lib (Frame.lean, Proof.lean, Corner.lean) has the infinite-field and bounded antitone cases. Whether decision 1 covers these wider forms is yours.
- Licence: the structures of `Suggested.lean` (`Setup`, `Corner`, `Code`, `Frames`, `Agrees`, `Iter`, `Extractor`) agree in names, fields and bodies with openai/math, lean/OAI/AlgebraicGeometry/FunctionFieldBSD/RankTests/Codes.lean, which has no licence header; the repository is recorded as Apache-2.0.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "68c7fc7480577c93f7340cdf68943dda9093f06f", "job": "RT-RankTestsAndBlockApproximationPartII~1b", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-l"} -->
