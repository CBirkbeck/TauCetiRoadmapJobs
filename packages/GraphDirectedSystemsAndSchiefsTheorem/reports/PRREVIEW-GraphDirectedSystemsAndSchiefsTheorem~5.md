# Review of GraphDirectedSystemsAndSchiefsTheorem (pull request #3908 at da25df7)

**Verdict:** accepted

**Summary.** Accepted: the whole roadmap was reviewed again after its move onto Tau Ceti's iterated function systems, and no finding remains. Every statement, route and Check was recomputed, the cited Tau Ceti and Mathlib declarations exist at the pin with the hypotheses the text gives them, and the proof of 3.2 now in `Suggested.lean` elaborates without `sorry`. There are two small corrections and two format notes, none blocking; four licence observations are left to the human reviewers, as before.

## C01 — 3.2 is called "not a target", but the library has no graph-directed system, so the theorem still has to be added to it

The Summary, 3.2, Scope and the module docstring say that existence and uniqueness of the attractor family "is proved in full here and is not a target". The proof in `Suggested.lean` is complete (it elaborates with no `sorry`), but that file is not part of the library: the pinned Tau Ceti has neither `GraphIFS` nor any statement about it, so an implementer of Layer 3 still has to state the theorem for the library's structure and carry the proof over. Read literally, "not a target" tells them Layer 3 asks for definitions only, while the Summary lists the result among the roadmap's four headline statements. Saying instead that 3.2 is a target whose proof is supplied in `Suggested.lean` (in the Summary line 23, 3.2 line 387, Scope line 637 and the docstring) would be accurate.

## C02 — The locator of 4.2 gives Theorem 2 of the source without the source's setting

In 4.2 (line 463) the statement, for multigraphs with every ratio in `(0, 1)`, is followed by "(Mauldin and Williams, Theorem 2, p. 812)" with no qualifier, where 3.2, 5.1 and 5.2 each say what the source assumes. The source's graph has at most one edge per ordered pair of vertices and asks only for cycle products below `1` (`MauldinWilliams1988` lines 44–53 and 88–94); its Theorem 2 also asserts `Φ(β) → 0`, which 4.2 does not state. "Theorem 2, p. 812, there for graphs with one edge per ordered pair and cycle products below `1`" would match the other locators; the multigraph form is already claimed as this roadmap's own in Scope.

## N01 — The docstring of `GraphIFS.hausdorffMeasure_pos_of_openSetCondition` says "positive and finite", the statement concludes positivity and the dimension

Finiteness is 5.1 (`GraphIFS.hausdorffMeasure_lt_top`); the docstring would say "positive `s`-dimensional Hausdorff measure (finite by 5.1) and Hausdorff dimension `s`".

## N02 — Six Mathlib names in "From Mathlib" stand without their files

`MeasureTheory.measure_union_add_inter` (`Mathlib/MeasureTheory/Measure/Basic.lean`), `IsOpen.measure_pos` and `Bornology.IsBounded.measure_lt_top` follow the entry of `Lebesgue/EqHaar.lean` as if they were in it; `Real.rpow_add`, `Real.rpow_le_rpow` (`Mathlib/Analysis/SpecialFunctions/Pow/Real.lean`) and `intermediate_value_Icc'` (`Mathlib/Topology/Order/IntermediateValue.lean`) have none.

## Previous findings

- C01 (previous) — repaired: the docstring of `GraphIFS.existsUnique_isAttractor` now reads "Theorem 1, there for similarities of `ℝᵐ` and cycle products below `1`; here for Lipschitz maps with ratios in `(0, 1)`".
- N01 (previous) — repaired: "`Mathlib/Data/Fintype/EquivFin.lean`: `Finite.of_surjective`" (the declaration is in that file at the pin).
- The previous review had no finding.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 words, cut-sets (Tau Ceti names) | `x/3`, `(x+2)/3`, words `[0,1]`, `[1,0]` at `0` | `F0(F1 0) = 2/9`, `F1(F0 0) = 2/3`; all 14 cited declarations found in the four files named | true | none |
| 1.2 `IFS.hausdorffMeasure_le_tsum` | `ι` empty; `s = 0`; `A = ∅`; `{0,1}` cover by itself; exponent `1/2` on `[0,1]` | sum `0 ≠ 1`; one map, `K` a point, `μH[0] A ≤ 1 = 0^0` term; `0 ≤ 0`; `2 > 1`; `∞ > 1` | true; `A ⊆ K` and `hs` needed | none |
| 1.3 null overlaps | one letter; map taken twice; empty word and `[1]` | no incomparable words; `μH[1]{0} = 0`; `[1/2,1]` has length `1/2` | true; route's set `Π` has one prefix per sequence | none |
| 2.1 `IFS.tfae_openSetCondition` | `E = 0` with two maps of ratio `1/2`; one map; exact overlaps; `3x/4`, `(3x+1)/4`; rotations | `s = 1`, `μH[1]{0} = 0`, images `{0}` not disjoint: all false; all true; 8 translations `0,1,3,4,6,9,10,12`, `log 8/log 9 < 1`; `s ≈ 2.409`; `ρ(0) = 1`, `ρ(1) = 1+i` | equivalence consistent on each | none |
| 2.1 route, steps (0)–(5) | constants | ball radius `1 + 3ε + 1 = 2 + 3ε`; `r_τ > θ·diam G_v ≥ θ r_σ`; `(r_σ^s + r_τ^s) > r_σ^s(1 + θ^s)` | sound; surjectivity from invariance of domain, declaration found | none |
| 2.2 closure of interior | `n = 0`; `(x+d)/3`; projected gasket; Cantor set | `K = E`, `μH[0] = 1`; `[0,1]`; maps `t/3`, `t/3+1/3`, `t/3+2/3`; `s ≠ 1` | true | none |
| 3.1 definitions, one-vertex Check | system on `Unit` built from a `TauCeti.IFS` | attractor, similarity, open set condition equivalent; matrix entry `= Σ rᵢ^β` (elaborated proofs) | Check true | none |
| 3.2 `GraphIFS.existsUnique_isAttractor` | elaboration of the proof; self-maps of `{0,1,3}` | no `sorry` at its line; 5 maps `(f0 = f1 = a, f3 = b, |a − b| ≤ 1)` | proved | C01 |
| 4.1 matrix, Perron root | one vertex no loop; empty `V`; golden mean | `A_0 = (0)` has no positive path; spectrum empty, `Φ = 0`; `λ² − λ − 1` | true | none |
| 4.2 `GraphIFS.strictAnti_perronRoot` | cycle `r, t`; triangular example; edge `1 → 2` only; empty `V` | `(rt)^(β/2)`, `s = 0`; `max(4·3^(−β), 2^(1−β))`, crossing `1.7095`, `s = 1.2619`; nilpotent, `Φ = 0`; `Φ = 0` | true; both hypotheses needed | C02 |
| 5.1 `GraphIFS.hausdorffMeasure_lt_top` | not strongly connected example; `s = 0` cycle | `2ⁿ · 2^(−n−1) μH[s] C` per level, sum `∞`; one path per length, bound `1/v₀` | true; connectivity needed | none |
| 5.2 `GraphIFS.hausdorffMeasure_pos_of_openSetCondition` | golden mean; two disconnected loops; `E = 0`; ratios `(1/2,1/2)` on Cantor maps | images `(0,1/2)`, `(1/2,3/4)`, `(0,1/2)`; `Φ(1) = max(2/3, 1) = 1`, `dim K₁ = log 2/log 3`; forces a single cycle, `μH[0] = 1`; `s = 1 ≠ log 2/log 3` | true; each hypothesis needed | N01 |
| 5.2 route (a)–(d) | counting constant | `r_σ > r_min ρ`; ball radius `(1 + D)ρ`; `c = (1+D)^n μH[n](ball)/(r_min^n m)`; `v₀(v) ≤ Σ c dⱼ^s max v₀` | sound | none |

Citations of other roadmaps in the changed sections:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | FractalGeometry 4.4 | yes, on main | yes: the open set condition, same body | defined there on that roadmap's own copy of the structure; fields equal those of `TauCeti.IFS` |
| 2.1 | FractalGeometry 4.4 | yes, on main | yes: `0 < μH[s] K` for similarities of a finite-dimensional real normed space under the condition | no boundedness asked of `U`, as here |
| 2.2 | FractalGeometry 4.4 | yes, on main | yes: `K ⊆ closure U`, and the condition with a bounded open set | second bullet of 4.4 |
| 5.2 (Check) | FractalGeometry 4.4 | yes, on main | yes: measure part and `dimH K = s` | used by the Check only |

- Source locators checked against the text: 11 (Bishop and Peres: Proposition 2.1.3 on printed p. 50, `BishopPeres` lines 2198–2206; Theorem 9.6.1 and its steps, lines 12357–12455, pp. 290–293; Corollary 9.6.2 and the gasket, lines 12458–12500; Definition 2.2.3, Lemma A.2.4. Mauldin and Williams: (3), Theorem 1, (5), Theorem 2 on p. 812, Theorem 3 on p. 813, proof of Theorem 1 on p. 815, Lemma V on p. 820, (69)–(71) on p. 821, `MauldinWilliams1988` lines 73–130, 207–230, 398–468).
- Library declarations opened at the pin: 27 Tau Ceti declarations (the iterated function system files, `MoranEquation.lean`, `HausdorffDistance.lean`, the three Perron–Frobenius files, `InvarianceOfDomain.lean`) and 24 Mathlib declarations, each by `#check` or in its file; `Matrix.IsIrreducible` is nonnegativity plus `Quiver.IsSStronglyConnected`.
- Elaboration: `Suggested.lean` gives 7 `sorry` warnings and nothing else. `#check @name` of the 17 declarations: every hypothesis of the README statements is in the signatures, none lost. One-tactic probe (`simp`, `rfl`, `infer_instance`, `simp_all`) closes none of the 7.
- Duplication: no graph-directed system, strong open set condition or Schief statement in the pinned Tau Ceti or in any roadmap on main or open; FractalGeometry's Scope names both subjects as outside it.
- Dependency check: `depcheck: 32 roadmaps, 121 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing changes outside the folder. The automatic checks all pass on this head.
- Pull request text: title and description agree with the head (7 targets with `sorry`, 3.2 proved, four Tau Ceti imports, pins Lean 4.37.0-rc1 and Tau Ceti `f98bd9c3c`).
- Downstream use: Schief's theorem, 6 clauses: similarity system → `TauCeti.IFS.IsSimilarity`; finite-dimensional normed space → Mathlib; attractor → `TauCeti.IFS.IsAttractor`; `Σ rᵢ^s = 1` → hypothesis; open set condition → 1.1 (FractalGeometry 4.4); strong condition → 2.1.
- Downstream use: the theorem of Mauldin and Williams, 7 clauses: system → 3.1; similarity → 3.1; strong connectivity → 4.1 (`Matrix.IsIrreducible`); open set condition → 5.2; attractor → 3.1 (existence 3.2); `Φ(s) = 1` → 4.1, 4.2; measure and `dimH` → Mathlib. Both elaborate; the one-vertex specialisation was written in a scratch copy and agrees with the single-system notions.

Overlap check: read FractalGeometry, ProjectionsSlicesAndKakeya, AnalysisOnTheSierpinskiGasket (main), SelfAffineCarpets, DimensionOfMeasuresAndDigitSets (open); shared objects are the open set condition and the Moran–Hutchinson theorem, owner FractalGeometry, copied and cited here; iterated function systems and attractors are Tau Ceti's; nothing else shared.

Source independence: 12 passages compared with 2 sources (routes of 1.2, 1.3, 2.1, 2.2, 3.2, 4.2, 5.1, 5.2, the definitions of 3.1 and 4.1, two docstrings), none shared; largest share MauldinWilliams1988, 10 of 17 locators; contents compared with MauldinWilliams1988: independent (Layers 3, 4, 5 follow the order the Needs lines of 4.1, 5.1 and 5.2 force; Layers 1 and 2 are not from it).

Research link: Layer 2 is the theorem of Schief 1994 (after Bandt and Graf 1992), whose corollary Bishop and Peres relate to self-similar tilings (Kenyon 1997); Layers 3–5 are the dimension theorem of Mauldin and Williams 1988 for strongly connected graphs. Rests on the README and on Bishop and Peres, Section 9.6.

## Not verifiable

- Schief 1994 (Proc. Amer. Math. Soc. 122): not read; the README cites it only through Bishop and Peres.
- The outside formalisations named in Scope (formal-papers, formal-papers-2026, lean-fractal-geometry and the others) were not opened in this round; their declaration names and statements are as the README gives them.

## Source issues

- **Misprint** in BishopPeres at Theorem 9.6.1, proof, Step 4, printed p. 293: the source says the strings `jτ` are taken in the cut-set at scale `|G_v|`; it should be the cut-set at scale `|G_(iσv)|`, as its next sentence has; affects nothing.

## For the human reviewers

- Licence: the main source of Layers 1 and 2 is the draft of 1 December 2015 of Bishop and Peres on the first author's course page; its numbering and pages may differ from the published book (README References).
- Licence: the Mauldin and Williams text is a journal scan hosted on the first author's page (README References).
- Licence: the route of 2.1 keeps the five-step division and the notation of the source's proof (`Γ(v)`, `G`, `G*`, `π_b`, `θ`, `δ`); no sentence is shared (`BishopPeres` lines 12373–12455).
- Licence: `GraphIFS.existsUnique_isAttractor`, `strictAnti_perronRoot`, `perronRoot`, `weightMatrix` share name stems with google-deepmind/formal-papers, which README Scope credits; the statements differ as Scope describes, and the proof of 3.2 was not compared with that repository's.
