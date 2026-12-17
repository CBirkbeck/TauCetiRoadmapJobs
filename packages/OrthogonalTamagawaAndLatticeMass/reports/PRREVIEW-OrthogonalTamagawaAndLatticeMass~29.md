# Review of OrthogonalTamagawaAndLatticeMass (pull request #5317 at 3c6d6ec)

**Verdict:** accepted

**Summary.** An incremental re-review of the 113 lines changed since `685601b`: the README now cites one library pin throughout, with file paths, line numbers and two statements about the library corrected. Accepted: no finding. Every corrected path, line number and hypothesis was read at the pinned Tau Ceti and is right. There are two small corrections (the description does not mention this revision of the README; §4.1 still asks for Weyl group orders that the contract now says the library states) and one format note carried from the previous review; none blocks. One point of information is left for the human reviewers.

## C01 — The description does not say that this README's library citations were revised

The description lists what changes in the suppliers beyond the new units: "the other changes to suppliers are entries added to their own lists, one sentence in SchurWeyl's *How to read the build*, the record of SchurWeyl §§7.1–7.2 …". At this head the OrthogonalTamagawaAndLatticeMass README also changes some twenty existing lines of its Tau Ceti contract and of §§0.0, 0.1 and 1.4, so a reader of the description expects only §0.4 and two list entries in this folder and finds more.

A sentence under "Notes for review" would settle it, for example: "OrthogonalTamagawaAndLatticeMass: every library citation is re-read at the pins of `lake-manifest.json` and the README names that single pin; file paths and line numbers are corrected, `spinToSpecialOrthogonal` gains its namespace `CliffordAlgebra`, descriptions gain the hypotheses the declarations carry, and two statements are corrected: `Matrix.isUnit_det_of_mem_isometryMatrices` assumes det G a non-zero-divisor, not a unit, and the Weyl group orders of types Dₙ, E₆, E₇ and E₈ are stated in Tau Ceti. No section id and no *Needs:* line changes."

## C02 — §4.1 asks for the Weyl group orders of types Dₙ, E₆, E₇ and E₈ without naming the declarations that the contract now says state them

The From Tau Ceti contract (line 60) now says that these orders "that §4.1 asks for are stated in Tau Ceti", and names `RootPairing.card_weylGroup_of_hasCartanType_D`, `…_E6`, `…_E7` and `…_E8`. §4.1 (line 531) still reads "Prove that |W(P)| = 2ⁿ⁻¹·n! …" with a full route for each type and no pointer to them, and the paragraph on RootSystems (line 88) still says that the orders of W(Dₙ), W(E₆) and W(E₇) "are targets of §4.1" and that §4.1 transports the E₈ order to every rational root system. An implementer who starts at §4.1 would set out to prove four theorems the pin has. I opened the four at the pin (`TauCeti/LinearAlgebra/RootSystem/Weyl/TypeD/Basic.lean`, `TypeE/E6.lean`, `E7.lean`, `E8.lean`): their statements are exactly §4.1's, for a finite reduced crystallographic root system over ℚ with a base of the given Cartan type (n ≥ 4 for Dₙ).

The item stays, with its statement. The smallest change is a line after it in §4.1, `*In Tau Ceti:*` followed by the four names, and "are targets of §4.1, stated in Tau Ceti" (or the like) in line 88; the routes may then shrink to a sentence each, at the author's choice.

## N01 — §0.4's *Needs:* line leaves out two library inputs that its text uses

Carried from the previous review, unchanged at this head. Route (i) needs the instance `IsDedekindDomain.HeightOneSpectrum.isNonarchimedeanLocalField_adicCompletion` (`TauCeti/RingTheory/DedekindDomain/AdicValuation/ValuativeRel.lean`) to apply the local surjectivity theorem at a finite place, and the third Check uses `CliffordAlgebra.range_spinorNorm_of_equivalent_binary`. Naming both in the line (the second marked as used by the Check only) would save an implementer the search.

## Previous findings

- The previous review, of `685601b`, raised no finding (no R01). Its format note is N01 above: not taken up, §0.4's *Needs:* line is unchanged; it does not block.

## Verified sound

| # | Statement | Instances | Values on each side | Result | Change |
| --- | --- | --- | --- | --- | --- |
| 1 | Contract and §0.0: elements of `Matrix.isometryMatrices G` have unit determinant when det G is a non-zero-divisor | G = diag(1,2) over ℤ; G = 0 over ℤ | det G = 2 regular: (det A)²·2 = 2 gives det A = ±1, four solutions. G = 0: A = 2·I lies in it, det 4 not a unit | holds; hypothesis needed; pin has `IsRegular A.det` | none |
| 2 | Contract: Weyl group orders of Dₙ (n ≥ 4), E₆, E₇, E₈ stated at the pin | D₄; E₆; E₇; E₈ | 2³·4! = 192 (§4.2's Check uses 192⁶); 72·6! = 51840; 126·2⁵·6! = 2903040; 2¹⁴·3⁵·5²·7 = 696729600; pin states the same four values | holds | C02 |
| 3 | Contract: α_p(cA) = p^(v_p(c)·n(n+1)/2)·α_p(A) for symmetric A, det A ≠ 0 | n = 1, p odd, A = (1), c = p; A = 0 | x² ≡ 1 mod p^r: 2 solutions, α = 2. p·x² ≡ p mod p^r: 2p solutions, α = 2p = p¹·2. A = 0: counts p^r, no limit | holds; hypothesis needed; pin has `hA : Aᵀ = A`, `hdet` | none |
| 4 | §1.4: proper classes of primitive forms of discriminant Δ, positive definite for Δ < 0, correspond to Pic(O_Δ) | Δ = −4 | positive definite classes: x²+y² only, 1 = h(−4); with −x²−y² counted there would be 2 | holds; the added clause is needed; pin's carrier is `PosDefProperClass n` | none |

The rows of the earlier reviews for the untouched statements stand as in the previous review, of `685601b`.

Supplier citations of the *Needs:* lines, each resolved at this head (the suppliers are as on main; this pull request changes none of them). The pull request's own commit changes no *Needs:* line; the merge of main spelled some ids out in full.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.0 | IntegralLattices §§0B/0E | yes | yes | labels of the native foundation (Layer 0) in its library tables: quadratic form, signature and positive definiteness |
| 0.1 | ReductiveGroups Layers 6/8 | yes | yes | reductive and semisimple groups; split groups and pinnings |
| 0.1 | OrthogonalSpinGroups §3A | yes | yes | 3A, the affine group-scheme comparison, with the consumer contract naming this roadmap |
| 0.1a | ReductiveGroups Layers 0/3 | yes | yes | functor of points; subgroups, quotients, components |
| 0.1a | GeometryOfNumbersAndQuadraticArithmetic §3.3 | yes | yes | finite stabilizers, genus classes and mass; lists the shared inputs for this roadmap |
| 0.2 | OrthogonalSpinGroups Layers 0–3 | yes | yes | orthogonal group, spinor norm, local topology, localization and adelic points |
| 0.2 | IntegralLattices §4B | yes | yes | stabilizers and the adelic dictionary |
| 0.2 | AdelicAlgebraicGroups Layers 1–2 | yes | yes | adelic points; quotient and Tamagawa measures |
| 0.3 | AdelicAlgebraicGroups §4.2 | yes | yes | `Approximation.HasStrongApproximation` for an affine group and finite S |
| 0.3 | IntegralLattices §§4A–4C, N0–N1 | yes | yes | class sets, stabilizers, spinor genera; integral and rational carriers, local integral spinor images |
| 1.1 | IntegralLattices §§2C/4B/7A | yes | yes | finiteness of O(L) for definite L (native label 2C); 7A proper mass and full mass |
| 1.1 | GeometryOfNumbersAndQuadraticArithmetic §2.2, §3.3.4 | yes | yes | 2.2.1 defines `IntegralQuadraticLattice.ofCarrier`; 3.3.4 is the proper mass identity, totally positive q over a totally real field |
| 1.1 | AdelicAlgebraicGroups Layers 1–2 | yes | yes | as for 0.2 |
| 1.2 | IntegralLattices §§3C/3I/7C/7E | yes | yes | odd p; dyadic type and density exponents; local density; archimedean factor |
| 1.2 | GeometryOfNumbersAndQuadraticArithmetic §3.3, 2.4.6 | yes | yes | gauge inputs of 3.3; 2.4.6 gives a determinant −1 element in every integral stabilizer |
| 1.2 | AdelicAlgebraicGroups §2.4 | yes | yes | gauge forms and Tamagawa normalization |
| 1.3 | IntegralLattices §7A, B7/B8 | yes | yes | B7 measures in rank 2; B8 mass of a positive definite binary genus |
| 1.3 | GeometryOfNumbersAndQuadraticArithmetic §3.3 | yes | yes | proves `orthogonalTamagawa_two` for rank m ≥ 3 over a number field |
| 1.3 | TauberianBoundaryConvergence N2/N3 | yes | yes | bounded Dirichlet endpoint; ordered prime products |
| 1.3 | ImaginaryQuadraticClassNumber §1.4/H2.2 | yes | yes | §1.4 orders and conductor comparisons; H2.2 is §2.2 by that README's former-numbering list |
| 1.4 | GlobalNumberFields §9, Layer 11 | yes | yes | Hecke and ray class characters; orders and Picard groups |
| 1.4 | IntegralLattices B1/B2/B3/B4/B7/B8 | yes | yes | order of a binary lattice, forms and ideal classes, genus, automorphisms and Pell, rank-2 measures and mass |
| 1.4 | TauberianBoundaryConvergence N2/N3 | yes | yes | as for 1.3 |
| 1.4 | ImaginaryQuadraticClassNumber §1.4/H2.2 | yes | yes | as for 1.3 |
| 1.4 | ArithmeticStatisticsPartV, “Siegel count of indefinite binary quadratic forms” | yes | yes | unnumbered section of that title; primitive classes, norm-one regulator |
| 2.1 | IntegralLattices §3I, §7C | yes | yes | Jordan data and dyadic type; stabilization of the local density |
| 2.2 | IntegralLattices §3I, §7C | yes | yes | as for 2.1 |
| 2.2 | ReductiveGroups Layers 5/7a | yes | yes | solvable and unipotent groups; finite fields, Frobenius and rational points |
| 2.2 | GeometryOfNumbersAndQuadraticArithmetic §3.3 | yes | yes | finite-point orders among its shared inputs |
| 2.3 | IntegralLattices §7C, §7E | yes | yes | local density; archimedean factor |
| 3.1 | IntegralLattices §§2C/2G/7A | yes | yes | 2G reduction and finiteness of classes |
| 4.1 | IntegralLattices §§0E/2C/2G/6C/6D/6G/9B | yes | yes | rank ≤ 9; rank 16, the two classes; order of O(E₈); exhaustion from mass saturation |
| 4.1 | RootSystems Layer 5, Layer 6 §6.1 | yes | yes | root automorphisms; irreducible components (roadmap under RepresentationTheory) |
| 4.2 | Rank24LatticeConstructions Layers 4/5/6 | yes | yes | code identifications; functoriality and actions; Leech lattice |
| 4.2 | CFSGBasicProperties Layer 8 | yes | yes | Golay code, Leech lattice and the Conway groups |
| 4.2 | SporadicOrders O1 | yes | yes | Layer 1, permutation models and their orders |
| 4.2 | IntegralLattices §§2C/2G/6E/9B | yes | yes | 6E, the root system separates the 24 lattices |
| 4.2 | RootSystems Layer 5, Layer 6 §6.1 | yes | yes | as for 4.1 |
| 4.3 | IntegralLattices §§2C/2G | yes | yes | as for 3.1 |

§§0.4 and 3.2 cite no other roadmap in their *Needs:* lines. For each row the cited heading or label was opened and its opening statement read; the hypotheses of the units inside the cited layers were not each re-read against the use this round.

- **Change since the previous review.** Of the 113 lines, 36 (18 in, 18 out) are this pull request's own commit, "cite one library pin throughout", all in `README.md`; the others come with the merge of main (section ids spelled out as `AdelicAlgebraicGroups §1.3` and the like, `PROGRESS.md`, `STATUS.md`) and are identical to main. The diff against main with the pull request's own folders excluded is empty.
- **Library at the pin (Tau Ceti `f98bd9c3`, Mathlib `9a422c5b`, as `lake-manifest.json` has them and as the README's line 28 now says).** All 12 line-number citations of the README read at the pin and land on the named declaration (`Genus.lean` 89; `ClassNumber.lean` 79, 163; `Mass.lean` 105, 114, 321; `ProperClassNumber.lean` 78; `E8Genus.lean` 65; `LocalDensity/Basic.lean` 559; `LocalDensity/EulerProduct.lean` 124, 180; `EvenUnimodular/Genus.lean` 64; `PosDef/EvenUnimodular.lean` 84; `Dyadic/DensityExponent/Basic.lean` 154, 164, 178; `JordanSplitting.lean` 196). Every full file path the README cites exists at the pin. Of its 201 backticked dotted names, 200 are declared at the pins (by last component) and the other, `IntegralQuadraticLattice.ofCarrier`, is GeometryOfNumbersAndQuadraticArithmetic §2.2's, as the README says.
- **Corrected claims opened: 14.** `Matrix.isUnit_det_of_mem_isometryMatrices` (`IsRegular A.det`); `IntegralLattice.Isometry` in `Isometry/Basic.lean`; `card_weylGroup_of_hasCartanType_A` in `TypeA/Presentation.lean`; the four orders of C02; `CoxeterSystem.parabolicHom` in `Coxeter/Basic.lean` with `parabolicHom_injective` and `range_parabolicHom` in `Coxeter/Restriction.lean`; `CliffordAlgebra.spinToSpecialOrthogonal`; `Matrix.localDensity_smul` (symmetric, det ≠ 0); the two unramified limits (`hA : Aᵀ = A`, unit determinant, p ≠ 2); `binaryOrderEquivProductOfSq` (`[L.IsNondegenerate]`); `specialOrthogonalGroupEquivNormOneUnits` (`L.form ≠ 0`); `posDefProperClassEquivPic`.
- **Sources.** No source locator in the changed passages; the seeded sample falls in §§0.0, 0.1 and 1.4 only through library names, not locators.
- **Dependency check.** `depcheck: 38 roadmaps, 139 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- **Automatic checks.** All passed on this head.
- **Elaboration.** `Suggested.lean` is unchanged; `lake env lean` prints eight `declaration uses 'sorry'` warnings (lines 67, 81, 99, 123, 133, 139, 144, 150) and nothing else; no `set_option`. It states no Weyl group order, so nothing in it restates what C02's declarations prove.
- **Pull-request text.** Title and description read against the head: for this folder they name §0.4, its derivation with no outside source and the consumer's kept token, all true; the one thing left unstated is C01. No layer or item of the README at the merge base is removed or retitled.
- **Overlaps.** No id cited here is dropped by an open pull request, this pull request drops none, and the one other open pull request that changes the folder merges cleanly with this one.

Overlap check: read IntegralLattices (main and its open revision), LevelOneAutomorphicFormsForClassicalGroups, Rank24LatticeConstructions, RootSystems, as in the previous review; the global spinor-norm image is owned by this roadmap's §0.4 alone; RootSystems states no Weyl group order of type D or E (§4.1's item, now realised by the library, C02); nothing else shared.

Source independence: changed passages only; the changed passages are descriptions of library declarations and cite no source, so 0 new passages compared with 0 sources; largest share of the README's locators is Cho's, unchanged; contents not compared, no layer added, removed or reordered.

Research link: §0.4 is Kneser's global spinor-norm theorem (O'Meara 1963, 101:8, as IntegralLattices §4C cites it), used by QuantitativeOrbitMethodAndMicrolocalAnalysisOnLieGroups §8.7 for the component comparison of Nelson–Venkatesh; the headlines are the mass formulas of Conway–Sloane (1988) and Belolipetsky–Gan (2003). Rests on the READMEs.

## Not verifiable

- O. T. O'Meara, *Introduction to Quadratic Forms*, 101:8, the classical statement of §0.4's theorem: recorded as uncertified, not read. §0.4 does not cite it.
- The 200 library names were matched by their last component and the changed ones opened; the namespaces of the unchanged ones were not each re-read this round.

## Source issues

- none

## For the human reviewers

- **Not tested.** §0.4 (README lines 208–225) cites no source. Its theorem is O'Meara 101:8 (so cited by IntegralLattices §4C), a text recorded as uncertified, so §0.4's wording was compared with no source text.
