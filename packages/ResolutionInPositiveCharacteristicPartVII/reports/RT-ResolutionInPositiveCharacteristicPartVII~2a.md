<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45702#issuecomment-8080782610 -->
Red team round 2 pass a (claude) of 59c4eda

Verdict: accepted

**Source independence:** 10 passages compared with 1 source (OAI26lib: the docstrings of `IsLevel`/`InLevel`, `MarkedEmbedding`, `IsRigid`, `FrobeniusStep`, `weightedAverage`, `mem_of_separable_of_close`, the module docstrings of EmbeddingBound.lean and BasisDescent.lean, the proof comment of `descend_fullResidueRank` and the statement of `exists_potent_arc_of_residue_rank_lt`, beside 1.2, 1.3, 4.1, 3.2, the Krasner unit, 3.3, 5.3–5.4, 4.4 and the two docstrings of `Suggested.lean`), none shared beyond formulas and hypothesis lists; largest share OAI26lib, the only source, all 30 locator blocks; contents compared with OAI26lib: independent (a Lean library with no table of contents; its folder Arcs is divided among Layers 1–6, and the order of the layers is forced by the needs of 2.5, 3.3, 5.2, 5.3, 6.1, 6.4 and 7.2).

**Research link:** 5.4, 6.1 and 7.3 are the three statements from which the formal library of OpenAI (2026; OAI26lib, AffineResolution.lean and Supported.lean, named in 8.1) derives graded affine and log resolution in characteristic `p`, the input that DivisorClassesOnSurfacesOverFiniteFields names for its function-field goal. Rests on the README (Summary, 8.1) and the library files read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance for OAI26lib (github.com/openai/math at 25d68c0, unrefereed; the four headline declarations opened this round). Field: valued fields and resolution of singularities, mathematics. No cited author matches the pull request's author. Lowest rung: Tau Ceti's p-bases and unit balls.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding in this round; three small corrections and four format notes, none blocking.
All four findings of round 1 are repaired in the text (one of them holds only against the board's
main, which this branch has not yet taken: C01). The 31 sections of the README, the two Lean
declarations and the two added units were read whole and recomputed; 125 supplier citations were
opened; 60 declarations of the formal library were found in the 25 files fetched this round.

Source independence: 10 passages compared with 1 source (OAI26lib: the docstrings of `IsLevel`/`InLevel`, `MarkedEmbedding`, `IsRigid`, `FrobeniusStep`, `weightedAverage`, `mem_of_separable_of_close`, the module docstrings of EmbeddingBound.lean and BasisDescent.lean, the proof comment of `descend_fullResidueRank` and the statement of `exists_potent_arc_of_residue_rank_lt`, beside 1.2, 1.3, 4.1, 3.2, the Krasner unit, 3.3, 5.3–5.4, 4.4 and the two docstrings of `Suggested.lean`), none shared beyond formulas and hypothesis lists; largest share OAI26lib, the only source, all 30 locator blocks; contents compared with OAI26lib: independent (a Lean library with no table of contents; its folder Arcs is divided among Layers 1–6, and the order of the layers is forced by the needs of 2.5, 3.3, 5.2, 5.3, 6.1, 6.4 and 7.2).

Research link: 5.4, 6.1 and 7.3 are the three statements from which the formal library of OpenAI (2026; OAI26lib, AffineResolution.lean and Supported.lean, named in 8.1) derives graded affine and log resolution in characteristic `p`, the input that DivisorClassesOnSurfacesOverFiniteFields names for its function-field goal. Rests on the README (Summary, 8.1) and the library files read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance for OAI26lib (github.com/openai/math at 25d68c0, unrefereed; the four headline declarations opened this round). Field: valued fields and resolution of singularities, mathematics. No cited author matches the pull request's author. Lowest rung: Tau Ceti's p-bases and unit balls.

## Round 1 findings, verified at this head

| round 1 remark | state | witness at this head |
|---|---|---|
| pass a, F01 (P1): Parts II and III have no accepted text, and three cited supplier sections exist nowhere | repaired in the text; the branch itself is behind (C01) | On the board's main both designs are accepted (their `design/review.json`: "status": "accepted", 0 findings) and `merge-order/ORDER.txt` lists Part III at line 503 and Part II at line 504, before this roadmap at 524. I opened both designs there: *p-bases of rings* (clauses (a), (d), (f)), *valuation p-bases* ((a), (b), (d)) and *graded rings of valuations* ((a), (b)) are stated in Part II's design with the content 1.2, 2.1, 4.4, 5.1, 6.2–6.4, 7.1 and 7.2 use; Part III §§1.1, 1.2, 1.4, 2.1–2.4, 3.1, 3.3, 4.1 and 4.2 exist with the content used. The tree of this head has neither design and its order file has neither line. |
| pass a, F02 (P2): the rescaling used in step 5 of 7.3 is stated nowhere | repaired | New section 7.4, "there are `q ∈ K`, `q ≠ 0`, and a formal motion `τ` of `A` with `τ_j(f) = q^j·σ_j(f)` for every `j ≥ 0` and every `f ∈ K`", with the hypotheses of `exists_rescaling`; step 5 of 7.3 and its needs line cite 7.4. Recomputed: step 4 of its route (the term `r = 0` is `(a²C_e(f))^p·q^(j−1)·b^p·σ_j(x^e)`, in `b·A` since `p ≥ 2`; the term `s = 0`, `r > 0` needs `b·x^e ∈ A`, which step 2 provides through `σ_0(x^e) = x^e`), and its three Checks (below). No new error. |
| pass a, F03 and pass b, F01 (P2): "by uniqueness in `K`" in route (1) of the unit for DerivedDeRhamCohomology | repaired | The unit now reads "by uniqueness in `L′`, of which the family is a p-basis, its coefficients in `L′` are those in `L″`. Any two members contain a third, so the coefficients of the element in one member lie in every member". On `K = 𝔽_p(s)`, `L = 𝔽_p(s^p)`, `y = (s^p)` the argument goes through (one member), and the new first Check states that instance correctly. |
| pass a, F04 (P2): the Krasner unit widened the filed statement without keeping it | repaired | The unit: "In particular this holds for every nontrivially normed field `F` (Mathlib `NontriviallyNormedField`)"; the README contract for DefectOfValuedFields §4.3 names it as "the case used in 6.3(iii)". |
| pass a, C02 and pass b, C03 (needs lines) | repaired | 2.2, 2.3, 2.4 and 5.4 now list 1.3; 2.6 lists 1.3 and Part IV 7.1; 3.3 lists 1.2, 1.3 and Part IV 7.1; 5.1 and 5.2 list Part IV 7.1. No cycle: 1.3 needs 1.1 and 1.2 only. |
| pass a, C03 (the Check of 6.4) | repaired | Retitled "The distortion hypothesis cannot be met by `𝔽_p(t, s)`", ending "The statement says nothing of this `K`." |
| pass a, C04 (Checks of 2.1) | repaired | Both open "For `Z` complete". |
| pass a, C05 (carrier of the Krasner unit) | repaired | "Let `F` be a normed field (Mathlib `NormedField`: …), with the topology of its norm". |
| pass b, C04 (clause (a) of *graded rings of valuations* in 6.3) | repaired | Step 3 of the route of 6.3, its needs line and the contract cite clause (a). |
| pass b, C05 (second Check of 6.2) | repaired | "For ultrametric `F` … by orthogonality and the ultrametric inequality (6.2(a))". |
| pass a, N03; pass b, N03 | repaired | Module docstring: "whose definition is that of ResolutionInPositiveCharacteristicPartIV §6.1"; Check of 5.1: "a nonzero multiple `c·T`, `c ∈ k`". |
| pass a, C01 and pass b, N01 (no section sign on the citations of Parts III, IV, VI) | not changed; the reason given holds | See C02. |
| pass b, C02 (needs lines cite the two units by layer and title) | not changed; the reason given holds | The two units are not in the suppliers on main, and the contracts, Scope and the routes carry the ids. |
| pass a, N02 (§4.3 where §4.2 is free on main) | not changed; the reason given holds | Part VI's accepted design adds §4.2 to that layer (its contract "Addition: §4.2, relatively separably closed subfields of henselian fields"), and Part VI precedes this roadmap. |
| pass b, N02 (form of the needs line of the DerivedDeRhamCohomology unit) | not changed; the reason given holds | The last unit of that layer on main, §0.26, writes "*Needs:* §0.18; §0.19; §0.22; …". |
| pass a, N01 and pass b, C01 (two adders of DerivedDeRhamCohomology §0.27) | stands | N01. |

No repair introduced an error that I could find; the new section 7.4, the changed route and Check of
the DerivedDeRhamCohomology unit, the added sentence of the Krasner unit and the changed needs lines
were each recomputed (rows of the adversarial table marked *new*).

## C01 — The citations of Parts II and III hold against the board's main and not against the tree of this head.

A reader of this head who follows a needs line of 6.3, 6.4 or Layer 7 to its supplier finds no text:
the folders of ResolutionInPositiveCharacteristicPartII and ResolutionInPositiveCharacteristicPartIII
hold a filed text and reports and no design, and `merge-order/ORDER.txt` lists Parts I, V, IV, VI and
VII (lines 468, 502, 520, 521, 522) and neither Part II nor Part III. On the board's main both
designs are accepted and the order has them at lines 503 and 504, before this roadmap; I checked
every cited section and clause against those two texts (table below). Nothing in the README needs to
change. The branch has to take main before the port, so that the order it carries has both
suppliers above this roadmap; until then the dependency check's "0 problem(s)" says nothing about
these two edges (C02).

## C02 — On needs lines and in Dependencies paragraphs the sections of Parts III, IV and VI are written without the section sign, and the checks are silent about those edges.

Carried from round 1, where the repair declined it with a tested reason, which I confirm: Parts III,
IV and VI are designs on the board, not folders the section check can open, so a signed citation
there is refused as naming no roadmap. The cost of the bare form is that nothing checks these 94
citations: the dependency check reports no problem at this head although this head's order file
lacks Part III, which the needs lines of 6.3, 6.4 and 7.1–7.4 cite, and this roadmap has sections 1.1
to 7.4 of its own with the same numbers (`ResolutionInPositiveCharacteristicPartIV 3.1` in the needs
line of 1.3 stands beside this roadmap's own 3.1). I checked each of them by hand instead (table
below). Restore the sign (`ResolutionInPositiveCharacteristicPartIV §3.1`) on these lines when the
package is ported and the three roadmaps have folders; the citations themselves are right.

## C03 — The route of 1.2 rests the uniqueness of the norm on a Mathlib theorem that asks for a nontrivially normed base, while 1.2 allows a trivially normed `D`.

Step 1 of the route of 1.2 and step 2 of the route of 2.5 cite Mathlib `spectralNorm_unique`, and
step 1 of 1.2 says "`D` is complete for a rank-one valuation". At the pin that theorem stands under
`[NontriviallyNormedField K]` and `[IsUltrametricDist K]`
(`Mathlib/Analysis/Normed/Unbundled/SpectralNorm.lean`), and 1.2 assumes only "`D` complete": for
`D = 𝔽_p` with the trivial norm inside an algebraically closed `Z` the facts (a)–(g) are asserted and
the cited theorem does not apply. The facts are true there (a multiplicative norm on a finite
extension of a trivially normed field is trivial, since an algebraic element and its inverse both
have norm at most one; the levels over `𝔽_p` are the `𝔽_(p^n)`), so no statement changes; an
implementer needs one clause in step 1, "for a trivially normed `D` the norm of `M` is trivial", and
the same word in the supplier contract for `spectralNorm_unique`. In 2.5(v) the base `C` contains
`k`, which has all radii, so the theorem applies as cited.

## N01 — DerivedDeRhamCohomology §0.27 is added both by this package and by the open pull request of ResolutionInPositiveCharacteristicPartV (there "p-bases of local rings and regularity over a perfect field"): the second to merge renumbers its addition and its citations. Part V is earlier in the merge order, and the accepted designs of Parts II, III and IV cite §0.27 in Part V's sense (Part II takes §0.28 "after DerivedDeRhamCohomology §0.27, which ResolutionInPositiveCharacteristicPartV adds there"), so the renumbering falls on this package's unit and on its citations in the Conventions, 2.1, 4.1, Scope and the contracts.

## N02 — 7.3 lists 7.4 on its needs line, a section after it. No cycle arises (7.4 needs Part III 2.1, 2.2, 3.1 and Mathlib only, and the section check passes); a reader who builds in order would expect the rescaling before its use. It could stand before 7.3, or the line could stay as it is.

## N03 — The unit for DerivedDeRhamCohomology comes without declarations, the package's report saying that neither supplier's `Suggested.lean` carries per-section signatures. For the section the unit rests on this is not so: §0.23 has `IsPBasis`, `pBasis_kaehler_basis` and `kaehler_finiteDimensional_iff` in `TauCetiRoadmap/DerivedDeRhamCohomology/Suggested.lean`, and the other adder of that layer supplies declarations with its unit. Clauses (1) and (2) are statable with `TauCeti.IsPBasis` on subfields; a signature for them would be welcome, and its absence blocks nothing.

## N04 — In the Krasner unit, "the completion of `F`, which is complete of height one, hence henselian" is of height zero when the absolute value is trivial (still henselian); "of height at most one" covers the case the unit itself allows.

## Verified sound

**Counts.** 2 Lean declarations read (the whole of `Suggested.lean`, 84 lines); 31 README sections
read (all 2108 lines), with their 31 needs lines; 2 added units read whole; 60 declarations of
OAI26lib located in 25 files fetched from the repository at commit 25d68c0 (`IsLevel`, `InLevel`,
`MarkedEmbedding`, `IsClose`, `IsRigid`, `automorphisms`, `ReflectsCloseness`,
`automorphisms.finite_closure`, `automorphisms.exists_finite_galoisStable`,
`IsGaloisStable.exists_fixed_field`, `ReflectsCloseness.of_embeddings`,
`exists_realizing_group`, `AdmissibleBasis.exists_fixed_field`, `exists_strict_subfield`,
`exists_descending_chain`, `CoordinateBasis.iInf`, `FullResidueRank.of_finite_extension`,
`AdmissibleBasis.of_finite_extension`, `PreservesUnitBall`, `norm_sub_center_le_one`, `of_frame`,
`frame_of_conjugates`, `lift`, `Averaging`, `card_le_degreeBound`, `CodimensionOneBasis`,
`FrobeniusTower`, `ResidueWitness`, `FrobeniusTower.orthonormalPBasis`, `Oscillation`,
`exists_oscillation`, `exists_residueWitness`, `descend_fullResidueRank`,
`fullResidueRank_of_extension`, `not_completeCoordinateBasis_empty`, `pow_image`,
`of_finite_extension`, `infinite_residue_iInf`, and further `exists_level_split`,
`exists_maximal_shift`, `isTate_of_rigid`, `exists_shift_nontrivial_reduction`,
`exists_with_trivial_compatible_embeddings`, `exists_rigid_basis`, `exists_admissibleBasis_tail`,
`DefectField.isEmpty`, `exists_potent_arc_of_residue_rank_lt`, `GaussCylinder`,
`exists_of_denselyNormedField`, `exists_perfect_subfield`, `exists_dense_pBasis`,
`mem_of_separable_of_close`, `not_isPIndependent_residue`, `isPotentArc_comp`,
`hasPotentExtension_of_graded_trdeg_lt`, `HasMotionForFiniteTests`,
`hasMotionForFiniteTests_of_hasPotentExtension`, `exists_motion_of_not_isAbhyankar`,
`isAbhyankar_of_coarsening`, `exists_rescaling`); for 22 of them the statement was put beside the
README's, hypothesis by hypothesis, and agrees (among them the four headlines, 1.4(iv), (v), 2.2,
2.3, 3.1(i)–(iv), the structure of 3.2, 3.3, 4.2(ii), 4.3(i), (ii), 4.4(i), (ii), 6.2, 7.1, 7.2);
59 Checks read against their statements, those with a computed value recomputed (values in the table
below); 125 supplier citations opened (table);
24 Mathlib and 11 Tau Ceti names found at the pins.

**Headline theorems.** Four: 5.4 (defect fields are empty), 6.1 (the potent-arc theorem), 6.4
(potent extensions of function fields), 7.3 (Abhyankar equality from the coarsening). 6.1 is stated
in `Suggested.lean`; the module docstring names the other three with the carrier each lacks (metric
ultrapowers and diagonal data; the graded ring of a valuation; log valuations in the hyperreals,
scales, capped motions). I found none of these carriers at the pins. No padding: the file has one
definition, which the theorem needs, and one theorem.

**Declarations of `Suggested.lean`.**

| declaration | context | README side | Lean side | result |
|---|---|---|---|---|
| `IsPotentArc` (def, real body) | no section variables; `{E Ω} [NormedField E] [NormedField Ω] [Algebra E Ω] (r : ℝ) (a : E →+* PowerSeries Ω)` | Part IV §6.1: `r > 0`; `a_0(f)` the image of `f`; `‖a_m(f)‖·r^m ≤ ‖f‖`; `‖a_m(f)‖·r^m → 0`; for every `c < 1` some `f`, `m ≠ 0` with `c·‖f‖ < ‖a_m(f)‖·r^m` | the same five clauses, in that order | agree. Wrong models excluded: the constant map (`a_m = 0` for `m ≥ 1`, so the last clause fails at `c = 0`: `0 < 0` is false for `f ≠ 0`, and for `f = 0` both sides are `0`); `r ≤ 0` by the first clause. For `c < 0` the last clause holds trivially with `f = 1`, as intended (only `c` near `1` carries content). |
| `exists_isPotentArc_of_residue_rank_lt` | all binders in the signature: `Fact p.Prime`, `NormedField F`, `IsUltrametricDist F`, `CompleteSpace F`, `CharP F p`, `k : Subfield F`, `PerfectRing k p`, `hk`, `x : Fin n → F`, `hx : TauCeti.IsPBasis p x`, `hdense`, a `CharP` binder on the residue field, `hres` | 6.1: `F` complete ultrametric of characteristic `p`, `k` perfect with all radii, `x ∈ Fⁿ` a p-basis, `k(x)` dense, no `n` elements of `κ_F` p-independent | the same; the elaborated type lists every binder; `hres : ∀ a : Fin n → κ_F, ¬ IsPIndependent p a` | agree, and agree with the library's statement (`¬ ∃ a, IsPIndependent p a`). `n = 0`: `TauCeti.IsPIndependent` of the empty family is linear independence of the single p-monomial `1`, true, so `hres` is false and nothing is claimed, as the Check of 6.1 says. The `CharP` binder on the residue field is always satisfiable (the residue field of a field of characteristic `p` has characteristic `p`), so it removes no instance. |

I did not elaborate the file (no Lean command is given for this pass); the elaborated types above are
those recorded for this head, and the repair changed one docstring sentence only.

**The adversarial pass.**

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1(a) | `E = 𝔽_p((t))`, `Y = (t + t²)`, `u = 1/2`, `a = 1`; `Y = (0)`, `u = 1` | `|Y − t| = 1/4 = u·|t|`, `a²u = 1/2`; surjectivity: `z ↦ y − (e(z) − z)` has constant `a·u < 1`, fixed point gives `e(z) = y`. Second: `a²u = 1`, no automorphism sends `t` to `0` | holds; bound needed | none |
| 1.1(b) | `g(y) = y(t + t²)` on `𝔽_p((t))`; `A = 0` | `|g(y) − y| ≤ (1/2)|y|`, `g(t) ≠ t`, `t` has no p-th root; `|(g(z) − f(z))^(p^m)| ≤ d^(p^m)|y| → 0` | holds; roots needed | none |
| 1.2 definition | `𝔽_(p²)((t))/𝔽_p((t))`; `D(u)`, `u^p − u = t⁻¹` | `|ω^p − ω| = 1`; `|u| = |t|^(−1/p) > 1`, `γ(u) − u = 1`, residue field `𝔽_p` so integral `x` move by `< 1` | level; not a level; integrality in the definition excludes the wrong model | none |
| 1.2(e) | `c ∈ 𝔽_(p²)` with `c + c^p = 1` | trace onto, `|c| = 1` | holds | none |
| 1.2(f) | route | `Σ_e a_e^p x^e = Σ_j w_j^p s_j`, norm `max_j |s_j|`, terms `max_(e,j)|a_(e,j)^p x^e| ≤ a·max_j|s_j|` | same distortion | none |
| 1.2(a)–(g) | `D = 𝔽_p` trivially normed | levels are the `𝔽_(p^n)`; the norm of `M` is trivial | statements hold; the cited Mathlib theorem does not apply | C03 |
| 1.3(i)–(iii) | `σ(y) = y(2t)`, `p ≠ 2`; Frobenius of `𝔽_(p²)` | `|σ(t) − t| = |t|`, not close; `γ` restricts to the inclusion and moves `ω` by `1` | holds | none |
| 1.4(iv) | `M = 𝔽_p(s)((t))`, `σ(s) = s(1 + t)`, `Y = {t}`; general: `G/G_N` for `G_N` the elements within `c^N` | `σ^m(s) = s(1 + t)^m ≠ s`; p-rank of `M` is `2` (`M^p = 𝔽_p(s^p)((t^p))`). In general commutators and p-th powers of elements within `c` lie within `c²` (`(1 + δ)^p = 1 + δ^p` in characteristic `p`), so each `G_N/G_(N+1)` is finite and `G_N = 1` once `a·c^N < 1` | holds; marks needed | none |
| 2.1(a)–(c) | chain `Ω ⊇ F ⊇ F ⊇ ⋯`; `F ⊆ Ω` | `(t; F)` is a coordinate basis by definition; `F̂ = F` has fewer than `n` p-independent residues, `Ω` not finite over `F`; in (b) `D̂ = Ĉ·D` finite over the complete `Ĉ` | holds; finiteness needed | none |
| 2.2 | `H = 1`; `H = Gal(M/D)`; non-abelian `G = H·Gal(M/D)` | `C = D` in both; fixed field of `G` is `M^H ∩ D = C`; an extension `hγ` of a `C`-embedding restricts to `D` as `h` | holds | none |
| 2.3 | `𝔽_(p²)((t))/𝔽_p((t))`, `γ` | identity on `C`, moves `ω` by `1`; route: `y − s = Σ_j e_j(t)(y − e_j(y))`, `|y − s| ≤ |t|c^(p^m)|y|`, `|τ(x) − x| ≤ max(d, ε_m)^(p^(−m))|x|` | holds; hypothesis needed | none |
| 2.5, 2.6 | `r = 0`; `D` rigid | `M = D`, `H = 1`, `C = D`; (a) has no marked embedding to start from | holds | none |
| 2.7(a) | `ℚ_3`, `q = 2`; uniqueness of diagonals | `2` is not a square modulo `3`; two diagonals of one sequence differ by a diagonal of `0`, of norm `0` for `Φ`-most indices | subfield hypothesis needed; route sound | none |
| 3.1(i), (ii) | `y = (1, 1 + t)`, `g = 1`, `σ: t ↦ t + t²`, `v = (−t⁻³(1 + t), t⁻³)` | `v·y = 0`; `σ(v)·y = −t²/(t + t²)³`, norm `(1/4)/(1/8) = 2` | orthonormality needed | none |
| 3.2 | `H = 1`; `|H|` prime to `p`; the cover read against the library's `reparam` | `S = A = C`, `ℓ = 0`, `P = T`, `Q` constant; `ℓ` injective additive into `κ_M` forces a p-group; `red(e)∘P = Q` with `deg Q < deg P` is consistent (`red(e) = Q∘P⁻¹`, a series) | holds | none |
| 3.3 | `s = 1`, `N = 1`, `r = 0`; against Part VI §7.1 | `q = 2`, `J = 2`, `B = p²`; `Λ(p, U, κ_D, N) = p^J(p, s, κ_D, N(N+1))`, `J = q·s²·(p^q)^r` | agree | none |
| 4.1 | `𝔽_p(s, t)`, `y = (t)`; `y = ∅` | `A_j = 𝔽_p(s^(p^j), t)`, `[A_j : A_(j+1)] = p`, `B = 𝔽_p(t)`; `A_j = D^(p^j)` of p-rank `2`, `s^(p^j)` alone no p-basis; `A_1 = D^p(y)` has p-rank `|y| + 1` (`[A_1 : A_1^p] = [D : D^p]`) | holds; codimension one needed | none |
| 4.2 | Hahn field `𝔽_p(s)((t^ℝ))`, `y = ∅` | p-rank `1`; `s^(p^j)` has residue outside `𝔽_p(s)^(p^(j+1))`, so `|s^(p^j) − e| ≥ 1`; `e = 0` gives `|z| ≥ 1` | holds | none |
| 4.3(i) | Taylor shift on `𝔽_p(s)`; constant motion | `F_1(s) = 1`, `F_1(s^p) = 0 = F_0(s)^p`, `F_2(s^p) = 1 = F_1(s)^p`; `F_0` is a maximum over the empty range, `0`; `F_n(1) = 0` by the Frobenius rule | holds | none |
| 4.3(ii) | last step | `F_(m+1)(x^(p^m)) = r^(p^m) = |c|`; an `e ∈ A_(m+1)` within `< 1` of the witness gives `F_(m+1)(x^(p^m)) < |c|` | holds | none |
| 4.4(i) | `C = D`, `D′ = D`, `T = D̂` | both hypotheses hold as `κ_D ⊆ κ_D̂`; `L = L^p(κ_T)`, a p-basis of `L` inside `κ_T` | returns the hypothesis | none |
| 5.1(i) | Hahn field, `x = (s)`, `y = (1)` | contractive exactly for `r ≤ 1`; `τ(1/s) = Σ(−1)^m s^(−1−m)T^m`, coefficients of norm `1`; `|τ_1(s)| = 1` | both alternatives fail, allowed | none |
| 5.2 | `D` rigid; step 2 | hypothesis on `a` vacuous; every `σ ≠ 1` of the group restricts into `S` (1.3(iii)), so `|σ(a) − a| = 1` and 3.3 applies | holds | none |
| 5.3 | `d = 0`; step 3 | `(∅; B)` complete, excluded by 4.4(iii); `A_m = A_(m+1)(X_0^(p^m))` of degree `p`, so `X_0^(p^m) ∉ A_(m+1)` | holds | none |
| 5.4 | `n = 0`; `κ_Ω` finite | (defect) fails for the empty family; a finite `κ_Ω` would give `κ_F` p-rank `n` | holds | none |
| 6.1 | `n = 0`; Hahn field | hypothesis false; residue p-rank `1 = n` | nothing claimed | none |
| 6.2 | `|K^×| = 2^ℤ`; perturbed norms | `e^(1/2) = 1.6487`, distances `0.6487` and `0.3513` to `1` and `2`; for `r = m ≠ 0`: `round(nr) + m = m(n + 1) ≠ m(n + 1 + δ_n)`, so the norm differs from `e^r` | dense image needed; route sound | none |
| 6.3(ii), (iii) | `p = 2`; `n = 0` | `τ(1, 0) = τ(1/2, 0)²`; `K` finite separable over `k`, `y = (α + λz)`, `F^p(y)` closed and dense | holds | none |
| 6.4 | `𝔽_p(t, s)`, `t`-adic | graded ring `𝔽_p[τ^(±1)]`, `1 < 2`; completion `𝔽_p((t))` of p-rank `1 < 2`, so no p-basis of finite distortion | hypothesis cannot be met | none |
| 7.1 | constant map, `c = 0`, `d = 0` | tests hold with `−∞ ≤ w(f)`; violation fails at `j = 0` (`w(y) < w(y)`) and at `j > 0` (`−∞`) | violation carries the content | none |
| 7.2 | values in `ℝ·R`; `k(s, t)`, `v = −ε·ord_t f(φ, t)` | `α_R∘v` trivial, `κ_m = K`, `w = v/R`; values in `ℤ·ε`, graded ring of transcendence degree `1 < 2` | in scope | none |
| 7.3 | `|x| = 2`, `p = 3`, `N = 1`; weights after rescaling | volume bound `2R`, `C = 8`, loss `8R = |x|(p − 1)·2R`; `v(q^jσ_j f) + j(c − v(q)) = v(σ_j f) + jc` | agree with Part III §§2.4(ii), 3.3(iii) | none |
| 7.4 (*new*) | `A = k[t², t³]`, `p = 3`, `x = (t²)`; `σ(t) = t + Σ t^(−j²)T^j`; `q = 0`; `p = 2` | `σ(t) = t(1 + T/t²)^(1/2)`, coefficient of `T/t` is `1/2 = −1`, `σ_3(t³) = −t⁻³`; `a = t²`, `q = t^12`, `q³σ_3(t³) = −t^33 ∈ A`; order `j·ord(q) − j² < 0` for large `j`; `τ` constant; `a^(p−2) = 1` | holds; cutoff and `q ≠ 0` needed | none |
| DerivedDeRhamCohomology unit (1) (*new route*) | `𝔽_p(s) ⊇ 𝔽_p(s^p)`, `y = (s^p)`; three members `L₃ ⊆ L₁ ∩ L₂` | in `K`: `s^p = 1^p·y = s^p·y⁰`; in `L`: only `1^p·y`; coefficients in `L₁` equal those in `L₃`, hence those in `L₂` | holds | none |
| the same unit (2), (3) | `𝔽_p(s, t)`, `y = (t)`; `𝔽_p(t)`, `y = ∅`; `y = ∅` in `𝔽_p(s, t)` | `K_2 = K^(p²)(y^p)(y) = K^(p²)(y)`; `B = 𝔽_p(t)`; `B = 𝔽_p`; `[L : L^p] = [K : K^p]` for `K/L` finite; `s^(p^j)` alone no p-basis | holds | none |
| Krasner unit | `ℚ_7`, `x = √2`; trivial norm; `ℂ ⊇ ℚ`, `x = i` | `N′(x) = 1 − b(x)P′(x) = c(x)P(x) = 0`; `ε = 1/(2K + 2) ≤ 1/2`, `Kε < 1/2`; trivial: `|y − x| < 1/2` forces `y = x`; `|y − i| ≥ 1` for real `y` | holds | N04 |

**Supplier citations.** Every cross-roadmap item of every needs line, opened where the column says.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ResolutionInPositiveCharacteristicPartIV 3.1 | accepted design on the board's main | yes | distortion; (b), (c) finite distortion in complete fields |
| 1.1 | ResolutionInPositiveCharacteristicPartIV 3.5 | accepted design on the board's main | yes | (a) bound, (b) uniqueness, (c) existence with a²r < 1 |
| 1.2 | LocalFieldsRamificationPartII §2.2 | main | yes | inertia subgroup, its fixed field the maximal unramified extension |
| 1.2 | LocalFieldsRamificationPartII §2.3 | main | yes | unramified extensions; over henselian K ↔ finite separable residue extensions; Checks list 𝔽_(p^r)((t)) |
| 1.2 | DerivedDeRhamCohomology Layer 0 (p-bases of rings) | planned in the accepted design of ResolutionInPositiveCharacteristicPartII; not in the supplier on main | yes | clauses used exist there with the content used |
| 1.2 | ResolutionInPositiveCharacteristicPartIV 3.1 | accepted design on the board's main | yes | distortion; (b), (c) finite distortion in complete fields |
| 1.3 | ResolutionInPositiveCharacteristicPartIV 3.1 | accepted design on the board's main | yes | distortion; (b), (c) finite distortion in complete fields |
| 1.3 | ResolutionInPositiveCharacteristicPartIV 3.5 | accepted design on the board's main | yes | (a) bound, (b) uniqueness, (c) existence with a²r < 1 |
| 1.4 | ResolutionInPositiveCharacteristicPartIV 1.2 | accepted design on the board's main | yes | frame norm, (b) isometric maps, (c) integral frames, (d) ratios |
| 1.4 | ResolutionInPositiveCharacteristicPartIV 3.1 | accepted design on the board's main | yes | distortion; (b), (c) finite distortion in complete fields |
| 1.4 | ResolutionInPositiveCharacteristicPartIV 3.5 | accepted design on the board's main | yes | (a) bound, (b) uniqueness, (c) existence with a²r < 1 |
| 2.1 | DerivedDeRhamCohomology Layer 0 (intersections and the Frobenius chain of a p-independent family) | the unit of this package | yes | clause (1); reviewed below as part of the package |
| 2.1 | DerivedDeRhamCohomology Layer 0 (p-bases of rings) | planned in the accepted design of ResolutionInPositiveCharacteristicPartII; not in the supplier on main | yes | clause (f) |
| 2.1 | DefectOfValuedFields §1.1 | main | yes | fundamental inequality: residue extension of a finite extension is finite |
| 2.1 | DefectOfValuedFields §4.1 | main | yes | last bullet: finite-dimensional spaces over a complete field are complete |
| 2.1 | ResolutionInPositiveCharacteristicPartIV 6.3 | accepted design on the board's main | yes | diagonal data; (a) countable intersections, (b) spherical completeness, (c) balls |
| 2.1 | ResolutionInPositiveCharacteristicPartIV 7.1 | accepted design on the board's main | yes | defect fields, D̂, coordinate bases, full residue rank, complete, admissible; (a)–(c) |
| 2.4 | ResolutionInPositiveCharacteristicPartIV 3.1 | accepted design on the board's main | yes | distortion; (b), (c) finite distortion in complete fields |
| 2.4 | ResolutionInPositiveCharacteristicPartIV 6.3 | accepted design on the board's main | yes | diagonal data; (a) countable intersections, (b) spherical completeness, (c) balls |
| 2.5 | ResolutionInPositiveCharacteristicPartIV 1.2 | accepted design on the board's main | yes | frame norm, (b) isometric maps, (c) integral frames, (d) ratios |
| 2.5 | ResolutionInPositiveCharacteristicPartIV 7.1 | accepted design on the board's main | yes | defect fields, D̂, coordinate bases, full residue rank, complete, admissible; (a)–(c) |
| 2.6 | ResolutionInPositiveCharacteristicPartIV 7.1 | accepted design on the board's main | yes | defect fields, D̂, coordinate bases, full residue rank, complete, admissible; (a)–(c) |
| 2.7 | ResolutionInPositiveCharacteristicPartIV 6.3 | accepted design on the board's main | yes | diagonal data; (a) countable intersections, (b) spherical completeness, (c) balls |
| 3.1 | ResolutionInPositiveCharacteristicPartIV 1.2 | accepted design on the board's main | yes | frame norm, (b) isometric maps, (c) integral frames, (d) ratios |
| 3.2 | ResolutionInPositiveCharacteristicPartIV 2.1 | accepted design on the board's main | yes | bounded series, reduction |
| 3.2 | ResolutionInPositiveCharacteristicPartIV 2.2 | accepted design on the board's main | yes | motions, Tate values, dist < 1 gives trivial reduction |
| 3.2 | ResolutionInPositiveCharacteristicPartIV 7.1 | accepted design on the board's main | yes | defect fields, D̂, coordinate bases, full residue rank, complete, admissible; (a)–(c) |
| 3.2 | AdditivePolynomialsAndWoundUnipotentGroups §2.3 | main | yes | Galois-stable finite 𝔽_q-subspaces ↔ additive polynomials; names AddSubgroup.additivePolynomial |
| 3.3 | ResolutionInPositiveCharacteristicPartIV 5.1 | accepted design on the board's main | yes | frame actions, (a) degree N |
| 3.3 | ResolutionInPositiveCharacteristicPartIV 7.1 | accepted design on the board's main | yes | defect fields, D̂, coordinate bases, full residue rank, complete, admissible; (a)–(c) |
| 3.3 | ResolutionInPositiveCharacteristicPartIV 8.3 | accepted design on the board's main | yes | Cartier data; (i) cover of a finite subset of k[t], (ii) integral coordinates |
| 3.3 | ResolutionInPositiveCharacteristicPartVI 7.1 | accepted design on the board's main | yes | J(p,n,k,m) = m·n²·(p^m)^ρ, Λ = p^J(p,n,k,N(d+1)) |
| 3.3 | ResolutionInPositiveCharacteristicPartVI 10.4 | accepted design on the board's main | yes | (b) dist < 1 and Tate substitution, (c) deg c_B ≤ Λ(p,U,κ_D,d) |
| 4.1 | DerivedDeRhamCohomology Layer 0 (intersections and the Frobenius chain of a p-independent family) | the unit of this package | yes | reviewed below as part of the package |
| 4.2 | ResolutionInPositiveCharacteristicPartIV 3.1 | accepted design on the board's main | yes | distortion; (b), (c) finite distortion in complete fields |
| 4.3 | ResolutionInPositiveCharacteristicPartIV 2.1 | accepted design on the board's main | yes | bounded series, reduction |
| 4.3 | ResolutionInPositiveCharacteristicPartIV 3.1 | accepted design on the board's main | yes | distortion; (b), (c) finite distortion in complete fields |
| 4.3 | ResolutionInPositiveCharacteristicPartIV 6.3 | accepted design on the board's main | yes | diagonal data; (a) countable intersections, (b) spherical completeness, (c) balls |
| 4.4 | DefectOfValuedFields §1.1 | main | yes | fundamental inequality: residue extension of a finite extension is finite |
| 4.4 | DerivedDeRhamCohomology Layer 0 (p-bases of rings) | planned in the accepted design of ResolutionInPositiveCharacteristicPartII; not in the supplier on main | yes | clauses used exist there with the content used |
| 4.4 | ResolutionInPositiveCharacteristicPartIV 3.2 | accepted design on the board's main | yes | (b) spherically complete with all radii: equal p-ranks, orthonormal p-basis |
| 4.4 | ResolutionInPositiveCharacteristicPartIV 5.4 | accepted design on the board's main | yes | (a) wound reduction under a contractive map |
| 4.4 | ResolutionInPositiveCharacteristicPartIV 7.1 | accepted design on the board's main | yes | defect fields, D̂, coordinate bases, full residue rank, complete, admissible; (a)–(c) |
| 4.4 | ResolutionInPositiveCharacteristicPartIV 8.3 | accepted design on the board's main | yes | Cartier data; (i) cover of a finite subset of k[t], (ii) integral coordinates |
| 4.4 | ResolutionInPositiveCharacteristicPartVI 5.4 | accepted design on the board's main | yes | (a), (b) algebraic frames with integral ratio |
| 4.4 | ResolutionInPositiveCharacteristicPartVI 10.3 | accepted design on the board's main | yes | data of Cartier data have wound reduction |
| 5.1 | DerivedDeRhamCohomology Layer 0 (p-bases of rings) | planned in the accepted design of ResolutionInPositiveCharacteristicPartII; not in the supplier on main | yes | clauses used exist there with the content used |
| 5.1 | ResolutionInPositiveCharacteristicPartIV 2.2 | accepted design on the board's main | yes | motions, Tate values, dist < 1 gives trivial reduction |
| 5.1 | ResolutionInPositiveCharacteristicPartIV 3.6 | accepted design on the board's main | yes | (b) largest contractive radius, F complete with all radii |
| 5.1 | ResolutionInPositiveCharacteristicPartIV 7.1 | accepted design on the board's main | yes | defect fields, D̂, coordinate bases, full residue rank, complete, admissible; (a)–(c) |
| 5.1 | ResolutionInPositiveCharacteristicPartIV 8.3 | accepted design on the board's main | yes | Cartier data; (i) cover of a finite subset of k[t], (ii) integral coordinates |
| 5.1 | ResolutionInPositiveCharacteristicPartVI 8.4 | accepted design on the board's main | yes | factorisation of a transported frame |
| 5.1 | ResolutionInPositiveCharacteristicPartVI 10.3 | accepted design on the board's main | yes | data of Cartier data have wound reduction |
| 5.1 | ResolutionInPositiveCharacteristicPartVI 10.4 | accepted design on the board's main | yes | (b) dist < 1 and Tate substitution, (c) deg c_B ≤ Λ(p,U,κ_D,d) |
| 5.2 | ResolutionInPositiveCharacteristicPartIV 3.1 | accepted design on the board's main | yes | distortion; (b), (c) finite distortion in complete fields |
| 5.2 | ResolutionInPositiveCharacteristicPartIV 3.2 | accepted design on the board's main | yes | (b) spherically complete with all radii: equal p-ranks, orthonormal p-basis |
| 5.2 | ResolutionInPositiveCharacteristicPartIV 5.5 | accepted design on the board's main | yes | norm gap Δ > 1 |
| 5.2 | ResolutionInPositiveCharacteristicPartIV 6.3 | accepted design on the board's main | yes | diagonal data; (a) countable intersections, (b) spherical completeness, (c) balls |
| 5.2 | ResolutionInPositiveCharacteristicPartIV 7.1 | accepted design on the board's main | yes | defect fields, D̂, coordinate bases, full residue rank, complete, admissible; (a)–(c) |
| 5.2 | ResolutionInPositiveCharacteristicPartIV 8.3 | accepted design on the board's main | yes | Cartier data; (i) cover of a finite subset of k[t], (ii) integral coordinates |
| 5.2 | ResolutionInPositiveCharacteristicPartVI 4.3 | accepted design on the board's main | yes | no strictly decreasing chain under a frame gap; hypotheses matched in 5.2 step 5 |
| 5.2 | ResolutionInPositiveCharacteristicPartVI 10.3 | accepted design on the board's main | yes | data of Cartier data have wound reduction |
| 5.3 | ResolutionInPositiveCharacteristicPartIV 3.2 | accepted design on the board's main | yes | (b) spherically complete with all radii: equal p-ranks, orthonormal p-basis |
| 5.3 | ResolutionInPositiveCharacteristicPartIV 3.5 | accepted design on the board's main | yes | (a) bound, (b) uniqueness, (c) existence with a²r < 1 |
| 5.3 | ResolutionInPositiveCharacteristicPartIV 6.3 | accepted design on the board's main | yes | diagonal data; (a) countable intersections, (b) spherical completeness, (c) balls |
| 5.3 | ResolutionInPositiveCharacteristicPartIV 7.1 | accepted design on the board's main | yes | defect fields, D̂, coordinate bases, full residue rank, complete, admissible; (a)–(c) |
| 5.4 | ResolutionInPositiveCharacteristicPartIV 3.2 | accepted design on the board's main | yes | (b) spherically complete with all radii: equal p-ranks, orthonormal p-basis |
| 5.4 | ResolutionInPositiveCharacteristicPartIV 3.3 | accepted design on the board's main | yes | p-bases of distortion ≤ a in any dense subset, F complete of finite p-rank |
| 5.4 | ResolutionInPositiveCharacteristicPartIV 3.5 | accepted design on the board's main | yes | (a) bound, (b) uniqueness, (c) existence with a²r < 1 |
| 5.4 | ResolutionInPositiveCharacteristicPartIV 6.2 | accepted design on the board's main | yes | metric ultrapowers; (c) distortion kept, (d) p-bases kept for complete E |
| 5.4 | ResolutionInPositiveCharacteristicPartIV 7.1 | accepted design on the board's main | yes | defect fields, D̂, coordinate bases, full residue rank, complete, admissible; (a)–(c) |
| 5.4 | ResolutionInPositiveCharacteristicPartIV 9.1 | accepted design on the board's main | yes | DE_p, same statement as 5.4 |
| 6.1 | ResolutionInPositiveCharacteristicPartIV 3.4 | accepted design on the board's main | yes | (b) residue p-basis lifted into the ring generated by k and s |
| 6.1 | ResolutionInPositiveCharacteristicPartIV 6.1 | accepted design on the board's main | yes | potent arcs (same five clauses as the Lean predicate), potent extensions |
| 6.1 | ResolutionInPositiveCharacteristicPartIV 6.4 | accepted design on the board's main | yes | ambient Z for complete nontrivially normed ultrametric F |
| 6.1 | ResolutionInPositiveCharacteristicPartIV 7.1 | accepted design on the board's main | yes | defect fields, D̂, coordinate bases, full residue rank, complete, admissible; (a)–(c) |
| 6.1 | ResolutionInPositiveCharacteristicPartIV 9.2 | accepted design on the board's main | yes | PA_p, same statement as 6.1 |
| 6.2 | MetricUltraproductsOfNormedRings §2.4 | open pull request of that roadmap (new folder) | yes | the diagonal |
| 6.2 | MetricUltraproductsOfNormedRings §2.5 | open pull request of that roadmap (new folder) | yes | norm properties along every filter |
| 6.2 | MetricUltraproductsOfNormedRings §3.1 | open pull request of that roadmap (new folder) | yes | limits along an ultrafilter |
| 6.2 | MetricUltraproductsOfNormedRings §3.4 | open pull request of that roadmap (new folder) | yes | ultraproducts of normed fields are normed fields |
| 6.2 | MetricUltraproductsOfNormedRings §5.5 | open pull request of that roadmap (new folder) | yes | completeness along countably incomplete filters |
| 6.2 | MetricUltraproductsOfNormedRings §6.4 | open pull request of that roadmap (new folder) | yes | specialisation of polynomial norms, (a), (b) |
| 6.2 | LocalFieldsRamificationPartII Layer 5 (graded rings of valuations) | planned in the accepted design of ResolutionInPositiveCharacteristicPartII; not in the supplier on main | yes | clauses used exist there with the content used |
| 6.3 | ResolutionInPositiveCharacteristicPartIII 1.2 | accepted design on the board's main | yes | graded ring, Abhyankar; (a), (c); Checks: the valuation of k(s,t) |
| 6.3 | ResolutionInPositiveCharacteristicPartIV 3.1 | accepted design on the board's main | yes | distortion; (b), (c) finite distortion in complete fields |
| 6.3 | ResolutionInPositiveCharacteristicPartIV 6.1 | accepted design on the board's main | yes | potent arcs (same five clauses as the Lean predicate), potent extensions |
| 6.3 | MetricUltraproductsOfNormedRings §6.4 | open pull request of that roadmap (new folder) | yes | specialisation of polynomial norms, (a), (b) |
| 6.3 | LocalFieldsRamificationPartII Layer 5 (graded rings of valuations) | planned in the accepted design of ResolutionInPositiveCharacteristicPartII; not in the supplier on main | yes | clauses used exist there with the content used |
| 6.3 | DerivedDeRhamCohomology Layer 0 (p-bases of rings) | planned in the accepted design of ResolutionInPositiveCharacteristicPartII; not in the supplier on main | yes | clauses used exist there with the content used |
| 6.3 | DefectOfValuedFields Layer 4 (Krasner's lemma in closed-subfield form) | the unit of this package | yes | reviewed below as part of the package |
| 6.4 | ResolutionInPositiveCharacteristicPartIII 1.2 | accepted design on the board's main | yes | graded ring, Abhyankar; (a), (c); Checks: the valuation of k(s,t) |
| 6.4 | ResolutionInPositiveCharacteristicPartIV 3.3 | accepted design on the board's main | yes | p-bases of distortion ≤ a in any dense subset, F complete of finite p-rank |
| 6.4 | ResolutionInPositiveCharacteristicPartIV 6.1 | accepted design on the board's main | yes | potent arcs (same five clauses as the Lean predicate), potent extensions |
| 6.4 | DefectOfValuedFields Layer 2 (valuation p-bases) | planned in the accepted design of ResolutionInPositiveCharacteristicPartII; not in the supplier on main | yes | clauses used exist there with the content used |
| 6.4 | DerivedDeRhamCohomology Layer 0 (p-bases of rings) | planned in the accepted design of ResolutionInPositiveCharacteristicPartII; not in the supplier on main | yes | clauses used exist there with the content used |
| 7.1 | ResolutionInPositiveCharacteristicPartIII 1.1 | accepted design on the board's main | yes | log valuations, values, trivial on k |
| 7.1 | ResolutionInPositiveCharacteristicPartIV 3.1 | accepted design on the board's main | yes | distortion; (b), (c) finite distortion in complete fields |
| 7.1 | ResolutionInPositiveCharacteristicPartIV 3.5 | accepted design on the board's main | yes | (a) bound, (b) uniqueness, (c) existence with a²r < 1 |
| 7.1 | ResolutionInPositiveCharacteristicPartIV 6.1 | accepted design on the board's main | yes | potent arcs (same five clauses as the Lean predicate), potent extensions |
| 7.1 | MetricUltraproductsOfNormedRings §6.4 | open pull request of that roadmap (new folder) | yes | specialisation of polynomial norms, (a), (b) |
| 7.1 | DerivedDeRhamCohomology Layer 0 (p-bases of rings) | planned in the accepted design of ResolutionInPositiveCharacteristicPartII; not in the supplier on main | yes | clauses used exist there with the content used |
| 7.2 | ResolutionInPositiveCharacteristicPartIII 1.1 | accepted design on the board's main | yes | log valuations, values, trivial on k |
| 7.2 | ResolutionInPositiveCharacteristicPartIII 1.2 | accepted design on the board's main | yes | graded ring, Abhyankar; (a), (c); Checks: the valuation of k(s,t) |
| 7.2 | ResolutionInPositiveCharacteristicPartIII 1.4 | accepted design on the board's main | yes | α_R, β_R, O(R), o(R); (d) |
| 7.2 | ResolutionInPositiveCharacteristicPartIII 2.1 | accepted design on the board's main | yes | Cartier coefficients, orthogonal p-monomials |
| 7.2 | ResolutionInPositiveCharacteristicPartIII 2.3 | accepted design on the board's main | yes | Abhyankar exactly when an orthogonal p-basis exists |
| 7.2 | ResolutionInPositiveCharacteristicPartIII 3.1 | accepted design on the board's main | yes | formal motions, (a) Leibniz, (b) contraction at smaller costs |
| 7.2 | ResolutionInPositiveCharacteristicPartIII 3.3 | accepted design on the board's main | yes | (ii) contraction of shifts, (iii) volume bound N·b |
| 7.2 | DefectOfValuedFields §8.1 | main | yes | without transcendence defect: value group and residue field finitely generated |
| 7.2 | LocalFieldsRamificationPartII §5.1 | main | yes | composed valuations (comparison in 7.2) |
| 7.2 | DefectOfValuedFields Layer 2 (valuation p-bases) | planned in the accepted design of ResolutionInPositiveCharacteristicPartII; not in the supplier on main | yes | clauses used exist there with the content used |
| 7.2 | DerivedDeRhamCohomology Layer 0 (p-bases of rings) | planned in the accepted design of ResolutionInPositiveCharacteristicPartII; not in the supplier on main | yes | clauses used exist there with the content used |
| 7.3 | ResolutionInPositiveCharacteristicPartIII 1.4 | accepted design on the board's main | yes | α_R, β_R, O(R), o(R); (d) |
| 7.3 | ResolutionInPositiveCharacteristicPartIII 2.4 | accepted design on the board's main | yes | (ii) loss N(p − 1)·b from a volume bound b |
| 7.3 | ResolutionInPositiveCharacteristicPartIII 3.1 | accepted design on the board's main | yes | formal motions, (a) Leibniz, (b) contraction at smaller costs |
| 7.3 | ResolutionInPositiveCharacteristicPartIII 3.3 | accepted design on the board's main | yes | (ii) contraction of shifts, (iii) volume bound N·b |
| 7.3 | ResolutionInPositiveCharacteristicPartIII 4.1 | accepted design on the board's main | yes | capped motions; (o), (i), (ii) |
| 7.3 | ResolutionInPositiveCharacteristicPartIII 4.2 | accepted design on the board's main | yes | (AC)_k, same hypotheses as 7.3 |
| 7.4 | ResolutionInPositiveCharacteristicPartIII 2.1 | accepted design on the board's main | yes | Cartier coefficients, orthogonal p-monomials |
| 7.4 | ResolutionInPositiveCharacteristicPartIII 2.2 | accepted design on the board's main | yes | denominators; (i) existence for A finitely generated over perfect k |
| 7.4 | ResolutionInPositiveCharacteristicPartIII 3.1 | accepted design on the board's main | yes | formal motions, (a) Leibniz, (b) contraction at smaller costs |
| 8.1 | ResolutionInPositiveCharacteristicPartIII 4.2 | accepted design on the board's main | yes | (AC)_k, same hypotheses as 7.3 |
| 8.1 | ResolutionInPositiveCharacteristicPartIV 9.1 | accepted design on the board's main | yes | DE_p, same statement as 5.4 |
| 8.1 | ResolutionInPositiveCharacteristicPartIV 9.2 | accepted design on the board's main | yes | PA_p, same statement as 6.1 |


**Dependency check** (run at this head):

    depcheck: 140 roadmaps, 697 edges, 0 problem(s)

No UPWARD, CYCLE or `moved:` line. It does not see the citations of Parts II and III (C01, C02).

**Section check** (run at this head):

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: MetricUltraproductsOfNormedRings (#7675 at bab5dad)
    sections: 0 finding(s) against b6a30aec110e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

**The two added units.** Both are appended at the end of their layers in the supplier's own form
(a `###` heading, a needs line, `**Checks.**`), cite no source, carry no record line and state no
gap. DerivedDeRhamCohomology Layer 0 on main ends at §0.26 and names no §0.27; DefectOfValuedFields
Layer 4 on main holds §4.1 only. Neither statement is made elsewhere: I searched the roadmaps on
main and the open pull requests for the closed-subfield form of Krasner's lemma and for p-bases of
intersections and Frobenius chains, and Mathlib's `IsKrasner` asks a complete base and bounds by the
conjugates. Both are stated in the supplier's generality (any field of characteristic `p`, families
of any size; any normed field), not in this roadmap's special case. The third planned statement
(diagonal-stable subfields) is section 2.7 of this roadmap, which says that it belongs with Layer 6
of ResolutionInPositiveCharacteristicPartIV.

**Policy.** The pull request changes this folder only (README, `Suggested.lean`, `additions.json`,
the two units, `metadata.toml`, `sources.toml` and two reports). No pull-request number, process
word, machine path or line-number locator in the README, the Lean file or the units; `theorem`, no
`lemma`, no `set_option`; every section has a locator into OAI26lib by file and declaration.

**Ownership.** Searched by object in the roadmaps on main and in the open pull requests (potent
arc, marked embedding, rigid field, reflection of closeness, residue witness, oscillation, Gauss
cylinder or monomial family, rescaling of a formal motion): no other roadmap states them. "Gauss
cylinder" and "Frobenius tower" denote other objects in the tree, as the Conventions say. The
closest roadmaps (ResolutionInPositiveCharacteristicPartV, MetricUltraproductsOfNormedRings,
DefectOfValuedFields) are cited for what they own.

Filed text: 19 sections compared (§§1–19 of the text filed as board issue 40831, with its preamble on scope, conventions and owners); departures: none.

How the filed sections sit: §1 in 1.1 and 1.2 (clause (a)(i), (ii) cited: Part IV §3.5(b), (c), with
the statement repeated; (g) of 1.2 added from the filed comparison); §2 in 1.3 and 1.4; §3 in
2.1–2.6; §4 in 3.1; §5 in 3.2; §6 in 3.3; §7 in 4.1 and 4.2; §8 in 4.3; §9 in 4.4; §10 in 5.1; §11
in 5.2; §12 in 5.3 and 5.4; §13 in 6.1; §14 in 6.2 and 6.3; §15 in 6.4; §16 in 7.1; §17 in 7.2; §18
in 7.3, with the rescaling it takes by statement now section 7.4; §19 in 8.1. Statuses are as filed
(T1, T2, source form, "given Part VI", and "proved in the collection's Lean development" for 5.4, 6.1
and 7.3). The two filed additions are the two units; the Krasner unit states the filed case beside
the wider one. The end goal of the filed "Why it matters" is the first paragraph of the Summary.
Beyond the filed text: 1.2(g), 2.7 and 7.4 as sections of their own, the Checks, and the general
form of the Krasner unit.

## Not verifiable

- Nothing of OAI26lib was built; "proved in the collection's Lean development" is carried as filed
  and rests on the library's files as text.
- The routes marked T2 or "outline" (1.2(a)–(f), 1.4, 2.3 beyond its three steps, 2.4, 2.7, 3.1(iii),
  (iv), 3.2, 3.3, 4.2(ii), 4.3(ii), 4.4(ii), (iii), 5.1(ii), 5.2, 5.3, 6.2(i), 6.3, 7.1, 7.2) were
  checked as statements against the library and for the consistency of their steps, not proved.
- `Analysis/Nonarchimedean/PotentArc.lean` could not be fetched this round (the host answered 503),
  so `IsPotentArc` was compared with ResolutionInPositiveCharacteristicPartIV §6.1 and with its use
  in `Arcs/RationalPotency.lean`, not with the library's definition.
- Library files cited and not opened this round: `Unramified/Trace`, `Saturation/PBasis`,
  `Arcs/Decimation`, `RingTheory/Frobenius/Perturbation`, `RingTheory/LogValuation/Refinement`,
  `Simultaneous/CappedMotion/Orthogonality`, `Graded/MarkedAlgebra/Orbit`,
  `Graded/AffineResolution`, `Supported`.
- `Suggested.lean` was not elaborated in this pass.
- Parts II, III, IV and VI are accepted designs, not packages: the clause letters and ids cited from
  them were checked against the designs and may move when their packages are written.

## Questions for the author

- Step 3 of the route of 7.2 says that `(t, Y)` "form a p-basis" by clauses (b) and (d) of
  *valuation p-bases*. Clause (b) gives p-independence with valuation-independent p-monomials; the
  count `rank Γ_m + trdeg κ_m = trdeg K = p-rank K` is the Abhyankar equality with clause (f) of
  *p-bases of rings*, which the needs line lists. Is that the intended input? I did not open the
  library's proof at that step.

## Source issues

- none

## For the human reviewers

- **Licence.** `exists_isPotentArc_of_residue_rank_lt` and `IsPotentArc` in `Suggested.lean` agree in statement, and nearly in name, with github.com/openai/math, `lean/OAI/AlgebraicGeometry/Resolution/Arcs/RationalPotency.lean` and `Analysis/Nonarchimedean/PotentArc.lean` (README: Apache-2.0).
- **Licence.** `sources.toml` records the repository github.com/openai/math under the licence class `author-page`; the work's author is an organisation, and the README says the library is machine-written and not refereed.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "59c4eda5a65f338be6bfd07df561fd2d6e2cbca5", "job": "RT-ResolutionInPositiveCharacteristicPartVII~2a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
