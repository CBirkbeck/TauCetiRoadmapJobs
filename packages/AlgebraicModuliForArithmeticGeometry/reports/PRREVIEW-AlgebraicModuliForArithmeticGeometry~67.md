# Review of AlgebraicModuliForArithmeticGeometry (pull request #7685 at 0eaa575)
**Verdict:** accepted

**Summary.** An incremental re-review of the 9 README lines changed since `2ce376f`: accepted, with no finding. The two rewritten *Needs:* lines of §§1.8 and 1.10 cite sections that exist at this head and state what is used, and the new sentences in Downstream consumers and in the supplier contracts are true against RankGapsOnThickCrosses, SchemeAndStackFoundations and the pinned libraries. There are three small corrections (two of them on text this pull request did not write) and four format notes, none blocking; nothing is left for a human to decide.

## C01 — Layer 1's Dependencies still does not name the SchemeAndStackFoundations sections that §§1.8–1.10 need

A reader who schedules Layer 1 from its Dependencies paragraph (line 1120) sees SchemeAndStackFoundations §§0.3, 2.6, 4.12 and 5.3–5.4 only, while the *Needs:* lines of §§1.8, 1.9 and 1.10 (lines 991, 1048 and 1101) also cite §§0.32, 2.20 and 2.28. The supplier contracts now record them (line 10828); the Dependencies paragraph does not. A sentence at its end naming SchemeAndStackFoundations §§0.32, 2.20 and 2.28 for §§1.8–1.10 would close it; such an edit changes the layer's fingerprint, so it comes with its record file.

## C02 — Three ids this change adds or cites are also added by other open pull requests, two of which the description does not name

- **AlgebraicModuliForArithmeticGeometry §1.10.** #7915 adds a different §1.10 to this README.
- **SchemeAndStackFoundations §0.32**, cited on the *Needs:* lines of §§1.8 and 1.10. #4629, #7690 and #7710 each add a §0.32, and so does #8268 ("Frobenius through a thickening").
- **SchemeAndStackFoundations §2.28**, cited on the *Needs:* line of §1.10. #8864 adds a different §2.28 ("Torsion of cohomology above the non-torsion locus").

In each case the second to merge renumbers its addition and its citations. The description's paragraph that begins "Five other open pull requests append differently titled sections" names neither #8268 (its §§0.32, 2.26 and 2.27) nor #8864 (its §§2.26–2.28); it would be right with those two added to its lists for Layer 0 and Layer 2.

## C03 — Untouched text: README, Layer 7 Dependencies (line 9794): a list of SchemeAndStackFoundations sections after a singular `§` loses an id

The sentence reads "SchemeAndStackFoundations §0.8 (quasi-sections), §1.14a (fppf descent of algebraic spaces), §§1.3 and 1.6–1.9 (…)". The tools that read these lines are not sure that `1.6`, which has no sign of its own after the opener `§0.8`, is SchemeAndStackFoundations's; this roadmap has a §1.6 (line 692), so they drop it and the supplier edge to SchemeAndStackFoundations §§1.6–1.9 is lost. The text is on `main` and this pull request does not change it: for a separate pull request, write "SchemeAndStackFoundations §§0.8 (quasi-sections), 1.14a (fppf descent of algebraic spaces), 1.3 and 1.6–1.9 (…) and 1.17–1.23".

## N01 — The five new theorems are titled "Uniform regularity", a phrase the module docstring uses for statements it calls not statable

Unchanged since the previous review: the docstrings at lines 166, 181, 200, 223 and 245 of `Suggested.lean` open with "**Uniform regularity: …**", while the module docstring lists "uniform regularity and boundedness" among Layer 1 headlines that need carriers beyond the pins. Titling them after §1.8's heading would avoid the clash.

## N02 — §1.8's route uses Serre's global generation theorem, which its *Needs:* line does not list

Unchanged: `TauCeti.AlgebraicGeometry.InvertibleSheaf.eventually_exists_generatingSections_tensor_tensorPow_of_isAmple` (in `TauCeti/AlgebraicGeometry/LineBundle/GlobalGeneration/Ample.lean`) could join the Tau Ceti list on the *Needs:* line, and the new sentence of the supplier contracts.

## N03 — The second paragraph of §1.9 has no verb

Unchanged: "Here Cohen–Macaulay of pure dimension `e` for Serre duality; ample `L`; `i < e` only, the top degree being excluded" (line 1040) reads as notes.

## N04 — Untouched text: README, Exact supplier contracts (lines 10726 and 10754): the pin labels differ from the commits the manifest pins

The headings say "From Mathlib (pinned commit `1b1ccf4b`)" and "From Tau Ceti (pinned commit `2fd255d9`)"; `lake-manifest.json` pins Mathlib at `9a422c5b` and Tau Ceti at `f98bd9c`, and the new sentence at line 10828 correctly names `f98bd9c`. The section now gives two Tau Ceti commits. The headings are on `main` and are for a separate pull request.

## Previous findings

- The previous report (of `2ce376f`) had no finding. Its C01 is repaired: the *Needs:* lines now read "SchemeAndStackFoundations §§0.32 and 2.6" and "SchemeAndStackFoundations §§0.32 and 2.28". Its C03 is partly repaired (C01 above); its C02 and N01–N03 are written again as C02 and N01–N03.

## Verified sound

| Statement | Instances tried | Values computed | Result; change |
| --- | --- | --- | --- |
| SchemeAndStackFoundations §0.32 *finiteFlatDualizing*, cited on the *Needs:* line of §1.8 and in the contracts sentence | `z ↦ z²` on `ℙ¹`, `M = O` | `f_*O = O ⊕ O(−1)`, dual `O ⊕ O(1)`. `ω_f = O(−2) ⊗ f^*O(2) = O(2)`; `f_*O(2) = O(1) ⊕ O`. Equal | Holds; none |
| SchemeAndStackFoundations §2.28 *thickDivisor_filtration*, cited on the *Needs:* line of §1.10 | `ℙ²`, `D` a line, `n = 2`; quartic `X₄` | `χ(O) − χ(O(−2)) = 1 − 0 = 1 = χ(O_D) + χ(O_D(−1))`. `h¹(O_{X₄}) = h²(O(−4)) = h⁰(O(1)) = 3`, as §1.10's Check says | Holds; none |
| Downstream consumers sentence for RankGapsOnThickCrosses | its citations of this roadmap, counted | §1.8: 14, §1.9: 8, §1.10: 3, pairs: 4; §§4.1–4.3 and 4.20: 3, §4.1, §4.2, §4.20: 7. No other id cited | True; none |

The rows for the statements of §§1.8–1.10 stand as in the previous review, of `2ce376f`: the diff changes no statement.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §1.8 | SchemeAndStackFoundations §0.32 | yes, at this head | yes: affine direct image cohomology, projection formula, `f_*` keeps finite local freeness, `(f_*M)^∨ ≅ f_*(M^∨ ⊗ ω_f)`, `ω_f` coherent over locally noetherian `Y` | C02 |
| §1.8 | SchemeAndStackFoundations §2.6 | yes, on main | yes: finiteness of quasi-coherent cohomology for `X` proper over a noetherian base | none |
| §1.10 | SchemeAndStackFoundations §0.32 | yes, at this head | yes: *pushforward_fibre*, affine base change, *affineProjectionFormula* | C02 |
| §1.10 | SchemeAndStackFoundations §2.28 | yes, at this head | yes: `0 → M(−nD) → M → M|_{nD} → 0` for a vector bundle `M` and effective Cartier `D` | C02 |

- **The change.** Nine README lines: two *Needs:* lines rewritten, one sentence added to Downstream consumers, one paragraph added at the end of the supplier contracts. `Suggested.lean` is unchanged since `2ce376f`. No section, target or source is added.
- **Library declarations opened at the pin `f98bd9c` (8), all as the new paragraph names them:** `LineBundleClass.IsAmple` (`LineBundle/Ample.lean`), `InvertibleSheaf.tensorZPow` (`LineBundle/Power.lean`), `InvertibleSheaf.pullback` (`LineBundle/Pullback.lean`), `AlgebraicGeometry.Scheme.Modules.isFiniteLocallyFree` (`VectorBundle/FiniteLocallyFree.lean`, declared under `_root_`), `FiniteLocallyFreeSheaf.dual` (`VectorBundle/Dual/Basic.lean`), Serre vanishing (`Cohomology/Ample.lean`), affine-cover vanishing with affine diagonal (`Cohomology/FiniteCover.lean`, namespace `AlgebraicGeometry.Scheme.Modules`); Mathlib `SheafOfModules.GeneratingSections`.
- **Cross-roadmap citations resolved (5):** SchemeAndStackFoundations §§0.32, 2.6, 2.20 and 2.28 at this head; RankGapsOnThickCrosses at this head for the consumer sentence.
- **Elaboration.** `lake env lean` on `Suggested.lean`: ten `sorry` warnings and nothing else.
- **Automatic checks.** All passed. `depcheck: 128 roadmaps, 612 edges, 0 problem(s)`. `sections: 0 finding(s) against 784cd2cc8ac9 (CYCLE, UNRESOLVED and HELD block)`. The sign check reports one line, in untouched text (C03). No fingerprint of the folder changes; nothing changes outside the four folders of the pull request.
- **The pull request's text.** The title, "AlgebraicModuliForArithmeticGeometry §§1.8–1.10", "whose §§1.8 and 1.10 use §§0.32 and 2.28", "its Downstream consumers, its supplier contracts" and "two definitions, five theorem signatures and five imports for §1.8" match this head; one paragraph is incomplete (C02).
- Filed text: none found.

Overlap check: read SchemeAndStackFoundations (this head, §§0.32, 2.6, 2.20, 2.28), FunctorOfPoints, StableReductionPartII and ResolutionOfSingularitiesCharacteristicZero as in the previous review; nothing shared. RankGapsOnThickCrosses cites §§1.8–1.10 and does not restate them.

Source independence: changed passages only; 0 passages compared with 0 sources, since the nine changed lines cite no source and are citations and list sentences in the roadmap's own words. Largest share unchanged: Nitsure, 1 of 1 locator of the pull request's sections. Arrangement not compared: no layer is added, removed or reordered.

Research link: §1.8 extends Layer 1's Castelnuovo–Mumford regularity, which Nitsure (2005, §2) uses to construct Quot schemes, to an ample line bundle on a proper scheme. §§1.8–1.10 are the regularity and vanishing inputs of RankGapsOnThickCrosses toward OpenAI's unrefereed 2026 programme on the Tate conjecture for divisors. This rests on both READMEs and on Nitsure, which I read.

Scope: mainstream mathematics — the change adds no headline: three Layer 1 units of coherent cohomology on proper schemes. §1.8 extends §1.5's Castelnuovo–Mumford regularity (Nitsure, arXiv math/0504590, Lemma 2.1, read; arXiv gives no journal reference); §§1.9–1.10 follow by Serre duality (SchemeAndStackFoundations §2.20). No cited author matches CBirkbeck.

## Filed text

Filed text: none found.

## Not verifiable

- Nitsure's published venue: the arXiv record has no journal reference, and I did not open the published volume.
- The heads of #4629, #7690, #7710 and #7915 were not reopened this round; their additions are as the previous review and the overlap listing give them. #8268 and #8864 were read at their heads.

## Source issues

- none

## For the human reviewers

- none
