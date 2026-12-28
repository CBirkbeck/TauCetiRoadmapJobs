# Review of EtaleCohomologyFoundations (pull request #9832 at 3f6cbd8)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 92 changed lines since `8c4420f`. I read both added sections in full, against Stacks Section 59.75 and Milne's *Arithmetic Duality Theorems* II §2, against their suppliers and against the consumers that cite them. The sections are §F.0.A3 (specialization maps, and the criterion for finite locally constant sheaves) and §F.9 (compact support on a curve as a fibre over the henselian local fields). Both statements are correct, correctly placed and correctly sourced. One finding: the last sentence of the third Check of §F.9 is false when `k` is separably closed but not perfect, and changing one clause repairs it. There are five small corrections (one is the §F.9 id that another open pull request also adds, one is on untouched text) and no format notes. Nothing is left for a human to decide.

## R01 (P2) — The last sentence of the third Check of §F.9 is false when `k` is separably closed but not perfect

A reader takes a Check's numbers to be right for every field its hypothesis allows, and this one allows every separably closed `k`. The sentence says that with `k(T)` in place of `K^h_∞` the third term "would be the infinite group of Kummer classes of all `T − a`" (line 1384). Here `μ_ℓ ⊂ k` and `k^×` is `ℓ`-divisible, so `H¹(k(T), ℤ/ℓ) = k(T)^×/ℓ` is the direct sum of copies of `ℤ/ℓ` indexed by all monic irreducible polynomials of `k[T]`. Take `k = 𝔽_p(s)^sep` and `ℓ ≠ p`. Then `T^p − s` is irreducible over `k`, and its class lies outside the span of the classes of the `T − a`, so the group is strictly larger than the sentence says. The sentence is true for algebraically closed `k`, and its point, that the third term would be infinite, holds in general.

Smallest change: "…the third term would contain the independent Kummer classes of all `T − a`, so it would be infinite". Alternatively, assume `k` algebraically closed in this Check.

## C01 — The id §F.9 is also added to this roadmap by #8224, with another subject

#8224 (TwistedBundlesAndHermitianPencilsPartIV) adds `### F.9 Gerbes neutralised along a closed subscheme` at the end of Layer EC.3 and cites it from TwistedBundlesAndHermitianPencilsPartIV. This pull request adds `### F.9 Compact support on a curve as a fibre over the henselian local fields` at the end of Layer EC.5. AbelianDualityOnTori cites it here, and FunctionFieldLeadingTerms cites it at its open head. The two insertions are far apart in this README, so the text would merge without a conflict and leave two headings `F.9`. The second to merge renumbers its addition and its citations.

## C02 — The References list has no entry for Milne's *Arithmetic Duality Theorems*, whose page numbers depend on the edition

§F.9 cites "Milne, *Arithmetic Duality Theorems*, II, Proposition 2.3 (d) and Lemma 2.4, pp. 166–167" (lines 1359–1361), but `## References` does not list the book. The page numbers are those of the second edition (BookSurge, 2006), and nothing in the citation tells the reader so. An entry naming the second edition would fix both points, as AbelianDualityOnTori's references do.

## C03 — The Tau Ceti declaration cited for the strict localisation covers an affine base only

Line 688 cites `TauCeti.StrictHenselization.neighbourhoodLimitConeIsLimit` for the statement that `X^sh_s` is the limit of the affine étale neighbourhoods of `s` in an arbitrary scheme `X`. The declaration (`TauCeti/AlgebraicGeometry/Sites/Etale/PointedAffine/Basic.lean`) is stated for `Spec R` with a geometric point given by an algebra map `R → Ω`. It identifies the spectrum of Tau Ceti's strict henselization with the limit of the pointed affine étale neighbourhoods over `Spec R`. A clause such as "for affine `X`, and in general after restricting to an affine open neighbourhood of the image of `s`" would let an implementer match the citation to the declaration.

## C04 — The route of §F.0.A3 uses the compatibility of specialization maps with pullback, which the section does not ask to prove

The proof sketch twice uses the fact that the specialization maps of `F|V` are those of `F`: when it says that a locally constant sheaf has identity specialization maps, and again when it says that "both sheaves have bijective specialization maps". That fact is Stacks, Lemma 59.75.4 (Tag 0GJ6): specialization maps commute with pullback along a morphism, through the stalk identifications of §F.0.1. Stacks omits its proof. The list of properties to prove at line 692 (well defined, natural in `F`, the identity on a constant sheaf, `Λ`-linear) does not include it. Adding "compatible with pullback along a morphism `X' → X` (Stacks, Lemma 59.75.4, Tag 0GJ6)" to that list would give the route all its inputs.

## C05 — Untouched text: `README.md`, the *Needs:* line of §F.0.1 (line 152), lists SchemeAndStackFoundations sections after a singular sign

The line reads "SchemeAndStackFoundations §1.1 (`sheaf_stack`, for étale descent of sheaves), §§2.1, 2.9". The tools could read `2.9` as this roadmap's own id if the roadmap ever gains a section with that number. The line is the same at the merge base, so this pull request did not write it; it belongs in a separate pull request. "SchemeAndStackFoundations §§1.1 (`sheaf_stack`, for étale descent of sheaves), 2.1, 2.9" would do.

## Previous review

The previous review of this folder (of another pull request's head, `0e20112`) had no finding. Its one small correction was on untouched text, the *Needs:* line of §F.0.1. That line is unchanged here and is carried as C05.

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
| --- | --- | --- | --- | --- |
| §F.0.A3 sp on a constant sheaf | constant sheaf on a set `S`, any pair `(s, t)` | `F_s = S`, `F_t = S`, sp is `id_S` | as stated | none |
| §F.0.A3 sp, extension by zero (Check 1) | `j_!(ℤ/2)`, `j : 𝔾_m → 𝔸¹`, `s` over `0`, `t` over the generic point | `F_s = 0`, `F_t = ℤ/2`, sp is `0 → ℤ/2`, not bijective | Check true; §F.0.1 Check agrees | none |
| §F.0.A3 criterion (0GJ7), field (Check 2) | `X = Spec k`, finite discrete `G_k`-set `M` | `O^sh = k^sep`; stalks `M`, sp bijective; `M` trivial over finite separable `L` | both sides hold | none |
| §F.0.A3 criterion (0GJ7), infinite stalks (Check 3) | constant sheaf on `ℕ`, `X ≠ ∅` | sp bijective; stalks infinite; not finite locally constant | both sides false | none |
| §F.0.A3 criterion (0GJ7), `j_!(ℤ/2)` | as in Check 1 | stalks finite (`0`, `ℤ/2`); one sp non-bijective; not locally constant | both sides false | none |
| §F.0.A3 criterion (0GKC) | `Λ = 0`; `Λ = ℤ`, constant `ℤ`; `Λ = ℤ/ℓ`, `j_!Λ` | zero sheaf: both true; `ℤ`: f.g. stalks, sp identity, l.c. finite type; `j_!Λ`: both false | agree | none |
| §F.0.A3 hypotheses | Stacks Lemmas 59.75.5, 59.75.6 | qc opens with finitely many irreducible components; `Λ` noetherian; README the same | match | none |
| §F.9, `r = 0` (Check 1) | `U = X` proper | right: fibre of `RΓ(X,F) → 0` is `RΓ(X,F)`; left: `RΓ(X,F)` by lowerShriekIso | agree | none |
| §F.9, `𝔸¹ ⊂ ℙ¹`, degree 0 (Check 2) | `F = ℤ/ℓ`, any `k` | `H⁰(𝔸¹) = ℤ/ℓ → H⁰(K^h_∞) = ℤ/ℓ` identity, kernel `0`; `H⁰(ℙ¹, j_!ℤ/ℓ) = 0` | agree | none |
| §F.9, `𝔸¹`, `k` separably closed, degree 2 (Check 3) | `F = ℤ/ℓ`, `ℓ ≠ char k` | `0 → K^×/ℓ = ℤ/ℓ → H²_c → H²(𝔸¹) = 0`, so `H²_c = ℤ/ℓ`; Poincaré duality: `ℤ/ℓ(−1)` | agree | none |
| §F.9, `𝔾_m ⊂ ℙ¹`, `k = k̄` | `F = ℤ/ℓ`, points `0`, `∞` | diagonal `ℤ/ℓ → (ℤ/ℓ)²`; class of `T ↦ (1, −1)`; `H¹_c = H²_c = ℤ/ℓ`; Euler characteristic `0` | agrees with duality | none |
| §F.9 with the generic point in place of `K^h` | `𝔸¹`, `k = k̄` | `H¹(k(T), ℤ/ℓ) ≅ ⊕_(a∈k) ℤ/ℓ`, infinite, so `H²_c` would be infinite | henselian field needed | none |
| §F.9 Check 3, last clause | `k = 𝔽_p(s)^sep`, `ℓ ≠ p` | `k(T)^×/ℓ = ⊕_π ℤ/ℓ`; `T^p − s` irreducible, class outside span of `T − a` | false for imperfect `k` | R01 |
| §F.9 route: `Spec O^h ×_X U` | `O^h` valuation ring, noetherian domain (Tau Ceti henselization instances) | preimage of `x_i` is the closed point; complement is `Spec K^h_i` | as stated | none |
| §F.9 route: Gabber input | stalks of `R^q j_*F` are colimits of `H^q` of qcqs schemes, `F` torsion | torsion cohomology sheaves | §2.15 applies | none |
| §F.9 against Milne | ADT II §2: `k` finite, `K_v` the fraction field of `O^h_v`; 2.3 (d) p. 166, 2.4 p. 167 | README: `k` finite there, compact support defined as the fibre | match | none |
| C04: sp under pullback | Stacks Lemma 59.75.4 (0GJ6), p. 133 | stated with proof omitted; used in the route of §F.0.A3 | not among the section's targets | C04 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §F.9 | SchemeAndStackFoundations §2.11 | yes, on main | yes: `finite_pushforward_exact` (finite `f`: `f_*` exact, `R^q f_* = 0`), for `i : Z → X` | already a supplier |
| §F.9 | SchemeAndStackFoundations §2.15 | yes, on main | yes: `gabber_affine_proper_base_change` (henselian pair, torsion abelian sheaf) and `etale_cohomology_limits` (qcqs, affine transitions) | applied to `(O^h, 𝔪)` and to the affine étale neighbourhoods of `x_i` |

Downstream use: AbelianDualityOnTori §1.13 (`H^i(C(F)) ≅ H^i_c(U_p, F_U)`), 5 clauses: `U_p` the complement of `0, ∞` in proper `ℙ¹_(𝔽_p)` → §F.9 hypotheses with NeronModelsAndHeights §1.1 (b); `F_U` torsion → §F.9's torsion stalks; `H^i_c` → §F.2.5; fibre over `K^h_v` → §F.9; `K^h_v` against `L_p` → DefectOfValuedFields §4.1 and SchemeAndStackFoundations §2.15.
Downstream use: AbelianDualityOnTori §1.2 (b), (d) (lisse sheaves and specialization maps on locally noetherian schemes), 3 clauses: locally noetherian `X` → §F.0.A3's hypothesis; finite stalks → §F.0.A3 criterion 1; bijective sp → §F.0.A3 criterion 1. FunctionFieldLeadingTerms §2.25 (d), at its open head, uses §F.9 over an arbitrary constant field, which the statement's arbitrary `k` covers.

Overlap check: read ClassicalAdicEtaleCohomology, EtaleDualityAndPerverseSheaves, LefschetzPencilsAndVanishingCycles, AdicCoefficientsAndComparisons; nothing shared. ClassicalAdicEtaleCohomology's specialization of geometric points is on adic spaces, and LefschetzPencilsAndVanishingCycles' specialization map is the nearby-cycle map. The criterion of §F.0.A3 is the scheme statement that EtaleHomotopyTypes requests of this roadmap in its gap on constructible sheaves of sets (SGA 4 IX 2.11). ArithmeticGaloisDuality's compact support (R02.4.5) is Galois-cohomological, not on a scheme. Pinned Mathlib and Tau Ceti have no specialization maps of étale stalks. The one id overlap is C01.

- Changed lines read: 92 (92 insertions, 0 deletions). All 8 layers keep their ids and titles, and no item is removed. §F.0.A3 ends Layer EC.2 and §F.9 ends Layer EC.5. No list line is added.
- Source locators checked against the text: 7. Stacks Section 59.75 (0GJ2), Remark 59.75.3 (0GJ5), Lemma 59.75.4 (0GJ6), Lemmas 59.75.5 (0GJ7) and 59.75.6 (0GKC); Milne ADT II Proposition 2.3 (d), p. 166, and Lemma 2.4, p. 167.
- Library declarations opened: Tau Ceti `TauCeti.StrictHenselization.neighbourhoodLimitConeIsLimit` (`TauCeti/AlgebraicGeometry/Sites/Etale/PointedAffine/Basic.lean`); Mathlib `AlgebraicGeometry.Scheme.isConservative_pointSmallEtale` (`Mathlib/AlgebraicGeometry/Sites/EtalePoint.lean`); Tau Ceti `TauCeti.Henselization.valuationRing_algebra`, `isNoetherianRing`, `isDomain_algebra` (`TauCeti/RingTheory/Henselization/`).
- Cross-roadmap citations resolved: SchemeAndStackFoundations §§2.11, 2.15 on main. Consumers at their heads: AbelianDualityOnTori §§1.2, 1.13 and FunctionFieldLeadingTerms §2.25. The other §F.9, at the head of #8224.
- Automatic checks: every check of the worker passed. `depcheck: 165 roadmaps, 1106 edges, 0 problem(s)`; `sections: 0 finding(s) against 8c4420fa5c26 (CYCLE, UNRESOLVED and HELD block)`; no supplier gap.
- Elaboration: `Suggested.lean` is unchanged by the pull request and elaborates with 6 `sorry` warnings and nothing else. The added sections declare nothing and name no backticked declaration of this roadmap's own.
- Pull request text: the description names both added sections with their subjects, and says that nothing else in this folder changes. The head agrees. Its shared-folder paragraph orders #8113 and #8224 before this pull request. `metadata.toml` is unchanged (`core = true`), and nothing changes outside the three folders.
- Filed text: none found.

Source independence: changed passages only. I compared 7 passages with 2 sources (Stacks Section 59.75 and Milne ADT II §2). The proof sketch of §F.0.A3 follows the order of steps in Stacks' proof of Lemma 59.75.5, an order the argument forces, in its own words; the longest shared run is 4 words. The route of §F.9 differs from Milne's proof of Lemma 2.4 (localization triangle and Gabber's theorem, where Milne uses excision and local cohomology). No layer is added, removed or reordered, so the contents were not compared.

Research link: the roadmap builds the étale cohomology of SGA 4 (Artin, Grothendieck, Verdier, 1972–73) and SGA 4½ (Deligne, 1977) behind the Weil conjectures. The added §F.9 puts Milne's compact support (*Arithmetic Duality Theorems*, 1986; 2006, II §2) in scheme form, which AbelianDualityOnTori uses toward the Birch–Swinnerton-Dyer formula over function fields. This rests on the README and Milne II §2.

Scope: mainstream mathematics — headline targets in SGA 1 (Springer LNM 224, 1971; SMF re-edition) and SGA 4; the added sections rest on Milne, *Arithmetic Duality Theorems* (Academic Press 1986; BookSurge 2006) and Stacks 0GJ7/0GKC. Venues of SGA 1 and Milne read on cached title pages; no cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- Milne's pages 166–167 were read in the author's electronic second edition. The printed BookSurge volume was not opened.

## Source issues

- none

## For the human reviewers

- none
