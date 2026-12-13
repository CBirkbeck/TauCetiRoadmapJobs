# Review of EllipticCurveModularityPartIIGL2TypeAbelianVarieties (pull request #4629 at 0c812c7)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 12 changed lines since `66d1f26`. The change makes six supplier citations name a section instead of a layer; each was opened at this head and states what the citing passage uses (EllipticCurveModularity §§R29.1.1 and R29.3.1, SerreModularityByCompatibleSystems §S6.3 twice, AutomorphicGaloisRepresentationsPartII §AG2.P.4). No statement, layer or `Suggested.lean` declaration changes, and the two commits since the previous review touch neither this folder nor a section it cites. Accepted, with one small correction (the description's rule on citations by title does not hold for four citations of this README) and one format note, neither blocking. Nothing is left for the human reviewers.

## C01 — The description says citations that name one section's title now name that section, but four in this README still name the layer

The description says: “Citations elsewhere that name a single section's title or object now name that section, except where an entry below says otherwise”. It has no entry for this folder, so a reader expects the rule to hold here. It does not in four places:

- “The newform of an elliptic curve” is the title of EllipticCurveModularity §R29.3.5, and it is still cited as “R29.3 (The newform of an elliptic curve)” in §4.5 (line 972), as “the newform of `E₀` of R29.3” in step 2 of its proof (line 979), and in the supplier-table row for EllipticCurveModularity (line 1508), the same row that now cites the vanishing lemma as §R29.3.1.
- Step 1 of §4.3 (line 928) cites the preservation of the strict predicate as “§AG2.P.4” and, one sentence later, the same result as “likewise preserved by AG2.P”.

The layer citations resolve, so no statement is affected. Either write §R29.3.5 at lines 972, 979 and 1508 and §AG2.P.4 at the second place of line 928, or add an entry for this roadmap to the description saying that these citations by title stay layer citations.

## N01 — The changed scope sentence says the imports are at the layers “specified below”

Line 1473 ends “imported at the layers specified below”, but `## Scope and ownership` stands after Layers 1–6: “above”.

## Previous findings

The previous review had no finding. Its C01 and N01 are in passages this change wrote and are not repaired at this head: they are C01 and N01 above, unchanged (C01 now reads the description's present sentence, with its clause “except where an entry below says otherwise”). The format notes of earlier rounds on untouched text (the pointers “above”/“below” at lines 82, 1088 and 1495; `TateModule.lambdaTateModule` and `TateModule.residualRep` in code font; §1.1's phrase on D acting “on `End⁰_ℚ(A)`”; §6.3's own deduction; §1.3 step 4) are not repaired, lie in text the change does not affect, and are left for a separate pull request.

**Automatic checks.** All passed at this head. The check of the direction of supply (a roadmap may cite only roadmaps on `main` or earlier in the merge order, so that no supplier is cited upward or in a cycle) reports 35 roadmaps, 161 edges and 0 problems, with no UPWARD or CYCLE line. `Suggested.lean` elaborates with `declaration uses sorry` three times and nothing else. The pull request changes nothing outside its own roadmap folders.


## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §1.4 Check `E_{E₀} = ℚ`, citing EllipticCurveModularity §R29.1.1 | `y² = x³ − x` (geometric CM); 11a1 | §R29.1.1 gives `End_ℚ = ℤ` in both; `[i]` needs ℚ(i). `E_{E₀} = ℚ`, degree 1 = dim; geometric ℚ(i) would give 2 ≠ 1 | holds; cited section states it | none |
| §3.4 step 2 (`u(a_p(f)) − v(a_p(A)) = 0`), citing §R29.3.1 | α = 2; `J₀(23)` at p = 2 | α = 2: norm 2^d, primes above 2 only, hypothesis fails, α ≠ 0. `J₀(23)`: both `a₂` roots of `x²+x−1`, α = 0. ≤ `[L:ℚ]` primes over each ℓ, so infinitely many λ give infinitely many ℓ | hypotheses of §R29.3.1 (integral, infinitely many distinct rational primes) are met | none |
| §4.3 step 1 (dual family strict), citing §AG2.P.4 | cyclotomic rank one; 11a1 at 3 | Cyclotomic: `X − q⁻¹` ↔ `X − q`, label −1 ↔ +1. 11a1, `a₃ = −1`: cohomological `X²+X/3+1/3`, dual `X²+X+3` (roots inverted: 3·(1/3) = 1) | §AG2.P.4 proves Weak and Strict preserved under the raw operations of §5.0d | none |
| §4.3 step 1, Carayol §0.6 and Théorème (A) | residue characteristic of λ equal to that of the place | Théorème (A) compares only for λ of residue characteristic different from the place's; §0.6: defined over `ℚ(π)`, realised over a finite E | step's sentence “not by Carayol 1986 alone” is right | none |
| Scope (line 1473) and table (line 1498): §S6.3 gives residual modularity at Serre's weight and level | 11a1 (`Δ = −11⁵`) at ℓ = 3 and 5 | ℓ = 3: irreducible, k = 2, `N(ρ̄) = 11` (3 ∤ 5); weight-2 level-11 newform, `a₂ = −2`. ℓ = 5: rational 5-torsion, reducible, outside §S6.3; §3.2 discards it | matches §S6.3 (odd, absolutely irreducible; weight `k(ρ̄)`, level `N(ρ̄)`) | none |
| Table (line 1508): vanishing lemma, citing §R29.3.1 | as row 2 | as row 2 | holds | none |
| Headline `ribetTheorem21` (§1.3), unchanged | `B × B` with ℚ(i) via `[[0,−1],[1,0]]`; `J₀(23)` | `B × B`: `End⁰ = M₂(ℚ)`, dim 4, centralizer of ℚ(i) is ℚ(i); F = ℚ, n = 2. `J₀(23)`: E = ℚ(√5), n = 1 | both directions hold | none |
| Headline `totallyRealOrCm` (§1.5), unchanged | `J₀(23)`, `J₁(13)` | disc(`x²+x−1`) = 5 > 0, totally real; ℚ(√−3) CM | holds | none |
| Headline `ribetTheorem61` (§5.6), unchanged | base change of 11a1 | A = 11a1, E = ℚ, `A_ℚ̄ ≅ C¹` | holds | none |
| Description sentence on citations by title (C01) | lines 928, 972, 979, 1508 | title of §R29.3.5 cited as R29.3 three times; §AG2.P.4's result cited as AG2.P once; no entry for this folder | contradicted in this folder | C01 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §1.4 (Check) | EllipticCurveModularity §R29.1.1 | yes, at this head | yes: every ℚ-endomorphism of E/ℚ is `[n]`, `ℤ → End_ℚ(E)` bijective | Check only |
| §1.4 (statement, *Needs:*) | SmallRamificationAndAbelianVarietyBaseCases §5.1 | yes (main; not changed here) | yes: marked `GL₂(K)`-type data, a unital `ι : K → End⁰_F(A)` with `[K:ℚ] = dim A`, over any number field F, no simplicity assumed | unchanged |
| §1.4 (*Needs:*) | AbelianSchemesAndArithmeticModuli A6 | yes (main; not changed here) | yes: the layer holds §A6.4 (simple abelian varieties) and §A6.8 (`End⁰` finite-dimensional semisimple, a division algebra when A is simple) | unchanged; a layer citation |
| §3.4 (step 2) | EllipticCurveModularity §R29.3.1 | yes, at this head | yes: `α ∈ 𝒪_K` in primes above infinitely many rational primes is 0 | |
| §3.4 (*Needs:*) | EllipticCurveModularity R29.3 | yes | yes: the layer holds §R29.3.1 | unchanged |
| §3.4 (step 3, *Needs:*) | ModularCurvesPartII §§16.1–16.7 | yes (main; not changed here) | yes: §16.1 gives `K_f` as `(T₁(N)/p_f) ⊗ ℚ`, §16.2 `A_f`, §16.3 `V_ℓ(A_f)` free of rank two over `ℚ_ℓ ⊗ K_f`; the Frobenius polynomial is referred there to AutomorphicGaloisRepresentations | unchanged |
| §3.4 (step 3, *Needs:*) | ArithmeticGaloisRepresentations §5.3 | yes (main; not changed here) | yes: equal Frobenius polynomials on a density-one set give isomorphic semisimplifications, over a common Hausdorff topological field | unchanged |
| §3.4 (*Needs:*) | ModularForms Layer 8 | yes (main; not changed here) | yes: §8.2 gives the conjugates of a newform under the embeddings of its coefficient field | unchanged; a layer citation |
| §4.3 (step 1) | AutomorphicGaloisRepresentationsPartII §AG2.P.4 | yes (main's text; not changed here) | yes: preservation of Weak and Strict under the raw operations | |
| §4.3 | SmallRamificationAndAbelianVarietyBaseCases §5.0d | yes (main) | yes: carrier with dual and coefficient extension | unchanged |
| §4.3 | AutomorphicGaloisRepresentations §§3.11, 4.9, 7.3 | yes, at this head | yes: dictionary, coefficient-prime forms, fixed-eigenform family | unchanged |
| Scope; supplier table | SerreModularityByCompatibleSystems §S6.3 | yes, at this head | yes: strong form; the slug `S6/strong-form-of-serre-conjecture` that §3.2 cites stands in it | |
| Supplier table | EllipticCurveModularity §R29.3.1 | yes, at this head | yes | |

- Source locators checked against the text: 2, Carayol86 §0.6 (printed p. 410; Carayol86 line 77) and Théorème (A) (pp. 410–411; lines 86–92), the only source named in a changed line; the seeded sample's other targets lie in untouched, unaffected sections.
- Library declarations opened: none; `Suggested.lean` is unchanged (0 declarations added, removed or restated).
- Cross-roadmap citations resolved: the 6 changed citations, and the other citations of the three changed sections listed in the table above. Since the previous head only AdicCoefficientsAndComparisons and EllipticCurveModularityTotallyReal changed; this README cites no section of either that changed.
- Merge base against head: 0 headings removed, added or retitled; no layer id changed.
- Automatic checks: all passed; the check of the direction of supply reports 35 roadmaps, 161 edges, 0 problems, no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean`: three `declaration uses sorry` warnings (lines 77, 92, 101), nothing else.
- Downstream use: not repeated (a review of the change); the change alters no clause of §3.6 or §6.3, only the ids of three providers: Serre existence → §S6.3; vanishing → §R29.3.1; strict dual family → §AG2.P.4.
- Overlap check: read EllipticCurveModularity (it hands GL₂-type modularity to this roadmap, which cites its R29 for dimension one), EllipticCurveModularityTotallyReal, ClassicalSerreModularity; nothing shared, and the change adds no object. The other open pull request that changes this README merges cleanly with this one.

Source independence: changed passages only; 6 passages compared with 1 source (Carayol86 §0.6 and Théorème (A) for the §4.3 step; the other five cite suppliers only), none shared; largest share Ribet92, 54 of 84 locators; no layer added, removed or reordered, so the contents were not compared.

Research link: the headline targets are Ribet's 1992 theorems on GL₂-type abelian varieties and ℚ-curves, unconditional by Khare–Wintenberger 2009; Freitas–Le Hung–Siksek 2015 and Caraiani–Newton 2023 use modularity of ℚ-curves over quadratic fields. Rests on the README's statement of purpose and its sources Ribet92, KW-I, FLHS15, CN23.

## Not verifiable

- None in the changed passages.

## Source issues

- none

## For the human reviewers

- none
