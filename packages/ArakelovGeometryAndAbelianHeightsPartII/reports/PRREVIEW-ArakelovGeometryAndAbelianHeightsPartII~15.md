# Review of ArakelovGeometryAndAbelianHeightsPartII (pull request #6706 at f51d636)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 34 changed lines since `2eed295`. I checked the new §0.3a (Moriwaki's inequality) and its rewritten route step by step, its locators in moriwaki-2009, every supplier section and Tau Ceti declaration it cites, the three new or extended supplier contracts, the dependency check and the elaboration. The previous finding is repaired: the lattice-point bound is now derived from Tau Ceti's Minkowski second theorem, and the d = 2 clause is reduced to the fibre-nef case on a regular model through sections that exist on `main`, with no arithmetic Riemann–Roch input. No finding remains. There are three small corrections (the description, two inherited "must provide" contracts in untouched text, the same section in the parent pull request) and two format notes, none blocking. Nothing is left for a human to decide.

## C01 — The description names neither the two suppliers this roadmap gains nor the rewritten route of §0.3a among the repairs the parent pull request lacks

The description says only "One section each in ArakelovGeometryAndAbelianHeightsPartII (Moriwaki's inequality for bundles nef on the fibres)", and its list of "repairs that #3027 does not have" has no entry for this roadmap. At this head the folder also:

- adds AlgebraicModuliForArithmeticGeometryPartII (§§1.7 (ii), 3.8 (i), 4.6) and StableReduction (§4.4) as suppliers, with contracts of their own, and extends the SchemeAndStackFoundations and Tau Ceti contracts (§§0.20–0.21; the two `ZLattice` declarations);
- rewords the JacobianChallenge and StableReductionPartII contracts into lists of the sections consumed;
- differs from the parent's §0.3a: the route here derives the lattice-point bound from Minkowski's second theorem and proves the d = 2 clause on a regular model, where the parent's *Needs:* line still cites moriwaki-2009 for those inputs.

Text that would be right, in the list of roadmaps: "One section in ArakelovGeometryAndAbelianHeightsPartII (§0.3a, Moriwaki's inequality for bundles nef on the fibres), with AlgebraicModuliForArithmeticGeometryPartII §§1.7, 3.8, 4.6 and StableReduction §4.4 as new suppliers; its contracts with JacobianChallenge and StableReductionPartII now name the sections they consume". And in the list of repairs: "ArakelovGeometryAndAbelianHeightsPartII §0.3a: the route proves the lattice-point bound from Tau Ceti's Minkowski second theorem and the d = 2 clause on a regular model (SchemeAndStackFoundations §§0.20–0.21, StableReduction §4.4, AlgebraicModuliForArithmeticGeometryPartII §4.6)".

## C02 — Untouched text: two supplier contracts inherited from `main` still ask SchemeAndStackFoundations and ComplexComparisonPartII for statements they do not make

In Exact supplier contracts, lines 2131 and 2147. SchemeAndStackFoundations states Seidenberg's theorem on geometrically normal hyperplane sections nowhere (the name does not occur in its README on `main`), and ComplexComparisonPartII, on `main` and with the C5.4a–C5.4j this pull request adds, has no Bedford–Taylor products for locally bounded plurisubharmonic potentials on singular projective varieties. The change does not touch or rely on either. For a separate pull request: state each in its supplier as a new section at the end of SchemeAndStackFoundations Layer 4 and of ComplexComparisonPartII Layer C5, and cite it; or state it here if it is special to this roadmap.

## C03 — The parent pull request #3027 adds §0.3a to this roadmap too, with the earlier route

Both pull requests add a section 0.3a under the same title, and the two heads conflict in this README. The description gives the order (the parent drops these files once this part is on `main` and `main` is merged there), so nothing changes here; the parent then takes this head's text of §0.3a, since its own still names route inputs by source locator only. Were the parent to merge first instead, the second to merge renumbers its addition and its citations.

## N01 — The new Tau Ceti contract paragraph (line 2083) gives line numbers after the two file names

`MinkowskiSecond.lean:638` and `SuccessiveMinima.lean:402` are right at the pin and move with the next commit; the declaration name and the file suffice. The neighbouring paragraphs on `main` do the same and are not part of this change.

## N02 — In the d = 2 route (line 128) the vertical adjustment is taken among ℚ-divisors before its rationality is proved

"the vertical ℚ-divisors V ≤ 0 with … form a nonempty set, bounded above by 0 and closed under componentwise maximum … Its largest element V … so V is rational". The largest element exists among ℝ-divisors (a closed polyhedron on the finitely many reducible fibres), and the negative definite system then shows it rational. Writing "vertical ℝ-divisors" in the first sentence makes the order of the argument right.

## Previous findings

- R01 (route inputs of §0.3a unowned): repaired. "the bound follows from Minkowski's second theorem (Tau Ceti `ZLattice.prod_successiveMin_mul_measure_le_two_pow_mul_covolume`)"; the birational invariance is proved in the route by the conductor argument; the d = 2 clause no longer uses arithmetic Riemann–Roch, analytic torsion or Gromov's inequality but "is reduced to the case above on a regular model", with SchemeAndStackFoundations §§0.20–0.21, StableReduction §4.4 and AlgebraicModuliForArithmeticGeometryPartII §4.6, all on `main` and all stating what is used. The *Needs:* line lists each.
- C01 (description): not repaired; C01 above, extended by the StableReduction supplier and the route.
- C02 (two inherited contracts): unchanged, untouched text; C02 above.
- N01 ("flat over an open subscheme of Spec ℤ"): repaired; line 124 now reads "a closure in X flat over Spec ℤ".
- The question on regularity of the generic resolution no longer arises: the route uses a regular model and no arithmetic Riemann–Roch theorem.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §0.3a, vol^(L̄) ≥ L̄^d, d = 1 | Spec ℤ, (O, e⁻ᶜ), c = 1, 0, −1 | ĥ⁰(m) = log(2⌊e^(mc)⌋+1): vol^ = 1, 0, 0 against degree 1, 0, −1 | holds; equality iff c ≥ 0, as the Check says | none |
| Lattice-point bound ĥ⁰ ≥ χ̂ − r·log(2r) | M = ℤ, B = [−t, t], t = 0.3, 2.5; M = ℤ², sup ball t = 1 | log 1 = 0 ≥ log 0.3 = −1.20; log 5 = 1.61 ≥ log 2.5 = 0.92; log 9 = 2.20 ≥ log 4 − 2 log 4 = −1.39 | holds | none |
| Its derivation from Minkowski II | counting step 2⌊x⌋+1 ≥ max(1, x) at x = 0.9, 1, 1.99; norm of Σaᵢvᵢ | 1 ≥ 1, 3 ≥ 1, 3 ≥ 1.99; ‖Σaᵢvᵢ‖ ≤ Σ(1/(rλᵢ))λᵢ = 1; ∏1/(rλᵢ) ≥ r⁻ʳ·vol B/(2ʳ covol) | (2r)⁻ʳ·vol B/covol, as written; torsion adds log #M_tor on both sides | none |
| Error term o(n^d) | r = h⁰(X_ℚ, nM) = O(n^(d−1)) | r·log(2r) = O(n^(d−1) log n) | o(n^d) | none |
| L + εA ample (general case) | ε = a/b; fibres over p and over ℚ | bL + aA nef plus ample on each geometric fibre, ample by §1.7 (ii); open by §3.8 (i) around every point of affine Noetherian Spec ℤ | correct | none |
| Hypothesis from closed fibres | integral curve C ⊂ X_ℚ, closure C̄ | C̄ integral, dominant, so flat over Spec ℤ; deg L on C = deg on C̄_p ≥ 0 | correct | none |
| Birational invariance, conductor step | O(−D) ⊂ 𝔠, j ≥ 1 | O(−D)ʲ·ν_*O_X̃ ⊂ O(−D)ʲ⁻¹·𝔠 ⊂ O_X; ‖s·1_Dʲ‖ ≤ ‖s‖; k²·vol^(L̄) ≥ k²·vol^(μ^*L̄ − k⁻¹μ^*D̄) | correct; k → ∞ by §0.3 (3) | none |
| Vertical adjustment, d = 2 | Y = P¹_ℤ blown up at a point over p, fibre E + F′ (E² = F′² = −1, E·F′ = 1), L = O(−E), trivial metric | L·E = 1, L·F′ = −1; constraints give a − b = 1, a, b ≤ 0: V = −F′; (L+V)·F′ = 0; L̄² = −log p, V̄² = −log p, (L̄+V̄)² = 0 | vol^ = 0 ≥ 0 ≥ −log p; identity L̄² − V̄² confirmed | none |
| Componentwise maximum | W = max(V, V′), coefficient of C from V | (W − V) effective without C, so (L+W)·C ≥ (L+V)·C ≥ 0 | closed under max | none |
| Support of the largest V | V with full support on a fibre F | V + cF ≤ 0 for small c > 0, same degrees: larger; so support is proper, form negative definite there (§4.6) | V unique and rational | N02 |
| Stein factorization | H⁰(Y, O_Y) for Y normal, projective, flat over ℤ | finite normal domain over ℤ: a ring of integers; f proper flat, f_*O_Y = O | §4.6 applies | none |
| Tau Ceti contract, Minkowski II | declaration at the pin | `ENNReal.ofReal (∏ i, successiveMin L K i) * μ K ≤ 2 ^ finrank ℝ E * ENNReal.ofReal (ZLattice.covolume L μ)`, K symmetric convex body | matches line 2083; no interior hypothesis needed there | none |
| Tau Ceti contract, minima attained | declaration at the pin | hypothesis `0 ∈ interior K`; ℝ-linearly independent `a i ∈ L` with `gauge K (a i) = successiveMin L K i`; not a ℤ-basis | matches; route needs independence only | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.3a | HeightsRationalPointsAndObstructions §5.17a | yes, main | yes: arithmetic intersection of hermitian line bundles, projection formula, degree Σ length·log N𝔭 on vertical cycles | none |
| §0.3a | HeightsRationalPointsAndObstructions §5.17d | yes, main | yes: χ̂(H⁰(Lⁿ)) asymptotic for ample L with semipositive metric, sup norms, singular X allowed | its d+1 is the absolute dimension d here |
| §0.3a | AlgebraicModuliForArithmeticGeometryPartII §1.7 (ii) | yes, main and head | yes: "If H is ample and L is nef, then L ⊗ H is ample", proper over a field | none |
| §0.3a | AlgebraicModuliForArithmeticGeometryPartII §3.8 (i) | yes | yes: fibrewise ample at y gives ample over a neighbourhood, Noetherian base | none |
| §0.3a | AlgebraicModuliForArithmeticGeometryPartII §4.6 | yes | yes: S regular of dimension 2, Z regular of dimension 1, O_Z = f_*O_S; semidefinite, radical the fibre, proper subsets negative definite | none |
| §0.3a | SchemeAndStackFoundations §§0.20–0.21 | yes, main | yes: ℤ Nagata, finite normalization; ℤ excellent, regular locus of finite-type algebras open | none |
| §0.3a | StableReduction §4.4 | yes, main | yes: normal proper model of a smooth curve over a discrete valuation ring, regular after finitely many normalized blow-ups in closed points; no geometric connectedness asked | none |
| Layer 0 Dependencies | the same sections of the four roadmaps | yes | yes | none |
| Contract, AlgebraicModuliForArithmeticGeometryPartII | §§1.7 (ii), 3.8 (i), 4.6 | yes | yes | none |
| Contract, StableReduction | §4.4 | yes | yes | none |
| Contract, SchemeAndStackFoundations | §§0.20–0.21 | yes | yes | none |
| Contract, JacobianChallenge | §E.1 | yes, main | yes (read at the previous head; text unchanged since) | none |
| Contract, StableReductionPartII | Layers 4–6, sections listed | yes, main | yes (read at the previous head; text unchanged since) | none |

- Source locators checked against the text: 6, all in moriwaki-2009 and all on the printed pages given: Example 6.1 and Theorem 6.2 (p. 40, moriwaki-2009 lines 2393, 2413), Corollary 6.3 (p. 41, line 2461), Corollary 6.4 (p. 42, line 2467), Proposition 2.1 (1) (p. 13, line 707, constant log 6), Theorem 4.2 (p. 27, line 1614).
- Library declarations opened at the pin: 3: `ZLattice.prod_successiveMin_mul_measure_le_two_pow_mul_covolume` (`TauCeti/NumberTheory/GeometryOfNumbers/MinkowskiSecond.lean`), `ZLattice.exists_linearIndependent_gauge_eq_successiveMin` (`TauCeti/Algebra/Module/ZLattice/SuccessiveMinima.lean`), `TauCeti.Model` (`TauCeti/AlgebraicGeometry/Curves/StableReduction/Model/Basic.lean`).
- Cross-roadmap citations resolved: 13 rows, 7 distinct sections newly read at this head.
- Record: 14 layers at the merge base and at the head; none removed or retitled; three headings added (0.3a and two contract subsections); no Lean declaration changed.
- Dependency check: `depcheck: 40 roadmaps, 162 edges, 0 problem(s)`; no UPWARD or CYCLE line. All four cited roadmaps are on `main`.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with no output; the file is unchanged and declares nothing by name.
- Automatic checks: all passed; the two inherited contracts they list are C02. Nothing changes outside the pull request's own roadmap folders.
- Seeded sample: of the fifteen targets only 0.3a lies in the changed text, and it is checked in full above; 0.1 was read for the definitions 0.3a uses. Downstream-use check: not run in a review of a change. Headlines unchanged; §0.3a is not a headline.

Overlap check: read HeightsRationalPointsAndObstructionsPartII, ArakelovGeometryAndAbelianHeights and HeightsRationalPointsAndObstructions; nothing shared with the change. The parent pull request's copy of §0.3a is C03.

Source independence: changed passages only; 5 passages compared with 1 source (moriwaki-2009: the statement against Corollaries 6.3 and 6.4, the lattice bound against Proposition 2.1, the general route and the d = 2 route against the proof of Theorem 6.2, the invariance argument against the proof of Theorem 4.2); none shared beyond the forced opening "projective arithmetic variety of dimension d"; the two routes are not the source's. Largest share yuan-2026, 85 of 216 keyed citations; contents not compared, as the diff adds, removes or reorders no layer.

Research link: Layers 10–13 lead to Yuan's bigness of the admissible canonical bundle and its comparison with the Faltings height (yuan-2026), on the adelic line bundles of Yuan–Zhang (yuan-zhang-2025); §0.3a is Moriwaki's generalised Hodge index theorem (moriwaki-2009, Corollaries 6.3–6.4). Rests on the README summary and moriwaki-2009 §6.

## Not verifiable

- none

## Source issues

- **Misprint** in moriwaki-2009 at the paragraph before Proposition 2.1, p. 13: the source doubles a word and puts a stray period in the list of basis vectors of M/M_tor; it should be "a free basis of M/M_tor" with commas only; affects nothing.

## For the human reviewers

- none
