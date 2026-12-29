# Review of NeronModelsAndSemistableAbelianVarieties (pull request #9849 at 8baeff7)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 94 changed lines since `ece7efb`. The folder's text is the same as at the head the previous review read (the commits since then change only CrystalsAndSyntomicWindowsPartVII), so I recomputed every clause of the added §2.11, its route and its five Checks, opened the Mathlib and Tau Ceti declarations it names at the pins, resolved its supplier and neighbour citations, and read the two added list lines against the consumer as it now stands. Nothing blocks: accepted, with the previous review's three small corrections still standing (none repaired, none blocking) and no format notes. Nothing is left for a human to decide.

## C01 — The ten Layer 2 units whose fingerprints the change alters are still unclassified, and all ten are editorial

Not repaired: the pull request still has no file under `goals/fingerprint-changes/`. The line added to Layer 2's Dependencies for 2.11 (README line 1036) changes the fingerprints of the Layer 2 unit and of 2.1–2.9, and the content repository's goals check fails while a changed section is unclassified. The added line names only what the new 2.11 needs and asks nothing new of the ten old units, so each is `editorial`. Repair: `tauceti-roadmap fingerprints --pr 9849 --kinds FILE`, with the ten entries marked editorial.

## C02 — 2.11 repeats the finite freeness and base change of `ω_G` and `Lie(G)` that §1.13 states over any base

Not repaired. The NeronModelsAndHeights pull request, earlier in the description's shared-folder order, adds §1.13 "The Lie bundle of a smooth group scheme" to Layer 1 of this roadmap (I confirmed the heading at that head). 2.11 defines `Lie(G) = Hom_R(ω_G, R)` again (lines 926–929) and re-derives the base change of `ω_G` from Mathlib's `KaehlerDifferential.tensorKaehlerEquiv` in the routes of the discrete-valuation case and of (v). Nothing is false; over `Spec R` the two definitions agree, and the consumer's route for its 2.8(a) already takes the base change from §1.13. After the rebase, 2.11 could take `ω_G`, `Lie(G)` and their base change from 1.13 and list 1.13 on its *Needs:* line, so that the roadmap defines the Lie module once. Either form is acceptable.

## C03 — Clause (ii) of 2.11 holds for every group scheme; the separatedness its statement and route invoke is not needed

Not repaired. Two points `Spec R → X` of any scheme that agree modulo `w` send the closed point to the same point and, `Spec R` being local, factor through any affine open `Spec B` containing it; if their maps `B → R` agree modulo every `wⁿ` they are equal because `R` is `w`-adically Hausdorff. The same argument gives the independence of the glued limit from the open and `⋂ G_j = 1`. So line 935 ("holds for every separated group scheme over a local ring complete for a nonunit `w`, smooth or not") could drop "separated", and the route of (ii) could drop "separatedness makes the glued point independent of the open". No stated result is affected; the consumer's sentence that the clause assumes the group separated would follow.

## Verified sound

| statement | instances tried | values computed on each side | result |
|---|---|---|---|
| 2.11(i) reduction onto | `𝔾_m/ℤ_p`, `j = 1`; non-smooth `μ_p/ℤ_p`, `j = 2`, `p` odd | `ℤ_p^× → 𝔽_p^×` onto; `μ_p(ℤ_p) = 1`, `μ_p(ℤ/p²) = 1 + pℤ/p²` of order `p` | holds; smoothness needed |
| 2.11(ii) completeness, `⋂ G_j = 1` | `𝔾_a/ℤ_p`, `x_n = Σ_{k<n} p^k`; `w = 0` | `x = 1/(1−p)`, `x − x_n = pⁿ/(1−p)`; `w = 0`: every `G_j = 1`, sequences constant | holds (C03) |
| 2.11(iii), `1 ≤ i ≤ j` | `𝔾_m/ℤ_p`, `j = 2`, `i = 2`; `GL_2/ℤ_p`, `i = j = 1` | `(1+p²a)(1+p²b) ≡ 1 + p²(a+b) mod p⁴`, quotient `ℤ/p²` both sides; `p⁴ = \|gl_2(𝔽_p)\|` | holds |
| 2.11(iii), `i > j` | `𝔾_m/ℤ_2`, `j = 1`, `i = 2` | `(ℤ/8)^×` exponent 2, order 4, versus `2ℤ_2/8ℤ_2 ≅ ℤ/4` | fails outside the hypothesis, as the Check says |
| 2.11(iii), DVR form | `𝔾_m/ℤ_p` | `(1+pʲℤ_p)/(1+pʲ⁺¹ℤ_p) ≅ 𝔽_p = Lie(𝔾_{m,𝔽_p}) ⊗ pʲ/pʲ⁺¹` | holds |
| 2.11(iii), ideal form | `R = ℤ/p²`, `𝔦 = (p)`, `𝔧 = 0`; `R = ℤ/8`, `𝔦 = (2)`, `𝔧 = 0` | `1 + pℤ/p² ≅ ℤ/p ≅ 𝔦`; `𝔦² = (4) ≠ 0`: excluded, and `(ℤ/8)^× ≇ ℤ/4` | holds; `𝔦² ⊆ 𝔧` needed |
| 2.11(iv) | `𝔾_m/ℤ_3`, `n = 2`; `n = 3`; `𝔾_m/ℤ_2`, `n = 2` | squaring bijective on `1 + 3ℤ_3` (log: ×2 on `3ℤ_3`); cubing has image `1 + 9ℤ_3`; `(−1)² = 1` | holds; invertibility needed |
| 2.11(v) naturality | `ℤ_p → ℤ_p[√p]`, `w = p`, `w′ = π`, `𝔾_m`, `i = j = 1` | `1 + pa = 1 + π²a ∈ G′_2`, class `0`; formula: `ℓ′ ⊗ π²a = 0` in `(π)/(π²)` | agree |
| Check 1 | Néron model of `E`, complete DVR, perfect `k` | `G_1` = points reducing to the unit ⊂ `M⁰(R)` = 2.6's `ker(M⁰(R) → M_k⁰(k)) = E₁(K)` | true |
| Check 2 | `t = x − 1` | `xy − 1 = t⊗1 + 1⊗t + t⊗t`; `p^{2j}ab ∈ p^{j+1}ℤ_p` | true |
| Check 3 | constant `ℤ/2`, `Spec R` connected | `G(R) = G(R/wʲ) = ℤ/2`, `G_j = 1`, `ω = 0` | true |
| Check 4 | `−1 ∈ 1 + 2ℤ_2` | `(−1)² = 1` | true |
| Check 5 | `p` odd and `p = 2`, `j = 1`, `i = 2` | `p²ab ≢ 0 mod p³`; `(1+pℤ_p)/(1+p³ℤ_p) ≅ ℤ/p²`; `p = 2`: exponent 2 versus `ℤ/4` | true |
| Neighbours paragraph | RG2.0.3, RG2.3.7, HeightsRationalPointsAndObstructions §1.15b, `congruenceQuotientEquiv` | headings found on main; 1.15b: commutative, finite type, complete DVR, `(𝔪^r)^g`; Tau Ceti: `I*I ≤ J`, `J ≤ I`, Hopf algebra | accurate |
| Consumer entry (lines 4298–4300) | CrystalsAndSyntomicWindowsPartVII at this head | its 2.2 route cites clause (ii); its 2.8 Route T1(a) cites (ii), (iii), (v) with `R = k[[u]]`, `f = φ^d` | true |
| Dependencies line 1036 | 2.11's *Needs:* | one roadmap: SchemeAndStackFoundations §3.8 | true |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.11 | SchemeAndStackFoundations §3.8 | yes, on main | yes: `Ω¹_{G/S} ≅ f^*e^*Ω¹_{G/S}` for a group scheme with unit `e`; 2.11 uses `ω_G = e^*Ω¹_{G/R}` | |
| 2.11 (neighbours) | ReductiveGroupsPartII §RG2.0.3 | yes, on main | yes, as described | not a need |
| 2.11 (neighbours) | ReductiveGroupsPartII §RG2.3.7 | yes, on main | yes, as described | not a need |
| 2.11 (neighbours) | HeightsRationalPointsAndObstructions §1.15b | yes, on main | yes, as described | not a need |

Downstream use: CrystalsAndSyntomicWindowsPartVII 2.8(a) (Lang's theorem on congruence levels over `k[[u]]`), 6 clauses: `R = k[[u]]` local noetherian `u`-complete → 2.11 standing hypotheses; levels → 2.11's `G_j`; graded pieces → 2.11(iii), `i = 1`; action of `G(φ^d)` → 2.11(v); completeness → 2.11(ii); `Lie(G ×_O R) = Lie(G) ⊗_O R` → §1.13 (the NeronModelsAndHeights addition).

- Previous review's remarks: no finding; C01, C02, C03 not repaired (the folder is unchanged since that head) and carried above.
- Library declarations opened at the pins (6): Mathlib `AlgebraicGeometry.SpecToEquivOfLocalRing` (`AlgebraicGeometry/Stalk.lean`), `Algebra.FormallySmooth.exists_mkₐ_comp_eq_of_isAdicComplete` (`RingTheory/Smooth/AdicCompletion.lean`), `KaehlerDifferential.exact_kerCotangentToTensor_mapBaseChange` (`RingTheory/Kaehler/Basic.lean`), `Algebra.FormallySmooth.iff_split_injection` (`RingTheory/Smooth/Basic.lean`), `KaehlerDifferential.tensorKaehlerEquiv` (`RingTheory/Kaehler/TensorProduct.lean`); Tau Ceti `TauCeti.HopfAlgebra.congruenceQuotientEquiv` (`Algebra/AlgebraicGroup/CongruenceSubgroup/Quotient.lean`).
- Placement and record: 94 insertions, 0 deletions; one `###` heading added after 2.9's Checks and before Layer 2's Examples; no layer or item removed or retitled; no Lean declaration changed. The added lines hold no HTML, links, hidden characters or gap wording. No other open pull request that changes this README adds a 2.11 (NeronModelsAndHeights adds 1.13 and 2.10).
- Overlap check: read AbelianSchemesAndArithmeticModuli, FaltingsFinitenessAndIsogenyTheorems, ArithmeticGaloisRepresentations; nothing shared with 2.11. The description's shared-folder paragraph orders this pull request against #8589, #8864, #9780, #9835 and #9869 in this folder.
- Dependency check: `depcheck: 168 roadmaps, 1159 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against ece7efb6978e (CYCLE, UNRESOLVED and HELD block)`. Changes outside the two folders of the pull request: none.
- Elaboration: `lake env lean` on `TauCetiRoadmap/NeronModelsAndSemistableAbelianVarieties/Suggested.lean` (untouched by the change): four `declaration uses sorry` warnings, nothing else.
- Pull request's text: the supplier-addition paragraph of the description matches the head (one section §2.11 at the end of Layer 2, one Dependencies line, one consumer entry, nothing else in the folder).
- Seeded sample: the fifteen sampled targets lie outside the passages the change adds or affects; no old section cites 2.11. Filed text: none found.

Source independence: changed passages only; 2.11 and its list lines cite no external source, so 5 of their passages were compared with the 3 nearest texts read (Tau Ceti's congruence-quotient module, ReductiveGroupsPartII RG2.0.3, HeightsRationalPointsAndObstructions §1.15b), none shared beyond formulas; no layer added, removed or reordered, so the arrangement was not compared.

Research link: Néron models and their reduction theory (Bosch–Lütkebohmert–Raynaud 1990; Grothendieck, SGA 7 I, 1972) supply the Tamagawa factors and monodromy used in Birch–Swinnerton-Dyer. The added 2.11 serves the function-field BSD programme through Lang's theorem on congruence levels in CrystalsAndSyntomicWindowsPartVII 2.8. Rests on the README's Summary and References and on that consumer section.

Scope: mainstream mathematics — 2.11 is the standard congruence filtration of a smooth group scheme. Its square-zero case over a field is Milne, Algebraic Groups (Cambridge University Press, 2017), 12.5, as RG2.0.3 and Tau Ceti cite. The roadmap's headline source is Bosch–Lütkebohmert–Raynaud, Néron Models (Springer, 1990). Both venues verified on publisher and catalogue pages.

## Not verifiable

- No refereed text for the non-affine form of 2.11 was opened: 2.11 carries no source locator, which the rule for a supplier addition allows, so it was checked against its own route and the cited declarations.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- none
