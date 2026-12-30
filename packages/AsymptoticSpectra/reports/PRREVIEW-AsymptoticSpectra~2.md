# Review of AsymptoticSpectra (pull request #10399 at ac14a91)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 10 changed lines since `f9e444c`. The identification with Tau Ceti’s fractional chromatic number is correct, including empty graphs; §§2.3–2.4, their suppliers, the affected Lean signatures and the editorial fingerprint classification were checked. No finding remains; there are two small corrections and two format notes, including three inherited remarks for separate work. One survey locator remains unverified for the human reviewers.

## C01 — The Lean signatures still use the local definition that §2.3 now replaces

A reader following the new library reference still finds a separate implementation in the acceptance test. In `TauCetiRoadmap/AsymptoticSpectra/README.md`, lines 478–480, “stands for `Gᶜ.fractionalChromaticNumber` here, in 2.4 and in `Suggested.lean`” does not describe `TauCetiRoadmap/AsymptoticSpectra/Suggested.lean`: line 294 still defines the infimum locally, and lines 301, 310 and 316 use it; the file imports only Mathlib.

This is a synchronization correction, not a different mathematical target: a Lean probe proved `fracCliqueCover G = Gᶜ.fractionalChromaticNumber` for every finite vertex type, without additional hypotheses or admissions. Import `TauCeti.Combinatorics.SimpleGraph.Coloring.Fractional.Basic`, state those three targets using its value on the complement, and remove the redundant local definition while keeping its mathematical description in the README.

## C02 — Untouched text: the ownership paragraph of README.md points to the capacity theorem for a theta value

The citation at `TauCetiRoadmap/AsymptoticSpectra/README.md`, lines 818–819, still places `ϑ(C₅) = √5` in LovaszThetaFunction §5.3. On main, `TauCetiRoadmap/LovaszThetaFunction/README.md`, line 460, §5.3 states `Θ(C₅) = √5`; §4.1, line 332, gives the odd-cycle theta formula and its pentagon value. The earlier C01 is not repaired. In a separate pull request, change the middle citation from 5.3 to 4.1, or name the capacity statement instead; this change need not touch it.

## N01 — Untouched text: README.md’s Checks and references retain drafting commentary

The earlier N01 is not repaired: “checked on 17³ sampled triples” (§1.1, line 187), “all fields checked on the 27 polynomials” (§1.3, line 304), “no source read proves it” (§2.4, line 534), and “Not consulted” (References, lines 936–938) remain. A separate editorial change could state the facts and source roles without the drafting history.

## N02 — Untouched text: README.md’s spectral-point convention omits the unit law from its explanation

The earlier N02 is not repaired: “From additivity and monotonicity” in Conventions, line 51, also uses `φ 1 = 1` to obtain `φ n = n`. The surrounding definition supplies that law, so the mathematics is unchanged; “From the defining laws” would be precise in a separate editorial change.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §2.3 complement identification; C01 | Empty graph, K₁, edgeless E₂, K₂, C₅ | Local cover and native χ_f(complement): respectively 0, 1, 2, 1, 5/2 on both sides | General equality also proved in Lean | C01: synchronize signatures |
| §2.3 support condition | E₂, whole-set weight 1; singleton weights 1 | Whole-set cover totals 1 but fails clique/independent support; singleton cover totals 2 and satisfies both definitions | Wrong model excluded by both | None |
| §2.3 `fracCliqueCover_spec` | Empty graph; C₅ with edge weights and vertex weights 1/2 | Empty primal = dual = 0; C₅ primal 5·1/2 = dual 5·1/2 = 5/2 | Attainment and dual values agree | None |
| §2.3 spectral point | K₁, C₅ ⊔ K₁, C₅ ⊠ C₅; E₂ ≼ C₅ ≼ E₃ | Unit 1; sum 7/2 = 5/2+1; product 25/4 = (5/2)²; monotonicity 2 ≤ 5/2 ≤ 3 | Same values for native definition | None |
| §2.4 asymptotic rank and spectral maximum | Empty graph, K₂, E₂; powers n ≥ 1 | R(Gⁿ) = 0, 1, 2ⁿ; root limits and spectral maxima = 0, 1, 2; χ_f(complement) = 0, 1, 2 | Both conclusions agree | None |
| §2.4 finite-power comparison | C₅ and C₅ ⊠ C₅ | Integral covers 3 and 8; fractional covers 5/2 and 25/4; 3 > 5/2, 8 > 25/4 | Integral and fractional quantities distinguished | None |
| C02 theta versus capacity citation | C₅ | §4.1: 5(1+√5)/(5+√5) = √5; §5.3: Θ(C₅) = √5 | Same numerical value, different named invariant | C02, separate work |
| N02 explanatory wording | Zero map on ℕ; identity spectral point | Zero map: φ(1)=0 ≠ 1; identity: φ(2)=2 | Unit law is needed and already assumed | N02, separate work |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.3 | ConvexAnalysisAndDuality 5.3 | Yes, README.md:930 on main | Yes | Feasible bounded standard-form LP has attained primal and dual optima; singleton cover is feasible and objective ≥ 0. |
| 2.3 | ApproximationGuarantees 1.1 | Yes, README.md:78 on main | Yes | Nonnegative fractional-cover weights; the family of all finite subsets includes every singleton. |
| 2.4 | ApproximationGuarantees 1.2 | Yes, README.md:99 on main | Yes | Complete greedy extensions and harmonic bound; unit costs and d = cardinality satisfy its hypotheses. |

- Sources: two distinct locators read in Zuiddam 2019, arXiv:1807.00169v2, Remark 1.2, p. 2, and §5.2.1, p. 7; these support the spectral maximum, spectral-point and asymptotic clique-cover statements. The seeded sample intersects the affected text in §§2.3–2.4; the other eight sampled sections are unchanged and unaffected.
- Pinned declarations opened: `SimpleGraph.IsFractionalColoring`, `fractionalChromaticNumber`, `isFractionalColoring_iff_isFractionalCover` (`TauCeti/Combinatorics/SimpleGraph/Coloring/Fractional/Basic.lean`:69, 82, 116); `TauCeti.IsFractionalCover` (`TauCeti/Combinatorics/SetFamily/FractionalCover.lean`:65); `SimpleGraph.isIndepSet_compl` (`Mathlib/Combinatorics/SimpleGraph/Clique.lean`:930).
- Lean: the original file elaborates with 21 `sorry` warnings only; the native module builds; the comparison proof has no admission. All 44 declarations were printed with `#check @name`; the four affected declarations retain exactly their finite-type hypotheses. All 21 targets resist the one-tactic probes `rfl`, `simp`, `infer_instance`.
- Automatic checks: every supplied check passed, including targeted build and supplier-gap check; independently rerun dependency and section outputs are reproduced below. No failed check was set aside.
- Record and scope: all three layers and every item survive the merge-base comparison; no Lean declaration or external source changes; no outside file changes beyond the designated fingerprint record. Its sole entry, `AsymptoticSpectra.2.3`, is correctly editorial; `core = true` is present.
- Previous review: no blocking findings; its C01, N01 and N02 remain as C02, N01 and N02 above. Its unrelated source-version questions were not reopened. The pull-request title and description accurately describe a correction to the existing §2.3, with unchanged mathematical obligations.
- Headlines inventoried from the Summary: duality/compactness/rank/subrank; graph duality/theta/fractional clique cover/asymptotic clique cover; tensor restriction/flattenings/matrix spectrum/matrix multiplication exponent. The two affected graph headlines and their LP-duality input remain stated; no headline is removed.
- Filed text: none found.

Dependency output:

```text
depcheck: 166 roadmaps, 1152 edges, 0 problem(s)
sections: 0 finding(s) against f9e444c17af5 (CYCLE, UNRESOLVED and HELD block)
```

The finite-power witness uses the edges eᵢ = {i, i+1 mod 5}. Eight products eᵢ × eⱼ cover C₅ ⊠ C₅, for (i,j) = (0,0), (0,1), (1,0), (1,3), (2,2), (3,1), (3,4), (4,3). Each of the five rows needs at least three such products and each product meets two rows, so any cover needs 2k ≥ 15, hence k ≥ 8.

Overlap check: read BilinearComplexityAndBorderRank and LovaszThetaFunction on main and at #6810, GroupTheoreticMatrixMultiplication on main, CocliquesColouringsAndTheta at #6810, DominationInGraphs at #4771, and ArithmeticTensorPrices at #8033. Tensor rank and flattenings belong to AsymptoticSpectra; border rank to BilinearComplexityAndBorderRank; theta, strong products and Shannon capacity to LovaszThetaFunction; fractional colourings to CocliquesColouringsAndTheta and its pinned Tau Ceti implementation; clique-cover duality and spectral properties remain AsymptoticSpectra’s. Fractional covers belong to ApproximationGuarantees; domination adds no shared graph parameter. Searches by object found no new owner conflict. The #6810 README of AsymptoticSpectra equals the merge-base README, so it changes none of these targets differently.

Source independence: changed passages only — two passages compared with two texts (the pinned Tau Ceti definition and Zuiddam 2019 §5.2.1); no copied expression or reused material found. Zuiddam 2019 has the largest share of affected locator occurrences, three of five. The survey’s two occurrences of Example 3.39 were not verified. No layer was added, removed or reordered, so source-arrangement comparison is not triggered.

Research link: the README’s graph headlines connect Strassen’s spectral duality to Shannon capacity. Zuiddam 2019, Remark 1.2 and §5.2.1, identify the fractional clique cover as a spectral point, the largest spectral value and the asymptotic clique cover; these are the affected targets. [Published article](https://link.springer.com/article/10.1007/s00493-019-3992-5).

Scope: mainstream mathematics — this change adds no target, section or source; it corrects a library reference in finite-graph theory. The affected results appear in Zuiddam, Combinatorica 39 (2019), verified on the [publisher’s page](https://link.springer.com/article/10.1007/s00493-019-3992-5). No personal mathematics is introduced; native finite graphs and fractional colourings already exist.

## Not verifiable

- Wigderson–Zuiddam, final 2025 survey, Example 3.39, p. 45: the required sources service rejected the author-page URL under `www.math.ias.edu/~avi/PUBLICATIONS/` because it did not recognize the author in that URL; its text and page numbering were not verified. Zuiddam 2019 independently supports the affected claims.

## Source issues

- none

## For the human reviewers

- Not tested: the survey’s Example 3.39 and page number could not be checked through the required sources service, despite locating Wigderson’s publication-page link. The graph claims were independently checked in Zuiddam 2019; no arrangement change is proposed.
