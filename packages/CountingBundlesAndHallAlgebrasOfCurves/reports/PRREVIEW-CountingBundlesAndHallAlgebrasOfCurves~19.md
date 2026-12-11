# Review of CountingBundlesAndHallAlgebrasOfCurves (pull request #4811 at e402987)

**Verdict:** accepted

**Summary.** An incremental re-review of the two changed lines since `efa4dca`, with the pull request's title and description read against this head. The one changed sentence (the HabiroCyclotomicCompletions supplier paragraph) now credits HabiroNahmSeries §5.8 with the plethystic exponential and logarithm and this roadmap's §0.1 with the Adams operations on K_g, which is what the two sections state; the description now says what the pull request changes in this roadmap, and its counts (16 *Needs:* lines, 8 dependency lists, the scope sentence, four supplier paragraphs) agree with the diff. No finding. Two small corrections and one format note, all on untouched text and none blocking; nothing is left for a human to decide.

## C01 — Untouched text: §0.2 (README lines 69–80) and `bundleDegree` in `Suggested.lean` (line 62) restate a definition the pinned Tau Ceti has

The pinned Tau Ceti declares `TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf.FixedRank.vectorBundleDegree` in `TauCeti/AlgebraicGeometry/VectorBundle/Degree.lean` with the body `eulerCharBelow k X E.obj.obj 2 - r * eulerCharBelow k X (InvertibleSheaf.trivial X).obj 2`, which is `bundleDegree`'s body, and the same file has `vectorBundleDegree_congr`, `vectorBundleDegree_free` and `vectorBundleDegree_eq_eulerDegree_toInvertible`, three of §0.2's interface bullets. §0.2 is this roadmap's own item and keeps its statement; the repair is an `*In Tau Ceti:*` line in §0.2 naming these declarations, with `absIndecCount` in `Suggested.lean` using `FixedRank.vectorBundleDegree k E` in place of the local copy.

## C02 — Five supplier contracts that the README has on `main` still ask a supplier to provide a statement

The paragraphs "What … must provide" under the supplier contracts for SchemeAndStackFoundations (coherent Ext–Serre duality, line 1506), AlgebraicModuliForArithmeticGeometry (character-linearized reductive GIT, line 1514), EndoscopicTransferAndUnitaryTraceComparison (the fixed-source Higgs stack and its good lines, line 1520), QSeriesPartitionsAndMockModularForms (Macdonald admissibility, line 1556) and EtaleDualityAndPerverseSheaves (the affine-bundle compact shift, line 1574) leave five statements without an owner. This pull request does not introduce them and they do not block it. The repair for each is the one made here for the complete-Adams contract: state it in the supplier as a new section at the end of the layer whose subject it is and cite that section, or state it in this roadmap if it is special to it.

## N01 — Untouched text: 97 README lines cite sources by line numbers of a private text extraction

Examples: "S16 line 81" in §0.1, "S16 line 2107" in §5.8, "S16 line 2034" in §5.10. A reader holding the paper cannot resolve them; the section, equation and printed page stand beside each one, so the "; S16 line N" parts can be dropped.

## Previous findings

The review of `efa4dca` had no finding (R); its small corrections and format note are accounted for here.

- C01 (of `efa4dca`) — repaired: "HabiroNahmSeries §5.8 extends the plethystic exponential, with its inverse logarithm, to series over the curve coefficient rings … The reciprocal-coordinate Adams operations on K_g are those of §0.1" (line 1544).
- C02 (of `efa4dca`) — repaired: the description now has "In CountingBundlesAndHallAlgebrasOfCurves, `gap:complete-adams-series` becomes HabiroNahmSeries §5.8 in 16 *Needs:* lines, 8 dependency lists, the scope sentence and four supplier paragraphs", and says the gaps are "chiefly" in the titled subjects.
- C03 (of `efa4dca`) — not repaired: `bundleDegree` (line 62 of `Suggested.lean`) and §0.2 are unchanged; restated as C01 above.
- N01 (of `efa4dca`) — not repaired: 97 lines still carry "line N" locators; restated as N01 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result; change |
|---|---|---|---|
| Changed sentence, line 1544: §5.8 gives Exp and Log over the curve coefficient rings | ℚ[[t]], ψ_r(t)=t^r; R₀=K_g, t=(z,T) | ∑t^r/r=−log(1−t): Exp(t)=(1−t)⁻¹, t² coeff 1; Exp(−t)=1−t, t² coeff 0; Log((1−t)⁻¹)=t by ∑_{r∣n}μ(r)=δ_{n,1} | §5.8 (i), (iv), (vi) state it; none |
| Changed sentence: Adams operations on K_g are §0.1's, given to §5.8 | §5.8 (iv) hypothesis vs §0.1 line 49 | §5.8 (iv): "R₀ with ring endomorphisms ψ_r", ψ₁=id, ψ_rψ_s=ψ_(rs); §0.1: ψ_l(a_i)=a_i^l extended to K_g, ψ_2(q−1)=q²−1 a unit of K_g | owner is §0.1, as now written; none |
| Scaling condition for the consumer ring K_g[[z,T]] | monomial z^iT^j | ψ_l(z^iT^j)=z^(li)T^(lj) ∈ F^(l(i+j)) | §5.8's hypothesis holds; none |
| Description: counts of the change | diff against `main` | 29 added lines = 16 *Needs:* + 8 dependency-list items + 1 scope sentence + 4 supplier paragraphs | agrees; none |
| C01: `bundleDegree` vs pinned `vectorBundleDegree` | O(1) on P¹ | both χ₂(E)−rχ₂(O)=2−1=1 | same body; C01 |

The rows for every other statement stand as in the previous review, of `efa4dca`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| supplier paragraph "From TauCetiRoadmap.HabiroCyclotomicCompletions" | HabiroNahmSeries §5.8 | yes, at this head (bold label 5.8 in Layer 5; added by this pull request) | yes: (i) Exp/Log mutually inverse, (iv) series over R₀ with given ψ_r, (vi) agreement with HabiroCyclotomicCompletions §1.1 | its Downstream consumers line names this roadmap |
| same paragraph | HabiroCyclotomicCompletions §1.1 | yes, on `main` (unchanged by this pull request) | yes: substitutions q↦q^m, t↦t^m and the elementary plethystic exponential | unchanged clause of the sentence |

- Source locators: the changed sentence carries none; none of the 15 sampled targets lies in the changed line, and their rows stand as in the previous review.
- Cross-roadmap citations resolved: HabiroNahmSeries §5.8 at this head (its text since `efa4dca` changed only by code spans around formulas), SchemeKTheoryOperations §§6.2.1–6.2.2 (headings present), HabiroCyclotomicCompletions §1.1.
- Library declarations opened at the pin: `FiniteLocallyFreeSheaf.FixedRank.vectorBundleDegree` (`TauCeti/AlgebraicGeometry/VectorBundle/Degree.lean`).
- Automatic checks: all passed. Dependency check: `depcheck: 28 roadmaps, 141 edges, 0 problem(s)`, no UPWARD, CYCLE or `moved:` line.
- Elaboration: `lake env lean` on `Suggested.lean` gives only the two `sorry` warnings (lines 89, 99); the file is unchanged since `efa4dca`.
- Record: 0 headings, layers or Lean declarations removed, added or retitled against the merge base.
- Files changed by the pull request outside its own roadmap folders: none (every changed path lies in one of the folders the pull request owns).
- Description: the paragraph on this roadmap checked sentence by sentence against the diff and against §5.8's second Check (ψ_r=id gives partial sums t, 3t/2, 11t/6 modulo t², divergent).

Overlap check: read TopologicalMirrorSymmetryForHitchinSystems, SymmetricFunctions, HabiroNahmSeries; nothing shared. HabiroNahmSeries §5.8 is the single owner of Exp/Log over complete Adams-filtered algebras (its Scope and ownership separates it from SymmetricFunctions §4.5), and this roadmap cites it. The other open pull request of the same author that overlaps this one conflicts only in PadicHodgeTheory and QSeriesPartitionsAndMockModularForms, not in this folder, and the description states the order.

Source independence: changed passages only; 1 passage compared (the supplier paragraph at line 1544) with 1 source (S16 §1.4, pp.302–303), none shared; largest share S16, 84 of 102 parenthesised locators; the diff adds, removes or reorders no layer, so the contents were not compared again.

Research link: Layers 4–6 prove Schiffmann's theorem (S16, 2016) that counts of absolutely indecomposable bundles on curves over finite fields are specializations of universal elements of K_g; Layer 8 is the Mozgovoy–Schiffmann Higgs count (MS14, 2014); Layer 10 is Mellit's integrality and degree independence (M18, 2018; M20, 2020). Rests on the README summary and S16 §1.

## Not verifiable

- M20, FH58, SPR66, HES81, MFK94, KING94: settled as uncertified and cited by locator only; the changed sentence does not depend on their text.
- The description beyond the part quoted to this review (it is cut after the paragraph on MordellLawrenceVenkateshPartII): outside this check, except the sentences on the order with the overlapping pull request, which were read from the live description.

## Source issues

- none

## For the human reviewers

- none
