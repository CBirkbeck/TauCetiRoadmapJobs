# Review of ArakelovGeometryAndAbelianHeights (pull request #4811 at 953bb29)

**Verdict:** accepted

**Summary.** An incremental re-review of the 2 lines changed since `27d4498`: §3.7 now ends its proof paragraphs with a source line citing Bost's exposé at three places. I read each place in the text and on the scan, and each supports what the line says, including the remark that Bost assumes `g ≥ 2` and `L` symmetric where §3.7 does not. The title and description agree with this folder at this head. There is no finding and no small correction; four format notes from the previous review are unrepaired and restated, none blocking. Nothing is left for the human reviewers to decide.

## N01 — In §3.7, line 1000, "the modules `Sym^n_{O_{K′}}`" lacks its argument

Read "the modules `Sym^n_{O_{K′}} Lie(𝒜′)` and `Sym^n_{O_{K′}} ω_{𝒜′}`".

## N02 — The dependency lists leave out sections that §3.7 uses

The *Needs:* line of §3.7 (line 1023) omits §2.1 and §3.1, which the second Check uses, and §3.6, which the hypotheses paragraph cites. Layer 3's Dependencies and the supplier contract for AbelianSchemesAndArithmeticModuli (line 1832, which lists A5.1 and A5.3–A5.4) do not name §A5.2 (`RiemannForm.hermitian`), which §3.7 consumes. In the Module paragraph (line 1013), rank `g` of `ω_{𝒜′}` comes from NeronModelsAndSemistableAbelianVarieties §1.11 rather than from the Hodge-line interface, which is about the rank-one determinant.

## N03 — The name "semistable hermitian tangent bundle" can be read as a slope-semistability claim

Bost (Appendice A.3–A.4) and SlopesOfHermitianVectorBundles use "semistable hermitian bundle" in the slope sense, and in that sense the bundle is not semistable in general: for `E₁ × E₂` with the product principal polarization, `t̄` is the orthogonal sum of two lines of normalized slopes `−h_st(E₁)` and `−h_st(E₂)`. A name such as "the hermitian tangent bundle of `(A, L)` after semistable reduction" would avoid this; the consumer says "semistable tangent metric", so a rename would be made in both places.

## N04 — Untouched text: §5.3 uses two notations in one sentence

The sentence writes `ω̄_G|_S` and then "the extension `ω_G`". One notation would do.

## Deferred findings

- D01 — stands (the other open revision of this README still adds §1.2a and no §3.7; §3.7 here still builds its symmetric powers itself).

## Previous findings

The previous report had no finding (no R-numbered point). Its other remarks:

- C01 — not repaired: deferred (D01).
- C02 — repaired: "The source identifications are Bost, §2.1.2, pp. 117–118 …; §5.1.1, pp. 132–133 …, there with `g ≥ 2` and `L` symmetric; and Appendice A.4, p. 149 …" (line 1021). No new problem introduced.
- N01–N04 — not repaired: restated above.
- The question on the consumer's two gaps is settled: `gap:hermitian-symmetric-power-slope` is gone from FaltingsFinitenessAndIsogenyTheoremsPartII at this head (the description says where it is taken from), and `gap:cubist-model-symmetric-ample` is declared on `main` already and is not part of this change.

## Verified sound

| Statement | Instances | Values computed | Result |
|---|---|---|---|
| Source line of §3.7, first locator (Riemann metric, Bost §2.1.2) | `ℂ/(ℤ+τℤ)`, `L = O(m[0])` | README: `H = m·v w̄/Im τ`; covolume of the lattice for `H` is `(m/Im τ)·Im τ = m = χ(L)`, Bost's normalisation; pp. 117–118 (scan pages 4–5, page 2 prints 115) | supported |
| Second locator (tangent lattice after semistable extension, §5.1.1) | hypotheses on each side | Bost: `g ≥ 2` (read on the scan, p. 132; the extraction shows `>`), `L` ample symmetric, semi-abelian model; README: `g ≥ 0`, `L` ample, Néron model. `g = 0`: zero bundle; `g = 1`: Check 2; Riemann form unchanged by `Pic⁰`, so symmetry unused; same identity component | supported; the stated difference is exact |
| Third locator (quotient metric on symmetric powers, Appendice A.4) | orthonormal `e₁, e₂`, `k = 2` | quotient of `E^{⊗2}`: `‖e₁²‖² = 1`, `‖e₁e₂‖² = ‖(e₁⊗e₂+e₂⊗e₁)/2‖² = ½`; Bost's footnote: differs from the other convention by `k!`; subsection A.4 begins p. 148, the definition is on p. 149 | supported |

The rows for the untouched statements stand as in the previous review, of `27d4498`.

- Change since `27d4498`: +2 lines in the README (one source sentence, one blank line); no statement, heading, layer, *Needs:* line or Lean declaration changed.
- Source locators checked against the text: 3 of 3 in Bost1996 (lines 104–120, 503–516, 811–838 of the extraction; printed pages read from scan pages 2 and 19). Of the seeded sample only §3.7 lies in the change.
- Library declarations opened: none new (the change names none); the three Tau Ceti declarations of §3.7 stand as checked at `27d4498`.
- Cross-roadmap citations: the changed passage has none. The consumer's citations of §3.7 (FaltingsFinitenessAndIsogenyTheoremsPartII, its §2.3, §2.4 *Needs:*, Layer 2 Dependencies and supplier contract) resolve at this head.
- Automatic checks: the worker's run passed all. Dependency check: `depcheck: 36 roadmaps, 163 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with no output; the file declares nothing (its docstring says why), so there is no `#check` comparison and no one-tactic probe.
- Pull request text: the title, the table row "ArakelovGeometryAndAbelianHeights | §3.7", the sentence that §3.7 cites Bost at §2.1.2, pp. 117–118, §5.1.1, pp. 132–133, and Appendice A.4, p. 149, and the paragraph on FaltingsFinitenessAndIsogenyTheoremsPartII taking the semistable tangent bundle from §3.7 agree with this head (37 added lines: §3.7 and one Downstream consumers entry). The quoted description is cut; what follows the cut was not read.
- Layers at the merge base and at the head: 6 and 6, none removed or retitled; nothing changed outside the pull request's own roadmap folders.

Overlap check: read FaltingsFinitenessAndIsogenyTheorems (main), FaltingsFinitenessAndIsogenyTheoremsPartII (this head), SlopesOfHermitianVectorBundles (this head) and this roadmap's revision at #3027 with ArakelovGeometryAndAbelianHeightsPartII; the changed passage shares nothing; hermitian symmetric powers remain as recorded in D01.

Source independence: changed passages only; 1 passage (the source sentence of §3.7) compared with 1 source (Bost1996 §§2.1.2, 5.1.1, A.4), none shared (a list of locators with three descriptive phrases; the source is French); largest share Deligne (Bourbaki 616), 37 of 187 linked locators; no layer added, removed or reordered, so contents not compared.

Research link: Layers 3–6 are the height inputs to Faltings' finiteness theorems (Faltings 1983; Deligne 1985). §3.7 is the tangent lattice with Riemann metrics of Bost's slope-method account of the Masser–Wüstholz period theorem (Bost 1996, §5.1.1), used by FaltingsFinitenessAndIsogenyTheoremsPartII. Rests on the README's summary and Downstream consumers, and on Bost1996.

## Not verifiable

- none

Automatic checks set aside as false positives: my own run of the checks, made without the list of the pull request's roadmap folders, reported the other 44 roadmap folders of this pull request as changes outside the folder; they are the pull request's own, and nothing outside them changed.

## Source issues

- none

## For the human reviewers

- none
