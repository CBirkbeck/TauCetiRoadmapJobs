# Review of NeronModelsAndSemistableAbelianVarieties (pull request #9849 at 01b9836)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 94 changed lines since `ece7efb`. The change adds §2.11 to Layer 2, the congruence filtration of a smooth separated group scheme over a local noetherian ring complete for a nonunit `w`, plus one Dependencies line and one downstream-consumer entry. I checked every clause of 2.11, its route, its five Checks, the Mathlib and Tau Ceti declarations it names at the pins, its supplier citation, and how CrystalsAndSyntomicWindowsPartVII uses it, and found nothing that blocks. It is accepted with three small corrections, none blocking: the ten Layer 2 units whose fingerprints the new Dependencies line changes are unclassified; 2.11 repeats what §1.13 (added by the NeronModelsAndHeights pull request) states about `ω_G` and `Lie(G)`; and clause (ii) does not need separatedness. There are no format notes and nothing is left for a human to decide.

## C01 — The ten Layer 2 units whose fingerprints the change alters are unclassified, and all ten are editorial

A section's fingerprint includes its layer's Dependencies paragraph. So the line added there for 2.11 (README line 1036) changes the fingerprints of the Layer 2 unit and of 2.1–2.9. The pull request has no file under `goals/fingerprint-changes/`, and the content repository's goals workflow fails while a changed section is unclassified. None of the ten units requires anything new: the added line names only what the new 2.11 needs, and a new section needs no entry. So each is `editorial`. Repair: `tauceti-roadmap fingerprints --pr 9849 --kinds FILE`, with the ten entries marked editorial.

## C02 — 2.11 repeats the finite freeness and base change of `ω_G` and `Lie(G)` that §1.13 states over any base

The NeronModelsAndHeights pull request comes earlier in the description's shared-folder order, and it adds §1.13, "The Lie bundle of a smooth group scheme", to Layer 1 of this roadmap: `Lie(G/S) = Hom(ω_G, O_S)`, finite locally free, compatible with every base change. Once both pull requests merge, the roadmap also contains 2.11. At lines 926–929, 2.11 defines `Lie(G) = Hom_R(ω_G, R)` again and asserts that `ω_G` is finite free. In the routes of the discrete-valuation case and of (v) (lines 968–970 and 975–977), it re-derives the base change of `ω_G` from Mathlib's `KaehlerDifferential.tensorKaehlerEquiv`. Nothing here is false: on `S = Spec R` the two definitions agree. CrystalsAndSyntomicWindowsPartVII already cites §1.13 for this base change in its 2.8. After the rebase, 2.11 could take `ω_G`, `Lie(G)` and their base change from 1.13 and add 1.13 to its *Needs:* line, so that the roadmap defines the Lie module once. Either form is acceptable.

## C03 — Clause (ii) of 2.11 holds for every group scheme; the separatedness its statement and route invoke is not needed

Take two points `y, z : Spec R → X` of any scheme that agree modulo `w`. They send the closed point to the same point. Because `Spec R` is local, both factor through any affine open containing that point. If they also agree modulo every `wⁿ`, they are equal, because `R` is `w`-adically Hausdorff. The same argument shows that the glued limit does not depend on the chosen open, and that the `G_j` meet in the unit.

So line 935 ("holds for every separated group scheme over a local ring complete for a nonunit `w`, smooth or not") could drop "separated". The route of (ii) at line 957 ("separatedness makes the glued point independent of the open") could drop the separatedness step. This would also widen the completeness that CrystalsAndSyntomicWindowsPartVII 2.2(d) takes from this clause. No stated result is affected.

## Verified sound

| statement | instances tried | values computed on each side | result |
|---|---|---|---|
| 2.11(i) `G(R) → G(R/wʲ)` onto | `𝔾_m/ℤ_p`, `j = 1`; non-smooth `μ_p/ℤ_p`, `j = 2` | `ℤ_p^× → 𝔽_p^×` onto; `μ_p(ℤ_p) = {1}` but `μ_p(ℤ/p²)` has `p` points: smoothness needed | holds |
| 2.11(ii) completeness, `⋂ G_j = 1` | `𝔾_a/ℤ_p`, `x_n = Σ_{k<n} p^k`; `w = 0` | limit `1/(1−p)`, `x − x_n = pⁿ/(1−p) ∈ pⁿℤ_p`; `w = 0`: `G_j = 1` | holds; separatedness unused (C03) |
| 2.11(iii), `1 ≤ i ≤ j` | `GL_2/ℤ_p`, `i = j = 1`; `𝔾_m/ℤ_p`, `j = 1`, `i = 2` | `\|G_1/G_2\| = p⁴ = \|gl_2 ⊗ 𝔽_p\|`, commutator `≡ 1 + p²[A,B]`; `p` odd: `ℤ/p²` on both sides | holds |
| 2.11(iii), `i > j` excluded | `𝔾_m/ℤ_2`, `j = 1`, `i = 2` | `(ℤ/8)^× ≅ (ℤ/2)²` versus `2ℤ_2/8ℤ_2 ≅ ℤ/4` | hypothesis needed, as stated |
| 2.11(iii), DVR form | `𝔾_m/ℤ_p` | `G_j/G_{j+1} ≅ 𝔽_p = Lie(𝔾_{m,𝔽_p}) ⊗ pʲ/pʲ⁺¹` | holds |
| 2.11(iii), ideal form | `R = ℤ/p²`, `𝔦 = (p)`, `𝔧 = 0`; `R = ℤ/8`, `𝔦 = (2)` | `1 + pℤ/p² ≅ ℤ/p = 𝔦`; `ℤ/8`: `𝔦² = (4) ⊄ 0`, excluded | holds |
| 2.11(iv) `n` invertible bijective on `G_1` | `𝔾_m/ℤ_3`, `n = 2, 3`; `𝔾_m/ℤ_2`, `n = 2` | `n = 2`: binomial square roots; `n = 3`: image `1 + 9ℤ_3`; `ℤ_2`: `−1` in kernel | holds; invertibility needed |
| 2.11(v) naturality | `ℤ_p → ℤ_p[√p]`, `w = p`, `w′ = π`, `𝔾_m`, `i = j = 1`; `f = φ^d` on `k[[u]]` | `1 + pa = 1 + π(πa) ↦ 0`; formula `ℓ ⊗ pa ↦ ℓ′ ⊗ π²a = 0`; `φ^d(u) = u`, local | agree |
| Check 1: `G_1 = E₁(K)` | Néron model of `E` over complete DVR | `G_1 ⊆ M⁰(R)` (identity lies in `M⁰_k`), equal to 2.6's `ker(M⁰(R) → M⁰_k(k))` | true |
| Check 2: `𝔾_m` comultiplication | `t = x − 1` | `(t+1)⊗(t+1) − 1 = t⊗t + t⊗1 + 1⊗t`; `p^{2j}ab ∈ p^{j+1}` | true |
| Check 3: constant `ℤ/2` | `Spec R`, `Spec R/wʲ` connected | `G(R) = G(R/wʲ) = ℤ/2`, `G_j = 1`, `Lie = 0` | true |
| Check 4: `(iv)` fails at `n = 2`, `ℤ_2` | `−1 = 1 − 2` | `−1 ∈ 1 + 2ℤ_2`, `(−1)² = 1` | true |
| Check 5: `i ≤ j` | `p` odd and `p = 2`, `j = 1`, `i = 2` | `p²ab ≢ 0 mod p³`; `ℤ/p²` both sides; `{1,3,5,7}` exponent 2 versus `ℤ/4` | true |
| Neighbours paragraph | RG2.0.3, RG2.3.7, HeightsRationalPointsAndObstructions §1.15b, `congruenceQuotientEquiv` | each read: affine/local-field quotients; affine reduction onto; commutative formal chart; Hopf case, `J ≤ I`, `I·I ≤ J` | accurate |
| Downstream entry (lines 4298–4300) | consumer 2.2(d), 2.8(a) | 2.2(d) cites (ii); 2.8(a) cites (ii), (iii), (v) | true |
| Dependencies line 1036 | 2.11's *Needs:* | only roadmap needed: SchemeAndStackFoundations §3.8 | true |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.11 | SchemeAndStackFoundations §3.8 | yes, on main | yes: `Ω¹_{G/S} ≅ f^*e^*Ω¹_{G/S}` for every group scheme; 2.11 uses `ω_G = e^*Ω¹` | already in this roadmap's supplier contracts |
| 2.11 (neighbours) | ReductiveGroupsPartII §RG2.0.3 | yes, on main | yes, as described (*smooth-model-congruence-quotients*) | not a need |
| 2.11 (neighbours) | ReductiveGroupsPartII §RG2.3.7 | yes, on main | yes (*smooth-model-reduction*) | not a need |
| 2.11 (neighbours) | HeightsRationalPointsAndObstructions §1.15b | yes, on main | yes, as described | not a need |

Downstream use: CrystalsAndSyntomicWindowsPartVII 2.8(a) (Lang's theorem on congruence levels over `k[[u]]`), 6 clauses: `R = k[[u]]` local noetherian `u`-complete → 2.11 standing hypotheses; levels → 2.11's `G_𝔦`; graded pieces → 2.11(iii), `i = 1`; action of `G(φ^d)` → 2.11(v), `f = φ^d`; completeness → 2.11(ii); `Lie(G ×_O R) = Lie(G) ⊗_O R` → §1.13 (NeronModelsAndHeights addition).

- Library declarations opened at the pins (6, each as 2.11 describes): Mathlib `AlgebraicGeometry.SpecToEquivOfLocalRing` (`AlgebraicGeometry/Stalk.lean`), `Algebra.FormallySmooth.exists_mkₐ_comp_eq_of_isAdicComplete` (`RingTheory/Smooth/AdicCompletion.lean`), `KaehlerDifferential.exact_kerCotangentToTensor_mapBaseChange` (`RingTheory/Kaehler/Basic.lean`), `Algebra.FormallySmooth.iff_split_injection` (`RingTheory/Smooth/Basic.lean`), `KaehlerDifferential.tensorKaehlerEquiv` (`RingTheory/Kaehler/TensorProduct.lean`); Tau Ceti `TauCeti.HopfAlgebra.congruenceQuotientEquiv` (`Algebra/AlgebraicGroup/CongruenceSubgroup/Quotient.lean`).
- Placement and numbering: 2.11 is a `###` heading like 2.9, placed after 2.9's last Check and before Layer 2's Examples. It skips 2.10, which the README already writes ("§§2.6–2.10", "its §2.10") and which NeronModelsAndHeights, earlier in the shared-folder order, adds. Diff: 94 insertions, 0 deletions. The added lines contain no hidden characters, HTML, links or gap wording.
- Duplication by object (main and open heads): nearest are RG2.0.3 (affine), HeightsRationalPointsAndObstructions §1.15b (commutative, formal chart), CrystalsAndSyntomicWindowsPartIII §2.2(c) (square-zero ideal, tangent basis), RelativeJacobiansAndIntegralCurveModels §4.1 (reduction onto, henselian DVR) and NeronModelsAndHeights' §1.13 (C02). None of them states 2.11.
- Overlap check: read AbelianSchemesAndArithmeticModuli (main and the heads of the open pull requests that change it), FaltingsFinitenessAndIsogenyTheorems, ArithmeticGaloisRepresentations; nothing shared with 2.11. Other open pull requests changing this README (#8589, #8864, NeronModelsAndHeights, NeronModelsAndHeightsPartII) are ordered before this one in the description; none adds a 2.11.
- Dependency check: `depcheck: 162 roadmaps, 1121 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against ece7efb6978e (CYCLE, UNRESOLVED and HELD block)`. Supplier gaps: 0.
- My own run of the gate did not pass it the list of the pull request's own roadmap folders, so it reports the three CrystalsAndSyntomicWindowsPartVII files as changes outside the folder. That folder is the pull request's own; every other count is 0.
- Elaboration: `lake env lean` on `TauCetiRoadmap/NeronModelsAndSemistableAbelianVarieties/Suggested.lean`, which the change leaves alone, gives four `declaration uses sorry` warnings and nothing else. The headline theorems (`LocalExistence`, `DedekindExistence`, `GoodIsogeny`, `EquationGoodComparison`) are untouched.
- Seeded sample: the fifteen sampled targets lie outside the passages the change adds or affects (no old section cites 2.11 or depends on the new list lines). Filed text: none found.

Source independence: changed passages only. 2.11 and its two list lines cite no external source, so I compared 6 of their passages with the four nearest texts: Tau Ceti's congruence-quotient module docstring, ReductiveGroupsPartII RG2.0.3, HeightsRationalPointsAndObstructions §1.15b and CrystalsAndSyntomicWindowsPartIII §2.2(c). Nothing is shared beyond formulas. No layer is added, removed or reordered, so the arrangement was not compared.

Research link: Néron models and their reduction theory (Bosch–Lütkebohmert–Raynaud 1990; Grothendieck, SGA 7 I, 1972) supply the Tamagawa factors and monodromy used in Birch–Swinnerton-Dyer. The added 2.11 serves the function-field BSD programme through Lang's theorem on congruence levels in CrystalsAndSyntomicWindowsPartVII 2.8. Rests on the README's Summary and References and on that consumer section.

Scope: mainstream mathematics — 2.11 is the standard congruence filtration of a smooth group scheme. Its square-zero case over a field is Milne, Algebraic Groups (Cambridge University Press, 2017), 12.5, as RG2.0.3 and Tau Ceti cite. The roadmap's headline source is Bosch–Lütkebohmert–Raynaud, Néron Models (Springer, 1990). Both venues verified on publisher and catalogue pages.

## Not verifiable

- The refereed texts for the non-affine form of 2.11 were not opened. 2.11 carries no source locator, which the rule for a supplier addition allows, so it was checked against its own route and the cited declarations.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- none
