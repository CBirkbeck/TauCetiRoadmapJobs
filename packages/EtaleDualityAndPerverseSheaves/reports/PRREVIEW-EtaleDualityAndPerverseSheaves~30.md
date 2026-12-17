# Review of EtaleDualityAndPerverseSheaves (pull request #6701 at 11b3c3e)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 325 changed lines since `ecfde0d`. The folder's `README.md` and `Suggested.lean` are byte-identical to the head the previous review read (`6e8ac8e`); what moved is `main`, merged into the branch, and two supplier sections this pull request adds to EtaleCohomologyFoundations (§§F.2.5a, F.10.4a), which were reworded. So the check was: the five statements of the new §7.6 recomputed, their sources reread at the locators, every supplier citation of §7.6 resolved at this head, the *In Tau Ceti:* names of §§0.1, 2.1, 8.1 and 8.2 opened at the pin, and the build and dependency check rerun. The mathematics of §7.6 holds and its citations still state what is used. Accepted with no finding; the previous review's three small corrections are not repaired and are raised again, with three format notes, none blocking. Nothing is left for a human to decide.

## C01 — `Suggested.lean` still states the two §8.1 theorems that the library theorems named in §8.1 prove

The change drops three statements from `Suggested.lean` because the pinned Tau Ceti proves them, and adds an *In Tau Ceti:* line to §8.1 (README line 7685). It keeps `form_similitude_det_alt` and `form_similitude_det_symm` (`Suggested.lean` lines 79 and 92) with `sorry`, so the file asks an implementer for what the README says is done. Reading the statements at the pin (Tau Ceti `LinearAlgebra/BilinearForm/Similitude.lean`): each conjunct is one of the named theorems after two routine steps, perfectness of the form from `B.Nondegenerate` and passage of the similitude to `K` (`compl₁₂_baseChange_eq_smul`). For the alternating statement these are `IsAlt.even_finrank`, `even_finrank_maxGenEigenspace_of_isAlt_of_compl₁₂_self_eq_smul` and `det_eq_pow_of_isAlt_of_compl₁₂_self_eq_smul`; for the symmetric one, `even_finrank_sub_finrank_maxGenEigenspace_of_compl₁₂_self_eq_smul`, `algebraMap_det_eq_neg_one_pow_mul_pow_of_compl₁₂_self_eq_smul` and `det_eq_neg_one_pow_finrank_sub_mul_pow_of_compl₁₂_self_eq_smul`. I decided this by reading the declarations, not by a completed proof.

Either drop the two theorems as the other three were dropped (adjusting the module docstring, the sentence of §8.1 that names them at line 7683, and line 21), or say in the docstring that they stay as an acceptance test of the extension-of-scalars form.

## C02 — In the integrality route of §7.6, "the trace" should be the alternating trace

The route of lefschetzIntegrality (README lines 7470–7471) says the trace of `(g⁻¹)^*` is the complex conjugate of the trace of `g^*` "and the latter is rational". Read degree by degree this asserts that each `tr(g^* | H^i_c(X))` is rational, which is not known for non-proper `X`: Serre-1977, in the remark after Proposition 1, says it is open for the individual groups. What the preceding sentence proves, and what `Lef(g, X) = Lef(g⁻¹, X)` needs, is rationality of the alternating sum. Writing "the alternating trace" in both places makes the sentence say what is proved.

## C03 — The description does not say that this folder's `Suggested.lean` loses three theorems

For this folder the description has only "EtaleDualityAndPerverseSheaves (1): Lefschetz numbers of finite-order automorphisms." The change also removes `uniformizerQuotient_selfInjective`, `finiteModule_eval_bijective` and `heart_abelian` from `Suggested.lean`, adds *In Tau Ceti:* lines to §§0.1, 2.1, 8.1 and 8.2, and sets the pins named in the supplier contracts to those of the manifest. One sentence would cover it, for example: "It also names the Tau Ceti declarations that realise §§0.1, 2.1, 8.1 and 8.2, drops from `Suggested.lean` the three statements the pinned Tau Ceti proves (§0.1's self-injectivity and biduality, §2.1's abelian heart), and updates the pins its supplier contracts state."

## N01 — §2.1's item (iii) is named by a generated instance name that no source file contains

`CategoryTheory.Triangulated.TStructure.instIsTriangulatedClosed₂Heart_tauCeti` (README line 1312) resolves at the pin, but it is the generated name of the anonymous instance `t.heart.IsTriangulatedClosed₂` in Tau Ceti's `CategoryTheory/Triangulated/TStructure/Heart.lean`. A reader who searches the source finds nothing, and the name can change with the toolchain. Describing it as that instance, with its file, would serve better.

## N02 — Untouched text: README §6.5, line 7019

The bullet naming EndoscopicTransferAndUnitaryTraceComparison and AutomorphicGaloisRepresentationsPartII stands under **Checks.** but checks nothing, and its label "contracting-hecke-trace-formula" after §AG2.1a matches no heading or target of that roadmap on `main`. It would sit better under `## Downstream consumers`, without the label.

## N03 — EtaleCohomologyFoundations §§F.2.5a and F.10.4a, which §7.6 cites, are added by #3027 as well

Both pull requests add these two ids to the same supplier; the second to merge renumbers its addition and its citations. The description already gives the order (#3027 no longer carries these files once this part is merged and `main` is merged there), so nothing changes in this folder.

## Questions for the author

- Statement (b) of lefschetzGroupActions, `Lef(g, X) = Lef(g, X^T)` for a torus commuting with `g`, is called "this roadmap's own formulation". Is it not the statement of Digne and Michel, *Representations of Finite Groups of Lie Type*, Proposition 10.15, which could be cited beside the route? I could not read that book or Deligne–Lusztig 1976 to confirm the number; it is not in Dudas–Michel §13 or in Serre-1977.

## Previous findings

The previous review (at `6e8ac8e`) raised no finding. Its small corrections C01–C03 and format notes N01–N02 are not repaired: the folder's two files are unchanged since that head. They are raised again above under the same numbers.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
| --- | --- | --- | --- | --- |
| §7.6 lefschetzIntegrality, sign of `Lef = −R_g(∞)` | left action `γ ↦ (γ⁻¹)^*`; diagonal entries `ζ_j`, `α_j` | `R_g = Σ ±ζα t/(1−αt) → −Σ ±ζ`; `−R_g(∞)` = alternating trace of `g^*` = `Lef(g⁻¹)` = `Lef(g)` | true; Dudas–Michel Cor. 13.2 has `R` with opposite sign, same value | none |
| lefschetzIntegrality, first Check | `𝔾_m`, `g = 1` | `Lef = 0 − 1 + 1 = 0`; `R_1 = q′t/(1−q′t) − t/(1−t)`, at `∞`: `−1 + 1 = 0` | true | none |
| lefschetzIntegrality, second Check | `x ↦ x⁻¹`, `p ≠ 2`, `p = 2` | `−1` on `H¹_c`, `+1` on `H²_c`: `Lef = 2`; fixed points `x² = 1`: two, or one when `p = 2` | true; `Lef = |X^g|` fails at `p = 2` | none |
| `Lef(g) = Lef(g⁻¹)`, route | finite-order `g^*` | eigenvalues roots of unity, inverse = conjugate; alternating sum rational | true for the alternating trace only | C02 |
| lefschetzDevissage (a), finite `X` | two points swapped | `H⁰_c` permutation module, trace `0` = fixed points; identity: `2` | true (Dudas–Michel Cor. 13.4) | none |
| lefschetzDevissage (c), Check | `μ₂` on `𝔾_m`, `p ≠ 2` | `Lef(−1) = Lef(1) = 0` (connected group); `½(0 + 0) = 0 = Lef(1, 𝔾_m)` | true | none |
| lefschetzDevissage (d), Check | `ℤ/p` translating `𝔸¹` | only `H²_c`, trivial action: `Lef(γ) = 1 ≠ 0`, order a `p`-power | correct negative control | none |
| lefschetzDevissage (d), route | `C = C_ℓ × C_ℓ′` | projective over a product of local rings `(𝒪_i/ℓ^ν)[C_ℓ]` is free; `γ_ℓ ≠ 1` permutes basis freely, trace `0` | closes | none |
| lefschetzJordanFormula, route | image of `g` in `⟨g⟩/Θ` of order `p^a` | then `g^{p^a} ∈ Θ`, and `⟨g^{p^a}⟩ ∋ g_{p′}`: contradiction with `g_{p′} ∉ Θ` | closes; (d) applies | none |
| lefschetzJordanFormula, Checks | inversion `p ≠ 2`; translation | `Lef(1, {±1}) = 2 = Lef(g, 𝔾_m)`; `Lef(g, 𝔸¹) = 1` against `Lef(1, ∅) = 0` | true | none |
| finitelyManyStabilizers, Checks | `t·(a,b) = (ta, t²b)`; `𝔾_a²` on `𝔸²` | stabilizers `𝔾_m`, `μ₂`, `1`; `(s,u)` with `s + au = 0`, a line depending on `a` | three; infinitely many for the non-diagonalizable group | none |
| finitelyManyStabilizers, generic fibre | quotient of `K[M]` | images of `χ_m` group-like, distinct ones independent, so the ring is `K[M/N]` | closes with `linearIndepOn_isGroupLikeElem` | none |
| lefschetzGroupActions (b) | `𝔾_m` on `ℙ¹`, `g = 1`; choice of `t` | `Lef(1, ℙ¹) = 2 = |{0, ∞}|`; stabilizer `∋ g_{p′}t` contains `T`, hence `g_{p′}`; `(gt)_{p′} = g_{p′}t` | true | none |
| lefschetzGroupActions (c) | `𝔸^d → pt`; `d = 0` | `H^{2d}_c = ℚ̄_ℓ(−d)`, `Lef(g, 𝔸^d) = 1 = Lef(1, pt)`; shift `2d` even | true (Dudas–Michel 13.7 (iii), 13.8) | none |
| §§0.1, 2.1 *In Tau Ceti:* lines | signatures at the pin | `quotient_self`: `I ≠ ⊥` over a PID domain; `of_injective_of_finite`: Noetherian, self-injective, finite; heart instance for every `t` | match the removed theorems | N01 |
| §8.1 line against `Suggested.lean` | both `form_similitude_det_*` | each conjunct is a named library theorem after perfectness and base change | restates proved statements | C01 |
| §8.2 line | `finrank_eq`, `det_mul_det` | `i + j = 2d` gives equal ranks; `det F_i · det F_j = q^(d·b_i)` | match (a), (c) | none |

Of the seeded sample, §§2.1 and 7.6 hold changed text (rows above); §§0.7, 2.5, 2.7, 2.10, 3.4, 3.6, 4.4, 4.7, 5.2, 5.4, 6.1, 6.2 and 6.4 are untouched and unaffected. The README flags no locator as unverified.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §7.6 | EtaleCohomologyFoundations §F.0.4 | yes | yes: topological invariance, so `Fr^*` is invertible | unchanged since `6e8ac8e` |
| §7.6 | EtaleCohomologyFoundations §§0.8, 0.11 | yes | yes: proper supports; smooth trace | unchanged |
| §7.6 | EtaleCohomologyFoundations §F.0.2 | yes | yes: finite étale torsors | unchanged |
| §7.6 | EtaleCohomologyFoundations §§F.2.4, F.2.5, F.2.7 | yes | yes: base change, `RΓ_c` and localization, Künneth | unchanged |
| §7.6 | EtaleCohomologyFoundations §F.2.5a | yes (this pull request) | yes: quotient finite and quasi-projective, `H_c(X/Γ) ≅ H_c(X)^Γ` compatible with commuting `g` | reworded since `6e8ac8e`: now every commuting `g`, wider than the use |
| §7.6 | EtaleCohomologyFoundations §F.3 | yes | yes: finiteness; range with §F.3.0 | unchanged |
| §7.6 | EtaleCohomologyFoundations §§F.4.4–F.4.6 | yes | yes: perfect `RΓ_c(X, ℤ_ℓ)`, rationalization, group actions | unchanged |
| §7.6 | EtaleCohomologyFoundations §§F.10.1, F.10.2b, F.10.3 | yes | yes: fixed points, Frobenius comparison, perfect-complex traces | unchanged |
| §7.6 | EtaleCohomologyFoundations §F.10.4a | yes (this pull request) | yes: `RΓ_c(X, ℤ/ℓ^ν)` perfect over `Λ[Γ]`, reductions, `ℤ_ℓ` limit | route of the limit clause rewritten since `6e8ac8e`; statement the same |
| §7.6 | InverseGaloisAndArithmeticFundamentalGroups §IG.0.T3 | yes | yes: every power, compact supports, separated finite type over a finite field | reread |
| §7.6 | SchemeAndStackFoundations §1.24 | yes | yes: Galois descent of affine schemes; the gluing is §7.6's own step | heading reread |
| §7.6 | ReductiveGroups Layer 4 (§§4.2–4.3) | yes | yes: diagonalizable groups, closed subgroups, tori | §4.2 reread; unchanged |
| §§8.1, 8.2 | DeligneWeightsAndPurity §0.16 | yes | yes; the diff adds only *In Tau Ceti:* lines | unchanged |

- Source locators checked against the text: 14. Dudas–Michel 13.1 (iii), 13.2–13.10 (Dudas-Michel-2015 lines 2569–2692); Serre-1977 Propositions 1–3, Corollaire 1 and the remark after Proposition 1 (lines 119–166); Illusie–Zheng Theorem 3.2 (b), (c) (Illusie-Zheng-2013 lines 796–822).
- Library declarations opened at the pin: the 34 names of the added lines found in the pinned sources; ten checked with `#check`, among them the generated instance name of N01 and the three ι-named heart theorems. `AlgebraicGeometry.Scheme.Hom.exists_dense_open_flat`, `linearIndepOn_isGroupLikeElem` and `Module.Flat.torsion_eq_bot` are where §7.6 says.
- Cross-roadmap citations resolved: the rows above, at this head. DeligneLusztigTheory (this pull request) cites §7.6 by statement name and does not restate it.
- Elaboration of `Suggested.lean`: four `sorry` warnings, no error; no `set_option`, no sorried data. Pins named in the supplier contracts equal those of the manifest (Mathlib `9a422c5`, Tau Ceti `f98bd9c`).
- Dependency check: `depcheck: 39 roadmaps, 141 edges, 0 problem(s)`; no UPWARD or CYCLE line. All automatic checks passed.
- Record: against the README at `ecfde0d` the head removes or retitles no layer, heading or item; the two sentences removed in §§0.1 and 2.1 only named the dropped Lean declarations.
- Description: the folder's two files equal those of #3027 as fetched on 16 December, as the description says; no file outside the pull request's ten folders changes.

Overlap check: read EtaleCohomologyFoundations (at this head), LefschetzPencilsAndVanishingCycles and ClassicalAdicEtaleCohomology. EtaleCohomologyFoundations §§F.2.5a and F.10.4a own the quotient and free-action statements; §7.6 owns the Lefschetz-number statements and DeligneLusztigTheory consumes them. #6792 adds §§5.11–5.12 to this roadmap and merges cleanly. Nothing is shared.

Source independence: changed passages only. 7 passages compared with 3 sources (integrality and its route with Dudas–Michel Cor. 13.2; additivity, quotients, fibrations with 13.3, 13.6, 13.8; the Jordan formula and free actions with Serre-1977 Prop. 2, Cor. 1 and Illusie–Zheng 3.2), none shared beyond phrases the statements force (at most 9 consecutive words, "whose order is not a power of p"). Largest share [BBD-1982], 79 of 744 bracketed citations. The diff adds no layer, so the arrangement was not compared.

Research link: §7.6 states the Lefschetz-number theory of Deligne and Lusztig (1976: integrality, Jordan formula, connected groups), as presented by Serre (1977) and Illusie–Zheng (2013); DeligneLusztigTheory Layer 1 uses it for `R_T^G(θ)` and Green functions. Rests on the README and on Serre-1977 §2.

Scope: mainstream mathematics — the added §7.6 states results of Deligne–Lusztig, Ann. of Math. 103 (1976) (venue read from Serre's and Illusie–Zheng's bibliographies), Serre, Séminaire Bourbaki exp. 487, 1977 (Numdam header read), and Illusie–Zheng, IMRN 2013 (arXiv v3 read; venue from the README). No cited work is the pull request author's.

## Not verifiable

- [Deligne-Lusztig-1976]: paywalled, not in the sources cache. Its numbering (Prop. 3.3, Thm. 3.2, Prop. 6.4) is corroborated by Serre-1977 Propositions 1–3 and by Illusie–Zheng's proof of 3.2 (a).
- The published (IMRN) numbering of Illusie–Zheng was not compared with arXiv v3, the version the README links.

## Source issues

- none

## For the human reviewers

- none
