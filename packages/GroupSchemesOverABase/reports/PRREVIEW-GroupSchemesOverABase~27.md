# Review of GroupSchemesOverABase (pull request #4172 at 1218a13)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `f141f54`. The one changed line adds ReductiveGroups §9B.1 to the *Needs:* line of 7.1 (the quotient `T/W`). The pull request moves 9B's headline theorem there: the constructed model is split reductive with the given root datum. §9B.1 exists under the same heading on `main`, and that text already proves split reductivity, so the citation is true and creates no upward or cyclic edge. I also checked the statements that cite 7.1 (7.2 and 7.4, with their Steinberg locators), the other supplier ids on the changed line, the automatic checks and the elaboration. There are no findings, no small corrections and one format note. The previous review left no finding open, and nothing is left for a human to decide.

## N01 — "ReductiveGroups 9B and 9B.1" names a subsection beside the sub-layer that contains it

In 7.1's *Needs:* line (line 1080) a reader cannot tell what §9B.1 adds to 9B. If the point is that 7.1 uses §9B.1's theorem that the model `𝒢_R` is split reductive, "ReductiveGroups 9B (the models `𝒢_R`) and §9B.1 (their split reductivity)" would say so. 6.1, 7.2 and 7.4 rest on the same fact through Convention 7 and cite 9B alone.

## Verified sound

| # | Statement | Instances tried | Values computed on each side | Result |
| --- | --- | --- | --- | --- |
| 1 | 7.1: `ℤ[X*(T)]^W` is polynomial over `ℤ[X*(G)]` on orbit sums of lifted fundamental weights; `T/W` smooth | `SL₂`; `GL₃`; `SL₂ × 𝔾_m` | `ℤ[t+t⁻¹]` (`t²+t⁻² = (t+t⁻¹)²−2`), `𝔸¹`; `ℤ[e₁,e₂,e₃^{±1}]`, `𝔸²×𝔾_m`; `ℤ[t+t⁻¹, s^{±1}]`, `𝔸¹×𝔾_m` | true; matches the three Checks |
| 2 | 7.1, hypothesis "derived group simply connected" (negative control) | `PGL₃`, excluded | dominant monoid of the root lattice: generators `ϖ₁+ϖ₂`, `3ϖ₁`, `3ϖ₂`, relation `3ϖ₁+3ϖ₂ = 3(ϖ₁+ϖ₂)`; graded ring `k[x,y,z]/(xy−z³)`, singular | hypothesis needed and present |
| 3 | 7.1: formation of `T/W` commutes with base change | `SL₂` over `𝔽₂` | `W` permutes the monomial basis, so invariants over every ring are spanned by orbit sums: `𝔽₂[t^{±1}]^W = 𝔽₂[t+t⁻¹]` | true |
| 4 | Changed citation: ReductiveGroups §9B.1 proves the 9B model split reductive (used by Convention 7 and 7.1) | `main` at `fe82f6a`; merge base; this head | heading "9B.1 Integral open cells" in all three; `main`: "these charts … prove that the model is split reductive"; head adds "§9B's headline target" | resolves on `main` |
| 5 | §9B.1's Check on `SL₂` (the supplier fact 7.1 rests on) | `SL₂` over `𝔽₂` | chart `D(a)`: `2·1·2 = 4`; translate `D(c)`: 4; overlap `a=c=1`: 2; union `6 = |SL₂(𝔽₂)|`; dimension `1+2 = 3` | true |
| 6 | Direction of the new edge 7.1 → ReductiveGroups §9B.1 | §9B.1's two *Needs:* lines; ReductiveGroups README searched for this roadmap | §9B.1 needs §9A, §9B.0, ReductiveGroups Layer 7 only; ReductiveGroups never cites GroupSchemesOverABase | no cycle |
| 7 | ModularCurves 0C on the changed line (quotient by the finite constant `W`) | label table of ModularCurves at head; its Layer 0 diff | `0C → §0.3`; §0.3 keeps `Spec A^G`; only the fppf quotient by a finite locally free subgroup moves (from §0.2 to §0.10) | still resolves |
| 8 | 7.2 (cites 7.1): `O(G)^G → O(T)^W` isomorphism; Steinberg 1965, Lemma 6.2, Cor. 6.4, Thm 6.1(b), Lemma 6.3, pp. 62–63 | steinberg1965 lines 592–624; `SL₂` | 6.1–6.3 on p. 62, 6.4 on p. 63, `K` algebraically closed, `G` semisimple; trace `↦ t+t⁻¹`, `ℤ[tr] ≅ ℤ[t+t⁻¹]` | locators and statement agree |
| 9 | 7.4 (cites 7.1): Steinberg section; Steinberg 1965, Thms 1.4, 7.1, 7.9, 8.1 | steinberg1965 lines 77–82, 770–772, 842–843, 928–932; `SL₂` | 1.4 cross-section (`G` simply connected), 7.1 `N ≅ V`, 7.9 `p|N` iso, 8.1 regular ⇔ conjugate into `N`; `n = [[0,1],[−1,0]]`, `κ(c) = [[−c,1],[−1,0]]`, trace `−c` | true |

- Previous review: no finding open. Its last finding (R01, the provenance paragraph) was already repaired, and the change does not touch that paragraph.
- Dependency check (the brief's command): `depcheck: 51 roadmaps, 251 edges, 0 problem(s)`. No UPWARD, CYCLE or `moved:` line.
- Gate rerun: every counter 0 except `outside-folder=41`, all of them folders the pull request owns. The diff outside those folders is empty. The worker's own gate passed every check.
- Elaboration: `lake env lean` on `Suggested.lean` gives 25 `declaration uses sorry` warnings and no other message. The file is unchanged since the merge base (0 declarations added, removed or restated), so the binder comparison of earlier rounds stands.
- Source locators checked against the text: 8 (Steinberg 1965: Lemma 6.2, Cor. 6.4, Thm 6.1(b), Lemma 6.3, Thms 1.4, 7.1, 7.9, 8.1).
- Cross-roadmap citations resolved at this head: 13. ReductiveGroups §9B.1, 9B, §8.1, §8.2, Layer 9D's relative bullet and Layer 7; ModularCurves 0B, 0C, 0E; EquivariantIntersectionTheory 1.1, 1.3; SchemeAndStackFoundations §§0.6, 3.4. All other SchemeAndStackFoundations ids of the supplier contracts are present too.
- Citation leads: `IsMultiplicativeType.exists_etale_cover` and `IsMultiplicativeType.isotrivial` are declared in `Suggested.lean`.
- Seeded sample: only 7.2 and 7.4 cite the changed section (rows 8–9). The other sampled targets lie in untouched, unaffected text, and the rows of earlier rounds stand for them.

Downstream use: not rerun in full (review of the change). For 7.1, 5 clauses:
- `(G, T)` split reductive, a base change of `𝒢_R`: Convention 7, ReductiveGroups §8.1 and §9B.1.
- `W` acting on `T`: ReductiveGroups Layer 7 (§7.2 at this head) and Convention 6's `RootPairing`.
- The quotient `Spec_S (O_T)^W`: ModularCurves 0C (§0.3).
- Polynomiality of `ℤ[X*(T)]^W`: this item, with Bourbaki Lie VI §3 no. 4 Thm 1 as its locator.
- Smoothness and base change: this item.

Overlap check: read ReductiveGroups (on `main` and at this head), PurityForFlatCohomology (`main`) and HorosphericalHomogeneousSpaces (`main`).
- The split reductive models `𝒢_R` are owned by ReductiveGroups (§8.1, 9B) and cited here.
- Groups of multiplicative type over a base are owned here, and PurityForFlatCohomology cites them (`TauCetiRoadmap/PurityForFlatCohomology/README.md` lines 72–73 and 144–149).
- HorosphericalHomogeneousSpaces cites ReductiveGroups Layer 4 for tori over a field and shares nothing with this roadmap.
- No id cited here is dropped by an open pull request, and no second copy exists. The change adds no object.

Source independence: changed passages only. The one changed line lists roadmap section ids and has no source counterpart: 1 passage compared, none shared. The arrangement was not compared, since no layer is added, removed or reordered. The largest share of locators is SGA 3 (79 of about 136 source mentions), as in earlier rounds.

Research link: the README's Research context places Layer 5 against SGA 3 Exp. X, Remarques 8.7 (specialization inequalities over a discrete valuation ring). It places Layers 1–2 against the Grothendieck–Serre conjecture (Česnavičius 2022, Conj. 3.1.1), known for tori by Colliot-Thélène–Sansuc. Layer 7 is Steinberg 1965's map and cross-section over a base. Source: the README.

## Not verifiable

- Bourbaki, Lie VI, §3, no. 4, Thm. 1, the polynomiality locator of 7.1: not in the sources cache. The line is untouched, and earlier rounds carried it the same way.
- I did not read the heads of the other open pull requests that change ReductiveGroups or this roadmap. The overlap computation reports that each merges cleanly with this one and drops no id cited here.

Automatic checks set aside as false positives: the check that a pull request changes no file outside the roadmap folder under review (it keeps edits that no review read from merging) counted 41 such files when run again by hand. Every one is in a folder that this pull request owns and that has its own review, and the change outside those folders is empty.

## Source issues

- none

## For the human reviewers

- none
