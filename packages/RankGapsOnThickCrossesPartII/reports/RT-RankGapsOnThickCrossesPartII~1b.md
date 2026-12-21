<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41415#issuecomment-7925101494 -->
Red team round 1 pass b (claude) of febe888

Verdict: needs_changes

**Source independence:** 8 passages compared with 2 sources (the two paragraphs on OAI26TCD; the docstrings of six OAI26lib files against 10.1–10.4, 14.2, 15.1–15.3 and 8.5), 2 shared (R02); largest share OAI26lib, 37 of 37 Locator lines; contents compared with OAI26lib's folders: independent (its FrobeniusGraphDetection is split over Layers 10–12, ThickenedCross over Layers 9, 13 and 14, BoundedGerbeExponent over Layers 9 and 15; the order 8 → 9 → 13 → 14 → 15 and 10 → 11 → 12 → 14 is forced by the `*Needs:*` lines of 9.1, 13.1, 14.1 and 15.3).

**Research link:** 14.3 and 15.3 are, in the library's form, two of the inputs (MasterGap, and the bounded exponent behind Synthesis.exclusion) of the surface statement SurfaceTate.Exclusion of OpenAI's formal library (2026) accompanying its preprint on the Tate conjecture for divisors in positive characteristic; README "Relation to the library's assembly" and OAI26lib Assembly/TateSurface.lean, which I read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for OAI26lib (github.com/openai/math, commit 25d68c0, unrefereed), whose classes PrincipalLaw, DetectionLaw, MasterGap and definition BoundedExponent carry the four headlines (names found in its files). Field: algebraic geometry. No cited author matches the pull request's author.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P1) The first part has no §0.2, §0.3, §0.4, §0.6, §0.8 or §0.11: every citation of its Layer 0 points at a section that does not exist

   An implementer who opens RankGapsOnThickCrosses to find "(EB), §0.2", "uniform regularity, §0.4(b)
   and (c)", "divisor sequences, §0.6" or "Frobenius on thickenings, §0.8(b), (c)" finds nothing: the
   first part, as packaged on the board (`packages/RankGapsOnThickCrosses/README.md`, the submission
   that is on the board's main branch), goes from its Conventions straight to "Layer 1: Boards", and
   its sections are 1.1–1.5, 2.1–2.10, 3.1–3.3, 4.1–4.2, 5.1–5.2, 6.1–6.4 and 7.1–7.2. Its former
   general inputs are now sections of other roadmaps, listed in its table "Where the inputs of each
   section are stated". The package's own check of these citations was made against the first part's
   design text (`packages/RankGapsOnThickCrosses/design/README.md`, which did have a Layer 0), not
   against its package. The dependency and section checks cannot see this, because the first part is
   neither on main nor an open pull request.

   Where each cited section's content is now, read in the first part and in its supplier additions:

   | cited here | where the content is at the first part's head | used here in |
   |---|---|---|
   | RankGapsOnThickCrosses §0.2 ((EB)) | its Convention (iii), which names SchemeAndStackFoundations §2.11, the first part's addition to SchemeAndStackFoundations Layer 2 on étale direct images along integral morphisms (stalk clause: *finite_pushforward_stalk*), and EtaleCohomologyFoundations §F.0.4 | Conventions (line 49); 14.3 Needs (1563, 1575); 15.1 route and Needs (1606, 1643, 2016); contracts (2234) |
   | §0.3 (geometric points indexing the cochain rings) | its §2.1 and Convention (i) | Conventions (65); contracts (2232) |
   | §0.4, rules (b), (c) and the Koszul step | AlgebraicModuliForArithmeticGeometry Layer 1, the first part's addition "Regularity for an ample line bundle, with uniform constants" (§1.8 there): (b) generation, (c) tensor rule | 0.13 (133, 144–146, 155, 170, 181); Scope (2044–2046); contracts (2234) |
   | §0.6 (divisor sequences) | SchemeAndStackFoundations Layer 2, the first part's addition "Divisor sequences and Euler characteristics along nilpotent ideals" (§2.28 there) | 9.5 (738, 763, 782); 13.2 Needs (1387, 1397); contracts (2235) |
   | §0.8, (b) and (c) (Frobenius on thickenings) | SchemeAndStackFoundations Layer 0, the first part's addition "Frobenius on line bundles, thickenings and fibres" (§0.34 there): (b) the cartesian square, (c) the fibre | 14.2 (1492, 1505, 1574); 15.2 (1684, 1693, 1709, 1719, 2017); contracts (2235–2236) |
   | §0.11 (detection of cohomology on thickenings) | AlgebraicModuliForArithmeticGeometry Layer 1, the first part's addition "Detection of cohomology on thickenings" (§1.10 there) | named only to explain the numbering: Section numbers (94–95), Layer 0 opening (126–127) |

   The smallest repair is to repoint each citation, in the form the first part itself uses for these
   sections: on a `*Needs:*` line "SchemeAndStackFoundations Layer 0 (its section on Frobenius on line
   bundles and thickenings)", in a Dependencies paragraph and in the contracts the number; and "(EB)
   names the facts of its Convention (iii)", which is also what the filed text says (its "Owned
   elsewhere" paragraph, board issue 40651: "the class (EB) of its Conventions (iii)"). Three sentences
   then change with it:

   - 0.13 opens "This section belongs in RankGapsOnThickCrosses Layer 0, beside §0.4", and Scope
     repeats it. There is no such layer. Its subject is regularity for an ample line bundle, whose
     owner is now AlgebraicModuliForArithmeticGeometry Layer 1; say that it belongs there, beside the
     regularity section, and cite that section's rules (b) and (c).
   - The Section-numbers bullet and the opening of Layer 0 justify "cited by number only" by "a §0.11
     of its own" in the first part. That sentence is now false; drop the clause (the numbers 0.11 and
     0.12 are simply unused here).
   - `## Exact supplier contracts` needs an entry for AlgebraicModuliForArithmeticGeometry (the
     regularity section, used in 0.13) and entries for the two SchemeAndStackFoundations sections above
     (used in 9.5, 13.2, 14.2 and 15.2), in place of the §0.x items under "From
     TauCetiRoadmap.RankGapsOnThickCrosses".

   I checked the repair on the instances that refuted the original: AlgebraicModuliForArithmeticGeometry
   §1.8 at the first part's head states (b) "M ⊗ L^t is globally generated for all t ≥ b + C" and (c)
   "M ⊗ N is L-regular at a + b + C" with the hypotheses 0.13 uses (M finite locally free, N coherent);
   SchemeAndStackFoundations §0.34(b) states F^(−1)(V(x^m)) = V(x^(m p^e)) with the cartesian square
   and (c) the fibre M_x/𝔪_x^([p^e])M_x with κ(x) acting through p^e-th powers, which is what 15.2's
   route and Check use; §2.28 states the sequences 0 → M|_(bD) ⊗ O(−aD) → M → M|_(aD) → 0 that 9.5(b)
   names. All other citations of the first part (§§1.1–1.4, 2.1–2.3, 2.5, 2.6, 2.8, 2.9, 3.1, 3.3, 4.1,
   4.2, 5.2, 6.2–6.4, 7.1, 7.2) exist there and state what is used (table below).

2. **F02** (P2) The paragraph recording the manuscript's Theorem 5.1 follows the source's sentence clause by clause, 35 consecutive words of it unchanged, and the one on Corollary 7.2 follows its source the same way

   The roadmap is published under the project's licence and says the two results are "recorded here in
   our words"; they are not. In Scope and ownership, "Comparison with the manuscript" (lines
   2105–2113), the run "with the following property. Let s → ∞ and let R run through powers of q with
   s/R → 0. If the frames have thickness d ≥ qAR, then for all sufficiently large t there is a test of
   the form" is the source's own (OAI26TCD lines 1317–1320, 35 consecutive words, symbols counted as
   words), and the sentences before and after it keep the source's order of clauses with single words
   exchanged ("depending only on the fixed geometry and the uniform bounds" is another 10 shared
   words). The paragraph on Corollary 7.2 (lines 2114–2119) keeps the order and most of the wording of
   OAI26TCD lines 1991–1997 (longest shared run about 15 words, "vanish on a common subspace of
   relative codimension at most η_t ≤ t^(−10) as in … Definition 2.3(iii)"). The formulas are forced;
   the sentences are not. A rewrite that keeps every hypothesis and constant:

   > *Its Theorem 5.1 (p. 25).* The hypotheses are parts (i)–(iii) of its Theorem 3.11 (p. 21); the
   > power P of q shared by the symbols of a level is arbitrary, and no constant depends on it. The
   > conclusion is a rank gap for one family of tests. The geometry and the bounds fix a positive
   > integer A and positive reals C and δ. Take R among the powers of q and s growing with s = o(R),
   > and frames at least qAR thick. Then every large t carries a test of the shape of its display (2.1)
   > (p. 9), written in the letters of its display (3.2) (p. 19), on a workspace of dimension
   > O(R^(2(q+1))), each summand having its letters other than the identity in a single row. Its rank
   > fraction is ≥ 1 − Cs/R on the zero-sum arrays (ξ = 0) and ≤ 1 − δ on the charged ones (ξ̄ ≠ 0).
   >
   > *Its Corollary 7.2 (p. 38).* With the same geometry and bounds, suppose t^(−1)·log dim M_t is
   > bounded above, P being again any power of q shared by the symbols of each level. For some
   > C_* > 0, conditions (i)–(iv) of its Theorem 3.11 are then incompatible along every sequence of
   > thicknesses d ≥ C_*·t⁴ of at most polynomial growth. Condition (iv) may be relaxed to lists and
   > block dimensions of subexponential size, if for each symbol the errors of the coefficients are
   > zero on one subspace whose relative codimension is at most η_t ≤ t^(−10) (its Definition
   > 2.3(iii), p. 8).

   I checked the rewrite against the source's hypotheses and constants: A ∈ ℤ_(>0), C, δ > 0,
   independence of P, s/R → 0, d ≥ qAR, O(R^(2(q+1))), one row per summand, the two rank fractions;
   and for the corollary the bound on t^(−1)·log dim M_t, C_*·t⁴, polynomial growth, subexponential
   lists, η_t ≤ t^(−10).

**Summary.** Two findings, five small corrections and one format note. The mathematics I recomputed
(the tables below) held everywhere I tested it, and `detection_law` says what README 12.4 says. The
blocking defect is on the supplier side: the first part has no Layer 0 at its current head, and this
package still cites its §§0.2, 0.3, 0.4, 0.6, 0.8 and 0.11 on 30 lines. The second finding is the
wording of the paragraph that records the manuscript's Theorem 5.1 and Corollary 7.2.

## C01 — "The push law of good pushes in TwistedBundlesAndHermitianPencils" names a notion that roadmap does not have

The Conventions (lines 79–80) and Scope ("Good pushes", lines 2092–2094) tell the reader that
TwistedBundlesAndHermitianPencils has a different "push law of good pushes". At its open head that
roadmap has no push law and no good pushes: the word "push" occurs there only in "pushforward" (of
cycles, in its 2.3, and `finite_pushforward_exact`), and a search of every roadmap on main and
every open roadmap pull request for "good push" or "push law" finds nothing. The sentence comes
from the triage note, which had the library's HermitianEndpoint folder in mind. Either drop the two
sentences, or say that the name "push law" is also used in OAI26lib's HermitianEndpoint for another
notion, which no roadmap states.

## C02 — The three additions take ids that other additions to SchemeAndStackFoundations also take: the second to merge renumbers its addition and its citations

`additions.json` gives the two-lattice sequence the id 2.26 and the monomial bases and frames the
ids 0.32 and 0.33, the next free ids on main (Layer 0 ends at 0.31, Layer 2 at 2.25). The first
part's package, which is earlier in the merge order, adds 0.32, 0.33, 0.34 and 2.26–2.29 to the same
layers (0.32 "Fibres, the projection formula, ranks and duality of direct images…", 2.26 "Étale
direct images along integral morphisms…"), and two open pull requests add a 0.32, a 0.33 and a 2.26
of their own. One consequence for the text: once R01 is repaired, "SchemeAndStackFoundations §2.26"
would mean the first part's étale direct images in the (EB) citations and this package's two-lattice
sequence in 8.5, so the two must not both be written with that number.

## C03 — The locator of 12.1 puts `pair_twist` and `full_twist` in Twist.lean; they are in Pair.lean and Full.lean

A reader who opens OAI26lib FrobeniusGraphDetection/Twist.lean for the two lemmas named after it in
the Locator of 12.1 does not find them: `pair_twist` is declared in Pair.lean and `full_twist` in
Full.lean of the same folder (OAI26lib, Pair.lean line 288 and Full.lean line 191 of the cached
texts). Write "Pair.lean (pair_twist) and Full.lean (full_twist)". The other 237 declaration names
of the 37 Locator lines are in the files named.

## C04 — Two Examples send the reader to "RankGapsOnThickCrosses §1.4" for the conic board, which is not there

Layer 14's Example cites "RankGapsOnThickCrosses §1.4 Examples" and Layer 15's "the conic flag of
RankGapsOnThickCrosses §1.4" (lines 1568 and 2011). §1.4 of the first part has no Examples, and its
Check treats the coordinate flag of ℙ², which it says is no panel (D is a line). The conic panel is
in the Checks of its §§1.2 and 1.3 and in the Examples of its Layer 1, where the board on it comes
from §1.4(ii). Cite "RankGapsOnThickCrosses Layer 1, Examples".

## C05 — 0.13(i) takes the surjectivity H⁰(L^d) ⊗ H⁰(F ⊗ L^t) → H⁰(F ⊗ L^(t+d)) from "the Koszul step" of the regularity section, which is a step of that section's proof plan and not one of its stated rules

The route of 0.13(i) cites rule (b) for generation and "the Koszul step" for the surjectivity with a
threshold t ≥ b + C′ uniform in F. In the regularity section the stated rules are (a)–(g); the
surjectivity "once t ≥ b + (N + 1)d" appears only under "For the proof". The same section's step
"Regular resolutions" also shows that the kernel is regular at a + C″, which is most of 0.13(i). So
0.13(i) rests on unstated steps of its supplier. Either write the two lines that derive the
surjectivity from the exactness of the Koszul complex of the sections of L^d (as that step does), or
say that (i) is the regular-resolution step of that section, stated as a result.

## N01 — Three `*Needs:*` lines omit a section their route uses

15.3(i) uses the condition Ω "of 15.8" and lists 15.9 but not 15.8; 9.5 uses 8.1(b) in (a) and
8.3(ii) in (e) and lists neither 8.1 nor 8.3; 14.2 defines vacuum pushes by the pushes of the
Conventions, which rest on RankGapsOnThickCrosses §2.5, not listed. None creates a cycle.

## Supplier citations of the sections

One row for each roadmap section cited on a `*Needs:*` line. RankGapsOnThickCrosses was read at its
package on the board's main branch, RankTestsAndBlockApproximation and
PlanarPricesInPositiveCharacteristic at the heads of their open pull requests,
SchemeAndStackFoundations on main and, for the three additions, in `additions/`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.13 | RankGapsOnThickCrosses §0.4 | **no** | no | R01: the content is at AlgebraicModuliForArithmeticGeometry §1.8 |
| 8.1 | RankGapsOnThickCrosses §1.1 | yes | yes | flags, axes, D_n, Mark_d |
| 8.2 | SchemeAndStackFoundations Layer 0 (its section on monomial bases over R-th powers) | yes, as this package's addition (id 0.32) | yes | clauses (ii) and (iii); see C02 on the id |
| 8.3 | RankGapsOnThickCrosses §1.2 | yes | yes | panels, marked points, (π,[y:w]) finite flat of rank d, H_x = H |
| 8.3 | RankGapsOnThickCrosses §1.3 | yes | yes | tilts with φ_x and φ, boards, T_n and the cartesian square |
| 8.3 | RankGapsOnThickCrosses §2.1 | yes | yes | cochain rings over geometric points with algebraically closed fields |
| 8.4 | RankGapsOnThickCrosses §2.3 | yes | yes | twisted bundles, sections, morphisms, V(A) |
| 8.5 | RankGapsOnThickCrosses §1.2 | yes | yes | panels, marked points |
| 8.5 | RankGapsOnThickCrosses §2.3 | yes | yes | twisted bundles, sections, V(A) |
| 8.5 | SchemeAndStackFoundations §2.6 | yes | yes | `ample_serre_vanishing`, finiteness over the base |
| 8.5 | SchemeAndStackFoundations Layer 2 (its section on the two-lattice sequence) | yes, as this package's addition (id 2.26) | yes | see C02 on the id |
| 9.1 | RankTestsAndBlockApproximation §8.1 | yes | yes | slots, tags, detector tests, output, rank, score; stated there for finite-dimensional C |
| 9.1 | RankGapsOnThickCrosses §2.9 | yes | yes | warps, weight, pair and full warps |
| 9.3 | RankGapsOnThickCrosses §2.3 | yes | yes | sections and products |
| 9.3 | RankGapsOnThickCrosses §2.6 | yes | yes | a twist by L^t turns bound b into b + \|t\| |
| 9.3 | RankGapsOnThickCrosses §6.3 | yes | yes | "bounded by c", nh^i |
| 9.3 | RankGapsOnThickCrosses §7.1 | yes | yes | graph bundles |
| 9.3 | SchemeAndStackFoundations §2.6 | yes | yes | finiteness and vanishing above the dimension |
| 9.5 | RankTestsAndBlockApproximation §8.2 | yes | yes | words as Kronecker products |
| 9.5 | RankGapsOnThickCrosses §0.6 | **no** | no | R01: the content is at SchemeAndStackFoundations §2.28 |
| 9.5 | RankGapsOnThickCrosses §6.4 | yes | yes | correctable rows |
| 10.1 | RankTestsAndBlockApproximation §8.1 | yes | yes | slots; README 10 says "here for any C" |
| 11.2 | RankTestsAndBlockApproximation §8.1 | yes | yes | terms and coefficients of a detector test |
| 12.4 | RankTestsAndBlockApproximation §8.1 | yes | yes | score |
| 13.1 | RankGapsOnThickCrosses §1.3 | yes | yes | q ≥ 2 a power of p = char k |
| 13.2 | RankGapsOnThickCrosses §0.6 | **no** | no | R01: the content is at SchemeAndStackFoundations §2.28 |
| 13.2 | RankGapsOnThickCrosses §1.3 | yes | yes | boards |
| 13.2 | RankGapsOnThickCrosses §6.3 | yes | yes | evaluation-goodness; first clause: H^(3mT), m ≤ 4, A ≤ n ≤ qA |
| 14.1 | RankGapsOnThickCrosses §2.9 | yes | yes | pair warp weight 2, full warp weight 2q |
| 14.1 | RankGapsOnThickCrosses §6.3 | yes | yes | vacuum base with data (A, C, ρ) |
| 14.1 | RankGapsOnThickCrosses §7.1 | yes | yes | charged data, ahead with twist T; "E_0 is not V" |
| 14.2 | RankGapsOnThickCrosses §0.8 | **no** | no | R01: the content is at SchemeAndStackFoundations §0.34 |
| 14.2 | RankGapsOnThickCrosses §1.3 | yes | yes | the restrictions T_n |
| 14.2 | RankGapsOnThickCrosses §2.8 | yes | yes | levels, badness, calm from a weight |
| 14.2 | RankGapsOnThickCrosses §6.4 | yes | yes | correctable at t |
| 14.2 | RankTestsAndBlockApproximation §8.1 | yes | yes | detector tests and scores |
| 14.3 | RankGapsOnThickCrosses §0.2 | **no** | no | R01: (EB) is its Convention (iii) |
| 14.3 | RankGapsOnThickCrosses §2.8 | yes | yes | (ii) transport along a synchronised tilt |
| 14.3 | RankGapsOnThickCrosses §2.9 | yes | yes | batches; a member of weight 0 is bounded on X (one plain position) |
| 14.3 | RankGapsOnThickCrosses §3.1 | yes | yes | (vi) readiness from a bound |
| 14.3 | RankGapsOnThickCrosses §3.3 | yes | yes | (ii)–(v) compression and motions |
| 14.3 | RankGapsOnThickCrosses §4.1 | yes | yes | the regularisation condition |
| 14.3 | RankGapsOnThickCrosses §4.2 | yes | yes | bound n³ − c for all large n, perfect field |
| 14.3 | RankGapsOnThickCrosses §5.2 | yes | yes | the barrier |
| 14.3 | RankGapsOnThickCrosses §6.2 | yes | yes | (iii): u, m, b, ρ; pool(Q^(n+m), q^n·u + c) for 0 ≤ c ≤ q^n |
| 14.3 | RankGapsOnThickCrosses §6.3 | yes | yes | pool shadows; the vacuum statement |
| 14.3 | RankGapsOnThickCrosses §6.4 | yes | yes | correction, k infinite |
| 14.3 | RankGapsOnThickCrosses §7.2 | yes | yes | (iv)–(vi) |
| 15.1 | RankGapsOnThickCrosses §0.2 | **no** | no | R01: (EB) is its Convention (iii) |
| 15.1 | RankGapsOnThickCrosses §2.1 | yes | yes | cofaces |
| 15.1 | RankGapsOnThickCrosses §2.2 | yes | yes | L_e from generators of the stalks |
| 15.1 | RankGapsOnThickCrosses §2.3 | yes | yes | sections, neutrality |
| 15.1 | RankGapsOnThickCrosses §2.5 | yes | yes | f_* of a class, Y nonempty |
| 15.1 | SchemeAndStackFoundations Layer 0 (its section on frames of finite locally free direct images) | yes, as this package's addition (id 0.33) | yes | see C02 on the id |
| 15.2 | RankGapsOnThickCrosses §0.8 | **no** | no | R01: the content is at SchemeAndStackFoundations §0.34 |
| 15.2 | RankGapsOnThickCrosses §1.2 | yes | yes | panels |
| 15.2 | RankGapsOnThickCrosses §2.3 | yes | yes | sections |
| 15.2 | RankGapsOnThickCrosses §2.8 | yes | yes | calm; (i) |
| 15.2 | RankTestsAndBlockApproximation §1.1 | yes | yes | repertoires and their size |
| 15.2 | RankTestsAndBlockApproximation §1.3 | yes | yes | approximable with error e |
| 15.2 | SchemeAndStackFoundations §0.29 | yes | yes | the two Tau Ceti declarations exist at the pin |
| 15.3 | RankGapsOnThickCrosses §2.8 | yes | yes | levels; (i) |
| 15.3 | RankTestsAndBlockApproximation §4.1 | yes | yes | Euc(k) |
| 15.3 | RankTestsAndBlockApproximation §6.2 | yes | yes | the recipe exclusion; (a) from Euc(k) and k infinite |
| 15.3 | RankTestsAndBlockApproximation §8.7 | yes | yes | (b), given the recipe exclusion over an algebraic closure |
| 15.3 | PlanarPricesInPositiveCharacteristic §6.4 | yes | yes | (c): a price system on ℝ² with Euclidean wires over every field |
| 15.4 | RankGapsOnThickCrosses §1.3 | yes | yes | U_n finite flat of rank R² |
| 15.6 | RankTestsAndBlockApproximation §8.2 | yes | yes | vaults and goodness at n |
| 15.7 | RankGapsOnThickCrosses §2.3 | yes | yes | isomorphisms of twisted bundles |
| 15.7 | RankTestsAndBlockApproximation §8.2 | yes | yes | affine reading u·1 + Σ v(a)·L(z, a) |
| 15.8 | RankTestsAndBlockApproximation §1.7 | yes | yes | lightness at (K₀, n) |
| 15.8 | RankTestsAndBlockApproximation §8.2 | yes | yes | working detectors: 0 < \|d\| < 2^n, #ι = #I·#B′ |
| 15.9 | RankGapsOnThickCrosses §2.8 | yes | yes | calm; (i) |
| 15.9 | RankTestsAndBlockApproximation §1.7 | yes | yes | one repertoire of size ≤ n^K₀, one σ, error n^(−30) |

Citations in prose: AlgebraicCurves §4.2 (Scope) exists on main and states
i(D) = dim A_F/(A_F(D) + F); ArithmeticTensorPricesPartII §8.1 exists at its open head;
TwistedBundlesAndHermitianPencils is C01.

## The adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.13 Check (elliptic curve, L = O(P)) | t = 1, 2; n = 2, 3 | h⁰(O(P)) = 1, section vanishes at P; kernel at t = 2 is O(−2P); H¹(O((n−2)P)) = k at n = 2, 0 at n = 3 | as stated | none |
| 0.13(ii) on ℙ¹ | a = 0, a general | Hom(O(−a), O(a)) = forms of degree 2a = Σ g_i h_i, a + 1 monomials h_i | holds | none |
| Conventions, constant of a tilt | composite T∘S; Q^e; 𝔽₄ | c_(T∘S) = S^*(c_T)·c_S^r; c_1 = c, c_2 = c^(1+q), c_3 = c^(1+q+q²); c² ≠ c for a generator of 𝔽₄^× | holds | none |
| 8.1 bands | ℬ_(2,3)({∗}); w = 1 | basis 1, t, t², x/t, x, xt: 6 = 2·3; π_1(t^(−1)) = π_1(t) = 0, π_1(1) = 1 | as stated | none |
| 8.1(d), Check on β_R | char 3, R = 3 and 2 | (1 − t)³ = 1 − t³; 1 − t² ≠ 1 − 2t + t² | as stated | none |
| 8.2(ii) horizontal clause | R = 2, p = (1,1), f_p = t^(−1); general p | τ_2(f) = x·t^(−1), order 0; f_p order −1 = 0 − c(p); order of the p-term R(a+b) + p₁ + p₂ | holds with the shift c(p) | none |
| 8.2(iii) | n = 0; n = w = 1, #S = 2 | zero ring, 0 = 0; 4·1·1·2 = 8 = 2·2·2; e(p) = p₁ + p₂ − R·c(p) ∈ [0, R) bijective in p₂ | holds | none |
| 8.3 local ring at a mark | fibre of [y:w] over a_b = 0 | rank d, contains d distinct rational points, so reduced; O_(D,p) a DVR with uniformiser a_b; basis x^i a_b^j of O_(D_n,p)/(a_b^m), length nm | holds | none |
| 8.3(ii) | e_n(a_b) off its side; e_2(x·w) | y + w = 1 at points of U_z, so 1 − t; x(1 − t) and x·t | as stated | none |
| 8.3(iv), last clause | r not a power of char k | β_r(1 − t) = 1 − t^r ≠ (1 − t)^r, but then no tilt of scale r exists on a panel (first part, §1.3 Check) | consistent | none |
| 8.5 setting | f_s = a_b on D_n | completion k[[t]][x]/(x^n), V(t) the closed point, t a nonzerodivisor; E(U) → 𝒥^I injective (no embedded points) | hypotheses of the two-lattice sequence met | none |
| 8.5 Checks | conic, n = 1, E = O | h¹ = 0, H⁰ = k; genus g gives dim 𝒥_1/(M + 𝒱) = g | as stated | none |
| 9.1 Check | n = 1, w = 2, m = 1 | tip of t^(−1) is π_2(1) = 1; tip of t is π_2(t²) = 0 | as stated | none |
| 9.3(i) splittings | A = e(A′)/(α_Yα_W)^μ | A·B = e((yw)^(2μ))/(α_Yα_W)^(2μ) = 1; orders ≥ −μ | holds | none |
| 9.3(iii) onto | m fits (n, w) | z − z′ of horizontal order ≥ w − m_i ≥ n, so vertical order ≥ n − (n − 1) = 1 | holds | none |
| 9.3 Checks | D_1, L_H, w = 1; D_2; L_(H²) | tip of α_W is (1 at Y, 0 at W); K ≥ 1, C ≥ 0, 2(b+1+K+C) ≥ 4; π_1(x) = 0 with 0 + 2 > 1; π_1(t(1 − t)) = 0 | as stated | none |
| 9.4(b), (c) | m′ = −b in 8.2(ii) | f_p of horizontal order ≥ −b − c(p) = −μ_b; π_(Rw)(t^(Rb)τ_R(f)) = τ^♭(π_w(t^(b+c(p))f_p)) | holds | none |
| 9.4 Check on matching | R = 2, #I = 2; I = ∅ | 4·2 = 8; reverse needs 8·#α = 4; 4·0 = 0 | as stated | none |
| 9.5(b), Check | g = w | allowance h·w·2d = dim ℬ_(h,w)(Mark_d) | as stated | none |
| 10.1 Check | k[ε]/(ε²), q = 2 | 𝔞² = 0, F kills ε, 0 < 1 < 2 | a stage | none |
| 10.2 Check | S_0.H⁺ = C, others k | Γ = F(C)·k = k, codimension 1; with F = id, Γ = C | as stated | none |
| 10.3 Checks | σ = ∅; H = V = H⁺ = 0, v = 0 | no words on Pos (q ≥ 2); all pairs and graphs have a factor 0, conclusion asks x_i ∈ 0 | as stated | none |
| 10.4 Checks | k[ε]/(ε²), H = V = H⁺ = k | independence; span at n = 1: C ⊆ C, at n = 2: k ⊆ k; evaluation at n = 2: cε ∈ k gives c = 0 | as stated | none |
| 11.1 Checks | 𝔽₃[ε]/(ε³), q = 3; 𝔽₂[ε]/(ε²), q = 4; bags for weights 1, 2 | ν_0 w = w + v, u_0^(−1) w = w + 2v, v ≠ 0; λ_0² = 0 so u_0² = 1; masses 0, 1, 2, 2 | as stated | none |
| 11.2 identity on the toy stage | S₀ and S | raw = 1 + 6 + 2 + 1 = 10; padding 2 and 1; answers 1 and 1; ranks 11 and 10 | as stated | none |
| 12.1(i) and its Check | k², F_1 = k(1,1) | (P + F_1) ∩ (Q + F_1) = k² ⊄ F_1; three distinct lines | hypothesis needed | none |
| 12.1(ii), 12.2 on the toy | S; S₀ | 1 ≤ 1 + 0; 1 + 0 + 1 ≤ 2 | equalities | none |
| 12.3 Check on prices | k[ε]/(ε²), H = k | 2 letters of price ≥ 1 = dim(H + 𝔞); 1 of price ≥ 2 = dim H | as stated | none |
| 12.4 and `detection_law` | toy; a second charged family S′ with S′_0 = (0, 0, 0), others (k, k, k); a mixed one; C = 0 | scores 10 ≤ 11 − 1; S′: raw 7, padding 0, answers 0, score 7 ≤ 10; mixed: 10 ≤ 10; for C = 0 independence forces σ = ∅, density 0, hypothesis fails | holds on all | none |
| 13.1 | r = q in independence; weights | Σ c_zζ_z ∈ N_(qA) forces c = 0; ζ_z thins to 0 on D_(wt·A), so its class lies in K_wt; e^(qA) = 0, Inf_Q(e^A) = c_Q^A e^(qA) = 0 | a stage; an adapted basis | none |
| 13.2(i) | K₀ = 3, i = 5, 6 | x^i z^(2s−i)/(yw)^s has order i − s = ⌊i/2⌋; 2 − 3 = −1, 3 − 3 = 0 | as stated | none |
| 14.1 parameters | merged margins | ≤ W_G(b + 1) ≤ 2q(b + 1), and 2q(b + 1) + qA ≤ w | fits | none |
| 14.1 domination | 9.3(iii) | dim H = χ + dim ℬ − dim V after dividing by #ι; pd and gd are nh¹ of the graph bundles, direction as in "ahead" | holds | none |
| 14.3 scale | n ≥ q, n^37 ≥ q^m | a power of q in [n^40, n^41]; q^s ≥ n^40/q^m ≥ n³; pool(Q^(s+m), q^s u + n³) has c = n³ ≤ q^s | as stated | none |
| 15.2 Frobenius rank | k perfect; k = K(s), p = 2 | p^(2e); [k : k²] = 2, ρ_1 = 8, basis s^a u^b v^c; with 4r no push has that index | as stated; OAI26lib's `HitsCarrier` has r·(ringChar k^e)² for every field | none |
| 15.3 | N = 1; x = N | level (1, 1, 1) bad nowhere; g^N = 1 always has a generic line, so the content is κ independent of N | as stated | none |
| 15.6 goodness | 𝔉 | dim vac.H ≤ dim N + Rm(6n² + n³)·2d ≤ dim N + R²/n^20 | holds | none |
| 15.7 | h = w = 1, a = b′ = 0 | ω = t^(−1), π_1(t^(−1)) = 0; e(A·H)/α_Y^h differs by vertical order ≥ l − h ≥ w | as stated | none |
| 15.8 against a working detector | every clause of the supplier's definition | #I = R² ≤ n^K; e·G + (1 − e) = 1; N = 𝔖⁻_(w_c) ⊆ 𝔖⁺_(w_c) = 𝔥_(Rb)(H^(w_c+n³)); #ι = R²·#M^(n²) = #I·#B′; rows sign(i)·x | all clauses met | none |
| 15.10 | n = 6, c = 0, m = d = 3, w = 6 | 6n² + n³ = 432 ≤ 1296; R·n^26 ≤ R²; d(Rm + 6) ≤ n^43 + 6n ≤ n^44; 2n^42 ≤ n^50; 3n^50 ≤ n^52 | holds | none |
| addition: two-lattice sequence | ℙ¹ with S = {∞}, E = O and O(−2·∞); S = ∅ | kernels k and 0, cokernels 0 and k·u; S = ∅ would give H¹(O(−2)) = 0 | as stated | none |
| addition: monomial bases | R = 2: A[x]/(x⁴), A[x]/(x⁵); x·g(x²), g = y^(−1); 𝔽_p(s) | rank 2 over A[y]/(y²); 5 not divisible by 3; orders −1 ≥ −2 and −1 ≥ −1; rank p·[k : k^p] = p² | as stated | none |
| addition: frames | k[t][u]/(u²), M = O² | frame e_1, ue_1, e_2, ue_2 of rank 4; e_1, e_2 span rank 2 over O_Y | as stated | none |

## Suggested.lean

I ran no Lean. Each declaration was read against its README section; all carry their binders in
their own signatures or in the `variable` line of their own namespace block, and none is a `def`
with a `sorry` body.

| declaration | README | context | agrees with the README? |
|---|---|---|---|
| `Pos`, `Slot`, `Tag`, `Slot.space`, `DetectorTest`, `DetectorTest.output`, `DetectorTest.score` (and the three `Fintype` instances) | RankTestsAndBlockApproximation §8.1, restated | `k` a field, `C` a commutative `k`-algebra, no finiteness | yes; identical to the declarations of that roadmap's own Lean file at its open head, in another namespace |
| `Stage` (and its two instances) | 10.1 | `(k C : Type) [Field k] [CommRing C] [Algebra k C] (q : ℕ)` | yes: `2 ≤ q`, `q = p ^ e` with `CharP k p`, `ideal ^ q = ⊥`, `frob` kills `ideal`, `0 < wt z < q`, `ζ z ∈ ideal ^ wt z` |
| `Stage.fil`, `Stage.IsTwistStable` | 10.1 | stage `s` | yes |
| `pair`, `pairSpan`, `Stage.frobAt`, `Stage.graph`, `Stage.graphSpan` | 10.2 | | yes: `H⁺` and `V` spans joined by `⊔` |
| `sign`, `Off`, `dropAt`, `Stage.Recovery` | 10.3 | `[Fintype σ]` | yes: pair test for `i ≠ 0` with `μ t * μ u`, graph test with `∏ i, frobAt i (μ (t i))`, conclusion in `S.H ⊔ S.V`; at `σ` empty it holds, as the Check says |
| `Stage.VacuumStructure`, `.density`, `Stage.Charged` | 10.4 | | yes: `1 ≤ n ≤ q` in the span, evaluation and charge clauses |
| `Stage.branchDim`, `pairDefect`, `Stage.graphDefect`, `Stage.Dominates` | 10.5 | `[Fintype ι]` | yes |
| `detection_law` | 12.4 | `[FiniteDimensional k C]`, `ι₀`, `ι` finite and nonempty | yes: one `T` before `ι₀`, `ι`, `S₀`, `V`, `S` |

Headline theorems (README Summary): the principal law 8.5, the detection law 12.4, the score gap
14.3, bounded exponent 15.3. 12.4 is stated; the module docstring names 8.3, 8.5, 14.1, 14.3, 15.1
and 15.3 as not statable and says which carriers are missing (panels, Godement cochain rings,
twisted bundles, boards, levels), none of which the pins have. No declaration is padding: each of
the 26 definitions is used by the statement of `detection_law`.

## Verified sound

- Declarations read: 27 of 27. README sections read: 37 of 37, and the 3 units under `additions/`.
- Locators verified: 239 declaration names in the 37 OAI26lib Locator lines, 237 in the file named
  (C03 for the other two); every file named exists in the cached library except one (below). In
  OAI26TCD: Definition 2.3 (p. 8), Definition 3.6 (p. 19), Theorem 3.11 (p. 21), Lemmas 4.3 and 4.4
  (pp. 23–24), Theorem 5.1 (p. 25, with d = t^14, R ≍ t^13, s ≍ t²), Definition 5.2 (p. 26),
  Definitions 6.1 and 6.2 (p. 30), Corollary 6.7 (p. 35, and η = c/2 in its proof), Definition 7.1
  (p. 37), Corollary 7.2 (p. 38): the 12 statements opened are where the README says.
- OAI26lib facts the README states: MasterGap has n^40 ≤ R ≤ n^41; `supply` returns
  ρ = ((q^m)²)⁻¹; `boundedExponent` uses 82 + 52·c; `BoundedExponent` has the extra hypothesis on
  g; `Compressed` has "frequently in e" and (h + l + N)^A; SurfaceTate.Exclusion.functionBSD applies
  Synthesis.exclusion to the seven inputs named. All as stated.
- Checks and statements recomputed: the 42 rows above. Sibling citations checked: 74 `*Needs:*` items and 3 in
  prose.
- Pinned declarations opened: the 2 Tau Ceti and 10 Mathlib declarations of the contracts, and the
  Tau Ceti and Mathlib names in the three additions (`TauCeti.MvPolynomial.basisExpand`,
  `TauCeti.Polynomial.expandBasis`, `LaurentSeries.expand`, `MvPowerSeries.expand`,
  `Module.Basis.smulTower`, `Algebra.IsUnramifiedAt.map_eq`, `pushforwardTensorPullbackIso`,
  `isFiniteLocallyFree_pushforward`, `subsingleton_cohomology_succ_of_isAffine`): all exist at the
  pins under the names given.
- The additions: each is stated in the supplier's generality (a commutative ring A; a Noetherian
  scheme and a quasi-coherent module; a finite flat morphism locally of finite presentation), is at
  the end of its layer, cites sections that exist on main (§§0.4, 0.8, 2.6, 2.7; 2.7 has the
  localisation triangle, excision, the module comparison and flat excision the route uses), carries
  no record line and no gap. No roadmap on main or open pull request declares `twoLattice_exact` or
  `pushforward_frame`.
- Dependency check: `depcheck: 69 roadmaps, 253 edges, 0 problem(s)`. Section check:
  `sections: 0 finding(s)`, with RankTestsAndBlockApproximation and
  PlanarPricesInPositiveCharacteristic read at the heads of their open pull requests. Neither check
  reads RankGapsOnThickCrosses, which is why R01 passes them.
- Policy: no `lemma`, no `set_option`, no pull-request number, no machine path, no line locator of
  a source in the README, the Lean file or the additions.
- Filed text: 13 parts compared (the four opening paragraphs and §§8–16 of board issue 40651);
  departures: R01 (the filed text cites (EB) as the first part's Conventions (iii)). The rows
  `corrected: FT1`, `FT2` and `FT4` of the package's report were checked on their instances
  (c·x^r against x^r over 𝔽₄; rank 8 against 4 for [k : k^p] = 2; "Y noetherian" is unused by the
  filed text's own account) and are no departures. 15.3(ii) is beyond the filed text and rests on
  PlanarPricesInPositiveCharacteristic §6.4(c), which states it.

Source independence: 8 passages compared with 2 sources (the two paragraphs on OAI26TCD; the
docstrings of six OAI26lib files against 10.1–10.4, 14.2, 15.1–15.3 and 8.5), 2 shared (R02); largest
share OAI26lib, 37 of 37 Locator lines; contents compared with OAI26lib's folders: independent
(its FrobeniusGraphDetection is split over Layers 10–12, ThickenedCross over Layers 9, 13 and 14,
BoundedGerbeExponent over Layers 9 and 15; the order 8 → 9 → 13 → 14 → 15 and 10 → 11 → 12 → 14 is
forced by the `*Needs:*` lines of 9.1, 13.1, 14.1 and 15.3).

Research link: 14.3 and 15.3 are, in the library's form, two of the inputs (MasterGap, and the
bounded exponent behind Synthesis.exclusion) of the surface statement SurfaceTate.Exclusion of
OpenAI's formal library (2026) accompanying its preprint on the Tate conjecture for divisors in
positive characteristic; README "Relation to the library's assembly" and OAI26lib
Assembly/TateSurface.lean, which I read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for OAI26lib (github.com/openai/math, commit 25d68c0, unrefereed), whose classes PrincipalLaw, DetectionLaw, MasterGap and definition BoundedExponent carry the four headlines (names found in its files). Field: algebraic geometry. No cited author matches the pull request's author.

## Not verifiable

- OAI26lib LaurentJets/PrincipalProof.lean (Locator of 8.5) is not among the cached library texts,
  so that one file name was not opened.
- The routes marked "outlined" (9.3(iv), 12.2, 13.2(ii), 14.3) name steps carried by OAI26lib
  proofs. I checked that the files and declarations named exist, not the proofs; nothing was built.
- `detection_law` was tested on the toy stage and three further families only; its truth in
  general rests on the routes of 11.2 and 12.1–12.3, which I read and did not find a gap in.
- The displays (2.1) (p. 9) and (3.2) (p. 19) and "§7.3, p. 37" of OAI26TCD were not opened.
- Ownership against the board's other packages was checked for RankGapsOnThickCrosses,
  RankTestsAndBlockApproximation, PlanarPricesInPositiveCharacteristic and
  TwistedBundlesAndHermitianPencils only.

## Source issues

- **Gap** in OAI26lib at JetCompression/Spec.lean, HitsCarrier: the source says a hit examines neutral bundles of index of size r·(char k^e)² over any field of prime characteristic; it should be r·(p²·[k : k^p])^e, or k perfect; affects a stated result.

## For the human reviewers

- Licence: `Suggested.lean` uses the names and statement shapes of openai/math
  lean/OAI/AlgebraicGeometry/FunctionFieldBSD/FrobeniusGraphDetection/Spec.lean and Test.lean
  (`Stage`, `Stage.fil`, `pair`, `pairSpan`, `Recovery`, `Charged`, `branchDim`, `Slot`, `Tag`); the manifest records Apache-2.0.
- Scope: the separably closed forms of 8.3–14.1, the constant c_T of a tilt and the Frobenius rank
  ρ_e of 15.2 are in neither OAI26lib nor OAI26TCD; the README writes their routes in full (8.3,
  15.2).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "febe88877bfc399b98e9e8396e5349b51081383f", "job": "RT-RankGapsOnThickCrossesPartII~1b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
