# Review of EtaleDualityAndPerverseSheaves (pull request #6701 at 6e8ac8e)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 325 changed lines since `2eed295`. It checked the new §7.6 (Lefschetz numbers of finite-order automorphisms), the *In Tau Ceti:* lines added to §§0.1, 2.1, 8.1 and 8.2, the three theorems removed from `Suggested.lean`, the updated pins, and every supplier citation of §7.6, including the two sections this pull request adds to EtaleCohomologyFoundations (§§F.2.5a, F.10.4a). The five statements of §7.6 hold: each Check recomputes correctly, each proof route closes, and Dudas–Michel §13, Serre's Bourbaki exposé and Illusie–Zheng Theorem 3.2 support them at the stated locators. All 34 library names resolve at the pin, and each removed theorem closes with one library term. Accepted with no finding; three small corrections (two §8.1 statements stay in `Suggested.lean` although the library proves them, a sentence of the integrality route that should say "alternating trace", and a description that leaves out the Lean removals) and two format notes, none blocking. Nothing is left for a human to decide.

## C01 — `Suggested.lean` keeps the two §8.1 statements, although the library theorems §8.1 now names prove them

This change drops `uniformizerQuotient_selfInjective`, `finiteModule_eval_bijective` and `heart_abelian` because the pinned Tau Ceti proves them. It also adds an *In Tau Ceti:* line to §8.1 (README line 7685), yet keeps `form_similitude_det_alt` and `form_similitude_det_symm` (`Suggested.lean` lines 79 and 92) with `sorry`. The file therefore asks an implementer to prove again what the README says the library already has. In a scratch copy, each statement closes in about eight lines. First get perfectness from `B.Nondegenerate` (`LinearMap.IsPerfPair.of_injective`), then extend the similitude to `K` (`LinearMap.BilinForm.compl₁₂_baseChange_eq_smul`). After that come the theorems the §8.1 line names: `IsAlt.even_finrank`, `even_finrank_maxGenEigenspace_of_isAlt_of_compl₁₂_self_eq_smul` and `det_eq_pow_of_isAlt_of_compl₁₂_self_eq_smul` for the alternating statement; `even_finrank_sub_finrank_maxGenEigenspace_of_compl₁₂_self_eq_smul`, `det_eq_neg_one_pow_mul_pow_of_compl₁₂_self_eq_smul` and `det_eq_neg_one_pow_finrank_sub_mul_pow_of_compl₁₂_self_eq_smul` for the symmetric one. `poincareReciprocityExport` is in the same position. Each of its clauses is one of the declarations named on the §8.2 line (line 7802), except the two determinant formulas of (d). Those are §8.1's library theorems applied to the middle form. This was read from the statements, not probed end to end.

Two repairs would work. One is to drop the two §8.1 theorems, as the other three were dropped, and adjust the module docstring, §8.1's sentence naming them (line 7683) and the sentence of the build guide (line 21). The other is to say in the docstring that they stay as an acceptance test of the extension-of-scalars form.

## C02 — In the integrality route of §7.6, "the trace" should be the alternating trace

The route of lefschetzIntegrality (README lines 7470–7471) says the trace of `(g⁻¹)^*` is the complex conjugate of the trace of `g^*` "and the latter is rational". Read degree by degree, this claims that each `tr(g^* | H^i_c(X))` is rational. That is not known for non-proper `X`: Serre-1977, the remark after Proposition 1, notes it is open for the individual `H^i_c`. What the preceding sentence proves, and what the conclusion `Lef(g, X) = Lef(g⁻¹, X)` needs, is that the alternating trace is rational. Writing "the alternating trace" in both places makes the sentence say what is proved.

## C03 — The description does not mention that this folder's `Suggested.lean` loses three theorems

For this folder the description gives only "EtaleDualityAndPerverseSheaves (1): Lefschetz numbers of finite-order automorphisms." The change also does the following:

- removes `uniformizerQuotient_selfInjective`, `finiteModule_eval_bijective` and `heart_abelian` from `Suggested.lean`;
- adds *In Tau Ceti:* lines naming the library declarations that realise §§0.1, 2.1, 8.1 and 8.2;
- sets the stated Mathlib and Tau Ceti pins in the supplier contracts to those of the manifest.

A reader of the description would not know of these changes. One sentence would cover them, for example: "It also names the Tau Ceti declarations that realise §§0.1, 2.1, 8.1 and 8.2, drops from `Suggested.lean` the three statements the pinned Tau Ceti proves (§0.1's self-injectivity and biduality, §2.1's abelian heart), and updates the pins its supplier contracts state."

## N01 — §2.1's item (iii) is named by an auto-generated instance name that appears in no source file

`CategoryTheory.Triangulated.TStructure.instIsTriangulatedClosed₂Heart_tauCeti` (README line 1312) resolves with `#check` at the pin. It is the generated name of the anonymous instance `t.heart.IsTriangulatedClosed₂` in Tau Ceti's `CategoryTheory/Triangulated/TStructure/Heart.lean`, so a reader who searches the source finds nothing, and the name may change with the toolchain. Describing it as that instance would help the reader.

## N02 — Untouched text: README §6.5, line 7019

The bullet that names EndoscopicTransferAndUnitaryTraceComparison and AutomorphicGaloisRepresentationsPartII stands under **Checks.** but checks nothing. Its label "contracting-hecke-trace-formula" after §AG2.1a matches no heading, anchor or target of AutomorphicGaloisRepresentationsPartII on `main`. It would sit better in the prose of §6.5 or under `## Downstream consumers`, without the label. The previous review raised both points as format notes.

## Questions for the author

- Statement (b) of lefschetzGroupActions, `Lef(g, X) = Lef(g, X^T)` for a torus action commuting with `g`, is called "this roadmap's own formulation". Is there a published source for it that could be cited beside the route? I did not find it in Dudas–Michel §13 or in Serre-1977, and I could not read Deligne–Lusztig 1976.

## Previous findings

The previous report, of another pull request (#4629, at `70f8b4d`), raised no finding. Its format notes at this head:

- N03 (bare `gradedEulerChar`, `gradedDelta` in §8.2): repaired. The bullets now read "(`TauCeti.gradedEulerChar`)" and "(`TauCeti.gradedDelta`)", the last Check says "`Δ = 1`", and the §8.2 *In Tau Ceti:* line names `TauCeti.GradedFrobeniusDuality.gradedDelta_sq` and `even_mul_gradedEulerChar`.
- N01 (the label after §AG2.1a) and N02 (a consumer note under **Checks.**): not repaired. They are in untouched text that the change does not affect, and are carried as N02.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
| --- | --- | --- | --- | --- |
| §7.6 lefschetzIntegrality, first Check | `X = 𝔾_m`, `g = 1` | `Lef = 0 − 1 + 1 = 0`; `R_1 = q′t/(1−q′t) − t/(1−t)`, `R_1(∞) = −1 − (−1) = 0` | true | none |
| lefschetzIntegrality, second Check | `x ↦ x⁻¹` on `𝔾_m`, `p ≠ 2` and `p = 2` | swap on `ℚ̄²/diag` gives `−1` on `H¹_c`, `+1` on `H²_c`: `Lef = 2`; fixed points `±1`, one point when `p = 2` | true; `Lef = |X^g|` fails, as stated | none |
| lefschetzIntegrality, the formula `Lef = −R_g(∞)` | triangular `g^*`, `Fr^*` | `(gFr^m)^*` diagonal `ζ_jα_j^m`; `Σ_m ζα^m t^m = ζαt/(1−αt) → −ζ`; `R(∞) = −` alternating trace of `g^*` | agrees with Dudas–Michel Cor. 13.2 (their `R` has the opposite sign) | none |
| `Lef(g) = Lef(g⁻¹)` | eigenvalues roots of unity | `(g⁻¹)^*` eigenvalues are complex conjugates; alternating sum rational, so equal | true for alternating traces; per-degree rationality is open (Serre-1977, after Prop. 1) | C02 |
| lefschetzDevissage (a), finite `X` | `Spec k[x]/(x²)`; two points swapped | `H⁰_c = ℚ̄_ℓ`, `Lef(1) = 1 = |X(k)|`; swap has trace `0` = number of fixed points | true | none |
| lefschetzDevissage (c), its Check | `μ₂` on `𝔾_m` by `x ↦ −x`, `p ≠ 2` | `Lef(−1, 𝔾_m) = 0 − 1 + 1 = 0` (trivial action); `½(0 + 0) = 0 = Lef(1, 𝔾_m)` | true | none |
| lefschetzDevissage (d) and its Check | `ℤ/2` swapping two points, `p ≠ 2`; `ℤ/p` translating `𝔸¹` | `Lef(γ) = 0`; `γ = 1` excluded (order `p⁰`); translation: only `H²_c`, trivial action, `Lef = 1` | true; the Check is a correct negative control | none |
| lefschetzDevissage (d), route | `C = C_ℓ × C_ℓ′`, `ℓ | ord γ`, `ℓ ≠ p` | `(ℤ/ℓ^ν)[C] = ∏(𝒪_i/ℓ^ν)[C_ℓ]`, local; `γ_ℓ ≠ 1` permutes the basis freely, so trace `0` for every `ν`, hence `Lef = 0` | closes | none |
| lefschetzJordanFormula, both Checks | inversion, `p ≠ 2`; translation of `𝔸¹` | `Lef(1, {±1}) = 2 = Lef(g, 𝔾_m)`; `g_{p′} = 1`, `Lef(g, 𝔸¹) = 1` against `Lef(1, ∅) = 0` | true; the second excludes `X^g` | none |
| lefschetzJordanFormula, route | cyclic `⟨g⟩` | one subgroup per order, so ordering by `|Θ|` gives a closed filtration; `g_{p′} ∉ Θ` makes the image order not a `p`-power | closes | none |
| finitelyManyStabilizers, first Check | `t·(a, b) = (ta, t²b)` | origin `𝔾_m`; `a = 0 ≠ b`: `t² = 1`, `μ₂`; `a ≠ 0`: trivial | three stabilizers, as stated | none |
| finitelyManyStabilizers, second Check | `𝔾_a²` on `𝔸²`, `(a, b) ↦ (a, b + s + au)` | composition adds `(s, u)`, an action; stabilizer `s + au = 0` varies with `a`; family `≅ Spec F[u, a, b]`, flat | true; isolates the failing step | none |
| finitelyManyStabilizers, route | generic fibre over `K = Frac A` | `O(S_η)` spanned by independent group-like images, so `K[M/N]`; flat gives torsion-free, ideal in free `A[M/N]` is `0` after `⊗K`, hence `0` | closes | none |
| lefschetzGroupActions (a) | `−1 ∈ 𝔾_m` on `𝔾_m`; `G` trivial | trivial on `H¹_c`, `H²_c`, as in the first Check of EtaleCohomologyFoundations §F.2.5a | true | none |
| lefschetzGroupActions (b), its Check | `𝔾_m` scaling `ℙ¹`, `g = 1`; torus of rank 0 | `Lef(1, ℙ¹) = 1 + 1 = 2 = |{0, ∞}|`; rank 0 gives a tautology | true | none |
| lefschetzGroupActions (b), choice of `t` | `D = T × ⟨g_{p′}⟩` | `t` avoids cosets of `A ∩ T` for `A ⊉ T`; then `Stab ⊇ T ∋ t`, so `g_{p′} ∈ Stab`; `(gt)_{p′} = g_{p′}t` | closes | none |
| lefschetzGroupActions (c) | `d = 0`; `𝔸^d → pt` | `f` an isomorphism; `H^{2d}_c = ℚ̄_ℓ(−d)`, `Lef(g, 𝔸^d) = 1 = Lef(1, pt)` (Dudas–Michel 13.7 (iii)); shift `2d` even | true | none |
| §0.1, *In Tau Ceti:* line, removed theorems | DVR, `m = 0, 1`; Noetherian self-injective `R` | `quotient_self` with `span{π^m} ≠ ⊥` (`m = 0`: zero ring, injective); `bijective_dual_eval` via `IsReflexive.of_injective_of_finite` | each removed theorem closes with one term | none |
| §2.1, *In Tau Ceti:* line | `heart_abelian` | `⟨inferInstance⟩` from `instAbelianHeartFullSubcategory`; all eight names resolve | true | N01 |
| §8.1, *In Tau Ceti:* line against `Suggested.lean` | both `form_similitude_det_*` | each proved in about eight lines from the named theorems | `Suggested.lean` restates proved statements | C01 |
| §8.2, *In Tau Ceti:* line | the library's `GradedFrobeniusDuality` | perfect pairings, `q^d` similitude, Koszul sign; `det_mul_det = q^(d b_i)`; `even_finrank_self` needs `2 ≠ 0`, given by characteristic 0 | matches (a)–(e), except the determinant of (d) | C01 |

The rows of earlier reviews for untouched statements, the README's headline theorems among them, stand. Of the seeded sample, only §§0.1, 2.1 and 7.6 hold changed text: the rows above. §§0.2, 2.9, 2.12, 3.1, 3.4, 3.6, 4.3, 4.7, 5.6, 5.8, 6.1 and 6.5 are untouched and unaffected.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §7.6 | EtaleCohomologyFoundations §F.0.4 | yes | yes: a universal homeomorphism induces an étale equivalence, so `Fr^*` is invertible | `main` |
| §7.6 | EtaleCohomologyFoundations §0.8 | yes | yes: the canonical `Rf_!` | `main` |
| §7.6 | EtaleCohomologyFoundations §0.11 | yes | yes: smooth trace `Rf_!Λ(d)[2d] → Λ` | `main` |
| §7.6 | EtaleCohomologyFoundations §F.0.2 | yes | yes: finite étale torsors, quotients by finite groups | `main` |
| §7.6 | EtaleCohomologyFoundations §F.2.4 | yes | yes: base change for `Rf_!` | `main` |
| §7.6 | EtaleCohomologyFoundations §F.2.5 | yes | yes: `RΓ_c`, localization, group actions | `main` |
| §7.6 | EtaleCohomologyFoundations §F.2.5a | yes (this pull request) | yes: quotient exists, finite, quasi-projective; `H_c(X/Γ) ≅ H_c(X)^Γ` compatible with commuting `g` | supplier addition |
| §7.6 | EtaleCohomologyFoundations §F.2.7 | yes | yes: compact Künneth over a separably closed field | `main` |
| §7.6 | EtaleCohomologyFoundations §F.3 | yes | yes: finite `H^i_c`; degree bound with §F.3.0 | `main` |
| §7.6 | EtaleCohomologyFoundations §§F.4.4–F.4.6 | yes | yes: perfect `RΓ_c(X, ℤ_ℓ)`, derived reduction, rationalization, finite-group coherence | `main` |
| §7.6 | EtaleCohomologyFoundations §§F.10.1, F.10.2b | yes | yes: rational-point fixed loci; `q`-power pullback is geometric Frobenius | `main` |
| §7.6 | EtaleCohomologyFoundations §F.10.3 | yes | yes: perfect-complex trace and base change | `main` |
| §7.6 | EtaleCohomologyFoundations §F.10.4a | yes (this pull request) | yes: free action, `RΓ_c(X, ℤ/ℓ^ν)` perfect over `Λ[Γ]`, derived reduction, the `ℤ_ℓ` limit | supplier addition |
| §7.6 | InverseGaloisAndArithmeticFundamentalGroups §IG.0.T3 | yes | yes: trace formula for every power, compact supports, separated finite type over `𝔽_q` | `main` |
| §7.6 | SchemeAndStackFoundations §1.24 | yes | yes: `galois_descent_affine` for algebraic Galois extensions | `main`; the gluing is §7.6's own step |
| §7.6 | ReductiveGroups Layer 4 (§§4.2–4.3) | yes | yes: diagonalizable groups, closed-subgroup stability, tori | `main` |
| §8.1 | DeligneWeightsAndPurity §0.16 | yes | yes: (i) gives `det(φ)² = c^b` with `V′ = V`, (ii) the pairing `α ↔ c/α`, (iii) perfect `V_α × V_{c/α}` over `Ē`, generalized eigenspaces | `main`; the diff adds only the *In Tau Ceti* line, and Tau Ceti proves (a)–(c) directly |
| §8.2 | DeligneWeightsAndPurity §0.16 | yes | yes: (ii) reversed gives `det(1 − tF′) = det(F − ct)/det F`, i.e. (b); (i) gives `det F · det F′ = c^{b}`, i.e. (c); `E` of characteristic 0 in both | `main`; the diff adds only the *In Tau Ceti* lines |
| Layer 7 Dependencies, added sentence | the sections above | yes | yes | same list |
| Supplier contracts, added sentences | §§F.2.5a, F.10.4a, IG.0.T3, SchemeAndStackFoundations §1.24 | yes | yes; the descriptions match the sections | none |

- Source locators checked against the text: 14 (Dudas–Michel 13.1 (iii), 13.2–13.10; Serre-1977 Prop. 1, Prop. 2, Cor. 1, Prop. 3; Illusie–Zheng Thm. 3.2 (b), (c)). The README flags no locator as unverified.
- Library declarations opened at the pin: 34 names checked with `#check`, all found. `instIsTriangulatedClosed₂Heart_tauCeti` is the generated name of an anonymous instance. Source files read: Tau Ceti `Algebra/Module/Injective/PrincipalIdealRing.lean`, `Algebra/Module/Injective/Bidual.lean`, `Algebra/Module/DiscreteValuationRing/Injective.lean`, `CategoryTheory/Triangulated/TStructure/Heart.lean`, `LinearAlgebra/BilinearForm/Similitude.lean`, `LinearAlgebra/Graded/FrobeniusDuality.lean`, `LinearAlgebra/Determinant/Basic.lean`, `AlgebraicGeometry/Morphisms/Flat/Generic.lean`; Mathlib `RingTheory/Coalgebra/GroupLike.lean`, `RingTheory/Flat/TorsionFree.lean`, `CategoryTheory/Triangulated/TStructure/TExact.lean`.
- Probes: the three removed theorems close with one term each; both §8.1 statements are proved from the named theorems.
- Cross-roadmap citations resolved: 20 rows above. DeligneLusztigTheory (this pull request) cites §7.6 by name and does not restate it.
- Pins: the supplier contracts now state Mathlib `9a422c5` and Tau Ceti `f98bd9c`, which match `lake-manifest.json`.
- Elaboration of `Suggested.lean` with `lake env lean`: 4 `sorry` warnings, no error, no `set_option`, no sorried data. The elaborated types of `SimpleSubquotientsIn` and `exists_unique_torsion_subobject` keep their `Category` instance (universe-annotated), and the Layer 8 statements keep their field, module and finite-dimension instances.
- Dependency check: `depcheck: 37 roadmaps, 155 edges, 0 problem(s)`; no UPWARD or CYCLE line. All of the worker's automatic checks passed; the bare `import Mathlib` is form and not raised.
- Record: compared with the README at `2eed295`, the head removes or retitles 0 layers, 0 headings and 0 items. The two sentences removed from §§0.1 and 2.1 described the Lean declarations; the statements stay. No roadmap cites the removed Lean names.

Overlap check: read EtaleCohomologyFoundations (on `main` and in this pull request), LefschetzPencilsAndVanishingCycles and ClassicalAdicEtaleCohomology. EtaleCohomologyFoundations §§F.2.5a and F.10.4a own the compact-support quotient and free-action perfectness. This roadmap's §7.6 owns the Lefschetz-number statements, and DeligneLusztigTheory consumes them by name. A search of every roadmap for Lefschetz numbers of finite-order automorphisms, the Jordan formula and the stabilizer statement found no second owner. Nothing is shared.

Source independence: changed passages only. 7 passages compared with 3 sources: integrality and its route against Dudas–Michel Cor. 13.2; additivity, quotients and affine fibrations against 13.3, 13.6 and 13.8; the Jordan formula and free-action vanishing against Serre-1977 Prop. 2 and Cor. 1 and Illusie–Zheng 3.2 (c); connected groups against Serre Prop. 3 and Dudas–Michel 13.9. Nothing is shared beyond phrases the statements force: at most 9 words ("whose order is not a power of p") with Illusie–Zheng 3.2 (c), and 5 words with Dudas–Michel's proof of 13.2. The (d) and (a) routes differ from the sources' proofs. The largest share of the README's locators is [BBD-1982] (79 citations), as before. The diff adds a section, not a layer, so the arrangement was not compared again. Within §7.6 the order is the one the *Needs:* lines force, and it does not map one to one onto Dudas–Michel 13.1–13.10.

Research link: §7.6 states Deligne and Lusztig's 1976 Lefschetz-number theory (Prop. 3.3 integrality, Thm. 3.2 Jordan formula, Prop. 6.4 connected groups), which DeligneLusztigTheory Layer 1 uses to define and compute `R_T^G(θ)` and Green functions. This rests on the README, that consumer's text and Serre-1977 §2.

## Not verifiable

- [Deligne-Lusztig-1976] (Ann. of Math. 103): paywalled and not in the sources cache, so not read. Its numbering (Prop. 3.3, Thm. 3.2, Prop. 6.4) is corroborated by Serre-1977 Props. 1–3 and by Illusie–Zheng's proof of 3.2 (a).

## Source issues

- none

## For the human reviewers

- none
