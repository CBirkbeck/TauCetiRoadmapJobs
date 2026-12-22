# Review of ZerosOfEllipticLFunctions (pull request #7622 at 992367a)
**Verdict:** accepted

**Summary.** Possibly out of scope: headline 6.3 (symmetric powers) rests only on an unrefereed preprint whose Lean library omits it; a maintainer has ruled the pull request in scope. Accepted: no finding. This is an incremental re-review of the 24 lines changed since `3cbc086`, all in the Scope section: the three reworded passages now say what this roadmap assumes or does not prove, and each agrees with 6.2, 6.3 and the supplier sections it cites. There is one small correction (the description, carried in weaker form) and one format note (carried), neither blocking; the scope question is the only one left to a human.

## C01 — The description promises later roadmaps for the derivation of the tent bound, and the README names none

The summary block's paragraph on why Tau Ceti wants the roadmap opens "Later roadmaps of the series are to treat the manuscript's derivation of the tent bound, and consume the criterion stated here." The README no longer denies this (its Scope section now reads "Not proved here: the derivation of the tent hypothesis"), so the sentence is not contradicted any more; but the README's Downstream consumers list three uses (5.5 and 5.7, 5.2 and 5.3, 6.3) and no roadmap for the derivation, and its Summary says only "that derivation is not part of the roadmap". A reader of the description expects a consumer that no file names.

Either drop that first sentence of the paragraph, which leaves the three uses the README gives, or add the derivation as a fourth bullet of the README's Downstream consumers if it is meant.

## N01 — Three supplier names are nested roadmaps written without their parent

`### From TauCetiRoadmap.RiemannHypothesisStatementsAndConsequences` and `### From TauCetiRoadmap.GeneralizedRiemannHypothesisFromWindowBounds` (and PositivityOfDirichletSeriesWithKernels in the Scope section) are sub-roadmaps of RiemannHypothesisForDirichletLFunctions; a reader who opens `TauCetiRoadmap/RiemannHypothesisStatementsAndConsequences` finds no folder. Naming the parent once would help.

## Previous findings

The previous review, of `3cbc086`, had no finding (no R item). Its two other remarks:

- C01 — partly repaired: the README sentence that contradicted the description now reads "Not proved here: the derivation of the tent hypothesis"; the description's sentence about later roadmaps is unchanged (C01 above).
- N01 — not repaired: the three headings are unchanged (N01 above).

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Scope sentence on `(CFE_m)` against 6.2 and 6.3 | `m = 1`; non-CM `m ≥ 2`; `y² = x³ − x`, `m = 4` | `e_1 = 0`, `Q_1(u) = 2Λ(E, u+1/2)`, `Q_1(1−u) = 2Λ(E, 3/2−u) = w Q_1(u)`, `ε_1 = w = ±1`; `e_m = 0` so `Q_m = Λ(Sym^m E, u+m/2)`, entire by §14.6; `e_4 = 1`, `Λ_0(u)` divides out poles at `u = 0, 1` | agrees: hypothesis for every `m`, `E`, as 6.2 and 6.3 state | none |
| "Not proved here: the derivation of the tent hypothesis" against 4.1, 4.2, 5.5 | 4.1 is a definition; 5.5 an equivalence | no target of Layers 4–6 concludes the tent hypothesis; 5.5 proves neither side | agrees | none |
| "Nearby statements in other roadmaps" | the five named sections | list unchanged from `3cbc086`; the sentence now makes no claim of absence | agrees | none |

The rows of the previous review for the untouched statements stand as in that review, of `3cbc086`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Scope (symmetric powers) | ModularityAndLanglandsExtensions §4.17 | yes | yes | the completed `Λ(Sym^n E, s)` and its comparison with the automorphic completion |
| Scope (symmetric powers) | ModularityAndLanglandsExtensions §4.13 | yes | yes | CM case: powers of a quadratic induction decompose into induced characters |
| Scope (symmetric powers) | ModularityAndLanglandsExtensionsPartII §14.6 | yes | yes | `Λ(Sym^n E, s)` entire for non-CM `E/ℚ`, `n ≥ 2` |
| Scope (symmetric powers) | ModularityAndLanglandsExtensionsPartII §13.13 | yes | yes | completed `L(s, Sym^n π)` entire with functional equation, `F` totally real |
| Scope (symmetric powers) | EllipticCurveModularity Layer R29.6 | yes | yes | the case `m = 1`, as in 2.1 |

- Changed passages: 3, all in the Scope section; each read against 6.2, 6.3, 4.1, 5.5 and the README's Summary and Downstream consumers. No `*Needs:*` line, target, source or Lean statement changed.
- Cross-roadmap citations resolved in the changed passages: 5, in 3 roadmaps on main.
- Dependency check: `depcheck: 80 roadmaps, 298 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`, with RankAndOrderOfVanishing read at its open head. No change outside the folder; no fingerprint change.
- Elaboration of `TauCetiRoadmap/ZerosOfEllipticLFunctions/Suggested.lean`: nine `sorry` warnings, nothing else; the file is unchanged since `3cbc086`.
- Seeded sample: none of the 15 sampled targets lies in the changed passages; their rows stand as in the previous review.
- `metadata.toml`: `topic = "math.NT"`, `core = true`.
- Pull request text: title and description read against this head; one remark (C01).
- Filed text: none found.

Overlap check: read RankAndOrderOfVanishing, RiemannHypothesisStatementsAndConsequences, ZerosOfLFunctions; the completion-to-L bridge is owned by RankAndOrderOfVanishing §§2.2, 5.1, 5.2 and cited here; nothing else shared.

Source independence: changed passages only: 3 passages compared with 1 source (OAI26RHE), none shared; largest share OAI26RHE, 28 of 39 locators; no layer added, removed or reordered, so the arrangement stands as compared in the previous review: independent.

Research link: Layer 5 is the explicit formula of Mestre (1986) and the second-primitive formula of Suzuki (2025) for tent weights; 5.5 and 5.7 feed the conditional analytic-rank bounds of Mestre and Bober (2013); 6.3 is the hypothesis of effective Sato–Tate estimates. Rests on the README and on Mes86, Bob13, Suz22 as read.

Scope: POSSIBLY OUT OF SCOPE — published mathematics fails for headline 6.3 and the tent criterion in symmetric-power form: only OAI26RHE (OpenAI preprint, unrefereed) states them, and its formal library's guide says symmetric powers are not formalised, so decision 1 covers the elliptic statements only. Field: number theory. Verified venues: Mes86, Compositio Math. 58 (1986); Bob13, Open Book Series 1 (2013); Suz22, Int. J. Number Theory 21 (2025). No cited author is the pull request's author. A maintainer has decided the pull request is in scope.

## Filed text

Filed text: none found.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- Scope: 6.3 (symmetric powers) has no refereed source; OAI26RHE Theorems 1.3 and 11.17 state it, and openai/math's `lean/docs/386.md` says that extension is not formalised. Here it is conditional on `(CFE_m)` and a tent bound.
- Licence: `IsEllipticCompletion` and `EllipticRiemannHypothesis` model `HW.IsCompletion` and `HW.EllipticRH` of openai/math `lean/OAI/NumberTheory/RankCircuits/Arithmetic.lean`, with other names and signatures; that repository's licence was not read.
