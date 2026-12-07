# Review of RemainingAndMainTermsOfSecondMoments (pull request #3533 at 803f4cc)
Folder: `TauCetiRoadmap/ShortGRH/RemainingAndMainTermsOfSecondMoments/`
**Verdict:** accepted

**Summary.** An incremental re-review: the folder has 0 changed lines since `619b15a`, so this round read the pull request's title and description against the head and resolved again the supplier sections that changed in the pull request since then. The description now states the new Layer 9, the proof route of 7.4 and its new supplier, so the previous small correction is repaired; the supplier edits since `619b15a` do not touch any section this roadmap cites. Accepted, with one format note carried over (the *Needs:* line of 7.4), not blocking. Nothing new is left for a human to decide beyond the note on the formal proof's licence.

## N01 — The *Needs:* line of 7.4 (lines 1087–1092) does not list every section its proof route names

Carried from the previous review; the folder is unchanged. The route uses the density `δ(Φ₀, β)` of SiegelWeilAndRallisFormulasOnUnitaryGroups §3.1 (c), the Gauss sum `G(η)` of its §3.4 (b) and, through §3.7 (a), the place data of its §3.6; the line lists §3.3 (a), §3.7 (a), §3.4 (c), (d) only. The line could list the sections the route names.

## Questions for the author

- Is Layer 9 meant to stay once the comparison layers of the family are dissolved into the sections that introduce the objects, as the description announces for the other roadmaps? 9.1 is one statement about the object of 1.1, and once Layer 9 is on main its id stays. The description does not say which way this roadmap goes, so this could not be settled from the text.

## Previous findings

The review of `619b15a` had no findings (no R-numbered remark). Its two other remarks:

- C01 — repaired: the description now reads "the new section 9.1 forms a new last layer, Layer 9 …" and "7.4 gains a *Proof route* through Siegel's class-sum formula, … a roadmap that this one did not cite before".
- N01 — not repaired: the *Needs:* line of 7.4 still lists "§3.3 (a), §3.7 (a), §3.4 (c), (d)" of SiegelWeilAndRallisFormulasOnUnitaryGroups and not §3.1 (c), §3.4 (b), §3.6. Carried as N01 above.

## Verified sound

| Statement | Instances | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| 9.1 (a), local factor (cited by the description) | `N𝔭 = 5`, `r = 3`, `μ = 2` | `Σ_e s(e)·5^(−5e) = ∏_{i<3}(1 − 5^(i−5))⁻¹ = 244140625/241722624 ≈ 1.01000`; bound factor `(1 − 1/25)⁻¹ ≈ 1.04167` | holds | none |
| 9.1 (a), count input (HermitianFormsAndLattices §4.10 (a)) | `q = 5`, `j = 3`, `e = 1, 2` | `s(1) = 31 ≤ 125`; `s(2) = 806 ≤ 15625` | holds | none |
| Description: "a new last layer, Layer 9 … on which no section of Layers 1–8 rests" | head | 8 layers at the merge base, 9 at the head; 9.1 is named in Layers 1–8 only by the **In standard terms** paragraph of 1.1, outside its *Needs:* line ("*Needs:* none") | agrees | none |
| Description: 7.4 "uses SiegelWeilAndRallisFormulasOnUnitaryGroups §3.3 (a), §3.4 (c), (d) and §3.7 (a) … and the class sums of AdelicUnitaryGroupsAndAlgebraicModularForms §1.4" | head, lines 1023–1092; merge base | route and *Needs:* line name exactly these; 0 mentions of SiegelWeilAndRallisFormulasOnUnitaryGroups at the merge base | agrees | none |
| Description table: "8.2: ArithmeticStatisticsPartI; a new section 9.1" | head | 8.2 (a) route and *Needs:* cite ArithmeticStatisticsPartI §0.9 (not cited at the merge base); 9.1 cites HermitianFormsAndLattices §4.10 (a) | agrees | none |
| Description: "One section is new (… 9.1)"; no Lean declaration removed or restated | diff against main | headings: 0 removed, 2 added (Layer 9, 9.1); `Suggested.lean`: 0 changed lines, no declarations | agrees | none |
| 7.4 *Needs:* line | route against line | route names §3.1 (c), §3.4 (b), §3.6 there; line lacks them | form | N01 |

The rows of the previous review for the untouched statements (7.4, 8.2 (a), 6.2, 6.3, 1.2, the headlines) stand as in the previous review, of `619b15a`.

- Source locators checked against the text: none this round; the folder is unchanged and no locator is added or altered.
- Cross-roadmap citations resolved again at this head: 11 section headings (SiegelWeilAndRallisFormulasOnUnitaryGroups §3.1, §3.3, §3.4, §3.6, §3.7; AdelicUnitaryGroupsAndAlgebraicModularForms §1.4, §2.3; SecondMomentsOfPoincareSeries §4.1, §4.2; PairsOfFramesAtOnePlace §6.1). The edits to those three family READMEs since `619b15a` are in AdelicUnitary 3.3 (a), SecondMoments 2.2 and 4.3, SiegelWeil 1.4 and its scope section: none is a cited section.
- Library declarations opened at the pin: none this round (no changed passage names one).
- Record: 8 layers at the merge base, 9 at the head; no heading, layer, lettered item or Lean declaration removed.
- Dependency check: `depcheck: 51 roadmaps, 249 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with no message; the file has `import Mathlib`, a docstring and a namespace and no declarations, so there was nothing to compare by `#check @` or to probe with one tactic.
- Automatic checks: the worker's run at this head passed every check.
- Downstream use: not rerun (incremental; the consumers' statements, SecondMomentsOfPoincareSeries §4.13 and §4.14, are untouched).

Overlap check: read SiegelWeilAndRallisFormulasOnUnitaryGroups (this head), SecondMomentsOfPoincareSeries, PairsOfFramesAtOnePlace and the ShortGRH index; BesselPoincareSeriesAndGramBounds stands as read in the previous review; the one shared object of the change, the count of submodules of given colength over a discrete valuation ring, is owned by HermitianFormsAndLattices §4.10 and cited by 9.1.

Source independence: changed passages only; no passage changed since `619b15a`, so 0 passages compared this round; the previous comparison stands (7 passages against `[ShortProof]` and 5 supplier texts, none copied); largest share `[ShortProof]`, 34 of 43 source pointers; contents compared with `[ShortProof]`: not compared again, no layer added, removed or reordered since `619b15a`.

Research link: 7.4 is an upper-bound form of Siegel's main theorem for unitary groups (Siegel 1935; Shimura 1997), 1.2 a Siegel's lemma after Bombieri–Vaaler (1983), 8.2 rests on Green's characters of `GL_n(𝔽_q)` (Green 1955); they serve the spanning theorem of the `[ShortProof]` argument. Basis: the README's Summary, Origin lines and References.

## Not verifiable

- The published locators behind the Origin lines of the sampled sections (Siegel 1935, Shimura 1997, Bombieri–Vaaler 1983, Lidl–Niederreiter 1983, Green 1955) were not opened: no text is recorded for this roadmap, and nothing in the folder changed.
- The sampled sections (2.2, 2.3, 3.5, 3.6, 4.1, 4.4, 5.1, 5.3, 5.4, 5.5, 6.1, 6.2, 7.1, 7.2, 7.3) are untouched since the previous review and were not read against sources again.
- The description beyond the point where the quoted text is cut (inside "Dependencies and the target list") was not read.

## Source issues

- none

## For the human reviewers

- Licence: `[ShortProof]` (`lsernau/grh-lean`, Apache 2.0 by its `LICENSE` file, as the previous review read it) carries 34 of the README's 43 source pointers. `Suggested.lean` has no declarations to compare.
