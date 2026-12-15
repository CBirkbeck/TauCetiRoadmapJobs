# Review of AdicCoefficientsAndComparisons (pull request #4629 at 37ab830)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has 0 changed lines since `58e8cbd`, and this round reads the pull request's title and description against this head. Accepted: no finding and no small correction. The one small correction of the previous review is repaired: the description's entry for this roadmap now states the two rewritten sentences of L2.11, and every other sentence of that entry agrees with the head. Three format notes carried from the previous review remain, none blocking. Nothing is left for a human to decide.

## N01 — L3.5 (line 1505) still names only `L2/scheme-support-extension` as the home of `Rf_!` "for adic coefficients"

The adic `Rf_!` is `SchemeSupport.extendAdic` of L2.11, which the section's *Needs:* line cites. The sentence would read "with `Rf_!` the direct image with proper support of `L2/scheme-support-extension` and, for unbounded and adic coefficients, its extension of `L2/coefficient-and-unbounded-extension`".

## N02 — L2.7's *Target names:* line (line 1161) still lists `cartierBoundary_strictRefinement`

`Suggested.lean` no longer declares it, so the name points at nothing; the line would keep `cartierBoundary_initial` alone, the *In Tau Ceti:* line above it naming the library's declaration.

## N03 — Untouched text: Layer L6's *Needs:* lines and one sentence of L2.11 keep the older citation forms

Layer L6 keeps slug and slash-list citations (`DiamondsAndVStacks:D6/etale-site-comparison`, `§§F.0.1/0.8/F.2.1/F.3`), and line 1317 keeps `§§E1.4/E3.2/E4`. Each names its section unambiguously; the form the other layers use would be easier to search.

## Previous findings

The previous review (of `58e8cbd`) had no finding. Its remarks, at this head:

- C01 (the description omitted the change to L2.11) — repaired: the description now says "L2.11's opening sentence names as its extensions only the left-completed unbounded complexes and the regular adic coefficients … `SchemeSupport.restrictUnbounded` identifies … on every separated finite-type map of qcqs schemes, finitely presented or not". It agrees with lines 1282–1285 and 1320–1322. No new problem introduced.
- N01 — not repaired: line 1505, "with `Rf_!` the direct image with proper support of `L2/scheme-support-extension`". Written again as N01.
- N02 — not repaired: line 1161 still lists `cartierBoundary_strictRefinement`. Written again as N02.
- N03 — not repaired (untouched text). Written again as N03.

## Verified sound

**Adversarial table.** The folder's diff changes no statement; the rows are for the statements the description's changed sentences cite.

| Statement | Instances tried | Values computed | Result |
| --- | --- | --- | --- |
| L2.11 `SchemeSupport.restrictUnbounded`, as the description now words it | `f : Spec(A/J) → Spec A`, `A = 𝔽_p[x₁,x₂,…]`, `J = (xᵢ)`, `Λ = 𝔽_ℓ`; identity map; empty source | closed immersion: separated, finite type, not finitely presented; `Rf_! = f_*` exact, both unbounded functors equal `f_*`. Identity: both the identity. Empty: both 0 | True; description and lines 1320–1322 agree |
| L2.7 strict Cartier refinement, dropped from `Suggested.lean` as proved by `TauCeti.Compactification.exists_strict_cartierBoundary` | `S = Spec k`, `Y = 𝔸¹ ⊂ ℙ¹`; `Y = C` proper; hypothesis `IsLocallyNoetherian C.Xbar` under "noetherian affine `S`" | `ℙ¹`: boundary `{∞}` already Cartier, blow-up an isomorphism. `Y = C`: ideal of the empty boundary is the unit ideal, empty divisor. `C` finite type over noetherian `S`, so locally noetherian: the library's hypothesis holds | The library theorem covers the dropped statement; the description's sentence is true |
| L2.11 opening sentence, as the description words it | restriction to `D⁺` with torsion cohomology; `I = 0`, `Λ = ℤ/ℓⁿ` | on `D⁺` torsion the functor is §0.8's, used by L2.10, so no extension is claimed there; `I = 0`: one level, adic = finite level | True; agrees with lines 1282–1285 |

The rows for the statements of the folder stand as in the previous review, of `58e8cbd`.

- The folder since `58e8cbd`: 0 lines changed; `README.md` and `Suggested.lean` identical. No layer added, removed or reordered; no changed section, so no table of supplier citations is due.
- Files changed outside the folder since `58e8cbd`: `AdmissiblePairsAndPadicHodgeStructures` (README, `Suggested.lean`), `PadicHodgeTheory/README.md`, `ReductiveGroups/README.md`, all folders of this pull request with their own reviews; this README cites none of the three. Changes outside `TauCetiRoadmap/`: none.
- The description against the head, sentence by sentence for this roadmap's entry: section counts L0–L5 = 6, 5, 11, 5, 2, 3 (counted from the headings); `SchemeSupport.adic` stands in L2.11 (line 1319); the *Needs:* lines of L3.5 and L4.2 list §L2.11; §3 names Mathlib `9a422c5` and Tau Ceti `f98bd9c`, the revisions of `lake-manifest.json`; L2.10 cites EtaleCohomologyFoundations §§0.8, F.2.1, F.2.4, F.2.7 in its text; L2.1–L2.7 each carry an *In Tau Ceti:* line (L2.4 and L2.5 for one part); `cartierBoundary_strictRefinement` is the one Lean declaration removed against the merge base. No sentence contradicted; no change to this folder left unstated. The title describes the division into sections.
- Library declarations opened at the pin: `TauCeti.Compactification.exists_strict_cartierBoundary` and `initial_ι_cartierBoundaryProperty` (`TauCeti/AlgebraicGeometry/Compactification/CartierBoundary.lean`).
- Source locators: none in changed passages (there are none); the seeded sample (§§2.1–2.9) lies in untouched text that the earlier reviews read.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AdicCoefficientsAndComparisons/Suggested.lean` gives two `declaration uses sorry` warnings (lines 51 and 76) and nothing else.
- Automatic checks: the worker's run at this head passed every check (one note on the bare `import Mathlib`, not a remark). Dependency check: `depcheck: 29 roadmaps, 123 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.

Downstream use: not run (incremental re-review; no headline statement changed).

Overlap check: read EtaleCohomologyFoundations, DiamondSixOperations and ClassicalAdicEtaleCohomology (as in the previous reviews; nothing in the folder changed). Shared object: `Rf_!` for separated finite-type maps of qcqs schemes; owner EtaleCohomologyFoundations §0.8, which L2.10 cites; L2.11 owns the left-completed and regular-adic extensions. The open pull request #5417 also changes this folder and merges cleanly with this head. The id two open pull requests add to ReductiveGroups (§3A.8) is not cited by this roadmap.

Source independence: changed passages only; the folder has none, so 0 passages compared with 0 sources. Largest share [ECD], 42 of 81 bracketed locators, as counted before. Arrangement not compared: no layer is added, removed or reordered.

Research link: Layers L0–L4 and L6 plan Scholze's adic coefficients and his comparison of schemes with v-sheaves (Scholze 2017, [ECD] §§26–27, Propositions 27.1–27.7); L2's compactification refinements are those the README attributes to Zavyalov (2025) and Boxer–Pilloni (2026). Rests on the README's summary and references and on [ECD] read at §27.

## Not verifiable

- Page numbers of [ECD]: the README cites arXiv v4; the text read in the earlier rounds is v3. Not checked again; nothing changed.
- The description's figures from `check_sections.py --all` (48 → 0 unsectioned, the unresolved and cycle counts) and its count of forty-eight layers: the script is not in the repository at this head.
- The end of the description, cut in the copy read, was not read; the entry for this roadmap lies before the cut.

## Source issues

- none

## For the human reviewers

- none
