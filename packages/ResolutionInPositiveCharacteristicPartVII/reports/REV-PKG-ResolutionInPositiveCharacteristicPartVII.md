<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45702#issuecomment-8077213153 -->
Review (claude) of 134233a

Verdict: accepted

**Source independence:** 54 declarations with their docstrings and 4 module docstrings, in 19 files, compared with 1 source, none shared beyond phrases of under a dozen words that the mathematics forces; largest share OAI26lib, all 70 mentions (the only source); contents compared with the folder layout of OAI26lib, a formal library with no table of contents: five of the seven mathematical layers draw on two or more of its folders and Layers 3 and 4 select and reorder files of one folder: independent.

**Research link:** 7.3 is the named input of ResolutionInPositiveCharacteristicPartIII behind a log resolution statement over perfect fields of characteristic p (ResolutionInPositiveCharacteristic), which DivisorClassesOnSurfacesOverFiniteFields names as an input; the statements are those of OpenAI's formal library (2026). Rests on the README's Summary and on OAI26lib, both read; the README cites no paper.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets published mathematics, personal mathematics and importance for OAI26lib (github.com/openai/math, unrefereed), whose declarations of all four headlines I opened. Field: valuation theory and commutative algebra in characteristic p. Lowest rung: Tau Ceti `TauCeti.IsPBasis`, `Subring.unitClosedBall`.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The package is accepted: no finding. Every statement of the fifteen sampled sections and of the four headline theorems agrees with the declaration of OAI26lib it names, hypotheses included; all 112 cross-roadmap citations on the `*Needs:*` lines resolve and state what is used; the two supplier units are correct as written; `Suggested.lean` elaborates with `sorry` as its only warning and its one theorem is not padding. There are four small corrections (the dependency on a sibling design that is still under review, two points on the ids of the supplier units, one supplier missing from the contracts) and three format notes, none blocking.

Source independence: 54 declarations with their docstrings and 4 module docstrings, in 19 files, compared with 1 source, none shared beyond phrases of under a dozen words that the mathematics forces; largest share OAI26lib, all 70 mentions (the only source); contents compared with the folder layout of OAI26lib, a formal library with no table of contents: five of the seven mathematical layers draw on two or more of its folders and Layers 3 and 4 select and reorder files of one folder: independent.

Research link: 7.3 is the named input of ResolutionInPositiveCharacteristicPartIII behind a log resolution statement over perfect fields of characteristic p (ResolutionInPositiveCharacteristic), which DivisorClassesOnSurfacesOverFiniteFields names as an input; the statements are those of OpenAI's formal library (2026). Rests on the README's Summary and on OAI26lib, both read; the README cites no paper.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets published mathematics, personal mathematics and importance for OAI26lib (github.com/openai/math, unrefereed), whose declarations of all four headlines I opened. Field: valuation theory and commutative algebra in characteristic p. Lowest rung: Tau Ceti `TauCeti.IsPBasis`, `Subring.unitClosedBall`.

## C01 — Layer 7 and 6.3–6.4 stand on section numbers of ResolutionInPositiveCharacteristicPartIII that only a design still under review defines

An implementer who opens Part III later may find other numbers under the 18 citations of it (`*Needs:*` of 6.3, 6.4, 7.1, 7.2, 7.3 and 8.1, lines 1413–1750). Parts II, IV and VI are accepted designs on the board, and I resolved every citation of them there. Part III is not: its design was read at the head of its board pull request (a61f953), where its latest review asks for changes, and it is not in the merge order. At that head every cited section exists and states what is used (§§1.1, 1.2, 1.4, 2.1, 2.3, 2.4, 3.1, 3.2, 3.3, 4.1, 4.2; rows in the table below), and the citations are the filed ones, so nothing in the README is to change now. The smallest change is in the hand-over: name Part III as a dependency whose numbering is not settled, so that the port resolves these eighteen citations again at the head Part III then has, and place this roadmap after Part III when it enters the merge order.

## C02 — Two texts add a §0.27 to DerivedDeRhamCohomology Layer 0; the second to merge renumbers its addition and its citations

The unit *intersections and the Frobenius chain of a p-independent family* carries §0.27, the next free id on main, where Layer 0 ends at §0.26. The open pull request that adds ResolutionInPositiveCharacteristicPartV (roadmap pull request 7897; the Conventions of its README at the head I read) adds *p-bases of local rings and regularity over a perfect field* under the same id, and it is earlier in the merge order. Until one of them merges, "DerivedDeRhamCohomology §0.27" in the Conventions (line 119), in the route of 2.1 (line 406), in 4.1 (line 844), in Scope (line 1801) and in the contracts (line 1994) names this roadmap's unit, while Part II's design and Part V use the same id for Part V's section. The citations in words on the `*Needs:*` lines are unaffected. Nothing else follows from this remark.

## C03 — The Krasner unit takes §4.3 in DefectOfValuedFields Layer 4, whose last unit on main is §4.1

A reader of DefectOfValuedFields after the port finds §4.1 followed by §4.3. On main, Layer 4 has the single unit §4.1 (`TauCetiRoadmap/DefectOfValuedFields/README.md`, heading "4.1 Completion, henselianity and Krasner's lemma"), and that README mentions "4.2" only inside locators of its sources (K10a, RS), which reserve nothing. The id was left free for the section that ResolutionInPositiveCharacteristicPartVI plans there; that section is a plan, and by the numbering rule its package will take the id after the layer's last unit whatever this unit leaves free. Two ways: carry §4.2 here (Part VI's unit then takes §4.3 and its citations follow), or keep §4.3 and say in the hand-over that §4.2 is left for Part VI. The README cites the unit as §4.3 in the Conventions (line 121), in 6.3 (line 1401), in Scope (line 1801) and in the contracts (line 1972); they follow whichever id it gets.

## C04 — RestrictedPowerSeries §1.1 is cited in a Check of 6.2 and in Scope, and the supplier contracts have no entry for it

The Check "the variable is transcendental" of 6.2 (line 1367) compares the norm `|Σ_j a_j z^j| = max_j |a_j|` with the Gauss norm of RestrictedPowerSeries §1.1, and Scope lists that roadmap (line 1844); `## Exact supplier contracts` has no `### From TauCetiRoadmap.RestrictedPowerSeries`. The section exists on main ("1.1 Norms, completeness and approximation", in its Layer 1 on Gauss norms). Add the one-line entry, saying that it is compared in a Check of 6.2 only.

## N01 — On `*Needs:*` lines and in Dependencies paragraphs, Parts III, IV and VI are cited without a section sign

176 citations read `ResolutionInPositiveCharacteristicPartIV 3.1` where the house style writes `ResolutionInPositiveCharacteristicPartIV §3.1`. No supplier edge is lost by it: with this roadmap moved in front of its suppliers in a trial copy of the merge order, the dependency check reports the same five upward edges, at the same lines, for the README as it stands and for a copy with the signs restored. Restore the signs when these roadmaps can be read where the tools look for them.

## N02 — The Conventions bullet on universes names 6.2 for `k`, which first appears in 6.3

"`k` and `K` lie in one universe in 6.2, 6.4, 7.2 and 7.3" (line 106): 6.2 has no `k`; the hypothesis "`k` in the universe of `K`" is in 6.3 (line 1374).

## N03 — The manifest's `url` for OAI26lib is the raw address of one file of the thirty-five cited

`sources.toml` gives `Simultaneous/Extension.lean`; the entry's locator lists the files, and the repository at commit 25d68c0 is what a reader needs. Would the address of the folder `lean/OAI` at that commit serve better? The recorded entry stays as it is unless the author changes it.

## Questions for the author

- The Frobenius-chain unit comes without Lean declarations, while DerivedDeRhamCohomology §0.23, which it continues, has `DerivedDeRham.IsPBasis` and `DerivedDeRham.pBasis_kaehler_basis` in that roadmap's `Suggested.lean`, and Part V's unit for the same layer comes with a Lean file. Is clause (1) meant to stay prose only? I did not try to state it against `TauCeti.IsPBasis`.
- In the Checks of 2.1, `(t; Ω)` is a coordinate basis only when `Z` is complete (ResolutionInPositiveCharacteristicPartIV §7.1, Checks), while 2.1 opens with `Z` ultrametric of characteristic `p`. Is completeness meant to be read from the citation?

## Verified sound

**Elaboration.** `lake env lean` on `packages/ResolutionInPositiveCharacteristicPartVII/Suggested.lean`, run from the content checkout: exit 0, one message, `Suggested.lean:73:8: warning: declaration uses 'sorry'`. `#check @IsPotentArc` and `#check @exists_isPotentArc_of_residue_rank_lt` in a copy: every binder of the README statement is in the elaborated type (`NormedField`, `IsUltrametricDist`, `CompleteSpace`, `CharP F p`, `PerfectRing ↥k p`, the radii, `TauCeti.IsPBasis p x`, density, the residue characteristic, the residue hypothesis); no section variable is used. A proved `example` in the same copy, that the constant map `ℚ → ℚ⟦T⟧` is not `IsPotentArc 1`, elaborates.

**Padding probe, on the one sorried theorem.** `simp`: no progress. `rfl`: fails. `infer_instance`: fails. `exact ⟨_, by simp [IsPotentArc]⟩`: unsolved goals. `aesop`: no progress. `IsPotentArc` is the one definition the statement needs. Not padding.

**Headline theorems (4).** 6.1 is stated (`exists_isPotentArc_of_residue_rank_lt`). 5.4, 6.4 and 7.3 are named in the module docstring as not statable, with reasons I checked at the pins: no metric ultraproduct of normed rings in Mathlib or Tau Ceti (the only ultraproducts are Mathlib's model-theoretic ones, `Mathlib/ModelTheory/Ultraproducts.lean`, and `Mathlib/Order/Filter/FilterProduct.lean`); no graded ring of a valuation (the `AssociatedGraded` files of Tau Ceti are for Clifford algebras, blow-ups and knot filtrations); no log valuations, potent arcs or capped motions (no match for `LogValuation`, `PotentArc`, `SpecializesPolynomialNorms`).

**Library names opened at the pins.** Mathlib: `isUltrametricDist_iff_forall_norm_natCast_le_one` (`Analysis/Normed/Field/Ultra.lean`), `spectralNorm_unique` (`Analysis/Normed/Unbundled/SpectralNorm.lean`), `mapClusterPt_one_atTop_pow` (`Topology/Algebra/Group/SubmonoidClosure.lean`), `mapClusterPt_iff_ultrafilter` (`Topology/Ultrafilter.lean`), `trace_eq_sum_embeddings` (`RingTheory/Trace/Basic.lean`), `FixedPoints.finrank_eq_card` (`FieldTheory/Fixed.lean`), `IsGalois.fixedField_fixingSubgroup` (`FieldTheory/Galois/Basic.lean`), `Matrix.det_vandermonde`, `Lagrange.interpolate`, `IsAlgClosed.lift`, `ContractingWith`, `ContractingWith.fixedPoint`, `Algebra.EssFiniteType`, `PowerSeries.IsRestricted`, `Hyperreal`, `UnitAddCircle`, `DenselyNormedField`, `IsKrasner` with the instance `IsKrasner.of_completeSpace` (`Analysis/Normed/Field/Krasner.lean`; its class bounds `‖x − y‖` by the distances to the other conjugates, as the unit says). Tau Ceti: `TauCeti.IsPBasis`, `TauCeti.isPIndependent_option_iff`, `TauCeti.exists_isPIndependent_subset_adjoin_eq`, `TauCeti.isPBasis_empty_iff_perfectRing` (`FieldTheory/Frobenius/PBasis.lean`), `TauCeti.IsPIndependent` (`FieldTheory/Frobenius/PIndependent.lean`), `Subring.unitClosedBall` (`Analysis/Normed/Ring/Ultra.lean`), `TauCeti.isLocalRing_unitClosedBall` (`Analysis/Normed/Ring/UnitBall.lean`), `TauCeti.upperUnitriangularGroup`, `PowerSeries.HasGaussNorm.subring` (`RingTheory/PowerSeries/Bounded.lean`), `TauCeti.SphericallyCompleteSpace`, `TauCeti.exists_basis_isTOrthogonalFamily_one_of_sphericallyComplete` (`Analysis/Normed/Module/Bases/Orthogonal.lean`), `AddSubgroup.additivePolynomial` (`Algebra/Polynomial/AdditivePolynomial.lean`). Tau Ceti's Frobenius folder has no statement on intersections of subfields. Backticked names of this roadmap's own in the README: `exists_isPotentArc_of_residue_rank_lt`, `IsPotentArc`; both declared.

**Sampled sources (15 of 15 read at the declaration; OAI26lib at commit 25d68c0, the files fetched through the sources service).**

| target | declaration opened | agreement |
|---|---|---|
| 1.1 | FR/Perturbation: `IsPBasis.perturb_unique`, `eq_of_iterated_roots`, `IsPBasis.exists_perturbation`, `IsPBasis.exists_isometricEquiv_of_close` | `a·d < 1`, `a²u < 1`, bound `a·u`; (b) with `IsUltrametricDist A` omitted in the source, as the README's "any normed commutative ring" |
| 1.3 | AR/MarkedEmbedding: `IsClose` (`c ∈ Ioo 0 1`), `MarkedEmbedding`, `IsRigid`, `automorphisms`, `IsGaloisStable`, `ReflectsCloseness`, `IsClose.ext`, `IsClose.extend`, `automorphisms.restrict`, `automorphisms.eq_one` | definitions and (i)–(iii) as stated; `extend` asks the common p-basis of distortion 1 in `D` and in `M` and `CompleteSpace M` |
| 1.4 | `automorphisms.finite_closure`, `automorphisms.exists_finite_galoisStable` | (iv) finite p-basis of finite distortion inside `Y`; (v) `FiniteDimensional D M`, `CompleteSpace M`, `Y ⊆ D`, isometric Galois group |
| 2.1 | AR/DefectField: `CoordinateBasis.iInf`, `FullResidueRank.of_finite_extension`, `AdmissibleBasis.of_finite_extension` | (a) for an antitone sequence, no completeness; (c) asks diagonal stability of `C` and `k[X] ⊆ C` |
| 2.2 | AR/FixedField: `IsGaloisStable.exists_fixed_field` | `IsAlgClosed Z`, `M/D` finite Galois, `H` finite; conclusions: finite, separable, the fixed-field description, every `C`-embedding a restriction |
| 2.6 | `AdmissibleBasis.exists_strict_subfield`, `exists_descending_chain` | (a) uses the frame of size 0, as the route says; (b) a `StrictAnti` sequence of admissible fields reflecting closeness |
| 3.1 | AR/TraceBounds: `PreservesUnitBall`, `norm_sub_center_le_one`, `of_frame`, `frame_of_conjugates`, `lift` | (i)–(iv) with the same hypotheses; exponents up to `2·finrank C D` in `lift` |
| 3.3 | AR/EmbeddingBound: `card_le_degreeBound`; AR/Decimation: `jetCount`, `degreeBound` | bound `p^(m·n·n·(p^m)^ρ)` at `m = N(N+1)`, `ρ` the p-rank read as 0 if infinite |
| 4.2 | AR/FrobeniusTower: `ResidueWitness`, `FrobeniusTower.orthonormalPBasis` | witness: `z ∈ D`, `‖z‖ ≤ 1`, `1 ≤ ‖z − a‖` on `E`; (ii) with witnesses `w`, `w^p` for every `j ≥ m` and the bound for every `r > 1` eventually |
| 5.1 | NA/ContractiveRadius: `exists_maximal_shift`; AR/NontrivialShift: `isTate_of_rigid`, `exists_shift_nontrivial_reduction` | (i) `τ(x_i) = x_i + c·y_i·T`, not both close and Tate; (ii) `c ∈ k`, `c ≠ 0`, shift of the 0-th coordinate, reduction not trivial |
| 5.2 | AR/RigidBasis: `exists_with_trivial_compatible_embeddings`, `exists_rigid_basis` | `u` in the ring generated by `k` and `t` (`allCoordinateRing`), `‖u − a‖ ≤ 1`, `1 ≤ ‖σ a − a‖` for marked `σ ≠` inclusion |
| 5.4 | AR/BasisDescent: `exists_admissibleBasis_tail`, `isEmpty` | `IsEmpty (DefectField p n Z)` for `Z` complete, algebraically closed; induction from `(t; Ω)` as in the route |
| 6.1 | AR/RationalPotency: `exists_potent_arc_of_residue_rank_lt` | the Lean statement here has the same hypotheses (`Subfield.closure (k ∪ range x)` is the set of `adjoin k (range x)`) |
| 6.2 | GC/Basic: `GaussCylinder`, `exists_of_denselyNormedField` | six fields as the four bullets; existence in the universe of `K`, complete and ultrametric |
| 7.1 | AP/Specialization: `HasMotionForFiniteTests`, `hasMotionForFiniteTests_of_hasPotentExtension` | the three clauses with the same inequalities and the same quantifier order (`H`, `N`, `J`, then `σ`, `c`, `d`) |

Also opened for the headlines and the units: AP/RankOne `hasPotentExtension_of_graded_trdeg_lt` (6.4: perfect `k`, `EssFiniteType`, trivial on `k`, finite distortion, `enatTrdeg < n`); S/CappedMotion/Abhyankar `isAbhyankar_of_coarsening` (7.3; the constant `C = (|x|(p−1))·(|x|·N)` of step 3); GC/PBasis `mem_of_separable_of_close`, `exists_perfect_subfield`, `exists_dense_pBasis`; AR/DefectField `DefectField`, `CoordinateBasis`, `FullResidueRank`, `CompleteCoordinateBasis`, `AdmissibleBasis`.

**Adversarial pass.**

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1(a), Checks | `𝔽_p((t))`, `Y = t + t²`; `Y = 0` | `|Y − t| = |t|² = (1/2)|t|`, `a²u = 1/2`; for `y = tⁿv`, bracket `(1+t)ⁿv(t+t²) − v(t) ≡ 0 mod t`; `Y = 0`: `u = 1`, `a²u = 1`, no automorphism | holds; bound needed | none |
| 1.1(b) | `A = 0`; `d = 0`; `y = t` | zero ring: trivially true; `d = 0`: `g = f`; `t` has no p-th root and `g(t) = t + t² ≠ t` | holds; roots needed | none |
| 1.2 definition, (g) | `𝔽_(p²)((t))/𝔽_p((t))`; `u^p − u = t⁻¹`; trivially normed `D` | `|ω^p − ω| = 1`: level; `|u| = |t|^(−1/p) > 1`, residue field `𝔽_p`, every integral `x` moved by `< 1`: not a level; trivial norm: every finite Galois extension is a level and is unramified | consistent with LocalFieldsRamificationPartII §2.3, Checks | none |
| 1.3 Checks | `σ(y)(t) = y(2t)`, `p ≠ 2`; Frobenius of `𝔽_(p²)` | `|σ(t) − t| = |t|`, no `c < 1`; `|γ(ω) − ω| = 1` | hold | none |
| 1.4(iv), Check | `M = 𝔽_p(s)((t))`, `σ(s) = s(1+t)` | `σ^m(s) = s(1+t)^m`, `(1+t)^(p^k) = 1 + t^(p^k) ≠ 1`: infinite order; `[M : M^p] = p²`, `Y = {t}` holds no p-basis | p-basis in `Y` needed | none |
| 2.2 | `H = 1`; `H = Gal(M/D)`; `H` with `H·Gal(M/D)` non-abelian | `C = D` in both; in general `G = H·Gal(M/D)` is a group as `Gal` normalises `H`, `M^G = D^H = C`, `(hγ)|_D = h|_D` | holds | none |
| 2.3 | `D = 𝔽_(p²)((t))` over `𝔽_p((t))`; route with `ε_m = |t|·c^(p^m)` | Frobenius is the identity on `C`, moves `ω` by 1: not close, so the second hypothesis fails; route: `|s| ≤ |y|` once `ε_m < 1`, constant `max(d, ε_m)^(p^(−m)) < 1` | holds | none |
| 2.7(a) | `q = 1`; squares of `ℚ_3`; two diagonals of one sequence | `C = D`; `2` is not a square mod 3; two diagonals differ by a diagonal of `0`, so agree for `Φ`-most indices: "a diagonal" and "every diagonal" give one statement | holds | none |
| 3.1(ii), Check | `y = (1, 1+t)`, `v = (−t⁻³(1+t), t⁻³)`, `σ: t ↦ t + t²` | `v·y = 0`; `σ(v)·y = −t²/(t+t²)³`, norm `|t|⁻¹ = 2`; `|1 − (1+t)| = |t| < 1`: not orthonormal | orthonormality needed | none |
| 3.2 Checks | `H = 1`; `|H|` prime to `p` | `P = T`, `Q` constant of degree `0 < 1`; `ℓ` embeds `H` in `(κ_M, +)` of exponent `p` | hold | none |
| 3.3 | `s = 1`, `N = 1`, `r = 0`; ResolutionInPositiveCharacteristicPartVI §7.1 at `d = N` | `q = 2`, `J = 2·1·1 = 2`, `B = p²`; `Λ = p^J(p, s, κ_D, N(N+1))` | README, design and source agree | none |
| 4.1, unit §0.27 (2), (3) | `K = 𝔽_p(s,t)`, `y = (t)`; `y = ∅` in `𝔽_p(t)` and in `𝔽_p(s,t)` | `K_j = 𝔽_p(s^(p^j), t)`, `B = 𝔽_p(t)`, `(s^(p^j), t)` a p-basis of `K_j`; `K_j = 𝔽_p(t^(p^j))`, `B = 𝔽_p`; `s^(p^j)` alone gives `p < p²` monomials | hold; `r − 1` members needed | none |
| unit §0.27 (1) | empty family of subfields; `y` infinite | intersection `K` of p-rank 2, `(t)` not a p-basis: "nonempty" needed; coefficients `c_e` are fixed by `c_e^p`, Frobenius being injective, so they lie in every member | holds | none |
| 4.2 Check | Hahn field `𝔽_p(s)((t^ℝ))`, `y = ∅` | `A_j = 𝔽_p(s^(p^j))((t^ℝ))`; residue of `s^(p^j)` not in `𝔽_p(s^(p^(j+1)))`; p-rank 1 as `A = ⊕_(i<p) s^i·A^p` | holds | none |
| 4.3(i), Check | Taylor shift on trivially normed `𝔽_p(s)` | `F_(n+1)(s) = 1`; `F_1(s^p) = 0 = F_0(s)^p`, `F_2(s^p) = 1 = F_1(s)^p`; product rule: each term of `(τ(x)τ(y))_i`, `0 < i < p^n`, has an index in `(0, p^n)` | holds | none |
| 4.4(i) Check | `C = D`, `D′ = D`, `T = D̂` | both generation hypotheses hold as `κ_D ⊆ κ_D̂` | returns the hypothesis | none |
| 5.1 Check | Hahn field, `σ(f) = f(s+T)` | contractive iff `r ≤ 1` (`|σ_1(s)|·r = r`); `τ(1/s)` has coefficients of norm 1: not Tate; `dist = 1` | neither alternative, as (i) allows | none |
| 5.4 | `n = 0`; `(t; Ω)` | empty family p-independent: no defect field; rigidity: `a·c < 1` in §3.5(b) | holds | none |
| 6.1 and its Lean form | `n = 0`; Hahn field `𝔽_p(s)((t^ℝ))`, `n = 1`; the residue binder at `F = 𝔽_p((t))` | `hres` asks that the empty family not be p-independent: false, nothing claimed; `s̄` is p-independent in `κ = 𝔽_p(s)`: `hres` false; `κ = 𝔽_p` has characteristic `p`, the binder is satisfiable and holds for every such `F` | README and Lean agree; both degenerate cases excluded by the hypothesis | none |
| `IsPotentArc` | constant arc; Taylor shift on `𝔽_p(s)` | displacement 0, clause 5 fails at `c = 0` (elaborated); `‖a_m(1/s)‖ = 1`, clause 4 fails | wrong models excluded | none |
| 6.2, Checks | `|K^×| = 2^ℤ`; `F` archimedean | `e^(1/2) ≈ 1.6487`, distance to `2^ℤ ∪ {0}` is `0.351 > 0.35`; in a subfield of `ℂ`, `|1 + a·z| ≥ 1` for all rational `a` forces `Re z = 0`, and then `|1 + z²| = 0 < 1`: orthogonality forces `F` ultrametric, so the second Check holds as written | hold | none |
| 6.4, Check | trivially normed `K`; `𝔽_p(t,s)`, `s ∈ 𝔽_p⟦t⟧` transcendental | graded ring `K`, transcendence degree `n`, hypothesis false; `gr = 𝔽_p[τ, τ⁻¹]`, degree `1 < 2`, `s = Σ_(e<p) t^e·g_e^p` with `g_e ∈ 𝔽_p⟦t⟧` approximated in `𝔽_p[t]`: infinite distortion | hypothesis real | none |
| 7.1 Check | constant map, `c = 0`, `d = 0` | tests: `w(σ_0 f) = w(f)`, `σ_j = 0`; violation needs `w(y) < w(y)` or `w(y) < −∞` | no violation | none |
| 7.3 | `|x| = 2`, `p = 3`, `N = 1`; `−ε·ord_t f(φ, t)` on `k(s,t)` | volume bound `2R`; `C = 2²·2·1 = 8 = (|x|(p−1))·(|x|N)`; rank 1 + residue degree 0 `< 2`: not Abhyankar, coarsening trivial | consistent with ResolutionInPositiveCharacteristicPartIII §§2.4(ii), 3.3(iii), 4.2 | none |
| unit §4.3 | `ℂ`, `ℚ`, `x = i`; trivial absolute value; `ℚ ⊆ ℚ_7`; valuation with no height-one coarsening | `N′(x) = 1 − b(x)P′(x) = c(x)P(x) = 0`; `ε = 1/(2K+2) ≤ 1/2`, `Kε < 1/2`, each iterate at most half as far; trivial: `|y − x| < 1` forces `y = x`; `3² ≡ 2 mod 7`, `ℚ` not closed; in higher rank `v(h_n) − κ ≥ 2ⁿ(v(h_0) − κ)` need not be cofinal, so the restriction to absolute values is needed | holds as stated | none |

**Supplier citations (112 on the `*Needs:*` lines; each cited section opened where the third column says).**

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ResolutionInPositiveCharacteristicPartIV §3.1 | board design, accepted | yes | distortion; (b) finite distortion gives p-independence, (c) finite in complete fields |
| 1.1 | ResolutionInPositiveCharacteristicPartIV §3.5 | board design, accepted | yes | (a) bound, (b) uniqueness, (c) existence with a²r < 1 |
| 1.2 | LocalFieldsRamificationPartII §2.2 | main | yes | fixed field of the inertia group is the maximal unramified extension |
| 1.2 | LocalFieldsRamificationPartII §2.3 | main | yes | unramified extensions; over henselian fields ↔ finite separable residue extensions |
| 1.2 | DerivedDeRhamCohomology Layer 0 (p-bases of rings) | ResolutionInPositiveCharacteristicPartII design, accepted | yes | clause (f) separable algebraic extensions carry p-bases |
| 1.2 | ResolutionInPositiveCharacteristicPartIV §3.1 | board design, accepted | yes | distortion; (b) finite distortion gives p-independence, (c) finite in complete fields |
| 1.3 | ResolutionInPositiveCharacteristicPartIV §3.1 | board design, accepted | yes | distortion; (b) finite distortion gives p-independence, (c) finite in complete fields |
| 1.3 | ResolutionInPositiveCharacteristicPartIV §3.5 | board design, accepted | yes | (a) bound, (b) uniqueness, (c) existence with a²r < 1 |
| 1.4 | ResolutionInPositiveCharacteristicPartIV §1.2 | board design, accepted | yes | frame norm; (b) isometric maps keep it, (c) norm ≤ 1 iff integral, (d) ultrametric rules for ratios |
| 1.4 | ResolutionInPositiveCharacteristicPartIV §3.1 | board design, accepted | yes | distortion; (b) finite distortion gives p-independence, (c) finite in complete fields |
| 1.4 | ResolutionInPositiveCharacteristicPartIV §3.5 | board design, accepted | yes | (a) bound, (b) uniqueness, (c) existence with a²r < 1 |
| 2.1 | DerivedDeRhamCohomology Layer 0 (intersections and the Frobenius chain) | this package's unit §0.27; Layer 0 on main ends at §0.26 | yes | clauses (1)–(3) recomputed below |
| 2.1 | DerivedDeRhamCohomology Layer 0 (p-bases of rings) | ResolutionInPositiveCharacteristicPartII design, accepted | yes | clause (f): finite extensions keep the p-rank |
| 2.1 | DefectOfValuedFields §1.1 | main | yes | fundamental inequality: residue extension of a finite extension is finite |
| 2.1 | DefectOfValuedFields §4.1 | main | yes | last bullet: finite extensions of complete fields are complete |
| 2.1 | ResolutionInPositiveCharacteristicPartIV §6.3 | board design, accepted | yes | diagonal data; (a) countable intersections, (b) spherical completeness, (c) balls meeting a chain |
| 2.1 | ResolutionInPositiveCharacteristicPartIV §7.1 | board design, accepted | yes | defect fields, coordinate bases, full residue rank; (b) orthonormal p-basis of length |X| |
| 2.4 | ResolutionInPositiveCharacteristicPartIV §3.1 | board design, accepted | yes | distortion; (b) finite distortion gives p-independence, (c) finite in complete fields |
| 2.4 | ResolutionInPositiveCharacteristicPartIV §6.3 | board design, accepted | yes | diagonal data; (a) countable intersections, (b) spherical completeness, (c) balls meeting a chain |
| 2.5 | ResolutionInPositiveCharacteristicPartIV §1.2 | board design, accepted | yes | frame norm; (b) isometric maps keep it, (c) norm ≤ 1 iff integral, (d) ultrametric rules for ratios |
| 2.5 | ResolutionInPositiveCharacteristicPartIV §7.1 | board design, accepted | yes | defect fields, coordinate bases, full residue rank; (b) orthonormal p-basis of length |X| |
| 2.7 | ResolutionInPositiveCharacteristicPartIV §6.3 | board design, accepted | yes | diagonal data; (a) countable intersections, (b) spherical completeness, (c) balls meeting a chain |
| 3.1 | ResolutionInPositiveCharacteristicPartIV §1.2 | board design, accepted | yes | frame norm; (b) isometric maps keep it, (c) norm ≤ 1 iff integral, (d) ultrametric rules for ratios |
| 3.2 | ResolutionInPositiveCharacteristicPartIV §2.1 | board design, accepted | yes | bounded series, Tate series, reduction |
| 3.2 | ResolutionInPositiveCharacteristicPartIV §2.2 | board design, accepted | yes | motions; distance < 1 gives trivial reduction |
| 3.2 | ResolutionInPositiveCharacteristicPartIV §7.1 | board design, accepted | yes | defect fields, coordinate bases, full residue rank; (b) orthonormal p-basis of length |X| |
| 3.2 | AdditivePolynomialsAndWoundUnipotentGroups §2.3 | main | yes | finite Galois-stable 𝔽_q-subspaces ↔ additive polynomials with constant term 1 |
| 3.3 | ResolutionInPositiveCharacteristicPartIV §5.1 | board design, accepted | yes | frame actions; (a) the degree N |
| 3.3 | ResolutionInPositiveCharacteristicPartIV §8.3 | board design, accepted | yes | Cartier data; (i) covering finite subsets of k[t], (ii) integral coordinates |
| 3.3 | ResolutionInPositiveCharacteristicPartVI §7.1 | board design, accepted | yes | J(p,n,k,m) = m·n·n·(p^m)^ρ and Λ(p,U,k,d) = p^J(p,n,k,N(d+1)) |
| 3.3 | ResolutionInPositiveCharacteristicPartVI §10.4 | board design, accepted | yes | (b) distance < 1 and a Tate substitution, (c) deg c_B ≤ Λ(p,U,κ_D,d) |
| 4.1 | DerivedDeRhamCohomology Layer 0 (intersections and the Frobenius chain) | this package's unit §0.27; Layer 0 on main ends at §0.26 | yes | clauses (1)–(3) recomputed below |
| 4.2 | ResolutionInPositiveCharacteristicPartIV §3.1 | board design, accepted | yes | distortion; (b) finite distortion gives p-independence, (c) finite in complete fields |
| 4.3 | ResolutionInPositiveCharacteristicPartIV §2.1 | board design, accepted | yes | bounded series, Tate series, reduction |
| 4.3 | ResolutionInPositiveCharacteristicPartIV §3.1 | board design, accepted | yes | distortion; (b) finite distortion gives p-independence, (c) finite in complete fields |
| 4.3 | ResolutionInPositiveCharacteristicPartIV §6.3 | board design, accepted | yes | diagonal data; (a) countable intersections, (b) spherical completeness, (c) balls meeting a chain |
| 4.4 | DefectOfValuedFields §1.1 | main | yes | fundamental inequality: residue extension of a finite extension is finite |
| 4.4 | DerivedDeRhamCohomology Layer 0 (p-bases of rings) | ResolutionInPositiveCharacteristicPartII design, accepted | yes | clause (f) equal p-rank in finite extensions |
| 4.4 | ResolutionInPositiveCharacteristicPartIV §3.2 | board design, accepted | yes | (b) spherically complete with all radii: residue p-basis lifts to an orthonormal p-basis, equal p-ranks |
| 4.4 | ResolutionInPositiveCharacteristicPartIV §5.4 | board design, accepted | yes | (a) wound reduction under change of field |
| 4.4 | ResolutionInPositiveCharacteristicPartIV §7.1 | board design, accepted | yes | defect fields, coordinate bases, full residue rank; (b) orthonormal p-basis of length |X| |
| 4.4 | ResolutionInPositiveCharacteristicPartIV §8.3 | board design, accepted | yes | Cartier data; (i) covering finite subsets of k[t], (ii) integral coordinates |
| 4.4 | ResolutionInPositiveCharacteristicPartVI §5.4 | board design, accepted | yes | (a) algebraic frames over a subfield, (b) over an algebraically closed ambient field |
| 4.4 | ResolutionInPositiveCharacteristicPartVI §10.3 | board design, accepted | yes | data of Cartier data have wound reduction |
| 5.1 | DerivedDeRhamCohomology Layer 0 (p-bases of rings) | ResolutionInPositiveCharacteristicPartII design, accepted | yes | clause (d) lifts into power series prescribed on a p-basis |
| 5.1 | ResolutionInPositiveCharacteristicPartIV §2.2 | board design, accepted | yes | motions; distance < 1 gives trivial reduction |
| 5.1 | ResolutionInPositiveCharacteristicPartIV §3.6 | board design, accepted | yes | (b) largest contractive radius; boundary rescaling not both Tate and close |
| 5.1 | ResolutionInPositiveCharacteristicPartIV §8.3 | board design, accepted | yes | Cartier data; (i) covering finite subsets of k[t], (ii) integral coordinates |
| 5.1 | ResolutionInPositiveCharacteristicPartVI §8.4 | board design, accepted | yes | factorisation of a transported frame |
| 5.1 | ResolutionInPositiveCharacteristicPartVI §10.3 | board design, accepted | yes | data of Cartier data have wound reduction |
| 5.1 | ResolutionInPositiveCharacteristicPartVI §10.4 | board design, accepted | yes | (b) distance < 1 and a Tate substitution, (c) deg c_B ≤ Λ(p,U,κ_D,d) |
| 5.2 | ResolutionInPositiveCharacteristicPartIV §3.1 | board design, accepted | yes | distortion; (b) finite distortion gives p-independence, (c) finite in complete fields |
| 5.2 | ResolutionInPositiveCharacteristicPartIV §3.2 | board design, accepted | yes | (b) spherically complete with all radii: residue p-basis lifts to an orthonormal p-basis, equal p-ranks |
| 5.2 | ResolutionInPositiveCharacteristicPartIV §5.5 | board design, accepted | yes | the norm gap Δ > 1 |
| 5.2 | ResolutionInPositiveCharacteristicPartIV §6.3 | board design, accepted | yes | diagonal data; (a) countable intersections, (b) spherical completeness, (c) balls meeting a chain |
| 5.2 | ResolutionInPositiveCharacteristicPartIV §8.3 | board design, accepted | yes | Cartier data; (i) covering finite subsets of k[t], (ii) integral coordinates |
| 5.2 | ResolutionInPositiveCharacteristicPartVI §4.3 | board design, accepted | yes | no strictly decreasing chain under a frame gap; hypotheses matched in step 5 of 5.2 |
| 5.2 | ResolutionInPositiveCharacteristicPartVI §10.3 | board design, accepted | yes | data of Cartier data have wound reduction |
| 5.3 | ResolutionInPositiveCharacteristicPartIV §3.2 | board design, accepted | yes | (b) spherically complete with all radii: residue p-basis lifts to an orthonormal p-basis, equal p-ranks |
| 5.3 | ResolutionInPositiveCharacteristicPartIV §3.5 | board design, accepted | yes | (a) bound, (b) uniqueness, (c) existence with a²r < 1 |
| 5.3 | ResolutionInPositiveCharacteristicPartIV §6.3 | board design, accepted | yes | diagonal data; (a) countable intersections, (b) spherical completeness, (c) balls meeting a chain |
| 5.3 | ResolutionInPositiveCharacteristicPartIV §7.1 | board design, accepted | yes | defect fields, coordinate bases, full residue rank; (b) orthonormal p-basis of length |X| |
| 5.4 | ResolutionInPositiveCharacteristicPartIV §3.2 | board design, accepted | yes | (b) spherically complete with all radii: residue p-basis lifts to an orthonormal p-basis, equal p-ranks |
| 5.4 | ResolutionInPositiveCharacteristicPartIV §3.3 | board design, accepted | yes | p-bases of distortion ≤ a for every a > 1, members in any dense subset |
| 5.4 | ResolutionInPositiveCharacteristicPartIV §3.5 | board design, accepted | yes | (a) bound, (b) uniqueness, (c) existence with a²r < 1 |
| 5.4 | ResolutionInPositiveCharacteristicPartIV §6.2 | board design, accepted | yes | metric ultrapowers; (c) distortion kept, (d) p-bases kept |
| 5.4 | ResolutionInPositiveCharacteristicPartIV §7.1 | board design, accepted | yes | defect fields, coordinate bases, full residue rank; (b) orthonormal p-basis of length |X| |
| 5.4 | ResolutionInPositiveCharacteristicPartIV §9.1 | board design, accepted | yes | the named statement DE_p, same words as 5.4 |
| 6.1 | ResolutionInPositiveCharacteristicPartIV §3.4 | board design, accepted | yes | (b) residue p-basis lifts into the ring generated by k and s |
| 6.1 | ResolutionInPositiveCharacteristicPartIV §6.1 | board design, accepted | yes | potent arcs, potent extensions (the definition the Lean file restates) |
| 6.1 | ResolutionInPositiveCharacteristicPartIV §6.4 | board design, accepted | yes | ambient Z, E ⊆ Ω with a diagonal datum, for complete nontrivially normed ultrametric F |
| 6.1 | ResolutionInPositiveCharacteristicPartIV §7.1 | board design, accepted | yes | defect fields, coordinate bases, full residue rank; (b) orthonormal p-basis of length |X| |
| 6.1 | ResolutionInPositiveCharacteristicPartIV §9.2 | board design, accepted | yes | the named statement PA_p, same words as 6.1 |
| 6.2 | MetricUltraproductsOfNormedRings §§2.4, 2.5, 3.1, 3.4, 5.5 and 6.4 | head of its open pull request | yes | §§2.4, 2.5, 3.1, 3.4, 5.5: diagonal, norm properties, limits, fields, completeness; §6.4 |
| 6.2 | LocalFieldsRamificationPartII Layer 5 (graded rings of valuations) | ResolutionInPositiveCharacteristicPartII design, accepted | yes | clause (b): Gauss valuations on monoid algebras |
| 6.3 | ResolutionInPositiveCharacteristicPartIII §1.2 | board design, head a61f953, under review | yes | graded ring, Abhyankar; (a) without transcendence defect, (c) trivial valuation |
| 6.3 | ResolutionInPositiveCharacteristicPartIV §3.1 | board design, accepted | yes | distortion; (b) finite distortion gives p-independence, (c) finite in complete fields |
| 6.3 | ResolutionInPositiveCharacteristicPartIV §6.1 | board design, accepted | yes | potent arcs, potent extensions (the definition the Lean file restates) |
| 6.3 | MetricUltraproductsOfNormedRings §6.4 | head of its open pull request | yes | §6.4: specialisation of polynomial norms, (a) for subfields of an ultrapower containing the diagonal |
| 6.3 | DerivedDeRhamCohomology Layer 0 (p-bases of rings) | ResolutionInPositiveCharacteristicPartII design, accepted | yes | clause (a) algebraic independence over perfect subfields, (f) separating transcendence bases |
| 6.3 | DefectOfValuedFields Layer 4 (Krasner, closed-subfield form) | this package's unit §4.3; Layer 4 on main ends at §4.1 | yes | Newton route recomputed below |
| 6.4 | ResolutionInPositiveCharacteristicPartIII §1.2 | board design, head a61f953, under review | yes | graded ring, Abhyankar; (a) without transcendence defect, (c) trivial valuation |
| 6.4 | ResolutionInPositiveCharacteristicPartIV §3.3 | board design, accepted | yes | p-bases of distortion ≤ a for every a > 1, members in any dense subset |
| 6.4 | ResolutionInPositiveCharacteristicPartIV §6.1 | board design, accepted | yes | potent arcs, potent extensions (the definition the Lean file restates) |
| 6.4 | DefectOfValuedFields Layer 2 (valuation p-bases) | ResolutionInPositiveCharacteristicPartII design, accepted | yes | clause (a) in 6.4; (b), (d) in 7.2 |
| 6.4 | DerivedDeRhamCohomology Layer 0 (p-bases of rings) | ResolutionInPositiveCharacteristicPartII design, accepted | yes | clause (a) |
| 7.1 | ResolutionInPositiveCharacteristicPartIII §1.1 | board design, head a61f953, under review | yes | log valuations, values, triviality on k |
| 7.1 | ResolutionInPositiveCharacteristicPartIV §3.1 | board design, accepted | yes | distortion; (b) finite distortion gives p-independence, (c) finite in complete fields |
| 7.1 | ResolutionInPositiveCharacteristicPartIV §3.5 | board design, accepted | yes | (a) bound, (b) uniqueness, (c) existence with a²r < 1 |
| 7.1 | ResolutionInPositiveCharacteristicPartIV §6.1 | board design, accepted | yes | potent arcs, potent extensions (the definition the Lean file restates) |
| 7.1 | MetricUltraproductsOfNormedRings §6.4 | head of its open pull request | yes | §6.4: specialisation of polynomial norms, (a) for subfields of an ultrapower containing the diagonal |
| 7.1 | DerivedDeRhamCohomology Layer 0 (p-bases of rings) | ResolutionInPositiveCharacteristicPartII design, accepted | yes | clause (d) |
| 7.2 | ResolutionInPositiveCharacteristicPartIII §1.1 | board design, head a61f953, under review | yes | log valuations, values, triviality on k |
| 7.2 | ResolutionInPositiveCharacteristicPartIII §1.2 | board design, head a61f953, under review | yes | graded ring, Abhyankar; (a) without transcendence defect, (c) trivial valuation |
| 7.2 | ResolutionInPositiveCharacteristicPartIII §1.4 | board design, head a61f953, under review | yes | scales α_R, β_R; (d) α_R(x) ≤ α_R(y) iff x ≤ y + mR |
| 7.2 | ResolutionInPositiveCharacteristicPartIII §2.1 | board design, head a61f953, under review | yes | Cartier coefficients, orthogonal p-monomials |
| 7.2 | ResolutionInPositiveCharacteristicPartIII §2.3 | board design, head a61f953, under review | yes | Abhyankar iff an orthogonal finite p-basis exists |
| 7.2 | ResolutionInPositiveCharacteristicPartIII §3.1 | board design, head a61f953, under review | yes | formal motions, contraction; (b) contraction at smaller costs |
| 7.2 | ResolutionInPositiveCharacteristicPartIII §3.3 | board design, head a61f953, under review | yes | (ii) shifts contract, (iii) volume bound N·b |
| 7.2 | DefectOfValuedFields §8.1 | main | yes | without transcendence defect: finitely generated value group and residue field |
| 7.2 | DefectOfValuedFields Layer 2 (valuation p-bases) | ResolutionInPositiveCharacteristicPartII design, accepted | yes | clause (a) in 6.4; (b), (d) in 7.2 |
| 7.2 | LocalFieldsRamificationPartII §5.1 | main | yes | composed valuations (comparison) |
| 7.2 | DerivedDeRhamCohomology Layer 0 (p-bases of rings) | ResolutionInPositiveCharacteristicPartII design, accepted | yes | clause (d) |
| 7.3 | ResolutionInPositiveCharacteristicPartIII §1.4 | board design, head a61f953, under review | yes | scales α_R, β_R; (d) α_R(x) ≤ α_R(y) iff x ≤ y + mR |
| 7.3 | ResolutionInPositiveCharacteristicPartIII §2.4 | board design, head a61f953, under review | yes | (ii) loss N(p−1)·b from a volume bound b |
| 7.3 | ResolutionInPositiveCharacteristicPartIII §3.1 | board design, head a61f953, under review | yes | formal motions, contraction; (b) contraction at smaller costs |
| 7.3 | ResolutionInPositiveCharacteristicPartIII §3.2 | board design, head a61f953, under review | yes | shifts along a p-basis; names the rescaling declaration |
| 7.3 | ResolutionInPositiveCharacteristicPartIII §3.3 | board design, head a61f953, under review | yes | (ii) shifts contract, (iii) volume bound N·b |
| 7.3 | ResolutionInPositiveCharacteristicPartIII §4.1 | board design, head a61f953, under review | yes | capped motions; (o) costs commute with φ, (i) finite tests, (ii) shift caps |
| 7.3 | ResolutionInPositiveCharacteristicPartIII §4.2 | board design, head a61f953, under review | yes | the named statement (AC)_k, same words as 7.3 |
| 8.1 | ResolutionInPositiveCharacteristicPartIII §4.2 | board design, head a61f953, under review | yes | the named statement (AC)_k, same words as 7.3 |
| 8.1 | ResolutionInPositiveCharacteristicPartIV §9.1 | board design, accepted | yes | the named statement DE_p, same words as 5.4 |
| 8.1 | ResolutionInPositiveCharacteristicPartIV §9.2 | board design, accepted | yes | the named statement PA_p, same words as 6.1 |

Citations in prose resolved as well: ResolutionInPositiveCharacteristicPartII §§6.2, 8.3, 9.1, 9.2 (accepted board design), ResolutionInPositiveCharacteristicPartV §7.4 and ResolutionInPositiveCharacteristic §§2.3, 4.2, 7.2 (heads of their open pull requests), PadicDifferentialEquationsAndRigidCohomology §RD.0.51 and DefectOfValuedFields §2.5 (main), DivisorClassesOnSurfacesOverFiniteFields (head of its open pull request; it names (R) of ResolutionInPositiveCharacteristic §2.3 as the input of its second goal). The titles *p-bases of rings*, *valuation p-bases* and *graded rings of valuations*, and the clauses (a), (d), (f); (a), (b), (d); (b) cited from them, are in Part II's design as cited.

**Supplier units.** *§0.27* (DerivedDeRhamCohomology Layer 0): heading at the level of §0.26, the layer's last unit on main; statement, route and `*Needs:*` in that roadmap's form, Checks named as its Checks are; no record line, no source line, the derivation visible in the route; clauses (1)–(3) recomputed (table). *§4.3* (DefectOfValuedFields Layer 4): heading as §4.1; the Newton route recomputed; the comparison with §4.1 and with Mathlib's `IsKrasner` checked against both texts; C03 on its id. Neither statement is on main, at an open head or at the pins (searched "closed subfield" with Krasner, "p-basis of the/their intersection", "Frobenius chain", "largest/maximal perfect subfield": the hits are other statements). *2.7* stands in this roadmap with the sentence saying that it belongs with Layer 6 of ResolutionInPositiveCharacteristicPartIV, a design; `additions.json` records it so.

**Duplication and ownership.** No match on main or at any open head for "potent arc" or `IsPotentArc`; "marked embedding", "reflects closeness", "Gauss cylinder", "Frobenius tower" occur only for other objects (so the two renamings in the Conventions are justified: "Frobenius tower" in PerfectoidSpaces and four others, "Gauss cylinder" in ProbabilisticAndMetricNumberTheory). `IsPotentArc` restates ResolutionInPositiveCharacteristicPartIV §6.1 clause for clause, and Scope says the definition is that roadmap's. Part III's design also plans a section on graded rings of valuations for LocalFieldsRamificationPartII Layer 5, the layer where Part II's accepted design adds *graded rings of valuations*; that is between those two designs, and this README cites Part II's.

Overlap check: read ResolutionInPositiveCharacteristicPartV, MetricUltraproductsOfNormedRings, DefectOfValuedFields, LocalUniformization; nothing shared (the distortion of a finite p-basis is MetricUltraproductsOfNormedRings §6.5, used through Part IV; Cartier frames of an algebra are Part V's and are not the Cartier data used here; Krasner over a henselian field is DefectOfValuedFields §4.1, to which the unit of C03 is added; the third list is empty).

Downstream use: PA_p (6.1), 6 clauses: complete ultrametric normed field of characteristic `p` → Mathlib `NormedField`, `IsUltrametricDist`, `CompleteSpace`, `CharP`; perfect subfield with all radii → Mathlib `Subfield`, `PerfectRing` and the explicit hypothesis; p-basis → `TauCeti.IsPBasis`; density of `k(x)` → Mathlib `Subfield.closure`, `Dense`; no `n` p-independent residues → `IsLocalRing.ResidueField` of `Subring.unitClosedBall`, `TauCeti.IsPIndependent`; potent arc of radius 1 → `IsPotentArc` of the Lean file. Written and elaborated; the one thing the prose hides is the characteristic of the residue field, a binder, which 6.1 says.

Downstream use: `(AC)_k` (7.3), 7 clauses: perfect `k` → Mathlib; `A` finitely generated with fraction field `K`, `M` finite → Mathlib; log valuation `K → 𝕍` trivial on `k` → ResolutionInPositiveCharacteristicPartIII §1.1; capped motions for `M`, their costs → its §4.1; contraction at a cost → its §3.1; `α_R`, `β_R` → its §1.4; Abhyankar → its §1.2. Every clause has a provider at the head read (C01); none is at the pins, as the docstring says.

Downstream use: DE_p (5.4), 3 clauses: complete, algebraically closed, ultrametric `Z` of characteristic `p` → Mathlib; defect field of p-degree `n` → ResolutionInPositiveCharacteristicPartIV §7.1, with potent arcs §6.1, metric ultrapowers §6.2 (MetricUltraproductsOfNormedRings Layer 3) and diagonal data §6.3; "there is none" → 5.4.

**Dependency check.**

    depcheck: 138 roadmaps, 687 edges, 0 problem(s)

No UPWARD, CYCLE or `moved:` line. Parts II and III are not in the merge order of this checkout, so the check says nothing about them (C01).

**Section check.**

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: MetricUltraproductsOfNormedRings (#7675 at bab5dad)
    sections: 0 finding(s) against 71efb70ac32a (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

**Completeness and form.** 30 sections in 8 layers, each with a `*Needs:*` line, a status and a locator by file and declaration; every layer ends with Examples and Dependencies; the Dependencies paragraphs repeat the `*Needs:*` lines. The layers are the roadmap's own: the filed text has four, the source is a library of files, and the order 1 → 2 → 3, 4 → 5 → 6 → 7 is forced by the `*Needs:*` lines (5.2 needs 2.5–2.7 and 3.3; 5.3 needs 4.1–4.4; 6.1 needs 5.4; 6.4 needs 6.1–6.3; 7.2 needs 6.4). No LaTeX delimiters, no machine path, no pull-request number and no process narrative in the README, the Lean file, the units or the manifest. `metadata.toml`: `math.AG`, `core = true`. The Summary opens with the end goals and the chain to them, as the filed "Why it matters" gives them.

Filed text: 19 numbered sections of board issue 40831 compared, with its preamble and its two additions; departures: none. Sections 1–19 are carried in 1.1–8.1 with their statuses ((a)(i), (ii) of filed §1 as the citation of ResolutionInPositiveCharacteristicPartIV §3.5(b), (c)); the citations of Parts II–VI and of MetricUltraproductsOfNormedRings follow those texts to the numbering they have now. The filed Krasner statement asks a nontrivially normed field; the unit also admits the trivial absolute value, where the statement is immediate (its second Check); the filed statement is the unit's nontrivial case and I do not count this as a departure. "Frobenius tower" and "Gauss cylinder" are renamed, with the reason given in the Conventions.

## Not verifiable

- The truth of the T2 statements beyond their agreement with OAI26lib: the library was read as text and nothing in it was built here, as the README itself says. No instance satisfying every hypothesis of 6.1 was constructed in this review; the degenerate instances of the table all fail a hypothesis.
- Declarations of OAI26lib behind the unsampled sections (1.2, 2.3–2.5, 2.7, 3.2, 4.1, 4.3, 4.4, 5.3, 6.3 apart from the three named above, 7.2, 8.1(d)) were not opened; their statements were checked for consistency with the sampled ones and by the instances of the table.
- ResolutionInPositiveCharacteristicPartIII was read at one head of a design under review (C01).
- The repository's LICENSE file was not opened (see the last section).
- Automatic checks set aside as false positives: the four citation leads "no roadmap of that name" for Parts II, III, IV and VI (they are board designs, read there); the overlap lead that only an open revision defines DerivedDeRhamCohomology §0.27 (this package's own unit defines the §0.27 it cites; the collision is C02).

## Source issues

- none

## For the human reviewers

- **Licence.** `sources.toml` records OAI26lib with `licence_class = "author-page"` on a recorded human resolution; the README's References say Apache-2.0. The filed text (board issue 40831) reports the licence's copyright placeholder unfilled and no copyright line in the Lean files.
- **Reuse.** `IsPotentArc` and `exists_isPotentArc_of_residue_rank_lt` of `Suggested.lean` state what `IsPotentArc` and `exists_potent_arc_of_residue_rank_lt` state in openai/math, `lean/OAI/AlgebraicGeometry/Resolution/Arcs/RationalPotency.lean`; binder order and docstrings differ.
- **Not tested.** OAI26lib, the only source, has no table of contents; the arrangement was compared with its folder layout only.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "134233a0459ab28bc0fb114f704c78abbd7ca8e9", "job": "REV-PKG-ResolutionInPositiveCharacteristicPartVII", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x68"} -->
