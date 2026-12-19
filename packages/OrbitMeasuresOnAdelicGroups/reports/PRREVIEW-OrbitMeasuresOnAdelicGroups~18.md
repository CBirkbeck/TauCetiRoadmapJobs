# Review of OrbitMeasuresOnAdelicGroups (pull request #7167 at 43ce76d)
Folder: `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/OrbitMeasuresOnAdelicGroups/`
**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `1821bbe`, which was accepted, so this round read the pull request's title and description against this head and the passages of the other folders that changed since and that cite this roadmap. Accepted: no finding. The description now states that `Suggested.lean` gains `normOne_ideleClass_volume` and why `τ(G_m) = 1` is not stated, and every sentence of it about this roadmap agrees with the head. One format note is carried over, not blocking; one fact is left for the human reviewers, about the other open pull request that rewrites this README.

## N01 — 3.4a does not name its Lean statement

Section 4.1 says which of its clauses are stated in `Suggested.lean` and under which names; 3.4a *tamagawa-multiplicative-group* has no such sentence for `normOne_ideleClass_volume`, so the README never mentions the name. One sentence after the statement would match 4.1: the volume is stated in `Suggested.lean` as `normOne_ideleClass_volume`, through a fundamental domain of `F^×` in the ideles and the slab `1 ≤ |x| ≤ e`.

## Previous findings

The review of `1821bbe` had no finding (no R-numbered remark). Its two other remarks:

- C01 — repaired: the description now reads "In OrbitMeasuresOnAdelicGroups, `Suggested.lean` gains the theorem `normOne_ideleClass_volume`, which states that volume for `TauCeti.GlobalNumberFields.ideleHaar` through a fundamental domain of `F^×` in the ideles".
- N01 — not repaired: the README at this head does not contain the name `normOne_ideleClass_volume`; written again above as a format note.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| Description and 3.4a: norm-one idele classes have volume `‖d_F‖^{1/2}κ_F = 2^{r_1}(2π)^{r_2}hR/w` for the unit-mass `d^×x` | `ℚ`; `ℚ(i)` | `ℚ`: 1 vs 2·1·1/2 = 1. `ℚ(i)`: 2·(π/4) = π/2 vs 2π·1·1/4 = π/2 | holds | none |
| AnalyticNumberTheoryPartII §5.21j as cited by the new text: `(‖d_F‖^{1/2}κ_F)^{−1}d^×x` gives the norm-one classes mass 1 | `ℚ(i)`, against 3.4a | (π/2)^{−1}·(π/2) = 1 | consistent with 3.4a | none |
| AnalyticNumberTheoryPartII §5.11, new sentence: Wright's measure on the torus is half of `(‖d_F‖^{1/2}κ_F)^{−2}d^×t₁d^×t₂` | `‖t₁‖ = λμ`, `‖t₂‖ = μ/λ` | Jacobian of (log λ + log μ, log μ − log λ) is 2, so `d^×‖t₁‖d^×‖t₂‖ = 2·d^×λd^×μ`; factor `(2‖d_F‖κ_F²)^{−1}` | consistent with the volume of 3.4a | none |
| New consumer entry of AnalyticNumberTheoryPartII for this roadmap (§5.3f at 2.6; §§5.3h, 5.3j, 5.3k at 3.4a) | this README's Dependencies of Layers 2 and 3 | Layer 2 Dependencies cite §5.3f; Layer 3 Dependencies cite §§5.3h, 5.3j and 5.3k with the same glosses | true | none |

The rows for the statements of the folder itself stand as in the previous review, of `1821bbe`: the folder is unchanged.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.4a *tamagawa-multiplicative-group* | AnalyticNumberTheoryPartII §5.3j (this head) | yes | yes: `𝒪_v^×` mass 1, the local zeta integrals | since `1821bbe` the section gained only a line naming the Tau Ceti declarations |
| Conventions; Layer 3 Dependencies | AdelicAlgebraicGroups §0.4 / §§2.1, 2.4 (this head) | yes | yes | §0.4 changed only in its line naming the Tau Ceti declarations |

- The pull request's text against the head: title and every sentence on this roadmap agree with it (the 3.4a volume, `τ(G_m) = 1` unchanged, the one added declaration, no heading removed, no supplier added or dropped: the diff against `main` only reorders `§§5.3j, 5.3h` in the Conventions). The sentences on the consumer list of AnalyticNumberTheoryPartII and on AdelicAlgebraicGroups §0.4 naming Tau Ceti declarations agree with the head.
- Library declarations opened at the pin, all present: Tau Ceti `GlobalNumberFields.ideleHaar`, `isHaarMeasure_ideleHaar`, `ideleHaar_eq_map_prod_restrictedHaar`, `ideleHaar_preimage_mixedSpace_prod_integralUnits` (Ideles/Haar.lean), `map_infiniteIdeleHaar` (Ideles/InfiniteHaar.lean), `mixedMultHaar_eq_withDensity`, `IdeleClassGroup.isCompact_normOne`, `unitsHaar_eq_smul_unitsFormMeasure`.
- Source locators: none checked this round; the seeded targets 2.6, 3.4a and 4.1 lie outside the change (the folder is unchanged).
- Elaboration: `lake env lean` on `Suggested.lean` gives three `declaration uses sorry` warnings (lines 95, 110, 127) and nothing else.
- Dependency check: `depcheck: 51 roadmaps, 179 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`. Automatic checks: all passed. No layer, item or id of the README at the merge base is removed or retitled.
- Changes outside the folder: all lie in the folders the pull request owns (AdelicAlgebraicGroups, AnalyticNumberTheoryPartII, ArithmeticGaloisRepresentations, AutomorphicLFunctionsAndLocalFactors, GlobalFields, GrossZagierAndArithmeticHeights); none elsewhere, and the family's index files are untouched.
- Overlap facts: #3027 also changes this README and `Suggested.lean` and conflicts with this head; the description's merge-order block states that whichever merges second is rebased onto the first. No id is dropped or added twice.

Overlap check: read AdelicAlgebraicGroups (main and this head), HermitianFormsAndLattices (main) and FiniteReductiveGroups (main), as in the previous review; the idele measure `d^×x` is owned by AnalyticNumberTheoryPartII §5.3j and taken from there by AdelicAlgebraicGroups §0.4 and by this roadmap; `τ(G_m) = 1` is owned here (3.4a) and consumed by HermitianFormsAndLattices; nothing else is shared.

Source independence: changed passages only; the folder has no changed passage, so 0 passages were compared this round. The largest share stays Oesterle1984's (14 of 31 citations of printed sources, as counted earlier); contents not compared, since no layer is added, removed or reordered.

Research link: 3.4a's `τ(G_m) = 1` is the base case of the Tamagawa computations of Weil (1961) and Oesterlé (1984, I.5.14), which HermitianFormsAndLattices uses for `τ(U(V)) = 2` and Siegel's main theorem; its totally complex form is used in Alpöge's formal proof (2026). This rests on the README and Oesterle1984.

Scope: mainstream mathematics — the change adds no section, target or source (it is a renormalisation). The headlines rest on Tate's thesis (Academic Press, 1967), Oesterlé, Invent. Math. 78 (1984), Sansuc, J. reine angew. Math. 327 (1981), and Steinberg (1965). The venues are as the README gives them; Oesterlé's printed running heads were read in the cached text.

## Not verifiable

- Tate 1950, §§4.3–4.4 (the gloss of 3.4a that Tate's measure is `|d_F|^{−1/2}d^×x`): the book is not among the texts held for this roadmap, and I did not look elsewhere. The gloss agrees with AnalyticNumberTheoryPartII §5.3j at this head.
- The description is quoted to this review up to a cut; what follows the cut was not read.

## Source issues

- none

## For the human reviewers

- #3027 also rewrites this README and `Suggested.lean`, and its head keeps the former normalisation (volume `κ_F` for Tate's measure). Whichever of the two merges second must carry the `|d_F|^{1/2}` change of 3.4a and the new theorem through its rebase.
