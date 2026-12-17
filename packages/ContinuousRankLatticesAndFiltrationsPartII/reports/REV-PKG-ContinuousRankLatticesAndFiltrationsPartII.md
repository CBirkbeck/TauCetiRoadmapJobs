<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/37172#issuecomment-7801330320 -->
Review (claude) of 3c9bfd9

Verdict: needs_changes

**Source independence:** 15 sections compared with 25 files of AAC26 and 2 lemmas of KL97, and 6 Lean declarations compared with the source's declarations; no prose shared (AAC26 is Lean code without prose); two formal statements coincide with the source's token for token (C01); largest share AAC26, 70 of 72 locators; contents compared with AAC26's folders: independent (CAT0Geometry serves Layers 1–5, 9 and 10, L2Filtrations Layers 7–9, MetricUltralimits Layer 6; the order 1 → 2, 1 → 3 → 4, 7 → 8, 7 → 9, 7 → 10 is forced by the needs lines of 2.1, 3.1, 4.1, 8.1, 9.1 and 10.1, and Layers 5 and 6 are leaves).

**Research link:** the statements are those of AAC26 (Alpöge, Anonymous, Claude; readable edition by Sutherland, 2026), an unrefereed machine-written Lean development. Refereed counterparts the README names: ultralimits of CAT(κ) spaces (Kleiner–Leeb 1997, Lemmas 2.4.2 and 2.4.4) for 6.2–6.3, and Harder–Narasimhan filtrations for 10.3. Rests on the README and both texts.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The overview's headline on ultralimits gives the ultralimit coordinatewise cone structures without the hypothesis that the base points are the cone points

   A reader of the overview takes away that a rescaled ultralimit of Hadamard spaces with cone structures always carries the coordinatewise cone structure, for any base points. That is false, and the README says so itself further down. The sentence is the second headline bullet of the Summary (line 8): "Along any ultrafilter on any index set, at any scales, rescaled ultralimits of Hadamard spaces are Hadamard, with coordinatewise geodesic points and cone structures." Section 6.3(b) states the cone structure only "with o_i = 0_i", and its Check "Base points at the cone points are needed in (b)" gives the instance: X_i = ℝ with a·x = ax, s_i = 1, o_i = i and a nonprincipal ultrafilter on ℕ. I recomputed it: the family x_i = i is admissible (its rescaled distance to o_i is 0), while 2·x_i = 2i has distance i to o_i, unbounded on every member of the ultrafilter, and the cone points 0_i have distance i to o_i as well; so coordinatewise scaling does not act on the admissible families and the class of the cone points does not exist. The Hadamard part and the geodesic points are unaffected (the ultralimit is ℝ through [x] ↦ 𝒰-lim (x_i − i)).

   The accepted design carried the clause in this very sentence ("If the factors carry cone structures and the base points are their cone points, coordinatewise scaling is a cone structure on it"); the shortened overview lost it. The Lean statement `exists_isConeStructure_separationQuotient` and its docstring have the hypothesis, so only the overview is wrong.

   The smallest change: end the sentence "… are Hadamard, with coordinatewise geodesic points; if the factors carry cone structures and the base points are their cone points, scaling and box sums are coordinatewise too." On the instance above the added hypothesis fails (o_i = i ≠ 0), as it should; with o_i = 0 and s_i = 1/i the sentence gives [x] ⊞ [y] = [(x_i + y_i)], which is 6.3, Checks.

**Summary.** The package needs one change before it is accepted: the overview's headline on ultralimits promises coordinatewise cone structures without the hypothesis that the base points are the cone points, which 6.3(b) carries and whose necessity the README's own Check of 6.3 shows. Everything else held: `Suggested.lean` elaborates with `sorry` as its only warning, no sorried theorem closes under the one-tactic probe, the 15 sampled sections agree with the source files they name, and every supplier section and library name resolves. There are three small corrections and one format note, none blocking.

Source independence: 15 sections compared with 25 files of AAC26 and 2 lemmas of KL97, and 6 Lean declarations compared with the source's declarations; no prose shared (AAC26 is Lean code without prose); two formal statements coincide with the source's token for token (C01); largest share AAC26, 70 of 72 locators; contents compared with AAC26's folders: independent (CAT0Geometry serves Layers 1–5, 9 and 10, L2Filtrations Layers 7–9, MetricUltralimits Layer 6; the order 1 → 2, 1 → 3 → 4, 7 → 8, 7 → 9, 7 → 10 is forced by the needs lines of 2.1, 3.1, 4.1, 8.1, 9.1 and 10.1, and Layers 5 and 6 are leaves).

Research link: the statements are those of AAC26 (Alpöge, Anonymous, Claude; readable edition by Sutherland, 2026), an unrefereed machine-written Lean development. Refereed counterparts the README names: ultralimits of CAT(κ) spaces (Kleiner–Leeb 1997, Lemmas 2.4.2 and 2.4.4) for 6.2–6.3, and Harder–Narasimhan filtrations for 10.3. Rests on the README and both texts.

## C01 — The source note says that no line of AAC26 is reused, while two formal statements coincide with the source's

The version note of AAC26 in `packages/ContinuousRankLatticesAndFiltrationsPartII/sources.toml` says "No line of it is reused". For the README that holds. In `Suggested.lean` two statements agree with the source token for token, binder names included: the conclusion of `sum_dist_sq_compl_le` (with its binders `q`, `x`, `s`, `i`, the complement written `fun i => !s i` and the edge `Function.update s i (!s i)`) is that of the cube inequality in AAC26, SS/CAT0Geometry/DistLePow.lean (lines 30–32 of that file), and the structure `AdmissibleFamily` has the parameters `𝒰`, `o`, `s`, the field `val` and the bound `∃ C, ∀ᶠ i in (𝒰 : Filter I), |s i| * dist (val i) (o i) ≤ C` of the structure in AAC26, MU/CAT0Ultralimits/SeparationQuotientMetricSpace.lean (lines 18–21 of that file). Much of this is forced by the mathematics and by Mathlib's vocabulary, and the names differ; but the note, as written, is not accurate for the Lean file.

The smallest change: say in the note which formal statements coincide with the source's (the source is under Apache-2.0, as the note records), or restate the two in the roadmap's own form (for example the cube indexed by `Finset (Fin q)` or the complement written with `Bool.not ∘ s`). Which of the two is the author's choice; the fact is passed to the human reviewers below.

## C02 — The paragraph on downstream consumers reports, as fact, what a roadmap that has no readable text "proves" and "cites"

In "Downstream consumers" (lines 1178–1180) the README says that LatticeSystemsWithRealScalingAndPlaces "proves a cone theorem for its shift lattices, with the L² filtrations of a continuous rank lattice as an instance" and that it and RealisationOfMatrixRankFunctionals "cite nothing here". LatticeSystemsWithRealScalingAndPlaces is not on main, not an open roadmap pull request, not in the merge order, and the board holds only its target, so a reader cannot check either clause; RealisationOfMatrixRankFunctionals has a design, which indeed builds on the base alone. If the first clause is accurate, that roadmap restates 7.2(a) of this one (and, by the package's own report, 3.1), and since this roadmap precedes it in the merge order it is the other text that should cite 7.2 and 3.1.

The smallest change: write the sentence as a plan ("LatticeSystemsWithRealScalingAndPlaces is planned to treat shift lattices; where it needs the Hadamard space of L² filtrations or squared Busemann limits it would cite 7.2 and 3.1") and drop "and cite nothing here".

## C03 — The route of 2.3(b) cites CATZeroSpaces 4.2 for a step that is in its route, not in its statement

In the route of 2.3(b) (line 200) "It is fixed (CATZeroSpaces 4.2)" refers to the circumcentre of the orbit. CATZeroSpaces 4.2 states only that a group acting by isometries on a complete CAT(0) metric space with a bounded orbit has a fixed point; that the fixed point is the circumcentre is a step of its route. An implementer who has 4.2 as a theorem cannot take the step from it. The step is one line and uses only 4.1: each g is an isometry and permutes the orbit, so g·c is again a circumcentre, and 4.1 gives uniqueness.

The smallest change: replace "(CATZeroSpaces 4.2)" by that line ("each g permutes the orbit, so g·c is a circumcentre of it, and c is unique by CATZeroSpaces 4.1").

## N01 — The name `existsUnique_canonicalFiltration` announces `∃!`, the statement is `∃ h, … ∧ ∀ h′, … → h′ = h`

The statement is right (uniqueness among filtrations with the first two properties, as 10.3(b) says); a name such as `exists_canonicalFiltration` would match its shape. A matter of taste.

## Questions for the author

- The Scope of ContinuousRankLatticesAndFiltrations hands this roadmap "ultralimits of filtrations". What is stated here is the ultralimit of the cones 𝔉(L_i) as a Hadamard cone (6.3(b) with 7.2) and that the metric of the base's ultraproduct lattice is an instance of 6.2. Is a comparison of the ultralimit of the 𝔉(L_i) with 𝔉 of the ultraproduct lattice of base 11.4 intended? Nothing here states one, and the source files I read (MU/CAT0Ultralimits) have none.
- Is the description of LatticeSystemsWithRealScalingAndPlaces in "Downstream consumers" taken from a text that can be cited? I could not read one (C02).

## Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.2, 6.3 | CATZeroSpaces 1.1 | yes (main) | yes | complete pseudometric space, (ii) ⇒ (i) |
| 2.1 | CATZeroSpaces 2.1, 3.1, 3.3 | yes | yes | Pythagoras with no completeness |
| 2.2 | CATZeroSpaces 3.2, 3.3, 3.4 | yes | yes | variance inequality with c = 1; `sum_mul_dist_le_of_isMinOn` |
| 2.3 | CATZeroSpaces 3.3, 4.1, 4.2 | yes | 4.1 yes; 4.2 states existence only | C03 |
| 4.1, 5.1, 5.3 | CATZeroSpaces 1.3 | yes | yes | Reshetnyak and the quadrilateral inequality on pseudometric spaces; ultrametric spaces recomputed below |
| 4.2, 4.3, 6.3 | CATZeroSpaces 2.1, 3.3 | yes | yes | |
| 5.2 | CATZeroSpaces 3.2 | yes | yes | geodesic pseudometric space, F = X, no completeness |
| 5.3 | CATZeroSpaces 3.1, 3.3 | yes | yes | |
| 6.1 | CATZeroSpaces 6.1 | yes | yes | binary product, convex subsets |
| 6.1 | LengthSpacesAndPointedLimitsDictionary 2.1 | yes (open head, a new roadmap, earlier in the order) | yes | copy with metric c·d, dilation of ratio c, complete exactly when X is |
| 6.2 (Check) | ContinuousRankLatticesAndFiltrations 11.4 | yes | yes | |
| 7.1 | base 3.3, 4.4, 5.1, 7.1, 7.2, 8.3 | yes | yes | |
| 7.2 | base 3.3, 4.4, 5.1, 6.2, 6.4 | yes | yes | 0·x = const_0 in 3.3(b) |
| 8.1 | base 3.3, 4.3, 4.4, 5.1 | yes | yes | |
| 8.2 | base 1.3, 3.1, 3.4, 4.2, 5.1, 10.3, 12.1 | yes | yes | 3.4: C ≥ 0, f(⊥) = ⊥ from val′∘f = val |
| 9.1, 9.2 | base 1.3, 4.2, 4.3, 7.1, 8.1 | yes | yes | |
| 10.1–10.3 | base 1.3, 3.1, 3.2, 4.4, 8.1 | yes | yes | finite-step = finitely many values (3.2) |
| Downstream consumers | SlopesOfHermitianVectorBundles §§3.1–3.3; DiophantineApproximationAndTranscendence §2.5 | yes (main) | yes | headings "Harder–Narasimhan steps/filtration/slopes", "Absolute twisted heights and subspace weights" |

"base" is ContinuousRankLatticesAndFiltrations, read in its latest state on the board (its package text after the first red-team repair); it is earlier in the merge order. Its ten definitions restated in `Suggested.lean` were compared with its Lean file mechanically: all ten bodies are identical.

Dependency check: `depcheck: 38 roadmaps, 145 edges, 0 problem(s)`; no UPWARD or CYCLE line.

Overlap check: read CATZeroSpaces, OptimalTransport, SlopesOfHermitianVectorBundles, InjectiveMetricSpacesAndTightSpans, HigherTeichmullerTheoryDictionary, CoarseGeometryOfGroupsDictionary and LengthSpacesAndPointedLimitsDictionary; nothing shared: CATZeroSpaces owns the CAT(0) theory cited here and leaves Busemann functions, laws of large numbers and ultralimits untreated; LengthSpacesAndPointedLimitsDictionary owns rescaled spaces (cited), asymptotic cones as Gromov–Hausdorff limits and the Euclidean cone, and has no ultralimit carrier; the others share no object.

## Adversarial table

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Summary, ultralimits (headline) | X_i = ℝ, s_i = 1, o_i = i; o_i = 0, s_i = 1/i | o_i = i: d(2·x_i, o_i) = i for x_i = i, d(0_i, o_i) = i, both unbounded; o_i = 0: [x] ⊞ [y] = [(x_i + y_i)] | the cone clause fails without o_i = 0_i | R01 |
| 1.1(a), `existsUnique_isGeodesicPoint` | uniqueness route; x = y; t = 0 | right side at z = p′: (1 − t)t²D² + t(1 − t)²D² − t(1 − t)D² = 0; x = y gives d(x, p) ≤ 0 | true | none |
| 1.1(d), `IsGeodesicPoint.map` | tripod, one leg collapsed, t = 1/4 | d(x, y) = 2, d(f x, f y) = 1; f(p) = o, p_(1/4)(o, y) at distance 1/4 | hypothesis d(f x, f y) = D needed | none |
| 1.2 | approximation bound; circle of length 4 | bound → (2·D²/4)/2 − D²/4 = 0; circle: 4 ≤ ((2 − a)² + a²)/2 − 1 ≤ 1 fails | true | none |
| 2.1 | half-planes; segments [−n, n] × {0}, x = (5, 1) | d(0, p_n) = n unbounded; projections (min(n, 5), 0) → (5, 0) | true; source has (a) for isometries of Hadamard spaces, (b), (c) for directed families | none |
| 2.2 | tripod, uniform weights | G(o) = 1; at distance s: 1 + (2s + 3s²)/3 > 1 | true | none |
| 2.3 | reflection of ℝ, y = 3; translations by ℤ | barycentre 0 = proj; no bound, no fixed point | true | C03 (route citation) |
| 3.1 | γ(t) = 2t on ℝ; (c) inequality | f_t(n) = (4nt − n²)/(2t) → 2n; (1 − 1/t)d(n, γ0)² + c² − 2f_t from 1.1(a) at time 1/t | true | none |
| 4.1(b), `basedPairing_smul_smul` | sup-norm plane x = (1, 0), y = (1, 1), a = 1/2; route | ⟨x, y⟩ = 1/2, ⟨x/2, y⟩ = 1/8 ≠ 1/4; in CAT(0): (a‖x‖² + a‖y‖² − a·d²)/2 = a⟨x, y⟩ | true; CAT(0) needed | none |
| 4.2(a), (b), (f), `basedPairing_add_le` | tripod cone, x, y at 1, 2 on two legs, z at 1 on the third | x ⊞ y at 1 on y's leg; ‖x ⊞ y‖² = 1 = 1 + 4 − 4; −3 ≤ −1; d(2m, x)² = 2‖m‖² − ‖x‖² + d²/2 | true | none |
| 4.5(b), `boxSum_isometry_of_opposite` | tripod, x, x′ on legs 1, 2; z on leg 3 at s | g(z) = −2s < 0, E = legs 1 ∪ 2, translation by x is the shift of ℝ | true | none |
| 4.6, `exists_isFlatSet_of_compatible` | J empty; pairs on legs (1, 2) and (1, 3) | J empty: K = X fails flatness on the tripod but the statement only asks for some flat K, and {o} is flat; second pair: g(y′) = −2 ≠ 0, not compatible | true | none |
| 5.1, `sum_dist_sq_compl_le` | q = 0, 1; ℓ¹ square; three-point ultrametric; ultrametric quadrilateral in general | 0 ≤ 0; 2d² = 2d²; 16 > 8; 2 ≤ 8; with a the largest side, min-max terms ≤ max(c, e)² + max(b, c)² ≤ a² + b² + c² + e² | true; hypothesis needed | none |
| 5.2, `sum_prod_mul_dist_sq_le` | recursion; ℝ, z = (0, 1) | a_(k+1) ≤ (1 − t)²a_k + t²V with t = 1/(k + 2); V/(k + 2); n = 1: 1/8 = V/2 | true without completeness | none |
| 5.3, `infDist_sq_le_add_of_nearest_mem` | lemma; two-point B, y = (3, 1); C empty | quadrilateral plus Pythagoras give d(u, p′)² ≤ d(u, p)² + d(u, v)²; 10 = 1 + 9; C is nonempty because B is and A has nearest points | true | none |
| 6.1 | ι empty; one factor; rescaling ℝ by c | one point; the factor; x ↦ cx | true | none |
| 6.2(a), (b), `exists_pseudoMetricSpace_admissibleFamily` | principal ultrafilter with X = ℚ; ℚ along a nonprincipal ultrafilter on ℕ; s = 0; diagonal construction | ℚ (incomplete); ℝ (complete); one point; abs(s_i)·d(u^n_i, v_i) ≤ 2^(1−n) on B_n in both cases | true | none |
| 6.3(a), (b), Lean forms | o_i = 0, s_i = 1/i on ℝⁿ; box-sum clause | ℝⁿ with +; u_i = 2·m_i on a member, so mk(2·m) = mk u | true | none |
| 7.1 | two lines in K², z = 1_(ℓ₃) | d(x, m)² = 1/4 = d(x, y)²/4; 1/4 ≤ 3/4, difference 1/2 = m(z) | true | none |
| 7.2, 7.3 and their Lean forms | const_0 against condition (2) of base 3.1; `supConv` of const_0 with itself; `filtrationDist` | const_0 is left-continuous; ⨅_(c′<c) [c′ ≤ 0] = const_0; 2∫₀^∞ ((s − t − r)⁺ + (t − s − r)⁺) dr = (s − t)² | true | none |
| 9.1(a), 9.2(a), (b), Lean forms | x = 1_ℓ, x′ = shift_(−1)(1_(ℓ′)), S = ℓ″ | ν = (δ_(1,−1) + δ_(0,0))/2; D(ℓ″) = 0 − 1/2; join condition at a = 1/2 gives 0 ≠ ℓ″; non-atoms are a ∉ {0, 1} | true | none |
| 9.3 | one pair in K² | const_1 ∈ K with opposite const_(−1); ⟨1_ℓ, 1_ℓ ⊞ 1_(ℓ′)⟩ = 1/2 = 1/2 + 0 | true | none |
| 10.2 | deg = 0; chain with deg(1) = 0; deg = c·val | f(a) = max(0, −a·val(⊤)); sup 1 not attained; kink at a = c | true | none |
| 10.3, `existsUnique_canonicalFiltration`, `degreeIntegral_le_mul_of_canonical` | rank-two example; P = {0, K²}; val(⊤) = 0; const_(±1) | h jumps at ∓2, m(h) = 0, ⟨1_(ℓ₀), h⟩ = 1, ⟨1_ℓ, h⟩ = −1, ‖h‖ = 2; h′ excluded only by "values in P"; one point, any B; ±deg(⊤) ≤ B·val(⊤)^(1/2) | true | none |

## Verified sound

- **Elaboration.** `lake env lean` on `Suggested.lean` at the pins: 19 warnings, all "declaration uses `sorry`", no error. No `set_option`, no sorried definition, no `variable` block (every binder is in its declaration, so none can be lost), `theorem` throughout, one module docstring, layer comments in README order.
- **One-tactic probe, all 19 sorried theorems.** Each `sorry` was replaced by `first | rfl | (intros; rfl) | (simp; done) | (intros; simp_all; done) | infer_instance | (exact?) | (intros; exact?) | tauto` on a copy of the file: none closed (for `IsGeodesicPoint.map` the search timed out and the shorter probe without `simp_all` also failed). No declaration restates a definition, mirrors a Check or computes a value.
- **Headlines.** The four Summary bullets give 19 statements (1.1(a), (d); 4.1(b), 4.2(b), 4.5(b), 4.6; 5.1, 5.2, 5.3; 6.2(a), 6.3(a), (b); 7.2(a), (b), 7.3; 9.1(a), 9.2(a)–(b); 10.3(b), (c) and its converse); each is in the Lean file with the README's hypotheses, and the docstring's list matches.
- **Names.** All 42 declarations of `Suggested.lean` are named in the README, and every backticked name the README gives as this roadmap's own is one of them. All 20 Tau Ceti and 26 Mathlib names of the two library lists were opened at the pins in the files named (among them `TauCeti.IsGeodesicSegment.dist_sq_le` in `TauCeti/Topology/MetricSpace/CATZero.lean`, `TauCeti.IsGeodesicSegment.eqOn_of_isCATZeroSpace` and `TauCeti.IsGeodesicSegment.dist_le_of_isCATZeroSpace` in `TauCeti/Topology/MetricSpace/CATZero/Geodesic.lean`, `TauCeti.busemann` as the supremum of t − d(γ t, x) in `TauCeti/Topology/MetricSpace/Busemann.lean`, `TauCeti.isFrechetBarycenter_sum_smul_dirac_iff`, `Dense.exists_countable_dense_subset`, `SeparationQuotient.instMetricSpace`).
- **Duplication by object.** Tau Ceti's CAT(0) files (`CATZero.lean`, `CATZero/Geodesic.lean`, `CATZero/Contractible.lean`, `Busemann.lean`, the `FrechetMean` folder) have none of the 19 statements; neither pinned library has a metric ultralimit, a metric cone structure, Enflo type or inductive means. The roadmaps on main and at the open heads were searched for ultralimits, asymptotic cones, Enflo type, inductive means, Busemann functions and the quadrilateral inequality: only the owners named in the Scope appear.
- **Sources, the seeded sample.** For each of 1.2, 2.1, 2.2, 2.3, 3.1, 4.1, 4.2, 4.6, 5.3, 6.1, 6.2, 7.1, 9.3, 10.2 and 10.3 the files named in its source line were opened (25 files) and the declarations compared with the statement: each file exists and supports what the line says it has, and each line's clause on what is the README's own is accurate (2.1(a) for an arbitrary target; 5.3 for a merely nonempty B; 6.2(b) for countably incomplete ultrafilters; 10.3 uniqueness, the value at ⊤, the bound max(B, 0) against the source's abs(B), and the derived boundedness (a), which the source assumes as a field). KL97: §2.4.2 begins on printed page 131, Lemmas 2.4.2 and 2.4.4 are on printed page 132 (running head), for nonprincipal ultrafilters on ℕ.
- **Record and form.** No machine path, pull-request number, date or process word in the README, the Lean file or the manifest; `additions.json` is empty and no supplier gap is declared; `metadata.toml` holds the topic only.
- Downstream use: the cone theorem (7.2), 6 clauses: continuous rank lattice → base 1.1 (`IsContinuousRankLattice`); L² filtrations → base 3.1; the distance → base 5.1, 5.3 (`filtrationDist`, a metric binder tied to it); Hadamard → 1.2 with base 6.2, 6.4 and 7.1(c); cone structure with const_0 and dilation → 4.1 with base 3.3; ⊞ = ∗ and pairing = M → 7.1(a), 1.1(b), base 5.1(c). Stated as `isCATZeroSpace_squareIntegrableFiltration` and `exists_isConeStructure_squareIntegrableFiltration`, which elaborate.
- Downstream use: the canonical filtration (10.3), 7 clauses: sublattice P with ⊥, ⊤ → Mathlib `Sublattice`; supermodular on P → base Conventions; closed → 10.2 (`IsClosedDegree`); ID_deg → base Layer 8 (`degreeIntegral`); finite-step y → base 3.2 (finite range); pairing with 1_S → 7.2 (`filtrationPairing`, `oneStepFiltration`); existence, uniqueness and the bound → 10.1, 10.2, 10.3. Stated as `existsUnique_canonicalFiltration`, which elaborates.

## Not verifiable

- The text of LatticeSystemsWithRealScalingAndPlaces: only its target is on the board, so what the README says of it could not be checked (C02).
- The source files of the sections outside the sample (4.3–4.5, 5.1–5.2 beyond `DistLePow.lean`, 6.3 beyond `MkCongr2.lean`, 8.1, 8.2, 9.1, 9.2, 10.1, 10.4) were not opened this round; the earlier rounds on the design record them.
- The automatic search of the pinned libraries by docstring did not run to the end (its time budget ended after 22 of the declarations and the natural-language search timed out); the duplication audit above is by object, by hand.
- Ownership against open pull requests was checked through the search of their heads, not by reading each of them.

## Source issues

- none

## For the human reviewers

- **Scope.** The main source, AAC26, is an unrefereed, machine-written Lean development (70 of 72 locators); refereed counterparts exist only for 6.2–6.3 (KL97) and, in finite rank, for 10.3 (Harder–Narasimhan theory).
- **Licence.** Two declarations of `Suggested.lean` coincide with AAC26 up to their names: `sum_dist_sq_compl_le` (SS/CAT0Geometry/DistLePow.lean) and `AdmissibleFamily` (MU/CAT0Ultralimits/SeparationQuotientMetricSpace.lean); repository AndrewVSutherland/alpoge-anon-claude, recorded as Apache-2.0.
- **Licence.** `sources.toml` records AAC26 with the class "author-page" for a raw GitHub URL of the edition's repository.
- **Scope.** The base roadmap's Scope hands "ultralimits of filtrations" to this roadmap; no statement here compares the ultralimit of the spaces 𝔉(L_i) with 𝔉 of the ultraproduct lattice (base 11.4).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "3c9bfd98f68c82da2df3dee82fb10507d3b01121", "job": "REV-PKG-ContinuousRankLatticesAndFiltrationsPartII", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
