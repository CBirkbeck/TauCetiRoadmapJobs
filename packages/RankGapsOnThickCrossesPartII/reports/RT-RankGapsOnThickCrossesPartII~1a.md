<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41415#issuecomment-7924951885 -->
Red team round 1 pass a (claude) of febe888

Verdict: needs_changes

**Source independence:** 12 passages compared with 2 sources, 2 shared (R01); largest share OAI26lib, 37 of 54 locators; contents compared with OAI26lib: independent as far as read (its folders LaurentJets, ThickenedCross, FrobeniusGraphDetection, EvaluationRecovery, UniformRankGap, BoundedGerbeExponent do not map one to one onto Layers 8–15: ThickenedCross is split over Layers 9, 13 and 14, and the order 8 → 9 → 10–12 → 13 → 14 → 15 is forced by the `*Needs:*` lines); the repository's full file listing was not read.

**Research link:** The headline targets are the Lean-formalised steps (expansion law, push law, score gap, bounded exponent) that the OpenAI formal library (2026) assembles into its exclusion statement for surfaces, the route of the preprint "The Tate conjecture for divisors in positive characteristic" (OpenAI, 2026); README Scope and OAI26lib Exponent.lean and Spec.lean.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance and fit for OAI26lib (github.com/openai/math, unrefereed; the stage, vacuum and detection-law declarations and bounded exponent were opened there). Field: mathematics (algebraic geometry and linear algebra). No cited author matches the pull request's author.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The comparison paragraph restates the manuscript's Theorem 5.1 and Corollary 7.2 in the manuscript's own sentences

   A roadmap is published under the project's licence, so a source's statement is given in the
   roadmap's words; here two statements are given in the source's. In Scope and ownership,
   *Comparison with the manuscript*, the bullet *Its Theorem 5.1 (p. 25)* (README lines 2105–2113)
   shares with the manuscript a run of 35 consecutive words (counting each symbol as a word), from
   "with the following property" through "there is a test of the form", and immediately before it a
   second run of 10 words ("depending only on … the uniform bounds"); the two runs are separated only
   by the inserted "and not on P" (OAI26TCD lines 1317–1320). The rest of the bullet keeps the
   source's clause order (hypotheses, constants, the limit in s and R, the thickness, the workspace,
   the one-row clause, the two rank fractions). The bullet *Its Corollary 7.2 (p. 38)* (README lines
   2114–2119) follows OAI26TCD lines 1991–1997 clause by clause, with a shared run of 15 words on the
   common subspace of relative codimension. The filed text (section 16(a), board issue 40651) had
   both statements in a condensed form of its own; the expansion replaced it.

   The smallest repair is to write the two bullets again in the roadmap's words, keeping every clause
   and locator. For instance:

   - *Its Theorem 5.1 (p. 25).* Under the data and bounds of its Theorem 3.11(i)–(iii) (p. 21), for
     any power P of q shared by the symbols of a level, the manuscript gives A ∈ ℤ_(>0) and reals
     C, δ > 0 that depend on the geometry and the bounds and not on P. As s grows and R ranges over
     the powers of q with s/R → 0, frames of thickness d ≥ qAR admit, for large t, a test of the
     shape of its display (2.1) (p. 9) in the letters of its display (3.2) (p. 19). Its workspace has
     dimension O(R^(2(q+1))), each summand has non-identity letters in one row at most, and its rank
     fraction is ≥ 1 − Cs/R on the zero-sum arrays (ξ = 0) and ≤ 1 − δ on the charged ones (ξ̄ ≠ 0).
   - *Its Corollary 7.2 (p. 38).* With the same geometry and bounds, a bound on (log dim M_t)/t, and
     P as before, the manuscript gives C_* > 0 for which (i)–(iv) of its Theorem 3.11 are
     incompatible whenever the thicknesses grow polynomially with d ≥ C_*·t⁴. For (iv), lists and
     blocks of subexponential size are enough if, for each symbol, the coefficient errors share a
     kernel of relative codimension ≤ η_t ≤ t^(−10) (its Definition 2.3(iii), p. 8).

   The sixteen difference bullets that follow were compared with the source at their locators and are
   in the roadmap's own words.

**Summary.** One finding (P2), on wording: the two manuscript theorems recorded in the comparison
paragraph of Scope and ownership follow the manuscript's sentences clause by clause. Four small
corrections and two format notes, none blocking. The mathematics of every section, the Lean
statement, the three supplier additions and every supplier citation were checked and no stated
result was found false; the tables below carry the computed values.

## C01 — The "push law of good pushes in TwistedBundlesAndHermitianPencils" is not in that roadmap

The Conventions (*Pushes*, lines 79–80) and Scope and ownership (*Good pushes*, lines 2092–2094)
warn that the push law of 15.1 differs from "the push law of good pushes in
TwistedBundlesAndHermitianPencils". A reader who opens that roadmap finds neither term: its README
at the head of its open pull request, and its design on the board, contain no "good push" and no
"push law" (every occurrence of "push" there is a pushforward of cycles or of sheaves). If the
notion belongs to one of the proposed later parts, name that part and say it is proposed; otherwise
drop the two sentences.

## C02 — Three `*Needs:*` lines cite a whole layer of SchemeAndStackFoundations where the text beside them cites the section

The `*Needs:*` lines of 8.2, 8.5 and 15.1 read "SchemeAndStackFoundations Layer 0 (its section on
monomial bases over R-th powers)", "Layer 2 (its section on the two-lattice sequence)" and "Layer 0
(its section on frames of finite locally free direct images)", while the routes, the Dependencies
paragraphs of Layers 8 and 15 and the supplier contracts cite §0.32, §2.26 and §0.33. One section
is used in each case. At the port these three lines would read as the Dependencies paragraphs do:
`SchemeAndStackFoundations §0.32`, `SchemeAndStackFoundations §§2.6 and 2.26`,
`SchemeAndStackFoundations §0.33` (with the ids the additions finally take; see N01).

## C03 — The Layer 0 opening and the Conventions describe sections this roadmap no longer has

The bullet *Section numbers* says "the numbers 0.11 and 0.12 are not used in this roadmap", and the
Layer 0 opening and that bullet both say that RankGapsOnThickCrosses has a §0.11 "always cited with
its name". No section of this README cites RankGapsOnThickCrosses §0.11, and a reader cannot tell
why a layer with one section starts at 0.13. One sentence would do: "Layer 0 has the one section
0.13, numbered after the eleven sections of RankGapsOnThickCrosses Layer 0, where it belongs."

## C04 — The Layer 15 example cites the conic flag at RankGapsOnThickCrosses §1.4, where the flag is the line flag

The Example of Layer 15 says "the conic flag of RankGapsOnThickCrosses §1.4". §1.4 of that roadmap
(its Checks) treats the coordinate flag on ℙ², whose curve is a line and which it says is no panel;
the conic flag is in its §1.2 Checks and in the Examples of its Layer 1. The Example of Layer 14
says "§1.4 Examples", and 8.4 and the Layer 8 Examples say "§1.2, Checks". Use "§1.2, Checks" (or
"Layer 1, Examples") in all four places.

## N01 — The ids §0.32, §0.33 and §2.26 are also taken by additions of two open pull requests

The open pull request that adds a §0.32 and a §0.33 to SchemeAndStackFoundations, and the open
pull request of TwistedBundlesAndHermitianPencils, which adds a §2.26 (on the ℓ-adic Kummer
sequence), use the three ids this package's additions carry. The second to merge renumbers its
addition and its citations.

## N02 — Italic names in the three additions are proposed names

*twoLattice_exact*, *twoLattice_vanishing*, *twoLattice_coker*, *pushforward_frame*,
*projectionFormula_frame* and *baseChange_frame* are declared nowhere. This is the supplier's own
style (its §0.31 and §2.25 do the same), so no change is asked; the note is for the port.

## Verified sound

Counts: 27 Lean declarations read (26 definitions and structures, 1 theorem); 39 README sections
read in full (0.13, 8.1–8.5, 9.1–9.5, 10.1–10.5, 11.1–11.2, 12.1–12.4, 13.1–13.2, 14.1–14.3,
15.1–15.10), with the Conventions, Scope and contracts; 3 supplier additions read in full; 17
manuscript locators verified against the text; 2 modules of the formal library opened (24
declaration names of the locators of 10.1–10.5 and 12.4 and the definition named in 15.3 found
there); every Check and Example of the 39 sections and the 3 additions read, and those with
computable content recomputed (the adversarial table lists them); every cross-roadmap item of the
`*Needs:*` lines checked (38 rows below); 22 pinned declarations opened.

### Lean declarations (all in `namespace TauCetiRoadmap.RankGapsOnThickCrossesPartII`; context `{k C : Type} [Field k] [CommRing C] [Algebra k C]`, `{q : ℕ}`; the elaborated type of each was compared with its README statement, and none lost a binder)

| declaration | README | compared | result |
|---|---|---|---|
| `Pos`, `Slot`, `Tag`, `Slot.space`, `DetectorTest`, `DetectorTest.output`, `DetectorTest.score` | 10 opening; RankTestsAndBlockApproximation §8.1 | field by field with that roadmap's `Suggested.lean` at its open head: same fields, same span, same score `finrank / (#ι)^(q+1)`; other namespace, so no shared qualified name | agree |
| `Stage` | 10.1 | `two_le`, `eq_pow` (p prime, `CharP k p`, q = p^e; e = 0 is excluded by 2 ≤ q), `ideal_pow`, `frob`, `frob_eq_zero`, twists, symbols with 0 < wt < q, `ζ_mem`. Instance: k of char 2, C = k[ε]/(ε²), q = 2: all fields hold | agree |
| `Stage.fil`, `Stage.IsTwistStable` | 10.1 | `(𝔞^n)^ι` as a k-submodule; μ_t·H ⊆ H⁺ and μ_t·V ⊆ V | agree |
| `pair`, `pairSpan`, `Stage.frobAt`, `Stage.graph`, `Stage.graphSpan` | 10.2 | Check "the graph sees F": Γ = F(C)·k = k, codimension 1; with F = id, codimension 0 | agree |
| `sign`, `Off`, `dropAt`, `Stage.Recovery` | 10.3 | pair test indices `x 0 (b[i↦a]∖0)` and `x i (b[0↦a]∖i)`; graph test with `x i β` at i; conclusion over all i, b. σ = ∅: no words, holds. H = V = H⁺ = 0, v = 0, x = 1: tests pass, conclusion fails | agree |
| `Stage.VacuumStructure`, `.density`, `Stage.Charged` | 10.4 | the four clauses with 1 ≤ n ≤ q; toy slot H = V = H⁺ = k over C = k has a structure with #σ = 1; with σ = ∅ the span clause reads k ⊆ 0 | agree |
| `Stage.branchDim`, `pairDefect`, `Stage.graphDefect`, `Stage.Dominates` | 10.5 | dim_n(C^ι) = dim C/𝔞^n; reflexivity | agree |
| `detection_law` | 12.4 | quantifier order: T after the stage, before ι₀, ι, S₀, V, S; `[FiniteDimensional k C]`, `[Nonempty ι₀]`, `[Nonempty ι]` present. Toy: 10 + 1 ≤ 11. Zero ring C: σ must be empty, density 0, hypothesis fails. The statement is that of the formal library's `UniformGap` for every stage | agree; true on the instances |

Headline theorems: the principal law (8.5), the detection law (12.4), the score gap (14.3),
bounded exponent (15.3), with the expansion law (8.3), the geometric gap law (14.1) and the push
law (15.1) named beside them in the Conventions. 12.4 is stated. The module docstring names the
other six and the carrier each lacks (Godement cochain rings and twisted bundles, panels, boards,
levels, frames and letters); none of these is in either pinned library, so none is statable. No
padding: the file has no API lemma, example or boundary case.

### The adversarial pass

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| Conventions, constant of a tilt | T, S of scales r, s; S absolute 2-Frobenius over 𝔽₄ | (T∘S)^*x = S^*(c_T)·c_S^r·x^(rs); S^*(c) = c² ≠ c for a generator | holds | none |
| 0.13(i) | elliptic curve, L = O(P), F = O | regular at 1; t = 1 not onto; t = 2 onto with kernel O(−2P), H¹(O) ≠ 0 at n = 2, H¹(O(P)) = 0 at n = 3 | holds, constant needed | none |
| 0.13(ii) | ℙ¹, M = O, a ≥ 0 | a form of degree 2a is Σ g_i·h_i over the a + 1 monomials of degree a | holds | none |
| 8.1 bands | n = 2, w = 3 | basis 1, t, t², x/t, x, xt: 6 = 2·3; e^i t^l = x^i t^(l−i) has horizontal order l | holds | none |
| 8.1(b) | w = 1, t^(−1)·t | π_1(t^(−1)) = π_1(t) = 0, π_1(1) = 1 | multiplicative only at order ≥ 0, as stated | none |
| 8.1 Check on units | char 3, R = 3 and R = 2 | 1 − t³ = (1 − t)³; 1 − t² ≠ 1 − 2t + t² | holds | none |
| 8.2(ii) | R = 2, p = (1, 1), f_p = t^(−1), m = 0 | τ_2(f) = x·t^(−1), order 0 ≥ 0; f_p has order −1 = m − c(p) | holds; unshifted rule fails | none |
| 8.2(iii) | general monomial x^a t^b of f_p | order of image R(a + b + m + c) + e(p), e(p) ∈ [0, R); p₂ recovered from (p₁, e) | bijection, identity hold | none |
| 8.2 dimensions | R = 2; n = w = 1, #S = 2; n = 0; S = ∅ | 4nw#S = 2n·2w·#S: 8 = 8, 0 = 0, 0 = 0 | holds | none |
| 8.3(ii) | f = x, n = 1 and n = 2; f = a_b at the other side | x = 0 in D_1 and in 𝒥_1; y + w = 1 gives 1 − t | holds | none |
| 8.3(iv) | f = x, f = a_b, a constant λ | T^*x = c_T x^r = Inf_T(x); 1 − t^r = (1 − t)^r because a tilt of a panel has scale a power of the characteristic or 1 (RankGapsOnThickCrosses §1.3, third Check); absolute Frobenius moves λ ∉ 𝔽_p | holds; "over k" needed | none |
| 8.4(v) | "only if" | α_b^a z ∈ M(E(a)) ⇒ (α_Yα_W)^a z ∈ M(E(2a)) ⇒ server (m + a, f) for z | holds | none |
| 8.5 via SchemeAndStackFoundations §2.26 | D conic, n = 1, E = O; genus g | cokernel 0, kernel k; cokernel of dimension g | holds | none |
| 9.1 tips | n = 1, w = 2, m = 1 | tip of t^(−1) is 1, of t is 0 | holds | none |
| 9.2 | unit bundle; K′ ≥ K | A = B = (1), C = 0; both clauses monotone in K | holds | none |
| 9.3(i) splittings | E bounded by c, 2μ ≥ c + T + C₀ | A·B = e((yw)^(2μ))/(α_Yα_W)^(2μ) = 1; entries of vertical order ≥ −μ | holds, C = μ | none |
| 9.3(ii) detection | side Y, side W | orders −b − 1 + N = K + C and w − b − 1 − N ≥ K + C iff 2(b + 1 + K + C) ≤ w | holds | none |
| 9.3 Checks | D_1, L_H, (0, 1); D_2, section x; D_1, L_(H²), section yw; n = w = 1, m = 2 | tips (1 at Y, 0 at W); π_1(x) = 0; π_1(t(1 − t)) = 0; the tip of t^(−1) at margin 2 is π_1(t) = 0 and t^(−1) is not vertical; K ≥ 1, C ≥ 0, 4 > 1 | all as stated | none |
| 9.3(iii) codimension | kernel of t_m, m fitting | order ≥ w − m_i ≥ n gives vertical order ≥ 1; inside(m) ∩ (M + 𝒱) = (M ∩ inside(m)) + 𝒱 | holds | none |
| 9.4(c) | term of digit p | vertical order p₂ − R·c(p) + R·v ≥ Rb iff v ≥ b + c(p) | holds | none |
| 9.4(d) | R = 2, #I = 2; I = ∅ | 4·2 = 8; 4·0 = 0; reverse needs 8·#α = 4 | holds in the stated direction only | none |
| 9.5(b) | g ≥ w; g < w | band of dimension h·w·2d ≤ h·g·2d; kernel inside π_w(α_Y^g)·𝔖_a(L) | holds | none |
| 10.4 Checks | stage of 10.1, H = V = H⁺ = k | span at n = 1: C ⊆ k + 𝔞; at n = 2: k ⊆ k; evaluation: cε ∈ k forces c = 0; #σ ≤ #ι·dim C/𝔞 | holds | none |
| 11.1 Checks | q = 3, k = 𝔽₃, C = k[ε]/(ε³); q = 4, k = 𝔽₂, C = k[ε]/(ε²); weights 1, 2 at q = 3 | ν_0 w = w + v, u_0^(−1) w = w + 2v, v ≠ 0; λ_0² = 0; bags ∅, {z₁}, {z₁, z₁}, {z₂} with rooms 3, 2, 1, 1 | holds | none |
| 11.2 on the toy | S₀ and the charged S, on a point | 6 + 2 + 1 checks, raw = 10; padding 2 and 1; answers 1; ranks 11 and 10 | identity holds | none |
| 12.1(i) | M = k², F_1 = k(1, 1), P, Q the axes | three distinct lines, two basis vectors | hypothesis needed | none |
| 12.1(ii), 12.2, 12.3, 12.4 on the toy | as above | 1 ≤ 1 + 0; 1 + 0 + 1 ≤ 2; 10 = 10; 10 + 1 ≤ 11 | all hold with equality | none |
| 12.3 prices | C = k[ε]/(ε²), H = k | 2 letters of price ≥ 1 = dim(H + 𝔞); 1 of price ≥ 2 = dim H | holds | none |
| 13.1 stage | e^A, e^(qA), π_w(ζ_z) | 𝔞^q = 0; Inf_Q(e^A) = c_Q^A·e^(qA) = 0; ζ_z ∈ 𝔞^(wt z) | a stage | none |
| 13.2(i) | K₀ = 3, i = 5, 6 | 2 − 3 = −1; 3 − 3 = 0 | holds | none |
| 13.2(ii) rigidity | T = 1 | twists 3, 6, 9, 12 = 3jT for j ≤ 4, the range of evaluation-goodness in RankGapsOnThickCrosses §6.3 | holds | none |
| 14.1 parameters | w ≥ max(2(b + 1 + K + C), 2q(b + 1) + qA) | b + 1 + qA ≤ w; merged margins ≤ 2q(b + 1) fit | holds | none |
| 14.1 full warp | scales (q, 1, …, 1), signs (1, −1, …, −1) | q − q = 0 | balanced | none |
| 14.3 scale | n ≥ q | interval of ratio n contains a power of q; n³ ≤ q^s once n^37 ≥ q^m | holds | none |
| 15.1 Checks | Spec k → Spec k[ε]/(ε²); D = ∅ and D ≠ ∅; f = id | f^* kills ε, so v ↦ Σ b_d f^*(v_d) is not injective for D ≠ ∅ and not onto for D = ∅; F = E | holds | none |
| 15.2 | k = K(s), p = 2, e = 1; h ≤ l | ρ_1 = 4·2 = 8; h(h + 1)/2 vanishing positions per i | holds | none |
| 15.6 size condition | R ≥ n^40, m, d ≤ n, n ≥ 6 | (6n² + n³)·2d ≤ 12n³ + 2n⁴ ≤ n⁵ for n ≥ 5, so the left side is ≤ R·n^26 ≤ R² | holds | none |
| 15.7 | h = w = 1, a = b′ = 0; W marks; Y marks | π_1(t^(−1)) = 0; ratio (1 − t)^h/α_Y^h = 1; difference of vertical order ≥ l − h ≥ w | holds | none |
| 15.10 | n = 6, m = d = 3, w = 6, c = 0 | 432 ≤ 1296; d(Rm + 6) ≤ n^44; Rw + Rm ≤ 2n^42; 3n^50 ≤ n^52 | holds | none |
| addition §2.26 | ℙ¹ with S = {∞}, E = O and O(−2∞); S = {0, ∞}; double line; S = ∅; doubled origin | (h⁰, h¹) = (1, 0), (0, 1), (1, 0); χ = 1; sequence would give h¹ = 0 against 1; H² ≠ 0 with no f_s | holds; both hypotheses needed | none |
| addition §0.32 | R = 2: A[x]/(x⁴), A[x]/(x⁵); x·g(x²), g = y^(−1); k = 𝔽_p(s) | rank 2; 5 not divisible by 3; orders −1 ≥ −2 and −1 ≥ −1; rank p² | holds | none |
| addition §0.33 | k[t][u]/(u²) over k[t], M = O² | frame e₁, ue₁, e₂, ue₂ of rank 4 = 2·2; identity matrix for N = O | holds | none |

### Supplier citations

RankGapsOnThickCrosses is read at its accepted design on the board (it has no package README at
this head, and is earlier in the merge order); RankTestsAndBlockApproximation and
PlanarPricesInPositiveCharacteristic at the heads of their open pull requests;
SchemeAndStackFoundations on main, with the three additions of this package.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.13 | RankGapsOnThickCrosses §0.4 | yes | yes | polarised, L-regular, bound; (b) generation, (c) tensor rule, the Koszul step |
| 8.1 | RankGapsOnThickCrosses §1.1 | yes | yes | Mark_d, axes, D_n |
| 8.2 | SchemeAndStackFoundations Layer 0 (§0.32) | addition | yes | clauses (ii) and (iii); see C02 |
| 8.3 | RankGapsOnThickCrosses §§1.2, 1.3, 2.1 | yes | yes | marked points k-rational, rank d of [y : w]; tilts with φ_x, φ and φ(T^*z) = z^r, fixing the marks; C⁰ as a product of strict henselisations |
| 8.4 | RankGapsOnThickCrosses §2.3 | yes | yes | sections, morphisms, tensor, dual, twist |
| 8.5 | RankGapsOnThickCrosses §§1.2, 2.3 | yes | yes | |
| 8.5 | SchemeAndStackFoundations §2.6 | yes | yes | `ample_serre_vanishing` |
| 8.5 | SchemeAndStackFoundations Layer 2 (§2.26) | addition | yes | see C02 |
| 9.1 | RankTestsAndBlockApproximation §8.1 | yes | yes | slots over a finite-dimensional C |
| 9.1 | RankGapsOnThickCrosses §2.9 | yes | yes | warps, scale, weight, pair and full warps |
| 9.3 | RankGapsOnThickCrosses §§2.3, 2.6, 6.3, 7.1 | yes | yes | bound b + \|t\| under twist; "bounded by C"; graph bundles |
| 9.3 | SchemeAndStackFoundations §2.6 | yes | yes | finiteness, vanishing above the dimension |
| 9.5 | RankTestsAndBlockApproximation §8.2 | yes | yes | words as Kronecker products |
| 9.5 | RankGapsOnThickCrosses §§0.6, 6.4 | yes | yes | divisor sequences (comparison only); correctable at t |
| 10.1 | RankTestsAndBlockApproximation §8.1 | yes | yes | |
| 11.2 | RankTestsAndBlockApproximation §8.1 | yes | yes | tags, terms, coefficients, the full test |
| 12.4 | RankTestsAndBlockApproximation §8.1 | yes | yes | score |
| 13.1 | RankGapsOnThickCrosses §1.3 | yes | yes | q ≥ 2 a power of char k |
| 13.2 | RankGapsOnThickCrosses §§0.6, 1.3, 6.3 | yes | yes | evaluation-good: four clauses, with m ≤ 4 and t ∈ {x, y, z} |
| 14.1 | RankGapsOnThickCrosses §§2.9, 6.3, 7.1 | yes | yes | vacuum base (A, C, ρ); charged data; ahead (slot, graph); E_0 is not V |
| 14.2 | RankGapsOnThickCrosses §§0.8, 1.3, 2.8, 6.4 | yes | yes | Frobenius square; T_n; levels, badness, calm |
| 14.2 | RankTestsAndBlockApproximation §8.1 | yes | yes | |
| 14.3 | RankGapsOnThickCrosses §§0.2, 2.8, 2.9, 3.1, 3.3, 4.1, 4.2, 5.2, 6.2, 6.3, 6.4, 7.2 | yes | yes | §6.2(iii) gives u, m, b, ρ and pools with 0 ≤ c ≤ q^n, which n³ ≤ q^s meets; §3.1(vi); §3.3(ii)–(v); §4.2 bound n³ − c; §5.2; §7.2(iv)–(vi) |
| 15.1 | RankGapsOnThickCrosses §§0.2, 2.1, 2.2, 2.3, 2.5 | yes | yes | stalk clause; L_M = d₁(e)/d₀(e); direct image by a morphism f^*B → A |
| 15.1 | SchemeAndStackFoundations Layer 0 (§0.33) | addition | yes | see C02 |
| 15.2 | RankGapsOnThickCrosses §§0.8, 1.2, 2.3, 2.8 | yes | yes | §0.8(c) fibre formula; calm classes |
| 15.2 | RankTestsAndBlockApproximation §§1.1, 1.3 | yes | yes | repertoires and size; approximable with error e |
| 15.2 | SchemeAndStackFoundations §0.29 | yes | yes | rank p^n of the relative Frobenius; `relativeFrobenius_fst` |
| 15.3 | RankGapsOnThickCrosses §2.8 | yes | yes | (i): g restricted to D_m is 1; N = 1 Check |
| 15.3 | RankTestsAndBlockApproximation §§4.1, 6.2, 8.7 | yes | yes | Euc(k); §6.2(a) for k infinite; §8.7(b) over a field whose closure has the recipe exclusion, any sign and vault |
| 15.3 | PlanarPricesInPositiveCharacteristic §6.4 | yes | yes | (c), over every field |
| 15.4 | RankGapsOnThickCrosses §1.3 | yes | yes | T_n of rank r² |
| 15.6 | RankTestsAndBlockApproximation §8.2 | yes | yes | vault, good at n |
| 15.7 | RankGapsOnThickCrosses §2.3; RankTestsAndBlockApproximation §8.2 | yes | yes | isomorphism by an invertible matrix; affine reading |
| 15.8 | RankTestsAndBlockApproximation §§1.7, 8.2 | yes | yes | light at (K₀, n) with error n^(−30); working detector, 0 < \|d\| < 2^n |
| 15.9 | RankGapsOnThickCrosses §2.8; RankTestsAndBlockApproximation §1.7 | yes | yes | |
| Scope | AlgebraicCurves §4.2; ArithmeticTensorPricesPartII §8.1; PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | i(D) = dim A_F/(A_F(D) + F); the inputs (a)–(e); local certificates |
| Conventions, Scope | TwistedBundlesAndHermitianPencils | roadmap yes | no | no "good pushes" there: C01 |

Pinned declarations opened: Mathlib `LaurentSeries`, `PowerSeries`, `PiTensorProduct`,
`Basis.piTensorProduct`, `LinearMap.finrank_range_add_finrank_ker`,
`Submodule.finrank_sup_add_finrank_inf_eq`,
`Finset.all_card_le_biUnion_card_iff_exists_injective`, `Module.free_of_flat_of_isLocalRing`,
`MvPowerSeries.expand`, `MvPowerSeries.order_expand`, `PowerSeries.order_expand`,
`Algebra.IsUnramifiedAt.map_eq`; Tau Ceti `TauCeti.IsStrictlyHenselianLocalRing`,
`isIso_pushforwardBaseChange_app_of_isAffineHom`,
`finrank_relativeFrobenius_of_smoothOfRelativeDimension`, `relativeFrobenius_fst`,
`TauCeti.MvPolynomial.basisExpand`, `TauCeti.Polynomial.expandBasis`, `LaurentSeries.expand`,
`isFiniteLocallyFree_pushforward`, `pushforwardTensorPullbackIso`,
`subsingleton_cohomology_succ_of_isAffine`. All exist under the names and files the README and
the additions give. Neither pinned library has slots, detector tests, stages or the detection law.

The additions: §0.32 and §0.33 continue Layer 0 after §0.31, and §2.26 continues Layer 2 after
§2.25; each is in the supplier's style and generality, cites only sections of the supplier and
pinned declarations, and the Stacks locators of §2.26 (Lemmas 47.10.3, 47.9.7 and 47.9.1) are ones
the supplier's README already gives. None is stated in the supplier, in another roadmap or in the
pins. 0.13 is stated here with the sentence saying it belongs in RankGapsOnThickCrosses Layer 0,
as the rule for a supplier that is not on main requires.

The dependency check: `depcheck: 69 roadmaps, 253 edges, 0 problem(s)`. The section check:
`sections: 0 finding(s)`, with RankTestsAndBlockApproximation and
PlanarPricesInPositiveCharacteristic read at the heads of their open pull requests. Policy: no
pull-request number, process word, `lemma`, `set_option` or machine path in the README, the Lean
file or the additions; the pull request changes only the package folder.

Ownership against open work: a search by object of the open heads, of the board's packages and of
main found no second owner of jets and bands, stages, the detection law, symbols, the score gap,
frames and letters or bounded exponent; the closest roadmaps are this one's suppliers.

Filed text: 16 sections compared (Scope, statuses, Owned elsewhere, Conventions, §§8–16, Why it matters, Known sources, Licence); departures: none

Notes on that line. The generalisations (separably closed fields, the constant of a tilt, Y not
noetherian, the Frobenius rank ρ_e) each keep the filed statement beside them as the "In
particular" case or as the algebraically closed case of 15.3 and 15.9. 15.3(i) carries the filed
conditional statement, with the planar input read as the recipe exclusion over k, and 15.3(ii) is
an addition. The filed citations RT §§1, 4(a), 10, 11(b) follow that roadmap's text to its present
§§1.1, 1.3, 1.7, 4.1, 6.2, 8.1, 8.2 and 8.7(b). The filed additions at SSF §§0.29, 0.4 and 3.3 are
the units §0.32, §0.33 and §2.26; the last stands at the end of Layer 2 because it rests on §§2.6
and 2.7. All sixteen items of filed section 16(b) are carried, one bullet each.

Source independence: 12 passages compared with 2 sources, 2 shared (R01); largest share OAI26lib, 37 of 54 locators; contents compared with OAI26lib: independent as far as read (its folders LaurentJets, ThickenedCross, FrobeniusGraphDetection, EvaluationRecovery, UniformRankGap, BoundedGerbeExponent do not map one to one onto Layers 8–15: ThickenedCross is split over Layers 9, 13 and 14, and the order 8 → 9 → 10–12 → 13 → 14 → 15 is forced by the `*Needs:*` lines); the repository's full file listing was not read.

Research link: The headline targets are the Lean-formalised steps (expansion law, push law, score gap, bounded exponent) that the OpenAI formal library (2026) assembles into its exclusion statement for surfaces, the route of the preprint "The Tate conjecture for divisors in positive characteristic" (OpenAI, 2026); README Scope and OAI26lib Exponent.lean and Spec.lean.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance and fit for OAI26lib (github.com/openai/math, unrefereed; the stage, vacuum and detection-law declarations and bounded exponent were opened there). Field: mathematics (algebraic geometry and linear algebra). No cited author matches the pull request's author.

## Not verifiable

- The locators into the formal library other than FrobeniusGraphDetection/Spec.lean and
  BoundedGerbeExponent/Exponent.lean (35 of the 37 Locator lines): the sources cache holds one
  module and one more was fetched; the declaration names of the other modules were not opened.
- The Caution of 15.2 on how the library reads the push of a restriction that is not neutral, and
  the sentence of the comparison that the library's proof takes ρ = q^(−2m): the modules were not
  opened. RankGapsOnThickCrosses §6.2(iii) gives q^(−2m) as an instance.
- The outlined routes of 9.3(iv), 12.2, 13.2(ii) and 14.3 name library modules that carry the
  steps; the steps written in the README were checked, the modules were not.
- RankGapsOnThickCrosses has no package README on the board at this head; its sections were read
  in its accepted design.
- No Lean was run in this pass; the elaborated types were read, not recomputed.

## Questions for the author

- 15.2 defines hits through pushes of every index M with #M = r·ρ_e, while the filed definition
  quantified over every neutral E with an isomorphism of its vector bundle with the direct image.
  The Conventions say two pushes are isomorphic, so the two agree; is the isomorphism of the filed
  form meant to be part of the data anywhere downstream (TwistedBundlesAndHermitianPencils, the
  proposed later parts)? I could not read those parts.

## Source issues

- none

## For the human reviewers

- **Licence.** `Suggested.lean` follows openai/math, lean/OAI/AlgebraicGeometry/FunctionFieldBSD/FrobeniusGraphDetection/Spec.lean: `Stage`, `Stage.fil`, `pair`, `sign`, `Off`, `Recovery`, `branchDim`, `pairDefect`, `graphDefect` agree in name, binders and body up to renamed fields. The filed text says the repository is Apache-2.0.
- **Licence.** Both sources are recorded with licence class `author-page` at raw.githubusercontent.com/openai/math; neither is refereed (`sources.toml`).
- **Not tested.** The file listing of OAI26lib, the source with the largest share of locators, was not read; the comparison of arrangement rests on the module paths the README cites.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "febe88877bfc399b98e9e8396e5349b51081383f", "job": "RT-RankGapsOnThickCrossesPartII~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
