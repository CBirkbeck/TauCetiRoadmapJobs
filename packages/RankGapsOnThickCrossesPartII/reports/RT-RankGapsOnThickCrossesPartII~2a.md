<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41415#issuecomment-7927596629 -->
Red team round 2 pass a (claude) of d554529

Verdict: accepted

**Source independence:** 8 passages compared with 2 sources (the two manuscript bullets with OAI26TCD; 10.1, 10.4, 12.4, 15.2 twice and 15.3 with the docstrings and statements of three OAI26lib files), none shared; largest share OAI26lib, 37 of 52 locators; contents compared with OAI26lib's folders as the Locator lines name them: independent (FrobeniusGraphDetection is split over Layers 10–12, ThickenedCross over Layers 9, 13 and 14, BoundedGerbeExponent over Layers 9 and 15, and the order 8 → 9 → 13 → 14 → 15 with 10 → 11 → 12 → 14 is forced by the `*Needs:*` lines of 9.1, 13.1, 14.1 and 15.3); the repository's full file listing was not read.

**Research link:** The headline targets are the formalised steps (expansion law, push law, score gap, bounded exponent) that the OpenAI formal library (2026) assembles into its exclusion statement for surfaces, the route of the preprint "The Tate conjecture for divisors in positive characteristic" (OpenAI, 2026); rests on the README's Scope and on OAI26lib Exponent.lean, which I read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance and fit for OAI26lib (github.com/openai/math, unrefereed; the stage, vacuum and detection-law declarations and bounded exponent were opened there). Field: mathematics (algebraic geometry and linear algebra). No cited author matches the pull request's author.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Accepted; two small corrections and three format notes, none blocking. Every finding
of round 1 is repaired at this head, and no repair introduced an error. The full pass was run
again: the README (37 sections, Conventions, Scope, contracts), the Lean file (27 declarations) and
the three supplier additions were read whole, every supplier citation was resolved again at the
suppliers' current heads, and the detection law and its three bounds were recomputed on a stage
with a nontrivial filtration, which round 1 had not done.

## The findings of round 1, one by one

| round 1 remark | status | the passage at this head |
|---|---|---|
| pass b, F01 (P1): citations of RankGapsOnThickCrosses §§0.2, 0.3, 0.4, 0.6, 0.8, 0.11, which do not exist | repaired | Conventions, lines 49–54: "(EB)" names the facts "listed in its Convention (iii), which are theorems of SchemeAndStackFoundations §2.11, of the section of SchemeAndStackFoundations Layer 2 on étale direct images along integral morphisms …, and of EtaleCohomologyFoundations §F.0.4". 0.13 (line 135): "belongs in AlgebraicModuliForArithmeticGeometry Layer 1, after its section on regularity for an ample line bundle, with uniform constants". 13.2, 14.2, 14.3, 15.1 and 15.2 cite the sections of SchemeAndStackFoundations by layer and title. No "RankGapsOnThickCrosses §0." or "Layer 0" of the first part remains. Witness: at the head of its open pull request the first part's headings run Conventions, Layers 1–7; its Convention (iii) lists the six facts; its additions are SchemeAndStackFoundations "0.34 Frobenius on line bundles, thickenings and fibres" (clauses (b), (c) as used), "2.26 Étale direct images along integral morphisms: exactness, geometric lifts and stalks", "2.28 Divisor sequences and Euler characteristics along nilpotent ideals", and AlgebraicModuliForArithmeticGeometry "1.8 Regularity for an ample line bundle, with uniform constants", rules (b) and (c) with the hypotheses 0.13 uses |
| pass a, F01 and pass b, F02 (P2): the two manuscript statements in the manuscript's sentences | repaired | Scope, *Comparison with the manuscript*, lines 2138–2154. Compared again with OAI26TCD lines 1315–1326 and 1991–1998: every hypothesis and constant is there (parts (i)–(iii) of Theorem 3.11, P arbitrary, A ∈ ℤ_(>0), C, δ > 0, s → ∞ with s = o(R), thickness ≥ qAR, O(R^(2(q+1))), one row per summand, ≥ 1 − Cs/R and ≤ 1 − δ; and C_*, d ≥ C_*·t⁴, polynomial growth, subexponential lists, η_t ≤ t^(−10)); the longest run of words shared with the source is the formula R^(2(q+1)) and the locator. Display (5.1) is on the printed page 25 (line 1309, between the markers of pages 25 and 26), Corollary 7.2 on page 38 |
| pass a, C01 and pass b, C01: "good pushes" of TwistedBundlesAndHermitianPencils | repaired | the sentence and the Scope bullet are gone; the Conventions bullet *Pushes* ends "The push law of 15.1 is this notion in coordinates." |
| pass a, C02: three `*Needs:*` lines cite a layer where one section is used | not changed, and the reason given holds | the lines of 8.2, 8.5 and 15.1 keep "SchemeAndStackFoundations Layer 0 (its section on …)". The sections are this package's additions, which the supplier on main does not have yet, so a numbered citation there cannot be resolved before the port; the routes, the Dependencies paragraphs and the contracts carry the numbers. Not raised again |
| pass a, C03: the Layer 0 numbering | repaired | line 98: "Layer 0 has the one section 0.13; the numbers 0.1–0.12 are not used in this roadmap." |
| pass a, C04 and pass b, C04: the conic flag cited at §1.4 | repaired | lines 1584 and 2034 cite "RankGapsOnThickCrosses Layer 1, Examples", which has ℙ² over 𝔽̄_p with three conics, d = 4, eight marks and the Frobenius over 𝔽 as tilt |
| pass b, C03: `pair_twist` and `full_twist` located in Twist.lean | repaired | Locator of 12.1: "Pair.lean (pair_twist) and Full.lean (full_twist)"; each file of the library declares its lemma once, and Twist.lean declares neither |
| pass b, C05: the Koszul step taken from inside a proof plan | repaired | 0.13(i), lines 148–158, derives the surjectivity itself; recomputed below |
| pass b, N01: three `*Needs:*` omissions | repaired | 9.5 lists 8.1 and 8.3; 14.2 lists RankGapsOnThickCrosses §2.5; 15.3 lists 15.8 |
| pass a, N01 and pass b, C02: shared ids of the additions | stands as a note | N03 below |
| pass a, N02: proposed names in italics | no change asked | — |

## C01 — The Layer 15 Example calls x^(p₁)u^(p₂) "the monomial basis", but 15.4 fixes u only at the marks

A reader of the last Example of Layer 15 (line 2035) takes u from 15.4, where it is any element of
C⁰(D_(Rn)) "with component a_b at the geometric points centred at each mark". For such a u the
family x^(p₁)u^(p₂) need not be a basis along U_n: with u = 0 at a geometric point away from the
marks the monomials with p₂ ≥ 1 vanish there. This is why the route of 15.4 writes
x^(p₁)u^(p₂) = Σ_j b′_j·U_n^*(C_(jp)) with C invertible at the marks only, and then replaces C by an
invertible A. The Example is true once u is a coordinate along D at every geometric point: on the
Frobenius of a smooth surface over a perfect field the monomials x^a v^b, a, b < R, in local
coordinates are a basis, as in the Check *A basis* of 15.1. Saying so would do: "… and the digit
basis can be taken to be x^(p₁)u^(p₂), p ∈ [R]², for u ∈ C⁰ whose component at each geometric point
is a coordinate along D there, equal to a_b at the marks."

## C02 — The Check of 15.6 bounds the factor 2d by n under the hypothesis d ≤ n

The Check *The size condition is satisfiable* (line 1879) assumes "m, d ≤ n with n ≥ 6" and bounds
the left side by "R·n·n^4·n·n^20", one factor n for each of m, 6n² + n³ (as n^4) and 2d. The last
needs 2d ≤ n, which is what 15.10 assumes (n ≥ 2d) and what 15.3 arranges. The stated bound R·n^26
is true under d ≤ n as well, since (6n² + n³)·2n = 12n³ + 2n⁴ ≤ n⁵ for n ≥ 5 (at n = 6, m = d = 6:
31104 ≤ 46656), so nothing false is said; the hypothesis and the display do not match. Write
"m ≤ n and 2d ≤ n", as in 15.10.

## N01 — The `*Needs:*` line of 15.9 omits 14.2 and 15.6

15.9 assumes "the round gap (14.2)", its route uses the rows clause of 14.2, and its condition 𝔉⁺
is defined from 𝔉 of 15.6; the line lists 15.1, 15.2, 15.7 and 15.8 only (15.8 lists both). Adding
14.2 and 15.6, here and in the Dependencies paragraph, creates no cycle.

## N02 — "Catalogues" in the comparison paragraph are the repertoires of 15.2

The thirteenth difference bullet of Scope (line 2194) says "catalogues of size at most
(h + l + N)^c … (15.2)"; 15.2 and RankTestsAndBlockApproximation §1.1 call them repertoires. One
word for the object would let the reader find it.

## N03 — The ids 0.32, 0.33 and 2.26 of the additions are taken by other open additions

The open pull request of RankGapsOnThickCrosses adds its own §§0.32–0.34 and 2.26–2.29 to
SchemeAndStackFoundations, and two further open pull requests add a §0.32, a §0.33 or a §2.26: the
second to merge renumbers its addition and its citations.

## Verified sound

Counts: 27 Lean declarations read (26 definitions, structures and instances, 1 theorem); 37 README
sections read in full with the Conventions, Scope, Downstream consumers and contracts; 3 supplier
additions read in full; 37 Locator lines (all into OAI26lib) and 15 page locators into OAI26TCD,
of which the 5 touched by the repair were opened again (Theorem 3.11, displays (2.1), (3.2), (5.1),
Theorem 5.1, Corollary 7.2) and 9 library declarations (Stage, Vacuum, Charged, UniformGap,
BoundedExponent, HitsCarrier and Compressed, pair_twist, full_twist); 37 Checks paragraphs read and
those with computable content recomputed; 79 supplier citations of the `*Needs:*` lines resolved
(table below); 24 pinned declarations of the contracts and the additions found under the names and
files given.

### Lean declarations

All in `namespace TauCetiRoadmap.RankGapsOnThickCrossesPartII`. The elaborated type of each was
compared with its README statement; none lost a binder. No Lean was run in this pass.

| declaration | README | context | values on each side | result |
|---|---|---|---|---|
| `Pos`, `Slot`, `Tag`, `Slot.space`, `DetectorTest` with its three instances, `DetectorTest.output`, `DetectorTest.score` | RankTestsAndBlockApproximation §8.1, restated | `{k C : Type} [Field k] [CommRing C] [Algebra k C]`, `{q : ℕ}` | field by field against that roadmap's Lean file at its open head: same fields, same span, same score `finrank / (#ι)^(q+1)`; another namespace, so no shared qualified name | agree |
| `Stage` with its two instances | 10.1 | `(k C : Type) … (q : ℕ)` | `2 ≤ q`, `q = p ^ e` with `CharP k p`, `ideal ^ q = ⊥`, `frob` kills `ideal`, `0 < wt z < q`, `ζ z ∈ ideal ^ wt z`. Instance: char 2, C = k[ε]/(ε²), q = 2 | agree |
| `Stage.fil`, `Stage.IsTwistStable` | 10.1 | stage `s` | `(𝔞^n)^ι`; μ_t·H ⊆ H⁺, μ_t·V ⊆ V | agree |
| `pair`, `pairSpan`, `Stage.frobAt`, `Stage.graph`, `Stage.graphSpan` | 10.2 | | on the stage above with H⁺ = k: Π = k and Γ = k inside C, codimension 1 each | agree |
| `sign`, `Off`, `dropAt`, `Stage.Recovery` | 10.3 | `[Fintype σ]` | pair test with `x 0 (b[i ↦ a]∖0)` and `x i (b[0 ↦ a]∖i)`; graph test with `x i β` at `i`; conclusion in `S.H ⊔ S.V`; σ = ∅ holds | agree |
| `Stage.VacuumStructure`, `.density`, `Stage.Charged` | 10.4 | | span and evaluation for 1 ≤ n ≤ q; with C = 0 independence forces σ = ∅ and density 0 | agree |
| `Stage.branchDim`, `pairDefect`, `Stage.graphDefect`, `Stage.Dominates` | 10.5 | `[Fintype ι₀] [Fintype ι]` | `pairDefect S₀ S₀ ≤ pairDefect (S 0) (S i)` on the two index sets | agree |
| `detection_law` | 12.4 | `[FiniteDimensional k C]`, `ι₀`, `ι` finite and nonempty | one `T` before `ι₀`, `ι`, `S₀`, `V`, `S`; on the instances below 10 + 1 ≤ 11, 7 + 1 ≤ 8, 138 + 1 ≤ 145 | agree; true on the instances |

Headline theorems (Summary): the principal law 8.5, the detection law 12.4, the score gap 14.3,
bounded exponent 15.3, with 8.3, 14.1 and 15.1 named beside them in the Conventions. 12.4 is
stated. The module docstring names the other six with the carriers each lacks (panels, Godement
cochain rings, twisted bundles, boards, levels, frames and letters); a search of the pinned Mathlib
and Tau Ceti found none of them, so none is statable. Nothing in the file is padding: every
definition is used by the statement of `detection_law`. The imports exist at the pin.

### The adversarial pass

Rows new to this round first; then those recomputed from round 1.

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| 12.1(ii), charged bound | stage of the 10.1 Check (char 2, C = k[ε]/(ε²), q = 2, F = constant term, μ = 1, ζ = ε), ι a point, S_i.H = S_i.H⁺ = k, S_i.V = 0 | dim U = 8, 𝒟 = {0, {z}}, tail(2) = 4, tail(1) = 7, 𝔱 = 11; padding = 5 + 8 + 4 + 7 = 24; answers: 3 conditions w(0)_(e_i) + c = 0 from the cross checks, pair and full checks then automatic in char 2, so dim = 16 − 3 = 13; 24 ≤ 13 + 11 | holds with equality | none |
| 12.2, vacuum bound | same stage, S₀ with H = V = H⁺ = k | padding = 5 + 8 + 5 + 8 = 26; cross checks impose nothing, pair checks 2 conditions, full check automatic; answers = 14; 14 + 11 + 1 ≤ 26 | holds with equality | none |
| 12.3 and 12.4 | the two families above (S is charged and dominated: pd = 1 = 1, gd = 1 = 1) | raw(S) = 16 + 6·8 + 6·7 + 14 + 7 = 127, raw(S₀) = 133; 127 + 11 ≤ 133 + 11; ranks 127 + 24 − 13 = 138 and 133 + 26 − 14 = 145; 138 + 1 ≤ 145 | hold | none |
| 12.4 with no twists | toy stage without twists; S₀ with H = V = k, H⁺ = 0; S with H = k, V = 0 | no pair or full checks; ranks 7 + 2 − 1 = 8 and 7 + 1 − 1 = 7; 7 + 1 ≤ 8; S with H = V = 0: rank 1 | holds | none |
| 15.6 Check | n = 6, m = d = 6 | 6·432·12 = 31104 ≤ 6⁶ = 46656 | bound true; hypothesis loose | C02 |
| Layer 15 Example | u = 0 off the marks; u a local coordinate | monomials with p₂ ≥ 1 vanish; x^a v^b a basis of rank R² | true for the second only | C01 |
| 13.1, s(T, w) is a stage | Inf_Q on ℬ_(qA,w); twist μ_2 = 1 | Inf_Q(e^A) = c_Q^A·e^(qA) = 0; μ_2·H ⊆ H⁺ needs M(E) ⊆ M(E(T)), which is 8.4(iii) with the section z^T of expansion 1 | holds | none |
| 14.1 parameters | b ≥ K + C ≥ 1; merged margin | margins in [b, b + 1] fit since b + 1 + qA ≤ 2q(b + 1) + qA ≤ w; merged ≤ 2q(b + 1) | holds | none |
| 14.1 domination | 9.3(iii) with W-detection | dim H = χ + dim ℬ^ι − dim V, so dim_r(σ.H) = nχ + dim ℬ_(rA,w) − dim_r(V_m) | as stated | none |
| 15.3(i) against the detector exclusion | k algebraically closed | k is its own algebraic closure, so the supplier's hypothesis is the recipe exclusion over k; n depends on n₀, q, δ, K₀, #Col, dim C, all fixed by the board and c | κ = 2^n uniform in L, r and the family | none |
| 15.3, content of the definition | G₁ of index [r] and charge g | det G₁ has curvature g^r, so L is not bad at x = r; and g^N = 1 | the content is that κ depends on neither r nor N | none |
| 15.9 and 15.10 | h = RqA, l = n^50, N′ = n^30 | l ≥ d(h + 6) from d(Rm + 6) ≤ n^44; w + h ≤ l from 2n^42 ≤ n^50; (3n^50)^c ≤ n^(52c) ≤ n^K; R² ≤ n^82 | hold | none |
| 15.2, Frobenius rank and the fibre formula | k = K(s), p = 2, e = 1 | rank p²·[k : k^p] = 8; fibre O_x/(u², v²) over k through squares, basis s^a u^b v^c; with 4r in place of 8r no push has that index | as stated; agrees with clause (c) of the supplier's section | none |
| 9.5(b) | g < w; Y marks only | kernel inside π_w(α_Y^g)·𝔖_a(L): at the W marks α_Y = 1 − t is a unit of k[[t]] of horizontal order 0; allowances h·g·2d and h·g·d | holds | none |
| 9.3(ii), detection | N = b + 1 + K + C | orders −b − 1 + N = K + C at Y and w − b − 1 − N ≥ K + C iff w ≥ 2(b + 1 + K + C) | holds | none |
| 9.4(a), (c) | 𝔰 = s_γ^(−1) ∘ (τ_R^♭)^(−1) | 𝔰(β_R(s_γ(u))·x) = s_γ^(−1)(s_γ(u)·(τ^♭)^(−1)x) = u·𝔰(x); tip of 𝔭(z) at (Rb, Rw) is τ^♭((π_w(t^(b+c(p))s_γ z_p))_p) | holds | none |
| 8.2(iii) | general monomial | horizontal order R·h + e(p) with e(p) ∈ [0, R), so [0, Rw) ↔ [0, w); p₂ recovered from (p₁, e) | bijection and identity hold | none |
| 0.13(i), Koszul surjectivity | term j + 1 of the Koszul complex twisted by F ⊗ L^(t+d) | F ⊗ L^(t−jd), so H^j(F ⊗ L^(t−jd)) = 0 for 1 ≤ j ≤ N, that is t ≥ b + Nd with "L-regular at b" meaning vanishing for all n ≥ b (the supplier's definition, no shift) | holds | none |
| 0.13 Check | elliptic curve, L = O(P) | O regular at 1 and not at 0; kernel O(−2P) regular at 3, not at 2 | as stated | none |
| 12.1(i) | N = 1; M = k², F_1 = k(1, 1) | any two subspaces have a common adapted basis; three distinct lines need three vectors | holds; hypothesis needed | none |
| 11.1 Checks | q = 3 over 𝔽₃[ε]/(ε³); q = 4 over 𝔽₂[ε]/(ε²) | ν_0 w = w + v against u_0^(−1) w = w + 2v, v ≠ 0; λ_0² = 0, u_0² = 1 | as stated | none |
| 11.2 and 12.4 on the toy | S₀ and S on a point | raw 10 and 10; padding 2 and 1; answers 1 and 1; ranks 11 and 10 | as stated | none |
| Conventions, sign of L_e | the first part's twisted line of a line bundle, d₀(e)/d₁(e) | a section s of L_e has d₁(s·e) = d₀(s·e); the coordinate s/e^t is a section of L_(H^t); F = d₁(A)·E·d₀(A)^(−1) in 15.7 is the target of the morphism A | consistent with 15.1(ii), 15.7 and 8.4(vi) | none |
| Conventions, constant of a tilt | T^*(x/z) | φ(T^*x)/φ(T^*z) = c_T·x^r/z^r; S^*(c) = c² ≠ c on 𝔽₄ | holds | none |
| 8.3, local ring at a mark | fibre of [y : w] over 0 | rank d with d distinct rational points, so reduced; a_b a uniformiser | holds | none |
| addition: two-lattice sequence | ℙ¹ with S = {∞}, E = O and O(−2·∞); S = {0, ∞}; the double line; S = ∅; the doubled origin | (h⁰, h¹) = (1, 0), (0, 1), (1, 0); kernel k and both cokernel components 0, χ = 1 = χ(O_L(−1)) + χ(O_L); h¹(O(−2)) = 1 against 0; H² ≠ 0 with no f_s | holds; both hypotheses needed | none |
| addition: monomial bases | A[x]/(x⁴), A[x]/(x⁵) with R = 2; x·g(x²), g = y^(−1); 𝔽_p(s) | rank 2 over A[y]/(y²); 5 not divisible by 3; orders −1 ≥ −2 and −1 ≥ −1; rank p·[k : k^p] = p² | holds | none |
| addition: frames | k[t][u]/(u²) over k[t], M = O² | e₁, ue₁, e₂, ue₂ of rank 4; e₁, e₂ alone span rank 2 | holds | none |

### Supplier citations of the sections

Read at: RankGapsOnThickCrosses, RankTestsAndBlockApproximation and
PlanarPricesInPositiveCharacteristic at the heads of their open pull requests;
SchemeAndStackFoundations, AlgebraicModuliForArithmeticGeometry and EtaleCohomologyFoundations on
main, and, for the sections the first part adds to the first two, at the head of the first part's
pull request; this package's own additions in `additions/`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.13 | AlgebraicModuliForArithmeticGeometry Layer 1 (regularity for an ample line bundle) | yes, §1.8 at the first part's head | yes | polarised, L-regular at b without shift, bound; (b) generation; (c) tensor rule, first factor finite locally free |
| 0.13 | SchemeAndStackFoundations §2.6 | yes | yes | finiteness of H⁰ over A, Serre vanishing |
| 8.1 | RankGapsOnThickCrosses §1.1 | yes | yes | Mark_d, axes, D_m, U_z |
| 8.2 | SchemeAndStackFoundations Layer 0 (monomial bases over R-th powers) | yes, this package's addition | yes | clauses (ii), (iii) |
| 8.3 | RankGapsOnThickCrosses §1.2 | yes | yes | split flags, marked points k-rational, rank d of (π, [y : w]), H_x = H |
| 8.3 | RankGapsOnThickCrosses §1.3 | yes | yes | tilts with φ_x, φ, φ(T^*z) = z^r, marked points fixed, over k; T maps D_m into D_n for m ≤ rn |
| 8.3 | RankGapsOnThickCrosses §2.1 | yes | yes | C⁰ as the product of strict henselisations over geometric points with algebraically closed fields |
| 8.4 | RankGapsOnThickCrosses §2.3 | yes | yes | sections, morphisms, tensor, dual, twist |
| 8.5 | RankGapsOnThickCrosses §1.2 | yes | yes | |
| 8.5 | RankGapsOnThickCrosses §2.3 | yes | yes | V(A) of a neutral bundle, frames at geometric points |
| 8.5 | SchemeAndStackFoundations §2.6 | yes | yes | |
| 8.5 | SchemeAndStackFoundations Layer 2 (the two-lattice sequence) | yes, this package's addition | yes | noetherian X, U affine, f_s a nonzerodivisor cutting out the closed point |
| 9.1 | RankTestsAndBlockApproximation §8.1 | yes | yes | slots over a finite-dimensional C |
| 9.1 | RankGapsOnThickCrosses §2.9 | yes | yes | warps, scale, weight; pair warp weight 2, full warp weight 2q |
| 9.3 | RankGapsOnThickCrosses §2.3 | yes | yes | |
| 9.3 | RankGapsOnThickCrosses §2.6 | yes | yes | twisting by L^t turns bound b into b + \|t\| |
| 9.3 | RankGapsOnThickCrosses §6.3 | yes | yes | "bounded by C", nh^i, nχ with value 0 at rank 0 |
| 9.3 | RankGapsOnThickCrosses §7.1 | yes | yes | graph bundles |
| 9.3 | SchemeAndStackFoundations §2.6 | yes | yes | |
| 9.5 | RankTestsAndBlockApproximation §8.2 | yes | yes | words as Kronecker products |
| 9.5 | RankGapsOnThickCrosses §6.4 | yes | yes | correctable at t |
| 10.1 | RankTestsAndBlockApproximation §8.1 | yes | yes | |
| 11.2 | RankTestsAndBlockApproximation §8.1 | yes | yes | terms and coefficients; the full test |
| 12.4 | RankTestsAndBlockApproximation §8.1 | yes | yes | score, 0 for ι empty |
| 13.1 | RankGapsOnThickCrosses §1.3 | yes | yes | q ≥ 2 a power of p = char k |
| 13.2 | RankGapsOnThickCrosses §1.3 | yes | yes | |
| 13.2 | RankGapsOnThickCrosses §6.3 | yes | yes | evaluation-good: sections of H^(3mT), m ≤ 4, A ≤ n ≤ qA; dual sections for t ∈ {x, y, z}; the two H¹ clauses |
| 13.2 | SchemeAndStackFoundations Layer 2 (divisor sequences and Euler characteristics) | yes, §2.28 at the first part's head | yes | sequences on (a + b)D |
| 14.1 | RankGapsOnThickCrosses §2.9 | yes | yes | |
| 14.1 | RankGapsOnThickCrosses §6.3 | yes | yes | vacuum base with data (A, C, ρ) |
| 14.1 | RankGapsOnThickCrosses §7.1 | yes | yes | charged data; ahead, slot and graph clauses; "E_0 is not V" |
| 14.2 | RankGapsOnThickCrosses §1.3 | yes | yes | T_n and the cartesian square |
| 14.2 | RankGapsOnThickCrosses §2.5 | yes | yes | f finite flat of constant rank, Y nonempty |
| 14.2 | RankGapsOnThickCrosses §2.8 | yes | yes | levels, bad at x, weights, calm; (i) |
| 14.2 | RankGapsOnThickCrosses §6.4 | yes | yes | |
| 14.2 | RankTestsAndBlockApproximation §8.1 | yes | yes | |
| 14.2 | SchemeAndStackFoundations Layer 0 (Frobenius on line bundles, thickenings and fibres) | yes, §0.34 at the first part's head | yes | (b) F^(−1)(V(x^m)) = V(x^(m p^e)) |
| 14.3 | RankGapsOnThickCrosses §2.8 | yes | yes | (ii) transport along a synchronised tilt |
| 14.3 | RankGapsOnThickCrosses §2.9 | yes | yes | batches |
| 14.3 | RankGapsOnThickCrosses §3.1 | yes | yes | (vi) ready at t ≥ b + c |
| 14.3 | RankGapsOnThickCrosses §3.3 | yes | yes | (ii)–(v) |
| 14.3 | RankGapsOnThickCrosses §4.1 | yes | yes | the regularisation condition |
| 14.3 | RankGapsOnThickCrosses §4.2 | yes | yes | bound n³ − c for all large n, perfect field |
| 14.3 | RankGapsOnThickCrosses §5.2 | yes | yes | the barrier at (b, n) |
| 14.3 | RankGapsOnThickCrosses §6.2 | yes | yes | (iii): u, m, b, ρ; pool(Q^(n+m), q^n·u + c) for 0 ≤ c ≤ q^n, k algebraically closed |
| 14.3 | RankGapsOnThickCrosses §6.3 | yes | yes | the vacuum statement; pool shadows |
| 14.3 | RankGapsOnThickCrosses §6.4 | yes | yes | k infinite |
| 14.3 | RankGapsOnThickCrosses §7.2 | yes | yes | (iv)–(vi) |
| 14.3 | SchemeAndStackFoundations §2.11 | yes | yes | `finite_pushforward_exact` |
| 14.3 | SchemeAndStackFoundations Layer 2 (étale direct images along integral morphisms) | yes, §2.26 at the first part's head | yes | |
| 14.3 | EtaleCohomologyFoundations §F.0.4 | yes | yes | étale topological invariance for universal homeomorphisms |
| 15.1 | RankGapsOnThickCrosses §2.1 | yes | yes | cofaces d₀, d₁ and the three into C² |
| 15.1 | RankGapsOnThickCrosses §2.2 | yes | yes | L_M = d₀(e)/d₁(e) |
| 15.1 | RankGapsOnThickCrosses §2.3 | yes | yes | |
| 15.1 | RankGapsOnThickCrosses §2.5 | yes | yes | the class represented by B with a morphism f^*B → A bijective on C⁰ |
| 15.1 | SchemeAndStackFoundations Layer 2 (étale direct images along integral morphisms) | yes | yes | the stalk clause |
| 15.1 | SchemeAndStackFoundations Layer 0 (frames of finite locally free direct images) | yes, this package's addition | yes | |
| 15.2 | RankGapsOnThickCrosses §1.2 | yes | yes | |
| 15.2 | RankGapsOnThickCrosses §2.3 | yes | yes | |
| 15.2 | RankGapsOnThickCrosses §2.8 | yes | yes | calm; (i) |
| 15.2 | RankTestsAndBlockApproximation §1.1 | yes | yes | repertoires and size |
| 15.2 | RankTestsAndBlockApproximation §1.3 | yes | yes | approximable with error e |
| 15.2 | SchemeAndStackFoundations §0.29 | yes | yes | the two Tau Ceti declarations exist at the pin |
| 15.2 | SchemeAndStackFoundations Layer 0 (Frobenius on line bundles, thickenings and fibres) | yes | yes | (b), (c) |
| 15.3 | RankGapsOnThickCrosses §2.8 | yes | yes | |
| 15.3 | RankTestsAndBlockApproximation §4.1 | yes | yes | Euc(k) |
| 15.3 | RankTestsAndBlockApproximation §6.2 | yes | yes | (a) for k infinite with Euc(k) |
| 15.3 | RankTestsAndBlockApproximation §8.7 | yes | yes | (b), every sign and vault |
| 15.3 | PlanarPricesInPositiveCharacteristic §6.4 | yes | yes | (c), over every field |
| 15.4 | RankGapsOnThickCrosses §1.3 | yes | yes | T_n of rank r² |
| 15.6 | RankTestsAndBlockApproximation §8.2 | yes | yes | vault: act, chart, vac, N, N⁺, e; good at n |
| 15.7 | RankGapsOnThickCrosses §2.3 | yes | yes | isomorphisms |
| 15.7 | RankTestsAndBlockApproximation §8.2 | yes | yes | G(z) = u·1 + Σ v(a)·L(z, a) |
| 15.8 | RankTestsAndBlockApproximation §1.7 | yes | yes | light at (K₀, n): one repertoire of size ≤ n^(K₀), one σ, error n^(−30) |
| 15.8 | RankTestsAndBlockApproximation §8.2 | yes | yes | working detector: #I ≤ n^(K₀), 0 < \|d\| < 2^n |
| 15.9 | RankGapsOnThickCrosses §2.8 | yes | yes | |
| 15.9 | RankTestsAndBlockApproximation §1.7 | yes | yes | |
| Scope (prose) | AlgebraicCurves §4.2 | yes, on main | yes | i(D) = dim A_F/(A_F(D) + F) |
| Scope (prose) | ArithmeticTensorPricesPartII §8.1; PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | the inputs (a)–(e) with their locators; local certificates on the maps of that §8.1 |

The additions. §0.32 and §0.33 continue Layer 0 of SchemeAndStackFoundations after its last unit
§0.31, and §2.26 continues Layer 2 after §2.25; the supplier on main mentions none of the three
ids. Each is stated in the supplier's generality, cites only sections of the supplier (§§0.4, 0.8,
2.6, 2.7, which exist and state what is used) and pinned declarations, carries no record line and
no gap, and the three Stacks locators of §2.26 occur in the supplier's README. A search by object
of main, of the open heads and of the first part's own additions (its §0.32 states fibres, the
projection formula, ranks and duality of direct images, not frames) found no second owner. 0.13
stays in this roadmap with the sentence naming where it belongs, because the section it rests on is
not on main.

The dependency check: `depcheck: 70 roadmaps, 258 edges, 0 problem(s)`. The section check:
`sections: 0 finding(s)`, with RankGapsOnThickCrosses, RankTestsAndBlockApproximation and
PlanarPricesInPositiveCharacteristic read at the heads of their open pull requests.

Policy: no pull-request number, process word, `lemma`, `set_option`, machine path or line locator
of a source in the README, the Lean file or the additions; the pull request changes only the
package folder.

Ownership against open work: no roadmap on main, open pull request or package on the board states
jets and bands, stages, the detection law, symbols, the score gap, frames and letters or bounded
exponent; TwistedBundlesAndHermitianPencils at its open head has neither frames nor carriers. The
consumers named as proposed (two further parts of that roadmap and
DivisorClassesOnSurfacesOverFiniteFields) are not in the merge order and are cited as consumers
only.

Filed text: 16 sections compared (Scope, statuses, Owned elsewhere, Conventions, §§8–16, Why it matters, Known sources, Licence); departures: none

Notes on that line. The repair changed where citations point and how §16(a) is worded, not what
is stated. "The class (EB) of its Conventions (iii)" (Owned elsewhere, board issue 40651) is now
carried as filed. The Frobenius of §14(b), filed with a pointer to the first part's fourth layer,
is cited at the section of SchemeAndStackFoundations that the first part's §4.1 itself cites for
it. The rows `corrected: FT1`, `FT2` and `FT4` of the package's report were checked on their
instances (the constant of a tilt on 𝔽₄; rank 8 against 4 for [k : k^p] = 2; "Y noetherian" unused)
and are no departures. In 14.1 "all finite ι₀" replaces the filed "nonempty finite ι₀"; the two
say the same, since a vacuum base with ρ > 0 has nonempty index. All sixteen items of §16(b) are
carried, one bullet each. 15.3(ii) and 0.13 are beyond the filed text.

Source independence: 8 passages compared with 2 sources (the two manuscript bullets with OAI26TCD; 10.1, 10.4, 12.4, 15.2 twice and 15.3 with the docstrings and statements of three OAI26lib files), none shared; largest share OAI26lib, 37 of 52 locators; contents compared with OAI26lib's folders as the Locator lines name them: independent (FrobeniusGraphDetection is split over Layers 10–12, ThickenedCross over Layers 9, 13 and 14, BoundedGerbeExponent over Layers 9 and 15, and the order 8 → 9 → 13 → 14 → 15 with 10 → 11 → 12 → 14 is forced by the `*Needs:*` lines of 9.1, 13.1, 14.1 and 15.3); the repository's full file listing was not read.

Research link: The headline targets are the formalised steps (expansion law, push law, score gap, bounded exponent) that the OpenAI formal library (2026) assembles into its exclusion statement for surfaces, the route of the preprint "The Tate conjecture for divisors in positive characteristic" (OpenAI, 2026); rests on the README's Scope and on OAI26lib Exponent.lean, which I read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance and fit for OAI26lib (github.com/openai/math, unrefereed; the stage, vacuum and detection-law declarations and bounded exponent were opened there). Field: mathematics (algebraic geometry and linear algebra). No cited author matches the pull request's author.

## Not verifiable

- The routes marked "outlined" (9.3(iv), 12.2, 13.2(ii), 14.3) name steps carried by proofs of the
  formal library. The steps written in the README were checked, and 12.2 was confirmed on two
  instances; the library's proofs were not read and nothing was built.
- `detection_law` in general rests on 11.2 and 12.1–12.3; it was computed on four families over
  two stages and no gap was found in the routes.
- OAI26lib LaurentJets/PrincipalProof.lean (Locator of 8.5) is not among the texts held, so that
  file name was not opened. The other Locator lines were taken from round 1 except the files named
  above.
- The first part and the two rank-test roadmaps are open pull requests: their section numbers, and
  the titles of the sections the first part adds to SchemeAndStackFoundations and
  AlgebraicModuliForArithmeticGeometry, can still change before they merge.
- No Lean was run; the elaborated types were read as recorded for this head, where the Lean file
  is unchanged since the package was made.

## Source issues

- **Gap** in OAI26lib at JetCompression/Spec.lean, HitsCarrier: the source says a hit examines neutral bundles whose index has r·(char k^e)² elements, for every field of prime characteristic; it should be r·(p²·[k : k^p])^e elements, or k perfect; affects a stated result.

## For the human reviewers

- **Licence.** `Suggested.lean` follows openai/math, lean/OAI/AlgebraicGeometry/FunctionFieldBSD/FrobeniusGraphDetection/Spec.lean and Test.lean: `Stage`, `Recovery`, `Charged`, `Slot`, `Tag` agree in name, binders and statement shape. `sources.toml` records Apache-2.0.
- **Licence.** Both sources are recorded with licence class `author-page` at raw.githubusercontent.com/openai/math; neither is refereed (`sources.toml`).
- **Not tested.** The file listing of OAI26lib, the source with the largest share of locators, was not read; the comparison of arrangement rests on the module paths of the 37 Locator lines.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "d554529b008323eea4c3a744014fa59e72d56a1e", "job": "RT-RankGapsOnThickCrossesPartII~2a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
