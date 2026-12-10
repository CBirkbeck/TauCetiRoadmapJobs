# Review of ArakelovGeometryAndAbelianHeights (pull request #4811 at fac0236)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `34f1e05` (0 lines), so this round read the pull request's title and description, as they stand now, against the head. Every sentence that concerns this folder agrees with it: the change is §3.7 at the end of Layer 3 and one Downstream consumers sentence, 37 added lines, no line removed, no Lean declaration touched. There is no finding; one small correction (the description's opening counts, 52 gaps and 18 suppliers, against the title's 60 and the table's 19 rows) and the four format notes of the previous review, unrepaired and restated, none blocking. Nothing is left for the human reviewers to decide.

## C01 — The description's opening counts (52 gaps closed, 18 supplier roadmaps) are not the title's 60 nor the 19 rows of its table

A reader who compares the title with the first paragraph sees two different totals and cannot tell which is the pull request's. The title says "Close 60 declared supplier gaps"; the first paragraph says "This pull request closes 52 of them", and the bullets say "New sections in 18 supplier roadmaps" and "52 gap declarations become ordinary citations", while the table under "New sections" has 19 rows. The numbers agree only through two clauses far below, in the paragraph on AutomorphicPadicLFunctionsPartII: "Eight further gap declarations of that roadmap, beyond those counted above" and PadicMeasuresIwasawaAlgebras as "a supplier besides those counted above" (52 + 8 = 60, 18 + 1 = 19).

The first paragraph would read "This pull request closes 60 of them", and the first bullet "New sections in 19 supplier roadmaps"; the second bullet can keep its count of 52 with the words "and eight more in AutomorphicPadicLFunctionsPartII, described below". Nothing in this folder depends on it: its row (§3.7) and its sentences are right.

## N01 — In §3.7, line 1000, "the modules `Sym^n_{O_{K′}}`" lacks its argument

Read "the modules `Sym^n_{O_{K′}} Lie(𝒜′)` and `Sym^n_{O_{K′}} ω_{𝒜′}`".

## N02 — The dependency lists leave out sections that §3.7 uses

The *Needs:* line of §3.7 omits §2.1 and §3.1, which the second Check uses, and §3.6, which the hypotheses paragraph cites. Layer 3's Dependencies and the supplier contract for AbelianSchemesAndArithmeticModuli (which lists A5.1 and A5.3–A5.4) do not name §A5.2 (`RiemannForm.hermitian`), which §3.7 consumes. In the Module paragraph, rank `g` of `ω_{𝒜′}` comes from NeronModelsAndSemistableAbelianVarieties §1.11 rather than from the Hodge-line interface, which is about the rank-one determinant.

## N03 — The name "semistable hermitian tangent bundle" can be read as a slope-semistability claim

Bost (Appendice A.3–A.4) and SlopesOfHermitianVectorBundles use "semistable hermitian bundle" in the slope sense, and in that sense the bundle is not semistable in general: for `E₁ × E₂` with the product principal polarization, `t̄` is the orthogonal sum of two lines of normalized slopes `−h_st(E₁)` and `−h_st(E₂)`. A name such as "the hermitian tangent bundle of `(A, L)` after semistable reduction" would avoid this; the consumer says "semistable tangent metric", so a rename would be made in both places.

## N04 — §5.3 uses two notations in one sentence

The sentence (line 1379) writes `ω̄_G|_S` and then "the extension `ω_G`". One notation would do.

## Deferred findings

- D01 — stands (the other open revision of this README still adds §1.2a and has no §3.7; §3.7 here still builds its symmetric powers itself).

## Previous findings

The previous report had no finding (no R-numbered point). Its other remarks:

- N01–N04 — not repaired: the folder is unchanged since `34f1e05`; restated above.
- C01 of the earlier round — not repaired: deferred (D01).

## Verified sound

| Statement | Instances | Values computed | Result |
|---|---|---|---|
| §3.7, scaling `t̄(A, L^{⊗m}; K′) = t̄(A, L; K′)(−½ log m)` (the statement the description's table row and its Faltings paragraph cite) | `ℂ/(ℤ+iℤ)`, `L = O([0])`, `m = 4`; `m = 1` | `H = m·v w̄`: `‖1‖² = 4`, length `2`; dual `‖dz‖ = ½`; tangent-line slope changes by `−½ log 4 = −log 2`, as the first Check says; `m = 1`: no change | agrees |
| Description: "a new unit at the end of its layer … No existing statement of a supplier is moved or renumbered" | the folder's diff against the merge base `b1afaa5` | 37 insertions, 0 deletions; §3.7 (line 998) after §3.6 (line 976), before Layer 3's Examples (line 1033); one sentence added under Downstream consumers; 6 layers before and after | agrees |
| Description: §3.7 "cites Bost … §2.1.2, pp. 117–118, §5.1.1, pp. 132–133, and Appendice A.4, p. 149", a work the References already list | README at the head | the source sentence of §3.7 gives exactly these three locators; References entry for Bost's exposé present | agrees |
| Description: FaltingsFinitenessAndIsogenyTheoremsPartII "closes five slope and tangent-metric gaps" and takes "the semistable tangent bundle from ArakelovGeometryAndAbelianHeights §3.7" | consumer README at the merge base and at this head | gap slugs 9 at the base, 4 at the head; the five gone are the four `hermitian-*` slugs and `semistable-abelian-tangent-metric`; §3.7 cited in its §2.3, the *Needs:* of §2.4 and its supplier contract | agrees |
| Description and title: 60 gaps, 52 + 8; 18 + 1 suppliers | the description's own text and table | table rows counted: 19; 52 + 8 = 60; 18 + 1 = 19; the opening paragraph and bullets give 52 and 18 only | consistent, but see C01 |

The rows for the untouched statements stand as in the previous review, of `34f1e05`.

- Change since `34f1e05`: 0 lines in the folder; `git diff 34f1e05 fac0236` on the folder is empty. The six files changed elsewhere (ArithmeticDynamics, ArithmeticKTheory, AutomorphicPadicLFunctionsPartII, PadicMeasuresIwasawaAlgebras, StableHomotopyKTheory) are the pull request's own roadmap folders; their diff mentions neither this roadmap nor its §3.7. No changed section, so no `| section | cites | found | states what is used? | note |` row is due.
- Source locators checked against the text: none new; the three Bost locators of §3.7 stand as read earlier. The seeded sample lies wholly in untouched text.
- Library declarations opened: none new.
- Cross-roadmap citations resolved: the consumer's citations of §3.7 (above); the citation scan lists no cross-roadmap citation found nowhere.
- Automatic checks: the worker's run passed all; my run shows every check at 0 except changes outside the folder (set aside below). Dependency check: `depcheck: 34 roadmaps, 163 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/ArakelovGeometryAndAbelianHeights/Suggested.lean` exits 0 with no output; the file declares nothing (its docstring says why), so there is no `#check` comparison and no one-tactic probe.
- Pull request text: title (60); opening paragraph (52); "New sections in 18 supplier roadmaps" (19 table rows, this roadmap's row is §3.7); "exceptions in nine units" (nine counted, §3.7 among the five whose README already listed the work); "No other Lean changes" (no Lean change in this folder). No sentence about this folder is contradicted by the head and no change to it is left unstated. A count of my own of the gap tokens that leave the changed files does not separate declared gaps from mentions of them, so the totals 52, 60 and 27 were checked for agreement with each other only. The quoted description is cut in its notes for review; what follows the cut was not read.
- Layers at the merge base and at the head: 6 and 6, none removed or retitled; outside the pull request's own roadmap folders the diff against the base is empty.

Overlap check: read FaltingsFinitenessAndIsogenyTheorems (main), FaltingsFinitenessAndIsogenyTheoremsPartII (this head), SlopesOfHermitianVectorBundles (this head) and this roadmap's revision at #3027 with ArakelovGeometryAndAbelianHeightsPartII; nothing shared beyond the hermitian symmetric powers recorded in D01.

Source independence: changed passages only; no passage changed since `34f1e05`, so 0 passages compared; largest share Deligne (Bourbaki 616), 37 of 187 linked locators, as in the previous review; no layer added, removed or reordered, so contents not compared.

Research link: Layers 3–6 are the height inputs to Faltings' finiteness theorems (Faltings 1983; Deligne 1985). §3.7 is the tangent lattice with Riemann metrics of Bost's slope-method account of the Masser–Wüstholz period theorem (Bost 1996, §5.1.1), used by FaltingsFinitenessAndIsogenyTheoremsPartII. Rests on the README's summary and Downstream consumers, and on Bost1996.

## Not verifiable

- The end of the pull request's description, beyond where the quoted copy is cut (in its notes for review, at the supersingular mass identity): not read.
- The description's totals of gaps closed (52, 60) and of consumer roadmaps (27), as counts over the other folders: checked for agreement with each other, not recounted gap by gap.

Automatic checks set aside as false positives: my own run of the checks, made without the list of the pull request's roadmap folders, reported the other roadmap folders of this pull request as changes outside the folder; they are the pull request's own, and nothing outside them changed.

## Source issues

- none

## For the human reviewers

- none
