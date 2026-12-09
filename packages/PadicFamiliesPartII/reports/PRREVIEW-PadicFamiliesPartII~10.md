# Review of PadicFamiliesPartII (pull request #4856 at 0bcebc6)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 12 changed lines since `6efc72c`. Checked: how §3.5 now obtains its former multiplicity-balance contract from ModularityAndLanglandsExtensions §3.31 (in the coordinates of its §3.29) and AutomorphicBundlesPartII §§7.3 and 8.9, each read on main; the P20 locators of the new text, read in the source; the Layer 3 dependency list; the supplier order; the build; and the pull request's text. There is no finding: the cited sections exist on main, precede this roadmap in the merge order and state what the new contracts say, and the change of coordinates between the two suppliers (λ₁ = −k−1 against λ₁ = k+1) is right. The folder has not changed since the previous review, so its three small corrections and one format note stand and are repeated here, none blocking: the route's step from interior to localized cuspidal cohomology is not attributed to the section that proves it, the Scope list does not name the new supplier sections, and the description does not mention this roadmap's new supplier. One point of board bookkeeping is left for a human.

## C01 — The new contracts take §3.5 from interior cohomology to localized cuspidal cohomology without naming the section that makes that step, and the section named instead gives only a summed equality

An implementer of §3.5 who follows the contracts gets the interior decomposition and the pairing within packets, but is not told where the identification of localized cuspidal (subcanonical) cohomology with interior cohomology comes from; the specialization of `M_Kli,m` at weight k is cuspidal cohomology. The §7.3 contract (line 1470) says that AutomorphicBundlesPartII §7.3 "with ModularityAndLanglandsExtensions §3.31 … gives … equality of the localized coherent multiplicities". AutomorphicBundlesPartII §7.3 is P20 Theorem 15.2.3.1 (p. 108), which decomposes the interior groups, without localization. The proof of P20 Theorem 15.2.1 (§15.2.5, p. 109) specializes to the localized complex with `(−D)` and invokes Corollary 15.2.3.1, whose proof is the non-Eisenstein boundary vanishing. On main that step is AutomorphicBundlesPartII §8.6 (P20 Corollary 15.2.3.1; §8.7 gives it for every weight (a, 2)), and neither is named. The section that is named, §8.9, gives h¹ = h⁰ summed over the localization, while the route needs the equality at each finite representation, because the ordinary projector acts on the p-component of π_f: summed dimensions 2 = 2 are compatible with ordinary parts 2 and 1 (π ⊕ π′ in degree 0 and π ⊕ π″ in degree 1, π′ ordinary, π″ not). No stated result is affected, since §§8.6 and 8.7 lie in the closure of §8.9's *Needs:* line.

The smallest repair: name AutomorphicBundlesPartII §8.6 in the §7.3 contract sentence, in the *Needs:* line of §3.5 (line 341) and in the Layer 3 dependencies (line 355); for instance "With §8.6 (over ℚ, localized subcanonical cohomology equals interior cohomology in degrees 0 and 1) and ModularityAndLanglandsExtensions §3.31 this gives …". §8.9 can stay as the check on the summed count.

## C02 — The Scope list of what is left to other roadmaps does not name the new supplier sections

Under Scope and ownership, the sentence "Left to other roadmaps, by section" (line 1314) lists AutomorphicBundlesPartII only at §§5.1–5.2 and 8.8 and does not mention ModularityAndLanglandsExtensions, so a reader looking there for the owner of the §3.5 input that used to be a declared contract does not find it. A possible addition: "the interior decomposition of singular-weight Siegel cohomology at large weight and the summed coherent dimension equality (AutomorphicBundlesPartII §§7.3, 8.9); general type and multiplicity one of global GSp₄ packets with a holomorphic limit of discrete series at infinity (ModularityAndLanglandsExtensions §3.31)".

## C03 — The description does not say that this roadmap's contract is closed by roadmaps other than its declared supplier, which makes ModularityAndLanglandsExtensions a new supplier

The description itemizes SelmerIwasawaCohomologyPartII as a gap closed by citing a roadmap other than the declared one and AbelianSurfacesModularity as a gap closed by a deduction; PadicFamiliesPartII is both and is not itemized (it is counted only in "4 of sections that `main` already had"). Its gap:gsp4-singular-balance, declared on AutomorphicFormsOnReductiveGroups §6.6, becomes a combination of AutomorphicBundlesPartII §§7.3 and 8.9 with ModularityAndLanglandsExtensions §3.31, a roadmap this README did not cite before (new heading "From TauCetiRoadmap.ModularityAndLanglandsExtensions"). A bullet that would say it: "In PadicFamiliesPartII, gap gsp4-singular-balance, declared on AutomorphicFormsOnReductiveGroups §6.6, becomes citations of AutomorphicBundlesPartII §§7.3 and 8.9 and ModularityAndLanglandsExtensions §3.31 (P20 Theorem 15.2.3.1 and Proposition 15.2.4.1), all on `main`; ModularityAndLanglandsExtensions is a new supplier of that roadmap."

## N01 — In the Layer 3 dependency list (line 355) the new ModularityAndLanglandsExtensions §3.31 entry stands after SmoothRepresentationsOfLocalGroups, out of the list's alphabetical order.

## Verified sound

Previous review (at `34bb553`): accepted, no finding. The folder is identical at this head, so its small corrections C01–C03 and format note N01 are not repaired; each was re-verified against the text and the suppliers and is repeated above.

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §7.3 contract, threshold and centre (line 1470) | test R_sing = 5; k = 4, 3 | k=4: −λ₁ = 5 ≥ 5, c = 8 = −λ₁+3 (P20 line 4934); k=3: −λ₁ = 4 < 5, excluded | agrees with AutomorphicBundlesPartII §7.3 | none |
| §3.31 contract, coordinates (line 1502) | k = 0, 4 | weights (k+2,2) = (2,2), (6,2); §3.29 minimal type (p+1,2) gives p = 1, 5 = k+1; P20 has λ₁ = −1, −5 | conversion correct | none |
| §3.31 contract, hypotheses against §3.5 | ρ̄ absolutely irreducible, unramified outside Np | §3.31 asks: unramified outside Np, non-Eisenstein, irreducible residual representation; §3.5 supplies all three | met | none |
| §8.9 contract (line 1472) | k = 0, 1 | `Ω^(k,2)` has weight a = k+2 = 2, 3 ≥ 2; §8.9 over ℚ states summed h¹ = h⁰, neat prime-to-p level | agrees | none |
| §3.5 route, per-representation step (line 339) | summed against ordinary parts | degree 0: π⊕π′; degree 1: π⊕π″; sums 2 = 2, ordinary parts 2 ≠ 1 | §8.9 alone insufficient; §7.3 + §3.31 give it per π_f | C01 |
| §3.5 route, interior to cuspidal (line 341) | P20 §15.2.5 (lines 5001–5009) | specialization is `H^i(Ω(k,2)(−D))_m`; §7.3 is interior; Corollary 15.2.3.1 = AutomorphicBundlesPartII §8.6, reached through §8.9 → §8.7/§8.8 → §8.6 | supported, unnamed | C01 |
| §3.5 Check 3 against the new import (line 347) | k = 0 | P20/AutomorphicFormsOnReductiveGroups: λ₁ = −1; ModularityAndLanglandsExtensions: λ₁ = +1; line 1502 states the change of coordinates | no contradiction | none |
| Layer 3 dependencies (line 355) | diff of the list | adds AutomorphicBundlesPartII §7.3, §8.9 and ModularityAndLanglandsExtensions §3.31, drops the gap token; equals the change to the §3.5 *Needs:* line; 0 occurrences of the old token remain in the folder | agrees | N01 |
| §3.5 headline, components (line 337) | p = 5, p = 2 | p = 5: 4 components, each residue class of k contains k ≥ R_sing − 1; p = 2: `Λ₁` local, one component | witness in each component | none |

- Source locators: the new text cites P20 Proposition 15.2.4.1 twice; read at p. 109 (P20 lines 4986–4991); also read Theorem 15.2.2.1, Theorem 15.2.3.1 and Corollary 15.2.3.1, p. 108 (lines 4922–4967), and §15.2.5, p. 109 (lines 5001–5009). 0 wrong. The README flags no locator as unverified. The seeded sample (§§2.9, 4.8, 4.10, 5.3, 5.6, 5.10, 6.1a, 6.2, 6.3, 7.3, 7.5, 7.7, 8.5, 9.3, 9.6) lies wholly in untouched text the change does not affect.
- Cross-roadmap citations resolved on main and at this head (identical there): ModularityAndLanglandsExtensions §§3.29, 3.31; AutomorphicBundlesPartII §§7.0, 7.3, 8.6–8.9; 0 missing. This pull request does not change either supplier folder. No open pull request changes this roadmap or drops an id it cites.
- Merge order: AutomorphicFormsOnReductiveGroups (66), EndoscopicTransferAndUnitaryTraceComparison (161), ModularityAndLanglandsExtensions (270) and AutomorphicBundlesPartII (277) precede PadicFamiliesPartII (279); all are on main. Dependency check output: `depcheck: 37 roadmaps, 193 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks at this head: all passed. Files changed by the pull request: 37, each a README of one of its own roadmap folders; nothing outside them.
- `lake env lean` on `Suggested.lean`: exit 0, no output. The file declares nothing and the diff does not touch it, so there is no `#check` comparison and no one-tactic probe; the docstring's reason why §3.5 is not statable (no Siegel threefolds over ℤ_p, no Klingen family at the pins) still holds.
- README at `6efc72c` against the head: 9 layers, none removed, retitled or added; the only text removed is the contract paragraph for the closed gap, whose content the three citations carry.
- Downstream use: §3.5 (zero Euler characteristic of `M_Kli,m` on each component of `Spec Λ₁`), 8 clauses: Siegel threefold, level and models → PELModuli §M5.1, ShimuraCompactifications §§4.1, 4.3; `M_Kli` perfect with control → HigherHidaAndColemanTheory §§9.4, 9.8; prime-to-Np Hecke action and localization → §3.4; isolated ordinary refinement at large k → HigherHidaAndColemanTheory §9.5; interior decomposition → AutomorphicBundlesPartII §7.3; localized cuspidal equals interior → AutomorphicBundlesPartII §8.6 (unnamed, C01); m_h = m_g = 1 → ModularityAndLanglandsExtensions §3.31; transport to the component → DeformationAndDerivedPatchingAlgebra §7.3.

Overlap check: read HigherHidaAndColemanTheory (§9.5), AutomorphicBundlesPartII (§§7.0–7.3, 8.6–8.9) and GSp4NonregularModularityLifting (a consumer of untouched sections); one shared object, the pairing of P20 Proposition 15.2.4.1, owned by ModularityAndLanglandsExtensions §3.31 and cited, not restated, here.

Source independence: changed passages only: 3 passages (the contracts at lines 1470, 1472 and 1502) compared with 1 source (P20 Theorem 15.2.3.1, Proposition 15.2.4.1), none shared beyond the formula "π_f ⊗ π(λ)^h is automorphic", which the statement forces; largest share BCGP21, 109 of 282 source-id mentions; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: Layer 3 is Pilloni's theorem that the singular-weight Klingen family has zero Euler characteristic (P20 Theorem 15.2.1, Pilloni 2020); Layers 4–9 supply inputs to Boxer–Calegari–Gee–Pilloni's potential modularity (BCGP21) and modularity (BCGP25) of abelian surfaces. Rests on the README's Summary and P20 §15.2.

## Not verifiable

- none

## Source issues

- **Misprint** in P20 at Proposition 15.2.4.1, p. 109: the source says the parameter has positive first coordinate; it should be negative, as for the singular parameters of §§15.2.1–15.2.3 with k = −λ₁ − 1 ≥ 0; affects a stated result.
- **Misprint** in P20 at Theorem 15.2.2.1(2), p. 108: the source says the large-weight bound is λ₁ ≥ R; it should be −λ₁ ≥ R, since λ₁ < 0 throughout §15.2.2; affects a stated result.
- **Misprint** in P20 at Corollary 15.2.3.1, p. 108: the source says the degree-one group without localization at m; it should be the localized group, as in the degree-zero display and the proof; affects nothing.
- **Misprint** in P20 at the proof of Corollary 15.2.3.1, p. 109: the source says the boundary sheaf is ω² when k = 2; it should be when k = 0, as stated two lines earlier; affects nothing.

## For the human reviewers

- The board's design plan for this roadmap still declares gap:gsp4-singular-balance (supplier AutomorphicFormsOnReductiveGroups §6.6), while the README at this head no longer uses it. Whether the intake stops announcing it is the operator's decision.
