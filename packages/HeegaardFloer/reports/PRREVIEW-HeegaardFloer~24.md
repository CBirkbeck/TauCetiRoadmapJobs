# Review of HeegaardFloer (pull request #4352 at 36aec1b)

**Verdict:** accepted

**Summary.** An incremental re-review of the 111 lines changed in `TauCetiRoadmap/HeegaardFloer/` since `ee83a0b`. All of them come from merging `main`: ten `*Needs:*` lines of `README.md` now cite PseudoholomorphicCurveAnalysis and this roadmap's own layers by name and section instead of by the abbreviations PH and F, and `PROGRESS.md` and `STATUS.md` are regenerated; at this head the README differs from the merge base `e8d110d` only by the five renamed lines of this pull request, and the other files of the folder are identical to it. The previous review had no finding; `Suggested.lean` elaborates at the unchanged pins with `sorry` as the only warning and the dependency check is clean. No finding, no small correction and no format note; one question of terminology is left for the human reviewers.

## Previous findings

- none: the previous report, of `ee83a0b`, has no finding, small correction or format note to account for.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 3.4 Check against PseudoholomorphicCurveAnalysis §7.2 (now cited by name in the `*Needs:*` line of 3.4): `ind = nχ(Σ) + μ(E,F)` | disc, `n=1`, boundary line `e^(3iθ/2)ℝ`; constant real boundary | `μ=3`: `1·1+3=4`; kernel `h = z³·conj(h)` on the circle forces `a₃=conj(a₀)`, `a₂=conj(a₁)`, 4 real parameters. `μ=0`: index 1, real constants | agree | none |
| 4.2 `*Needs:*`: vector similarity principle, PseudoholomorphicCurveAnalysis §3.5 | `ξ ≡ 0`; `ξ = z` for `J = i`, `C = 0` | `ξ = Φσ`, `σ` holomorphic: `ξ=z` has one isolated zero; `ξ≡0` gives `σ≡0`, excluded by the nonconstant hypothesis in 4.2's Check | consistent | none |
| 4.6b `*Needs:*`: "§4.2" in place of "F2.2a–c" | heading at this head | `### 4.2 Local theory (F2.2)` exists, README line 2698; same section under its number | resolves | none |
| README line 1097 (renamed sentence citing ConvexityToric T2) | unchanged since `ee83a0b` | not recomputed | stands | none |

The rows for the untouched statements stand as in the previous review, of `ee83a0b`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.1 (F1.1) | PseudoholomorphicCurveAnalysis Layer 1; §6.1 | yes: "Layer 1: local Sobolev maps on planar domains and half-discs (PH1)"; "6.1 Sobolev sections over compact surfaces with boundary" | yes: local `W^(k,p)` classes; bundle Sobolev sections | on `main`; text is `main`'s |
| 3.2 (F1.2) | PseudoholomorphicCurveAnalysis §§2.3–2.4, Layer 3, §6.1, §6.3, §7.2 | yes: 2.3 adapted coordinates, 2.4 isothermal coordinates, Layer 3 linear Cauchy–Riemann estimates, 6.3 Fredholm property, 7.2 Riemann–Roch | yes | same |
| 3.4 (F1.4) and following index unit | PseudoholomorphicCurveAnalysis Layers 6–7 | yes: Layer 6 real Cauchy–Riemann operators, Layer 7 Maslov index and Riemann–Roch | yes (row 1 of the table above) | same |
| 4.2 (F2.2) | PseudoholomorphicCurveAnalysis §3.5, §5.1 | yes: 3.5 similarity principle and unique continuation (`p > 2`, vector case); 5.1 elliptic bootstrapping | yes | same |
| 1.7, scope sentences (README lines 1092–1097, 4959; unchanged since `ee83a0b`) | ConvexityToric "Layer 2: Morse–Bott and momentum map topology", "2.1 Momentum components and equivariant perfection" | yes, at this head, former anchors kept on the line before each heading | yes: perfection of momentum map components | part of this pull request's rename |
| 3.1 (F1.1) | DifferentialGeometry Layer 0 (bundle calculus) | yes: "Layer 0: alternating bundles, differential forms, and the wedge" | yes: the bundle calculus of alternating bundles and forms; DifferentialGeometry's downstream-consumers entry names HeegaardFloer for layers 0–1 | on `main` |
| 3.5 (F1.5) | AlgebraicTopology Stage 7.1; Stage 8.7 | yes: "7.1 Finite CW models"; "8.7 Smooth-manifold CW type" (the README maps Stage 7 items 1–4 to §§7.1–7.4) | yes: 7.1 gives `TauCeti.eulerChar` as the alternating sum of homology dimensions; 8.7 states `compactManifoldFiniteCWType` for compact smooth manifolds | on `main` |
| 3.5 (F1.5) | CharacteristicClasses C2.3; C3.2 | yes: "2.3 Transverse sections, local indices and the Euler number (C2.3)"; "3.2 Stiefel–Whitney and Chern classes (C3.2)" | yes: C2.3 proves `e(TM)[M]=χ(M)` with χ the pinned `TauCeti.eulerChar`; C3.2 defines the Chern classes and identifies the degree-2 coefficient with `c₁` | on `main` |
| 4.6b (F2.6b) | FuchsianOrbifolds Layer 5 (degree and Riemann–Hurwitz) | yes: "Layer 5: compact-surface degree theory and Fuchsian applications", "5.3 The branched-cover formula and Riemann–Hurwitz" | yes: `χ(X) = deg f · χ(Y) − R(f)` for a finite holomorphic map of compact connected Riemann surfaces, the formula 4.6b uses as `2 = dχ(Σ₀) − R`; it assumes finite CW type of both surfaces | on `main` |

- Source locators checked against the text: 0. The ten changed README lines replace abbreviations of roadmap sections by their names and alter no source locator; no statement, Check or proof route changed.
- The 111 changed lines: `README.md` (ten `*Needs:*` lines), `PROGRESS.md` (new generated entries), `STATUS.md` (regenerated). `PROGRESS.md`, `STATUS.md` and `Suggested.lean` are identical to the merge base `e8d110d`; the README differs from it by the five renamed lines only (1059, 1075, 1092, 1097, 4959), so the pull request itself contributes none of the 111.
- Layers: 9 at the merge base, none removed, retitled or added; no heading and no Lean declaration removed, added or restated.
- Cross-roadmap citations resolved: 12 sections of PseudoholomorphicCurveAnalysis (identical in this branch to `main`'s) and the ConvexityToric pair; the citation resolver reports none found nowhere.
- Library declarations opened: none needed; the pins are unchanged since `ee83a0b` (Tau Ceti `f98bd9c`) and no changed line names a library declaration other than `FiniteHolomorphicMap` and `degree`, untouched words on the line of 4.6b.
- Changes outside the pull request's roadmap folders, against the merge base: none (the files that differ from `ee83a0b` outside the folder are `main`'s, brought in by the merge).
- Elaboration of `TauCetiRoadmap/HeegaardFloer/Suggested.lean` with `lake env lean`: six `sorry` warnings (lines 69, 82, 114, 125, 149, 172), nothing else. Dependency check: `depcheck: 24 roadmaps, 101 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Pull request text: the title and description still describe the folder's change (the rename only, HeegaardFloer named, Lean identifiers unchanged, renamed headings keep their anchors, completed roadmaps untouched); the merge of `main` changes nothing they describe. The one other open pull request touching this roadmap merges cleanly with this one.

Overlap check: read DGFloer, FukayaTheory, AnalyticStableMaps, PseudoholomorphicCurveAnalysis (scope and ownership as cited from this README); nothing shared is added or moved: the changed lines only spell out citations of PseudoholomorphicCurveAnalysis, which stays the owner of the local Sobolev, similarity, Fredholm and Riemann–Roch statements.

Source independence: changed passages only: the changed passages are `main`'s `*Needs:*` lines and generated progress and status text, which name roadmap sections and library declarations and no new source wording; 0 passages compared with the 4 readable sources (`os-disks-invariants`, `os-triangles`, `os-absolutely-graded`, `perutz2008`); no share or arrangement computed; no layer added, removed or reordered.

Research link: The roadmap builds Morse, Lagrangian Floer and holomorphic Heegaard Floer homology toward the invariants of Ozsváth–Szabó (2001) and the handleslide invariance of Perutz (2008), with the grid and nice-diagram comparisons of Manolescu–Ozsváth–Sarkar; rests on the README's summary and references.

## Not verifiable

- The sources named on the changed `*Needs:*` lines (McDuff–Salamon Lemmas 2.4.1–2.4.3, Wendl Proposition 4.3, Abouzaid–Seidel Lemma 7.2, Ozsváth–Stipsicz–Szabó Theorems 10.2–10.4, Zemke) are not among the texts held for this roadmap; their locators are untouched words of `main`'s text and were not opened.
- The sources recorded as uncertified (`witten1982`, `helffer-sjostrand1985`, `fhs1995`, `oh1996`) are cited only in untouched text.

Automatic checks set aside as false positives: the scan for names the project no longer cites as suppliers flagged three mentions of HamiltonianSystems (README lines 56, 2559, 4964), all in untouched text and all naming it as a consumer of this roadmap, never as a supplier.

## Source issues

- none

## For the human reviewers

- **Terminology.** The change is a choice of term ("momentum map" for "moment map"); Lean names such as `IsMomentMap` in the pinned Tau Ceti keep the older word, as the description states.
