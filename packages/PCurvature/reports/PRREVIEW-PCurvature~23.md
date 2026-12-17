# Review of PCurvature (pull request #7019 at 56298b1)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 5 changed lines since `cb36662`. The added sentence naming K3Surfaces §0.2 in *Downstream consumers* agrees with K3Surfaces §0.2 on `main`, which takes PCurvature §§0.1–0.3 for the restricted structure on vector fields, and it settles the correction the previous review left open; with no finding, the folder is accepted. Three small corrections, none blocking: the consumer list still leaves out DiophantineApproximationAndTranscendence §5.8, and in untouched text the README's supplier paragraph denies, and `Suggested.lean` restates with `sorry`, what the pinned Tau Ceti now proves of Layers 0–1. Nothing is left for a human to decide.

## C01 — *Downstream consumers* still leaves out DiophantineApproximationAndTranscendence §5.8, which is on `main` and uses §§1.1 and 1.3–1.5

This change completes the paragraph with K3Surfaces, so a reader takes the list as the complete set of roadmaps on `main` that use this one. But the *Needs* line of DiophantineApproximationAndTranscendence §5.8 (Galochkin's condition forces regular singularities with rational exponents) cites "PCurvature §§1.1, 1.3–1.5". Its route uses the nilpotence of §1.5 for the reductions of a system satisfying Galochkin's condition. It uses §1.4, for the dual connection, and §1.3 to identify that `p`-curvature with the reduction of `−G_p`. One sentence after the K3Surfaces sentence (lines 639–640) would fix it, for example: "DiophantineApproximationAndTranscendence §5.8 uses 1.1 and 1.3–1.5 for the nilpotent `p`-curvature of the reductions of a system satisfying Galochkin's condition."

## C02 — Untouched text: README, *Exact supplier contracts* (lines 739, 753 and 780), says that neither pin has restricted Lie algebras, Jacobson's formula, the `p`-th power of a derivation, connections or the `p`-curvature; the pinned Tau Ceti has all five

The paragraph names Mathlib `f6090c70` and Tau Ceti `358314d4`. The pins of this head are Mathlib `9a422c5b` and Tau Ceti `f98bd9c3`, and at those pins Tau Ceti has the following declarations, each opened:

- §0.1: `TauCeti.LieAlgebra.jacobsonLie` and `TauCeti.LieAlgebra.add_pow_eq_jacobson` (`TauCeti/Algebra/Lie/Restricted/Jacobson.lean`).
- §0.2: `TauCeti.RestrictedLieAlgebra` (`Restricted/Basic.lean`).
- §0.3: `Derivation.iterate_leibniz`, `Derivation.pPow`, `Derivation.pPow_smul`, `Derivation.ad_pPow`, `Derivation.pPow_add`, `Derivation.instRestrictedLieAlgebra`, `Derivation.pPow_baseChange`, `Derivation.pPow_extendOfIsLocalization` and `Derivation.pPow_dualDerivation_eq_zero` (`TauCeti/RingTheory/Derivation/PPow.lean`).
- §0.4: `Derivation.lie_mulLeft` (`RingTheory/Derivation/FirstOrder.lean`).
- §§1.1–1.2: the carrier `TauCeti.ModuleConnection` (`RingTheory/Connection/Basic.lean`), with `TauCeti.ModuleConnection.pCurvature` and `pCurvature_smul` (`RingTheory/Derivation/PCurvature/Basic.lean`) and `IsFlat.pCurvature_add`, `IsFlat.commute_pCurvature` and `IsFlat.pCurvature_eq_sum_smul` (`PCurvature/Flat.lean`).
- §§1.4 and 2.3: `Derivation.rankOne_pCurvature_eq` and `Derivation.exists_unit_horizontal_iff` (`PCurvature/RankOne.lean`).

A reader who believes the sentence would plan this work again. These are the roadmap's own items, so the repair is not a deletion. In a separate pull request:
- update the two revisions;
- remove the sentence;
- add an `*In Tau Ceti:*` line naming these declarations to each realised item, keeping its statement.

## C03 — Untouched text: `Suggested.lean` restates with `sorry` ten statements that the pinned Tau Ceti proves, and its docstring says that no connection carrier is declared at the pins

The following declarations of the file are proved at the pin, in the files listed under C02:
- `add_pow_eq_jacobson`, the class `RestrictedLieAlgebra`, `iterate_leibniz` and `pPow`;
- `pPow_smul`, which has the same statement as `Derivation.pPow_smul`;
- `ad_pPow`, `pPow_add` and the restricted instance;
- `rankOne_pCurvature_eq`, which is the pin's statement for general `a` and `b`, specialised to `a = ω D` and `b = ω (pPow p D)`;
- `exists_unit_horizontal_iff`, where the pin's `D.pPow p = 0` is the file's `∀ y, D^[p] y = 0`.

A roadmap on `main` does not restate in `Suggested.lean` what its pinned library proves. So these leave the file, and the README keeps the items with their `*In Tau Ceti:*` names (C02). The module docstring says that 1.1–1.3, 1.5 and 2.1–2.2 lack a connection carrier and an evaluation on derivations, "neither of which is declared at the pins". At the pin, `TauCeti.ModuleConnection` and its `evalDerivation` (`RingTheory/Connection/Evaluation.lean`) are declared. The docstring should say so. The separate pull request would then decide whether to state the open headlines, Cartier descent (2.1) above all, on that carrier.

## Previous findings

- The previous review had no finding.
- Its C02, that *Downstream consumers* did not name K3Surfaces §0.2, is repaired. The section now reads "K3Surfaces §0.2 uses 0.1–0.3 for the restricted structure on the vector fields of a scheme in characteristic `p`" (lines 639–640).
- Its C01 was about the text of an earlier pull request, which this one does not carry.

## Verified sound

| Statement | Instances | Values each side | Result | Change |
| --- | --- | --- | --- | --- |
| Added sentence: K3Surfaces §0.2 uses 0.1–0.3 | K3Surfaces README on `main`: §0.2, its *Needs* line and supplier table | *Needs*: §§0.1–0.3 "for the restricted structure on vector fields"; the table takes §0.1 Jacobson, §0.2 class and morphisms, §0.3 `pPow` laws and localization | true | none |
| 0.1 Jacobson, `p = 2` | words of length 1 | `x`: `i = 2 ≡ 0`, coefficient `0`; `y`: coefficient `1`, `[y,x]`; `(a+b)²−a²−b² = ab+ba = ba−ab` in characteristic 2 | agrees | none |
| 0.1 Jacobson, `p = 3`, `a = E₁₂`, `b = E₂₁` over `𝔽_3` | `Λ_3 = [y,[y,x]] + 2[x,[y,x]]` | `[b,a] = diag(−1,1)`; `[b,diag(−1,1)] = −2E₂₁ = E₂₁`; `2[a,diag(−1,1)] = 4E₁₂ = E₁₂`; sum `a+b = (a+b)³`, `a³ = b³ = 0` | agrees | none |
| 0.3 `pPow_add` (Jacobson additivity used by K3Surfaces), `p = 2` | `D = ∂`, `E = x∂` on `𝔽_2[x]` | left: `pPow((1+x)∂) = (1+x)∂` by Hochschild; right: `0 + x∂ + [x∂,∂] = x∂ − ∂ = (1+x)∂` | agrees | none |
| 0.3 Hochschild `pPow_smul` | `a = x`, `D = d/dx`, `p` odd | left: `(x∂)^p = x∂` since `n^p ≡ n`; right: `x^p·0 + (x∂)^{p−1}(x)·∂ = x∂` | agrees | none |
| 0.3 Check on Katz's display (5.3.0) | `g = x`, `D = d/dx`, `p = 3` | printed form gives `x·D²(x²)·D = 2x∂ = −x∂`; true value `(x∂)³ = x∂` | README's sign remark correct; source issue below | none |
| 0.3 `ad_pPow` | `D = x∂`, `E = ∂`; `p` odd and `p = 2` | `[pPow D, E] = [x∂,∂] = −∂`; `(ad D)^p E = (−1)^p ∂ = −∂`; `p = 2`: `∂ = −∂` | agrees | none |
| 0.3 `pPow(d/dx) = 0` | `xⁿ` on `𝔽_p[x]` | `∂^p xⁿ = n(n−1)⋯(n−p+1)·x^{n−p}`, a product of `p` consecutive integers, `≡ 0` | `0` | none |
| 0.3 on the zero ring (K3Surfaces' empty open) | `CharP 0 p`, `p` prime | zero ring has characteristic `1`, so `[CharP A p]` excludes it; K3Surfaces treats that case on its own | consistent | none |
| C01: DiophantineApproximationAndTranscendence §5.8 uses PCurvature | its README on `main`, §5.8 | *Needs*: `PCurvature §§1.1, 1.3–1.5`; route cites §1.5 for nilpotence, §§1.3–1.4 for `−G_p` | consumer not listed | C01 |
| C02/C03: pin proves 0.3, 1.4, 2.3 | `PPow.lean`, `RankOne.lean` at Tau Ceti `f98bd9c3` | `Derivation.pPow_smul` has the file's statement; `exists_unit_horizontal_iff` has `D.pPow p = 0` for `∀ y, D^[p] y = 0` | proved at the pin | C02, C03 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Downstream consumers (added sentence) | K3Surfaces §0.2 | yes, on `main` | yes: its *Needs* line and supplier row take §§0.1–0.3 for the restricted structure on vector fields | a consumer pointer, not a supplier citation |
| Downstream consumers (line rewrapped, words unchanged) | GaussManinAndKatzPCurvature | yes, on `main` (changed elsewhere by this pull request) | yes: *From PCurvature* lists §§1.1–1.3, 1.5, 2.0–2.2; it also cites §§0.3, 1.4 | a consumer pointer |

Downstream use: K3Surfaces §0.2's restricted Lie algebra of global vector fields over a field of characteristic `p`, 5 clauses: Jacobson's polynomial and its vanishing on commuting elements → §0.1; the class and restricted subalgebras → §0.2; the iterate as a derivation, scalar law, `ad` law, additivity → §0.3; Hochschild's formula → §0.3; compatibility with localization → §0.3.

- Folder change: 5 lines of `README.md`, one paragraph. No heading, layer, item or Lean declaration is removed, retitled or added against the merge base. No file is changed outside the pull request's own folders.
- Source locators checked against Katz 1970 (Numdam scan, rendered at p. 192 for the sign): 0.1 (5.2.4)–(5.2.5), p. 192; 0.3 (5.0), p. 189, Proposition (5.3), p. 192, and (5.4.0), p. 193; 1.1 (5.0.4)–(5.0.9), p. 190; 1.2 Proposition (5.2), (5.2.6)–(5.2.8) and (5.4.3)–(5.4.4), pp. 191–194; 1.5 Corollary (5.5), Definition (5.6), Propositions (5.7)–(5.8) and Theorem (5.9), pp. 194–195; 2.1 Theorem (5.1) and (5.1.2)–(5.1.6), pp. 190–191; *Research context* §14, Theorem (14.1). Each supports the README as written.
- The other sampled targets (0.4, 1.4, 2.0, 2.2, 2.4, 3.1, 4.1, 4.2, 4.4) lie outside the changed and affected text and were not checked again this round.
- Library declarations read at the pins: 23 in 10 Tau Ceti files (C02, C03).
- Cross-roadmap citations resolved: 4. These are K3Surfaces §0.2 and DiophantineApproximationAndTranscendence §5.8 on `main`, and GaussManinAndKatzPCurvature's *From PCurvature* contract on `main` and at this head.
- Dependency check, run for this review: `depcheck: 42 roadmaps, 152 edges, 0 problem(s)`, with no UPWARD, CYCLE or `moved:` line.
- Automatic checks: all passed in the worker's run.
- Elaboration of `TauCetiRoadmap/PCurvature/Suggested.lean` (unchanged): 11 `sorry` warnings and nothing else.
- Another open pull request, which marks the core roadmaps' metadata, changes this folder and merges cleanly with this head.

Overlap check: read AlgebraicFoliations (open) and GaussManinAndKatzPCurvature (on `main`); the third list is empty. AlgebraicFoliations shares the restricted `p`-th power of vector fields. It cites that object from PCurvature §§0.2–0.3 for rings and K3Surfaces §0.2 for schemes, and owns none of it. GaussManinAndKatzPCurvature owns the scheme-level globalization and cites the affine `p`-curvature, nilpotence and Cartier descent here. No object has two owners.

Source independence: changed passages only. 1 passage was compared (the added consumer sentence), which cites no source; its phrase "restricted structure on vector fields" echoes K3Surfaces, a roadmap of the project, not a source. The arrangement was not compared, since no layer is added, removed or reordered. The largest share of the locators is Katz 1970, 16 of 37 author–year citations.

Research link: Layers 0–2 are the affine `p`-curvature and Cartier descent of Katz 1970, §5. Katz uses them for the local monodromy theorem (Katz 1970, §14, Theorem 14.1) and for his `p`-curvature formula (Katz 1972). Layer 4 is the rank-one Grothendieck–Katz case (Honda 1981; Bostan–Caruso–Roques 2024, Theorems 3.6 and 3.16). This rests on the README's *Research context* and on Katz 1970 as read.

Scope: mainstream mathematics — Katz 1970, Publ. Math. IHÉS 39 (1970), verified on the Numdam scan; Bostan–Caruso–Roques, Bulletin of the AMS (the arXiv record of 2304.05061 says it is to appear there; the volume and year come from the README); Jacobson 1937 and 1941, Trans. AMS, and Honda 1981, Academic Press, as the README gives them, not opened.

## Not verifiable

- Jacobson 1941 (the locator of 0.2, the paper as a whole): the DOI's landing page at ams.org returns HTTP 403 through the sources service; no other host was tried.
- Katz 1972 (*Invent. Math.* 18): paywalled. It is cited only in untouched text outside the sample.

## Source issues

- **Error** in Katz1970 at Proposition (5.3), display (5.3.0), p. 192 (also (5.3.4) and (5.4.0), p. 193): the source gives the correction term of `(gD)^p` as `+g·(g^{p−1})^{(p−1)}·D`; it should carry a minus sign, that is, equal `(gD)^{p−1}(g)·D` (for `g = x`, `D = d/dx`, odd `p`, the printed form gives `−xD`, not `xD`); affects a stated result (Proposition 5.3; the `p`-linearity of Proposition 5.2 is unaffected, the term cancelling between (5.4.1) and (5.4.2)).

## For the human reviewers

- none
