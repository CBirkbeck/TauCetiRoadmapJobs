# Review of PadicFamiliesPartII (pull request #4856 at 3c041af)

**Verdict:** accepted

**Summary.** An incremental re-review of the 8 lines changed since `0bcebc6`, and a check of the pull request's title and description against this head. The change names AutomorphicBundlesPartII §8.6 as the step from localized subcanonical to interior cohomology in §3.5 (its *Needs:* line, the Layer 3 dependencies and the §7.3 contract) and lists the new supplier sections under Scope and ownership; §8.6 exists on main, precedes this roadmap in the merge order and states what the contract says, and its P20 locator is right. The description's paragraph on this roadmap agrees with the head. There is no finding and no small correction; one format note is carried, not blocking. One point of board bookkeeping is left for a human.

## N01 — In the Layer 3 dependency list (line 355) the ModularityAndLanglandsExtensions §3.31 entry stands after SmoothRepresentationsOfLocalGroups, out of the list's alphabetical order.

## Previous findings

The previous report (at `0bcebc6`) had no finding (no R-numbered point). Its small corrections and format note:

- C01 — repaired: "With §8.6 (over ℚ and after localization at a non-Eisenstein ideal, the cohomology of `Ω^(k,2)(−D)` in degrees 0 and 1 maps isomorphically onto interior cohomology; P20 Corollary 15.2.3.1, p. 108)"; §8.6 also in lines 341 and 355.
- C02 — repaired: line 1314 now lists "(AutomorphicBundlesPartII §§7.3, 8.6, 8.9)" and "(ModularityAndLanglandsExtensions §3.31)" with what each supplies.
- C03 — repaired: the description has a PadicFamiliesPartII item naming AutomorphicBundlesPartII §§7.3, 8.6, 8.9 and ModularityAndLanglandsExtensions §3.31, and says the latter "is a new supplier of that roadmap".
- N01 — not repaired: "SmoothRepresentationsOfLocalGroups §SR.4.5; ModularityAndLanglandsExtensions §3.31; gap:partial-hasse-regularity." Repeated above.

## Verified sound

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §3.5 | AutomorphicBundlesPartII §8.6 | yes, main, "8.6 Localized degrees zero and one" | yes: `H^i_sub,m ≃ H̄^i_m` for i = 0, 1, applied to P20's large `Ω^(k,2)` range | new in this change |
| §3.5 | AutomorphicBundlesPartII §7.3 | yes, main | yes: interior H⁰, H¹ of `Ω^(k,2)`, k ≥ R_sing − 1, λ₁ = −k−1, c = k+4 | unchanged |
| §3.5 | AutomorphicBundlesPartII §8.9 | yes, main | yes: summed h¹ = h⁰ over ℚ under EndoscopicTransferAndUnitaryTraceComparison §11.1 | unchanged |
| §3.5 | ModularityAndLanglandsExtensions §3.31 | yes, at this head (the pull request's changes to that folder do not touch §3.31) | yes: general type; `π_f⊗π(λ)^h` automorphic iff `π_f⊗π(λ)^g`, multiplicity one | unchanged |
| §3.5 | AutomorphicFormsOnReductiveGroups §6.5, §6.6 | yes, at this head | yes: limits of discrete series, GSp₄ large-weight classification | unchanged |
| §3.5 | HigherHidaAndColemanTheory §9.5, §9.8 | yes, main | yes: isolated spherical Klingen refinement; two-term singular-weight control | unchanged |
| §3.5 | EndoscopicTransferAndUnitaryTraceComparison §11.1 | yes, at this head | yes: GSp₄–GL₄ transfer for general type | unchanged |
| §3.5 | DeformationAndDerivedPatchingAlgebra §7.3 | yes, main | yes: minimal finite free representatives, residual detection | unchanged |

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §7.3 contract with §8.6 (line 1470) | test R_sing = 5; k = 4, k = 3 | k = 4: −λ₁ = 5 ≥ 5, in §8.6's "large `Ω^(k,2)` range"; k = 3: −λ₁ = 4 < 5, excluded on both sides | agrees with AutomorphicBundlesPartII §§7.3, 8.6 | none |
| §8.6 as quoted: degrees claimed | i = 0, 1, 2 | §8.6: `H^i_sub,m ≃ H̄^i_m` for i = 0, 1 only; contract claims degrees 0 and 1 only; P20 proof: `H⁰(Ω^(k,2)⊗O_D)_m = 0` gives injectivity in degree 1 | not overstated | none |
| §3.5 route, per-representation step (line 339) | packet {π, π′}, π′ ordinary; previous counter-instance π ⊕ π″ | with §8.6 + §7.3: degree 0 = ⊕π_f^K·m_h, degree 1 = ⊕π_f^K·m_g; §3.31: m_h = m_g = 1 at the same π_f; ordinary parts 2 = 2; π ⊕ π″ excluded | equality at each π_f now attributed | none |
| P20 Corollary 15.2.3.1 locator | printed page | statement and start of proof before the running head "109" (P20 lines 4955–4968): p. 108 | locator right | none |
| Scope sentence (line 1314) against contracts | three clauses against lines 1470, 1472, 1502 | interior decomposition ↔ §7.3; subcanonical = interior, degrees 0, 1 ↔ §8.6; summed equality over ℚ ↔ §8.9; general type, multiplicity one, exchange ↔ §3.31 | agrees | none |

The rows of the previous review for untouched statements stand as in the previous review, of `0bcebc6`.

- Source locators checked against the text: 1 new (P20 Corollary 15.2.3.1, p. 108), right. The README flags no locator as unverified. The seeded sample (§§1.3, 2.9, 3.1, 4.4, 4.6, 5.6, 5.8, 5.9, 6.3, 6.4, 7.1a, 7.6, 8.4, 9.1, 9.6) lies wholly in untouched text that the change neither cites nor affects.
- Cross-roadmap citations resolved: 8 rows above, 0 missing. Merge order: AutomorphicFormsOnReductiveGroups (66), ModularityAndLanglandsExtensions (271), AutomorphicBundlesPartII (279) precede PadicFamiliesPartII (281); all on main. Dependency check output: `depcheck: 34 roadmaps, 151 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks at this head: all passed in the worker's run. 14 supplier contracts inherited from main stay declared in untouched text, as before this pull request (its description counts only gsp4-singular-balance for this roadmap).
- `lake env lean` on `Suggested.lean`: exit 0, no output. The file declares nothing and the change does not touch it; no `#check` comparison or one-tactic probe applies.
- README at the merge base against the head: 9 layers, none removed, retitled or added; one heading added ("From TauCetiRoadmap.ModularityAndLanglandsExtensions").
- Pull request's text: the title and the PadicFamiliesPartII item were read against the head. Each clause holds: §§7.3, 8.6, 8.9 and §3.31 are on main; they are named in the *Needs:* line of §3.5 (341), the Layer 3 dependencies (355), the supplier contracts (1470–1472, 1502) and Scope and ownership (1314); AutomorphicFormsOnReductiveGroups stays a supplier for §§6.5–6.6 (1496). "51 README files and twelve Lean files" equals the diff (51, 12); 132 + 32 = 164 as in the title. No heading of this folder removed, no Lean declaration removed. The description beyond the quoted cut was not read.
- Files changed by the pull request outside its own roadmap folders: none.

Overlap check: read HigherHidaAndColemanTheory (§§9.5, 9.8), AutomorphicBundlesPartII (§§7.3, 8.6, 8.9) and GSp4NonregularModularityLifting (a consumer of untouched sections); one shared object, the pairing of P20 Proposition 15.2.4.1, owned by ModularityAndLanglandsExtensions §3.31 and cited, not restated, here. The one other open pull request that changes this roadmap (the marking of core roadmaps) merges cleanly with this one; no cited id is dropped by an open pull request.

Source independence: changed passages only: 2 passages (the §8.6 clause of the contract at line 1470 and the Scope clause at line 1314) compared with 1 source (P20 Corollary 15.2.3.1 and its proof, pp. 108–109), none shared; largest share BCGP21, as in the previous review; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: Layer 3 is Pilloni's theorem that the singular-weight Klingen family has zero Euler characteristic (P20 Theorem 15.2.1, Pilloni 2020); Layers 4–9 supply inputs to Boxer–Calegari–Gee–Pilloni's potential modularity (BCGP21) and modularity (BCGP25) of abelian surfaces. Rests on the README's Summary and P20 §15.2.

## Not verifiable

- none

Automatic checks set aside as false positives: a run of the checks on this folder alone reports the pull request's other roadmap folders as changes outside the folder; they are the pull request's own folders, each with its own review.

## Source issues

- **Misprint** in P20 at Proposition 15.2.4.1, p. 109: the source says the parameter has positive first coordinate; it should be negative, as for the singular parameters of §§15.2.1–15.2.3 with k = −λ₁ − 1 ≥ 0; affects a stated result.
- **Misprint** in P20 at Theorem 15.2.2.1(2), p. 108: the source says the large-weight bound is λ₁ ≥ R; it should be −λ₁ ≥ R, since λ₁ < 0 throughout §15.2.2; affects a stated result.
- **Misprint** in P20 at Corollary 15.2.3.1, p. 108: the source says the degree-one group without localization at m; it should be the localized group, as in the degree-zero display and the proof; affects nothing.
- **Misprint** in P20 at the proof of Corollary 15.2.3.1, p. 109: the source says the boundary sheaf is ω² when k = 2; it should be when k = 0, as stated two lines earlier; affects nothing.

## For the human reviewers

- The board's design plan for this roadmap still declares gap:gsp4-singular-balance (supplier AutomorphicFormsOnReductiveGroups §6.6), while the README at this head no longer uses it. Whether the intake stops announcing it is the operator's decision.
