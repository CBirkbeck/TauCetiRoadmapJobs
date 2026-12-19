<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/39862#issuecomment-7876739677 -->
Review (claude) of f96ef6e

Verdict: accepted

> [!WARNING]
> **Possibly out of scope.** Published-mathematics test fails. Field: algebra (lattices of submodules, completions, rank functions). All four headlines and the notions of subquotient and log-volume function are carried only by LSABC26, a GitHub repository (2026, unrefereed; six files read at its commit). Decision 1 names the Alpöge release; LSABC26 is a rewriting of it, and none of the 793 files of that release I could search contains a log volume, premodule, valued module or subquotient, so I do not apply it. No refereed source is cited.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 24 passages compared with 1 source (the 15 sampled sections, and the routes of 10.2, 12.2, 13.1(b), 13.1(d), 13.2(b), 13.2(c) and 13.3 and the statements of 13.1(a)–(d), against the docstrings and proof comments of four files of LSABC26); none shared beyond statements of a dozen words that can be written one way only; the longest common run is 8 words, symbols included, in the route of 13.1(b) (LSABC26, RM/LogVolume.lean, line 196 of its text), a one-line argument (N01); largest share LSABC26, 21 of 21 source citations; contents compared with LSABC26's folder New/Foundations/RankModule: independent (that folder has no table of contents and its imports order only Completion.lean before GeneratedHom.lean and LogVolume.lean; Completion.lean is split over Layers 9 and 10 in the opposite order; 10.3–10.6 have no counterpart; inside Layer 13 the source puts maps of formulas before log volumes and the two universal properties before the calculus, the README the reverse; the order 9 → 10 → 11 → 13 is forced by the needs of 10.5, 11.1, 13.4 and 13.5, and Layer 12 depends on none of them).

**Research link:** log-volume functions extend the one-sided labelled functionals of RealisationOfMatrixRankFunctionals, whose one-label case is Sylvester matrix rank functions (Li 2021); the source presents completion, subquotients and log volumes as the base of its Lean proofs of arithmetic theorems (Sernau, with Alpöge et al., 2026). No published result using the headlines is stated; this rests on the Check of 13.1 and the source's docstrings.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Possibly out of scope: every headline rests on an unrefereed Lean repository that is not one of the two developments the maintainers' decision names. The design is accepted: the one finding of the first round and its two small corrections and two format notes are all repaired, and the repaired passages, the fifteen sampled sections and the headlines were recomputed and re-read against the source without finding anything false, vacuous or unowned. There are no findings and no small corrections; two format notes, neither blocking.

Source independence: 24 passages compared with 1 source (the 15 sampled sections, and the routes of 10.2, 12.2, 13.1(b), 13.1(d), 13.2(b), 13.2(c) and 13.3 and the statements of 13.1(a)–(d), against the docstrings and proof comments of four files of LSABC26); none shared beyond statements of a dozen words that can be written one way only; the longest common run is 8 words, symbols included, in the route of 13.1(b) (LSABC26, RM/LogVolume.lean, line 196 of its text), a one-line argument (N01); largest share LSABC26, 21 of 21 source citations; contents compared with LSABC26's folder New/Foundations/RankModule: independent (that folder has no table of contents and its imports order only Completion.lean before GeneratedHom.lean and LogVolume.lean; Completion.lean is split over Layers 9 and 10 in the opposite order; 10.3–10.6 have no counterpart; inside Layer 13 the source puts maps of formulas before log volumes and the two universal properties before the calculus, the README the reverse; the order 9 → 10 → 11 → 13 is forced by the needs of 10.5, 11.1, 13.4 and 13.5, and Layer 12 depends on none of them).

Research link: log-volume functions extend the one-sided labelled functionals of RealisationOfMatrixRankFunctionals, whose one-label case is Sylvester matrix rank functions (Li 2021); the source presents completion, subquotients and log volumes as the base of its Lean proofs of arithmetic theorems (Sernau, with Alpöge et al., 2026). No published result using the headlines is stated; this rests on the Check of 13.1 and the source's docstrings.

Scope: POSSIBLY OUT OF SCOPE — published-mathematics test fails. Field: algebra (lattices of submodules, completions, rank functions). All four headlines and the notions of subquotient and log-volume function are carried only by LSABC26, a GitHub repository (2026, unrefereed; six files read at its commit). Decision 1 names the Alpöge release; LSABC26 is a rewriting of it, and none of the 793 files of that release I could search contains a log volume, premodule, valued module or subquotient, so I do not apply it. No refereed source is cited.

## Repairs of the first round

- **F01 (P2), the Check "Members must be kept" of 12.5: repaired.** The Check now reads "For n ≥ 1 it sends the least member (π^n·O)^ι, for ι nonempty, to (π^(n+1)·O)^ι, which does not contain (π^n·O)^ι and so is not among the lattices between (π^n·O)^ι and O^ι; in arity one its value −n − 1 is below val ⊥₁ = −n." Recomputed for n = 1 and 2: π·(π·O) = π²·O ⊉ π·O, value −2 < −1; π·(π²·O) = π³·O, value −3 < −2. The plan's test of 12.5 carries the same witness.
- **C01, the Scope sentence on the coefficients ℚ: repaired.** It now reads "Its coefficients ℚ (§9.3(b)), on the same family, are not a change of scalars of 12.3: under the trivial scalar condition no nonzero integer maps o into scale_1(o), so the annihilator is 0, and there is no ring map ℚ → ℤ". Checked against LatticeSystemsWithRealScalingAndPlaces §§9.1 and 9.3(b): q·o = o and rel(o, scale_1 o) = 1, so q·o ⊄ scale_1(o) for q ≠ 0 and 𝔞 = 0; a ring map ℚ → ℤ would make 2 a unit of ℤ.
- **C02, the Check "Length zero" of 12.1: repaired.** It now reads "In the field calculus of K^n, the family {(K^n)^ι} has m = 0 and 𝔞 = K." Values: m = n − n = 0; every scalar maps ⊤₁ = K^n into ⊥₁ = K^n.
- **N01, two Downstream bullets naming no consumer: repaired.** One bullet remains under Downstream consumers; the other two are now the last two bullets of "Outside this roadmap".
- **N02, the namespace of the restated definitions: repaired.** The Conventions now say "in this roadmap's own namespace, so that no declaration has the fully qualified name of one of that roadmap".

The repaired patterns were looked for in the rest of the text. A negative control whose witness does not fail: the other four (9.1 "(ii) is needed", 9.2 "Density is needed", 11.1 "(iii) is needed", 12.2 "Members only") were recomputed and do fail as claimed (rows below). A test calculus named for the wrong space: the eleven further uses of the field and normalised field calculi (9.1, 9.2, 10.1, 10.2, 10.4, 11.1, 12.3, 12.5, 13.2, 13.4) name the space their values need. A sentence of the Scope that misdescribes another roadmap: the bullets on ContinuousRankLatticesAndFiltrations (§§9.3, 10.1, 11.6, 12.3) and RealisationOfMatrixRankFunctionals (§§1.1, 6.1, 6.2, 6.6, Layers 6–7) agree with those texts.

## N01 — Two clauses of the route of 13.1(b) run close to the source's proof comment

The route begins with the choice of a right inverse u of vθ and the vector u·vθ·x − x in the words of the comment that opens the proof of vol_le_of_ker_mul_le_ker in the source (8 consecutive words, symbols included). The argument has one line and I count this as forced by the mathematics, not as a copied passage. If the author wishes to be clear of it: "vθ has a right inverse u, so 1 − u·vθ takes values in the kernel of vθ, on which v′ vanishes; hence v′ = (v′u)·v·θ."

## N02 — The log-volume headline of the Summary shortens two hypotheses of 13.4 and 13.5

"shifting vol by a constant per row" is asked in 13.5 only of surjective matrices, and the calculus of 13.4 is a calculus over R. The headline is true as written (it assumes more), but the Summary would match the layer with "shifting vol on surjective matrices by a constant per row" and "a strict calculus over R".

## Adversarial table

Every row was recomputed this round. The base roadmap's test calculi are used as its Conventions define them (lattice calculus over O with val(π^a·O) = −a; normalised field calculus of K^n with val = dim/n).

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 12.5 Check, members must be kept (repaired) | n = 1, 2 in arity one; arity ∅; n = 0 | π·(π·O) = π²·O, val −2 < −1 = val ⊥₁; π·(π²·O) = π³·O, −3 < −2; in arity ∅ the one object is fixed, hence "ι nonempty"; n = 0 gives m = 0, outside 12.3 | witness fails as claimed | none |
| 12.1 Check, length zero (repaired) | n = 1, 2 | m = n − n = 0; (c)·K^n ⊆ K^n for every c, so 𝔞 = K; one member per arity, as 12.1(c) says | holds | none |
| Scope, coefficients ℚ (repaired) | R = ℤ, trivial scalar condition; scalar condition at P | q·o = o ⊄ scale_1(o), 𝔞 = 0, R/𝔞 = ℤ, no ring map ℚ → ℤ; at P: P ∈ 𝔞, 1 ∉ 𝔞, so 𝔞 = Pℤ | holds | none |
| 9.1 (a), (b) | normalised field calculus of K, g ≡ ⊤; identity into val = dim + 5·#ι | ⊤ ∩ t⁻¹⊤ = ⊤, so (i) holds; d(g0, gK) = 0 ≠ 1 = d(0, K), so (ii) is needed; (P6) keeps the shift 5·#ι + 5·#κ on both sides, d unchanged | holds | none |
| 9.2 (a)–(c) | K² normalised, D = {A × A}; reduction mod π, A = K, t = (π), B = 0 | D(1) = {0, K²}; d(ℓ, 0) = d(ℓ, K²) = 1/2; identity and swap agree on D, differ at K·(1, 0); r(A ∩ t⁻¹B) = r(0) = 0, rA ∩ 0⁻¹(rB) = k | holds; density needed | none |
| 9.3 | trivial calculus, T ≠ ∅; T = ∅, O ≠ 0 | d(φw, φw′) = 0 forces d(ψw, ψw′) = 0; [k; p] : O^∅ → O^(E ⊔ ι) onto forces E = ι = ∅ | holds | none |
| 10.1 (a)–(d) | field calculus with val = 0; lattice calculus; associativity at objects | d ≡ 0, K̂ = 0̂ while 1 ∉ hom(K, 0); d(π^a·O, π^b·O) = 2·(−min(a, b)) + a + b = abs(a − b); E above s(tA + B) + D ⇔ st ∈ hom(A, E), s ∈ hom(B, E), D ≤ E ⇔ E above (st)A + (sB + D) | holds | none |
| 10.2 (a), (b) | (P2) and strictness from the identities; dyadic sequence | (st)X + Z = (st)X + (sY + Z) = s(tX + Y) + Z = sY + Z = Z; 1X + X′ = X′ gives d = 2v(X′) − v(X) − v(X′) = v(X′) − v(X); ⌊4^n/3⌋/4^n → 1/3, not dyadic | holds | none |
| 10.5 (a), (b) | f the identity of the dyadic calculus; C strict, N = Ĉ, f = canonical map | d(fA, fA′) = val A + val A′ − 2·val(A ∩ 1⁻¹A′) = d(A, A′); r would need a subspace of value 0 + 1/3; second case r = id | holds; completeness of N needed | none |
| 11.1 | doubling over 𝔽₂; V_u a line | val₀(A × A) = dim(A × A)/2 = dim A; line: 1/2 against 1, and a reduction keeps val ℓ − val 0 | holds; (iii) needed | none |
| 11.2 | swap of 𝔽₂²; an exact map c with c⊥ ≠ ⊥ | swap fixes every A × A, so r = c∘r; in the setting, U_z = ⊥ and (iii) force V_z = ⊥, b⊥ = ⊥ (val b⊤ − val b⊥ = val ⊤ − val ⊥), so V_f(z) = ⊥ and c⊥ = ⊥; base §8.4(a) covers the general case | holds | none |
| 12.1 (a)–(c) | ℤ/4 above 2·(ℤ/4); all subgroups; lattices | m = 1 − 1/2 = 1/2, 𝔞 = 2ℤ; 1, 2, 5 members among 1, 3, 15 subgroups; m = 1, 𝔞 = 4ℤ; m = 0 − (−n) = n, 𝔞 = π^n·O | holds | none |
| 12.3 (a), (b) | ℤ/4 → 𝔽₂; lattices → O/π^n; zero ring S | (length/2 − #ι/2)/(1/2) = length − #ι = dim; (val A + n·#ι)/n = length(A/(π^n·O)^ι)/n; S = 0 needs R/𝔞 = 0, that is m = 0, excluded | holds | none |
| 12.4 | dyadic; closed system mod P; K²/L | all subspaces: m = 1, 𝔞 = 0, 𝒲_ℓ not complete; 𝔞 = Pℤ; (dim A/2 − #ι/2)/(1/2) = dim(A/L^ι) | holds; completeness needed | none |
| 13.1 (V1)–(V3), (a)–(e) | C·#κ; κ′ = ∅ with C = −1; columns labelled 1; zero ring; one-sided functional | equality throughout; 0 ≤ −1 fails; (1) from (1) to (0) would give 1 ≤ 0; over 0, θ = 0 compares any two matrices with equally many rows, so vol = C·#κ; (V1) = (col) then (row) | holds | none |
| 13.2 (a)–(d) | box(1), t = (1) over 𝔽₂; DQ(x, x′) = 0 | vol(tw + w′) = rank(1 1) = 1; vol(w ∩ t⁻¹w′) = rank[[1, 1], [1, 0]] − rank(1 1) = 2 − 1; 1 + 1 = 1 + 1; kx = 0 ⇒ k′θx = 0, p′θx = px ⇒ k′x′ = 0, px + p′x′ = 0 ⇒ Δ(x, x′) = 0; rows #E + #ι + #E′ on both sides | holds | none |
| 13.3 | box(a) against box(a) ∩ 1⁻¹box(a); vol = C·#κ | one and two variables, each below the other by (P4) with s = 1, equal value; vol(w) = C(#E + #ι) − C·#E = C·#ι, d = 2C·#ι − 2C·#ι = 0 | holds; never strict | none |
| 13.4 (a)–(e) | columns labelled 1 over 𝔽₂; C·#κ | subspace spanned by s is the value of (s \| 1) with labels (1, 0); v·box(a) + box(b) has no equation and output (v \| 1); both sides of (d) are C·#κ | holds | none |
| 13.5 | T = ℤ, largest label sum of a basis; d(g) = −g | val ψ_g(w) = vol(w) + (#E + #ι)·d − #E·d; counts N′(s) ≤ N(s) with #B′ = #B sum to (V1); vol((1), (a + g)) = a + g ≠ a − g | holds | none |
| Headline: extension | as 9.2 | as above | holds | none |
| Headline: completion | as 10.2 and 10.5 | as above | holds | none |
| Headline: subquotients | as 12.3 and 12.4 | as above | holds | none |
| Headline: log volumes | as 13.4 and 13.5 | as above | holds | N02 |

For 10.3, 10.4, 10.6 and 12.2, which no repair touched and the sample does not include, I rely on the rows of the first round's table, each of which carries computed values; their Checks were re-read and agree with those values.

## Supplier citations

The base roadmap is read in its accepted design on the board, the other three at the heads of their open pull requests. All four texts are unchanged, byte for byte, from those the first round resolved its citations against; the rows marked * were opened again this round.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 12.5, Checks * | DimensionModulesAndDefinableSubspaces §7.3 | yes | yes | Checks: A ↦ π·A is exact and lowers values of arity ι by #ι |
| Scope * | LatticeSystemsWithRealScalingAndPlaces §§9.1 and 9.3 | yes | yes | (a) P·o = scale_1(o); (b) q·o = o, ℚ-structure on the same M |
| Scope * | DimensionModulesAndDefinableSubspaces §1.2 | yes | yes | completeness in an arity |
| Conventions * | DimensionModulesAndDefinableSubspaces §8.1 | yes | yes | [k; p] surjective, then k; box formulas; relabelling |
| 9.1 | DimensionModulesAndDefinableSubspaces §§3.1, 4.1 | yes | yes | |
| 9.2 * | DimensionModulesAndDefinableSubspaces §§1.2, 4.1, 7.1, 7.2 | yes | yes | 7.2(a) 1-Lipschitz; 7.2, Checks: the values of the second Check |
| 9.3 * | DimensionModulesAndDefinableSubspaces §§3.1, 4.1, 8.1 | yes | yes | w ∩ t⁻¹w′ is a formula |
| 10.1, 10.2 | DimensionModulesAndDefinableSubspaces §§1.1, 1.2, 2.1 | yes | yes | |
| 10.3, 10.4 | DimensionModulesAndDefinableSubspaces §§1.1, 1.3, 3.3, 4.1, 6.1, 7.3 | yes | yes | |
| 10.5 | DimensionModulesAndDefinableSubspaces §§1.2, 3.1, 4.1, 7.2 | yes | yes | |
| 10.6 * | ContinuousRankLatticesAndFiltrations §§9.3, 10.1, 11.6 | yes | yes | 11.6: universal property with a constant c ≥ 0, here c = 1 |
| 10.6 | DimensionModulesAndDefinableSubspaces §§3.4, 5.1, 5.2 | yes | yes | |
| 11.1 * | DimensionModulesAndDefinableSubspaces §§3.2, 4.6, 8.2, 8.3, 8.5 | yes | yes | 8.2 asks only for a least subspace of N; 8.5 over a localisation |
| 11.2 * | DimensionModulesAndDefinableSubspaces §§7.2, 7.3, 8.2, 8.4 | yes | yes | 8.4(a): every exact map, no condition on φ⊥ |
| 12.1–12.3 | DimensionModulesAndDefinableSubspaces §§1.1, 2.1, 3.1, 3.3, 3.4, 4.1, 4.6 | yes | yes | |
| 12.4 | DimensionModulesAndDefinableSubspaces §§1.2, 6.1 | yes | yes | |
| 12.4, Checks * | LatticeSystemsWithRealScalingAndPlaces §§3.2, 4.1, 9.1, 9.3 | yes | yes | image of e: closed S between scale_1(o^ι) and o^ι; mass 1 |
| 12.4, Checks | ContinuousRankLatticesAndFiltrations §12.3; DimensionModulesAndDefinableSubspaces §§2.1, 4.1, 5.3, 6.2 | yes | yes | |
| 12.5 | DimensionModulesAndDefinableSubspaces §7.3 | yes | yes | |
| 13.1 * | RealisationOfMatrixRankFunctionals §1.1 | yes | yes | t_ki ≠ 0 implies a_i ≤ b_k |
| 13.1, Checks * | RealisationOfMatrixRankFunctionals §§6.1, 6.2 | yes | yes | axioms (zero), (row), (col), (diag), (tri) |
| 13.2, 13.3 | DimensionModulesAndDefinableSubspaces §§1.1, 8.1; RealisationOfMatrixRankFunctionals §1.1 | yes | yes | |
| 13.4 | DimensionModulesAndDefinableSubspaces §§3.2, 8.1 | yes | yes | |
| 13.5 | DimensionModulesAndDefinableSubspaces §§7.3, 8.1 | yes | yes | exact maps keep differences of values only, so a shift by #ι·d(g) is allowed |

## Verified sound

- **Principles.** No route-specific shortcut, no re-planned roadmap (the base roadmap hands these five subjects to a Part II; the completion and sub-quotients of measured systems stay with ContinuousRankLatticesAndFiltrations and are compared in 10.6 and a Check of 12.4, not restated), no algorithm, no gap, no supplier addition, no machine path or process word in the README.
- **Sampled sources (15 of 15 read again at their locators, four files of LSABC26 read whole).** RM/Completion.lean: coe_eq_of_forall_ge_iff, coe_mapSup, completion_dist, mapSup_assoc, completionHom to val_toSub, and ValuedModule.exists_extension_of_denseRange with its hypotheses (dense range, both relative-preimage laws, equal differences of values, complete target) and its distance step, as 9.1–9.3, 10.1, 10.2 and 10.5 say. RM/GeneratedHom.lean: RankModule.exists_reduction, for a fraction field and rank modules, with the equivariance clause (11.1, 11.2). RM/Subquotient.lean: Subquotient (natural n, closed, bounds and value formula in every arity), annihilator, mem_hom_of_map_eq_zero, mem_hom_congr, valuedModule to isUniformInducing_coe, rankModule, action (12.1, 12.3, 12.4). RM/LogVolume.lean: Matrix.mulVec_surjective_fromBlocks_zero₂₁, hom, mul_mem_hom, mem_mapSup_hom, mem_hom_infComap, LogVolume with its three laws, logVolume, vol_le_of_ker_mul_le_ker, eq_of_ker, of_isEmpty, logVolume_of_isEmpty, the monotone and modular laws, premodule, lattice to val_mapSup_box, exists_action (13.1–13.4). Also located: Matrix.RespectsLabels with .one and .mul in Lib/LinearAlgebra/Rank/Sylvester.lean, with the same direction as the Conventions, and DenseRange.exists_continuous_extension in Lib/ValuedLattice/Basic.lean. What the README marks as its own (the form for sets D_ι, uniqueness, real lengths, arity one sufficing, 10.5, 13.1(e)) is indeed absent from the source.
- **Library names (22 opened again at the pinned Mathlib).** `UniformSpace.Completion.denseRange_coe`, `completeSpace`, `UniformCompletion.completeEquivSelf` (complete T0 space), `map₂_coe_coe` (for a `UniformContinuous₂` map), `induction_on₃`, `continuous_extension` in `Topology/UniformSpace/Completion.lean`; `UniformSpace.Completion.dist_eq` in `Topology/MetricSpace/Completion.lean`; `uniformContinuous_uniformly_extend`, `uniformly_extend_of_ind`, `IsUniformInducing.isComplete_range` in `Topology/UniformSpace/UniformEmbedding.lean`; `DenseRange.induction_on₂`; `DenseRange.prodMap`; `isClosed_eq` and `Continuous.ext_on` (T2 target); `IsClosed.isComplete`; `IsComplete.isClosed`; `Matrix.matrix_eq_sum_single`; `Matrix.mulVec_surjective_iff_exists_right_inverse`; `Matrix.mulVec_surjective_iff_isUnit`; `Ideal.Quotient.eq_zero_iff_mem`; `IsFractionRing`: each in the file the README names. The pins are those of the first round, which opened all 33.
- **Duplication.** The pinned Tau Ceti has no log-volume function, submodule calculus or subquotient of a family of subspaces. A search of the roadmaps on main and of the open roadmap pull requests for log volumes, submodule calculi and subquotients of a calculus finds no other owner.
- Overlap check: read RealisationOfMatrixRankFunctionals, LatticeSystemsWithRealScalingAndPlaces, ContinuousRankLatticesAndFiltrations, EntropyProfilesAndGaussianModelsPartII, ArithmeticGaussianGeometriesPartII, GaussianModelsFromPlanarPricesPartII; nothing shared (label-increasing matrices and one-sided functionals: RealisationOfMatrixRankFunctionals, cited; completion and sub-quotients of measured systems: ContinuousRankLatticesAndFiltrations, cited and compared; reduction modulo a prime: LatticeSystemsWithRealScalingAndPlaces, cited). The overlap report lists no pull request that changes this roadmap, no dropped id and no roadmap on main close to it.
- **Supplier order.** The dependency check prints "DimensionModulesAndDefinableSubspacesPartII is not in the merge order yet; checked as if placed after RealisationOfMatrixRankFunctionals (the intake inserts it when its design is accepted)" and "depcheck: 52 roadmaps, 181 edges, 0 problem(s)": no UPWARD or CYCLE line.
- **Needs.** All 21 sections have a `*Needs:*` line that lists what the statement and route use; every citation of another roadmap carries the full name and a sign; no cycle (9 → 10.5, 11, 13.5; 10 → 13.4; 12 on the base alone).
- **Organisation.** The layers are named by their mathematics; no sentence says the roadmap follows the source.
- **Plan.** `design/plan.json` has 5 layers and 21 targets (3, 6, 2, 5, 5), no gap, and the two repaired tests agree with the README.
- Downstream use: realisation with symmetries (13.4(d), 13.5; the plan's consumers), 9 clauses: commutative ring → Mathlib; nonempty preorder of labels → Conventions; log-volume function → 13.1; strict calculus complete in every arity → base §§1.2, 2.1 and 10.2; U(a) → 13.4; boxes → base §3.2; relative image → base §1.1; (v | 1) with labelling (a, b) → Mathlib `Matrix.fromCols` and Conventions; monoid action by exact maps → Mathlib `MulAction`, base §7.3.
- Downstream use: extension theorem (9.2; first headline), 6 clauses: ring map and O-algebra → Conventions; strict calculi → base §2.1; completeness → base §1.2; dense families → Conventions with base §4.1(c); relative preimages along σ(t) → base §1.1 and Conventions; reductions → base §7.2.
- Downstream use: dimension module of a complete subquotient (12.4; third headline), 5 clauses: subquotient → 12.1; annihilator → 12.1; ℓ : S → R/𝔞 → Mathlib `Ideal.Quotient.mk`; 𝒲_ℓ → 12.3; dimension module → base §6.1.

## Not verifiable

- Elaboration: not available (this lane does not elaborate), and there is no Lean file at the design stage. The headline list of the Conventions ("Formal statements") is therefore checked at the package stage.
- The base roadmap exists as an accepted design on the board, not yet as a package or a pull request; every citation of it was resolved against that design, and its section ids may still move before it is ported.
- The source's proofs were read, not compiled.
- The Alpöge release was searched only in the 793 of its files available to me, not in full.
- Automatic checks set aside as false positives: the section check prints 61 lines of the form "DimensionModulesAndDefinableSubspaces §8.2: no roadmap has that name" (the same for RealisationOfMatrixRankFunctionals and ContinuousRankLatticesAndFiltrations), and the citation search lists the base roadmap as found nowhere. None of these roadmaps is on main: three are open pull requests and the base is an accepted design; each cited section was opened there (table above). The check prints no CYCLE, HELD, NO-NEEDS or UNSECTIONED line.

## Source issues

- none

## For the human reviewers

- **Scope.** Every headline (9.2, 10.2 with 10.5, 12.4, 13.4 with 13.5) cites only LSABC26, the repository lsernau/abc-lean (unrefereed, machine-written by its own description). Decision 1 names the Alpöge release, of which this is a rewriting: does it extend to it?
- **Scope.** Marked as the design's own, with no source: 10.3(b), 10.4, 10.5, 10.6, 12.1(c), 13.1(e), the uniqueness clauses of 9.2, 9.3, 11.1 and 13.5, and real lengths in Layer 12. Their routes were checked in full.
- **Licence.** LSABC26 states Apache-2.0 (NOTICE: Anthropic, PBC); `sources.toml` classes it as an author's page. The design takes statements and examples, no code; one route clause is close to a proof comment (N01).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "f96ef6ea802b19d6f8d93f0ebbbfb32a98ef2b5d", "job": "REV-DESIGN-DimensionModulesAndDefinableSubspacesPartII~2", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x26"} -->
