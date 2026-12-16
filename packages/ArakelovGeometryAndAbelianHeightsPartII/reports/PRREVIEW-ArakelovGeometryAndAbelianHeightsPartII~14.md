# Review of ArakelovGeometryAndAbelianHeightsPartII (pull request #6706 at bc395f8)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 24 changed lines since `2eed295`. I checked the new §0.3a (Moriwaki's inequality) against moriwaki-2009 §§2, 4 and 6 and against its supplier sections, the new AlgebraicModuliForArithmeticGeometryPartII contract, the reworded JacobianChallenge and StableReductionPartII contracts, the dependency check and the elaboration. The statements of §0.3a are correct and correctly located, and every supplier section it cites exists on `main` and says what is used. One finding (P2): the route of §0.3a needs results that no section of this roadmap, no supplier and no pinned declaration provides (the lattice-point bound, and for the d = 2 clause the arithmetic Riemann–Roch theorem with the asymptotics of analytic torsion and the birational invariance of the volume). There are two small corrections (the description leaves out the new supplier and the reworded contracts; two inherited "must provide" contracts in untouched text) and one format note, none blocking. Nothing is left for a human to decide.

## R01 (P2) — The route of §0.3a needs results that no section of this roadmap, no supplier section and no pinned declaration provides

Someone following §0.3a's route, or proving its d = 2 clause, needs theorems that the project plans nowhere. The *Needs:* line (line 132) names them only by locators in moriwaki-2009: "the lattice-point bound … a generic resolution, the arithmetic Riemann–Roch theorem with the asymptotics of analytic torsion, Gromov's inequality and the birational invariance of vol^". A citation of a source does not supply a result.

No roadmap on `main` or at an open head states any of the following:
- the arithmetic Riemann–Roch theorem or the Bismut–Vasserot asymptotics. The phrases occur only in reference lists, for example the References of ArithmeticVolumesAndIntegralFormsOnUnitaryShimuraVarieties.
- the birational invariance `vol^(μ^*L̄) = vol^(L̄)` (moriwaki-2009, Theorem 4.2, p. 27).
- a lower bound for ĥ⁰ in terms of χ̂. The lattice-point counts that GeometryOfNumbersAndQuadraticArithmetic §4.1 points to (SieveMethodsAndPrimePatterns §0.11a) are all upper bounds. Mathlib has only Minkowski's first theorem and Blichfeldt's (`MeasureTheory.exists_ne_zero_mem_lattice_of_measure_mul_two_pow_lt_measure`, in `Mathlib/MeasureTheory/Group/GeometryOfNumbers.lean`). The pinned Tau Ceti has Minkowski's second theorem (`ZLattice.prod_successiveMin_mul_measure_le_two_pow_mul_covolume`, in `TauCeti/NumberTheory/GeometryOfNumbers/MinkowskiSecond.lean`), but no count of lattice points bounded below by a volume.

Two of the inputs do have providers, but §0.3a does not cite them:
- ResolutionOfSingularitiesCharacteristicZero resolves X_ℚ by blow-ups in regular centres; blowing up the closures of those centres in X gives a generic resolution.
- HeightsRationalPointsAndObstructions §5.17c: `bergmanDensity_uniform` on the smooth Y(ℂ) gives `‖s‖²_sup ≤ (1 + o(1))·N_n·‖s‖²_L²` for a positive bundle, which is the form of Gromov's inequality the route uses.

The smallest repair is to cite those two and to state the other three with their locators, as sections of Layer 0 here or as supplier additions:
- the bound `ĥ⁰(M) ≥ χ̂(M) − log 6·rk M` for a normed finitely generated ℤ-module (moriwaki-2009, Proposition 2.1 (1)). The route needs only `ĥ⁰ ≥ χ̂ − O(r log r)`, which also follows from Tau Ceti's Minkowski second theorem with a basis adapted to the minima.
- the birational invariance of vol^ (Theorem 4.2 there).
- for a generically smooth arithmetic surface with M_ℚ ample and positive curvature, the asymptotic arithmetic Riemann–Roch formula that Claim 6.2.1 uses: `χ̂(H⁰(nM̄), L²) − log #H¹(nM) = M̄²·n²/2 + o(n²)`. Its natural home is HeightsRationalPointsAndObstructions Layer 5, beside §5.17d.

## C01 — The description does not say that this roadmap gains a supplier and that two of its supplier contracts are rewritten

The description says only "One section each in ArakelovGeometryAndAbelianHeightsPartII (Moriwaki's inequality for bundles nef on the fibres)". The head also does three things the description leaves out:
- It adds AlgebraicModuliForArithmeticGeometryPartII as a supplier (§1.7 (ii) and §3.8 (i): the contract at line 2131 and the Dependencies of Layer 0).
- It rewrites the JacobianChallenge contract (line 2161) from a request into a list of the sections it consumes (§E.1).
- It does the same for the StableReductionPartII contract (line 2167): §§4.8–6.10 of Layers 4–6.

This text would be right: "One section each in ArakelovGeometryAndAbelianHeightsPartII (§0.3a, Moriwaki's inequality for bundles nef on the fibres, with AlgebraicModuliForArithmeticGeometryPartII §§1.7 (ii) and 3.8 (i) as a new supplier; its contracts with JacobianChallenge and StableReductionPartII now name the sections they consume)".

## C02 — Untouched text: two supplier contracts inherited from `main` still ask SchemeAndStackFoundations and ComplexComparisonPartII for statements they do not make

These are in Exact supplier contracts, lines 2127 and 2143:
- SchemeAndStackFoundations has no statement of Seidenberg's theorem on geometrically normal hyperplane sections. Its §4.13 covers Serre's criterion and Bertini, but the theorem appears nowhere in that README.
- ComplexComparisonPartII has no Bedford–Taylor products for locally bounded plurisubharmonic potentials on singular projective varieties. The C5.4a–C5.4j that this pull request adds do not include them.

The repair offered for a new request applies: state each in its supplier as a new section at the end of SchemeAndStackFoundations Layer 4 and of ComplexComparisonPartII Layer C5, and cite it; or state it here if it is special to this roadmap.

## N01 — In the remark on the hypothesis of §0.3a (line 124), "flat over an open subscheme of Spec ℤ" says less than is true

The closure in X of an integral curve of X_ℚ is integral and dominates Spec ℤ, so it is flat over all of Spec ℤ. "Flat over Spec ℤ" would do.

## Previous findings

The previous review, of the same text in another pull request, raised no finding. It made one small correction and one format note:

- C01 (four contracts worded as "must provide"): partly repaired. The JacobianChallenge and StableReductionPartII paragraphs (lines 2161, 2167) are now "Consume …" contracts, and the sections they name exist on `main`. The other two are unchanged and are C02 above.
- N01: not repaired ("flat over an open subscheme of Spec ℤ" still stands at line 124), carried as N01.

## Questions for the author

- Is the generic resolution in the d = 2 route meant to be regular? As far as I know, Gillet–Soulé's arithmetic Riemann–Roch theorem is stated for regular arithmetic varieties, while a generic resolution is only smooth over ℚ. For d = 2 a regular model exists by the resolution of two-dimensional excellent schemes. I could not open Gillet–Soulé (Invent. Math. 110, 1992) to confirm its hypotheses.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §0.3a, vol^(L̄) ≥ L̄^d (d = 1) | X = Spec ℤ, L̄ = (O, e⁻ᶜ), c = 1, 0, −1 | ĥ⁰(m) = log(2⌊e^(mc)⌋+1): vol^ = 1, 0, 0 against L̄ = 1, 0, −1 | holds; equality exactly when c ≥ 0 (nef), as its Check says | none |
| §0.3a (d = 2, fibre-nef) | P¹_ℤ, O(1) with Fubini–Study metric times e^c, c = 0, 1/8, 0.3, 0.35 | L̄² = ½ − 2c; vol^ = ∫₀¹ max(H(t) − 2c, 0)dt = 0.5, 0.2647, 0.0266, 0 against 0.5, 0.25, −0.1, −0.2 | holds; strict for c > 0, where [1:0] has height −c (not nef) | none |
| §0.3a, d = 2 clause | P¹_ℤ blown up at a point over p, L = O(−E), trivial metric | L_ℚ trivial; O(−E)·F′ = −1 (not fibre-nef); L̄² = −log p; H⁰(−mE) ⊂ p^m ℤ so vol^ = 0 | 0 ≥ −log p; outside Corollary 6.4, covered by Corollary 6.3 | none |
| Remark: fibre-nef from the closed fibres | integral curve C ⊂ X_ℚ, closure C̄ | C̄ integral and dominant, hence flat over Spec ℤ; deg L\|C = deg L\|C̄_p by constancy of χ | true; wording is N01 | N01 |
| Route: L + εA ample | ε = p/q; AMAG-II §1.7 (ii) on main, line 333; §3.8 (i), line 764 | qL + pA is nef plus ample on each geometric fibre, so ample there; fibrewise ample over every point of Noetherian Spec ℤ, which is affine | correct | none |
| Route: ĥ⁰ ≥ χ̂ + o(n^d) | Moriwaki Proposition 2.1 (1), p. 13 | −log 6·rk ≤ ĥ⁰ − ĥ¹ − χ̂ and ĥ¹ ≥ 0; rk = h⁰(X_ℚ, nM) = O(n^(d−1)) | correct; input unowned | R01 |
| Route, d = 2: signs in ARR | Claim 6.2.1, p. 41, with H² = 0 | χ̂ = main term + log #H¹ − log #H²; H² vanishes (fibres of dimension ≤ 1), H¹ finite | "H¹ can only raise χ̂" is right; input unowned | R01 |
| JacobianChallenge contract (line 2161) | §E.1 on main; milne-av line 108; Theorem I.5.1 | Milne's varieties are geometrically reduced, so complete geometrically irreducible ones are proper, geometrically integral and connected; printed p. 21 | contained in §E.1 | none |
| StableReductionPartII contract (line 2167) | §§4.8, 5.1, 5.2, 5.9, 5.19, 5.21, 6.1, 6.2, 6.8, 6.9, 6.10 (and 6.21, 6.22) | all 13 headings on main, in Layers 4, 5 and 6 with matching subjects | correct | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.3a | HeightsRationalPointsAndObstructions §5.17a | yes, main | yes: arithmetic intersection numbers on flat projective, possibly singular models | none |
| §0.3a | HeightsRationalPointsAndObstructions §5.17d | yes, main | yes: χ̂ asymptotic for ample L with semipositive metric, singular X allowed | its d+1 is the absolute dimension d here |
| §0.3a | AlgebraicModuliForArithmeticGeometryPartII §1.7 (ii) | yes, main | yes: nef tensor ample is ample over a field; ampleness invariant under field extension (API) | none |
| §0.3a | AlgebraicModuliForArithmeticGeometryPartII §3.8 (i) | yes, main | yes: openness of fibrewise ampleness over a Noetherian base | none |
| Layer 0 Dependencies | AlgebraicModuliForArithmeticGeometryPartII §§1.7, 3.8 | yes | yes | none |
| Contract, JacobianChallenge | JacobianChallenge §E.1 | yes, main | yes: cube for proper geometrically integral U, V with rational points, W connected | none |
| Contract, StableReductionPartII | StableReductionPartII Layers 4–6 | yes, main | yes, as listed | none |

- Source locators checked against the text: 9: moriwaki-2009 Theorem 6.2 (p. 40), Example 6.1 (p. 40), Corollary 6.3 (p. 41), Corollary 6.4 (p. 42), Claim 6.2.1 (p. 41), Proposition 2.1 (1) (p. 13), Theorem 4.2 (p. 27), Conventions 6 (p. 5); milne-av Theorem I.5.1 (p. 21). All are printed page numbers, and all are correct.
- Library declarations opened at the pin: Tau Ceti `ZLattice.prod_successiveMin_mul_measure_le_two_pow_mul_covolume` (`NumberTheory/GeometryOfNumbers/MinkowskiSecond.lean`) and `LatticePointCount.lean` (asymptotic counts only); Mathlib `Mathlib/MeasureTheory/Group/GeometryOfNumbers.lean`.
- Cross-roadmap citations resolved: 7 rows, 18 sections. HeightsForLogSingularMetrics 4.3a (main) was read for overlap.
- Record: 14 layers at the merge base and at the head; no layer or item removed or retitled; no Lean declaration changed.
- Dependency check: `depcheck: 37 roadmaps, 155 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with no output. The file is unchanged and declares nothing by name.
- Automatic checks: all passed. The two inherited contracts they list are C02. Nothing changes outside the pull request's own roadmap folders, and the folder's text equals that of the other open revision that carries it.
- Seeded sample: none of the fifteen targets lies in the changed or affected text. Downstream-use check: not run in a review of a change. Headline theorems: unchanged (none statable, as the module docstring records); §0.3a is not a headline.

Overlap check: read HeightsRationalPointsAndObstructionsPartII, ArakelovGeometryAndAbelianHeights and HeightsRationalPointsAndObstructions (on `main` and at the open heads). None of them shares an object with the change. HeightsForLogSingularMetrics (on `main`) states Moriwaki's inequality for log-log singular metrics in 4.3a (b) and proves the smooth case inside its route. The owner of the smooth case is §0.3a here, which comes earlier in the direction of supply. At the head of the open revision of its family, 4.3a already cites §0.3a as "Corollary of".

Source independence: changed passages only; 8 passages compared with 2 sources (moriwaki-2009, milne-av). No wording is shared beyond what the mathematics forces: the opening "projective arithmetic variety of dimension d" of Corollary 6.4, and the hypotheses of Milne's Theorem I.5.1. Largest share yuan-2026, 85 of 223 keyed citations. Contents were not compared, because the diff adds, removes or reorders no layer.

Research link: Layers 10–13 prove Yuan's bigness of the admissible canonical bundle and its comparison with the Faltings height (yuan-2026), on the adelic line bundles of Yuan–Zhang (yuan-zhang-2025). §0.3a is Moriwaki's generalised Hodge index theorem (moriwaki-2009, Corollary 6.4), on which HeightsForLogSingularMetrics 4.3a builds. This rests on the README summary and moriwaki-2009 §6.

## Not verifiable

- The hypotheses of Gillet–Soulé's arithmetic Riemann–Roch theorem (Invent. Math. 110, 1992): it is not among the texts I could read, so the regularity question stays a question.

## Source issues

- **Misprint** in moriwaki-2009 at the paragraph before Proposition 2.1, p. 13: the source doubles a word ("of of") and adds a stray period in the list of basis vectors of M/M_tor; it should read "a free basis of M/M_tor"; affects nothing.

## For the human reviewers

- none
