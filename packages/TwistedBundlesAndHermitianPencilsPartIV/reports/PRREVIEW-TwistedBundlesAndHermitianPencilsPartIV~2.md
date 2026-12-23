# Review of TwistedBundlesAndHermitianPencilsPartIV (pull request #8224 at 0205b7e)
**Verdict:** needs changes

**Summary.** Changes are needed, for one finding: every citation of RankTestsAndBlockApproximationPartII on the *Needs:* lines and in the Dependencies paragraphs is written without a section sign, and the repository's reader then loses those supplier edges (all 31 at this head, one of them even with that roadmap in the tree). The mathematics holds: the 15 sampled targets match the formal library at commit 25d68c0, the five sections added to four suppliers are correct, and every Check and worked number I recomputed agrees. There are seven small corrections and one format note. Left for a human: when to merge, since RankTestsAndBlockApproximationPartII has no pull request yet.

## R01 (P2) — The citations of RankTestsAndBlockApproximationPartII on the *Needs:* lines carry no section sign, so the tools do not see that supplier

The project schedules work and builds the merge order from the *Needs:* lines. Seventeen of them (4.1, 4.2, 5.1, 5.2, 5.3, 6.1, 6.2, 6.3, 8.2, 8.3, 9.1, 9.4, 10.1, 10.3, 10.4, 11.1 and 12.2; for example line 788, "RankTestsAndBlockApproximationPartII 3.1, RankTestsAndBlockApproximationPartII 3.2 and …") and the Dependencies paragraphs of Layers 2, 3 and 4 (lines 1047–1061, 1473–1482, 1778–1790) cite that roadmap by a bare number, while the prose of the same README writes "RankTestsAndBlockApproximationPartII §3.2" (20 places). The codes, goodness, extractors and the extraction statement that the compression statement is derived from all come through these 31 citations.

I ran the content repository's reader (`.github/scripts/gen_goals.py`, the stated graph) on three copies. At this head, where that roadmap is neither on main nor in an open pull request: none of the 31 ids is read as a need and none is reported as unresolved (section 4.1 has no stated need at all), whereas a signed citation of an absent roadmap, such as "RankGapsOnThickCrosses §2.1", is read and reported. With the supplier's README added to the tree: 30 are read and one is still lost, 5.3 → §2.1, whose number falls on the line after the roadmap's name (lines 956–957); this roadmap has a section 2.1 of its own. With "§" written before each number: all 31 are read, in both forms of line break. So today the dependency on RankTestsAndBlockApproximationPartII is invisible to the dependency check, the section check and the merge-order text of the description (C01), and after that roadmap merges one edge stays lost.

The repair is the sign: `RankTestsAndBlockApproximationPartII §§3.1, 3.2 and 3.3` on line 788, `RankTestsAndBlockApproximationPartII §§2.1, 3.2 and 4.1` on lines 956–957, and likewise on the other fifteen lines and in the three Dependencies paragraphs. The section check will then name that roadmap as a supplier that is not yet available, which is the true state.

## C01 — The description says every roadmap outside the merge order is a consumer, but RankTestsAndBlockApproximationPartII is a supplier with no pull request

The description's sentence "Roadmaps on main are cited by name; everything else named in the README is a consumer, not a prerequisite" is contradicted by Conventions (v) (lines 132–145) and by the seventeen *Needs:* lines of R01: that roadmap supplies setups, codes, goodness, extractors and the extraction statement, is not on main, and is not among the pull requests the description lists as merging first. A reader concludes that this pull request can merge once the listed ones do. Text that would be right: "It also depends on RankTestsAndBlockApproximationPartII (corners, setups, codes, goodness, extractors and the extraction statement), which has no pull request yet and must merge first."

## C02 — Two of the ids this pull request adds to suppliers are also added by pull requests that merge earlier

HeightsRationalPointsAndObstructions §2.30 is also added by #7685, and SchemeAndStackFoundations §2.26 by #7673, #7685, #7710 and #8015 (at #7685's head §2.26 is "Étale direct images along integral morphisms"). The second to merge renumbers its addition and its citations; all of those precede this pull request in the stated merge order, so the renumbering falls here: the citations of §2.30 and §2.26 in 0.5, 1.1, 5.3, 7.5, 8.3, the Dependencies paragraphs, Downstream consumers, Scope and ownership and the supplier contracts.

## C03 — Scope and ownership attributes a K-theory step to the formal library, whose files use a convolution argument

Line 1889 describes the library's own route to 7.2 with the step "has a free positive direct sum, through K-theory (the content of HeightsRationalPointsAndObstructions §2.6b)". GabberTheorem/Power.lean builds cyclic families from the tensor powers of a bundle whose n-th power is free, and GabberTheorem/Convolution.lean works with flows on their convolution (the module docstrings of both files); neither names K-theory. Suggested: "…has a free positive direct sum, by a convolution argument on cyclic families of tensor powers (HeightsRationalPointsAndObstructions §2.6b proves the same through K-theory)…".

## C04 — The second Check of 7.2 applies V to a twisted bundle that is not neutral

Lines 1110–1111 say r = 2 works, "the quaternion algebra being split by ℂ with V(A) of rank 2". The bundle A there has charge g ≠ 1, and Conventions (iv), line 121, says "no module is attached to a twisted bundle that is not neutral"; RankGapsOnThickCrosses §2.3 defines neutral as charge 1. What has rank 2 is the weight-one twisted sheaf of A on 𝒢_g (0.5(ii)): "with a twisted sheaf of rank 2 on 𝒢_g (0.5(ii))" agrees with the Conventions.

## C05 — Two sentences of the description do not match the head

The summary block says the family is "compressed of degree A". The README proves compression through modules (10.4) on every panel, and compression of degree A in the sense of RankGapsOnThickCrossesPartII only when U.X is smooth (12.1, 10.5): "compressed through modules of degree A, and of degree A in the sense of RankGapsOnThickCrossesPartII when U.X is smooth" would be right. And "the Lean states only real-bodied definitions and theorems statable against the pinned Mathlib and Tau Ceti" with "succeeds with `sorry` as the only warning" describes a file with declarations; `Suggested.lean` declares nothing and elaborates with no warning. Better: "`Suggested.lean` declares nothing: no headline is statable at the pins, and its docstring says which carriers each lacks."

## C06 — The Check "Finite type is a hypothesis" of 0.4 shows no failure of the conclusion

Lines 321–323 observe that the affine line with infinitely many origins is not quasi-compact, hence outside 0.4 and 0.7. That is true, but it does not show that the conclusion can fail without finite type, so it cannot tell the hypothesis from a superfluous one. Either retitle it ("Outside the scope of 0.4 and 0.7") or replace it with an instance where the statement fails.

## C07 — 9.2 inherits from 9.1 hypotheses that neither its statement nor its route uses

"In the situation of 9.1" (line 1366) brings in k algebraically closed, V supporting (q, 3), the push laws and Extract(k). The route uses only sampling (2.3), the slice isomorphism of 8.1 and calmness, its *Needs:* line lists only §§2.3 and 8.1, and the formal library's form (JetCompression/Synthesis.lean, `covered`) assumes a field of prime characteristic, the charge, g^n = 1, calmness, r ≥ 1 and sampling, nothing else. Stating 9.2 with the dilated family, the evaluation and the calm G alone would match both.

## N01 — Several citations name a layer and a description where a section id exists

"SchemeAndStackFoundations Layer 0 (its section on Frobenius on line bundles, thickenings and fibres)" and "Layer 2 (its section on Godement cochains on the small étale site)" are §0.34 and §2.27 at the head of the pull request that adds RankGapsOnThickCrosses; the added PurityForFlatCohomology §7.16 cites "HeightsRationalPointsAndObstructions Layer 2 (its section on twisted modules on 𝔾_m-banded gerbes)", which is the §2.30 added here. Citing the ids would let the tools schedule against the section, not the whole layer.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 0.1 carried classes (sampled, headline) | n = 1; Spec K, K separably closed; ℙ¹, n ≥ 3 | n = 1: cochains 0, only g = 1 carries. ℙ¹: class of curv S is −1, carried class +1 = c₁^ζ(O(1)); with ζ(c) = g it is −1 | holds | none |
| 0.2 | Spec ℝ, n = 2; ℙ¹ | H²(ℝ, ℤ/2) = ℤ/2 injects into Br(ℝ): the quaternion g is no curvature. ℙ¹: curv S is a curvature carrying c₁ ≠ 0, so (b) needs T^n = 1 | holds | none |
| 0.3 pair classes (sampled, headline) | Z = ∅; Z = X; h with image in Z | Z = ∅: whole complex. Z = X: j_! of the empty sheaf is 0, only g = 1. Library: boundary gives f^*g = 1, of_zero gives T^n = 1, f^*T = 1 | holds | none |
| 0.5 (sampled) | g = 1; Spec k ⊔ Spec k; n-th power | 𝒢_1 has the global object 1. Ranks 1 and 2 on the two points: no single index set. T ↦ T^n lands in 𝒢_1, so n·class = 0 | holds; no formal counterpart, as stated | none |
| 1.1 | D_1; order 0; conic panel d = 4 | a = b = 0 forces M = 0. χ(O_D) = 1 ≤ 1·1·4, and 1 > 0·1·4: fit for c = 1, not c = 0 | holds | none |
| 1.2 (sampled) | O_(D_2) on ℙ² | Hom(O_D, O_D(−1)) = H⁰(ℙ¹, O(−1)) = 0, so no sub O_D. Library IterExt: constructors one and add; Hits: bijective at the marks | holds | none |
| 2.1 (sampled) | z = 0; r = 0 | Library: 0 < a, 0 < b, size ≤ limit, b·a ≤ limit, models tame (c, b·a); Covers: proxy tame (c, a), e copies hit a copies, IterExt b | holds | none |
| 2.4 (sampled) | empty family; n = 1 | a = b = 1, z = 0 are templates, as (j + m)^A ≥ 1. Library: algebraically closed, path smooth of relative dimension 2, X and D smooth, L trivial on D, 3 ≤ c | holds | none |
| 4.1 (sampled) | Spec k[x, t]/(x^m), all sites at the origin | corner k[x, t]/(x^m, t^B) of dimension m·B; sections infinite-dimensional. Library corner: M/t^B·M, laws from x^m = 0 | holds | none |
| 4.2 | k[t]_(t), 0 → tO → O → k → 0; Spec k[ε]/(ε²) → Spec k | dimensions B, B, 1 and t^B ↦ 0: not injective. Stalk map k → k[ε]/(ε²): corner dimensions 1 and 2 | holds | none |
| 4.3 (sampled) | a mark of side Y; m = 2, B = 3 | z = y + w and y = 0 give w/z = 1, a unit: corner 0. Axis y: basis 1, y, y², x, xy, xy², dimension 6 | holds | none |
| 5.2 | conic panel, d = 4, χ(O_D) = 1 | margin 2; cost(3) = 14, cost(−5) = 2. Σl ≤ (s − j − c)d − margin < χ(O_D) + (s − j − c)d ≤ h⁰; χ(M) ≤ c·r·d ≤ r·q.c | holds | none |
| 5.3 codes of good modules (sampled, headline) | M = 0; m = 2, B = 3, r = 1 | zero code good of rank 0. Corner basis 1, t, t², x, xt, xt²: 6, not 12. Library Good.code under Extraction: Good and Supports give Suitable and Good of rank r | holds | none |
| 6.3 | the five steps; ranks | 1/N near, +1 descent, +1 copies, +1 site-injective, +1 descent from a ≥ 1 copies: 5/N. Ranks r·(j·a) = a·(j·r) | holds | none |
| 7.2 (sampled) | Spec ℝ; reduced X of characteristic p | Library: noetherian, finite Krull dimension, ample, finite family, each g_i^n = 1 ⇒ r > 0 and bundles of index [r]. Quaternions: r even. (g^m − 1)^(p^e) = 0 forces g^m = 1 | holds; Check misapplies V | C04 |
| 7.4 | n = 1; n = 5, u = 2 | α = 0, g = 1, one carrier. (z∘u)(u⁻¹c) = z(c): class u⁻¹x = 3x, as 2·3 ≡ 1 mod 5. Lattice clause at i·w_s gives the digits of admissibility | holds | none |
| 7.5 common rank (headline) | empty family; class not torsion; X not connected | r = 1. Determinant gives r·[g] = 0. Degrees constant on finitely many open-closed pieces (X quasi-compact); copies give one rank | holds | none |
| 8.2 | κ = 0, ε = 1, deg Δ = 0 | padding 2, short 2, degree 0 − 2 + 1 = −1; with + 1: short 1, degree 0. long = short·(m(ds + q.c) + 1) ≥ short·m(ds + q.c) | holds | none |
| 8.3 (sampled) | r = 0; the library's forms | padding (m + B + m)κ + 2; agreement at rank long·r; error v + 1/N + 1/N. r = 0: bound 0 ≤ 0 | holds | none |
| 8.4 (sampled) | general travel | degree (m + B)deg Δ − short + 1 < −m·deg Δ iff (2m + B)deg Δ + 1 < ε·padding; true as deg Δ ≤ κε and 1 < 2ε. (positive) needs 0 < m < s: m = hP < (h + 6)P | holds | none |
| 9.2 (sampled) | the library's form | charge g, g^n = 1, calm, r > 0, sampling of the fibre pullback ⇒ for large e with p^e ≡ 1: covers with multiplicity r·p^(3e). No support, push-law or extraction hypothesis | holds; unused hypotheses | C07 |
| 9.5 | J = m = A = P = 1 | a = 2; ceiling 2·(1·2·1) = 4 = λ(jλP²) at λ = 2, j = 1 | holds | none |
| 10.1 | 𝔽₄, σ Frobenius; P = 1 | read(ωv) = ω²·read(v) ≠ ω·read(v). Quotient M → M/t^l·M is a channel (id, l, 1) with kernel t^l·M | holds | none |
| 10.4, 10.5 | k = K(s), characteristic 2; k perfect | rank 8r against index size 4r: no E, hit vacuous. Perfect and π smooth: ρ_e = p^(2e), the same bundles E on both sides | holds | none |
| 11.1 (sampled) | d = 2, c = 0, h = 1, l = 14, N = 1 | target 2·29·9 = 522. p = 2: ⌊log⌋ = 9, b = 1024 (512 < 522 fails). p = 3: ⌊log⌋ = 5, b = 729, P = 531441 | holds | none |
| 12.1 compression (sampled, headline) | n = 1; the library's class | Library: 0 < n, coprime to p, sufficient, z on Spec k, α curve-zero ⇒ g with pair class c_D·α, 0 < r, charges g^i, compressed of degree A | holds | none |
| 12.2 (headline) | budget; dependence of A | 5 + 2 + 1 + 1 = 9 steps of 1/(9N) = 1/N. A from the bound for (overhead(D, c), A₀): before n and the packet | holds | none |
| *Needs:* lines citing RankTestsAndBlockApproximationPartII | reader at this head; with the supplier's README added; with § added | 31 ids on 17 lines: 0 read and 0 reported; 30 read, 5.3 → §2.1 lost; 31 read | supplier edges lost | R01 |
| SchemeAndStackFoundations §2.26 (addition) | ℙ², D a line, n = 2; n = 1 | layers O_D, O_D(−1). Pushforward of O_D: kernel of x is everything, x·M = 0. n = 1: both conditions hold for every M | holds | none |
| SchemeAndStackFoundations §3.9 (addition) | ℙ¹; two lines; u = 0; l = 2 | χ(O(n)) = 1 + n. O_(L₁): 1 + n against 1 + 2n. u = 0: quotient infinite-dimensional. h⁰ = 2 is not > 2 | holds | none |
| HeightsRationalPointsAndObstructions §2.30 (addition) | ℙ¹, E = O ⊕ O(2); ⊕O on Spec k[t] | h⁰(End E) = 1 + 1 + 3 + 0 = 5 against 4. (t^(−i))_i ∉ (∏ k[t])[1/t] | holds | none |
| PurityForFlatCohomology §7.16 (addition) | Spec ℝ; m = 0; class not torsion | R = {2, 4, …}; r = 1; class of End(E) killed by r | holds | none |
| EtaleCohomologyFoundations §F.9 (addition) | Z = ∅; Z = X; 𝔾_m at a point of a curve | absolute classification; j_!j^*A = 0, so H² = 0; stalk of i⁻¹𝔾_m is the units of the strict henselisation | holds | none |
| Scope: the library's common-rank route | GabberTheorem/Power.lean, Convolution.lean | cyclic families of tensor powers; flows on convolution; K-theory not named | text wrong | C03 |
| 0.4, Check | line with infinitely many origins | not quasi-compact: outside 0.4 and 0.7; no failure of the conclusion exhibited | tests nothing | C06 |
| description | Suggested.lean; where the supplier lives | no declaration, elaboration silent; RankTestsAndBlockApproximationPartII is a board package only | text wrong | C01, C05 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | RankGapsOnThickCrosses §§2.1, 2.2 and 2.7 | yes (open head) | yes | §1.2 read whole; §§2.2, 2.3, 2.7, 2.8 at the clauses used |
| 0.1 | SchemeAndStackFoundations Layer 2 (its section on Godement cochains on the small étale site) | yes (main, this pull request's additions, RankGapsOnThickCrosses's head) | yes | §§2.26, 3.9 read whole; Layer 0 and 2 sections are §§0.34, 2.27 at RankGapsOnThickCrosses's head; others by heading |
| 0.1 | TwistedBundlesAndHermitianPencils Conventions (iii) | yes (open head) | yes | Conventions (iii), §§3.1, 4.3, 4.4 read; §1.1 by heading |
| 0.2 | RankGapsOnThickCrosses §§2.1, 2.2 and 2.7 | yes (open head) | yes | §1.2 read whole; §§2.2, 2.3, 2.7, 2.8 at the clauses used |
| 0.2 | TwistedBundlesAndHermitianPencils §1.1 | yes (open head) | yes | Conventions (iii), §§3.1, 4.3, 4.4 read; §1.1 by heading |
| 0.3 | TwistedBundlesAndHermitianPencils §4.3 | yes (open head) | yes | Conventions (iii), §§3.1, 4.3, 4.4 read; §1.1 by heading |
| 0.3 | EtaleCohomologyFoundations §0.7 | yes (main and this pull request's addition) | yes | §F.9 read whole; §§0.7, F.0.4 by heading and subject |
| 0.3 | RankGapsOnThickCrosses §2.2 | yes (open head) | yes | §1.2 read whole; §§2.2, 2.3, 2.7, 2.8 at the clauses used |
| 0.4 | RankGapsOnThickCrosses §2.2 | yes (open head) | yes | §1.2 read whole; §§2.2, 2.3, 2.7, 2.8 at the clauses used |
| 0.5 | RankGapsOnThickCrosses §§2.1, 2.2, 2.3 and 2.7 | yes (open head) | yes | §1.2 read whole; §§2.2, 2.3, 2.7, 2.8 at the clauses used |
| 0.5 | AlgebraicModuliForArithmeticGeometry §§4.1, 4.2, 4.3 and 4.20 | yes (main) | yes | by heading and subject |
| 0.5 | HeightsRationalPointsAndObstructions §§2.6a and 2.30 | yes (main and this pull request's addition) | yes | §2.30 read whole; §2.6a by heading |
| 0.5 | SchemeAndStackFoundations §2.11 | yes (main, this pull request's additions, RankGapsOnThickCrosses's head) | yes | §§2.26, 3.9 read whole; Layer 0 and 2 sections are §§0.34, 2.27 at RankGapsOnThickCrosses's head; others by heading |
| 0.6 | RankGapsOnThickCrosses §2.7 | yes (open head) | yes | §1.2 read whole; §§2.2, 2.3, 2.7, 2.8 at the clauses used |
| 0.6 | AlgebraicModuliForArithmeticGeometry §4.20 | yes (main) | yes | by heading and subject |
| 0.6 | EtaleCohomologyFoundations §§F.0.4 and F.9 | yes (main and this pull request's addition) | yes | §F.9 read whole; §§0.7, F.0.4 by heading and subject |
| 0.7 | RankGapsOnThickCrosses §§2.2 and 2.7 | yes (open head) | yes | §1.2 read whole; §§2.2, 2.3, 2.7, 2.8 at the clauses used |
| 0.7 | TwistedBundlesAndHermitianPencils §3.1 | yes (open head) | yes | Conventions (iii), §§3.1, 4.3, 4.4 read; §1.1 by heading |
| 1.1 | RankGapsOnThickCrosses §§1.1 and 1.2 | yes (open head) | yes | §1.2 read whole; §§2.2, 2.3, 2.7, 2.8 at the clauses used |
| 1.1 | SchemeAndStackFoundations §2.26 | yes (main, this pull request's additions, RankGapsOnThickCrosses's head) | yes | §§2.26, 3.9 read whole; Layer 0 and 2 sections are §§0.34, 2.27 at RankGapsOnThickCrosses's head; others by heading |
| 1.2 | TwistedBundlesAndHermitianPencilsPartIII §20.1 | yes (open head) | yes | §§24.1, 24.2 read whole; §§20.2–20.4 at the clauses used; §20.1 by heading |
| 2.1 | TwistedBundlesAndHermitianPencilsPartIII §20.1 | yes (open head) | yes | §§24.1, 24.2 read whole; §§20.2–20.4 at the clauses used; §20.1 by heading |
| 2.2 | RankGapsOnThickCrosses §§1.1, 2.2 and 2.3 | yes (open head) | yes | §1.2 read whole; §§2.2, 2.3, 2.7, 2.8 at the clauses used |
| 2.3 | RankGapsOnThickCrosses §§2.3 and 2.8 | yes (open head) | yes | §1.2 read whole; §§2.2, 2.3, 2.7, 2.8 at the clauses used |
| 2.3 | SchemeAndStackFoundations §0.29, Layer 0 (its section on Frobenius on line bundles, thickenings and fibres) | yes (main, this pull request's additions, RankGapsOnThickCrosses's head) | yes | §§2.26, 3.9 read whole; Layer 0 and 2 sections are §§0.34, 2.27 at RankGapsOnThickCrosses's head; others by heading |
| 2.3 | TwistedBundlesAndHermitianPencilsPartIII §20.1 | yes (open head) | yes | §§24.1, 24.2 read whole; §§20.2–20.4 at the clauses used; §20.1 by heading |
| 2.4 | RankGapsOnThickCrosses §1.2 | yes (open head) | yes | §1.2 read whole; §§2.2, 2.3, 2.7, 2.8 at the clauses used |
| 2.4 | TwistedBundlesAndHermitianPencilsPartII Conventions (i) | yes (open head) | yes | Conventions (i) read |
| 2.4 | TwistedBundlesAndHermitianPencilsPartIII §20.1 | yes (open head) | yes | §§24.1, 24.2 read whole; §§20.2–20.4 at the clauses used; §20.1 by heading |
| 3.1 | RankGapsOnThickCrosses §1.2 | yes (open head) | yes | §1.2 read whole; §§2.2, 2.3, 2.7, 2.8 at the clauses used |
| 3.1 | TwistedBundlesAndHermitianPencilsPartIII §20.1 | yes (open head) | yes | §§24.1, 24.2 read whole; §§20.2–20.4 at the clauses used; §20.1 by heading |
| 3.1 | SchemeAndStackFoundations §0.29, Layer 0 (its section on Frobenius on line bundles, thickenings and fibres) | yes (main, this pull request's additions, RankGapsOnThickCrosses's head) | yes | §§2.26, 3.9 read whole; Layer 0 and 2 sections are §§0.34, 2.27 at RankGapsOnThickCrosses's head; others by heading |
| 3.2 | RankGapsOnThickCrosses §1.1 | yes (open head) | yes | §1.2 read whole; §§2.2, 2.3, 2.7, 2.8 at the clauses used |
| 3.2 | TwistedBundlesAndHermitianPencilsPartIII §20.2 | yes (open head) | yes | §§24.1, 24.2 read whole; §§20.2–20.4 at the clauses used; §20.1 by heading |
| 3.2 | SchemeAndStackFoundations §3.3, Layer 0 (its section on Frobenius on line bundles, thickenings and fibres) | yes (main, this pull request's additions, RankGapsOnThickCrosses's head) | yes | §§2.26, 3.9 read whole; Layer 0 and 2 sections are §§0.34, 2.27 at RankGapsOnThickCrosses's head; others by heading |
| 4.1 | RankTestsAndBlockApproximationPartII 3.1, 3.2, 3.3 | yes (board package; no pull request) | yes | unsigned (R01); §§3.1, 3.2, 3.5, 6.4, 6.5 read whole, the rest by heading |
| 4.2 | RankTestsAndBlockApproximationPartII 2.1, 3.2, 3.3 | yes (board package; no pull request) | yes | unsigned (R01); §§3.1, 3.2, 3.5, 6.4, 6.5 read whole, the rest by heading |
| 4.2 | SchemeAndStackFoundations §§0.4 and 2.6 | yes (main, this pull request's additions, RankGapsOnThickCrosses's head) | yes | §§2.26, 3.9 read whole; Layer 0 and 2 sections are §§0.34, 2.27 at RankGapsOnThickCrosses's head; others by heading |
| 4.3 | RankGapsOnThickCrosses §§1.1 and 1.2 | yes (open head) | yes | §1.2 read whole; §§2.2, 2.3, 2.7, 2.8 at the clauses used |
| 4.3 | TwistedBundlesAndHermitianPencilsPartIII §20.1 | yes (open head) | yes | §§24.1, 24.2 read whole; §§20.2–20.4 at the clauses used; §20.1 by heading |
| 5.1 | RankTestsAndBlockApproximationPartII 3.1 | yes (board package; no pull request) | yes | unsigned (R01); §§3.1, 3.2, 3.5, 6.4, 6.5 read whole, the rest by heading |
| 5.2 | RankGapsOnThickCrosses §1.2 | yes (open head) | yes | §1.2 read whole; §§2.2, 2.3, 2.7, 2.8 at the clauses used |
| 5.2 | RankTestsAndBlockApproximationPartII 3.1 | yes (board package; no pull request) | yes | unsigned (R01); §§3.1, 3.2, 3.5, 6.4, 6.5 read whole, the rest by heading |
| 5.2 | SchemeAndStackFoundations §§2.6, 3.3 and 3.9 | yes (main, this pull request's additions, RankGapsOnThickCrosses's head) | yes | §§2.26, 3.9 read whole; Layer 0 and 2 sections are §§0.34, 2.27 at RankGapsOnThickCrosses's head; others by heading |
| 5.3 | RankGapsOnThickCrosses §1.2 | yes (open head) | yes | §1.2 read whole; §§2.2, 2.3, 2.7, 2.8 at the clauses used |
| 5.3 | RankTestsAndBlockApproximationPartII 2.1, 3.2, 4.1 | yes (board package; no pull request) | yes | unsigned (R01); §§3.1, 3.2, 3.5, 6.4, 6.5 read whole, the rest by heading |
| 5.3 | WeightedBlowUps §6.2 | yes (main) | yes | §6.2 read at the clause on monomial ideals |
| 5.3 | SchemeAndStackFoundations §§2.6 and 2.26 | yes (main, this pull request's additions, RankGapsOnThickCrosses's head) | yes | §§2.26, 3.9 read whole; Layer 0 and 2 sections are §§0.34, 2.27 at RankGapsOnThickCrosses's head; others by heading |
| 6.1 | RankTestsAndBlockApproximationPartII 3.2 | yes (board package; no pull request) | yes | unsigned (R01); §§3.1, 3.2, 3.5, 6.4, 6.5 read whole, the rest by heading |
| 6.2 | RankTestsAndBlockApproximationPartII 4.4 | yes (board package; no pull request) | yes | unsigned (R01); §§3.1, 3.2, 3.5, 6.4, 6.5 read whole, the rest by heading |
| 6.3 | RankTestsAndBlockApproximationPartII 3.3, 3.5, 4.3, 4.4, 6.5 | yes (board package; no pull request) | yes | unsigned (R01); §§3.1, 3.2, 3.5, 6.4, 6.5 read whole, the rest by heading |
| 6.3 | RankTestsAndBlockApproximation §§1.1, 1.2 and 1.3 | yes (open head) | yes | by heading and subject |
| 7.1 | RankGapsOnThickCrosses §§2.3 and 2.8 | yes (open head) | yes | §1.2 read whole; §§2.2, 2.3, 2.7, 2.8 at the clauses used |
| 7.1 | SchemeAndStackFoundations §0.29, Layer 0 (its section on Frobenius on line bundles, thickenings and fibres) | yes (main, this pull request's additions, RankGapsOnThickCrosses's head) | yes | §§2.26, 3.9 read whole; Layer 0 and 2 sections are §§0.34, 2.27 at RankGapsOnThickCrosses's head; others by heading |
| 7.3 | TwistedBundlesAndHermitianPencilsPartIII §§20.2, 20.4 and 24.1 | yes (open head) | yes | §§24.1, 24.2 read whole; §§20.2–20.4 at the clauses used; §20.1 by heading |
| 7.3 | RankGapsOnThickCrosses §2.3 | yes (open head) | yes | §1.2 read whole; §§2.2, 2.3, 2.7, 2.8 at the clauses used |
| 7.4 | TwistedBundlesAndHermitianPencilsPartIII §§20.2, 20.4, 24.1 and 24.2 | yes (open head) | yes | §§24.1, 24.2 read whole; §§20.2–20.4 at the clauses used; §20.1 by heading |
| 7.4 | TwistedBundlesAndHermitianPencils §§4.3 and 4.4 | yes (open head) | yes | Conventions (iii), §§3.1, 4.3, 4.4 read; §1.1 by heading |
| 7.5 | PurityForFlatCohomology §§7.10 and 7.16 | yes (main and this pull request's addition) | yes | §§7.10, 7.16 read whole |
| 7.5 | HeightsRationalPointsAndObstructions §2.30 | yes (main and this pull request's addition) | yes | §2.30 read whole; §2.6a by heading |
| 7.5 | AlgebraicModuliForArithmeticGeometry §4.3 | yes (main) | yes | by heading and subject |
| 7.5 | RankGapsOnThickCrosses §2.3 | yes (open head) | yes | §1.2 read whole; §§2.2, 2.3, 2.7, 2.8 at the clauses used |
| 8.1 | TwistedBundlesAndHermitianPencilsPartIII §§20.1, 20.2 and 20.3 | yes (open head) | yes | §§24.1, 24.2 read whole; §§20.2–20.4 at the clauses used; §20.1 by heading |
| 8.1 | SchemeAndStackFoundations Layer 0 (its section on Frobenius on line bundles, thickenings and fibres) | yes (main, this pull request's additions, RankGapsOnThickCrosses's head) | yes | §§2.26, 3.9 read whole; Layer 0 and 2 sections are §§0.34, 2.27 at RankGapsOnThickCrosses's head; others by heading |
| 8.2 | TwistedBundlesAndHermitianPencilsPartIII §§20.2, 20.3 and 20.4 | yes (open head) | yes | §§24.1, 24.2 read whole; §§20.2–20.4 at the clauses used; §20.1 by heading |
| 8.2 | RankTestsAndBlockApproximationPartII 3.1 | yes (board package; no pull request) | yes | unsigned (R01); §§3.1, 3.2, 3.5, 6.4, 6.5 read whole, the rest by heading |
| 8.3 | RankTestsAndBlockApproximationPartII 3.4, 3.5, 4.3 | yes (board package; no pull request) | yes | unsigned (R01); §§3.1, 3.2, 3.5, 6.4, 6.5 read whole, the rest by heading |
| 8.3 | RankTestsAndBlockApproximation §§1.2 and 1.3 | yes (open head) | yes | by heading and subject |
| 8.3 | SchemeAndStackFoundations §§2.6 and 2.26 | yes (main, this pull request's additions, RankGapsOnThickCrosses's head) | yes | §§2.26, 3.9 read whole; Layer 0 and 2 sections are §§0.34, 2.27 at RankGapsOnThickCrosses's head; others by heading |
| 8.4 | TwistedBundlesAndHermitianPencilsPartIII §20.4 | yes (open head) | yes | §§24.1, 24.2 read whole; §§20.2–20.4 at the clauses used; §20.1 by heading |
| 8.4 | SchemeAndStackFoundations §3.3 | yes (main, this pull request's additions, RankGapsOnThickCrosses's head) | yes | §§2.26, 3.9 read whole; Layer 0 and 2 sections are §§0.34, 2.27 at RankGapsOnThickCrosses's head; others by heading |
| 9.1 | RankTestsAndBlockApproximationPartII 4.4 | yes (board package; no pull request) | yes | unsigned (R01); §§3.1, 3.2, 3.5, 6.4, 6.5 read whole, the rest by heading |
| 9.2 | TwistedBundlesAndHermitianPencilsPartIII §20.3 | yes (open head) | yes | §§24.1, 24.2 read whole; §§20.2–20.4 at the clauses used; §20.1 by heading |
| 9.2 | RankGapsOnThickCrosses §2.3 | yes (open head) | yes | §1.2 read whole; §§2.2, 2.3, 2.7, 2.8 at the clauses used |
| 9.3 | TwistedBundlesAndHermitianPencilsPartIII §24.1 | yes (open head) | yes | §§24.1, 24.2 read whole; §§20.2–20.4 at the clauses used; §20.1 by heading |
| 9.3 | SchemeAndStackFoundations §0.29 | yes (main, this pull request's additions, RankGapsOnThickCrosses's head) | yes | §§2.26, 3.9 read whole; Layer 0 and 2 sections are §§0.34, 2.27 at RankGapsOnThickCrosses's head; others by heading |
| 9.3 | RankGapsOnThickCrosses §1.2 | yes (open head) | yes | §1.2 read whole; §§2.2, 2.3, 2.7, 2.8 at the clauses used |
| 9.4 | RankTestsAndBlockApproximationPartII 3.5, 6.5 | yes (board package; no pull request) | yes | unsigned (R01); §§3.1, 3.2, 3.5, 6.4, 6.5 read whole, the rest by heading |
| 10.1 | RankTestsAndBlockApproximationPartII 2.1, 3.2 | yes (board package; no pull request) | yes | unsigned (R01); §§3.1, 3.2, 3.5, 6.4, 6.5 read whole, the rest by heading |
| 10.1 | RankGapsOnThickCrosses §1.2 | yes (open head) | yes | §1.2 read whole; §§2.2, 2.3, 2.7, 2.8 at the clauses used |
| 10.2 | RankGapsOnThickCrosses §1.2 | yes (open head) | yes | §1.2 read whole; §§2.2, 2.3, 2.7, 2.8 at the clauses used |
| 10.2 | RankGapsOnThickCrossesPartII §15.2 | yes (open head) | yes | §15.2 read whole; §15.1 by heading and subject |
| 10.3 | RankTestsAndBlockApproximationPartII 3.4 | yes (board package; no pull request) | yes | unsigned (R01); §§3.1, 3.2, 3.5, 6.4, 6.5 read whole, the rest by heading |
| 10.3 | RankTestsAndBlockApproximation §1.1 | yes (open head) | yes | by heading and subject |
| 10.3 | RankGapsOnThickCrosses §2.3 | yes (open head) | yes | §1.2 read whole; §§2.2, 2.3, 2.7, 2.8 at the clauses used |
| 10.3 | RankGapsOnThickCrossesPartII §15.2 | yes (open head) | yes | §15.2 read whole; §15.1 by heading and subject |
| 10.3 | SchemeAndStackFoundations Layer 0 (its section on Frobenius on line bundles, thickenings and fibres) | yes (main, this pull request's additions, RankGapsOnThickCrosses's head) | yes | §§2.26, 3.9 read whole; Layer 0 and 2 sections are §§0.34, 2.27 at RankGapsOnThickCrosses's head; others by heading |
| 10.4 | RankTestsAndBlockApproximationPartII 3.5 | yes (board package; no pull request) | yes | unsigned (R01); §§3.1, 3.2, 3.5, 6.4, 6.5 read whole, the rest by heading |
| 10.4 | RankTestsAndBlockApproximation §§1.1 and 1.3 | yes (open head) | yes | by heading and subject |
| 10.4 | RankGapsOnThickCrossesPartII §15.2 | yes (open head) | yes | §15.2 read whole; §15.1 by heading and subject |
| 10.4 | RankGapsOnThickCrosses §2.3 | yes (open head) | yes | §1.2 read whole; §§2.2, 2.3, 2.7, 2.8 at the clauses used |
| 10.5 | RankGapsOnThickCrossesPartII §§15.1 and 15.2 | yes (open head) | yes | §15.2 read whole; §15.1 by heading and subject |
| 10.5 | RankGapsOnThickCrosses §2.3 | yes (open head) | yes | §1.2 read whole; §§2.2, 2.3, 2.7, 2.8 at the clauses used |
| 11.1 | RankTestsAndBlockApproximationPartII 3.1 | yes (board package; no pull request) | yes | unsigned (R01); §§3.1, 3.2, 3.5, 6.4, 6.5 read whole, the rest by heading |
| 12.1 | RankGapsOnThickCrossesPartII §15.2 | yes (open head) | yes | §15.2 read whole; §15.1 by heading and subject |
| 12.1 | TwistedBundlesAndHermitianPencilsPartIII §§24.1 and 24.2 | yes (open head) | yes | §§24.1, 24.2 read whole; §§20.2–20.4 at the clauses used; §20.1 by heading |
| 12.1 | TwistedBundlesAndHermitianPencils §4.4 | yes (open head) | yes | Conventions (iii), §§3.1, 4.3, 4.4 read; §1.1 by heading |
| 12.2 | RankGapsOnThickCrossesPartII §15.2 | yes (open head) | yes | §15.2 read whole; §15.1 by heading and subject |
| 12.2 | TwistedBundlesAndHermitianPencilsPartIII §24.1 | yes (open head) | yes | §§24.1, 24.2 read whole; §§20.2–20.4 at the clauses used; §20.1 by heading |
| 12.2 | RankTestsAndBlockApproximationPartII 6.4 | yes (board package; no pull request) | yes | unsigned (R01); §§3.1, 3.2, 3.5, 6.4, 6.5 read whole, the rest by heading |
| EtaleCohomologyFoundations §F.9 (addition) | AlgebraicModuliForArithmeticGeometry §4.20 | yes (main) | yes | by heading and subject |
| EtaleCohomologyFoundations §F.9 (addition) | SchemeAndStackFoundations §2.11 | yes (main) | yes | finite pushforward, by heading |
| HeightsRationalPointsAndObstructions §2.30 (addition) | AlgebraicModuliForArithmeticGeometry §§4.1, 4.2, 4.3 and 4.20 | yes (main) | yes | by heading and subject |
| HeightsRationalPointsAndObstructions §2.30 (addition) | SchemeAndStackFoundations §2.22 | yes (main) | yes | Azumaya algebras and splitting gerbes, by heading |
| PurityForFlatCohomology §7.16 (addition) | HeightsRationalPointsAndObstructions Layer 2 (its section on twisted modules on 𝔾_m-banded gerbes) | yes (this pull request's addition, §2.30) | yes | cited by layer and description (N01) |
| PurityForFlatCohomology §7.16 (addition) | AlgebraicModuliForArithmeticGeometry §§4.3 and 4.20 | yes (main) | yes | by heading and subject |
| PurityForFlatCohomology §7.16 (addition) | SchemeAndStackFoundations §2.22 | yes (main) | yes | by heading |

- Earlier review: it had no finding. Its six small corrections and two format notes are not repaired, the head being the same commit; five corrections and one note are restated above (C01–C06, N01) after I checked each again, and its note on unsigned citations is R01, graded by the reader's computed behaviour.
- Source locators checked against the text: the 15 sampled targets against OAI26lib at commit 25d68c0, in Gerbes/AbsClass.lean, Gerbes/HasClass.lean, CoherentSheaves/IterExt.lean, HermitianEndpoint/Catalog.lean and Spec.lean, JetCompression/CornerCodes/Local.lean and Code.lean, Nodes.lean, PanelCode.lean, SheafCodes/Interpolate.lean and Vanishing.lean, Synthesis.lean, Spec.lean, Proof.lean, GabberTheorem/Statement.lean, Power.lean and Convolution.lean (17 files); no README locator is flagged as unverified.
- Library declarations found at the pins by search (file and declaration): the six Mathlib names and the six Tau Ceti names of the supplier contracts, and the two Tau Ceti Euler-characteristic names of the added SchemeAndStackFoundations §3.9; `TauCeti.AlgebraicGeometry.Scheme.Modules.Cohomology` is an abbreviation in Cohomology/Basic.lean.
- Cross-roadmap citations resolved: 100 on the *Needs:* lines of this roadmap and 7 on those of the added sections (table above); every cited heading exists where the "found" column says.
- Supplier additions reviewed as changes: five sections, each at the end of its layer, in its supplier's generality, stated nowhere else that I found; no line was added to any list of a supplier, and no existing line changed.
- Automatic checks, run again: the dependency check gave "depcheck: 92 roadmaps, 388 edges, 0 problem(s)"; the section check gave "sections: 0 finding(s)"; both are silent on RankTestsAndBlockApproximationPartII for the reason of R01.
- Elaboration: `lake env lean` on `TauCetiRoadmap/TwistedBundlesAndHermitianPencilsPartIV/Suggested.lean` gives no output. The file declares nothing, so there is no signature to compare and no one-tactic probe to run; its docstring names the missing carriers of each headline, and no roadmap on main declares them. `metadata.toml` has `topic = "math.AG"` and `core = true`.
- Beyond the filed text: 0.5 (the filed bridge of §7), 0.6, 0.7, 7.5 as the general form of 7.2, 10.5, the geometric form of 12.1, and EtaleCohomologyFoundations §F.9.

Downstream use: Comp(k) from the four named statements (12.1), 11 clauses: k algebraically closed of characteristic p → Mathlib; panel U → RankGapsOnThickCrosses §1.2; deformation data → TwistedBundlesAndHermitianPencilsPartIII §24.1; sufficiency at n → its §24.2; root datum z → TwistedBundlesAndHermitianPencils Conventions (iii); curve-zero α → its §§4.3–4.4; g carrying c_D·α → 0.3; G_i of index [r] and charge g^i → RankGapsOnThickCrosses §2.3; compressed through modules → 10.4; geometric form → RankGapsOnThickCrossesPartII §15.2 through 10.5; hypotheses → 2.4, 3.1, 3.2, Conventions (v).

Downstream use: common rank (7.5), 4 clauses: ample invertible sheaf → Tau Ceti `LineBundleClass.IsAmple`; torsion g_i ∈ Gerb(X) → RankGapsOnThickCrosses §2.2; twisted bundle of index [r] and charge g_i → RankGapsOnThickCrosses §2.3; route → 0.5, PurityForFlatCohomology §7.16(b), HeightsRationalPointsAndObstructions §2.30.

Downstream use: the sections the planned Part V is to cite (0.3, 0.4, 0.7, 1.1, 1.2, 2.1–2.4, 3.1, 3.2, 12.1), 12 clauses: each → the section of that number here, with a full statement. None is statable in Lean at the pins.

Overlap check: read RankGapsOnThickCrosses, TwistedBundlesAndHermitianPencilsPartIII, RankGapsOnThickCrossesPartII, TwistedBundlesAndHermitianPencilsPartII and TwistedBundlesAndHermitianPencils (no roadmap on main was listed). Hits and compressed families: RankGapsOnThickCrossesPartII §15.2, cited here; 10.4 is the through-modules variant and 10.5 compares them. The μ_n-gerbe of a cochain gerbe and twisted bundles: RankGapsOnThickCrosses §§2.3, 2.7, cited; 0.5 is the 𝔾_m-gerbe, which it does not state. Carried classes, pair classes, codes of sheaves and compression: this roadmap, as TwistedBundlesAndHermitianPencils, RankGapsOnThickCrosses and RankTestsAndBlockApproximationPartII each say.

Filed text: 14 sections compared (scope, statuses, ownership, Conventions and §§1–13 of board issue 40792, with its end goal); departures: none. §§1–6 and 12 were read line against line; sampling (§2(c)) carries the neutral-restriction clause of an earlier correction, and the filed "Part I §6" is Layer 0 here, where TwistedBundlesAndHermitianPencils places it.

Source independence: 12 passages compared with 1 source (OAI26lib: the docstrings and definitions of the 17 files above against 0.1, 0.3, 1.2, 2.1, 2.3, 2.4, 4.1, 5.1, 5.3, 8.2, 12.1 and the Summary), none shared beyond formulas and forced lists of hypotheses; largest share OAI26lib, about 42 of 57 locators; contents compared with OAI26lib's folder tree: it has no linear table of contents, and the layer order is the one the *Needs:* lines force (codes need Layer 1, synthesis needs codes, output needs synthesis): independent. OAI26TCD's passages were not compared this round.

Research link: 12.1 is the compression input of the exclusion term in OpenAI's 2026 formal proof of the Tate conjecture for divisors on surfaces over finite fields (OAI26lib, JetCompression/Proof.lean and Spec.lean, which I read); DivisorClassesOnSurfacesOverFiniteFields carries that conjecture to Tate–Shafarevich finiteness over function fields, by the README's Summary.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection") meets published mathematics, personal mathematics and importance and fit: carried and pair classes, codes of good modules, common rank (7.2) and compression are OAI26lib declarations I opened; field: algebraic geometry; no source author matches CBirkbeck; 7.5 widens 7.2 through PurityForFlatCohomology §7.10 on main.

## Not verifiable

- OAI26lib SurfaceFlags/Basis.lean (the monomial basis cited in 5.3): the sources service could not read the file; JetCompression/PanelCode.lean imports it and uses its `monomialBasis`.
- The 21 formal-library files cited outside the sample (for instance HermitianEndpoint/PushSpec.lean, DilateSpec.lean, JetCompression/Reify.lean, Channel.lean, Output.lean, Packet.lean, Assembly/TateSurface.lean) were not opened this round.
- OAI26TCD (the comparison table of Scope and ownership and the Locator of 0.6): not opened this round.
- The venues of [dJ02] and [CS24], on which PurityForFlatCohomology §7.10 and so 7.5 rest: taken from that README, not opened.

## Source issues

- none

## For the human reviewers

- When to merge: RankTestsAndBlockApproximationPartII, which supplies codes, goodness and the extraction statement (README Conventions (v)), is a board package with no content pull request; the description's merge order does not name it.
