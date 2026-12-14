# Review of AdicCoefficientsAndComparisons (pull request #4629 at f4a0a3a)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `0c812c7`, so this round read the title and the description against the folder's change and against this head, and checked again each remark of the previous review. Accepted: no finding. The title and the description's entry for this roadmap agree with the head. The three small corrections and two format notes of the previous review stand unchanged, all but one on text this pull request does not touch and for a separate pull request; none blocks. Nothing is left for a human to decide.

## C01 — Untouched text: README §3 (line 293) and the *Source:* line of L2.6 (line 1106) name pins that are no longer the pins

Both lines name Mathlib `1b1ccf4` and Tau Ceti `2fd255d`. The manifest at this head, as on `main`, pins Mathlib `9a422c5` and Tau Ceti `f98bd9c`. A separate pull request would update the two hashes, or drop the hash from L2.6's *Source:* line, which already names the file and the declaration.

## C02 — Untouched text: L2.10 (line 1203) understates EtaleCohomologyFoundations §0.8 and restates its direct image with proper support

L2.10 says it extends §0.8's direct image "from separated finitely presented maps to separated finite-type morphisms" of qcqs schemes. On `main`, EtaleCohomologyFoundations defines `Rf_!` for every compactifiable `f` and proves that every separated finite-type morphism to a qcqs scheme is compactifiable (its summary and §0.8), with proper base change for arbitrary torsion in §F.2.1. So the extension, composition, base change, open and proper cases of L2.10 restate an object the earlier roadmap owns. A separate pull request would cite EtaleCohomologyFoundations §§0.8 and F.2.1 for these and keep in L2.10 only what that roadmap does not state.

## C03 — Untouched text: the pinned Tau Ceti realises several Layer L2 items, which the README does not name

At the pin, `TauCeti.Compactification` has `strict` with `strict_iff` and `strict_baseChangeMap` (L2.1), `strict_of_isDominant` (L2.3), `exists_strict_commonRefinement` and `TauCeti.FPCompactification.exists_strict_comp_eq_comp` (parts of L2.5), and `exists_strict_cartierBoundary` with `initial_ι_cartierBoundaryProperty` over a locally noetherian base (L2.7), in `TauCeti/AlgebraicGeometry/Compactification/Strict.lean`, `Equalizer.lean` and `CartierBoundary.lean`. The README has no `*In Tau Ceti:*` line. Each item keeps its statement and would name these declarations on such a line. `cartierBoundary_strictRefinement` in `Suggested.lean` is `exists_strict_cartierBoundary` with the structure unpacked into scheme maps; it could leave the file, or stay as a check of the unpacked form with the library declaration named in its docstring.

## N01 — L3.5 (line 1493) still names only `L2/scheme-support-extension` as the home of `Rf_!` "for adic coefficients"

The adic `Rf_!` is `SchemeSupport.extendAdic` of L2.11, which the section's *Needs:* line cites. The sentence would read true to the section graph as "with `Rf_!` the direct image with proper support of `L2/scheme-support-extension` and, for unbounded and adic coefficients, its extension of `L2/coefficient-and-unbounded-extension`".

## N02 — Layer L6's four *Needs:* lines, one sentence of L2.11 and eight *Needs:* lines of L3–L5 keep older citation forms

Lines 1795, 1814, 1842 and 1861 keep `DiamondsAndVStacks:D6/etale-site-comparison`, `DiamondEtaleCohomology:C2` and the slash lists `§§F.0.1/0.8/F.2.1/F.3`, `§§8.2/11.1–11.2`; line 1305 keeps `§§E1.4/E3.2/E4`. Lines 1405, 1435, 1456, 1511, 1590, 1619, 1711 and 1753 cite sections of this roadmap as "Layer L1 (`L1/comparison-pullback`)" where the other sections write §L1.4. Each names one section unambiguously, so nothing is wrong; one form throughout would be easier to search.

## Previous findings

The previous review (of `0c812c7`) had no finding. Its remarks, at this head:

- C01 — not repaired (untouched text): line 293 "The pinned libraries are Mathlib `1b1ccf4` and Tau Ceti `2fd255d`"; line 1106 "*Source:* Tau Ceti `2fd255d`". Written again as C01.
- C02 — not repaired (untouched text): line 1203 "Extend EtaleCohomologyFoundations §0.8's étale direct image with proper support from separated finitely presented maps to separated finite-type morphisms". Written again as C02.
- C03 — not repaired (untouched text): no `*In Tau Ceti:*` line in the README; the declarations are at the pin. Written again as C03.
- N01 — not repaired: line 1493 "with `Rf_!` the direct image with proper support of `L2/scheme-support-extension`". Written again as N01.
- N02 — not repaired (untouched text): lines 1305, 1795, 1814, 1842, 1861 as before. Written again as N02.

## Verified sound

**Adversarial table.** The diff since `0c812c7` changes no statement; the rows are for the statements the description's entry for this roadmap names.

| Statement | Instances tried | Values computed | Result |
| --- | --- | --- | --- |
| L2.11 `SchemeSupport.adic` (the item the description says moved from L2.10) | Λ=ℤ_ℓ, I=(ℓ), fold of two geometric points; f = id; empty source; I = 0 | fold: adic `Rf_!`Λ̂ = Λ̂², mod ℓⁿ = (ℤ/ℓⁿ)² = finite-level value; id ↦ id; 0 = 0; I = 0: one level, identity | True; both functors compared are L2.11's own |
| L2.10 "uses no other layer" (description) | its *Needs:* line; fold of two points; 𝔾_m ⊂ 𝔸¹ | needs §§L2.1, L2.3 and suppliers only; Λ ↦ Λ⊕Λ; zero stalk at 0 | True; all targets on D⁺ torsion, no L1 or L2.11 input |
| L3.5 (ECD 27.4), "needs §L2.11" (description) | f = id; j: 𝔾_m ⊂ 𝔸¹; fold | id: c_X* both sides; j: zero stalk at 0 both sides; fold: Λ⊕Λ both sides; needs "§§L2.10, L2.11, L3.2" | True |
| L4.2 (ECD 27.5), "needs §L2.11" (description) | empty map; id of Spec O; Spec K ⊂ Spec O | 0 = 0; identity; zero closed-point stalk both sides; needs "§§L2.10, L2.11, L4.1" | True |

The rows for the untouched statements stand as in the previous review, of `0c812c7`.

- The title and description against the head: section counts L0 6, L1 5, L2 11, L3 5, L4 2, L5 3 (32 numbered headings, counted); the move of `SchemeSupport.adic` and of the regular-adic sentence to L2.11 (lines 1275–1277, 1307, target-name line); "changes 87 READMEs" (87 of the 89 changed files are READMEs; the other two are comment lines of two `Suggested.lean` files in other folders, each with a review of its own); `main` merged, merge base `66d1f26`. Layer L6 (about 6,800 characters) is under the 8,000-character threshold the description gives, so its staying undivided agrees with the text.
- Merge base against head: 7 layers, none removed, retitled or added; no Lean declaration removed, added or restated; no heading id dropped.
- Library declarations opened at the pin (Tau Ceti `f98bd9c`): `strict`, `strict_iff`, `strict_baseChangeMap`, `strict_of_isDominant`, `exists_strict_commonRefinement`, `exists_strict_comp_eq_comp` (`Compactification/Strict.lean`), `TauCeti.FPCompactification.exists_strict_comp_eq_comp` (`Compactification/Equalizer.lean`), `exists_strict_cartierBoundary`, `initial_ι_cartierBoundaryProperty` (`Compactification/CartierBoundary.lean`).
- Cross-roadmap citations: no changed section since `0c812c7`, so the previous review's table of 59 rows stands; EtaleCohomologyFoundations §0.8 on `main` (`862d4ae`) opened again for C02. No other roadmap at this head cites §L2.10, §L2.11 or `SchemeSupport.adic`.
- Changes outside the roadmap folders: none (every changed file lies in a roadmap folder of the pull request).
- Automatic checks: the worker's run passed every check. Dependency check: `depcheck: 29 roadmaps, 126 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AdicCoefficientsAndComparisons/Suggested.lean` gives three `declaration uses sorry` warnings (lines 50, 75, 86) and nothing else.
- Source locators: none in the changed passages (there are none); the 7 locators of [ECD] checked by the previous review stand.

Downstream use: not run (incremental re-review; no statement changed).

Overlap check: read EtaleCohomologyFoundations, DiamondSixOperations and ClassicalAdicEtaleCohomology on `main` (scope lines and the cited sections). Shared object: `Rf_!` for separated finite-type maps of qcqs schemes on `D⁺`; owner EtaleCohomologyFoundations §0.8, restated by L2.10 in untouched text (C02). DiamondSixOperations hands ℓ-adic coefficients and the scheme comparison to this roadmap. The open #5417 also changes this folder and merges cleanly with this head.

Source independence: changed passages only; 0 passages changed since `0c812c7`, so none compared. Largest share [ECD], 42 of 81 bracketed locators, as the previous review counted. Arrangement not compared: no layer is added, removed or reordered.

Research link: Layers L0–L4 and L6 plan Scholze's adic coefficients and his comparison of schemes with v-sheaves (Scholze 2017, [ECD] §§26–27, Propositions 27.1–27.7); L2's compactification refinements are those the README attributes to Zavyalov (2025) and Boxer–Pilloni (2026). Rests on the README's summary and references and on [ECD] read at §§26–27.

## Not verifiable

- The description's figures from `check_sections.py --all` (UNSECTIONED 48 → 0, UNRESOLVED 3188 → 3142, and the counts after merging main): the script is not in the repository at this head, so they were not reproduced.
- The part of the description after the point where the quoted text is cut (inside the generated merge-order block) was not read.

## Source issues

- none

## For the human reviewers

- none
