<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43507#issuecomment-7986052896 -->
Red team round 2 pass a (claude) of 080f026

Verdict: needs_changes

**Source independence:** two sources, a manuscript (OAI26TCD) and the formal library that accompanies it (OAI26lib), which holds the largest share of the Locators; they are not independent of each other, and the README's arrangement is its own (Layers 0–1 and 5 have no counterpart in the order of the manuscript's §§10–12).

**Research link:** 12.1 is the compression input of the exclusion statement of TwistedBundlesAndHermitianPencils §4.5, on the route to the Tate conjecture for divisors on surfaces over finite fields (OpenAI, 2026); 7.5 rests on the Gabber–de Jong theorem through PurityForFlatCohomology §7.10. This rests on the README's Summary and on the two sources as opened.

**Scope:** in scope by a maintainers' decision — decision 1, roadmaps whose headline targets and central notions are carried by one of two formal Lean developments (here the OpenAI mathematics collection); field algebraic geometry; no cited author is the author of the pull request.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P1) Layers 2, 3 and 4 rest on RankTestsAndBlockApproximationPartII, which has no text that a reader, a porter or a check can open

   Re-raised: F01

   Seventeen targets cite it directly (4.1, 4.2, 5.1–5.3, 6.1–6.3, 8.2, 8.3, 9.1, 9.4, 10.1, 10.3,
   10.4, 11.1, 12.2), and 9.5 and 12.1 rest on it through them. They take their definitions from that roadmap: corners, setups, codes,
   goodness, framing, agreement, extractors and the five clauses of Extract(k). At this head it is not
   on main, it is the folder of no open roadmap pull request, `merge-order/ORDER.txt` has no line for
   it (RankTestsAndBlockApproximation is at line 526, this roadmap at line 533), and on the board its
   folder `packages/RankTestsAndBlockApproximationPartII` holds a target, `sources.toml` and design
   reviews, with no design and no README. So nobody can check that "§3.1" defines the setup that 11.1
   builds, or that "§6.4" proves what line 1754 says it proves. The README also asserts in the present
   tense what that roadmap does: line 141, "that roadmap proves (i)–(iv) over every field and (v) over
   every field with at least 2d elements". That sentence has no witness.

   The repair report grants these facts and answers that the remedy is a staging decision outside the
   folder. I accept that the author cannot make the supplier exist. The answer still fails as a reason
   to pass the package, for three reasons.

   First, the section check reports 0 findings only because the 43 citations are written without the
   section sign, a form the check does not read. The repair report measured this itself: with the
   signs restored the check gives 30 lines `UNRESOLVED`. A citation that the checks would refuse is a
   supplier gap however it is spelled, and the passing check does not show the citations resolve.

   Second, "the intake will place it before this roadmap" is a prediction about a design that has been
   through fourteen review rounds without acceptance. Section numbers and clause order can still move;
   the README already relies on exact ids (§§2.1, 3.1–3.5, 4.1–4.4, 6.4, 6.5).

   Third, the alternative I offered in round 1 (state the borrowed definitions here) is rightly
   declined as double ownership; that leaves holding as the only repair, and a hold is exactly what a
   re-raised finding of this kind produces.

   Smallest repair: none inside this folder. Hold this package until RankTestsAndBlockApproximationPartII
   has an accepted design and a line in the merge order above line 533; then restore the signs on the
   43 lines, rerun the section check, and compare the ids and the sentence on line 141 with the
   accepted text. The mathematics of this roadmap needs no change for that.

One blocking finding, and it is the one the repair marked "not actionable in this package": the
supplier RankTestsAndBlockApproximationPartII still has no readable text anywhere. Every other
round-1 finding is repaired, no repair introduced an error that I could find, and the fresh pass over
the 46 targets and the five units found no false statement. The roadmap is otherwise ready; what is
left is a staging decision for a person.

## Round-1 findings at this head

Round 1 had two passes (a and b) and one repair. Each finding is listed with the passage as it now
stands in `packages/TwistedBundlesAndHermitianPencilsPartIV/README.md` (line numbers are of that file
unless said otherwise).

- **Pass a, F01 (P1), supplier RankTestsAndBlockApproximationPartII unreadable — not repaired.** The
  repair report agrees with the facts and changes nothing. Witness at this head: 43 lines carry the
  unsigned form, for example line 791, "*Needs:* RankTestsAndBlockApproximationPartII 3.1,
  RankTestsAndBlockApproximationPartII 3.2 and RankTestsAndBlockApproximationPartII 3.3."; the
  roadmap is not on main, is the folder of no open roadmap pull request, and has no line in
  `merge-order/ORDER.txt`. Re-raised below as S01.
- **Pass a, F02 = pass b, C01 (P2), unsigned citations of Part III — repaired.** Line 549 now reads
  "*Needs:* §1.1; TwistedBundlesAndHermitianPencilsPartIII §20.1." No citation of the form
  `PartIII 20.1` remains in the file. The section check now reads that roadmap at its open head and
  reports no finding (output below); I opened §§20.1–20.4, 24.1 and 24.2 there and each states what
  is used (table below).
- **Pass a, C01, which clauses of Extract(k) are used — repaired (applied differently, and
  correctly).** 5.3: "Of Extract(k) the route uses clause (i) alone, goodness from layers, which that
  roadmap proves over every field." 6.2: "Of Extract(k) the route uses clauses (i) and (iv) alone".
  The Summary says "(only its first clause, goodness from layers, is used)". I walked both routes:
  no step of 5.3 uses (ii)–(v), and 6.2 uses no product and no extractor. This agrees with the Check
  of 12.2.
- **Pass a, C02, Locator of 0.4 — repaired.** It now names "Gerbes/GenericClass.lean
  (br_zero_generic), stated under the class Fld.Generic" and its closing term in
  Assembly/TateSurface.lean. OAI26lib Gerbes/GenericClass.lean lines 18–23 hold the `variable` line
  with `[Fld.Generic]` and `lemma br_zero_generic`; Assembly/TateSurface.lean lines 181–188 hold
  `Fld.Generic.functionBSD`.
- **Pass a, C03, Scope sentence — repaired.** "and the added section cites
  AlgebraicModuliForArithmeticGeometry §4.20 for gerbes and their classes"; the unit
  `additions/neutralised-gerbes-relative-class.md` cites §4.20 on its `*Needs:*` line, and §4.20 on
  main is "Derived classification on arbitrary sites".
- **Pass a, C04, first Check of 6.3 — repaired.** The reworded Check follows from
  RankTestsAndBlockApproximation §1.2 (Checks: for δ ≥ 1 any two tuples of equal dimension are
  δ-near, with S = 0) and the nearness rule of its §1.3: error 4 plus 1 gives 5.
- **Pass b, C04, unit HeightsRationalPointsAndObstructions §2.30 — repaired.** The unit now defines a
  quasi-coherent module on the gerbe (a module F(T) on U for every object T over an étale U, with
  the transition isomorphisms) before it speaks of weight, and its route is by étale descent. On
  B𝔾_m over X the definition returns the modules on X in weight 0 and the vector bundles in weight
  one, as its Checks say.
- **Pass b, C05, "trivial along" — repaired.** 2.4 `*Needs:*` adds
  "TwistedBundlesAndHermitianPencilsPartII Conventions (i)", which at that roadmap's open head
  defines a line bundle trivial along a closed subscheme D as one with a specified isomorphism
  L|_D ≅ O_D.
- **Pass b, N02, routes of 6.3(ii) and 0.6(c) — repaired.** 6.3(ii) cites 4.2(ii) with the API of
  1.2, and §1.2 is on its `*Needs:*` line; the route of 0.6(c) uses the fourth clause of 0.3, and
  RankGapsOnThickCrosses §2.8 is gone from the needs of 0.6 and from the matching contract line
  ("§2.8 … (2.3, 7.1)").
- **Locator of 7.2 (changed in the repair) — correct.** Assembly/TateSurface.lean lines 150–154 define
  `Gabber.functionBSD` by `Gabber.inst` applied to `EtIntegralBC.functionBSD` in universes 0 and 1.
- **Pass a/b, N01, shared ids — unchanged, as expected.** See N01 below.

I reran every row of the repair's adversarial table by hand; each holds as it says.

## C01 — Two descriptions of what RankTestsAndBlockApproximationPartII §6.4 proves

Line 141 and the contract at line 2009 say clause (v) is proved "over every field with at least 2d
elements"; the route of 12.2 (line 1754) says "for every infinite field". Both cover the
algebraically closed k of 12.2, so nothing is false, but a porter reading 12.2 alone would import
the weaker statement. Write "for every field with at least 2d elements, in particular for k" in
12.2. (Line 1899, "over an infinite field", is about a different statement, §2.6d of
RankGapsOnThickCrossesPartII, and is right.)

## N01 — Addition ids shared with other open work

SchemeAndStackFoundations §2.26 and HeightsRationalPointsAndObstructions §2.30 are the next free ids
on main, and other open packages claim the same ids. The second to merge renumbers. No edit now.

## The adversarial pass

All of this was recomputed in this round, independently of the tables in the earlier reports.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.1–0.3 carried and pair classes | ℙ¹ with the standard cover; Z = ∅; Z = X; change of frame in 0.2(c) | on ℙ¹ the transition g gives [g] = −1 with ζ(c) = g⁻¹, the sign the text fixes; Z = ∅ gives the absolute class, Z = X gives g = 1 and the zero class; the frame change multiplies the cochain by a coboundary | holds | none |
| 0.6(c) | Z = D, Z′ = D_m; Z = ∅; Z = X | D_m has the space of D, so h^*g = 1 by the set-theoretic clause of 0.3; ∅ forces Z′ = ∅; X forces Z′ = X | holds | none |
| 1.1 flat, fit, good | m = 0, 1; O_D on D_2; a conic panel with d = 4 | m = 0: every module is flat along the empty scheme; O_D on D_2 is not flat (x·1 = 0 with 1 ∉ x·O_D); on the conic panel a module is fit for (1, 1) and not for (0, 1) | holds, hypotheses needed | none |
| 5.2 supports from a cost bound | the chain of inequalities; a module with torsion on a curve | cost(c) ≥ c·d + margin; h⁰ ≥ χ(O_D) + (s − j − c)·d > Σ l; clause (3) of the Riemann–Roch unit needs no torsion-freeness on a curve; O_(X,p) is regular of dimension 2 at the marks, so smoothness at the marks is automatic | holds | none |
| 5.3 good codes | r = 1, m = 2, B = 3 | corner of dimension r·m·B = 6; the route uses clause (i) only | holds | none |
| 6.2, 6.3 | j copies of rank a; b-fold extension; N = 1 and general N | ranks j·a, j·b·a and r·j·a; error 4/N + 1/N = 5/N | holds | none |
| 7.4 packets exist | r prime to n; r = n | the lattice clause "every r prime to n" is the admissibility condition of 2.2; r = n is excluded by it | holds | none |
| 8.2–8.4 readiness | the long and short codes; the two kernels; the fading degree | long = short·(m(d·s + q.c) + 1); both kernels are ℓ_φ^(1 − short); degree (m + B)·deg Δ − short + 1 < −m·deg Δ once short exceeds (2m + B)·deg Δ + 1 | holds | none |
| 9.1–9.5 | ranks under Frobenius on a total space of relative dimension 3; the error budget | rank j·r·p^(3e); budget 5 + 2 + 1 + 1 = 9, hence App(K, 9/(9N)) | holds | none |
| 2.3, 7.1 perfectness | k = 𝔽̄₂ and k = 𝔽₂(s), q = 1 | rank of F₁ on the total space is 2³ = 8 and 2³·2 = 16; on a smooth surface 4 and 8 | holds, perfectness needed | none |
| 10.3(iii) channel | c ↦ c^P on scalars, t ↦ t^(lP) | t^(lP) = t^B with B = lP, as the setup defines | holds | none |
| 10.4, 10.5 | the push as a neutral bundle of class f_*[E]; smooth U.X | definition agrees with RankGapsOnThickCrossesPartII §15.2 (closed under isomorphism); ρ_e = p^(2e) for k perfect | holds | none |
| 11.1 parameters | target 522 with p = 2 and p = 3 | b = 2^(log₂ 522 + 1) = 1024 > 522 ≥ 512; b = 3^(log₃ 522 + 1) = 729 > 522 ≥ 243; P = b² = 1048576 and 531441 | holds; agrees with Proof.lean line 59 | none |
| 12.1, 12.2 quantifiers | order of c, A, the request, K and e | "for every datum there are c ≥ 3 and A such that for every request there are K and infinitely many e", the order of `lemma compressed` in Proof.lean lines 101–133 | holds | none |
| 3.1 against the formal library | the four laws | flat, good with rank r·(p^q)², layers, layers of the push, as in HermitianEndpoint/PushSpec.lean lines 39–58 | agrees | none |
| unit §2.26 (layers) | D_2 with M = O and M = O_D; both directions | O: layers O_D, O_D; O_D: the multiplication map is zero, so the layer test fails, as flatness does | holds | none |
| unit §3.9 (Riemann–Roch along a divisor) | clauses (1)–(3) on ℙ¹ with D = 2 points, O(1) | χ(O(1)) − χ(O(1)(−D)) = 2 − 0 = 2 = deg D·rank | holds | none |
| unit §7.16 (common rank) | the quaternion gerbe on Spec ℝ | weight-one ranks 2, 4, …; rank 1 impossible | holds | none |
| unit §F.9 (neutralised gerbes) | Z = ∅; Z = X; the five-term sequence | H²(X, j_!j^*A) is H²(X, A) and 0; exact at the middle term | holds | none |
| unit §2.30 (twisted modules) | B𝔾_m on ℙ¹ with E = O ⊕ O(2) | End(E) has 2 + 3 + 0 = 5 global sections, Mat₂(O) has 4 | holds | none |

## Supplier citations

"Open head" means the head of the open roadmap pull request that adds the cited roadmap, read in
this round. Rows for the units are at the end.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | RankGapsOnThickCrosses §§2.1, 2.2 | open head 0eaa575 | yes: cochain gerbes, their classes |  |
| 0.1 | SchemeAndStackFoundations Layer 2, Godement cochains (§2.5) | main | yes |  |
| 0.1 | TwistedBundlesAndHermitianPencils Conventions (iii) | open head (pull request 7673) | yes: root data | head not listed by the section check; read by hand |
| 0.2 | RankGapsOnThickCrosses §§2.1, 2.2, 2.7 | open head 0eaa575 | yes |  |
| 0.2 | TwistedBundlesAndHermitianPencils §1.1 | open head (pull request 7673) | yes |  |
| 0.3 | TwistedBundlesAndHermitianPencils §4.3 | open head (pull request 7673) | yes |  |
| 0.3 | EtaleCohomologyFoundations §0.7 | main | yes: extension by zero, exact |  |
| 0.3 | RankGapsOnThickCrosses §2.2 | open head 0eaa575 | yes |  |
| 0.5 | RankGapsOnThickCrosses §§2.1, 2.2, 2.3, 2.7 | open head 0eaa575 | yes |  |
| 0.5 | AlgebraicModuliForArithmeticGeometry §§4.1, 4.2, 4.3, 4.20 | main | yes |  |
| 0.5 | HeightsRationalPointsAndObstructions §2.6a | main | yes |  |
| 0.5 | HeightsRationalPointsAndObstructions Layer 2, twisted modules (added here, §2.30) | `additions/gm-banded-twisted-modules.md` | yes |  |
| 0.5 | SchemeAndStackFoundations §2.11 | main | yes |  |
| 0.6 | RankGapsOnThickCrosses §2.7 | open head 0eaa575 | yes |  |
| 0.6 | AlgebraicModuliForArithmeticGeometry §4.20 | main | yes |  |
| 0.6 | EtaleCohomologyFoundations §F.0.4 | main | yes: topological invariance |  |
| 0.6 | EtaleCohomologyFoundations Layer EC.3, neutralised gerbes (added here, §F.9) | `additions/neutralised-gerbes-relative-class.md` | yes |  |
| 0.7 | RankGapsOnThickCrosses §§2.2, 2.7 | open head 0eaa575 | yes |  |
| 0.7 | TwistedBundlesAndHermitianPencils §3.1 | open head (pull request 7673) | yes |  |
| 1.1 | RankGapsOnThickCrosses §§1.1, 1.2 | open head 0eaa575 | yes: panels, D_m, marked points |  |
| 1.1 | SchemeAndStackFoundations Layer 2, layers (added here, §2.26) | `additions/flat-layers-multiple-divisor.md` | yes |  |
| 1.2 | TwistedBundlesAndHermitianPencilsPartIII §20.1 | open head 0f6964b | yes: paths, jets |  |
| 2.1 | TwistedBundlesAndHermitianPencilsPartIII §20.1 | open head 0f6964b | yes: paths, jets |  |
| 2.2 | RankGapsOnThickCrosses §§1.1, 2.2, 2.3 | open head 0eaa575 | yes |  |
| 2.3 | RankGapsOnThickCrosses §§2.3, 2.8 | open head 0eaa575 | yes |  |
| 2.3 | SchemeAndStackFoundations §0.29 | main | yes |  |
| 2.3 | SchemeAndStackFoundations Layer 0, Frobenius on line bundles, thickenings and fibres | `packages/RankGapsOnThickCrosses/additions/frobenius-line-bundles-and-thickenings.md` (§0.34) | yes: clauses (b) and (e) | added by another package; not on main |
| 2.3 | TwistedBundlesAndHermitianPencilsPartIII §20.1 | open head 0f6964b | yes |  |
| 2.4 | RankGapsOnThickCrosses §1.2 | open head 0eaa575 | yes |  |
| 2.4 | TwistedBundlesAndHermitianPencilsPartII Conventions (i) | open head (pull request 7915) | yes: trivial along D | head not listed by the section check; read by hand |
| 2.4 | TwistedBundlesAndHermitianPencilsPartIII §20.1 | open head 0f6964b | yes |  |
| 3.1 | RankGapsOnThickCrosses §1.2 | open head 0eaa575 | yes |  |
| 3.1 | TwistedBundlesAndHermitianPencilsPartIII §20.1 | open head 0f6964b | yes |  |
| 3.1 | SchemeAndStackFoundations §0.29 | main | yes |  |
| 3.1 | SchemeAndStackFoundations Layer 0, Frobenius on line bundles, thickenings and fibres | `packages/RankGapsOnThickCrosses/additions/frobenius-line-bundles-and-thickenings.md` (§0.34) | yes | added by another package; not on main |
| 3.2 | RankGapsOnThickCrosses §1.1 | open head 0eaa575 | yes |  |
| 3.2 | TwistedBundlesAndHermitianPencilsPartIII §20.2 | open head 0f6964b | yes |  |
| 3.2 | SchemeAndStackFoundations §3.3 | main | yes |  |
| 3.2 | SchemeAndStackFoundations Layer 0, Frobenius on line bundles, thickenings and fibres | `packages/RankGapsOnThickCrosses/additions/frobenius-line-bundles-and-thickenings.md` (§0.34) | yes | added by another package; not on main |
| 4.1 | RankTestsAndBlockApproximationPartII 3.1, 3.2, 3.3 | nowhere | cannot be read | S01 |
| 4.2 | RankTestsAndBlockApproximationPartII 2.1, 3.2, 3.3 | nowhere | cannot be read | S01 |
| 4.2 | SchemeAndStackFoundations §§0.4, 2.6 | main | yes |  |
| 4.3 | RankGapsOnThickCrosses §§1.1, 1.2 | open head 0eaa575 | yes |  |
| 4.3 | TwistedBundlesAndHermitianPencilsPartIII §20.1 | open head 0f6964b | yes |  |
| 5.1 | RankTestsAndBlockApproximationPartII 3.1 | nowhere | cannot be read | S01 |
| 5.2 | RankGapsOnThickCrosses §1.2 | open head 0eaa575 | yes |  |
| 5.2 | RankTestsAndBlockApproximationPartII 3.1 | nowhere | cannot be read | S01 |
| 5.2 | SchemeAndStackFoundations §§2.6, 3.3 | main | yes |  |
| 5.2 | SchemeAndStackFoundations Layer 3, Riemann–Roch along a divisor (added here, §3.9) | `additions/riemann-roch-along-divisor.md` | yes: clauses (1)–(3) |  |
| 5.3 | RankGapsOnThickCrosses §1.2 | open head 0eaa575 | yes |  |
| 5.3 | RankTestsAndBlockApproximationPartII 2.1, 3.2, 4.1 | nowhere | cannot be read | S01 |
| 5.3 | WeightedBlowUps §6.2 | main | yes |  |
| 5.3 | SchemeAndStackFoundations §2.6 | main | yes |  |
| 5.3 | SchemeAndStackFoundations Layer 2, layers (added here, §2.26) | `additions/flat-layers-multiple-divisor.md` | yes |  |
| 6.1 | RankTestsAndBlockApproximationPartII 3.2 | nowhere | cannot be read | S01 |
| 6.2 | RankTestsAndBlockApproximationPartII 4.4 | nowhere | cannot be read | S01 |
| 6.3 | RankTestsAndBlockApproximationPartII 3.3, 3.5, 4.3, 4.4, 6.5 | nowhere | cannot be read | S01 |
| 6.3 | RankTestsAndBlockApproximation §§1.1, 1.2, 1.3 | open head 1531293 | yes: tuples, nearness, approximability |  |
| 7.1 | RankGapsOnThickCrosses §§2.3, 2.8 | open head 0eaa575 | yes |  |
| 7.1 | SchemeAndStackFoundations §0.29 | main | yes |  |
| 7.1 | SchemeAndStackFoundations Layer 0, Frobenius on line bundles, thickenings and fibres | `packages/RankGapsOnThickCrosses/additions/frobenius-line-bundles-and-thickenings.md` (§0.34) | yes | added by another package; not on main |
| 7.3 | TwistedBundlesAndHermitianPencilsPartIII §§20.2, 20.4, 24.1 | open head 0f6964b | yes |  |
| 7.3 | RankGapsOnThickCrosses §2.3 | open head 0eaa575 | yes |  |
| 7.4 | TwistedBundlesAndHermitianPencilsPartIII §§20.2, 20.4, 24.1, 24.2 | open head 0f6964b | yes: deformation data, sufficiency | §24.1 gives L_i trivial on D_S as existence; 2.4 uses a specified isomorphism, a choice |
| 7.4 | TwistedBundlesAndHermitianPencils §§4.3, 4.4 | open head (pull request 7673) | yes |  |
| 7.5 | PurityForFlatCohomology §7.10 | main | yes | its own sources not opened |
| 7.5 | PurityForFlatCohomology Layer 7, common rank (added here, §7.16) | `additions/common-rank-twisted-sheaves.md` | yes |  |
| 7.5 | HeightsRationalPointsAndObstructions Layer 2, twisted modules (added here, §2.30) | `additions/gm-banded-twisted-modules.md` | yes |  |
| 7.5 | AlgebraicModuliForArithmeticGeometry §4.3 | main | yes |  |
| 7.5 | RankGapsOnThickCrosses §2.3 | open head 0eaa575 | yes |  |
| 8.1 | TwistedBundlesAndHermitianPencilsPartIII §§20.1, 20.2, 20.3 | open head 0f6964b | yes |  |
| 8.1 | SchemeAndStackFoundations Layer 0, Frobenius on line bundles, thickenings and fibres | `packages/RankGapsOnThickCrosses/additions/frobenius-line-bundles-and-thickenings.md` (§0.34) | yes | added by another package; not on main |
| 8.2 | TwistedBundlesAndHermitianPencilsPartIII §§20.2, 20.3, 20.4 | open head 0f6964b | yes |  |
| 8.2 | RankTestsAndBlockApproximationPartII 3.1 | nowhere | cannot be read | S01 |
| 8.3 | RankTestsAndBlockApproximationPartII 3.4, 3.5, 4.3 | nowhere | cannot be read | S01 |
| 8.3 | RankTestsAndBlockApproximation §§1.2, 1.3 | open head 1531293 | yes |  |
| 8.3 | SchemeAndStackFoundations §2.6 | main | yes |  |
| 8.3 | SchemeAndStackFoundations Layer 2, layers (added here, §2.26) | `additions/flat-layers-multiple-divisor.md` | yes |  |
| 8.4 | TwistedBundlesAndHermitianPencilsPartIII §20.4 | open head 0f6964b | yes: deg Δ ≤ κ·e |  |
| 8.4 | SchemeAndStackFoundations §3.3 | main | yes |  |
| 9.1 | RankTestsAndBlockApproximationPartII 4.4 | nowhere | cannot be read | S01 |
| 9.2 | TwistedBundlesAndHermitianPencilsPartIII §20.3 | open head 0f6964b | yes |  |
| 9.2 | RankGapsOnThickCrosses §2.3 | open head 0eaa575 | yes |  |
| 9.3 | TwistedBundlesAndHermitianPencilsPartIII §24.1 | open head 0f6964b | yes |  |
| 9.3 | SchemeAndStackFoundations §0.29 | main | yes |  |
| 9.3 | RankGapsOnThickCrosses §1.2 | open head 0eaa575 | yes |  |
| 9.4 | RankTestsAndBlockApproximationPartII 3.5, 6.5 | nowhere | cannot be read | S01 |
| 10.1 | RankTestsAndBlockApproximationPartII 2.1, 3.2 | nowhere | cannot be read | S01 |
| 10.1 | RankGapsOnThickCrosses §1.2 | open head 0eaa575 | yes |  |
| 10.2 | RankGapsOnThickCrosses §1.2 | open head 0eaa575 | yes |  |
| 10.2 | RankGapsOnThickCrossesPartII §15.2 | open head ba2c7a7 | yes |  |
| 10.3 | RankTestsAndBlockApproximationPartII 3.4 | nowhere | cannot be read | S01 |
| 10.3 | RankTestsAndBlockApproximation §1.1 | open head 1531293 | yes |  |
| 10.3 | RankGapsOnThickCrosses §2.3 | open head 0eaa575 | yes |  |
| 10.3 | RankGapsOnThickCrossesPartII §15.2 | open head ba2c7a7 | yes |  |
| 10.3 | SchemeAndStackFoundations Layer 0, Frobenius on line bundles, thickenings and fibres | `packages/RankGapsOnThickCrosses/additions/frobenius-line-bundles-and-thickenings.md` (§0.34) | yes | added by another package; not on main |
| 10.4 | RankTestsAndBlockApproximationPartII 3.5 | nowhere | cannot be read | S01 |
| 10.4 | RankTestsAndBlockApproximation §§1.1, 1.3 | open head 1531293 | yes |  |
| 10.4 | RankGapsOnThickCrossesPartII §15.2 | open head ba2c7a7 | yes |  |
| 10.4 | RankGapsOnThickCrosses §2.3 | open head 0eaa575 | yes |  |
| 10.5 | RankGapsOnThickCrossesPartII §§15.1, 15.2 | open head ba2c7a7 | yes: hits, pushes |  |
| 10.5 | RankGapsOnThickCrosses §2.3 | open head 0eaa575 | yes |  |
| 11.1 | RankTestsAndBlockApproximationPartII 3.1 | nowhere | cannot be read | S01 |
| 12.1 | RankGapsOnThickCrossesPartII §15.2 | open head ba2c7a7 | yes |  |
| 12.1 | TwistedBundlesAndHermitianPencilsPartIII §§24.1, 24.2 | open head 0f6964b | yes |  |
| 12.1 | TwistedBundlesAndHermitianPencils §4.4 | open head (pull request 7673) | yes |  |
| 12.2 | RankTestsAndBlockApproximationPartII 6.4 | nowhere | cannot be read | S01, C01 |
| unit §2.26 | SchemeAndStackFoundations §0.4 | main | yes | |
| unit §3.9 | SchemeAndStackFoundations §§2.6, 3.3 | main | yes | |
| unit §7.16 | PurityForFlatCohomology §7.10; HeightsRationalPointsAndObstructions §2.30 (added here); AlgebraicModuliForArithmeticGeometry §§4.3, 4.20; SchemeAndStackFoundations §2.22 | main; unit | yes | |
| unit §F.9 | EtaleCohomologyFoundations §§0.7, F.0.4; AlgebraicModuliForArithmeticGeometry §4.20; SchemeAndStackFoundations §2.11 | main | yes | |
| unit §2.30 | no supplier section | — | — | |

Sections 0.4, 7.2 and 9.5 cite only sections of this roadmap, Mathlib and Tau Ceti.

## Dependency check and section check

```
depcheck: 91 roadmaps, 383 edges, 0 problem(s)
```

No UPWARD, CYCLE or `moved:` line.

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RankGapsOnThickCrosses (#7685 at 0eaa575); TwistedBundlesAndHermitianPencilsPartIII (#8113 at 0f6964b); RankTestsAndBlockApproximation (#7661 at 1531293); RankGapsOnThickCrossesPartII (#7710 at ba2c7a7)
sections: 0 finding(s) against 4967fae04ce5 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

The 0 findings do not cover the citations of RankTestsAndBlockApproximationPartII (S01).

## Verified sound

- Declarations read: 0. `packages/TwistedBundlesAndHermitianPencilsPartIV/Suggested.lean` declares
  nothing; its docstring names the four headline groups (carried classes, good codes, common rank,
  compression) as not statable and names the missing carriers. That is honest: the suppliers'
  carriers are not in the library. Its import `Mathlib.AlgebraicGeometry.Sites.Etale` exists at the
  pin. No Lean was run.
- Targets read: 46 of 46, plus the 5 units in `additions/`. Every target has a Locator, a Status and
  a `*Needs:*` line. The statements recomputed are in the adversarial table; I found none false and
  none with a missing hypothesis.
- The unit ids (SchemeAndStackFoundations §§2.26, 3.9; HeightsRationalPointsAndObstructions §2.30;
  PurityForFlatCohomology §7.16; EtaleCohomologyFoundations §F.9) are the next free ids on main.
- Locators verified: all 14 of OAI26TCD on the printed pages (Definitions 3.2, 3.3, 3.5, 3.6 and
  Theorem 3.11 on pages 19–21; Definitions and statements 10.1–10.8 on pages 48–51; 11.1–11.6 on
  pages 53–55; (12.1), Lemma 12.1 and (12.2) on pages 56–58), and four files of OAI26lib:
  Proof.lean lines 23–59 and 101–133, Gerbes/GenericClass.lean lines 18–23,
  Assembly/TateSurface.lean lines 137–163 and 181–188, HermitianEndpoint/PushSpec.lean lines 39–58.
  Wording was compared for six passages; none is shared.
- Checks tested: 20 (the rows of the adversarial table, each on the instances listed), and the
  rows of the repair's own table.
- Sibling citations checked: every row of the citation table whose "found" column is not
  "nowhere"; that is 6 open roadmaps, 6 roadmaps on main and 1 unit of another package.
- Library names: `Nat.pow_log_le_self`, `Nat.lt_pow_succ_log_self`,
  `Submodule.le_of_le_smul_of_le_jacobson`, `iterateFrobeniusEquiv` and the six Tau Ceti names on the
  `*Needs:*` lines occur at the pins; `IsAmple` carries compactness, as 7.5 assumes.
- Ownership: no target here is stated by a supplier on main or in the open pull requests supplied.
  Hits and pushes are RankGapsOnThickCrossesPartII §15; this roadmap uses them and does not restate
  them.
- Policy: the change touches only this package folder, its additions and its reports. The README has
  no process word, pull request number, machine path or forbidden heading word.

Filed text: 14 sections compared; departures: none

(The three recorded corrections, to §2(c), to §§10(d) and 12, and to clause (2) of the Riemann–Roch
unit, stand as recorded; no new one.)

## Not verifiable

- Everything that depends on the text of RankTestsAndBlockApproximationPartII (S01). I checked the
  statements of Layers 2–4 against the definitions as the Conventions of this README restate them,
  not against their owner.
- About thirty files of OAI26lib named in Locator lines were not opened in this round (the dilation
  specification, the sheaf codes, the synthesis among them); four were.
- The section check does not list the heads of TwistedBundlesAndHermitianPencils and of Part II
  among those it read, though both are cited with signs; I read both by hand.
- PurityForFlatCohomology §7.10 was read on main; its own sources were not opened.
- Ownership was checked on main and in the open pull requests supplied, not beyond.

Source independence: two sources, a manuscript (OAI26TCD) and the formal library that accompanies it (OAI26lib), which holds the largest share of the Locators; they are not independent of each other, and the README's arrangement is its own (Layers 0–1 and 5 have no counterpart in the order of the manuscript's §§10–12).

Research link: 12.1 is the compression input of the exclusion statement of TwistedBundlesAndHermitianPencils §4.5, on the route to the Tate conjecture for divisors on surfaces over finite fields (OpenAI, 2026); 7.5 rests on the Gabber–de Jong theorem through PurityForFlatCohomology §7.10. This rests on the README's Summary and on the two sources as opened.

Scope: in scope by a maintainers' decision — decision 1, roadmaps whose headline targets and central notions are carried by one of two formal Lean developments (here the OpenAI mathematics collection); field algebraic geometry; no cited author is the author of the pull request.

## Source issues

- none

## For the human reviewers

- S01 is for a person: hold this package until RankTestsAndBlockApproximationPartII has an accepted design and a merge-order line, then restore the section signs on its 43 citation lines.
- 7.5 in its general form has no counterpart in the formal library (7.2 is the library's form); it rests on PurityForFlatCohomology §7.10.
- Both sources are recorded under the author-page class; the library's Apache-2.0 notice has an unfilled copyright line. `Suggested.lean` copies nothing from it.
- Two additions share ids with other open packages (N01); whoever merges second renumbers.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "080f0264e1e0254ebe0c097be801105246c0a784", "job": "RT-TwistedBundlesAndHermitianPencilsPartIV~2a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-l"} -->
