# Review of PeriodsAndSpecialValues (pull request #4856 at 86a2d65)

**Verdict:** accepted

**Summary.** An incremental re-review of the 44 lines changed since `1b22acf`: the citations of MotivesAndAlgebraicCycles now name §§2.1–2.8 (the text `main` has since its merge into the branch), and PS.8.4 names the strong-approximation input of Nikulin's Theorem 1.14.2 with OrthogonalTamagawaAndLatticeMass §0.3 as its supplier. The previous review had no finding; its three small corrections are repaired, and the new citation was checked against the supplier's section and its noncompactness hypothesis in dimensions 3, 4 and ≥ 5. Accepted with no finding; one small correction (the description does not name the new supplier) and three format notes carried, none blocking. Nothing is left for a human to decide.

## C01 — The description does not say that PeriodsAndSpecialValues gains a supplier

A reader of the description learns that PS.8.4 "states and proves, with its inputs, the case of Nikulin's Theorem 1.14.4", and that the other changes in this roadmap are "a Nikulin entry and a PS.9 introduction clause". At this head PS.8.4 also cites OrthogonalTamagawaAndLatticeMass §0.3 for the strong approximation in Nikulin's proof of Theorem 1.14.2 (line 1389), on its *Needs:* line (line 1407), in the Layer PS.8 dependencies (line 1825) and in a new contract subsection "From TauCetiRoadmap.OrthogonalTamagawaAndLatticeMass, §0.3" (line 2476); that roadmap was not a supplier of this one before. A clause would do, after "IntegralLattices 5H": "and cites OrthogonalTamagawaAndLatticeMass §0.3, a new supplier, for the strong approximation in its proof".

## N01 — The *Needs:* line of PS.9.24 (line 2364) omits PS.9.9, which its first Check uses for the comparison with MT(ℤ)

Add it, marked as used by the Check only. Carried; the line is unchanged.

## N02 — Untouched text: PS.3.3a (line 692) uses BorelRegulators §1.1, which no list of that supplier's sections names

Carried; for a separate pull request.

## N03 — The *Needs:* line of PS.8.4 (line 1407) does not name what the uniqueness statement is stated with

The discriminant group, its length and the overlattice gluing are the completed IntegralLattices Layers 3–5, which the supplier contract names and the *Needs:* line does not. Carried; the line gained only the new supplier.

## Previous findings

The previous review (of `1b22acf`) had no finding. Its small corrections and format notes at this head:

- C01 — repaired: "Nikulin's proof of Theorem 1.14.2 rests, for rank K ≥ 3, on strong approximation for the spin group of K ⊗ ℚ (OrthogonalTamagawaAndLatticeMass §0.3) and on spinor-norm computations for K, and treats rank K = 2 directly."
- C02 — repaired: the description now says PS.8.4 "states and proves, with its inputs, the case of Nikulin's Theorem 1.14.4 that main cites as a nonexistent IntegralLattices 5H", and lists "a Nikulin entry"; the new supplier is C01 above.
- C03 — repaired: the revision "Cohomology theories and cycle class maps" is on `main` and merged into this head; the Layer PS.8 dependencies read "MotivesAndAlgebraicCycles §§2.1–2.8 … IntegralLattices Layer 5 milestone 5G and Layer 6 milestone 6A".
- N01 — not repaired: the *Needs:* line of PS.9.24 still omits PS.9.9; N01 above.
- N02 — not repaired (untouched text): N02 above.
- N03 — not repaired: N03 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| PS.8.4, added sentence: the proof of Nikulin Theorem 1.14.2 splits at rank 3 | Nikulin lines 1069–1077 | rank ≥ 3: reduction by Theorem 1.9.4 to an approximation theorem for the orthogonal group (reference (13), Theorem 1.2′); rank 2: T ≅ U or U(2), done by hand | agrees | none |
| New contract: S = {∞} meets the hypothesis of OrthogonalTamagawaAndLatticeMass §0.3 for an indefinite space of dimension ≥ 3 | dim 3; dim 4 with square and non-square discriminant, signatures (2,2), (3,1); dim ≥ 5 | dim 3: Spin = SL₁(D), D split at ∞, SL₂(ℝ); dim 4 square disc: SL₁(D)², both real factors SL₂(ℝ); non-square: one ℚ-simple factor, Spin(2,2) or SL₂(ℂ); dim ≥ 5: absolutely almost simple, Spin(p,q), pq > 0 | every factor noncompact at ∞ | none |
| Same: definite control | x² + y² + z² | Spin(ℝ) = SU(2), compact: hypothesis fails, as the supplier's first Check says; K of PS.8.4 has signature (l₊−s₊, l₋−s₋), both positive | excluded correctly | none |
| Same: "the closure of their image in the finite-adelic special orthogonal group is the kernel of the spinor norm" | local sequence Spin(ℚ_p) → SO(ℚ_p) → ℚ_p^×/squares | exact at SO(ℚ_p) at every p; the restricted product of the images is the kernel, closed; density of Spin(ℚ) in Spin(𝔸_f) gives the closure | agrees with §0.3 | none |
| PS.8.4, the K3 instance against the new clause | T₀ = ⟨4⟩ ⊕ U, complement | signature (1,18), rank 19 ≥ 3: the strong-approximation branch applies; 19 ≥ l + 2 = 3 | rank ≥ 3 branch | none |
| Changed citations MC.2 → §§2.1–2.8 | headings of MotivesAndAlgebraicCycles Layer 2 at this head | "Layer 2 (MC.2)" holds 2.1–2.9; 2.1–2.8 are the classical realizations and comparisons, 2.9 the crystalline one, which PS.8 takes from CrystallineCohomology | same content cited | none |

The rows of the previous reviews for the untouched statements stand as in the previous review, of `1b22acf`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| PS.0.1 | MotivesAndAlgebraicCycles §§2.1–2.8 | yes, 2.1–2.8 under "Layer 2 (MC.2)" | yes: realization of pure motives (2.3), Betti and de Rham realizations (2.6), normalized comparisons (2.5) | renumbered citation |
| PS.0.1 | ComplexComparisonPartII C5 | yes, "Layer C5: de Rham–Betti comparison, Hodge theory and logarithmic comparison" | yes: C5.1 the ordinary comparison, C5.4 integration over cycles | unchanged words of the changed line |
| PS.0.1 | PadicMeasuresIwasawaAlgebras §5.1 | yes, "5.1 Determinant lines of perfect complexes" | yes: determinant lines | unchanged words |
| PS.0.2 | MotivesAndAlgebraicCycles §§2.1–2.8 | yes, 2.1–2.8 under "Layer 2 (MC.2)" | yes: classical Weil cohomology (2.2), Betti and de Rham realizations (2.6) | renumbered citation |
| PS.0.2 | ComplexComparisonPartII C5 | yes, Layer C5 | yes: C5.1, C5.3 geometric Hodge theory | unchanged words |
| PS.1.5 | DirichletPadicLFunctions Layer 0 | yes, "Layer 0: complex special values, common algebraic data and the Iwasawa logarithm" | yes: complex special values | unchanged words |
| PS.1.5 | MotivesAndAlgebraicCycles Layer 1, §6.10 and §§2.1–2.8 | yes: "Layer 1: pure motives, twists, and duality", "6.10 Artin and pure Tate acceptance cases", 2.1–2.8 | yes: projectors, Artin motives, realizations and comparisons | §§2.1–2.8 renumbered; the rest unchanged words |
| PS.1.5 | AutomorphicLFunctionsAndLocalFactors AL.1 and AL.5 | yes, at this head (a folder of this pull request): "Layer AL.1: Local eigendistributions and Hecke L-functions", "Layer AL.5: Values, signs and finite corrections" | yes: local factors; finite corrections and leading terms | unchanged words |
| PS.1.6 | EllipticIntegrals Milestones 1 and 3 | yes: "Milestone 1: the Legendre integrals", "Milestone 3: the logarithmic singularity and Legendre's relation" | yes | unchanged words |
| PS.1.6 | ModularSymbolsPadicLFunctions §§1.1–1.2 | yes: "1.1 Period lines and integral periods", "1.2 The twisted Mellin formula and algebraicity of critical values" | yes | unchanged words |
| PS.1.6 | AutomorphicLFunctionsAndLocalFactors AL.5 | yes, Layer AL.5 at this head | yes: finite corrections and leading terms | unchanged words |
| PS.1.6 | MotivesAndAlgebraicCycles Layer 1 and §§2.1–2.8 | yes | yes: Chow projectors (Layer 1), realizations | renumbered citation |
| PS.1.6 | ModularCurvesPartII §§14.1–14.4a and §§16.1–16.4 | yes: 14.1, 14.2, 14.3, 14.4, 14.4a (coefficient systems, parabolic cohomology) and 16.1–16.4 (A_f, its Tate module and differentials) | yes | unchanged words |
| PS.1.6 | AlgebraicModularFormsAndSerreWeights §6.1 | yes, "6.1 The classical rank-two cohomological summand" | yes | unchanged words |
| PS.1.6 | WeightsInEtaleCohomology §§5.2, 5.5 | yes: "5.2 Classical Kuga–Sato and Hilbert projector comparisons", "5.5 The classical compactification" | yes | unchanged words |
| PS.1.6 | ModularForms Layer 8 | yes: the supplier's table of earlier labels sends "Layer 8, modular symbols, integral Hecke algebra and coefficient fields" to the Tau Ceti period map and §8.0 | yes: modular symbols and the period map, weight k ≥ 2 | unchanged words; the layer's present title is the weight-one material |
| PS.1.8 | NeronModelsAndSemistableAbelianVarieties §6.10 | yes, at this head (a folder of this pull request), "6.10 The compatible system of an abelian variety" | yes: H^i = Λ^i H¹ as a strictly compatible system | unchanged words |
| PS.1.8 | WeilConjectures WC.1 | yes, "Layer WC.1", §1.4 "The cohomological determinant comparison" | yes: N_r as alternating traces and Z as the alternating product of det(1 − TF_i) | unchanged words |
| PS.1.8 | EtaleDualityAndPerverseSheaves Layer 0, §§0.5–0.6 | yes: "0.5 Global duality and torsion pairings", "0.6 Integral duality and extreme degrees" | yes: Poincaré duality for smooth varieties, Galois and Frobenius equivariance of the pairing, the ℚ_ℓ form | unchanged words |
| PS.1.8 | MotivesAndAlgebraicCycles §§2.1–2.8 | yes, 2.1–2.8 under "Layer 2 (MC.2)" | yes: étale realization and all-degree comparison (2.7) | renumbered citation |
| PS.3.2a | ArithmeticKTheory §§3.3–3.4 | yes: "3.3 Finite-S defects and the actual rational equivalence", "3.4 Ranks, finite even groups and infinite field groups" | yes | unchanged words |
| PS.3.2a | BorelRegulators §§2.1–2.3 and 6.0a–6.3 | yes, at this head (a folder of this pull request): 2.1, 2.2, 2.3, 6.0a, 6.1, 6.2, 6.3 | yes: the regulator on Quillen groups, the real isomorphism, the comparison with the universal realization | unchanged words |
| PS.3.2a | MotivesAndAlgebraicCycles §§2.1–2.8 | yes, 2.1–2.8 under "Layer 2 (MC.2)" | yes: Betti and de Rham realizations | renumbered citation |
| PS.3.2a | NumberFieldArithmetic | yes, the completed roadmap, linked | yes: embeddings | unchanged words |
| PS.3.3a | BorelRegulators §§5.3–5.4 and §§6.1–6.2 | yes: "5.3 The integral image and its positive covolume", "5.4 The zeta covolume and every rational basis", 6.1, 6.2 | yes | unchanged words |
| PS.3.3a | ArithmeticKTheory §3.4 | yes | yes: ranks | unchanged words |
| PS.3.3a | MotivesAndAlgebraicCycles §§2.1–2.8 and §6.10 | yes | yes: realizations; Artin motives (6.10) | §§2.1–2.8 renumbered |
| PS.3.3a | NumberFieldArithmetic | yes, the completed roadmap, linked | yes | unchanged words |
| PS.6.1 | MotivesAndAlgebraicCycles §§2.1–2.8 | yes, 2.1–2.8 under "Layer 2 (MC.2)" | yes: realizations and comparisons | renumbered citation |
| PS.6.1 | SelmerIwasawaCohomology §2.9 and §§4.7, 4.9 | yes: "2.9 Compact and rational Galois Selmer groups", "4.7 Small-weight crystalline realization and extension exactness", "4.9 The Bloch–Kato local condition on T and W" | yes | unchanged words |
| PS.6.1 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.P3, R07.P5 | yes: "R07.P3 Fundamental period sequences with continuous sections", "R07.P5 Crystalline and de Rham realization data" | yes | unchanged words |
| PS.8.1 | MotivesAndAlgebraicCycles §§2.1–2.8 | yes, 2.1–2.8 under "Layer 2 (MC.2)" | yes: realizations with finite-group actions and cycle maps (2.3, 2.4) | renumbered citation |
| PS.8.1 | SchemeAndStackFoundations §§1.17, 1.23 and 4.11 | yes: "1.17 Categorical and geometric quotients", "1.23 Moduli functors, fine and coarse moduli spaces, Keel–Mori, tame stacks", "4.11 Modifications and strict transforms" | yes | unchanged words |
| PS.8.1 | StableReduction Layer 4 | yes, "Layer 4: blowups and intersection theory on arithmetic surfaces" | yes: blowups | unchanged words |
| PS.8.4 | OrthogonalTamagawaAndLatticeMass §0.3 | yes, "0.3 Approximation and Eichler applications", on `main`, earlier in the merge order | yes: rational Spin density in Spin(𝔸^S) and closure of the image in SO(𝔸^S), rank ≥ 3, noncompactness at S | new |
| PS.8.4 | IntegralLattices Layer 5 milestone 5G, Layer 6 milestone 6A | yes: "5G. Primitive embeddings into an even unimodular lattice" under "Layer 5: discriminant forms and Nikulin's theory"; 6A | yes | unchanged words of the changed line |
| PS.8.4 | K3Surfaces Layer 2 | yes, "Layer 2: Ricci-flat metrics, topology and twistor ingredients" | yes: §2.1, the even unimodular H² cup lattice of signature (3,19) | unchanged words |
| PS.8.4 | K3SurfacesAndSymplecticBoundedness §3.1 | yes, "3.1 Integral geometric étale invariants" | yes | unchanged words |
| PS.8.12 | MotivesAndAlgebraicCycles §§2.1–2.8 | yes, 2.1–2.8 under "Layer 2 (MC.2)" | yes: realizations with finite-group actions | renumbered citation |

- Source locators checked against the text: 1 passage, the proof of Nikulin's Theorem 1.14.2 (printed pp. 134–135, Nikulin lines 1056–1077). The README flags no locator as unverified. The seeded sample (the fixed-fibre projective map; residue coordinates and the small prime) lies in untouched text and stands as in the earlier reviews.
- Cross-roadmap citations resolved: the 39 rows above, at this head, which contains `main` as of the merge; OrthogonalTamagawaAndLatticeMass, IntegralLattices and MotivesAndAlgebraicCycles are not changed by this pull request.
- Record: 10 layers at the merge base, all at the head with their titles; no heading removed, two added (PS.9.24 and the new contract subsection); no Lean declaration removed, added or restated.
- Automatic checks at this head: every check passed. Changes outside this folder lie in the folders the pull request names as its own.
- Elaboration: `lake env lean` on `TauCetiRoadmap/PeriodsAndSpecialValues/Suggested.lean` gives 13 `declaration uses sorry` warnings and nothing else; the file is unchanged since `1b22acf`, so no probe was rerun.
- Dependency check, in full: `depcheck: 38 roadmaps, 178 edges, 0 problem(s)`.
- Pull-request text against this head: the sentences on PS.8.4, the Nikulin entry, PS.9.24 and the PS.9 introduction clause agree with the head; the new supplier is C01. The description counts thirteen Lean files where this head changes twelve: the pull request's branch has since moved, in other folders only, to a head that changes a thirteenth, so no remark is made.

Overlap check: read BorelRegulators, NoncommutativeAndEquivariantIwasawa, KatoEulerSystems (the list by results and headings is empty); nothing shared. Strong approximation for spin groups is owned by OrthogonalTamagawaAndLatticeMass §0.3 and cited; the uniqueness of primitive embeddings is owned by PS.8.4 alone, MT(F) by PS.9.24 alone. The open revision that divides large layers into sections conflicts with this pull request in other folders, not in this one; the revision that marks the core roadmaps merges cleanly.

Source independence: changed passages only; 2 passages (the added sentence of PS.8.4 and the new contract paragraph) compared with 1 source (Nikulin §1, 14°, in Russian), none shared; largest shares Deligne and BF, about 28 and 25 locators by a pattern count; the diff adds, removes or reorders no layer, so contents were not compared.

Research link: PS.9.24 is the category of mixed Tate motives over a number field of Deligne–Goncharov (2005, §§1–2), whose Ext¹ = K_(2n−1)(F)⊗ℚ ZagierConjecturePolylogarithms §3.8 uses for the motivic correlators of Goncharov–Rudenko toward Zagier's conjecture; rests on DG §§1.6 and 2.1, read, and on the consumer's README.

## Not verifiable

- Kneser's theorem (Nikulin's reference (13), Theorem 1.2′) was not read: that its proof is strong approximation for the spin group together with spinor-norm conditions is the README's description, checked only against Nikulin's use of it.
- BG, BK and Deligne (uncertified) and Tate-legal (waived) are cited only in untouched text; none was read.
- The mathematics of the untouched targets was not audited again.
- The description beyond this folder (the counts of gaps, units and roadmaps) was not recomputed here.

## Source issues

- none

## For the human reviewers

- none
