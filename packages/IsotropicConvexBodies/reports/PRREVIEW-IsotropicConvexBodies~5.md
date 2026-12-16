# Review of IsotropicConvexBodies (pull request #5737 at 46f7f47)

**Verdict:** accepted

**Summary.** Accepted: this folder is ready for a human's final approval. The folder is unchanged since the previous review; this round read the pull request's title and description against the head, and they now describe it: the supplier sentence names the four roadmaps the README cites, the count of eleven `sorry` is right, and the layers named for each headline theorem are the ones that hold it. There is no finding and no small correction; one format note is carried over, not blocking. Three points are left for the human reviewers.

## N01 — Several targets still have no locator finer than a chapter or a whole paper

As in the previous reviews: Borell's lemma and the reverse Hölder inequality (1.3), the bounds of 1.4, 2.1–2.2, Hensley's theorem (3.1) and 8.2 carry only the layer's source line, and [AKM], [Bor75], [Fra], [Hen], [MP] and [PW] are cited without a theorem number or page.

## Previous findings

The previous report had no finding (R); its other remarks are accounted for here.

- C01 — repaired: the description now reads "The roadmap consumes OptimalTransport (Brenier, Caffarelli regularity), MarkovDiffusionOperators (Layer 11, Brascamp–Lieb), ConvexAnalysisAndDuality (§§3.2–3.3, §4.3) and MeanWidthAndCauchyFormulas (Rogers–Shephard)", the four supplier subsections of the README.
- N01 — not repaired: the targets named there still carry only a chapter or a whole paper (N01 of this report; a format note, not blocking).

## Verified sound

Dependency check: `depcheck: 37 roadmaps, 142 edges, 0 problem(s)`; no UPWARD or CYCLE line.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Description and 6.4: `𝔼(‖X‖² − n)² ≤ 8n`, equality for centred exponential coordinates | `X_i = Exp(1) − 1`, independent | fourth central moment `9`, so `Var X_i² = 9 − 1 = 8`; sum over `i`: `8n` on both sides | equality, as the description and the summary say | none |
| Description and 6.5: convex-body bound `4n(n+1)²/((n+3)(n+4))`, attained by the regular simplex | `n = 1`, uniform on `[−√3, √3]` (the 1-simplex) | formula: `4·4/(4·5) = 4/5`; direct: `𝔼X⁴ − 1 = 9/5 − 1 = 4/5`; `4/5 < 8` | equality at the simplex, below the general bound | none |

The rows of the earlier reviews for the untouched statements stand as in the previous review, of `46f7f47`.

- The pull request's text against the head: title (adds the roadmap; thin shell, slicing, central limit theorem) agrees with the README's title and summary; "Layers 5–6", "Layer 7", "Layer 8" hold the three headline theorems (6.4–6.5, 7.3–7.5, 8.4–8.5); "four milestones" is the Milestones paragraph of the summary; "eleven `sorry`" is the eleven theorems of `Suggested.lean`; "None is modified": the pull request changes nothing outside the folder.
- Supplier sentence of the description against `## Exact supplier contracts`: OptimalTransport, MarkovDiffusionOperators, ConvexAnalysisAndDuality (§§3.2–3.3, §4.3), MeanWidthAndCauchyFormulas: 4 of 4 subsections; no BanachSpaceTheory citation remains in the README.
- Cross-roadmap citations: none found nowhere; no changed section, so no citation table is owed.
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning (11 theorems); no `set_option`, no sorry'd data.
- Automatic checks: all pass at this head; the bare `import Mathlib` is not raised. Nothing outside the folder changes.
- Source locators: the folder did not change, so the seeded sample falls in no changed passage; the README flags no locator as unverified.
- Overlap check: read MarkovDiffusionOperators, LogConcaveFunctionalInequalities, GaussianIsoperimetryAndClusters; nothing shared.

Source independence: changed passages only; the folder has 0 changed lines, so 0 passages were compared with 0 sources; largest share CK, as in the previous reviews; no layer was added, removed or reordered, so the contents were not compared again. The table of contents of BGVV could not be read.

Research link: the sharp thin-shell inequality is Chen–Klartag (arXiv 2026, [CK]); the slicing theorem follows by Eldan–Klartag (2011) and was first proved by Klartag–Lehec (2024) after Guan; the central limit theorem for convex bodies is Klartag (2007); README summary and [CK] §1, [KL25] §1.

## Not verifiable

- The description's statement that two repository scripts for topics and ids pass: not run in this review.
- The related-work paragraph's remaining claims and the paywalled sources ([Roc, Theorem 24.5], [BGVV], [AKM] and the others listed in the earlier reviews): unchanged.

## Source issues

- none

## For the human reviewers

- **Scope.** The first headline theorem and Layer 6 rest on [CK] (arXiv:2607.23307, 2026), an unrefereed preprint whose AI-use statement says a language model produced the initial proof, verified and rewritten by its authors. The subject itself is mainstream.
- **Not tested.** [BGVV], which the summary names for the background of Layers 1–3, could not be read; wording and arrangement were compared with the open sources only.
- **Licence.** The scope section links google-deepmind/formal-papers, `PaperLib/Geometry/IsotropicConvex`, as related Lean work. Its `IsIsotropic`, `isotropicConstant` and `hMinusOneNormSq` share names with `Suggested.lean`; the statements differ. The files read carry no licence header.
