# Review of PadicFamiliesPartII (pull request #4856 at 34bb553)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 12 changed lines since `6efc72c`. Checked: how §3.5 now meets its old multiplicity-balance contract using ModularityAndLanglandsExtensions §3.31 (with the coordinates of its §3.29) and AutomorphicBundlesPartII §§7.3 and 8.9, read on main and at the open heads that change those roadmaps; the P20 locators of the new text; the Layer 3 dependency list; the supplier order; the build; and the pull request's text. There is no finding. The cited sections are on main, come before this roadmap in the merge order and state what the contracts say, and the change of coordinates between the two suppliers (λ₁ = −k−1 against λ₁ = k+1) is correct. There are three small corrections and one format note, none blocking: the route's step from interior to localized cuspidal cohomology is not attributed to the section that proves it, the Scope list does not name the new supplier sections, and the description says nothing about this roadmap's new supplier. One point of board bookkeeping is left for a human.

## C01 — The new contracts take §3.5 from interior cohomology to localized cuspidal cohomology without the section that makes that step, and the section cited instead gives only a summed equality

An implementer of §3.5 who follows the contracts gets the interior decomposition and the pairing within packets. The contracts do not say where the identification of the localized cuspidal (subcanonical) cohomology with interior cohomology comes from, and that cuspidal cohomology is what the specialization of `M_Kli` at weight k is. The §7.3 contract (line 1470) says that AutomorphicBundlesPartII §7.3 "with ModularityAndLanglandsExtensions §3.31 … gives … equality of the localized coherent multiplicities". AutomorphicBundlesPartII §7.3 is P20 Theorem 15.2.3.1 (p. 108), which decomposes the interior groups without localization. The proof of Theorem 15.2.1 specializes to the localized cuspidal complex `f RΓ(X_Kli(p), Ω(k,2)(−D))_m` (P20 §15.2.5, p. 109). It therefore also uses P20 Corollary 15.2.3.1, the non-Eisenstein boundary vanishing that identifies localized cuspidal cohomology with interior cohomology in degrees 0 and 1. On main that step is AutomorphicBundlesPartII §8.6 (or §8.7 for every weight (a, 2)), and neither section is named. The section that is named, §8.9, gives h¹ = h⁰ summed over the localization. The route needs the equality one finite representation at a time, because the ordinary projector acts on `π_p^Kli(p)`. Summed dimensions 2 = 2 are compatible with ordinary parts 2 and 1: take π ⊕ π′ in degree 0 and π ⊕ π″ in degree 1, with π′ ordinary and π″ not. The result still stands, because §8.6 and §8.7 lie in the closure of §8.9's *Needs:* line.

The smallest repair: name AutomorphicBundlesPartII §8.6 (P20 Corollary 15.2.3.1) in the §7.3 contract sentence, in the *Needs:* line of §3.5 (line 341) and in the Layer 3 dependencies (line 355). The sentence could read: "With §8.6 (over ℚ, localized cuspidal cohomology equals interior cohomology in degrees 0 and 1) and ModularityAndLanglandsExtensions §3.31 this gives …". §8.9 can stay if it is wanted as a check on the summed count.

## C02 — The Scope list of what is left to other roadmaps does not name the new supplier sections

Under Scope and ownership, the sentence "Left to other roadmaps, by section" (line 1314) still lists AutomorphicBundlesPartII only at §§5.1–5.2 and 8.8, and does not mention ModularityAndLanglandsExtensions. A reader who looks there for the owner of the §3.5 input that used to be a declared gap does not find it. One possible addition: "the interior decomposition of singular-weight Siegel cohomology at large weight and the summed coherent dimension equality (AutomorphicBundlesPartII §§7.3, 8.9); general type and multiplicity one of global GSp₄ packets with a holomorphic limit of discrete series at infinity (ModularityAndLanglandsExtensions §3.31)".

## C03 — The description does not say that this roadmap's gap is closed by roadmaps other than its declared supplier, which adds ModularityAndLanglandsExtensions as a supplier

The description singles out SelmerIwasawaCohomologyPartII as the gap closed by citing a roadmap other than the declared one, and AbelianSurfacesModularity as the gap closed by a deduction. PadicFamiliesPartII is both. Its gap:gsp4-singular-balance was declared on AutomorphicFormsOnReductiveGroups §6.6 and becomes a combination of AutomorphicBundlesPartII §§7.3 and 8.9 with ModularityAndLanglandsExtensions §3.31, a roadmap this README did not cite before (it gets a new heading, "From TauCetiRoadmap.ModularityAndLanglandsExtensions"). A bullet that would state it: "In PadicFamiliesPartII, gap:gsp4-singular-balance, declared on AutomorphicFormsOnReductiveGroups §6.6, becomes citations of AutomorphicBundlesPartII §§7.3 and 8.9 and ModularityAndLanglandsExtensions §3.31 (P20 Theorem 15.2.3.1 and Proposition 15.2.4.1), all on `main`; ModularityAndLanglandsExtensions is a new supplier of that roadmap."

## N01 — In the Layer 3 dependency list (line 355), the new ModularityAndLanglandsExtensions §3.31 entry comes after SmoothRepresentationsOfLocalGroups, which breaks the list's alphabetical order.

## Verified sound

Previous review: it reviewed an earlier pull request, at `9138f8f`, and accepted the folder with no open finding, so nothing is left to re-check.

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §7.3 contract, threshold and centre (line 1470) | test R_sing = 5; k = 4, 3 | k=4: −λ₁ = 5 ≥ 5, c = 8 = −λ₁+3 (P20 line 4934); k=3: −λ₁ = 4 < 5, rejected | agrees with AutomorphicBundlesPartII §7.3 | none |
| §7.3 contract, parity (line 1470) | k = 0, 4 | a − c = −2k−5 = −5, −13: odd, as AutomorphicFormsOnReductiveGroups §6.6 requires of (a,0;c) | integral | none |
| §3.31 contract, coordinates (line 1502) | k = 0, 4 | weights (2,2), (6,2); ModularityAndLanglandsExtensions §3.29 type (p+1,2) gives p = 1, 5 = k+1; P20 gives λ₁ = −1, −5 | conversion correct | none |
| §3.31 contract, hypotheses against §3.5 | ℓ ∤ Np; ρ̄ absolutely irreducible | π_f^K ≠ 0 with K_ℓ hyperspecial forces π_ℓ unramified; residual irreducibility and non-Eisenstein as §3.31 requires | met | none |
| §8.9 contract (line 1472) | k = 0, 1 | Ω^(k,2) has weight (k+2,2): a = 2, 3 ≥ 2, inside §8.9; §8.9 states only summed h¹ = h⁰ | agrees | none |
| §3.5 route, per-representation step (line 337) | summed against ordinary parts | degree 0 π⊕π′, degree 1 π⊕π″, π′ ordinary, π″ not: sums 2 = 2, ordinary parts 2 ≠ 1 | §8.9 alone insufficient | C01 |
| §3.5 route, interior to cuspidal (line 341) | P20 §15.2.5 (lines 5001–5009) | specialization is H^i(Ω(k,2)(−D))_m; §7.3 is interior; Corollary 15.2.3.1 is AutomorphicBundlesPartII §8.6, reached via §8.9 → §8.8 | supported, unnamed | C01 |
| §3.5 Check 3 against the new import (line 347) | k = 0 | P20 and AutomorphicFormsOnReductiveGroups: λ₁ = −1 < 0; ModularityAndLanglandsExtensions: λ₁ = +1 > 0; line 1502 states the change | no contradiction | none |
| Layer 3 dependencies (line 355) | union of the Needs lines of §§3.1–3.5 | 16 roadmaps' sections plus gap:partial-hasse-regularity recomputed, equal to the list; gsp4-singular-balance absent from the README | agrees | N01 |
| §3.5 headline, components (line 337) | p = 5, p = 2 | ℤ₅[μ₄] splits: 4 components, k mod 4; ℤ₂[±1] local: one component; every class contains k ≥ R_sing − 1 | witness in each component | none |

- Source locators: the new text cites P20 Proposition 15.2.4.1 twice; checked at p. 109 (P20 lines 4986–4991). Also read: Theorem 15.2.3.1 and Corollary 15.2.3.1, p. 108 (lines 4939–4967), and §15.2.5, p. 109 (lines 5001–5009). 0 wrong. The README flags no locator as unverified. The seeded sample (§§1.1, 2.1, 4.2, 4.5, 5.2–5.4, 5.9, 6.1a, 7.1a, 7.2, 7.5, 8.2, 8.6, 9.2) lies in untouched text that the change does not affect.
- Cross-roadmap citations resolved at main `a0d9a08`: ModularityAndLanglandsExtensions §§3.29, 3.31; AutomorphicBundlesPartII §§7.0, 7.3, 8.6–8.9; AutomorphicFormsOnReductiveGroups §6.6; HigherHidaAndColemanTheory §9.5; 0 missing. §3.31 has the same text at the 9 open heads that change ModularityAndLanglandsExtensions. The 4 open heads that change AutomorphicBundlesPartII keep §§7.3, 8.6, 8.7 and 8.9. No open pull request changes this roadmap, and none drops an id it cites.
- Merge order: ModularityAndLanglandsExtensions (position 270) and AutomorphicBundlesPartII (277) come before PadicFamiliesPartII (279), and both are on main. Dependency check: `depcheck: 48 roadmaps, 201 edges, 0 problem(s)`, with no UPWARD or CYCLE line.
- Gate at this head: every counter is 0 except the count of changes outside the folder, which is the pull request's 36 other roadmap folders. The diff of everything else against main is empty. The targeted build passes.
- `lake env lean` on `Suggested.lean`: exit 0, no output. The file has 0 declarations and the diff does not change it, so there is no `#check` comparison and no one-tactic probe. The docstring's reason why §3.5 is not statable still holds.
- README at `6efc72c` against the head: 9 layers, none removed or retitled. The only text removed is the gap contract paragraph, whose content is now carried by the three citations.
- Downstream use: §3.5 (zero Euler characteristic of `M_Kli,m` on each component), 8 clauses: Siegel threefold, neat product level and models → PELModuli §M5.1, ShimuraCompactifications §§4.1, 4.3; `M_Kli` perfect, with control → HigherHidaAndColemanTheory §§9.4, 9.8; prime-to-Np Hecke action and localization → §3.4; isolated ordinary refinement at large k → HigherHidaAndColemanTheory §9.5; interior decomposition → AutomorphicBundlesPartII §7.3; localized cuspidal equals interior → AutomorphicBundlesPartII §8.6 (unnamed, C01); m_h = m_g → ModularityAndLanglandsExtensions §3.31; transport to the component → DeformationAndDerivedPatchingAlgebra §7.3.

Overlap check: read HigherHidaAndColemanTheory (§9.5), AutomorphicBundlesPartII (§§7.0–7.3, 8.6–8.9) and GSp4NonregularModularityLifting (it consumes this roadmap's E6, S7 and F8, which the change leaves untouched). One shared object: the pairing of P20 Proposition 15.2.4.1. This roadmap cites ModularityAndLanglandsExtensions §3.31 as its owner. AutomorphicBundlesPartII §7.0 also states that pairing for the weights (a, 2); that is a matter between those two roadmaps on main, and this roadmap owns neither statement.

Source independence: changed passages only: 3 passages (the contracts at lines 1470, 1472 and 1502) compared with 1 source (P20, Theorem 15.2.3.1 and Proposition 15.2.4.1). The only shared wording is the formula "π_f ⊗ π(λ)^h is automorphic", which the statement forces. Largest share: BCGP21, 109 of 282 mentions of a source id at this head; the diff adds two P20 locators. No layer is added, removed or reordered, so the earlier comparison of contents with BCGP21 stands: independent.

Research link: Layer 3 is Pilloni's theorem that the singular Klingen family has zero Euler characteristic (P20 Theorem 15.2.1, Pilloni 2020). Layers 4–9 supply inputs to the abelian-surface results of Boxer–Calegari–Gee–Pilloni: potential modularity (BCGP21, 2021) and modularity theorems (BCGP25, 2025). This line rests on the README's Summary and on P20 §15.2.

## Not verifiable

- none

Automatic checks set aside as false positives: the check that a pull request changes nothing outside the roadmap folder under review counted the 36 other roadmap folders of this pull request as outside changes; those folders belong to this pull request and each has its own review, and nothing else changes outside them.

## Source issues

- **Misprint** in P20 at Proposition 15.2.4.1, p. 109: the source says the parameter has positive first coordinate; it should be negative, as for the singular parameters of §§15.2.1–15.2.3, with k = −λ₁ − 1 ≥ 0; affects a stated result.
- **Misprint** in P20 at Theorem 15.2.2.1(2), p. 108: the source says the large-weight bound is λ₁ ≥ R; it should be −λ₁ ≥ R, since λ₁ < 0 throughout §15.2.2; affects a stated result.
- **Misprint** in P20 at Corollary 15.2.3.1, p. 108: the source says the degree-one group without localization at m; it should be the localized group, as in the degree-zero display and the proof; affects nothing.
- **Misprint** in P20 at the proof of Corollary 15.2.3.1, p. 109: the source says the boundary sheaf is ω² when k = 2; it should be k = 0, as stated two lines earlier; affects nothing.

## For the human reviewers

- The board's design plan for this roadmap still declares gap:gsp4-singular-balance, with supplier AutomorphicFormsOnReductiveGroups §6.6, but the README at this head no longer uses it. Whether the intake should stop announcing the gap is the operator's decision.
